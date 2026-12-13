import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第十六条（节选）　拟定的地方性法规草案稿，起草部门、单位或者提案人可以通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议；涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，应当举行听证会。
选项和义务分句分别核对
-/
def check_ce7feb9a3e25_16 : Rule :=
  ⟨⟨"拟定的地方性法规草案稿，起草部门、单位或者提案人", .option, "通过书面或者媒体征求意见、召开座谈会和论证会、开展调查研究等方式，听取有关专家、基层群众及其他各方面的意见和建议"⟩, ⟨"涉及重大问题的或者与人民群众切身利益关系密切的地方性法规草案，", .duty, "举行听证会"⟩⟩
theorem rule_ce7feb9a3e25_16 (a b : Evidence) :
    verified check_ce7feb9a3e25_16.first a (review check_ce7feb9a3e25_16 a b).1 ∧
    verified check_ce7feb9a3e25_16.second b (review check_ce7feb9a3e25_16 a b).2 :=
  verified_pair check_ce7feb9a3e25_16 a b
example : tests check_ce7feb9a3e25_16 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第十六条（节选）　旅游、餐饮、住宿、洗浴等经营单位不得主动向消费者提供一次性用品，并应当设置醒目提示标识。
禁令和义务分句分别核对
-/
def check_8aaffd0a314c_16 : Rule :=
  ⟨⟨"旅游、餐饮、住宿、洗浴等经营单位", .ban, "主动向消费者提供一次性用品"⟩, ⟨"并", .duty, "设置醒目提示标识"⟩⟩
theorem rule_8aaffd0a314c_16 (a b : Evidence) :
    verified check_8aaffd0a314c_16.first a (review check_8aaffd0a314c_16 a b).1 ∧
    verified check_8aaffd0a314c_16.second b (review check_8aaffd0a314c_16 a b).2 :=
  verified_pair check_8aaffd0a314c_16 a b
example : tests check_8aaffd0a314c_16 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第三十八条（节选）　城市道路、过街天桥、地下通道等应当配套建设无障碍设施，任何单位和个人不得占用、损坏或者改变其用途。
义务和禁令分句分别核对
-/
def check_66e083786c55_38 : Rule :=
  ⟨⟨"城市道路、过街天桥、地下通道等", .duty, "配套建设无障碍设施"⟩, ⟨"任何单位和个人", .ban, "占用、损坏或者改变其用途"⟩⟩
theorem rule_66e083786c55_38 (a b : Evidence) :
    verified check_66e083786c55_38.first a (review check_66e083786c55_38 a b).1 ∧
    verified check_66e083786c55_38.second b (review check_66e083786c55_38 a b).2 :=
  verified_pair check_66e083786c55_38 a b
example : tests check_66e083786c55_38 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
