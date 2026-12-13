import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十条（节选）　城市建成区三千平方米以上的成片绿化建设作业或者施工工期在十五日以上的绿化建设作业，应当在绿化用地周围设置硬质密闭围挡，并且应当符合第二十条、第二十一条的相关规定。
义务和义务分句分别核对
-/
def check_6f3808e8ec6e_30 : Rule :=
  ⟨⟨"城市建成区三千平方米以上的成片绿化建设作业或者施工工期在十五日以上的绿化建设作业，", .duty, "在绿化用地周围设置硬质密闭围挡"⟩, ⟨"并且", .duty, "符合第二十条、第二十一条的相关规定"⟩⟩
theorem rule_6f3808e8ec6e_30 (a b : Evidence) :
    verified check_6f3808e8ec6e_30.first a (review check_6f3808e8ec6e_30 a b).1 ∧
    verified check_6f3808e8ec6e_30.second b (review check_6f3808e8ec6e_30 a b).2 :=
  verified_pair check_6f3808e8ec6e_30 a b
example : tests check_6f3808e8ec6e_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
