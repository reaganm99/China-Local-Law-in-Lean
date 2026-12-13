import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十四条（节选）　拟定的地方性法规草案稿，起草部门、单位或者提案人可以通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议；涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，应当举行听证会。
选项和义务分句分别核对
-/
def check_9585e9b28bbf_14 : Rule :=
  ⟨⟨"拟定的地方性法规草案稿，起草部门、单位或者提案人", .option, "通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议"⟩, ⟨"涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，", .duty, "举行听证会"⟩⟩
theorem rule_9585e9b28bbf_14 (a b : Evidence) :
    verified check_9585e9b28bbf_14.first a (review check_9585e9b28bbf_14 a b).1 ∧
    verified check_9585e9b28bbf_14.second b (review check_9585e9b28bbf_14 a b).2 :=
  verified_pair check_9585e9b28bbf_14 a b
example : tests check_9585e9b28bbf_14 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十五条（节选）　（三）环境协调区内进行建设活动的，应当与建设控制区风貌、特色相协调，不得破坏田园风光、山形水势等传统农耕文化格局和自然生态环境。
义务和禁令分句分别核对
-/
def check_6b0a80e7f27c_15 : Rule :=
  ⟨⟨"（三）环境协调区内进行建设活动的，", .duty, "与建设控制区风貌、特色相协调"⟩, ⟨"", .ban, "破坏田园风光、山形水势等传统农耕文化格局和自然生态环境"⟩⟩
theorem rule_6b0a80e7f27c_15 (a b : Evidence) :
    verified check_6b0a80e7f27c_15.first a (review check_6b0a80e7f27c_15 a b).1 ∧
    verified check_6b0a80e7f27c_15.second b (review check_6b0a80e7f27c_15 a b).2 :=
  verified_pair check_6b0a80e7f27c_15 a b
example : tests check_6b0a80e7f27c_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
