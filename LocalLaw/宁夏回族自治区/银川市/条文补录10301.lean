import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十六条（节选）　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，市、县（市）人民政府可以对可能产生噪声影响的活动，作出时间和区域的限制性规定，应当至少提前三日向社会公告。
选项和义务分句分别核对
-/
def check_7ce56fcc2d7c_16 : Rule :=
  ⟨⟨"在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，市、县（市）人民政府", .option, "对可能产生噪声影响的活动，作出时间和区域的限制性规定"⟩, ⟨"", .duty, "至少提前三日向社会公告"⟩⟩
theorem rule_7ce56fcc2d7c_16 (a b : Evidence) :
    verified check_7ce56fcc2d7c_16.first a (review check_7ce56fcc2d7c_16 a b).1 ∧
    verified check_7ce56fcc2d7c_16.second b (review check_7ce56fcc2d7c_16 a b).2 :=
  verified_pair check_7ce56fcc2d7c_16 a b
example : tests check_7ce56fcc2d7c_16 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十一条（节选）　开发区管委会对有关开发区改革、建设和发展的重大决策事项，应当面向社会公开征求意见、组织专家论证，必要时应当组织公开听证。
义务和义务分句分别核对
-/
def check_d8d1d272783e_11 : Rule :=
  ⟨⟨"开发区管委会对有关开发区改革、建设和发展的重大决策事项，", .duty, "面向社会公开征求意见、组织专家论证"⟩, ⟨"必要时", .duty, "组织公开听证"⟩⟩
theorem rule_d8d1d272783e_11 (a b : Evidence) :
    verified check_d8d1d272783e_11.first a (review check_d8d1d272783e_11 a b).1 ∧
    verified check_d8d1d272783e_11.second b (review check_d8d1d272783e_11 a b).2 :=
  verified_pair check_d8d1d272783e_11 a b
example : tests check_d8d1d272783e_11 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
