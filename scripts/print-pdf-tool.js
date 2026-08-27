// REWBI print PDF post-processor.
// mode 'cmyk'  : rewrite color to DeviceCMYK using the brand's official press values
// mode 'strip' : leave color alone, only clean metadata / viewer cruft
// Official CMYK comes from the REWBI Signature Colors sheet. Colors absent from
// that sheet fall back to arithmetic (GCR) conversion.

const OFFICIAL = {
  '610d2e': [0.40, 0.98, 0.60, 0.50], // Dark Wine
  'f4c688': [0.03, 0.23, 0.52, 0.00], // Warm Sand
  '986822': [0.33, 0.56, 1.00, 0.18], // Antique Bronze
  'ffffff': [0, 0, 0, 0],
  '000000': [0, 0, 0, 1]              // 100% K: single-ink safe for logo linework
};

function arith(r, g, b) {
  const k = 1 - Math.max(r, g, b);
  if (k >= 0.999999) return [0, 0, 0, 1];
  return [(1 - r - k) / (1 - k), (1 - g - k) / (1 - k), (1 - b - k) / (1 - k), k];
}
function hexOf(r, g, b) {
  return [r, g, b].map(v => Math.round(v * 255).toString(16).padStart(2, '0')).join('');
}
function mapColor(r, g, b) {
  return OFFICIAL[hexOf(r, g, b)] || arith(r, g, b);
}
const NUM = x => String(Math.round(x * 10000) / 10000);

