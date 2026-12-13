import Std

/- 《秦皇岛市城镇排水与污水处理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市城镇排水与污水处理条例»

/- 原文
第十六条　公共排水与污水处理设施建设单位应当在竣工验收合格后，及时将公共排水与污水处理设施移交给城镇排水与污水处理主管部门，协议约定由建设单位运营管理的除外。
-/

/- 公共设施移交义务。公共设施竣工验收合格后应及时移交主管部门，协议约定由建设单位运营管理的除外 -/
def handoverRequired (publicFacility acceptancePassed builderOperatesByAgreement : Bool) : Bool :=
  publicFacility && acceptancePassed && !builderOperatesByAgreement

theorem operationAgreementExceptsHandover (publicFacility : Bool) :
    handoverRequired publicFacility true true = false := by
  cases publicFacility <;> decide

example : handoverRequired true true false = true := by decide
example : handoverRequired true false false = false := by decide
example : handoverRequired true true true = false := by decide

/- 原文
第十七条　从事工业、建筑、餐饮、医疗等活动产生污水的企业事业单位、其他生产经营者（以下简称排水户）向城镇排水设施排放污水的，应当向行政审批部门申请领取污水排入排水管网许可证。商业综合体、农贸市场以及其他集中管理的区域、建筑或者单位内有多个排水户的，可以由产权单位或者其委托的经营管理单位统一申请领取污水排入排水管网许可证。
已取得污水排入排水管网许可证的排水户，应当按照污水排入排水管网许可证确定的排水类别、总量、时限、排放口位置和数量、排放的污染物种类和浓度等要求排放污水。排水户排入排水管网的水质应当符合污水排入城镇下水道水质标准。
未取得污水排入排水管网许可证的排水户，不得向城镇排水设施排放污水。
城镇居民排放生活污水不需要申请领取污水排入排水管网许可证。
-/

/- 第一款集中管理场所统一申请资格。集中管理场所内有多个排水户的，产权单位或其委托的经营管理单位可统一申请许可证 -/
inductive UnifiedApplicant where
  | owner
  | entrustedOperator
  | other

def eligibleUnifiedApplicant : UnifiedApplicant → Bool
  | .owner | .entrustedOperator => true
  | .other => false

def unifiedApplicationAllowed
    (centrallyManaged : Bool) (dischargers : Nat) (applicant : UnifiedApplicant) : Prop :=
  centrallyManaged = true ∧ 2 ≤ dischargers ∧ eligibleUnifiedApplicant applicant = true

theorem unifiedApplicationConditions (dischargers : Nat) (applicant : UnifiedApplicant)
    (eligible : unifiedApplicationAllowed true dischargers applicant) :
    2 ≤ dischargers ∧ (applicant = .owner ∨ applicant = .entrustedOperator) := by
  refine ⟨eligible.2.1, ?_⟩
  cases applicant with
  | owner => exact Or.inl rfl
  | entrustedOperator => exact Or.inr rfl
  | other => have impossible : false = true := eligible.2.2
             cases impossible

example : unifiedApplicationAllowed true 2 .entrustedOperator := by
  unfold unifiedApplicationAllowed eligibleUnifiedApplicant
  decide
example : ¬ unifiedApplicationAllowed true 1 .owner := by
  unfold unifiedApplicationAllowed eligibleUnifiedApplicant
  decide
example : ¬ unifiedApplicationAllowed true 3 .other := by
  unfold unifiedApplicationAllowed eligibleUnifiedApplicant
  decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市城镇排水与污水处理条例»


/- 《秦皇岛市城镇排水与污水处理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市城镇排水与污水处理条例».Extra18

/- 原文
第十八条　排水户应当按照所排放的水污染物种类，按照国家有关规定建设相应的沉砂池、隔油池、毛发收集池、消毒池等污水预处理设施，并定期维护，保证正常运行。
-/

/- 全文。排水户应依法建相应的预处理设施并维护，保持正常运行。 -/
def pretreatmentDuty18 (discharger matchesPollutants followsNationalRules maintained functioning : Bool) : Bool := discharger && matchesPollutants && followsNationalRules && maintained && functioning
theorem pretreatmentDuty18Positive : pretreatmentDuty18 true true true true true = true := rfl
example : pretreatmentDuty18 true true true true true = true := rfl
example : pretreatmentDuty18 true true true false true = false := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市城镇排水与污水处理条例».Extra18
