import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十一条（节选）　自治区人民代表大会常务委员会主任和秘书长、自治区主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
选项和选项分句分别核对
-/
def check_86c365e18969_41 : Rule :=
  ⟨⟨"自治区人民代表大会常务委员会主任和秘书长、自治区主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长的候选人数", .option, "多一人，进行差额选举"⟩, ⟨"如果提名的候选人只有一人，也", .option, "等额选举"⟩⟩
theorem rule_86c365e18969_41 (a b : Evidence) :
    verified check_86c365e18969_41.first a (review check_86c365e18969_41 a b).1 ∧
    verified check_86c365e18969_41.second b (review check_86c365e18969_41 a b).2 :=
  verified_pair check_86c365e18969_41 a b
example : tests check_86c365e18969_41 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
