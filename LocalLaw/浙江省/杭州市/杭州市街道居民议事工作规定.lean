import Std

/- 《杭州市街道居民议事工作规定》
杭州市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市街道居民议事工作规定»

/- 原文
第十二条　街道居民议事会可以就下列事项开展议事协商：
（一）街道民生实事项目；
（二）人大街道工委工作计划，街道办事处和区、县（市）人民政府有关部门、司法机关派驻街道工作机构工作计划，街道重大项目计划；
（三）街道预算草案及预算执行情况、国有资产管理情况、街道重大项目建设情况；
（四）辖区单位参与街道公共事务的情况；
（五）依照第十一条的规定征集并列入街道居民议事会会议或者专项议事活动的议题；
（六）人大街道工委认为需要讨论的其他事项。
-/

/- 第五项的议事协商范围。按第十一条征集的议题须列入会议或者专项议事活动，才满足第五项 -/
def fifthItemTopic (collected meeting special : Bool) : Prop :=
  collected = true ∧ (meeting = true ∨ special = true)

theorem unlistedTopicFailsFifthItem (collected : Bool) :
    ¬ fifthItemTopic collected false false := by
  intro h
  rcases h.2 with meeting | special
  · cases meeting
  · cases special

example : fifthItemTopic true false true := ⟨rfl, Or.inr rfl⟩
example : ¬ fifthItemTopic false true false := by
  intro h
  cases h.1

/- 原文
第十八条　街道居民议事会的活动经费，纳入街道预算。
街道居民议事会成员出席街道居民议事会会议或者参加专项议事活动，应当安排好本人的生产和工作，所在单位应当予以支持。
-/

/- 第二款的参会和专项活动安排。议事会成员参会或者参加专项活动时须安排好生产和工作，其所在单位须予以支持 -/
def participationDutiesMet (meeting special arranged employerSupport : Bool) : Prop :=
  (meeting = true ∨ special = true) → arranged = true ∧ employerSupport = true

theorem specialActivityRequiresEmployerSupport (meeting arranged : Bool) :
    ¬ participationDutiesMet meeting true arranged false := by
  intro h
  have bad := (h (Or.inr rfl)).2
  cases bad

example : participationDutiesMet false true true true := fun _ => ⟨rfl, rfl⟩
example : ¬ participationDutiesMet true false false true := by
  intro h
  have bad := (h (Or.inl rfl)).1
  cases bad

end LocalLaw.«浙江省».«杭州市».«杭州市街道居民议事工作规定»
