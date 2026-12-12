import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十七条（节选）　质询案在作出答复前，提案人要求撤回的，应当经主席团同意。
必经手续要求
-/
def check_b0c84ee8f95e_57 : Rule := ⟨"质询案在作出答复前，提案人要求撤回的，", .duty, "主席团同意", .consent, ""⟩
theorem rule_b0c84ee8f95e_57 (e : Evidence) :
    review check_b0c84ee8f95e_57 e = .satisfied ↔ completed check_b0c84ee8f95e_57 e :=
  completed_iff check_b0c84ee8f95e_57 e
example : tests check_b0c84ee8f95e_57 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
