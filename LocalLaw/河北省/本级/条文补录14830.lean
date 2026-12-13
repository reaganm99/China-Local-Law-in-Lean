import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9ad8a120881
原文节选
第七条（节选）　常务委员会组成人员必须切实履行宪法、法律赋予的职责，应当服从常务委员会工作安排，优先履行常务委员会组成人员职责。
义务和义务分句分别核对
-/
def check_2301ab315eea_7 : Rule :=
  ⟨⟨"常务委员会组成人员", .duty, "切实履行宪法、法律赋予的职责"⟩, ⟨"", .duty, "服从常务委员会工作安排，优先履行常务委员会组成人员职责"⟩⟩
theorem rule_2301ab315eea_7 (a b : Evidence) :
    verified check_2301ab315eea_7.first a (review check_2301ab315eea_7 a b).1 ∧
    verified check_2301ab315eea_7.second b (review check_2301ab315eea_7 a b).2 :=
  verified_pair check_2301ab315eea_7 a b
example : tests check_2301ab315eea_7 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第二十六条（节选）　机动车、非机动车应当在划定的地点停放，排列整齐，不得影响市容和通行。
义务和禁令分句分别核对
-/
def check_204ded70c591_26 : Rule :=
  ⟨⟨"机动车、非机动车", .duty, "在划定的地点停放，排列整齐"⟩, ⟨"", .ban, "影响市容和通行"⟩⟩
theorem rule_204ded70c591_26 (a b : Evidence) :
    verified check_204ded70c591_26.first a (review check_204ded70c591_26 a b).1 ∧
    verified check_204ded70c591_26.second b (review check_204ded70c591_26 a b).2 :=
  verified_pair check_204ded70c591_26 a b
example : tests check_204ded70c591_26 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
