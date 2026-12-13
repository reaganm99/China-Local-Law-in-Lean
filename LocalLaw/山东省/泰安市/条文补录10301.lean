import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三十三条（节选）　用户认为室内温度不达标的，可以向供热企业提出温度检测要求，供热企业应当在接到测温要求后二十四小时内，按照国家、省、市有关规定和标准完成检测。
选项和义务分句分别核对
-/
def check_baf467034e26_33 : Rule :=
  ⟨⟨"用户认为室内温度不达标的，", .option, "向供热企业提出温度检测要求"⟩, ⟨"供热企业", .duty, "在接到测温要求后二十四小时内，按照国家、省、市有关规定和标准完成检测"⟩⟩
theorem rule_baf467034e26_33 (a b : Evidence) :
    verified check_baf467034e26_33.first a (review check_baf467034e26_33 a b).1 ∧
    verified check_baf467034e26_33.second b (review check_baf467034e26_33 a b).2 :=
  verified_pair check_baf467034e26_33 a b
example : tests check_baf467034e26_33 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
