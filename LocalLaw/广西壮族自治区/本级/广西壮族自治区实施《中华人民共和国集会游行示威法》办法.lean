import Std

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 1990-06-22，施行日 1990-06-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国集会游行示威法》办法»

/- 原文
第八条　以国家机关、政党、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，必须经本单位负责人批准。向主管机关递交的集会、游行、示威申请书上必须有该单位负责人签名并加盖单位的公章，签名批准的单位负责人视为本单位组织或者参加集会、游行、示威的负责人。
-/

/- 以所列组织名义组织或者参加时的批准和申请书。须经单位负责人批准，递交的申请书须有负责人签名和单位公章。 -/
def unitApplicationComplies (approved signed sealed : Bool) : Bool :=
  approved && signed && sealed

theorem unitApplicationNeedsAll (approved signed sealed : Bool) :
    unitApplicationComplies approved signed sealed = true ↔
      approved = true ∧ signed = true ∧ sealed = true := by
  cases approved <;> cases signed <;> cases sealed <;> decide

example : unitApplicationComplies true true true = true := by decide
example : unitApplicationComplies true true false = false := by decide

/- 原文
第十三条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到通知之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。
-/

/- 不服不许可决定时的复议期限。负责人自接到通知之日起三日内向同级人民政府申请复议，政府自接到复议申请书之日起三日内决定。 -/
def reviewProcedureComplies (sameLevelGovernment : Bool)
    (applicationElapsed decisionElapsed : Nat) : Prop :=
  sameLevelGovernment = true ∧ applicationElapsed ≤ 3 ∧ decisionElapsed ≤ 3

theorem reviewNeedsBothDeadlines {sameLevelGovernment : Bool}
    {applicationElapsed decisionElapsed : Nat}
    (h : reviewProcedureComplies sameLevelGovernment applicationElapsed decisionElapsed) :
    applicationElapsed ≤ 3 ∧ decisionElapsed ≤ 3 := h.2

example : reviewProcedureComplies true 3 3 := by unfold reviewProcedureComplies; decide
example : ¬ reviewProcedureComplies true 3 4 := by unfold reviewProcedureComplies; decide
example : ¬ reviewProcedureComplies false 1 1 := by unfold reviewProcedureComplies; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国集会游行示威法》办法»
