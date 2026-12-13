import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第五十三条（节选）　需要立即清除道路或者公共场所的遗漏物、障碍物或者污染物，当事人不能清除的，城市管理和综合执法部门或者有关行政执法机关可以决定立即实施代履行；当事人不在场的，城市管理和综合执法部门或者有关行政执法机关应当在事后立即通知当事人，并依法作出处理。
选项和义务分句分别核对
-/
def check_33d3ab6c70fc_53 : Rule :=
  ⟨⟨"需要立即清除道路或者公共场所的遗漏物、障碍物或者污染物，当事人不能清除的，城市管理和综合执法部门或者有关行政执法机关", .option, "决定立即实施代履行"⟩, ⟨"当事人不在场的，城市管理和综合执法部门或者有关行政执法机关", .duty, "在事后立即通知当事人，并依法作出处理"⟩⟩
theorem rule_33d3ab6c70fc_53 (a b : Evidence) :
    verified check_33d3ab6c70fc_53.first a (review check_33d3ab6c70fc_53 a b).1 ∧
    verified check_33d3ab6c70fc_53.second b (review check_33d3ab6c70fc_53 a b).2 :=
  verified_pair check_33d3ab6c70fc_53 a b
example : tests check_33d3ab6c70fc_53 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
