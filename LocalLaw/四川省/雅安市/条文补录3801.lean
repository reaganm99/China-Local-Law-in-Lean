import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第四条（节选）　公共停车场规划、建设和管理应当遵循政府主导、统筹规划、各方参与、高效便民的原则。
原则适用核对
-/
def check_27469e382ad1_4 : Rule := ⟨"公共停车场规划、建设和管理", none, .principle, "政府主导、统筹规划、各方参与、高效便民的原则",
    "政府主导、统筹规划、各方参与、高效便民的原则", [], none⟩
theorem rule_27469e382ad1_4 (e : Evidence) :
    review check_27469e382ad1_4 e = .unmet ↔ gap check_27469e382ad1_4 e :=
  gap_iff check_27469e382ad1_4 e
example : tests check_27469e382ad1_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第三条（节选）　青衣江流域水环境保护应当坚持科学规划、保护优先、属地管理、整体联动、预防为主、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_8eb83104e554_3 : Rule := ⟨"青衣江流域水环境保护", none, .principle, "科学规划、保护优先、属地管理、整体联动、预防为主、综合治理、公众参与、损害担责的原则",
    "科学规划、保护优先、属地管理、整体联动、预防为主、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_8eb83104e554_3 (e : Evidence) :
    review check_8eb83104e554_3 e = .unmet ↔ gap check_8eb83104e554_3 e :=
  gap_iff check_8eb83104e554_3 e
example : tests check_8eb83104e554_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
