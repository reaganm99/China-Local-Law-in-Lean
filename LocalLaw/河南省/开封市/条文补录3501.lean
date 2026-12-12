import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第九条（节选）　确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_fdace2a45291_9 : Rule := ⟨"确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_fdace2a45291_9 (e : Evidence) :
    review check_fdace2a45291_9 e = .satisfied ↔ completed check_fdace2a45291_9 e :=
  completed_iff check_fdace2a45291_9 e
example : tests check_fdace2a45291_9 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第二十八条（节选）　历史建筑应当保持和延续原有的使用功能，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市住房和城乡建设主管部门会同市文物行政主管部门批准，
必经手续要求
-/
def check_fdace2a45291_28 : Rule := ⟨"历史建筑应当保持和延续原有的使用功能，对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，", .duty, "市住房和城乡建设主管部门会同市文物行政主管部门批准", .approval, ""⟩
theorem rule_fdace2a45291_28 (e : Evidence) :
    review check_fdace2a45291_28 e = .satisfied ↔ completed check_fdace2a45291_28 e :=
  completed_iff check_fdace2a45291_28 e
example : tests check_fdace2a45291_28 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
