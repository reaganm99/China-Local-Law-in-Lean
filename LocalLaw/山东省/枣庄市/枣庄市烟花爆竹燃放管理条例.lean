import Std

/- 《枣庄市烟花爆竹燃放管理条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2022-12-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，保障公共安全和人身、财产安全，改善环境质量，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
本条例适用于本市行政区域内烟花爆竹的燃放及其管理活动。
-/

/- 本市行政区域内的燃放及其管理活动。属地与事项同时符合时纳入适用范围。 -/
def inScope (withinCity relatedActivity : Bool) : Bool := withinCity && relatedActivity

theorem localRelevantActivity  : inScope true true = true := by rfl

example : inScope true true = true := by decide
example : inScope false true = false := by decide

/- 原文
第三条　市、区（市）人民政府按照以下方式划定的区域禁止燃放烟花爆竹：
（一）市人民政府划定枣庄高新区禁止燃放烟花爆竹的区域并向社会公告；
（二）各区（市）人民政府在各自行政区域范围内划定禁止燃放烟花爆竹的区域并向社会公告。
市、区（市）人民政府可以对禁止燃放烟花爆竹的区域进行调整，并向社会公告。
根据经济社会发展需要，可以合理扩大禁止燃放烟花爆竹的区域，逐步实现全区域禁止燃放烟花爆竹。
-/

/- 禁止区域划定或调整的公告义务。政府划定新区或调整既有禁止区域均须向社会公告。 -/
def requiresNotice (designated adjusted : Bool) : Bool := designated || adjusted

theorem adjustmentRequiresNotice (designated : Bool) : requiresNotice designated true = true := by cases designated <;> rfl

example : requiresNotice true false = true := by decide
example : requiresNotice false false = false := by decide

/- 原文
第四条　在禁止燃放烟花爆竹的区域外，下列场所禁止燃放烟花爆竹：
（一）机关、事业单位办公场所；
（二）文物保护单位；
（三）车站、机场、码头等交通枢纽以及铁路线路安全保护区；
（四）易燃易爆物品生产、经营、储存场所；
（五）输变电、燃气、燃油等能源设施安全保护区，军事设施保护区；
（六）医疗机构、幼儿园、学校、养老服务机构；
（七）山林等重点防火区，大中型水库管理区；
（八）旅游景区、商场、图书馆、博物馆、体育场馆等人员密集场所；
（九）法律、法规规定的其他场所。
-/

/- 划定禁止区域外的图书馆。图书馆为本条所列场所，即使处于划定区域之外亦适用禁止规定。 -/
def prohibitedAtSite (insideRestrictedArea isLibrary : Bool) : Bool := insideRestrictedArea || isLibrary

theorem libraryOutsideZone  : prohibitedAtSite false true = true := by rfl

example : prohibitedAtSite false true = true := by decide
example : prohibitedAtSite false false = false := by decide

/- 原文
第五条　下列时段内，本市全区域禁止燃放烟花爆竹：
（一）重污染天气应急响应期间；
（二）中考、高考期间；
（三）市人民政府依法确定的其他禁止燃放时段。
-/

/- 全市适用的禁止时段。重污染天气应急响应、中高考或市政府依法确定的其他时段触发全市禁止规定。 -/
def citywideRestriction (pollutionResponse entranceExam otherDesignated : Bool) : Bool := pollutionResponse || entranceExam || otherDesignated

theorem examPeriodAppliesCitywide (otherDesignated : Bool) : citywideRestriction false true otherDesignated = true := by rfl

example : citywideRestriction true false false = true := by decide
example : citywideRestriction false false false = false := by decide

/- 原文
第六条　市、区（市）人民政府应当在禁止燃放烟花爆竹的区域和场所，组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。
对违法燃放烟花爆竹的行为，任何单位和个人都有权进行劝阻或者向公安等部门举报，有关部门接到举报后应当及时查处并反馈，对举报人的信息应当予以保密。
-/

/- 接到举报后的处理。有关部门接到举报后，应当及时查处、反馈并保密举报人信息。 -/
def reportHandled (received timelyInvestigation feedback confidential : Bool) : Bool := !received || (timelyInvestigation && feedback && confidential)

theorem missingFeedbackFails  : reportHandled true true false true = false := by rfl

example : reportHandled true true true true = true := by decide
example : reportHandled true true true false = false := by decide

/- 原文
第七条　在禁止燃放烟花爆竹的区域、场所和时段内，从事婚庆、宴席、殡仪等服务的经营者应当告知服务对象禁止燃放烟花爆竹的规定，并不得为其提供燃放烟花爆竹服务；对服务对象燃放烟花爆竹的行为，应当予以劝阻，对不听劝阻的应当及时向公安机关报告。
-/

/- 服务经营者报告义务。禁止规定适用且服务对象不听劝阻时，经营者应及时向公安机关报告。 -/
def mustReport (restrictionApplies discouragementUnheeded : Bool) : Bool := restrictionApplies && discouragementUnheeded

theorem reportAfterUnheededDiscouragement  : mustReport true true = true := by rfl

example : mustReport true true = true := by decide
example : mustReport true false = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市烟花爆竹燃放管理条例»
