import Std

/- 《延安市农村供水用水条例》
延安市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
-/

namespace LocalLaw.«陕西省».«延安市».«延安市农村供水用水条例»

/- 原文
第三条　农村供水是指通过农村供水工程或者城市供水管网延伸工程向农村提供生产生活用水和公共服务用水的活动，不包括农业灌溉供水。
农村供水工程包括集中式供水工程和分散式供水工程。
-/

/- 供水定义。通过两类工程之一向农村提供规定用途的用水，农业灌溉供水除外 -/
inductive SupplyNetwork where
  | ruralWorks | urbanExtension | other

inductive WaterUse where
  | production | household | publicService | irrigation | other

def isRuralSupply (toRuralArea : Bool) (network : SupplyNetwork) (purpose : WaterUse) : Bool :=
  toRuralArea && (match network with
    | .ruralWorks | .urbanExtension => true
    | .other => false) && (match purpose with
    | .production | .household | .publicService => true
    | .irrigation | .other => false)

theorem irrigationExcluded (rural : Bool) (network : SupplyNetwork) :
    isRuralSupply rural network .irrigation = false := by
  cases rural <;> cases network <;> decide

example : isRuralSupply true .urbanExtension .publicService = true := by decide
example : isRuralSupply true .ruralWorks .irrigation = false := by decide

/- 原文
第八条　农村供水工程建设以政府投资为主，鼓励和引导社会资本、农村集体经济组织、受益群众通过投资、捐赠等方式参与建设。
-/

/- 建设参与方式。鼓励社会资本、农村集体经济组织和受益群众投资或捐赠，政府投资为主 -/
inductive Participant where
  | socialCapital | ruralCollective | beneficiary | other

inductive Contribution where
  | investment | donation | other

def listedConstructionSupport (participant : Participant) (contribution : Contribution) : Bool :=
  (match participant with
    | .socialCapital | .ruralCollective | .beneficiary => true
    | .other => false) && (match contribution with
    | .investment | .donation => true
    | .other => false)

theorem collectiveInvestmentEncouraged :
    listedConstructionSupport .ruralCollective .investment = true := by decide

example : listedConstructionSupport .beneficiary .donation = true := by decide
example : listedConstructionSupport .socialCapital .other = false := by decide

/- 原文
第十四条　市、县（市、区）水行政主管部门应当按照国家和省、市有关规定，划定农村供水工程保护范围。
农村供水工程保护范围内，禁止从事影响供水工程运行和危害供水工程安全的爆破、打井、采石、取土等活动。
-/

/- 保护范围划定机关。市及县、市辖区等县级水行政主管部门应按有关规定划定保护范围 -/
inductive WaterAuthorityLevel where
  | city | countyLevel | other

def mustDelineateSupplyProtection (level : WaterAuthorityLevel) (waterAuthority : Bool) : Bool :=
  waterAuthority && (match level with
    | .city | .countyLevel => true
    | .other => false)

theorem countyWaterAuthorityDelineates (waterAuthority : Bool) :
    mustDelineateSupplyProtection .countyLevel waterAuthority = waterAuthority := by
  cases waterAuthority <;> decide

example : mustDelineateSupplyProtection .city true = true := by decide
example : mustDelineateSupplyProtection .countyLevel false = false := by decide

/- 原文
第三十二条　本条例中下列用语的含义：
（一）集中式供水工程，是指从水源集中取水，经必要的净化消毒后，通过配水管网输送到用户或集中供水点，设计日供水规模十立方米以上或者供水人口一百人以上的供水工程。包括：
1.规模化供水工程，是指设计日供水规模一千立方米以上，或者设计供水人口一万人以上的集中供水工程。
2.小型集中供水工程，是指设计日供水规模小于一千立方米且设计供水人口小于一万人的集中式供水工程。
（二）分散式供水工程，是指设计日供水规模小于十立方米且供水人口小于一百人的供水工程。包括：以村组或者以户为单元的集雨水窖、引泉、土井、浅机井等小型供水工程。
-/

/- 规模和供水人口阈值。日供水规模达到十立方米或供水人口达到一百人即满足集中式工程数值门槛，集中式工程达到一千立方米或一万人即属于规模化工程，分散式工程须低于两个集中式数值门槛 -/
def meetsCentralSupplyThreshold (dailyVolume population : Nat) : Bool :=
  decide (10 ≤ dailyVolume) || decide (100 ≤ population)

def meetsDispersedSupplyThreshold (dailyVolume population : Nat) : Bool :=
  decide (dailyVolume < 10) && decide (population < 100)

def isLargeCentralSupply (central : Bool) (dailyVolume population : Nat) : Bool :=
  central && (decide (1000 ≤ dailyVolume) || decide (10000 ≤ population))

def isSmallCentralSupply (central : Bool) (dailyVolume population : Nat) : Bool :=
  central && decide (dailyVolume < 1000) && decide (population < 10000)

theorem populationCutoffExcludesDispersed (dailyVolume : Nat) :
    meetsDispersedSupplyThreshold dailyVolume 100 = false := by
  unfold meetsDispersedSupplyThreshold
  cases decide (dailyVolume < 10) <;> decide

example : meetsCentralSupplyThreshold 10 0 = true := by decide
example : meetsDispersedSupplyThreshold 9 99 = true := by decide
example : meetsDispersedSupplyThreshold 10 99 = false := by decide
example : isLargeCentralSupply true 999 10000 = true := by decide
example : isSmallCentralSupply true 1000 9999 = false := by decide

end LocalLaw.«陕西省».«延安市».«延安市农村供水用水条例»
