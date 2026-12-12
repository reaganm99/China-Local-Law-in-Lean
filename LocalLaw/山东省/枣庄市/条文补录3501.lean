import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第十条（节选）　申报枣庄传统村落，应当经村民会议或者村民代表会议讨论同意，
必经手续要求
-/
def check_0d3a89d2005b_10 : Rule := ⟨"申报枣庄传统村落，", .duty, "村民会议或者村民代表会议讨论同意", .consent, ""⟩
theorem rule_0d3a89d2005b_10 (e : Evidence) :
    review check_0d3a89d2005b_10 e = .satisfied ↔ completed check_0d3a89d2005b_10 e :=
  completed_iff check_0d3a89d2005b_10 e
example : tests check_0d3a89d2005b_10 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十六条（节选）　采矿权人和建设项目用地权属人应当编制山体修复治理方案，经国土资源部门组织审查同意后，方可实施。
事前手续条件分支
-/
def check_0970d1bafc92_26 : Rule := ⟨"采矿权人和建设项目用地权属人应当编制山体修复治理方案，", .prerequisite, "国土资源部门组织审查同意", .examinationConsent, "实施"⟩
theorem rule_0970d1bafc92_26 (e : Evidence) :
    review check_0970d1bafc92_26 e = .satisfied ↔ completed check_0970d1bafc92_26 e :=
  completed_iff check_0970d1bafc92_26 e
example : tests check_0970d1bafc92_26 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
