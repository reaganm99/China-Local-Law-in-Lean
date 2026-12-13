import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十七条（节选）　除依法批准的防洪、航道疏浚、水工设施维护、输水河道工程外，任何单位或者个人不得在大运河文化遗产保护规划划定的保护范围内进行破坏大运河文化遗产本体的工程建设。
禁止分支的明文例外
-/
def check_c277aa3a10cc_17 : Rule :=
  ⟨"除依法批准的防洪、航道疏浚、水工设施维护、输水河道工程外，任何单位或者个人不得在大运河文化遗产保护规划划定的保护范围内进行破坏大运河文化遗产本体的工程建设。", "任何单位或者个人不得在大运河文化遗产保护规划划定的保护范围内进行破坏大运河文化遗产本体的工程建设", "依法批准的防洪、航道疏浚、水工设施维护、输水河道工程", .ban⟩
theorem rule_c277aa3a10cc_17 (e : Evidence) :
    (review check_c277aa3a10cc_17 e = .setAside ↔ e.generalCase check_c277aa3a10cc_17.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_c277aa3a10cc_17.exception = .yes) ∧
    (e.generalCase check_c277aa3a10cc_17.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_c277aa3a10cc_17.exception = .no → review check_c277aa3a10cc_17 e = active check_c277aa3a10cc_17 e) :=
  ⟨exception_iff check_c277aa3a10cc_17 e, ordinary check_c277aa3a10cc_17 e⟩
example : tests check_c277aa3a10cc_17 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
