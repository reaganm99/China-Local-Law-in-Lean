import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十七条（节选）　除法律、法规规定外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动。
禁止分支的明文例外
-/
def check_8f1bbb8eef54_47 : Rule :=
  ⟨"除法律、法规规定外，任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动。", "任何单位和个人不得强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试以及类似活动", "法律、法规规定", .ban⟩
theorem rule_8f1bbb8eef54_47 (e : Evidence) :
    (review check_8f1bbb8eef54_47 e = .setAside ↔ e.generalCase check_8f1bbb8eef54_47.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_8f1bbb8eef54_47.exception = .yes) ∧
    (e.generalCase check_8f1bbb8eef54_47.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_8f1bbb8eef54_47.exception = .no → review check_8f1bbb8eef54_47 e = active check_8f1bbb8eef54_47 e) :=
  ⟨exception_iff check_8f1bbb8eef54_47 e, ordinary check_8f1bbb8eef54_47 e⟩
example : tests check_8f1bbb8eef54_47 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
