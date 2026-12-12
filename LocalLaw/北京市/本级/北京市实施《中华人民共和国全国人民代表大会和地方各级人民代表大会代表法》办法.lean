import Std

/-
《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》 · 2014年1月22日通过，2026年7月31日修订，自公布之日起施行
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
-/

namespace LocalLaw.«北京市».«代表法实施»

/- 原文
第十三条　代表应当按时出席本级人民代表大会会议。因健康等特殊原因不能出席会议的，市和区人民代表大会代表应当向代表团团长书面请假并得到批准，乡、民族乡、镇的人民代表大会代表应当向人民代表大会主席或者副主席书面请假并得到批准。

人民代表大会会议期间，因健康等特殊原因临时不能出席本级人民代表大会全体会议、代表团全体会议、小组会议的，市和区人民代表大会代表应当书面请假，经代表团团长同意后报大会秘书长批准，乡、民族乡、镇的人民代表大会代表应当向人民代表大会主席或者副主席书面请假并得到批准。
-/

-- 限于因健康等特殊原因不能出席本级人民代表大会会议的代表。
inductive CongressLevel where
  | cityOrDistrict
  | township

@[reducible]
def absenceLeaveComplies (level : CongressLevel)
    (writtenRequestToDelegationHead headApproved writtenRequestToChair chairApproved : Bool) : Prop :=
  match level with
  | .cityOrDistrict => writtenRequestToDelegationHead = true ∧ headApproved = true
  | .township => writtenRequestToChair = true ∧ chairApproved = true

theorem leaveAuthoritiesByLevel (headRequest headApproval chairRequest chairApproval : Bool) :
    (absenceLeaveComplies .cityOrDistrict headRequest headApproval chairRequest chairApproval ↔
      headRequest = true ∧ headApproval = true) ∧
    (absenceLeaveComplies .township headRequest headApproval chairRequest chairApproval ↔
      chairRequest = true ∧ chairApproval = true) :=
  ⟨Iff.rfl, Iff.rfl⟩

example : absenceLeaveComplies .cityOrDistrict true true false false := by decide
example : absenceLeaveComplies .township false false true true := by decide
example : ¬ absenceLeaveComplies .township true true true false := by decide

/- 原文
第十九条　市和区人民代表大会会议期间，代表十人以上联名，有权依照法律规定的程序书面提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案。乡、民族乡、镇的人民代表大会会议期间，代表十人以上联名，有权依照法律规定的程序书面提出对本级人民政府的质询案。

质询案应当写明质询对象、质询的问题和内容。

质询案按照主席团的决定，由受质询机关的负责人在主席团会议、大会全体会议或者有关的专门委员会会议上口头答复，或者由受质询机关书面答复。在主席团会议或者有关的专门委员会会议上答复的，提出质询案的代表有权列席会议，发表意见。

提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
-/

-- 本模型只覆盖会议期间针对本级人民政府的质询案。
@[reducible]
def governmentInquiryMeetsArticle (signatories : Nat) (written procedureFollowed : Bool) : Prop :=
  10 ≤ signatories ∧ written = true ∧ procedureFollowed = true

theorem tenSignatoriesSuffice (signatories : Nat) :
    governmentInquiryMeetsArticle signatories true true ↔ 10 ≤ signatories := by
  simp [governmentInquiryMeetsArticle]

example : governmentInquiryMeetsArticle 10 true true := by decide
example : ¬ governmentInquiryMeetsArticle 9 true true := by decide
example : ¬ governmentInquiryMeetsArticle 10 false true := by decide

end LocalLaw.«北京市».«代表法实施»
