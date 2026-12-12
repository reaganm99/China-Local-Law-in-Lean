import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第十九条（节选）　在苏州园林内拍摄电影、电视，必须经该园林上级主管部门同意，
必经手续要求
-/
def check_86ca08137400_19 : Rule := ⟨"在苏州园林内拍摄电影、电视，", .duty, "该园林上级主管部门同意", .consent, ""⟩
theorem rule_86ca08137400_19 (e : Evidence) :
    review check_86ca08137400_19 e = .satisfied ↔ completed check_86ca08137400_19 e :=
  completed_iff check_86ca08137400_19 e
example : tests check_86ca08137400_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第二十三条（节选）　因城市建设等特殊情况确需进入的其他船舶，应当经地方海事管理机构同意后方可进入。
事前手续条件分支
-/
def check_633b3e8c3d07_23 : Rule := ⟨"因城市建设等特殊情况确需进入的其他船舶，", .prerequisite, "地方海事管理机构同意", .consent, "进入"⟩
theorem rule_633b3e8c3d07_23 (e : Evidence) :
    review check_633b3e8c3d07_23 e = .satisfied ↔ completed check_633b3e8c3d07_23 e :=
  completed_iff check_633b3e8c3d07_23 e
example : tests check_633b3e8c3d07_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
