import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第十六条（节选）　需要更新采伐公路用地范围内的护路林的，应当向交通运输主管部门提出申请，经批准后方可更新采伐，
事前手续条件分支
-/
def check_2dc39b38b2df_16 : Rule := ⟨"需要更新采伐公路用地范围内的护路林的，应当向交通运输主管部门提出申请，", .prerequisite, "批准", .approval, "更新采伐"⟩
theorem rule_2dc39b38b2df_16 (e : Evidence) :
    review check_2dc39b38b2df_16 e = .satisfied ↔ completed check_2dc39b38b2df_16 e :=
  completed_iff check_2dc39b38b2df_16 e
example : tests check_2dc39b38b2df_16 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十九条（节选）　在可迁移的地震监测设施的观测环境保护范围内进行国家重点工程建设，需要迁移地震监测设施的，按照国家有关规定经有关部门批准后方可迁移，
事前手续条件分支
-/
def check_ea48909bb21a_19 : Rule := ⟨"在可迁移的地震监测设施的观测环境保护范围内进行国家重点工程建设，需要迁移地震监测设施的，按照国家有关规定", .prerequisite, "有关部门批准", .approval, "迁移"⟩
theorem rule_ea48909bb21a_19 (e : Evidence) :
    review check_ea48909bb21a_19 e = .satisfied ↔ completed check_ea48909bb21a_19 e :=
  completed_iff check_ea48909bb21a_19 e
example : tests check_ea48909bb21a_19 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十二条（节选）　镇、乡人民政府组织编制的村庄规划，应当经村民会议或者村民代表会议讨论同意，
必经手续要求
-/
def check_7633544400d9_12 : Rule := ⟨"镇、乡人民政府组织编制的村庄规划，", .duty, "村民会议或者村民代表会议讨论同意", .consent, ""⟩
theorem rule_7633544400d9_12 (e : Evidence) :
    review check_7633544400d9_12 e = .satisfied ↔ completed check_7633544400d9_12 e :=
  completed_iff check_7633544400d9_12 e
example : tests check_7633544400d9_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
