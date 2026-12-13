import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第十四条（节选）　经营者不得擅自转让线路经营权，
擅自行为禁止核对
-/
def check_1af9c50b099a_14 : Rule :=
  ⟨"经营者不得擅自", "", none, true, "转让线路经营权"⟩
theorem rule_1af9c50b099a_14 (e : Evidence) :
    review check_1af9c50b099a_14 e = .triggered ↔ triggered check_1af9c50b099a_14 e :=
  triggered_iff check_1af9c50b099a_14 e
example : tests check_1af9c50b099a_14 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第八条（节选）　公民的民族成份依照国家有关规定确定，任何单位或个人不得擅自更改。
擅自行为禁止核对
-/
def check_99f506cd5744_8 : Rule :=
  ⟨"公民的民族成份依照国家有关规定确定，任何单位或个人不得擅自", "", none, true, "更改"⟩
theorem rule_99f506cd5744_8 (e : Evidence) :
    review check_99f506cd5744_8 e = .triggered ↔ triggered check_99f506cd5744_8 e :=
  triggered_iff check_99f506cd5744_8 e
example : tests check_99f506cd5744_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
