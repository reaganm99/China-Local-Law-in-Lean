import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十六条（节选）　修改已批准的城市设计，组织编制机关应当对修改的必要性进行论证，并向原审批机关提出申请，经同意后方可进行修改。
事前手续条件分支
-/
def check_6b1adc7dcc75_16 : Rule := ⟨"修改已批准的城市设计，组织编制机关应当对修改的必要性进行论证，并向原审批机关提出申请，", .prerequisite, "同意", .consent, "进行修改"⟩
theorem rule_6b1adc7dcc75_16 (e : Evidence) :
    review check_6b1adc7dcc75_16 e = .satisfied ↔ completed check_6b1adc7dcc75_16 e :=
  completed_iff check_6b1adc7dcc75_16 e
example : tests check_6b1adc7dcc75_16 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十二条（节选）　临时堆放物料，搭建临时性的建筑物、构筑物或者其他设施的，应当向城镇容貌和环境卫生行政主管部门提出申请，经审查同意后方可按照规定办理相关手续。
事前手续条件分支
-/
def check_2db1b8a357d7_22 : Rule := ⟨"临时堆放物料，搭建临时性的建筑物、构筑物或者其他设施的，应当向城镇容貌和环境卫生行政主管部门提出申请，", .prerequisite, "审查同意", .examinationConsent, "按照规定办理相关手续"⟩
theorem rule_2db1b8a357d7_22 (e : Evidence) :
    review check_2db1b8a357d7_22 e = .satisfied ↔ completed check_2db1b8a357d7_22 e :=
  completed_iff check_2db1b8a357d7_22 e
example : tests check_2db1b8a357d7_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
