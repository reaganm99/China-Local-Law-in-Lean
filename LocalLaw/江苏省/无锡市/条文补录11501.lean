import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十五条（节选）　全体业主共有以外的其他汽车库（位），除法律另有规定外，可以登记为建设单位所有。
选择分支的明文例外
-/
def check_adf5ac18c003_25 : Rule :=
  ⟨"全体业主共有以外的其他汽车库（位），除法律另有规定外，可以登记为建设单位所有。", "可以登记为建设单位所有", "法律另有规定", .option⟩
theorem rule_adf5ac18c003_25 (e : Evidence) :
    (review check_adf5ac18c003_25 e = .setAside ↔ e.generalCase check_adf5ac18c003_25.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_adf5ac18c003_25.exception = .yes) ∧
    (e.generalCase check_adf5ac18c003_25.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_adf5ac18c003_25.exception = .no → review check_adf5ac18c003_25 e = active check_adf5ac18c003_25 e) :=
  ⟨exception_iff check_adf5ac18c003_25 e, ordinary check_adf5ac18c003_25 e⟩
example : tests check_adf5ac18c003_25 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二条（节选）　本条例适用于本市行政区域内的排水及相关的规划、建设、运行、维护和管理等活动，但农业生产排水和水利排灌除外。
适用范围的明文例外
-/
def check_949201351e5f_2 : Rule :=
  ⟨"本条例适用于本市行政区域内的排水及相关的规划、建设、运行、维护和管理等活动，但农业生产排水和水利排灌除外。", "本条例适用于本市行政区域内的排水及相关的规划、建设、运行、维护和管理等活动", "农业生产排水和水利排灌", .scope⟩
theorem rule_949201351e5f_2 (e : Evidence) :
    (review check_949201351e5f_2 e = .setAside ↔ e.generalCase check_949201351e5f_2.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_949201351e5f_2.exception = .yes) ∧
    (e.generalCase check_949201351e5f_2.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_949201351e5f_2.exception = .no → review check_949201351e5f_2 e = active check_949201351e5f_2 e) :=
  ⟨exception_iff check_949201351e5f_2 e, ordinary check_949201351e5f_2 e⟩
example : tests check_949201351e5f_2 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .withinScope, .withinScope, .withinScope] := by rfl

end LocalLaw.Supplement
