import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十一条（节选）　确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_826390397154_31 : Rule := ⟨"确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_826390397154_31 (e : Evidence) :
    review check_826390397154_31 e = .satisfied ↔ completed check_826390397154_31 e :=
  completed_iff check_826390397154_31 e
example : tests check_826390397154_31 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第四十九条（节选）　建设单位采取非开挖路面施工方法的，应当提报施工组织设计，经城管部门审定后方可施工。
事前手续条件分支
-/
def check_764f5b15458f_49 : Rule := ⟨"建设单位采取非开挖路面施工方法的，应当提报施工组织设计，", .prerequisite, "城管部门审定", .decision, "施工"⟩
theorem rule_764f5b15458f_49 (e : Evidence) :
    review check_764f5b15458f_49 e = .satisfied ↔ completed check_764f5b15458f_49 e :=
  completed_iff check_764f5b15458f_49 e
example : tests check_764f5b15458f_49 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十八条（节选）　超过保管期限的档案，由保管档案的单位组织档案管理专业人员进行鉴定、登记造册，经单位负责人批准后，方可销毁。
事前手续条件分支
-/
def check_0dff670eab84_18 : Rule := ⟨"超过保管期限的档案，由保管档案的单位组织档案管理专业人员进行鉴定、登记造册，", .prerequisite, "单位负责人批准", .approval, "销毁"⟩
theorem rule_0dff670eab84_18 (e : Evidence) :
    review check_0dff670eab84_18 e = .satisfied ↔ completed check_0dff670eab84_18 e :=
  completed_iff check_0dff670eab84_18 e
example : tests check_0dff670eab84_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
