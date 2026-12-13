import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二条（节选）　本条例适用于本市行政区域内的排水和污水处理及相关的规划、建设、运行、管理和维护等活动，但农业生产排水和水利排灌除外。
适用范围的明文例外
-/
def check_dab99ad0a425_2 : Rule :=
  ⟨"本条例适用于本市行政区域内的排水和污水处理及相关的规划、建设、运行、管理和维护等活动，但农业生产排水和水利排灌除外。", "本条例适用于本市行政区域内的排水和污水处理及相关的规划、建设、运行、管理和维护等活动", "农业生产排水和水利排灌", .scope⟩
theorem rule_dab99ad0a425_2 (e : Evidence) :
    (review check_dab99ad0a425_2 e = .setAside ↔ e.generalCase check_dab99ad0a425_2.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_dab99ad0a425_2.exception = .yes) ∧
    (e.generalCase check_dab99ad0a425_2.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_dab99ad0a425_2.exception = .no → review check_dab99ad0a425_2 e = active check_dab99ad0a425_2 e) :=
  ⟨exception_iff check_dab99ad0a425_2 e, ordinary check_dab99ad0a425_2 e⟩
example : tests check_dab99ad0a425_2 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .withinScope, .withinScope, .withinScope] := by rfl

end LocalLaw.Supplement
