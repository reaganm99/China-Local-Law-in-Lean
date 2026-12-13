import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第十条（节选）　重点管理区内，除依法登记从事犬只经营活动的单位外，禁止其他单位饲养犬只。
禁止分支的明文例外
-/
def check_15b3136bd09d_10 : Rule :=
  ⟨"重点管理区内，除依法登记从事犬只经营活动的单位外，禁止其他单位饲养犬只。", "禁止其他单位饲养犬只", "依法登记从事犬只经营活动的单位", .ban⟩
theorem rule_15b3136bd09d_10 (e : Evidence) :
    (review check_15b3136bd09d_10 e = .setAside ↔ e.generalCase check_15b3136bd09d_10.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_15b3136bd09d_10.exception = .yes) ∧
    (e.generalCase check_15b3136bd09d_10.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_15b3136bd09d_10.exception = .no → review check_15b3136bd09d_10 e = active check_15b3136bd09d_10 e) :=
  ⟨exception_iff check_15b3136bd09d_10 e, ordinary check_15b3136bd09d_10 e⟩
example : tests check_15b3136bd09d_10 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
