import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第二十三条（节选）　除绿地养护管理单位按照技术规范实施养护外，禁止任何单位和个人擅自修剪树木。
禁止分支的明文例外
-/
def check_1b4dd39acc1e_23 : Rule :=
  ⟨"除绿地养护管理单位按照技术规范实施养护外，禁止任何单位和个人擅自修剪树木。", "禁止任何单位和个人擅自修剪树木", "绿地养护管理单位按照技术规范实施养护", .ban⟩
theorem rule_1b4dd39acc1e_23 (e : Evidence) :
    (review check_1b4dd39acc1e_23 e = .setAside ↔ e.generalCase check_1b4dd39acc1e_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_1b4dd39acc1e_23.exception = .yes) ∧
    (e.generalCase check_1b4dd39acc1e_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_1b4dd39acc1e_23.exception = .no → review check_1b4dd39acc1e_23 e = active check_1b4dd39acc1e_23 e) :=
  ⟨exception_iff check_1b4dd39acc1e_23 e, ordinary check_1b4dd39acc1e_23 e⟩
example : tests check_1b4dd39acc1e_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
