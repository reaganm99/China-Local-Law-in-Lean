import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第十四条（节选）　拟定的地方性法规草案稿，起草部门、单位或者提案人可以通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议；涉及重大问题的或者与人民群众切身利益关系密切的法规草案，应当举行听证会。
选项和义务分句分别核对
-/
def check_fa6f03e0910b_14 : Rule :=
  ⟨⟨"拟定的地方性法规草案稿，起草部门、单位或者提案人", .option, "通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议"⟩, ⟨"涉及重大问题的或者与人民群众切身利益关系密切的法规草案，", .duty, "举行听证会"⟩⟩
theorem rule_fa6f03e0910b_14 (a b : Evidence) :
    verified check_fa6f03e0910b_14.first a (review check_fa6f03e0910b_14 a b).1 ∧
    verified check_fa6f03e0910b_14.second b (review check_fa6f03e0910b_14 a b).2 :=
  verified_pair check_fa6f03e0910b_14 a b
example : tests check_fa6f03e0910b_14 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门可以向社会招募志愿者和文明劝导员协助做好文明行为宣传引导和不文明行为教育劝导等工作，应当为志愿服务提供场所和其他便利条件。
选项和义务分句分别核对
-/
def check_3a5fdf284e94_30 : Rule :=
  ⟨⟨"市、县（区）人民政府及其有关部门", .option, "向社会招募志愿者和文明劝导员协助做好文明行为宣传引导和不文明行为教育劝导等工作"⟩, ⟨"", .duty, "为志愿服务提供场所和其他便利条件"⟩⟩
theorem rule_3a5fdf284e94_30 (a b : Evidence) :
    verified check_3a5fdf284e94_30.first a (review check_3a5fdf284e94_30 a b).1 ∧
    verified check_3a5fdf284e94_30.second b (review check_3a5fdf284e94_30 a b).2 :=
  verified_pair check_3a5fdf284e94_30 a b
example : tests check_3a5fdf284e94_30 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
