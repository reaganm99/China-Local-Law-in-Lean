import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十四条（节选）　邮政、电信、民航、铁路、公路、供电、供水、供气、供热、石油、广播电视等公用事业行业，不得擅自提高对企业用户的商品和服务价格，
擅自行为禁止核对
-/
def check_b9d7096a1780_14 : Rule :=
  ⟨"邮政、电信、民航、铁路、公路、供电、供水、供气、供热、石油、广播电视等公用事业行业，不得擅自", "", none, true, "提高对企业用户的商品和服务价格"⟩
theorem rule_b9d7096a1780_14 (e : Evidence) :
    review check_b9d7096a1780_14 e = .triggered ↔ triggered check_b9d7096a1780_14 e :=
  triggered_iff check_b9d7096a1780_14 e
example : tests check_b9d7096a1780_14 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第十二条（节选）　未经有关部门批准，建设用地使用权人不得扩大地下空间使用范围。
明示同意或批准门槛核对
-/
def check_2ed894ca30c5_12 : Rule :=
  ⟨"未经有关部门批准，建设用地使用权人不得", "有关部门", (some .approval), false, "扩大地下空间使用范围"⟩
theorem rule_2ed894ca30c5_12 (e : Evidence) :
    review check_2ed894ca30c5_12 e = .triggered ↔ triggered check_2ed894ca30c5_12 e :=
  triggered_iff check_2ed894ca30c5_12 e
example : tests check_2ed894ca30c5_12 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
