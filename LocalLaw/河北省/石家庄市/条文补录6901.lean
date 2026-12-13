import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第四十二条（节选）　禁止擅自占用城市绿地。
擅自行为禁止核对
-/
def check_0e413a032353_42 : Rule :=
  ⟨"禁止擅自", "", none, true, "占用城市绿地"⟩
theorem rule_0e413a032353_42 (e : Evidence) :
    review check_0e413a032353_42 e = .triggered ↔ triggered check_0e413a032353_42 e :=
  triggered_iff check_0e413a032353_42 e
example : tests check_0e413a032353_42 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第十三条（节选）　规划的教育用地不得擅自变更。
擅自行为禁止核对
-/
def check_cf6832bcf45d_13 : Rule :=
  ⟨"规划的教育用地不得擅自", "", none, true, "变更"⟩
theorem rule_cf6832bcf45d_13 (e : Evidence) :
    review check_cf6832bcf45d_13 e = .triggered ↔ triggered check_cf6832bcf45d_13 e :=
  triggered_iff check_cf6832bcf45d_13 e
example : tests check_cf6832bcf45d_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十三条（节选）　已经批准的轨道交通规划不得擅自变更，
擅自行为禁止核对
-/
def check_a4c2352d23d0_13 : Rule :=
  ⟨"已经批准的轨道交通规划不得擅自", "", none, true, "变更"⟩
theorem rule_a4c2352d23d0_13 (e : Evidence) :
    review check_a4c2352d23d0_13 e = .triggered ↔ triggered check_a4c2352d23d0_13 e :=
  triggered_iff check_a4c2352d23d0_13 e
example : tests check_a4c2352d23d0_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
