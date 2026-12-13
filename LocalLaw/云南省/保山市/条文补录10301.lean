import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第十四条（节选）　拟定的地方性法规草案稿，起草部门、单位或者提案人可以通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议；涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，应当举行听证会。
选项和义务分句分别核对
-/
def check_6ff3f224b483_14 : Rule :=
  ⟨⟨"拟定的地方性法规草案稿，起草部门、单位或者提案人", .option, "通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议"⟩, ⟨"涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，", .duty, "举行听证会"⟩⟩
theorem rule_6ff3f224b483_14 (a b : Evidence) :
    verified check_6ff3f224b483_14.first a (review check_6ff3f224b483_14 a b).1 ∧
    verified check_6ff3f224b483_14.second b (review check_6ff3f224b483_14 a b).2 :=
  verified_pair check_6ff3f224b483_14 a b
example : tests check_6ff3f224b483_14 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第十七条（节选）　建筑垃圾应当在规定的消纳场所集中堆放、处置，任何单位和个人不得随意倾倒、抛撒、堆放。
义务和禁令分句分别核对
-/
def check_d7c4982696b7_17 : Rule :=
  ⟨⟨"建筑垃圾", .duty, "在规定的消纳场所集中堆放、处置"⟩, ⟨"任何单位和个人", .ban, "随意倾倒、抛撒、堆放"⟩⟩
theorem rule_d7c4982696b7_17 (a b : Evidence) :
    verified check_d7c4982696b7_17.first a (review check_d7c4982696b7_17 a b).1 ∧
    verified check_d7c4982696b7_17.second b (review check_d7c4982696b7_17 a b).2 :=
  verified_pair check_d7c4982696b7_17 a b
example : tests check_d7c4982696b7_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
