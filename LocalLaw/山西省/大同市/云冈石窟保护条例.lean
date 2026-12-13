import Std

/- 《云冈石窟保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
-/

namespace LocalLaw.«山西省».«大同市».«云冈石窟保护条例»

/- 原文
第十三条　云冈石窟环境协调区内，不得新建、改建、扩建有环境污染的企业，不得建设光伏发电站、风力发电站等与云冈石窟不相协调的建筑物。
在云冈石窟环境协调区砍伐林木，应当经林业主管部门批准后实施。
-/

/- 第一款。在云冈石窟环境协调区内，新建、改建、扩建有环境污染的企业，或者建设与云冈石窟不相协调的建筑物，均属于该款禁止的建设。 -/
def prohibitedConstruction
    (inCoordinationZone enterpriseConstruction pollutingEnterprise
      incompatibleBuildingConstruction : Bool) : Bool :=
  inCoordinationZone &&
    ((enterpriseConstruction && pollutingEnterprise) || incompatibleBuildingConstruction)

theorem pollutingEnterpriseReconstructionIsProhibited (incompatibleBuildingConstruction : Bool) :
    prohibitedConstruction true true true incompatibleBuildingConstruction = true := by
  rfl

example : prohibitedConstruction true false false true = true := by decide
example : prohibitedConstruction false true true true = false := by decide
example : prohibitedConstruction true true false false = false := by decide

/- 原文
第三十二条　云冈石窟旅游门票收入应当全部上缴财政，主要用于云冈石窟文物保护。任何部门、单位或者个人不得侵占、挪用，使用情况接受财政、审计及市文物主管部门的监督。
-/

/- 第一句上缴财政部分。云冈石窟旅游门票收入须全部上缴财政，以同一货币单位比较应缴门票收入与其中已上缴财政的金额。 -/
def tourismTicketRevenueFullyRemitted (revenue remittedFromRevenue : Nat) : Prop :=
  remittedFromRevenue = revenue

theorem positiveUnremittedRevenueFailsFullRemittance (remitted outstanding : Nat)
    (h : 0 < outstanding) :
    ¬ tourismTicketRevenueFullyRemitted (remitted + outstanding) remitted := by
  unfold tourismTicketRevenueFullyRemitted
  exact Nat.ne_of_lt (Nat.lt_add_of_pos_right h)

example : tourismTicketRevenueFullyRemitted 100 100 := by rfl
example : ¬ tourismTicketRevenueFullyRemitted 100 99 := by
  unfold tourismTicketRevenueFullyRemitted
  decide

end LocalLaw.«山西省».«大同市».«云冈石窟保护条例»


/- 《云冈石窟保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
-/

namespace LocalLaw.«山西省».«大同市».«云冈石窟保护条例».Extra8

/- 原文
第八条　云冈石窟保护范围为以云冈石窟为中心，由内向外划分为保护区、建设控制地带和环境协调区。
-/

/- 全文。由内至外为保护区、建设控制地带和环境协调区。 -/
inductive HeritageZone8 where
  | protectedArea | constructionControl | environmentalCoordination
def zoneOrder8 : HeritageZone8 → Nat
  | .protectedArea => 0
  | .constructionControl => 1
  | .environmentalCoordination => 2
theorem controlZoneOutsideCore8 : zoneOrder8 .protectedArea < zoneOrder8 .constructionControl := by decide
example : zoneOrder8 .constructionControl < zoneOrder8 .environmentalCoordination := by decide
example : ¬ zoneOrder8 .environmentalCoordination < zoneOrder8 .constructionControl := by decide

/- 原文
第十条　云冈石窟建设控制地带：东至西梁中脊，南、西南至晋华宫矿铁路，北至鲁班窑石窟北侧—云冈变电站连线。
-/

/- 全文。建设控制地带以西梁中脊、晋华宫矿铁路及北侧法定连线为界。 -/
def insideConstructionControl10 (withinEastXiliangRidge withinRailwaySouthSouthwest withinNorthLink : Bool) : Bool := withinEastXiliangRidge && withinRailwaySouthSouthwest && withinNorthLink
theorem insideConstructionControl10Positive : insideConstructionControl10 true true true = true := rfl
example : insideConstructionControl10 true true true = true := rfl
example : insideConstructionControl10 true false true = false := rfl

/- 原文
第十一条　云冈石窟环境协调区：东至小站建成区西界，西至焦山石窟以西约一点五公里的十里河支流，南、北以十里河两岸丘陵冈顶的第一层山脊连线为界。
-/

/- 全文。环境协调区位于东侧建成区西界、西侧十里河支流及南北两岸首层山脊之间。 -/
def insideCoordinationZone11 (withinEastBuiltUpEdge withinWestTributary withinSouthRidge withinNorthRidge : Bool) : Bool := withinEastBuiltUpEdge && withinWestTributary && withinSouthRidge && withinNorthRidge
theorem insideCoordinationZone11Positive : insideCoordinationZone11 true true true true = true := rfl
example : insideCoordinationZone11 true true true true = true := rfl
example : insideCoordinationZone11 true true false true = false := rfl

end LocalLaw.«山西省».«大同市».«云冈石窟保护条例».Extra8
