import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十三条（节选）　重点管理区内，个人饲养的犬只应当在住所内饲养；单位饲养的犬只应当圈养或者拴养。
义务和义务分句分别核对
-/
def check_9ff6b7dfdd39_23 : Rule :=
  ⟨⟨"重点管理区内，个人饲养的犬只", .duty, "在住所内饲养"⟩, ⟨"单位饲养的犬只", .duty, "圈养或者拴养"⟩⟩
theorem rule_9ff6b7dfdd39_23 (a b : Evidence) :
    verified check_9ff6b7dfdd39_23.first a (review check_9ff6b7dfdd39_23 a b).1 ∧
    verified check_9ff6b7dfdd39_23.second b (review check_9ff6b7dfdd39_23 a b).2 :=
  verified_pair check_9ff6b7dfdd39_23 a b
example : tests check_9ff6b7dfdd39_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二十四条（节选）　禁止携带犬只进入的区域，应当设置明显的禁入标识。
禁令和义务分句分别核对
-/
def check_9ff6b7dfdd39_24 : Rule :=
  ⟨⟨"", .ban, "携带犬只进入的区域"⟩, ⟨"", .duty, "设置明显的禁入标识"⟩⟩
theorem rule_9ff6b7dfdd39_24 (a b : Evidence) :
    verified check_9ff6b7dfdd39_24.first a (review check_9ff6b7dfdd39_24 a b).1 ∧
    verified check_9ff6b7dfdd39_24.second b (review check_9ff6b7dfdd39_24 a b).2 :=
  verified_pair check_9ff6b7dfdd39_24 a b
example : tests check_9ff6b7dfdd39_24 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
