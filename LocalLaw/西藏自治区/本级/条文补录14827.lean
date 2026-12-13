import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二十二条（节选）　县级以上人民政府应当对见义勇为人员及时奖励，集中表彰；见义勇为事迹特别突出、影响特别重大、对维护社会稳定工作作出重大贡献的应当及时表彰。
义务和义务分句分别核对
-/
def check_9964549933cd_22 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "对见义勇为人员及时奖励，集中表彰"⟩, ⟨"见义勇为事迹特别突出、影响特别重大、对维护社会稳定工作作出重大贡献的", .duty, "及时表彰"⟩⟩
theorem rule_9964549933cd_22 (a b : Evidence) :
    verified check_9964549933cd_22.first a (review check_9964549933cd_22 a b).1 ∧
    verified check_9964549933cd_22.second b (review check_9964549933cd_22 a b).2 :=
  verified_pair check_9964549933cd_22 a b
example : tests check_9964549933cd_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
