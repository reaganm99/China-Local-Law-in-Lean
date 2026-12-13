import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第七条（节选）　公路的命名和编号应严格按《中华人民共和国公路法》的规定确定，任何单位和个人不得擅自改变公路的命名和编号。
擅自行为禁止核对
-/
def check_6a80de6dc6a8_7 : Rule :=
  ⟨"公路的命名和编号应严格按《中华人民共和国公路法》的规定确定，任何单位和个人不得擅自", "", none, true, "改变公路的命名和编号"⟩
theorem rule_6a80de6dc6a8_7 (e : Evidence) :
    review check_6a80de6dc6a8_7 e = .triggered ↔ triggered check_6a80de6dc6a8_7 e :=
  triggered_iff check_6a80de6dc6a8_7 e
example : tests check_6a80de6dc6a8_7 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十五条（节选）　中小学校、幼儿园的用地、校舍及场地不得擅自出租、转让，
擅自行为禁止核对
-/
def check_d68ae3c5c176_15 : Rule :=
  ⟨"中小学校、幼儿园的用地、校舍及场地不得擅自", "", none, true, "出租、转让"⟩
theorem rule_d68ae3c5c176_15 (e : Evidence) :
    review check_d68ae3c5c176_15 e = .triggered ↔ triggered check_d68ae3c5c176_15 e :=
  triggered_iff check_d68ae3c5c176_15 e
example : tests check_d68ae3c5c176_15 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第二十九条（节选）　未经城市公共供水企业同意，用户不得擅自变更用水性质。
明示同意或批准门槛核对
-/
def check_d905177eea96_29 : Rule :=
  ⟨"未经城市公共供水企业同意，用户不得擅自", "城市公共供水企业", (some .consent), true, "变更用水性质"⟩
theorem rule_d905177eea96_29 (e : Evidence) :
    review check_d905177eea96_29 e = .triggered ↔ triggered check_d905177eea96_29 e :=
  triggered_iff check_d905177eea96_29 e
example : tests check_d905177eea96_29 =
    [.triggered, .notTriggered, .pending, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
