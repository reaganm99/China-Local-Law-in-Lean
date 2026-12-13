import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
原文节选
第七条（节选）　村规民约、居民公约不得与宪法、法律、法规和国家的政策相抵触，不得有侵犯国家、集体利益和村（居）民的人身权利、民主权利、合法财产权利的内容。
禁令和禁令分句分别核对
-/
def check_0841deab69d1_7 : Rule :=
  ⟨⟨"村规民约、居民公约", .ban, "与宪法、法律、法规和国家的政策相抵触"⟩, ⟨"", .ban, "有侵犯国家、集体利益和村（居）民的人身权利、民主权利、合法财产权利的内容"⟩⟩
theorem rule_0841deab69d1_7 (a b : Evidence) :
    verified check_0841deab69d1_7.first a (review check_0841deab69d1_7 a b).1 ∧
    verified check_0841deab69d1_7.second b (review check_0841deab69d1_7 a b).2 :=
  verified_pair check_0841deab69d1_7 a b
example : tests check_0841deab69d1_7 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第二十九条（节选）　提请常务委员会会议审议的法规案，提案人应当在常务委员会会议举行的三十日前提出，并应当提交法规草案文本及其说明等有关资料。
义务和义务分句分别核对
-/
def check_c9885e79679d_29 : Rule :=
  ⟨⟨"提请常务委员会会议审议的法规案，提案人", .duty, "在常务委员会会议举行的三十日前提出"⟩, ⟨"并", .duty, "提交法规草案文本及其说明等有关资料"⟩⟩
theorem rule_c9885e79679d_29 (a b : Evidence) :
    verified check_c9885e79679d_29.first a (review check_c9885e79679d_29 a b).1 ∧
    verified check_c9885e79679d_29.second b (review check_c9885e79679d_29 a b).2 :=
  verified_pair check_c9885e79679d_29 a b
example : tests check_c9885e79679d_29 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
