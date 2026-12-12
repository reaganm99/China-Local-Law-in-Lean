import Std

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 1997-10-17
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国集会游行示威法》办法»

/- 原文
第八条　凡以国家机关、政党、社会团体、企业事业单位名义申请组织或参加集会、游行、示威的，必须经该单位负责人批准，在申请书上签名，并加盖单位公章。组织集会、游行、示威单位签名的负责人即为集会、游行、示威的负责人。
-/

/- 以单位名义申请的手续。以所列单位名义申请组织或参加时，须经单位负责人批准，由其在申请书上签名，并加盖单位公章。 -/
def organizationalApplicationFormalities (inOrganizationName approved signed sealed : Bool) : Prop :=
  inOrganizationName = true → approved = true ∧ signed = true ∧ sealed = true

theorem organizationalApplicationRequiresSeal (approved signed : Bool)
    (compliant : organizationalApplicationFormalities true approved signed false) : False := by
  have sealProof := (compliant rfl).2.2
  cases sealProof

example : organizationalApplicationFormalities true true true true := by
  simp [organizationalApplicationFormalities]

example : ¬ organizationalApplicationFormalities true true true false := by
  simp [organizationalApplicationFormalities]

/- 原文
第十条　集会、游行、示威的负责人，对主管机关不许可集会、游行、示威决定不服的，可以自接到决定通知之日起三日内，向同级人民政府申请复议。人民政府应当在接到申请复议书之日起三日内作出决定。
-/

/- 行政复议两项期限。负责人不服不许可决定的，可自收到通知起三日内向同级人民政府申请复议；人民政府须在收到申请书起三日内作出决定。 -/
def reviewProcedureTimely (sameLevelGovernment : Bool)
    (daysFromNoticeToApplication daysFromReceiptToDecision : Nat) : Prop :=
  sameLevelGovernment = true ∧ daysFromNoticeToApplication ≤ 3 ∧ daysFromReceiptToDecision ≤ 3

theorem reviewPeriodsSumAtMostSix {sameLevel : Bool} {applicationDays decisionDays : Nat}
    (timely : reviewProcedureTimely sameLevel applicationDays decisionDays) :
    applicationDays + decisionDays ≤ 6 :=
  Nat.add_le_add timely.2.1 timely.2.2

example : reviewProcedureTimely true 3 3 := by
  unfold reviewProcedureTimely
  decide

example : ¬ reviewProcedureTimely true 2 4 := by
  unfold reviewProcedureTimely
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国集会游行示威法》办法»
