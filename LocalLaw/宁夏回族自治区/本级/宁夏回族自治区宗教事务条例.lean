import Std

/- 《宁夏回族自治区宗教事务条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区宗教事务条例»

/- 原文
第十七条　宗教活动场所的筹备设立事项，应当在批准的筹备设立期限内完成。筹备设立期限一般不超过五年。
未在批准期限内完成宗教活动场所筹备设立事项的，经筹备设立批准机关同意后可以延长，延长期限不超过二年。在延长期限内仍未完成的，由筹备设立批准机关注销行政许可。提出筹备设立申请的宗教团体应当做好相关善后事宜。
-/

/- 宗教活动场所筹备设立期限延长。原批准期限内未完成的，经原批准机关同意可延长，延长期限不超过二年。 -/
def preparationExtension (unfinished approved : Bool) (years : Nat) : Prop :=
  unfinished = true ∧ approved = true ∧ years ≤ 2

theorem extension_at_most_two_years (unfinished approved : Bool) (years : Nat)
    (h : preparationExtension unfinished approved years) : years ≤ 2 :=
  h.2.2

example : preparationExtension true true 2 := by
  unfold preparationExtension
  decide
example : ¬ preparationExtension true false 1 := by
  unfold preparationExtension
  decide
example : ¬ preparationExtension true true 3 := by
  unfold preparationExtension
  decide

/- 原文
第十九条　宗教活动场所因合并、自行解散等终止的，或者变更名称、地址、负责人等登记内容的，应当到原登记机关办理相应的注销或者变更登记手续。宗教活动场所办理注销变更登记手续后应当向所在地宗教团体告知注销变更情况。
宗教活动场所未按照规定办理注销登记手续，在原登记管理机关告知后十五个工作日内仍未依法办理的，原登记管理机关应当协调所在地宗教团体依法予以注销登记。
-/

/- 未办注销登记时原登记管理机关的协调义务。应办注销而未办，经原登记管理机关告知且十五个工作日内仍未依法办理时，应协调所在地宗教团体依法注销。 -/
def cancellationCoordination (overdueAtNotice notified stillUnfiled : Bool)
    (workdaysSinceNotice : Nat) : Prop :=
  overdueAtNotice = true ∧ notified = true ∧ stillUnfiled = true ∧
    15 ≤ workdaysSinceNotice

theorem coordination_requires_notice (overdueAtNotice stillUnfiled : Bool) (days : Nat) :
    ¬ cancellationCoordination overdueAtNotice false stillUnfiled days := by
  intro h
  cases h.2.1

example : cancellationCoordination true true true 15 := by
  unfold cancellationCoordination
  decide
example : ¬ cancellationCoordination true true true 14 := by
  unfold cancellationCoordination
  decide
example : ¬ cancellationCoordination true true false 16 := by
  unfold cancellationCoordination
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区宗教事务条例»
