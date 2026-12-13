import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十五条（节选）　常委会组成人员在出席常委会会议期间，因故不能参加某一次会议时，应当提前一日书面向常委会主任请假，未经批准不得缺席。
未办手续禁止分支
-/
def check_d9ce1acfd9b9_15 : Rule := ⟨"常委会组成人员在出席常委会会议期间，因故不能参加某一次会议时，应当提前一日书面向常委会主任请假，", .prohibition, "批准", .approval, "缺席"⟩
theorem rule_d9ce1acfd9b9_15 (e : Evidence) :
    review check_d9ce1acfd9b9_15 e = .satisfied ↔ completed check_d9ce1acfd9b9_15 e :=
  completed_iff check_d9ce1acfd9b9_15 e
example : tests check_d9ce1acfd9b9_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
