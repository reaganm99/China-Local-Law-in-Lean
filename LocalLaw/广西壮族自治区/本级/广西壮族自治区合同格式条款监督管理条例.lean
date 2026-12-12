import Std

/- 《广西壮族自治区合同格式条款监督管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区合同格式条款监督管理条例»

/- 原文
第十四条　合同提供方对市场监督管理部门提出的修改意见函有异议的，应当自收到修改意见函之日起十个工作日内提出书面异议，并可以要求听证。
书面异议应当包括异议的理由和依据。要求听证的，应当说明理由。
-/

/- 合同提供方收到修改意见函后提出异议。有异议的，应在十个工作日内书面提出并列明理由和依据；要求听证的，还须说明请求听证的理由。 -/
def objectionMeetsRequirements
    (hasObjection written objectionReasons objectionBasis
      requestsHearing hearingReasons : Bool) (workingDays : Nat) : Prop :=
  hasObjection = true ∧ written = true ∧ workingDays ≤ 10 ∧
    objectionReasons = true ∧ objectionBasis = true ∧
    (requestsHearing = true → hearingReasons = true)

theorem objection_hearingRequiresReasons (d : Nat) :
    ¬ objectionMeetsRequirements true true true true true false d := by
  simp [objectionMeetsRequirements]

example : objectionMeetsRequirements true true true true false false 10 := by
  unfold objectionMeetsRequirements
  decide

example : ¬ objectionMeetsRequirements true true true true true true 11 := by
  unfold objectionMeetsRequirements
  decide

/- 原文
第三十一条　违反本条例第十三条、第十七条规定，合同提供方未在规定期间内按照修改意见函或者书面答复对合同格式条款进行修改并继续使用的，由市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
-/

/- 未按期修改并继续使用合同格式条款的责令改正及罚款。违反第十三条或第十七条规定，未按期修改并继续使用的，责令限期改正；逾期不改正的，罚款一万元至五万元。 -/
def mustOrderCorrectionForContinuedUse
    (violatesArticle13Or17 missedRequiredRevision continuedUse : Bool) : Prop :=
  violatesArticle13Or17 = true ∧ missedRequiredRevision = true ∧ continuedUse = true

def continuedUseFinePermitted
    (violatesArticle13Or17 missedRequiredRevision continuedUse
      correctionDeadlineMissed : Bool) (yuan : Nat) : Prop :=
  mustOrderCorrectionForContinuedUse violatesArticle13Or17 missedRequiredRevision continuedUse ∧
    correctionDeadlineMissed = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000

theorem continuedUseFine_range (yuan : Nat) :
    continuedUseFinePermitted true true true true yuan ↔ 10000 ≤ yuan ∧ yuan ≤ 50000 := by
  simp [continuedUseFinePermitted, mustOrderCorrectionForContinuedUse]

example : continuedUseFinePermitted true true true true 50000 := by
  unfold continuedUseFinePermitted mustOrderCorrectionForContinuedUse
  decide

example : ¬ continuedUseFinePermitted true true true false 10000 := by
  unfold continuedUseFinePermitted mustOrderCorrectionForContinuedUse
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区合同格式条款监督管理条例»
