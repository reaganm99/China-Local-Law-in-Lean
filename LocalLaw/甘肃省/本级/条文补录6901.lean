import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十一条（节选）　宗教活动场所建设禁止擅自接受使用境外资金，
擅自行为禁止核对
-/
def check_4bc68c1b298e_31 : Rule :=
  ⟨"宗教活动场所建设禁止擅自", "", none, true, "接受使用境外资金"⟩
theorem rule_4bc68c1b298e_31 (e : Evidence) :
    review check_4bc68c1b298e_31 e = .triggered ↔ triggered check_4bc68c1b298e_31 e :=
  triggered_iff check_4bc68c1b298e_31 e
example : tests check_4bc68c1b298e_31 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第九条（节选）　经批准的旅游发展规划不得擅自变更；
擅自行为禁止核对
-/
def check_00a1e21648f1_9 : Rule :=
  ⟨"经批准的旅游发展规划不得擅自", "", none, true, "变更"⟩
theorem rule_00a1e21648f1_9 (e : Evidence) :
    review check_00a1e21648f1_9 e = .triggered ↔ triggered check_00a1e21648f1_9 e :=
  triggered_iff check_00a1e21648f1_9 e
example : tests check_00a1e21648f1_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十八条（节选）　科普场馆、设施不得擅自改作他用，
擅自行为禁止核对
-/
def check_2745e50a0608_28 : Rule :=
  ⟨"科普场馆、设施不得擅自", "", none, true, "改作他用"⟩
theorem rule_2745e50a0608_28 (e : Evidence) :
    review check_2745e50a0608_28 e = .triggered ↔ triggered check_2745e50a0608_28 e :=
  triggered_iff check_2745e50a0608_28 e
example : tests check_2745e50a0608_28 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
