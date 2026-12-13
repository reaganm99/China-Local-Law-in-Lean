import Std

/-
《北京市农村股份合作企业暂行条例》 · 1996年9月6日通过，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
-/

namespace LocalLaw.«北京市».«农村股份合作企业»

/- 原文
第七条　农村股份合作企业不得向负无限责任的经济组织投资。向其他经济组织投资的，其投资总额不得超过本企业净资产的百分之五十；在投资后，接受被投资经济组织以利润转增的资本，其增加额不包括在内。

农村股份合作企业向其他经济组织投资、为合作股东或者他人提供经济担保，必须由理事会决定。
-/

-- 仅形式化对外投资的对象、投资上限及理事会决定。投资额不计投资后以被投资组织利润转增的资本。
@[reducible]
def investmentMeetsArticle
    (netAssets countedInvestment : Nat) (unlimitedLiability boardDecided : Bool) : Prop :=
  unlimitedLiability = false ∧ 2 * countedInvestment ≤ netAssets ∧ boardDecided = true

theorem investmentCapWithBoardDecision (netAssets countedInvestment : Nat) :
    investmentMeetsArticle netAssets countedInvestment false true ↔
      countedInvestment ≤ netAssets / 2 := by
  simp only [investmentMeetsArticle, and_true, true_and]
  omega

example : investmentMeetsArticle 101 50 false true := by decide
example : ¬ investmentMeetsArticle 101 51 false true := by decide
example : ¬ investmentMeetsArticle 100 50 true true := by decide
example : ¬ investmentMeetsArticle 100 50 false false := by decide

end LocalLaw.«北京市».«农村股份合作企业»


/- 《北京市农村股份合作企业暂行条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d7fe3416f7
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
-/

namespace LocalLaw.«北京市».«本级».«北京市农村股份合作企业暂行条例».Extra21

/- 原文
第二十一条　集体股是指合作社投资或者将集体资产折股后形成的由该合作社社员集体所有的股份，经社员大会或者社员代表会议同意，可以在本合作社内部转让，也可以向法人转让，但不得因转让股份而改变企业股份合作的性质。
-/

/- 集体股转让批准、受让方和性质限制。经社员大会或代表会议同意可内部或向法人转让，但不可改变股份合作性质 -/
def cooperativeCollectiveShareTransferConditions (collectiveShare memberAssemblyConsent delegateMeetingConsent internalTransferee legalPersonTransferee altersCooperativeNature : Bool) : Bool :=
  collectiveShare && (memberAssemblyConsent || delegateMeetingConsent) && (internalTransferee || legalPersonTransferee) && !altersCooperativeNature

theorem cooperativeCollectiveShareTransferConditionsBoundary :
    cooperativeCollectiveShareTransferConditions true true true true true false = true ∧ cooperativeCollectiveShareTransferConditions true true true true true true = false := by decide

example : cooperativeCollectiveShareTransferConditions true true true true true false = true := by decide
example : cooperativeCollectiveShareTransferConditions true true true true true true = false := by decide

/- 原文
第四十三条　公积金用于弥补亏损、增加股本、扩大生产经营和企业章程规定的其他用途。
-/

/- 企业公积金的适用用途。限于弥补亏损增加股本扩大生产经营或章程规定其他用途 -/
def enterpriseReserveFundUses (enterpriseReserveFund coversLoss capitalIncrease businessExpansion otherCharterPurpose : Bool) : Bool :=
  enterpriseReserveFund && (coversLoss || capitalIncrease || businessExpansion || otherCharterPurpose)

theorem enterpriseReserveFundUsesBoundary :
    enterpriseReserveFundUses true true true true true = true ∧ enterpriseReserveFundUses false true true true true = false := by decide

example : enterpriseReserveFundUses true true true true true = true := by decide
example : enterpriseReserveFundUses false true true true true = false := by decide

/- 原文
第四十四条　公益金用于本企业职工的集体福利。
-/

/- 公益金使用对象及目的。公益金用于本企业职工的集体福利 -/
def enterpriseWelfareFundUse (enterpriseWelfareFund ownEmployees collectiveWelfare : Bool) : Bool :=
  enterpriseWelfareFund && ownEmployees && collectiveWelfare

theorem enterpriseWelfareFundUseBoundary :
    enterpriseWelfareFundUse true true true = true ∧ enterpriseWelfareFundUse true true false = false := by decide

example : enterpriseWelfareFundUse true true true = true := by decide
example : enterpriseWelfareFundUse true true false = false := by decide

/- 原文
第四十五条　职工积累基金按照按劳分配原则，划归职工个人名下。
-/

/- 职工积累基金权属及分配原则。按劳分配并划归职工个人名下 -/
def employeeAccumulationFundAllocation (employeeAccumulationFund laborBasedAllocation creditedToEmployeeIndividually : Bool) : Bool :=
  employeeAccumulationFund && laborBasedAllocation && creditedToEmployeeIndividually

theorem employeeAccumulationFundAllocationBoundary :
    employeeAccumulationFundAllocation true true true = true ∧ employeeAccumulationFundAllocation true true false = false := by decide

example : employeeAccumulationFundAllocation true true true = true := by decide
example : employeeAccumulationFundAllocation true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市农村股份合作企业暂行条例».Extra21
