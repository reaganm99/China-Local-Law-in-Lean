import Std

/- 《徐州市河道采砂管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2006-01-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市河道采砂管理条例»

/- 原文
第八条　水行政主管部门或者流域管理机构应当会同国土资源行政主管部门，依据河道采砂规划制定年度采砂方案。年度采砂方案包括采砂范围、开采深度、采砂量、采砂期限、作业方式、作业工具、沿岸堆砂场数量和布局、弃料清除和堆物复平要求等内容。
-/

/- 第一款。水行政主管部门或者流域管理机构会同国土资源行政主管部门，依据河道采砂规划制定年度方案。 -/
def annualMiningPlanPreparation (waterAuthority basinAgency jointWithLandAuthority basedOnMiningPlan : Bool) : Bool :=
  (waterAuthority || basinAgency) && jointWithLandAuthority && basedOnMiningPlan

theorem basinPlanRequiresJointDraftAndBasis (joint basis : Bool) :
    annualMiningPlanPreparation false true joint basis = (joint && basis) := rfl

example : annualMiningPlanPreparation false true true true = true := rfl
example : annualMiningPlanPreparation true false false true = false := rfl

/- 原文
第十条　河道采砂权实行有偿出让。
国土资源行政主管部门应当通过招标、拍卖、挂牌等公平竞争方式出让河道采砂权。
-/

/- 全文。采砂权应有偿出让，且国土资源行政主管部门须采用招标、拍卖、挂牌等公平竞争方式。 -/
inductive MiningRightsTransferMethod where
  | tender | auction | listing | otherFairCompetition | noncompetitive

def isCompetitiveMiningRightsTransfer : MiningRightsTransferMethod → Bool
  | .noncompetitive => false
  | _ => true

def compliantMiningRightsTransfer (compensated : Bool) (method : MiningRightsTransferMethod) : Bool :=
  compensated && isCompetitiveMiningRightsTransfer method

theorem auctionWithoutCompensationFails :
    compliantMiningRightsTransfer false .auction = false := rfl

example : compliantMiningRightsTransfer true .listing = true := rfl
example : compliantMiningRightsTransfer true .noncompetitive = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市河道采砂管理条例»
