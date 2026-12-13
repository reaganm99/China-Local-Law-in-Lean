import Std

/- 《江西阳际峰国家级自然保护区条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
-/

namespace LocalLaw.«江西省».«鹰潭市».«江西阳际峰国家级自然保护区条例»

/- 原文
第一条　为了高质量推进江西阳际峰国家级自然保护区（以下简称江西阳际峰保护区）建设，加强江西阳际峰保护区的保护和管理，保护自然资源、生态环境，维护生物多样性，促进人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等法律、法规，结合实际，制定本条例。
-/

/- 保护区立法目的。生态环境保护和生物多样性维护均为条例明确列明的目标。 -/
def article1 (environment : Bool) (biodiversity : Bool) : Bool := environment && biodiversity
theorem ecologicalObjectives : article1 true true = true := by decide
example : article1 true true = true := by decide
example : article1 true false = false := by decide

/- 原文
第十条　江西阳际峰保护区的主要保护对象：
（一）中亚热带常绿阔叶林森林生态系统；
（二）白颈长尾雉、黄腹角雉、黑熊等珍贵、濒危野生动物；
（三）大黄花虾脊兰、南方红豆杉、长序榆等珍稀、濒危野生植物，阳际峰景天、阳际峰马铃苣苔、溪水景天、东南卷柏、短芒复叶耳蕨等特有物种；
（四）其他需要保护的自然资源和自然景观。
-/

/- 第四项保护对象。其他需要保护的自然资源或自然景观属于保护对象。 -/
def article10 (resource : Bool) (landscape : Bool) (needsProtection : Bool) : Bool := (resource || landscape) && needsProtection
theorem otherProtectedLandscape : article10 false true true = true := by decide
example : article10 false true true = true := by decide
example : article10 false true false = false := by decide

/- 原文
第十三条　江西阳际峰保护区可以结合实际开展网络监测站点建设，加强监测数据分析和综合应用，研究掌握自然生态系统动态变化和生物多样性状况以及生态环境质量、人为活动干扰情况，及时评估和预警生态风险。
-/

/- 网络监测站点。可结合实际开展网络监测站点建设。 -/
def article13 (appropriate : Bool) (networkSite : Bool) : Bool := appropriate && networkSite
theorem monitoringSiteMayBeEstablished : article13 true true = true := by decide
example : article13 true true = true := by decide
example : article13 false true = false := by decide

/- 原文
第十六条　除下列活动外，江西阳际峰保护区的核心保护区内禁止人为活动：
（一）为保护江西阳际峰保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；
（二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
（三）必须且无法避让、以生态环境无害化方式穿越地下、水下或者空中的线性基础设施建设；
（四）为维护国家安全、实施国家重大战略确需开展的活动，以及无法避让的国家重大项目建设；
（五）法律、行政法规规定或者国务院批准的其他活动。
-/

/- 核心区第二项原有居民活动。原有居民必要的生产生活活动落入列明例外。 -/
def article16 (existingResident : Bool) (necessary : Bool) (livelihood : Bool) : Bool := existingResident && necessary && livelihood
theorem residentActivityException : article16 true true true = true := by decide
example : article16 true true true = true := by decide
example : article16 true false true = false := by decide

/- 原文
第十七条　江西阳际峰保护区的一般控制区内仅允许开展下列人为活动：
（一）核心保护区允许开展的活动；
（二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
（三）古生物化石调查发掘，基础地质调查，战略性矿产资源远景调查和规定范围内的战略性矿产资源勘查；
（四）珍稀濒危野生动植物的野化、繁殖，非破坏性的标本采集活动；
（五）与江西阳际峰保护区保护目标一致的人工商品林抚育、树种更新等森林经营活动；
（六）科普宣传、生态旅游、教育文化体育等公共服务活动；
（七）法律、行政法规规定或者国务院批准的其他活动。
-/

/- 一般控制区第二项设施。重要基础设施须同时符合国土空间规划且无法避让，才能归入该项。 -/
def article17 (important : Bool) (planCompliant : Bool) (unavoidable : Bool) : Bool := important && planCompliant && unavoidable
theorem infrastructureCategory : article17 true true true = true := by decide
example : article17 true true true = true := by decide
example : article17 true false true = false := by decide

/- 原文
第十八条　在江西阳际峰保护区开展本条例第十六条、第十七条规定的活动，依法需要办理相关手续的，有关单位和个人应当依法办理；涉及修筑设施的，还应当经国务院林业草原主管部门或者省林业主管部门同意，但原有居民必要的生产生活活动、原有线性基础设施的运行维护活动，以及保护区管理机构依据江西阳际峰保护区规划修筑管护巡护、科研观测、科普宣传、防灾减灾等设施的除外。
在江西阳际峰保护区开展调查监测、科研观测、标本采集的单位和个人，应当按照保护区管理机构的要求，提交相关活动成果。在江西阳际峰保护区开展本条例第十六条、第十七条规定的活动，应当采取必要措施，避免或者减少对自然生态系统、生态廊道、重要栖息地以及自然和人文景观的不利影响。保护区管理机构应当根据实际情况和需要，明确开展相关活动的边界、强度以及应当采取的保护性措施等。
-/

/- 第一款手续。开展第十六条、第十七条规定的活动且依法需要办理手续时应办理。 -/
def article18 (listedActivity : Bool) (legallyRequired : Bool) : Bool := listedActivity && legallyRequired
theorem proceduresRequired : article18 true true = true := by decide
example : article18 true true = true := by decide
example : article18 true false = false := by decide

/- 原文
第二十七条　江西阳际峰保护区内森林、林木和林地的经营者，在其经营范围内依法做好森林防灭火和林业有害生物防控工作。
-/

/- 经营者职责主体和范围。保护区森林、林木和林地经营者在其经营范围内承担该条规定的管理职责。 -/
def article27 (protectedArea : Bool) (operator : Bool) (withinOperation : Bool) : Bool := protectedArea && operator && withinOperation
theorem operatorResponsibilityApplies : article27 true true true = true := by decide
example : article27 true true true = true := by decide
example : article27 true true false = false := by decide

end LocalLaw.«江西省».«鹰潭市».«江西阳际峰国家级自然保护区条例»
