import Std

/- 《浙江省街道人大工作条例》
浙江省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
-/

namespace LocalLaw.«浙江省».«本级».«浙江省街道人大工作条例»

/- 原文
第七条　人大街道工委由主任、副主任和若干名委员组成。人大街道工委应当配备专职主任；经济比较发达或者人口较多的街道，应当配备专职副主任。
人大街道工委组成人员中应当有一定比例的县级人民代表大会代表。其中，主任应当依法推荐为县级人民代表大会代表的人选。
人大街道工委主任、副主任和委员，由县级人民代表大会常务委员会任免。
人大街道工委按照规定设立办事机构，办事机构可以与街道相关综合办事机构合署办公，并配备专职工作人员。
-/

/- 第一款专职主任和专职副主任的配备。主任须专职，经济比较发达或人口较多的街道还须配备专职副主任 -/
def staffingMeetsRule (developed populous fullTimeChair fullTimeDeputy : Bool) : Prop :=
  fullTimeChair = true ∧ ((developed = true ∨ populous = true) → fullTimeDeputy = true)

theorem no_deputy_requires_neither_trigger (developed populous : Bool)
    (h : staffingMeetsRule developed populous true false) :
    developed = false ∧ populous = false := by
  cases developed <;> cases populous <;> simp [staffingMeetsRule] at h ⊢

example : staffingMeetsRule false true true true := by simp [staffingMeetsRule]
example : ¬ staffingMeetsRule true false true false := by simp [staffingMeetsRule]
example : ¬ staffingMeetsRule false false false true := by simp [staffingMeetsRule]

/- 原文
第二十一条　人大街道工委干部的培养、选拔和任用应当纳入干部队伍建设总体规划。人大街道工委主任、副主任享受同一职务层次党政干部的同等待遇。
县级人民代表大会常务委员会举行会议时，不是常务委员会组成人员的人大街道工委主任应当列席常务委员会会议。
-/

/- 第二款主任列席县级人大常委会会议。县级人大常委会举行会议且主任不是常委会组成人员时，须列席 -/
def attendanceMeetsRule (countyCommitteeMeets committeeMember attends : Bool) : Prop :=
  (countyCommitteeMeets = true ∧ committeeMember = false) → attends = true

theorem absent_at_meeting_implies_committee_membership (committeeMember : Bool)
    (h : attendanceMeetsRule true committeeMember false) : committeeMember = true := by
  cases committeeMember <;> simp [attendanceMeetsRule] at h ⊢

example : attendanceMeetsRule true false true := by simp [attendanceMeetsRule]
example : ¬ attendanceMeetsRule true false false := by simp [attendanceMeetsRule]
example : attendanceMeetsRule false false false := by simp [attendanceMeetsRule]

end LocalLaw.«浙江省».«本级».«浙江省街道人大工作条例»
