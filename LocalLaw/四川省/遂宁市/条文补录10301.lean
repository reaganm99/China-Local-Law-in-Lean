import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十五条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当对报送备案的市人民政府制定的规章进行主动审查，并可以根据需要进行专项审查。
义务和选项分句分别核对
-/
def check_2b25cd94db11_55 : Rule :=
  ⟨⟨"市人民代表大会专门委员会、常务委员会工作机构", .duty, "对报送备案的市人民政府制定的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_2b25cd94db11_55 (a b : Evidence) :
    verified check_2b25cd94db11_55.first a (review check_2b25cd94db11_55 a b).1 ∧
    verified check_2b25cd94db11_55.second b (review check_2b25cd94db11_55 a b).2 :=
  verified_pair check_2b25cd94db11_55 a b
example : tests check_2b25cd94db11_55 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四十八条（节选）　禁止转借、挪用、涂改电动车号牌和行驶证，禁止使用假冒、失效的电动车号牌和行驶证。
禁令和禁令分句分别核对
-/
def check_7a4e2b8569ae_48 : Rule :=
  ⟨⟨"", .ban, "转借、挪用、涂改电动车号牌和行驶证"⟩, ⟨"", .ban, "使用假冒、失效的电动车号牌和行驶证"⟩⟩
theorem rule_7a4e2b8569ae_48 (a b : Evidence) :
    verified check_7a4e2b8569ae_48.first a (review check_7a4e2b8569ae_48 a b).1 ∧
    verified check_7a4e2b8569ae_48.second b (review check_7a4e2b8569ae_48 a b).2 :=
  verified_pair check_7a4e2b8569ae_48 a b
example : tests check_7a4e2b8569ae_48 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