async function processPdf(inPath, outPath, mode) {
  const buf = new Uint8Array(await (await readFileBinary(inPath)).arrayBuffer());
  let s = '';
  for (let i = 0; i < buf.length; i++) s += String.fromCharCode(buf[i]);

  const objs = [...s.matchAll(/(\d+)\s+0\s+obj([\s\S]*?)endobj/g)].map(m => {
    const num = +m[1], body = m[2], si = body.indexOf('stream');
    if (si < 0) return { num, dict: body.trim(), data: null };
    const dict = body.slice(0, si).trim();
    let rest = body.slice(si + 6).replace(/^\r?\n/, '');
    const data = rest.slice(0, rest.lastIndexOf('endstream')).replace(/\r?\n$/, '');
    return { num, dict, data };
  });

  const stat = { rg: 0, gray: 0, shade: 0, fn: 0, text: 0, unmapped: new Set() };

  for (const o of objs) {
    const isContent = o.data && /(^|\s)(re|cm)\s/.test(o.data.slice(0, 400));
    if (isContent) stat.text += (o.data.match(/\bTf\b/g) || []).length;

    if (mode === 'cmyk' && isContent) {
      o.data = o.data.replace(/(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(rg|RG)\b/g,
        (_, r, g, b, op) => {
          stat.rg++;
          const h = hexOf(+r, +g, +b);
          if (!OFFICIAL[h]) stat.unmapped.add(h);
          return mapColor(+r, +g, +b).map(NUM).join(' ') + ' ' + (op === 'rg' ? 'k' : 'K');
        });
      o.data = o.data.replace(/(-?[\d.]+)\s+(g|G)\b/g, (_, v, op) => {
        stat.gray++;
        const n = +v, h = hexOf(n, n, n);
        if (!OFFICIAL[h]) stat.unmapped.add(h);
        return mapColor(n, n, n).map(NUM).join(' ') + ' ' + (op === 'g' ? 'k' : 'K');
      });
      o.dict = o.dict.replace(/\/Length\s+\d+/, '/Length ' + o.data.length);
    }

    // gradient: resample the function in CMYK between mapped endpoints
    if (mode === 'cmyk' && o.data && /\/FunctionType\s+0/.test(o.dict) &&
        /\/Range\s*\[\s*0\.0\s+1\.0\s+0\.0\s+1\.0\s+0\.0\s+1\.0\s*\]/.test(o.dict)) {
      const hex = o.data.replace(/[^0-9a-fA-F]/g, '');
      const n = Math.floor(hex.length / 6);
      const at = i => {
        const p = i * 6;
        return [0, 2, 4].map(j => parseInt(hex.substr(p + j, 2), 16) / 255);
      };
      const c0 = mapColor(...at(0)), c1 = mapColor(...at(n - 1));
      [hexOf(...at(0)), hexOf(...at(n - 1))].forEach(h => { if (!OFFICIAL[h]) stat.unmapped.add(h); });
      let out = '';
      for (let i = 0; i < n; i++) {
        const t = n === 1 ? 0 : i / (n - 1);
        for (let j = 0; j < 4; j++)
          out += Math.round((c0[j] + (c1[j] - c0[j]) * t) * 255).toString(16).padStart(2, '0');
      }
      o.data = out; stat.fn++;
      o.dict = o.dict
        .replace(/\/Range\s*\[[^\]]*\]/, '/Range [0.0 1.0 0.0 1.0 0.0 1.0 0.0 1.0]')
        .replace(/\/Decode\s*\[[^\]]*\]/, '/Decode [0.0 1.0 0.0 1.0 0.0 1.0 0.0 1.0]')
        .replace(/\/Length\s+\d+/, '/Length ' + out.length);
    }

    if (mode === 'cmyk' && /\/ShadingType/.test(o.dict) && /\/DeviceRGB/.test(o.dict)) {
      o.dict = o.dict.replace('/DeviceRGB', '/DeviceCMYK'); stat.shade++;
    }

    // clean the catalog: no auto-zoom, no forced page layout
    if (/\/Type\s*\/Catalog/.test(o.dict)) {
      o.dict = o.dict
        .replace(/\/OpenAction\s*\[[^\]]*\]/, '')
        .replace(/\/PageLayout\s*\/\w+/, '')
        .replace(/\/Metadata\s+\d+\s+0\s+R/, '')
        .replace(/\s+/g, ' ').replace(/<< /, '<<').replace(/ >>/, '>>');
    }
    // clean resources: drop empty slots, no text/image procsets
    if (/\/ProcSet/.test(o.dict)) {
      o.dict = o.dict
        .replace(/\/Font\s*<<[\s\S]*?>>/, '')
        .replace(/\/Pattern\s*<<\s*>>/, '')
        .replace(/\/XObject\s*<<\s*>>/, '')
        .replace(/\/ProcSet\s*\[[^\]]*\]/, '/ProcSet [/PDF]')
        .replace(/\s+/g, ' ');
    }
  }

  // drop unused base-14 fonts and any metadata/XMP objects
  const drop = new Set();
  if (stat.text === 0)
    objs.filter(o => /\/Type\s*\/Font/.test(o.dict)).forEach(o => drop.add(o.num));
  objs.filter(o => /\/Type\s*\/Metadata/.test(o.dict) || /\/Producer|\/CreationDate|\/ModDate/.test(o.dict))
      .forEach(o => drop.add(o.num));
  const kept = objs.filter(o => !drop.has(o.num));

  const root = (s.match(/\/Root\s+(\d+)\s+0\s+R/) || [])[1];
  const maxNum = Math.max(...kept.map(o => o.num));

  let out = '%PDF-1.4\n%\xBA\xDF\xAC\xE0\n';
  const off = {};
  for (const o of kept.sort((a, b) => a.num - b.num)) {
    off[o.num] = out.length;
    out += o.num + ' 0 obj\n' + o.dict +
      (o.data !== null ? '\nstream\n' + o.data + '\nendstream' : '') + '\nendobj\n';
  }
  const xs = out.length;
  out += 'xref\n0 ' + (maxNum + 1) + '\n0000000000 65535 f \n';
  for (let n = 1; n <= maxNum; n++)
    out += off[n] !== undefined
      ? String(off[n]).padStart(10, '0') + ' 00000 n \n'
      : '0000000000 65535 f \n';
  // no /Info and no /ID: nothing identifying left in the trailer
  out += 'trailer\n<< /Size ' + (maxNum + 1) + ' /Root ' + root + ' 0 R >>\nstartxref\n' + xs + '\n%%EOF\n';

  const bytes = new Uint8Array(out.length);
  for (let i = 0; i < out.length; i++) bytes[i] = out.charCodeAt(i) & 0xff;
  await saveFile(outPath, new Blob([bytes], { type: 'application/pdf' }));
  log(outPath.split('/').pop() + '  [' + mode + '] colorOps=' + (stat.rg + stat.gray) +
      ' shadings=' + stat.shade + ' fns=' + stat.fn +
      ' droppedObjs=' + drop.size +
      (stat.unmapped.size ? '  arithmetic:' + [...stat.unmapped].join(',') : ''));
}
