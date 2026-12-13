import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第十条（节选）　经批准确定的作业地点，任何单位和个人不得擅自变更；
擅自行为禁止核对
-/
def check_b2d3751c88c0_10 : Rule :=
  ⟨"经批准确定的作业地点，任何单位和个人不得擅自", "", none, true, "变更"⟩
theorem rule_b2d3751c88c0_10 (e : Evidence) :
    review check_b2d3751c88c0_10 e = .triggered ↔ triggered check_b2d3751c88c0_10 e :=
  triggered_iff check_b2d3751c88c0_10 e
example : tests check_b2d3751c88c0_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第十七条（节选）　任何单位和个人不得擅自占用道路停车泊位从事其他用途，
擅自行为禁止核对
-/
def check_cad4bcf4d01a_17 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "占用道路停车泊位从事其他用途"⟩
theorem rule_cad4bcf4d01a_17 (e : Evidence) :
    review check_cad4bcf4d01a_17 e = .triggered ↔ triggered check_cad4bcf4d01a_17 e :=
  triggered_iff check_cad4bcf4d01a_17 e
example : tests check_cad4bcf4d01a_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二十七条（节选）　在堤防工程保护区内，不得擅自钻探、打深井和修筑地下工程，
擅自行为禁止核对
-/
def check_1011717703fe_27 : Rule :=
  ⟨"在堤防工程保护区内，不得擅自", "", none, true, "钻探、打深井和修筑地下工程"⟩
theorem rule_1011717703fe_27 (e : Evidence) :
    review check_1011717703fe_27 e = .triggered ↔ triggered check_1011717703fe_27 e :=
  triggered_iff check_1011717703fe_27 e
example : tests check_1011717703fe_27 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
