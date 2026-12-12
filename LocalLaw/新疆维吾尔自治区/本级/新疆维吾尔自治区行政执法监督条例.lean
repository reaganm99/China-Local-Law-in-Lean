import Std

/- 《新疆维吾尔自治区行政执法监督条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-11-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区行政执法监督条例»

/- 原文
第十二条　县级以上人民政府及所属工作部门应当加强行政执法监督队伍建设，配备与行政执法监督工作相适应的行政执法监督人员。
行政执法监督人员应当具有法律职业资格或者熟悉有关法律、法规和规章，并具备相应工作能力。
-/

/- 监督人员资格。法律职业资格或熟悉相关规范，且须具备工作能力 -/
def supervisionQualified (legalQualification familiar capable : Bool) : Bool :=
  (legalQualification || familiar) && capable

theorem supervisionQualificationNeedsAbility (legalQualification familiar : Bool) :
    supervisionQualified legalQualification familiar false = false := by
  cases legalQualification <;> cases familiar <;> decide

example : supervisionQualified false true true = true := by decide
example : supervisionQualified true true false = false := by decide

/- 原文
第二十八条　被监督机关应当自收到《行政执法监督意见书》之日起三十日内整改落实，并向行政执法监督机关书面报告整改落实情况。
被监督机关对行政执法监督意见书有异议的，可以自收到行政执法监督意见书之日起十五日内，向行政执法监督机关申请复查，行政执法监督机关应当自收到申请之日起十五日内予以复查并答复。
-/

/- 整改报告和复查期限。收到意见书后三十日内整改并书面报告，有异议可在十五日内申请复查 -/
def rectificationReported (daysSinceReceipt : Nat) (rectified writtenReport : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 30) && rectified && writtenReport

def reviewRequestTimely (daysSinceReceipt : Nat) (disagrees : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 15) && disagrees

theorem lateReviewFails (days : Nat) (disagrees : Bool) (h : 15 < days) :
    reviewRequestTimely days disagrees = false := by
  simp [reviewRequestTimely, Nat.not_le_of_gt h]

example : rectificationReported 30 true true = true := by decide
example : rectificationReported 30 true false = false := by decide
example : reviewRequestTimely 15 true = true := by decide
example : reviewRequestTimely 16 true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区行政执法监督条例»
