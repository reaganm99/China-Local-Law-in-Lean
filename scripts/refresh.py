"""更新 README、地区目录和 Lean 入口。离线运行，不改手写模型。"""
import argparse, csv, json, re, sys, os, tempfile, subprocess
from collections import defaultdict
from datetime import date, timedelta
from pathlib import Path
from index import ROOT, ORDER, cn
from numeric import BUNDLE, generate as generate_numeric
from articles import PREFIX, generate as generate_articles, registry_city
from article_index import INDEX, build as build_index
from duties import PREFIX as DUTY, generate as generate_duties, EXCERPT, generate_excerpts
from concurrent.futures import ThreadPoolExecutor

def batch(path):
    return path.stem in (BUNDLE, EXCERPT) or path.stem.startswith((PREFIX,DUTY))

from texts import filename, verify as verify_texts
from check_amounts import verify as verify_amounts
from check_deadlines import verify as verify_deadlines
os.chdir(ROOT)
def require(test, msg):
    if not test: raise ValueError(msg)
def readcsv(name):
    with open('data/'+name+'.csv',encoding='utf8',newline='') as f:
        return list(csv.reader(f))[1:]
def lean_name(xs):
    return '.'.join(x if x.isascii() else '«'+x+'»' for x in xs)
def module(p):
    return lean_name(p.with_suffix('').parts)
def number(d):
    return int(d.strftime('%Y%m%d'))
def official(uid):
    return 'https://flk.npc.gov.cn/detail?id='+uid
def date_model(city,title,uid,day,article):
    before=day-timedelta(days=1)
    return f'''import LocalLaw.Calendar

/- 《{title}》
{official(uid)}
原文 · 末条
{article}
-/

namespace LocalLaw.«{city}».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached {number(day)} day

theorem boundary : ¬ started {number(before)} ∧ started {number(day)} := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«{city}».Commencement
'''
def load():
    ids,regions,inventory={},{},{}
    for prov,city,title,pub,eff,n,uid in readcsv('inventory'):
        archive_city=city
        city=registry_city(prov,archive_city,title,uid)
        key=city,title
        require(prov in ORDER and city and regions.setdefault(city,prov)==prov,city)
        require(key not in inventory and uid not in ids and re.fullmatch('[a-f0-9]{32}',uid),key)
        ids[uid]=key
        inventory[key]=dict(id=uid,archive_city=archive_city,n=int(n or 0),pub=pub,eff=eff,source=official(uid),model={})
    require(set(ORDER)<=set(regions) and len(regions)==354,'地区表不完整')
    return regions,inventory,ids


def coverage_rate(done, total):
    if not total:
        return '待核'
    if done == total:
        return '100%'
    # 有缺号时保留足够的小数位，避免显示为已全部覆盖。
    ratio = 100 * done / total
    if ratio >= 99.995:
        return f'{ratio:.4f}%' if ratio < 99.99995 else '>99.9999%'
    return f'{ratio:.2f}%'


COVERAGE_HEADER = (
    '| 地区 | 已覆盖法规 / 归档法规 | 法规覆盖率 | 已覆盖条号 / 可计条号 | 条号覆盖率 | 条数待核 |\n'
    '|---|---:|---:|---:|---:|---:|'
)
COVERAGE_NOTE = (
    '一件法规至少有一处条文或决定事项译成 Lean，就计入已覆盖法规。'
    '同一版本的同一条只计一次。条数待核的法规可按原文位置查阅节选，暂不计入条号总数。'
)


def coverage_row(label, totals):
    archived, countable, articles, formalized, rules, dates = totals
    covered = rules + dates
    return (f'| {label} | {formalized:,} / {archived:,} 件 | {coverage_rate(formalized, archived)} | '
            f'{covered:,} / {articles:,} | {coverage_rate(covered, articles)} | {archived-countable:,} 件 |')


def excerpt_links(law, local_link):
    path, line, lean_line, label = law['excerpt']
    return (f'[原文第 {line} 行]({local_link}?plain=1#L{line}) · '
            f'[节选 · {label}]({path.name}#L{lean_line})')


