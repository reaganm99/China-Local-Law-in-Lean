import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四十条（节选）　土地承包经营权流转收益归承包方所有，任何组织和个人不得擅自截留、扣缴。
擅自行为禁止核对
-/
def check_5f82e110aae9_40 : Rule :=
  ⟨"土地承包经营权流转收益归承包方所有，任何组织和个人不得擅自", "", none, true, "截留、扣缴"⟩
theorem rule_5f82e110aae9_40 (e : Evidence) :
    review check_5f82e110aae9_40 e = .triggered ↔ triggered check_5f82e110aae9_40 e :=
  triggered_iff check_5f82e110aae9_40 e
example : tests check_5f82e110aae9_40 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二十五条（节选）　未经主管机关批准，外国人不得参加中国公民在本省行政区域内举行的集会、游行、示威。
明示同意或批准门槛核对
-/
def check_f5ce9bba9c43_25 : Rule :=
  ⟨"未经主管机关批准，外国人不得", "主管机关", (some .approval), false, "参加中国公民在本省行政区域内举行的集会、游行、示威"⟩
theorem rule_f5ce9bba9c43_25 (e : Evidence) :
    review check_f5ce9bba9c43_25 e = .triggered ↔ triggered check_f5ce9bba9c43_25 e :=
  triggered_iff check_f5ce9bba9c43_25 e
example : tests check_f5ce9bba9c43_25 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第六条（节选）　林地所有权和使用权不得擅自变更。
擅自行为禁止核对
-/
def check_c5379a1fe1a7_6 : Rule :=
  ⟨"林地所有权和使用权不得擅自", "", none, true, "变更"⟩
theorem rule_c5379a1fe1a7_6 (e : Evidence) :
    review check_c5379a1fe1a7_6 e = .triggered ↔ triggered check_c5379a1fe1a7_6 e :=
  triggered_iff check_c5379a1fe1a7_6 e
example : tests check_c5379a1fe1a7_6 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
