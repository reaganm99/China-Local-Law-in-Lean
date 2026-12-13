import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第七十八条（节选）　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规或者市地方性法规相抵触，或者存在合法性问题的，可以向市人民政府提出书面审查意见；也可以由法制委员会与有关的委员会、常务委员会法制工作委员会联合召开审查会议，要求市人民政府到会说明情况，再向其提出书面审查意见。
选项和选项分句分别核对
-/
def check_ddab9aed31ca_78 : Rule :=
  ⟨⟨"市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规或者市地方性法规相抵触，或者存在合法性问题的，", .option, "向市人民政府提出书面审查意见"⟩, ⟨"也", .option, "由法制委员会与有关的委员会、常务委员会法制工作委员会联合召开审查会议，要求市人民政府到会说明情况，再向其提出书面审查意见"⟩⟩
theorem rule_ddab9aed31ca_78 (a b : Evidence) :
    verified check_ddab9aed31ca_78.first a (review check_ddab9aed31ca_78 a b).1 ∧
    verified check_ddab9aed31ca_78.second b (review check_ddab9aed31ca_78 a b).2 :=
  verified_pair check_ddab9aed31ca_78 a b
example : tests check_ddab9aed31ca_78 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
