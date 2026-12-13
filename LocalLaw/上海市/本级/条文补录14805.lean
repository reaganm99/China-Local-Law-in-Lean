import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十七条（节选）　测绘成果属于知识产权的，适用有关法律的规定，任何单位和个人未经成果所有权人许可，不得复制、转让或者转借。
未办手续禁止分支
-/
def check_8babb139263a_27 : Rule := ⟨"测绘成果属于知识产权的，适用有关法律的规定，任何单位和个人", .prohibition, "成果所有权人许可", .license, "复制、转让或者转借"⟩
theorem rule_8babb139263a_27 (e : Evidence) :
    review check_8babb139263a_27 e = .satisfied ↔ completed check_8babb139263a_27 e :=
  completed_iff check_8babb139263a_27 e
example : tests check_8babb139263a_27 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

end LocalLaw.Supplement
