import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十条（节选）　列入常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致的，可以由法制委员会建议、主任会议决定，交付表决；
条件与规范方向核对
-/
def check_5754e60f6ea6_20 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致", .condition, "", .option, "由法制委员会建议、主任会议决定，交付表决"⟩
theorem rule_5754e60f6ea6_20 (e : Evidence) :
    (review check_5754e60f6ea6_20 e = .missing ∨ review check_5754e60f6ea6_20 e = .prohibited) ↔
    conflict check_5754e60f6ea6_20 e := conflict_iff check_5754e60f6ea6_20 e
example : tests check_5754e60f6ea6_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
