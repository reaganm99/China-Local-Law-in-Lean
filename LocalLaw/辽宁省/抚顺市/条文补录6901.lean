import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第七条（节选）　列入旅游发展规划的待开发旅游资源，任何单位和个人不得擅自开发和占用，
擅自行为禁止核对
-/
def check_81282ad65c31_7 : Rule :=
  ⟨"列入旅游发展规划的待开发旅游资源，任何单位和个人不得擅自", "", none, true, "开发和占用"⟩
theorem rule_81282ad65c31_7 (e : Evidence) :
    review check_81282ad65c31_7 e = .triggered ↔ triggered check_81282ad65c31_7 e :=
  triggered_iff check_81282ad65c31_7 e
example : tests check_81282ad65c31_7 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第七条（节选）　经过批准的规划不得擅自修改，
擅自行为禁止核对
-/
def check_c77d50ab62f6_7 : Rule :=
  ⟨"经过批准的规划不得擅自", "", none, true, "修改"⟩
theorem rule_c77d50ab62f6_7 (e : Evidence) :
    review check_c77d50ab62f6_7 e = .triggered ↔ triggered check_c77d50ab62f6_7 e :=
  triggered_iff check_c77d50ab62f6_7 e
example : tests check_c77d50ab62f6_7 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
