import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第二十一条（节选）　供热单位转让供热设施经营权的，应当向供热行政主管部门提出申请，经批准后，方可办理转让手续；
事前手续条件分支
-/
def check_428261599381_21 : Rule := ⟨"供热单位转让供热设施经营权的，应当向供热行政主管部门提出申请，", .prerequisite, "批准", .approval, "办理转让手续"⟩
theorem rule_428261599381_21 (e : Evidence) :
    review check_428261599381_21 e = .satisfied ↔ completed check_428261599381_21 e :=
  completed_iff check_428261599381_21 e
example : tests check_428261599381_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十二条（节选）　利用城镇段的河道（段）护堤地，必须经有管辖权的水行政主管部门审查同意。
必经手续要求
-/
def check_094012389146_12 : Rule := ⟨"利用城镇段的河道（段）护堤地，", .duty, "有管辖权的水行政主管部门审查同意", .examinationConsent, ""⟩
theorem rule_094012389146_12 (e : Evidence) :
    review check_094012389146_12 e = .satisfied ↔ completed check_094012389146_12 e :=
  completed_iff check_094012389146_12 e
example : tests check_094012389146_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
