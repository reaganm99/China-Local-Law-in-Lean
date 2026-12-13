import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第十四条（节选）　市、区人民政府除自行组织建设中小学校、幼儿园外，可以委托符合条件的建设单位根据相关规划和有关规定代建中小学校、幼儿园，也可以要求达到规定规模的新建居住区建设单位配建中小学校、幼儿园。
选项和选项分句分别核对
-/
def check_b5a4d57e07a4_14 : Rule :=
  ⟨⟨"市、区人民政府除自行组织建设中小学校、幼儿园外，", .option, "委托符合条件的建设单位根据相关规划和有关规定代建中小学校、幼儿园"⟩, ⟨"也", .option, "要求达到规定规模的新建居住区建设单位配建中小学校、幼儿园"⟩⟩
theorem rule_b5a4d57e07a4_14 (a b : Evidence) :
    verified check_b5a4d57e07a4_14.first a (review check_b5a4d57e07a4_14 a b).1 ∧
    verified check_b5a4d57e07a4_14.second b (review check_b5a4d57e07a4_14 a b).2 :=
  verified_pair check_b5a4d57e07a4_14 a b
example : tests check_b5a4d57e07a4_14 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
