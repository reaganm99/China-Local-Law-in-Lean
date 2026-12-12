import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第十七条（节选）　确需修改的，规划的组织编制机关应当向原审批机关提出报告，经批准后，方可编制修改方案。
事前手续条件分支
-/
def check_ef7065c37e97_17 : Rule := ⟨"确需修改的，规划的组织编制机关应当向原审批机关提出报告，", .prerequisite, "批准", .approval, "编制修改方案"⟩
theorem rule_ef7065c37e97_17 (e : Evidence) :
    review check_ef7065c37e97_17 e = .satisfied ↔ completed check_ef7065c37e97_17 e :=
  completed_iff check_ef7065c37e97_17 e
example : tests check_ef7065c37e97_17 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二十条（节选）　因建设项目施工需要临时向排水设施排放地下水或者施工废水的，应当提前向排水主管部门申报，经批准后方可排放。
事前手续条件分支
-/
def check_667813961dc9_20 : Rule := ⟨"因建设项目施工需要临时向排水设施排放地下水或者施工废水的，应当提前向排水主管部门申报，", .prerequisite, "批准", .approval, "排放"⟩
theorem rule_667813961dc9_20 (e : Evidence) :
    review check_667813961dc9_20 e = .satisfied ↔ completed check_667813961dc9_20 e :=
  completed_iff check_667813961dc9_20 e
example : tests check_667813961dc9_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
