import Std

/- 《江苏省人民代表大会常务委员会议事规则》
江苏省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-07-29
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人民代表大会常务委员会议事规则»

/- 原文
第二十一条　提请常务委员会会议审议的议案，应当在会议召开十日前提交常务委员会。
临时召集的常务委员会会议不适用前款规定。
向常务委员会提出议案，应当同时提出议案文本和说明。
-/

/- 常委会会议议案的送交时间和文件。一般会议须提前至少十日提交议案；临时召集免于该期限，文本和说明仍须同时提交。 -/
def submissionMeetsArticle21
    (specialMeeting : Bool) (daysBefore : Nat)
    (textProvided explanationProvided : Bool) : Bool :=
  (specialMeeting || decide (10 ≤ daysBefore)) && textProvided && explanationProvided

theorem special_meeting_still_needs_explanation (daysBefore : Nat) (textProvided : Bool) :
    submissionMeetsArticle21 true daysBefore textProvided false = false := by
  simp [submissionMeetsArticle21]

example : submissionMeetsArticle21 false 10 true true = true := by decide
example : submissionMeetsArticle21 false 9 true true = false := by decide
example : submissionMeetsArticle21 true 0 true true = true := by decide

/- 原文
第四十四条　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其工作部门和省监察委员会、省高级人民法院、省人民检察院的质询案。
质询案必须写明质询对象、质询的问题和内容。
-/

/- 常委会组成人员书面联名质询。会议期间至少五名组成人员可以书面联名向常委会提出质询案，须写明条文范围内的质询对象、问题及内容。 -/
def inquirySubmissionMet
    (duringMeeting : Bool) (signers : Nat) (written submittedToCommittee : Bool)
    (listedTarget targetStated questionStated contentStated : Bool) : Bool :=
  decide (5 ≤ signers) && duringMeeting && written && submittedToCommittee &&
    listedTarget && targetStated && questionStated && contentStated

theorem fewer_than_five_members_fails (signers : Nat) (tooFew : signers < 5) :
    inquirySubmissionMet true signers true true true true true true = false := by
  have belowMinimum : ¬ 5 ≤ signers := Nat.not_le_of_lt tooFew
  simp [inquirySubmissionMet, belowMinimum]

example : inquirySubmissionMet true 5 true true true true true true = true := by decide
example : inquirySubmissionMet true 4 true true true true true true = false := by decide
example : inquirySubmissionMet true 5 true true true true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省人民代表大会常务委员会议事规则»
