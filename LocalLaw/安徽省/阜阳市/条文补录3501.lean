import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第三十三条（节选）　从事城市生活垃圾经营性清扫、收集、运输、处置的企业需停业、歇业的，应当提前半年向城管执法部门报告，经同意后方可停业或者歇业。
事前手续条件分支
-/
def check_3e9bab3be2d2_33 : Rule := ⟨"从事城市生活垃圾经营性清扫、收集、运输、处置的企业需停业、歇业的，应当提前半年向城管执法部门报告，", .prerequisite, "同意", .consent, "停业或者歇业"⟩
theorem rule_3e9bab3be2d2_33 (e : Evidence) :
    review check_3e9bab3be2d2_33 e = .satisfied ↔ completed check_3e9bab3be2d2_33 e :=
  completed_iff check_3e9bab3be2d2_33 e
example : tests check_3e9bab3be2d2_33 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
