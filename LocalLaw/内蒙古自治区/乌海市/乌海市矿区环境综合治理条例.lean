import Std

/- 《乌海市矿区环境综合治理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市矿区环境综合治理条例»

/- 原文
第二十六条　矿山企业应当加强矿产开采、储存、装卸、运输等过程中的污染防治，严格控制粉尘、扬尘和气态污染物的排放，并采取下列措施：
（一）露天开采煤矿夜间禁止开采；
（二）对矿区内道路和物料堆场实行全面硬化；
（三）对采掘场、排土场已形成的台阶进行覆压，采用抑尘剂等先进技术抑尘；
（四）对矿石加工区实行围挡封闭；
（五）凿岩、穿孔作业采用湿式作业方式或者带有收尘净化装置的凿岩设备，破碎、筛分、切割作业采用尘源密闭、局部抽风和安装除尘装置等方式；
（六）采掘、排土等作业时要配备满足需要的洒水车、高压雾炮车等洒水降尘设备，对预爆区洒水预湿，严格控制扬尘污染；
（七）露天开采应当采用无尘爆破等先进技术，实行错峰爆破；
（八）其他防尘、抑尘、降尘和收尘措施。
前款所称夜间，是指非采暖期四月十六日至十月十四日晚八点至早六点，采暖期十月十五日至次年四月十五日晚八点至上午十点。
-/

/- 第一款第一项及第二款。以当地采暖期标记和当日小时判断露天煤矿是否落入夜间禁采时段。 -/
def nightMiningProhibited (openPitCoal heatingSeason : Bool) (hour : Fin 24) : Bool :=
  openPitCoal && (decide (20 ≤ hour.val) || decide (hour.val < (if heatingSeason then 10 else 6)))

theorem eveningOpenPitCoalMiningProhibited (heatingSeason : Bool) (hour : Fin 24)
    (startsAtEight : 20 ≤ hour.val) :
    nightMiningProhibited true heatingSeason hour = true := by
  simp [nightMiningProhibited, startsAtEight]

example : nightMiningProhibited true true 9 = true := by decide
example : nightMiningProhibited true false 9 = false := by decide
example : nightMiningProhibited true true 10 = false := by decide
example : nightMiningProhibited true false 6 = false := by decide
example : nightMiningProhibited false true 20 = false := by decide

/- 原文
第三十五条　市、区人民政府应当采取有效措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭。
区人民政府应当加大城乡居民燃煤污染综合治理力度，推进清洁取暖改造，以镇人民政府、街道办事处为单元整体推进“煤改电”、“煤改气”、利用新能源等分散式清洁取暖工程建设。
-/

/- 第一款散煤销售禁止。按销售行为及散煤质量标准是否满足判断该款的销售禁止。 -/
def triggersLooseCoalSaleProhibition
    (isSale isLooseCoal meetsQualityStandard : Bool) : Bool :=
  isSale && isLooseCoal && !meetsQualityStandard

theorem saleProhibitionTurnsOnQuality (meetsQualityStandard : Bool) :
    triggersLooseCoalSaleProhibition true true meetsQualityStandard =
      !meetsQualityStandard := rfl

example : triggersLooseCoalSaleProhibition true true false = true := rfl
example : triggersLooseCoalSaleProhibition true true true = false := rfl
example : triggersLooseCoalSaleProhibition false true false = false := rfl

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市矿区环境综合治理条例»


/- 《乌海市矿区环境综合治理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市矿区环境综合治理条例».Extra6

/- 原文
第六条　市、区人民政府自然资源主管部门对矿区环境综合治理工作进行牵头统筹，生态环境、交通运输、水行政、应急管理、能源、公安等部门按照职责分工对矿区环境综合治理依法进行监督管理。
-/

/- 市、区矿区环境治理的职责分工。同级自然资源主管部门牵头统筹。生态环境、交通运输、水行政等有关部门依职责分工依法监督管理。 -/
inductive Department where
  | naturalResources | ecology | transport | waterAdministration | other
  deriving DecidableEq

inductive GovernanceRole where
  | leadCoordination | supervise | noRole
  deriving DecidableEq

def governanceRole (department : Department) (assignedSupervision : Bool) : GovernanceRole :=
  match department with
  | .naturalResources => .leadCoordination
  | _ => if assignedSupervision then .supervise else .noRole

theorem naturalResourcesLeads (assigned : Bool) :
    governanceRole .naturalResources assigned = .leadCoordination := rfl

example : governanceRole .ecology true = .supervise := rfl
example : governanceRole .waterAdministration false = .noRole := rfl

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市矿区环境综合治理条例».Extra6
