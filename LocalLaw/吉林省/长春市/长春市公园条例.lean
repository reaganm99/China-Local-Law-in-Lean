import Std

/-!
《长春市公园条例》 · 2013年6月28日通过，2013年9月27日批准，2021年10月29日修正，2021年11月25日批准，国家库索引公布日2021年12月3日
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8

第32条　公园应当每日开放；因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前公示。

模型仅形式化闭园提前公示要求。闭园原因是否属于条文情形由外部核定，时长以整秒计。
-/

namespace LocalLaw.«吉林省».«长春市».«公园»

/- 原文 · 第三十二条（全文）
第三十二条　公园应当每日开放。因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前予以公示。
-/
def meetsNoticeRequirement (qualifyingClosure : Bool)
    (seconds : Nat) (noticeGivenInAdvance : Bool) : Prop :=
  (qualifyingClosure = true ∧ 86400 < seconds) → noticeGivenInAdvance = true

theorem long_closure_requires_advance_notice (seconds : Nat) (h : 86400 < seconds)
    (noticeGivenInAdvance : Bool)
    (meets : meetsNoticeRequirement true seconds noticeGivenInAdvance) :
    noticeGivenInAdvance = true :=
  meets ⟨rfl, h⟩

example : meetsNoticeRequirement true 86400 false := by unfold meetsNoticeRequirement; decide
example : ¬ meetsNoticeRequirement true 86401 false := by unfold meetsNoticeRequirement; decide
example : meetsNoticeRequirement true 86401 true := by unfold meetsNoticeRequirement; decide

end LocalLaw.«吉林省».«长春市».«公园»
