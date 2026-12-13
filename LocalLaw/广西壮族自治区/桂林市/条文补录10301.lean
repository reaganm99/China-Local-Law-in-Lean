import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；调整事项较为单一或者部分修改的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，由主任会议决定，也可以经一次常务委员会会议审议即交付表决。
选项和选项分句分别核对
-/
def check_fdd75db03942_34 : Rule :=
  ⟨⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，", .option, "经两次常务委员会会议审议后交付表决"⟩, ⟨"调整事项较为单一或者部分修改的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，由主任会议决定，也", .option, "经一次常务委员会会议审议即交付表决"⟩⟩
theorem rule_fdd75db03942_34 (a b : Evidence) :
    verified check_fdd75db03942_34.first a (review check_fdd75db03942_34 a b).1 ∧
    verified check_fdd75db03942_34.second b (review check_fdd75db03942_34 a b).2 :=
  verified_pair check_fdd75db03942_34 a b
example : tests check_fdd75db03942_34 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
