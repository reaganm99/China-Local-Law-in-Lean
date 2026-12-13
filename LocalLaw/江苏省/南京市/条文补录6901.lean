import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十二条（节选）　不得擅自改变其用途和性质。
擅自行为禁止核对
-/
def check_2b08650ee011_22 : Rule :=
  ⟨"不得擅自", "", none, true, "改变其用途和性质"⟩
theorem rule_2b08650ee011_22 (e : Evidence) :
    review check_2b08650ee011_22 e = .triggered ↔ triggered check_2b08650ee011_22 e :=
  triggered_iff check_2b08650ee011_22 e
example : tests check_2b08650ee011_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第十三条（节选）　在市人民政府通告规定的国家公祭活动期间，禁止擅自使用轻型和超轻型固定翼飞机、滑翔伞、热气球、无人机等一切飞行器进行升空飞行活动。
擅自行为禁止核对
-/
def check_b818cb4a569f_13 : Rule :=
  ⟨"在市人民政府通告规定的国家公祭活动期间，禁止擅自", "", none, true, "使用轻型和超轻型固定翼飞机、滑翔伞、热气球、无人机等一切飞行器进行升空飞行活动"⟩
theorem rule_b818cb4a569f_13 (e : Evidence) :
    review check_b818cb4a569f_13 e = .triggered ↔ triggered check_b818cb4a569f_13 e :=
  triggered_iff check_b818cb4a569f_13 e
example : tests check_b818cb4a569f_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
