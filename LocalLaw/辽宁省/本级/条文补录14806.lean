import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第七条（节选）　符合条件和标准的，经许可后方可进行。
事前手续条件分支
-/
def check_e4c371b8f299_7 : Rule := ⟨"符合条件和标准的，", .prerequisite, "许可", .license, "进行"⟩
theorem rule_e4c371b8f299_7 (e : Evidence) :
    review check_e4c371b8f299_7 e = .satisfied ↔ completed check_e4c371b8f299_7 e :=
  completed_iff check_e4c371b8f299_7 e
example : tests check_e4c371b8f299_7 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

end LocalLaw.Supplement
