import Std

/- 《辽源市文明行为促进条例》
辽源市人民代表大会常务委员会 · 索引公布日 2020-12-07，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市文明行为促进条例»

/- 原文
第二十八条　国家机关、企事业单位、社会团体和基层群众性自治组织对于其工作场所、营业场所或服务区域内的不文明行为，应当予以劝阻；属于违法行为的，及时报告有关行政执法部门并协助取证。
-/

/- 单位对其场所内不文明行为的处理。有关单位应当劝阻，属于违法行为的还应及时报告并协助取证。 -/
def conductResponse (coveredEntity ownArea unlawful dissuaded reported assisted : Bool) : Prop :=
  coveredEntity = true ∧ ownArea = true ∧ dissuaded = true ∧
    (unlawful = true → reported = true ∧ assisted = true)
theorem unlawfulConductResponseIff (dissuaded reported assisted : Bool) :
    conductResponse true true true dissuaded reported assisted ↔
      dissuaded = true ∧ reported = true ∧ assisted = true := by
  simp [conductResponse]
example : conductResponse true true false true false false := by
  unfold conductResponse
  decide
example : ¬ conductResponse true true true true true false := by
  unfold conductResponse
  decide

/- 原文
第三十二条　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作提出意见和建议，对违反本条例的不文明行为和相关部门、单位不履行文明行为促进工作职责予以投诉、举报。负责处理投诉、举报的部门应当依法及时处理、答复，并为投诉、举报人保密。
-/

/- 投诉举报处理职责。负责部门依法及时处理和答复，并为投诉举报人保密。 -/
def complaintHandling (responsible lawfulTimelyHandling lawfulTimelyReply
    keptConfidential : Bool) : Prop :=
  responsible = true ∧ lawfulTimelyHandling = true ∧ lawfulTimelyReply = true ∧
    keptConfidential = true
theorem complaintHandlingWithPrivacyIff (handling reply confidentiality : Bool) :
    complaintHandling true handling reply confidentiality ↔
      handling = true ∧ reply = true ∧ confidentiality = true := by
  simp [complaintHandling]
example : complaintHandling true true true true := by
  unfold complaintHandling
  decide
example : ¬ complaintHandling true true true false := by
  unfold complaintHandling
  decide

/- 原文
第三十六条　违反本条例文明行为规定，情节恶劣、社会影响较大的，行政执法部门可以依法将单位或者个人不文明行为纳入信用记录，必要时可以向其上级主管部门或者所在单位通报。
-/

/- 严重不文明行为的信用记录和通报。违法且情节恶劣、社会影响较大时可依法纳入信用记录，必要时可向指定对象通报。 -/
def creditConductCase (violated egregious broadImpact : Bool) : Prop :=
  violated = true ∧ egregious = true ∧ broadImpact = true
def creditConductNotice (violated egregious broadImpact necessary eligibleRecipient : Bool) : Prop :=
  creditConductCase violated egregious broadImpact ∧ necessary = true ∧
    eligibleRecipient = true
theorem creditConductNoticeIff (necessary eligibleRecipient : Bool) :
    creditConductNotice true true true necessary eligibleRecipient ↔
      necessary = true ∧ eligibleRecipient = true := by
  simp [creditConductNotice, creditConductCase]
example : creditConductNotice true true true true true := by
  unfold creditConductNotice creditConductCase
  decide
example : ¬ creditConductNotice true true true false true := by
  unfold creditConductNotice creditConductCase
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市文明行为促进条例»


/- 《辽源市文明行为促进条例》
辽源市人民代表大会常务委员会 · 索引公布日 2020-12-07，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市文明行为促进条例».Extra18

/- 原文
第十八条　鼓励无偿献血及捐献造血干细胞、遗体、人体器官的行为。
-/

/- 捐献鼓励范围。鼓励无偿献血及捐献造血干细胞、遗体或人体器官。 -/
inductive DonationKind where
  | blood | hematopoieticStemCells | body | humanOrgan | other
def liaoyuanEncouragesDonation (kind : DonationKind) (unpaidBlood : Bool) : Bool :=
  match kind with
  | .blood => unpaidBlood
  | .hematopoieticStemCells | .body | .humanOrgan => true
  | .other => false
theorem liaoyuanBloodDonationEncouragementIff (unpaidBlood : Bool) :
    liaoyuanEncouragesDonation .blood unpaidBlood = true ↔ unpaidBlood = true := by rfl
example : liaoyuanEncouragesDonation .body true = true := by decide
example : liaoyuanEncouragesDonation .blood false = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市文明行为促进条例».Extra18
