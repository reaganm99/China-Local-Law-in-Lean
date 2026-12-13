import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十一条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构可以对报送备案的规章以及规范性文件进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_11d725c005da_91 : Rule :=
  ⟨⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .option, "对报送备案的规章以及规范性文件进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_11d725c005da_91 (a b : Evidence) :
    verified check_11d725c005da_91.first a (review check_11d725c005da_91 a b).1 ∧
    verified check_11d725c005da_91.second b (review check_11d725c005da_91 a b).2 :=
  verified_pair check_11d725c005da_91 a b
example : tests check_11d725c005da_91 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
