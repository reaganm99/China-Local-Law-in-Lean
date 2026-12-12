import Std

/-!
《银川市电梯使用安全条例》 · 2018年6月27日通过，2018年9月14日宁夏回族自治区人大常委会批准
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1

第24条　市场监督管理部门应在二十四小时内处理电梯使用安全投诉举报，并在四十八小时内告知处理结果。

以已受理的电梯使用安全投诉举报为对象，输入为自受理起至处理、告知结果分别经过的小时数。
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«电梯使用安全»

/- 原文 · 第二十四条（全文）
第二十四条  市场监督管理部门应当建立电梯使用安全投诉举报制度，公布投诉举报电话、信箱或者电子邮件地址，受理投诉举报，并在二十四小时内予以处理，在四十八小时内将处理结果告知投诉举报人。
-/
def meetsDeadlines (handlingHours noticeHours : Nat) : Prop :=
  handlingHours ≤ 24 ∧ noticeHours ≤ 48

theorem notice_at_deadline_iff (handlingHours : Nat) :
    meetsDeadlines handlingHours 48 ↔ handlingHours ≤ 24 := by
  simp [meetsDeadlines]

example : meetsDeadlines 24 48 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 24 49 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 25 48 := by unfold meetsDeadlines; decide

end LocalLaw.«宁夏回族自治区».«银川市».«电梯使用安全»
