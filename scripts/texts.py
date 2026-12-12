"""按国家库 ID 导入和核对本地 Markdown，保留镜像文件的原始字节。"""
import argparse, base64, csv, hashlib, io, re, sys
from pathlib import Path
from urllib.parse import unquote
from index import ROOT, ORDER

MANIFEST = ROOT/'LocalLaw'/'原文校验表.csv'

def filename(title):
    return title.replace('<','〈').replace('>','〉') + '.md'

def dest(province, city, title):
    return ROOT/'LocalLaw'/province/('本级' if province == city else city)/'原文'/filename(title)

def id_of(data):
    m = re.search(rb'^id: "([^"]+)"', data[:1024], re.M)
    if not m:
        return None
    return base64.b64decode(unquote(m[1].decode()), validate=True).decode()

def catalog():
    with (ROOT/'data/inventory.csv').open(encoding='utf-8', newline='') as fp:
        return list(csv.reader(fp))[1:]

def verify(source=None):
    rows = catalog()
    wanted = {r[-1] for r in rows}
    if len(wanted) != len(rows):
        raise ValueError('目录 ID 重复')
    matched = {}
    if source:
        for path in (source/'markdown/地方性法规').rglob('*.md'):
            with path.open('rb') as fp:
                uid = id_of(fp.read(1024))
            if uid in wanted:
                if uid in matched:
                    raise ValueError(f'重复版本 {uid}')
                matched[uid] = path
        if set(matched) != wanted:
            raise ValueError(f'缺少 {len(wanted-set(matched))} 个版本')
    out = io.StringIO()
    writer = csv.writer(out, lineterminator='\n')
    writer.writerow(['省级地区','制定地区','法规','国家库ID','相对仓库路径','SHA-256'])
    seen = set()
    for prov,city,title,pub,eff,count,uid in sorted(rows, key=lambda r:(ORDER.index(r[0]),r[0]!=r[1],r[1],r[2])):
        path = dest(prov,city,title)
        if path.name != filename(title) or len(path.name.encode())>255 or path in seen:
            raise ValueError(f'文件名冲突 {path}')
        seen.add(path)
        if source:
            data = matched[uid].read_bytes()
            path.parent.mkdir(parents=True,exist_ok=True)
            if not path.exists():
                with path.open('xb') as fp:
                    fp.write(data)
            elif path.read_bytes() != data:
                raise ValueError(f'保留有差异的本地文件 {path}')
        data = path.read_bytes()
        if id_of(data)!=uid or not data.decode('utf-8').partition('\n---\n')[2].strip():
            raise ValueError(f'版本不符或正文缺失 {path}')
        writer.writerow([prov,city,title,uid,path.relative_to(ROOT).as_posix(),hashlib.sha256(data).hexdigest()])
    if set((ROOT/'LocalLaw').glob('*/*/原文/*.md')) != seen:
        raise ValueError('存在目录外的原文文件')
    content = out.getvalue().encode()
    if source and not MANIFEST.exists():
        MANIFEST.write_bytes(content)
    if MANIFEST.read_bytes() != content:
        raise ValueError('清单与文件内容有差异，需人工检查')
    print(f'全文核对通过：{len(set(p.parts[-4] for p in seen))} 个省级地区，{len(set(p.parent for p in seen))} 个制定地区，{len(seen)} 件，ID 及 SHA-256 一致。')

if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--import-from',type=Path,help='已解压的镜像根目录。省略时只校验已入库文件。')
    verify(parser.parse_args().import_from)
