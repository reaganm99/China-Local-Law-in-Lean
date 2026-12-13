import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十七条（节选）　保护规划经依法批准后不得擅自修改。
擅自行为禁止核对
-/
def check_2028b2c6187d_27 : Rule :=
  ⟨"保护规划经依法批准后不得擅自", "", none, true, "修改"⟩
theorem rule_2028b2c6187d_27 (e : Evidence) :
    review check_2028b2c6187d_27 e = .triggered ↔ triggered check_2028b2c6187d_27 e :=
  triggered_iff check_2028b2c6187d_27 e
example : tests check_2028b2c6187d_27 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第十四条（节选）　燃气用户不得擅自安装、改装、拆除燃气管道、阀门等户内燃气设施和燃气计量装置，
擅自行为禁止核对
-/
def check_5f04f24adbbb_14 : Rule :=
  ⟨"燃气用户不得擅自", "", none, true, "安装、改装、拆除燃气管道、阀门等户内燃气设施和燃气计量装置"⟩
theorem rule_5f04f24adbbb_14 (e : Evidence) :
    review check_5f04f24adbbb_14 e = .triggered ↔ triggered check_5f04f24adbbb_14 e :=
  triggered_iff check_5f04f24adbbb_14 e
example : tests check_5f04f24adbbb_14 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十七条（节选）　单位和个人为国（境）外制种的繁种材料和所生产的种子，以及从国（境）外引进的试验用种，不得擅自在本市销售。
擅自行为禁止核对
-/
def check_11720c215635_17 : Rule :=
  ⟨"单位和个人为国（境）外制种的繁种材料和所生产的种子，以及从国（境）外引进的试验用种，不得擅自", "", none, true, "在本市销售"⟩
theorem rule_11720c215635_17 (e : Evidence) :
    review check_11720c215635_17 e = .triggered ↔ triggered check_11720c215635_17 e :=
  triggered_iff check_11720c215635_17 e
example : tests check_11720c215635_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
