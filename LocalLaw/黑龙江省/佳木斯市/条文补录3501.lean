import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第三十四条（节选）　从事生活垃圾清扫、收集、运输、处置的企业需停业、歇业的，应当提前半年向所在地市、县市容环境卫生行政主管部门报告，经同意后方可停业或者歇业。
事前手续条件分支
-/
def check_a084b2183d8e_34 : Rule := ⟨"从事生活垃圾清扫、收集、运输、处置的企业需停业、歇业的，应当提前半年向所在地市、县市容环境卫生行政主管部门报告，", .prerequisite, "同意", .consent, "停业或者歇业"⟩
theorem rule_a084b2183d8e_34 (e : Evidence) :
    review check_a084b2183d8e_34 e = .satisfied ↔ completed check_a084b2183d8e_34 e :=
  completed_iff check_a084b2183d8e_34 e
example : tests check_a084b2183d8e_34 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