def regional_summary(totals, selections=0):
    archived, countable, articles, formalized, rules, dates = totals
    covered = rules + dates
    selection_note = (f'其中 {selections:,} 件按原文位置查阅节选，条数待核。'
                      if selections and selections == archived-countable else
                      f'其中 {archived-countable:,} 件条数待核。')
    return (f'**已有形式化的法规 {formalized:,} 件**　共归档 {archived:,} 件，{selection_note}\n\n'
            f'**条号覆盖率 {coverage_rate(covered, articles)}**　已覆盖 {covered:,} / {articles:,} 个可计条号，'
            f'其中 {rules:,} 条涉及具体规则，另有 {dates:,} 条只判断法规何时开始施行。\n\n'
            '部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。')


def province_page(prov, rows):
    return (f'# {prov}地方性法规\n\n'
            '[项目首页](../../README.md) · [统计口径](../../SCOPE.md)\n\n'
            + COVERAGE_NOTE + '\n\n' + COVERAGE_HEADER + '\n' + '\n'.join(rows) + '\n')


def render_home(totals, region_table, provinces, cities, selections, city_total):
    """首页与地区明细共用同一份登记统计。"""
    archived, countable, articles, formalized, rules, dates = totals
    covered = rules + dates

    def progress(done, total):
        if not total:
            return '待核'
        full, part = divmod(96 * done // total, 8)
        cells = '█' * full + ' ▏▎▍▌▋▊▉'[part].strip()
        return f'`{cells.ljust(12, "░")}` **{coverage_rate(done, total)}**'

    complete = (archived > 0 and formalized == archived and articles > 0 and covered == articles
                and provinces == len(ORDER) and cities == city_total and city_total > 0)
    status = ('**本阶段覆盖目标已达成。** 归档法规和可计条号的覆盖率均为 **100%**。'
              if complete else '以下进度按当前归档和 Lean 形式化登记统计。')
    groups = []
    for suffix, label in [('市', '直辖市'), ('省', '省'), ('自治区', '自治区')]:
        links = [f'[{p}](LocalLaw/{p}/)' for p in ORDER if p.endswith(suffix)]
        groups.append(f'**{label}**　' + ' · '.join(links))
    return Path('scripts/home.md').read_text().format(
        archived=archived, countable=countable, pending=archived-countable,
        selections=selections, numbered=formalized-selections,
        formalized=formalized, articles=articles, covered=covered, rules=rules, dates=dates,
        article_progress=progress(covered, articles), law_progress=progress(formalized, archived),
        coverage_status=status, provinces=provinces, province_total=len(ORDER),
        cities=cities, city_total=city_total, province_progress=progress(provinces, len(ORDER)),
        city_progress=progress(cities, city_total),
        directory='\n\n'.join(groups), regions='\n'.join(region_table),
    )


def process():
    regions,inv,ids=load()
    out,imports,names={},set(),set()
    excerpts={}
    dates=set()
    corrected_park = None
    for city,uid,iso,article in readcsv('commencement'):
        law=inv[ids[uid]]
        day=date.fromisoformat(iso)
        title=ids[uid][1]
        require(city==ids[uid][0] and city not in dates and city not in ORDER and law['eff']==iso,city)
        require(article.startswith('第'+cn(law['n'])+'条') and f'{day.year}年{day.month}月{day.day}日起施行。' in article,article)
        dates.add(city)
        path=Path('LocalLaw',regions[city],city,'施行日期.lean')
        out[path]=date_model(city,title,uid,day,article)
        excerpts[(path,1)]=out[path].split('-/',1)[1].split('namespace ',1)[1].split('\n',1)[1].split('\nend ')[0].strip()
        imports.add(module(path))
        names.add(lean_name(['LocalLaw',city,'Commencement','boundary']))
        law['model'][law['n']]=(path,article,'施行日',1)
    require(dates==set(regions)-set(ORDER),'市州施行日期有缺漏')
    for file in sorted(Path('LocalLaw').rglob('*.json')):
        _,prov,level,title=file.with_suffix('').parts
        city=prov if level=='本级' else level
        if title == EXCERPT:
            require(prov == regions[city], file)
            generate_excerpts(file, city, inv, ids, names, out, imports, module)
            continue
        if title.startswith(DUTY):
            require(prov == regions[city], file)
            generate_duties(file, city, inv, ids, names, out, imports, module)
            continue
        if title.startswith(PREFIX):
            require(prov == regions[city], file)
            generate_articles(file, city, inv, ids, names, out, imports, module)
            continue
        if title == BUNDLE:
            require(prov == regions[city], file)
            generate_numeric(file, city, inv, names, out, imports, module)
            continue
        j=json.loads(file.read_text())
        require(prov==regions[city] and title==j['title'] and (city,title) in inv,file)
        require(j['authority'] in (city+'人民代表大会常务委员会',city+'人民代表大会'),file)
        require(j['version'].strip() and re.match(r'^https?://',j['source']) and j['articles'],file)
        law=inv[(city,title)]
        # 温州生态园快照自目录第一章起重复了低碳条例。让旧批次继续按原文生成，
        # 独立核对更正后的逐部版本。只在所有文件读取后更换登记，避免受文件顺序影响。
        if law['id'] == 'ff8081819ff54ab801a064f1e0e109c5':
            require(city == '浙江省' and title == '浙江省温州生态园保护管理条例', file)
            require(corrected_park is None and j['total'] == 28, file)
            law = dict(law, model={})
            corrected_park = ((city, title), law)
        law.update(n=j['total'],source=j['source'],ver=j['version'])
        path=file.with_suffix('.lean')
        code=path.read_text()
        imports.add(module(path))
        for article in j['articles']:
            k=article['number']
            name=lean_name(article['theorem'].replace('«','').replace('»','').split('.'))
            require(0<k<=law['n'] and k not in law['model'] and name not in names,(file,k))
            text=article['text']
            require(text.startswith('第'+cn(k)+'条') and ''.join(text.split()) in ''.join(code.split()),(file,k,'原文不符'))
            require(re.search(r"(?m)^theorem\s+"+re.escape(name.split('.')[-1])+r'(?=\s|:|\()',code),name)
            names.add(name)
            line=next(i for i,t in enumerate(code.splitlines(),1) if text.splitlines()[0].strip() in t)
            excerpt=code.splitlines()[line-1:]
            excerpt='\n'.join(excerpt).split('-/',1)[1].split('/- 原文',1)[0].split('\nend ')[0].strip()
            require('theorem '+name.split('.')[-1] in excerpt,(file,k,'原文下缺少对应定理'))
            excerpts[(path,line)]=excerpt
            law['model'][k]=(path,text,article['part'],line)
    require(corrected_park is not None, '缺少温州生态园条例的更正登记')
    key, park = corrected_park
    snapshot = inv[key]
    require(snapshot['n'] == 52 and sorted(snapshot['model']) == [2, 4, 5, 6, 9, 10, 11, 12, 13, 15, 18, 19, 20, 21, 24, 25, 26, 27, 28, 29, 30, 31, 32, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 51],
            '温州生态园旧快照有变，需重新核对错配清单')
    require(sorted(park['model']) == list(range(1, 29)), '温州生态园登记版缺少条号')
    inv[key] = park
    handwritten = {p.with_suffix('.lean') for p in Path('LocalLaw').rglob('*.json') if not batch(p)}
    shared = {Path('LocalLaw/Calendar.lean'), Path('LocalLaw/Numeric.lean'), Path('LocalLaw/Duty.lean'), Path('LocalLaw/Limits.lean'), Path('LocalLaw/Owners.lean'), Path('LocalLaw/Criteria.lean'), Path('LocalLaw/Conditional.lean'), Path('LocalLaw/Branches.lean'), Path('LocalLaw/Reach.lean'), Path('LocalLaw/Mandates.lean'), Path('LocalLaw/Permissions.lean'), Path('LocalLaw/Referrals.lean'), Path('LocalLaw/JointTasks.lean'), Path('LocalLaw/Procedure.lean'), Path('LocalLaw/Restrictions.lean'), Path('LocalLaw/Standards.lean'), Path('LocalLaw/Directions.lean'), Path('LocalLaw/Measures.lean'), Path('LocalLaw/Activities.lean'), Path('LocalLaw/Guidance.lean'), Path('LocalLaw/PolicyScope.lean'), Path('LocalLaw/Catalogues.lean'), Path('LocalLaw/Authorizations.lean'), Path('LocalLaw/Designations.lean'), Path('LocalLaw/Linked.lean'), Path('LocalLaw/Communications.lean'), Path('LocalLaw/Qualifiers.lean'), Path('LocalLaw/Rectifications.lean'), Path('LocalLaw/Benchmarks.lean'), Path('LocalLaw/Participation.lean'), Path('LocalLaw/Recipients.lean'), Path('LocalLaw/Documentary.lean'), Path('LocalLaw/Discretion.lean'), Path('LocalLaw/AdvanceNotices.lean'), Path('LocalLaw/CrossReferences.lean'), Path('LocalLaw/Accountability.lean'), Path('LocalLaw/Clearances.lean'), Path('LocalLaw/Majorities.lean'), Path('LocalLaw/Circumstances.lean'), Path('LocalLaw/Conformity.lean'), Path('LocalLaw/Withdrawals.lean'), Path('LocalLaw/ReportRights.lean'), Path('LocalLaw/Deliberation.lean'), Path('LocalLaw/Alternatives.lean'), Path('LocalLaw/NumberedItems.lean'), Path('LocalLaw/Coordination.lean'), Path('LocalLaw/AfterApproval.lean'), Path('LocalLaw/MeetingTerms.lean'), Path('LocalLaw/GovernmentLevels.lean'), Path('LocalLaw/Commendations.lean'), Path('LocalLaw/SeparateClauses.lean'), Path('LocalLaw/TerritorialBranches.lean'), Path('LocalLaw/AgendaEntry.lean'), Path('LocalLaw/CitedRequirements.lean'), Path('LocalLaw/ChoiceRoutes.lean'), Path('LocalLaw/PublicClauses.lean'), Path('LocalLaw/ExpressBasis.lean'), Path('LocalLaw/ParallelWorks.lean'), Path('LocalLaw/MinimumFrequency.lean'), Path('LocalLaw/WrittenSteps.lean'), Path('LocalLaw/GuidingPrinciples.lean'), Path('LocalLaw/JointSteps.lean'), Path('LocalLaw/FirstTwoItems.lean'), Path('LocalLaw/ActionQualifiers.lean'), Path('LocalLaw/StatedProcedure.lean'), Path('LocalLaw/PolicyTerms.lean'), Path('LocalLaw/AssignedOffices.lean'), Path('LocalLaw/OfficeOptions.lean'), Path('LocalLaw/ActionRecords.lean'), Path('LocalLaw/DistrictRemit.lean'), Path('LocalLaw/NoUnilateral.lean'), Path('LocalLaw/EventClauses.lean'), Path('LocalLaw/StatedAims.lean'), Path('LocalLaw/LocalRegimes.lean'), Path('LocalLaw/DefinedSubjects.lean'), Path('LocalLaw/ActionBasis.lean'), Path('LocalLaw/JointOffices.lean'), Path('LocalLaw/QualifiedEvents.lean'), Path('LocalLaw/PairedPrinciples.lean'), Path('LocalLaw/FilingRoutes.lean'), Path('LocalLaw/NumberedReviews.lean'), Path('LocalLaw/ExternalChoices.lean'), Path('LocalLaw/CaseRoles.lean'), Path('LocalLaw/OccasionRules.lean'), Path('LocalLaw/DraftingContext.lean'), Path('LocalLaw/OfficeMandates.lean'), Path('LocalLaw/ApplicationRoutes.lean'), Path('LocalLaw/ExpressExceptions.lean'), Path('LocalLaw/DisciplinaryRoles.lean'), Path('LocalLaw/LinkedDuties.lean'), Path('LocalLaw/CorrectionOrders.lean'), Path('LocalLaw/ListedMethods.lean'), Path('LocalLaw/RecordSets.lean'), Path('LocalLaw/TermCases.lean'), Path('LocalLaw/ItemReviews.lean'), Path('LocalLaw/ReferencedActs.lean'), Path('LocalLaw/MixedConduct.lean'), Path('LocalLaw/ActionRows.lean'), Path('LocalLaw/Concordance.lean'), Path('LocalLaw/MandateChecks.lean'), Path('LocalLaw/OptionRoutes.lean'), Path('LocalLaw/QualifiedConduct.lean'), Path('LocalLaw/BanRecords.lean'), Path('LocalLaw/CitedTriggers.lean'), Path('LocalLaw/TwinClauses.lean'), Path('LocalLaw/PolicyMeasures.lean'), Path('LocalLaw/FallbackRoutes.lean'), Path('LocalLaw/HandlingStages.lean'), Path('LocalLaw/DutyEvidence.lean'), Path('LocalLaw/VersionTerms.lean'), Path('LocalLaw/BasisActions.lean'), Path('LocalLaw/JointSignatures.lean'), Path('LocalLaw/PrincipleRecords.lean'), Path('LocalLaw/RecordOrder.lean'), Path('LocalLaw/AnnualEvents.lean'), Path('LocalLaw/OpenSessions.lean'), Path('LocalLaw/StatedExceptions.lean'), Path('LocalLaw/ReferralSteps.lean'), Path('LocalLaw/MeasureLimits.lean'), Path('LocalLaw/PairedChoices.lean'), Path('LocalLaw/LinkedActs.lean'), Path('LocalLaw/CreationRecords.lean'), Path('LocalLaw/BudgetEntries.lean'), Path('LocalLaw/EnactmentPurpose.lean'), Path('LocalLaw/EventCriteria.lean'), Path('LocalLaw/ActingAuthority.lean'), Path('LocalLaw/ConditionalPairs.lean'), Path('LocalLaw/DistributedRoles.lean'), Path('LocalLaw/LocalDefinitions.lean'), Path('LocalLaw/EnumeratedTests.lean'), Path('LocalLaw/ScopeBoundaries.lean'), Path('LocalLaw/PairedNorms.lean'), Path('LocalLaw/PublicActors.lean'), Path('LocalLaw/ConditionalRoutes.lean'), Path('LocalLaw/ActionChecklist.lean'), Path('LocalLaw/OfficeRemits.lean'), Path('LocalLaw/LocalReferrals.lean'), Path('LocalLaw/EventWindows.lean'), Path('LocalLaw/ConsequenceChecks.lean'), Path('LocalLaw/ScopedActs.lean'), Path('LocalLaw/NamedOffices.lean')}
    # 入口按省级地区分组，避免单一文件含数万条 import 时超过默认栈容量。
    regions_by_prefix = {lean_name(['LocalLaw',p]):p for p in ORDER}
    by_province = defaultdict(list)
    for name in sorted(imports):
        prefix = '.'.join(name.split('.',2)[:2])
        require(prefix in regions_by_prefix, ('未识别的地区模块',name))
        by_province[regions_by_prefix[prefix]].append(name)
    require(set(by_province)==set(ORDER),'省级地区缺少导入')
    entrypoints = []
    for province in ORDER:
        path = Path('LocalLaw',province,'地区汇总.lean')
        out[path] = ''.join('import '+m+'\n' for m in by_province[province])
        entrypoints.append(module(path))
    out[Path('LocalLaw.lean')] = ''.join('import '+m+'\n' for m in entrypoints)
    require(set(Path('LocalLaw').rglob('*.lean'))-set(out)==handwritten|shared,'发现孤立 Lean 文件')
    for f in Path('LocalLaw').rglob('*.lean'):
        require(not re.search(r'\b(sorry|admit|axiom|native_decide)\b',f.read_text()),f)

    grouped=defaultdict(list)
    for (city,title),row in inv.items():
        if 'excerpt' in row:
            require(not row['n'] and not row['model'], ('节选与条号登记重复',city,title))
        grouped[city].append((title,row))
    def stats(cities):
        laws=[r for c in cities for _,r in grouped[c]]
        all_n=sum(r['n'] for r in laws)
        done=sum(len(r['model']) for r in laws)
        dated=sum(v[2]=='施行日' for law in laws for v in law['model'].values())
        return (len(laws),sum(r['n']>0 for r in laws),all_n,sum(bool(r['model']) or 'excerpt' in r for r in laws),done-dated,dated)
    table=[COVERAGE_HEADER]
    for prov in ORDER:
        cities=[prov]+sorted(c for c,p in regions.items() if p==prov and c!=prov)
        province_totals=stats(cities)
        table.append(coverage_row(f'[{prov}](LocalLaw/{prov}/)', province_totals))
        sub=[]
        for city in cities:
            folder='本级' if prov==city else city
            city_totals=stats([city])
            selections=sum('excerpt' in row for _,row in grouped[city])
            sub.append(coverage_row(f'[{prov+"本级" if prov==city else city}]({folder}/)', city_totals))
            body=[f'# {city}地方性法规',f'[返回{prov}](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)',
                  regional_summary(city_totals, selections),'## 原文与 Lean 形式化']
            if Path('LocalLaw',prov,folder,BUNDLE+'.lean') in out:
                body.append('本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。')
            if Path('LocalLaw',prov,folder,PREFIX+'001.lean') in out:
                body.append('补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。')
            if Path('LocalLaw',prov,folder,DUTY+'001.lean') in out:
                body.append('“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。')
            heading='已形式化条号或节选' if selections else '已形式化条号'
            listing=[f'| 地方性法规 | 来源 | 可计条数 | {heading} |\n|---|---|---:|---|']
            laws=sorted(grouped[city],key=lambda item:(not bool(item[1]['model']),'ver' not in item[1],item[0]))
            for title,law in laws:
                src=law['source']
                links=[]
                if any(not batch(v[0]) for v in law['model'].values()):
                    body.append(f'### [{title}]({src})')
                    body.append(law.get('ver','索引公布日 '+law['pub'])+'。')
                for k,(path,text,part,line) in sorted(law['model'].items()):
                    link=f'{path.name}#L{line}'
                    label='何时开始施行' if part=='施行日' else part
                    if batch(path):
                        links.append(f'[第 {k} 条 · {label}]({link})')
                        continue
                    body.extend(['\n'.join(('> '+t).rstrip() for t in text.splitlines()),f'[第 {k} 条 · {label} · 查看 Lean 形式化]({link})'])
                    body.append('<details>\n<summary>展开本条 Lean 代码</summary>\n\n'+'```lean\n'+excerpts[(path,line)]+'\n```\n\n</details>')
                    links.append(f'[{k}]({link})')
                count=law['n'] or '待核'
                local_link='原文/'+filename(title).replace(' ', '%20').replace('(', '%28').replace(')', '%29')
                if law['archive_city']!=city:
                    original='本级' if law['archive_city']==prov else law['archive_city']
                    local_link='../'+original+'/'+local_link
                if 'excerpt' in law:
                    links.append(excerpt_links(law, local_link))
                listing.append(f'| [{title}]({local_link}) | [法源]({src}) | {count} | {" · ".join(links) or "—"} |')
            body.extend(['## 法规目录','点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。','\n'.join(listing)])
            out[Path('LocalLaw',prov,folder,'README.md')]='\n\n'.join(body)+'\n'
        if len(cities)>1:
            sub.append(coverage_row('**合计**', province_totals))
        out[Path('LocalLaw',prov,'README.md')]=province_page(prov, sub)
    a,b,c,d,e,f=stats(regions)
    table.append(coverage_row('**合计**', (a,b,c,d,e,f)))
    municipalities=set(regions)-set(ORDER)
    provinces=sum(bool(stats([p])[3]) for p in ORDER)
    cities=sum(bool(stats([city])[3]) for city in municipalities)
    out[Path('README.md')]=render_home((a,b,c,d,e,f), table, provinces, cities,
                                       sum('excerpt' in v for v in inv.values()), len(municipalities))
    print(f'{len(regions)} 个地区，{a} 件归档法规，{c} 个可计条号，{d} 件已有形式化，{e} 条规则，{f} 条只判断何时开始施行')
    return out,names
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--check',action='store_true')
    ap.add_argument('--verify',action='store_true')
    args=ap.parse_args()
    verify_texts()
    require(INDEX.read_text(encoding="utf-8")==build_index()[0], "原文条号索引不一致")
    verify_amounts()
    verify_deadlines()
    out,names=process()
    for p,text in out.items():
        if p.is_file() and p.read_text()==text: continue
        require(not args.check,'请重新生成 '+str(p))
        p.parent.mkdir(parents=True,exist_ok=True)
        p.write_text(text)
    if args.verify:
        subprocess.run(['lake','build'],check=True)
        with tempfile.TemporaryDirectory() as d:
            # 分批检查依赖公理，避免在一个 Lean 文件里累积数万条命令。
            # 每组复用一次全库导入，末组按剩余的登记定理数检查。
            group_size=14000
            ordered=sorted(names)
            def audit(offset):
                f=Path(d)/f'Audit{offset}.lean'
                group=ordered[offset:offset+group_size]
                f.write_text('import LocalLaw\n'+''.join('#print axioms '+name+'\n' for name in group))
                t=subprocess.run(['lake','env','lean',str(f)],capture_output=True,text=True)
                require(t.returncode==0, t.stdout[-1400:]+t.stderr[-600:])
                require(not re.search(r'sorryAx|ofReduceBool',t.stdout),'存在未经内核检查的证明')
            with ThreadPoolExecutor(max_workers=4) as pool:
                list(pool.map(audit,range(0,len(ordered),group_size)))
            print(f'Lean 已核验 {len(names)} 个登记定理')
if __name__=='__main__': main()
