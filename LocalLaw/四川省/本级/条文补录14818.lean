import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第五十一条（节选）　对复议决定不服的，可以在接到复议决定之日起15日内，向人民法院起诉。
条件与规范方向核对
-/
def check_2ae89507143a_51 : Rule :=
  ⟨"对复议决定不服", .condition, "", .option, "在接到复议决定之日起15日内，向人民法院起诉"⟩
theorem rule_2ae89507143a_51 (e : Evidence) :
    (review check_2ae89507143a_51 e = .missing ∨ review check_2ae89507143a_51 e = .prohibited) ↔
    conflict check_2ae89507143a_51 e := conflict_iff check_2ae89507143a_51 e
example : tests check_2ae89507143a_51 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
