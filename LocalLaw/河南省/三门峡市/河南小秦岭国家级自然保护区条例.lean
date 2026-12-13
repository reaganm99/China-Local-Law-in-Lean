import Std

/- 《河南小秦岭国家级自然保护区条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
-/

namespace LocalLaw.«河南省».«三门峡市».«河南小秦岭国家级自然保护区条例»

/- 原文
第二条　小秦岭保护区位于三门峡市灵宝市境内，属于国家级森林生态系统类型自然保护区。小秦岭保护区总面积151.6平方公里。其中核心区面积51.47平方公里，缓冲区面积25.61平方公里，实验区面积74.52平方公里。范围在北纬34°23′－34°31′，东经110°23′－110°44′之间。具体以国务院批准的范围、界线和功能分区为准。
-/

/- 规定面积（以百分之一平方公里计）。核心区、缓冲区、实验区的列明面积合计151.6平方公里。 -/
def listedZoneAreas : List Nat := [5147, 2561, 7452]
def listedAreaMatches (area : Nat) : Bool := listedZoneAreas.sum == area
theorem listedAreasSum : listedZoneAreas.sum = 15160 := by decide
example : listedAreaMatches 15160 = true := by decide
example : listedAreaMatches 15161 = false := by decide

/- 原文
第八条　小秦岭保护区管理机构统一管理小秦岭保护区，主要职责是：
（一）贯彻执行有关自然保护的法律、法规和方针、政策，制定小秦岭保护区的各项保护管理制度；
（二）编制小秦岭保护区总体规划，按照程序报批后组织实施；
（三）调查自然资源并建立档案，组织环境监测，保护自然环境和自然资源；
（四）组织或者协助有关部门开展生态环境保护宣传教育和科学研究、生态修复等工作；
（五）开展必要的基础设施建设，做好森林火灾的预防、监测、扑救和林业有害生物的防治工作；
（六）组织开展日常巡护，对违反保护管理规定的行为进行制止并处理；
（七）对在小秦岭保护区内开展的参观、旅游等活动进行管理；
（八）法律、法规规定的其他相关职责。
-/

/- 第二项总体规划实施程序。管理机构须按程序报批总体规划后组织实施。 -/
def planMayBeImplemented (procedurallyApproved wantsImplementation : Bool) : Bool :=
  procedurallyApproved && wantsImplementation
theorem implementationRequiresApproval (approved requested : Bool)
    (h : planMayBeImplemented approved requested = true) : approved = true := by
  cases approved <;> simp_all [planMayBeImplemented]
example : planMayBeImplemented true true = true := by decide
example : planMayBeImplemented false true = false := by decide

/- 原文
第十一条　在小秦岭保护区内禁止从事下列活动：
（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等；
（二）破坏、毁损野生植物及其生长环境、非法采集野生植物；
（三）非法猎捕、伤害野生动物，破坏野生动物的生息繁衍场所和生存条件；
（四）储存、使用有毒有害、易燃易爆危险品；
（五）野外吸烟、燃烧冥纸、燃放鞭炮、燃放孔明灯以及使用明火照明、取暖、野炊等野外用火；
（六）建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍行洪活动的；
（七）法律、法规禁止的其他活动。
-/

/- 第一项放牧禁令。保护区内禁止放牧。 -/
def triggersReserveGrazingBan (inReserve grazing : Bool) : Bool :=
  inReserve && grazing
theorem grazingProhibitionRequiresLocation (inReserve grazing : Bool)
    (h : triggersReserveGrazingBan inReserve grazing = true) : inReserve = true := by
  cases inReserve <;> simp_all [triggersReserveGrazingBan]
example : triggersReserveGrazingBan true true = true := by decide
example : triggersReserveGrazingBan false true = false := by decide

/- 原文
第三十条　本条例自2018年12月1日起施行。
-/

/- 施行日。原文规定自2018年12月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def atOrAfterReserveStart (yyyymmdd : Nat) : Bool := decide (20181201 ≤ yyyymmdd)
theorem reserveStartBoundary :
    atOrAfterReserveStart 20181201 = true ∧ atOrAfterReserveStart 20181130 = false := by decide
example : atOrAfterReserveStart 20181202 = true := by decide
example : atOrAfterReserveStart 20181129 = false := by decide

end LocalLaw.«河南省».«三门峡市».«河南小秦岭国家级自然保护区条例»
