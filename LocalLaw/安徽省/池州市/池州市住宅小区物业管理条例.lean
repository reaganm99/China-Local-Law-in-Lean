import Std

/- 《池州市住宅小区物业管理条例》
池州市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
-/

namespace LocalLaw.«安徽省».«池州市».«池州市住宅小区物业管理条例»

/- 原文
第二十条　业主大会、业主委员会作出的决定违反法律、法规的，县区住房和城乡建设主管部门或者街道办事处、乡镇人民政府应当责令限期改正或者予以撤销，并通告全体业主。
业主大会、业主委员会不依法履行职责或者作出的决定侵害业主合法权益的，县区住房和城乡建设主管部门或者街道办事处、乡镇人民政府应当责令限期改正，受侵害的业主也可以依法请求人民法院撤销决定。
-/

/- 违法决定的行政纠正。业主大会或业主委员会决定违反法律法规时，主管机关应责令限期改正或者撤销，并通告全体业主。 -/
def unlawfulDecisionResponse
    (ownersBody violatesLaw correctionOrder revocation noticeAll : Bool) : Prop :=
  (ownersBody = true ∧ violatesLaw = true) →
    (correctionOrder = true ∨ revocation = true) ∧ noticeAll = true

theorem unlawfulDecisionRequiresActionAndNotice
    {correctionOrder revocation noticeAll : Bool}
    (response : unlawfulDecisionResponse true true correctionOrder revocation noticeAll) :
    (correctionOrder = true ∨ revocation = true) ∧ noticeAll = true :=
  response ⟨rfl, rfl⟩

example : unlawfulDecisionResponse true true false true true := by
  unfold unlawfulDecisionResponse
  decide
example : ¬ unlawfulDecisionResponse true true true false false := by
  unfold unlawfulDecisionResponse
  decide

/- 原文
第四十条　物业管理区域内共有部分的水、电费用需要分摊的，物业服务企业应当按照收费周期及时向业主公开用量、单价、金额等情况，由业主按照约定方式分摊；没有约定或者约定不明确的，按照业主专有部分面积所占比例分摊。
-/

/- 共有水电费用分摊方式。共有水电费用需分摊时按明确约定分摊，未约定或约定不明则按专有部分面积占比。 -/
inductive UtilityAllocation where
  | agreedMethod
  | exclusiveAreaShare
  deriving DecidableEq

def sharedUtilityAllocation (needsAllocation hasAgreement clearAgreement : Bool) :
    Option UtilityAllocation :=
  if needsAllocation then
    some (if hasAgreement && clearAgreement then .agreedMethod else .exclusiveAreaShare)
  else none

theorem unclearOrMissingAgreementUsesAreaShare
    (hasAgreement clearAgreement : Bool)
    (fallback : hasAgreement = false ∨ clearAgreement = false) :
    sharedUtilityAllocation true hasAgreement clearAgreement = some .exclusiveAreaShare := by
  cases fallback with
  | inl missing => simp [sharedUtilityAllocation, missing]
  | inr unclear => simp [sharedUtilityAllocation, unclear]

example : sharedUtilityAllocation true false true = some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation true true false = some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation true true true ≠ some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation false false false = none := by decide

end LocalLaw.«安徽省».«池州市».«池州市住宅小区物业管理条例»
