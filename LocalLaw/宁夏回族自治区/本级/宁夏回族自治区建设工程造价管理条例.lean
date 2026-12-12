import Std

/- 《宁夏回族自治区建设工程造价管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区建设工程造价管理条例»

/- 原文
第十七条　全部使用国有资金投资或者国有资金投资占主导地位的建设工程，投资估算、设计概算经项目审批部门批准后，建设、设计单位不得擅自扩大建设规模，不得增加建设内容，不得提高建设标准。工程项目建设中确需调整的，应当经原审批部门批准。
-/

/- 国有资金工程调整。国有资金全额投入或占主导且投资估算和设计概算已经批准时，确需调整的应经原审批部门批准。 -/
def coveredAdjustment (fullyStateFunded stateDominant estimateApproved designEstimateApproved necessaryAdjustment : Bool) : Bool :=
  (fullyStateFunded || stateDominant) && estimateApproved && designEstimateApproved && necessaryAdjustment

def adjustmentComplies (covered originalAuthorityApproved : Bool) : Bool :=
  !covered || originalAuthorityApproved

theorem necessaryAdjustmentRequiresOriginalApproval
    (fullyStateFunded stateDominant : Bool)
    (funding : (fullyStateFunded || stateDominant) = true) :
    adjustmentComplies (coveredAdjustment fullyStateFunded stateDominant true true true) false = false := by
  simp [adjustmentComplies, coveredAdjustment, funding]

example : adjustmentComplies (coveredAdjustment false true true true true) true = true := by decide
example : adjustmentComplies (coveredAdjustment true false true true true) false = false := by decide

/- 原文
第二十四条　建设工程交付使用前应当办理工程结算手续。不办理工程结算手续的，工程不得交付使用。建设单位应当在签署工程竣工结算书之日起三十日内，向工程所在地县级以上人民政府建设行政主管部门报送工程结算信息。
政府投资建设项目推行施工过程结算，简化竣工结算。
-/

/- 工程结算及信息报送。交付前应办理结算，签署竣工结算书后应于三十日内向工程所在地有管辖权的建设行政主管部门报送信息。 -/
def deliveryAndFilingComply (settledBeforeDelivery localCompetentAuthority : Bool) (daysSinceSigning : Nat) : Prop :=
  settledBeforeDelivery = true ∧ localCompetentAuthority = true ∧ daysSinceSigning ≤ 30

theorem timelyFilingDoesNotReplaceSettlement (daysSinceSigning : Nat) :
    ¬ deliveryAndFilingComply false true daysSinceSigning := by
  simp [deliveryAndFilingComply]

example : deliveryAndFilingComply true true 30 := by unfold deliveryAndFilingComply; decide
example : ¬ deliveryAndFilingComply true true 31 := by unfold deliveryAndFilingComply; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区建设工程造价管理条例»
