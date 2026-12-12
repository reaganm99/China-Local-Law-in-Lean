"""按原文快照记录连续条号的起始行，支持按版本和条号查询或逐条导出。"""
import argparse
from bisect import bisect_left
import csv
import io
import json
from pathlib import Path
from index import ROOT
from articles import read_law
from texts import dest

INDEX = ROOT/'data'/'条号索引.csv'


def build(export=None):
    out = io.StringIO()
    writer = csv.writer(out, lineterminator='\n')
    writer.writerow(['国家库ID','原文路径','连续条数','各条起始行（从第一条起，空格分隔）'])
    files = total = pending = 0
    with (ROOT/'data'/'inventory.csv').open(encoding='utf-8', newline='') as fp:
        for p,c,t,pub,eff,n,uid in list(csv.reader(fp))[1:]:
            if not n:
                pending += 1
                continue
            _, raw, marks = read_law(p,c,t,uid,int(n))
            path = dest(p,c,t).relative_to(ROOT).as_posix()
            breaks = [i for i,v in enumerate(raw) if v=='\n']
            starts = [1+bisect_left(breaks,m.start()) for m in marks]
            if len(set(starts))!=int(n):
                raise ValueError((uid,'起始行重复'))
            writer.writerow([uid,path,n,' '.join(map(str,starts))])
            if export:
                lines = raw.split('\n')
                for k,(first,after) in enumerate(zip(starts,starts[1:]+[len(lines)+1]),1):
                    row = dict(id=uid, title=t, number=k, source=path, line=first,
                               raw='\n'.join(lines[first-1:after-1]))
                    export.write(json.dumps(row,ensure_ascii=False)+'\n')
            files += 1
            total += len(starts)
    return out.getvalue(), (files,total,pending)


def lookup(uid, number):
    with INDEX.open(encoding='utf-8',newline='') as fp:
        for key,path,n,packed in list(csv.reader(fp))[1:]:
            if uid != key:
                continue
            if not 1<=number<=int(n):
                raise SystemExit(f'条号范围为 1 至 {n}')
            lines = (ROOT/path).read_text(encoding='utf-8').split('\n')
            pos = list(map(int,packed.split()))+[len(lines)+1]
            start,after = pos[number-1:number+1]
            print(f'{path}#L{start}')
            print('\n'.join(lines[start-1:after-1]).rstrip())
            return
    raise SystemExit('未找到这个可连续定位的版本 ID')


if __name__=='__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    mode = ap.add_mutually_exclusive_group()
    mode.add_argument('--check',action='store_true')
    mode.add_argument('--find',nargs=2,metavar=('ID','条号'))
    mode.add_argument('--export',type=Path,metavar='JSONL')
    args = ap.parse_args()
    if args.find:
        lookup(args.find[0],int(args.find[1]))
    else:
        if args.export:
            with args.export.open('x', encoding='utf-8') as target:
                text,stats = build(target)
        else:
            text,stats = build()
        if args.check or args.export:
            if text!=INDEX.read_text(encoding='utf-8'):
                raise SystemExit('请先更新条号索引')
        else:
            INDEX.write_text(text, encoding='utf-8')
        print('连续编号的快照 %d 件，共 %d 个条号，跳过 %d 件。'%stats)
