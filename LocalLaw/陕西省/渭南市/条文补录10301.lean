import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第十七条（节选）　传统村落中，在外观造型、结构和装饰特征、材料使用以及营造做法等方面，具有传承性、普遍性和演进性的建筑，可以认定为传统建筑，应当予以重点保护。
选项和义务分句分别核对
-/
def check_6bd8705c5241_17 : Rule :=
  ⟨⟨"传统村落中，在外观造型、结构和装饰特征、材料使用以及营造做法等方面，具有传承性、普遍性和演进性的建筑，", .option, "认定为传统建筑"⟩, ⟨"", .duty, "予以重点保护"⟩⟩
theorem rule_6bd8705c5241_17 (a b : Evidence) :
    verified check_6bd8705c5241_17.first a (review check_6bd8705c5241_17 a b).1 ∧
    verified check_6bd8705c5241_17.second b (review check_6bd8705c5241_17 a b).2 :=
  verified_pair check_6bd8705c5241_17 a b
example : tests check_6bd8705c5241_17 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十九条（节选）　实施北部山区生态环境修复治理，应当因地制宜、科学合理，禁止在山体修复治理过程中，对修复治理区域周边的生态环境造成新的破坏。
义务和禁令分句分别核对
-/
def check_0373655375c3_49 : Rule :=
  ⟨⟨"实施北部山区生态环境修复治理，", .duty, "因地制宜、科学合理"⟩, ⟨"", .ban, "在山体修复治理过程中，对修复治理区域周边的生态环境造成新的破坏"⟩⟩
theorem rule_0373655375c3_49 (a b : Evidence) :
    verified check_0373655375c3_49.first a (review check_0373655375c3_49 a b).1 ∧
    verified check_0373655375c3_49.second b (review check_0373655375c3_49 a b).2 :=
  verified_pair check_0373655375c3_49 a b
example : tests check_0373655375c3_49 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第七十四条（节选）　市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规或者市地方性法规相抵触，或者存在合法性问题的，可以向市人民政府提出书面审查意见；也可以由法制委员会与有关的委员会、常务委员会法制工作委员会联合召开审查会议，要求市人民政府到会说明情况，再向其提出书面审查意见。
选项和选项分句分别核对
-/
def check_c2820e8b8453_74 : Rule :=
  ⟨⟨"市人民代表大会专门委员会、常务委员会工作委员会在审查中认为市人民政府规章的内容同宪法、法律、行政法规、省地方性法规或者市地方性法规相抵触，或者存在合法性问题的，", .option, "向市人民政府提出书面审查意见"⟩, ⟨"也", .option, "由法制委员会与有关的委员会、常务委员会法制工作委员会联合召开审查会议，要求市人民政府到会说明情况，再向其提出书面审查意见"⟩⟩
theorem rule_c2820e8b8453_74 (a b : Evidence) :
    verified check_c2820e8b8453_74.first a (review check_c2820e8b8453_74 a b).1 ∧
    verified check_c2820e8b8453_74.second b (review check_c2820e8b8453_74 a b).2 :=
  verified_pair check_c2820e8b8453_74 a b
example : tests check_c2820e8b8453_74 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
