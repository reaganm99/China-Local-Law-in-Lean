import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第二条（节选）　持有本市常住户口的城乡居民，凡共同生活的家庭成员人均收入低于户籍地城乡居民最低生活保障标准的，均有申请获得最低生活保障的权利。
明文权利的行使记录
-/
def check_70a9780dd790_2 : Rule :=
  ⟨"持有本市常住户口的城乡居民，凡共同生活的家庭成员人均收入低于户籍地城乡居民最低生活保障标准的，", "本分句依上下文确定的适用主体", "", "申请获得最低生活保障", .right⟩
theorem rule_70a9780dd790_2 (e : Evidence) :
    review check_70a9780dd790_2 e = outcome check_70a9780dd790_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_70a9780dd790_2.context = .yes ∧ e.party check_70a9780dd790_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70a9780dd790_2.action = .yes ∧ qualification check_70a9780dd790_2 e = .yes :=
  review_iff check_70a9780dd790_2 e
example : tests check_70a9780dd790_2 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
