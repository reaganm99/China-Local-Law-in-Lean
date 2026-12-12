import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十二条（节选）　确需修改的，规划的组织编制机关应当向原审批机关提出报告，经批准后，方可编制修改方案。
事前手续条件分支
-/
def check_f9f1e2a64f0d_12 : Rule := ⟨"确需修改的，规划的组织编制机关应当向原审批机关提出报告，", .prerequisite, "批准", .approval, "编制修改方案"⟩
theorem rule_f9f1e2a64f0d_12 (e : Evidence) :
    review check_f9f1e2a64f0d_12 e = .satisfied ↔ completed check_f9f1e2a64f0d_12 e :=
  completed_iff check_f9f1e2a64f0d_12 e
example : tests check_f9f1e2a64f0d_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十三条（节选）　因科学研究的需要，必须进入核心区从事科学研究观测、调查活动的，应当事先向小秦岭保护区管理机构提交申请和活动计划，并经省林业行政主管部门批准后，方可进入。
事前手续条件分支
-/
def check_c3e40b26f7a9_13 : Rule := ⟨"因科学研究的需要，必须进入核心区从事科学研究观测、调查活动的，应当事先向小秦岭保护区管理机构提交申请和活动计划，并", .prerequisite, "省林业行政主管部门批准", .approval, "进入"⟩
theorem rule_c3e40b26f7a9_13 (e : Evidence) :
    review check_c3e40b26f7a9_13 e = .satisfied ↔ completed check_c3e40b26f7a9_13 e :=
  completed_iff check_c3e40b26f7a9_13 e
example : tests check_c3e40b26f7a9_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
