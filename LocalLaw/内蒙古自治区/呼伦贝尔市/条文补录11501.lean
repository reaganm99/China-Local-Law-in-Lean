import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第十二条（节选）　核心区内，除依法履行保护、管理职责和经依法批准从事科学研究观测、调查活动的人员外，禁止任何单位和个人进入。
禁止分支的明文例外
-/
def check_f3c4a32e9515_12 : Rule :=
  ⟨"核心区内，除依法履行保护、管理职责和经依法批准从事科学研究观测、调查活动的人员外，禁止任何单位和个人进入。", "禁止任何单位和个人进入", "依法履行保护、管理职责和经依法批准从事科学研究观测、调查活动的人员", .ban⟩
theorem rule_f3c4a32e9515_12 (e : Evidence) :
    (review check_f3c4a32e9515_12 e = .setAside ↔ e.generalCase check_f3c4a32e9515_12.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f3c4a32e9515_12.exception = .yes) ∧
    (e.generalCase check_f3c4a32e9515_12.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f3c4a32e9515_12.exception = .no → review check_f3c4a32e9515_12 e = active check_f3c4a32e9515_12 e) :=
  ⟨exception_iff check_f3c4a32e9515_12 e, ordinary check_f3c4a32e9515_12 e⟩
example : tests check_f3c4a32e9515_12 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
