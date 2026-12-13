import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第十条（节选）　企业工会主席是职工方协商代表的，首席代表可以由工会主席担任。
条件与规范方向核对
-/
def check_89b834292f78_10 : Rule :=
  ⟨"企业工会主席是职工方协商代表", .condition, "首席代表", .option, "由工会主席担任"⟩
theorem rule_89b834292f78_10 (e : Evidence) :
    (review check_89b834292f78_10 e = .missing ∨ review check_89b834292f78_10 e = .prohibited) ↔
    conflict check_89b834292f78_10 e := conflict_iff check_89b834292f78_10 e
example : tests check_89b834292f78_10 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十条（节选）　列入常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致的，可以由法制委员会建议、主任会议决定，交付表决；
条件与规范方向核对
-/
def check_fc8a9b27dd84_20 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致", .condition, "", .option, "由法制委员会建议、主任会议决定，交付表决"⟩
theorem rule_fc8a9b27dd84_20 (e : Evidence) :
    (review check_fc8a9b27dd84_20 e = .missing ∨ review check_fc8a9b27dd84_20 e = .prohibited) ↔
    conflict check_fc8a9b27dd84_20 e := conflict_iff check_fc8a9b27dd84_20 e
example : tests check_fc8a9b27dd84_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
