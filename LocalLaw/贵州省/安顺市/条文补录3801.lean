import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第三条（节选）　农村公路事业发展应当遵循全面规划、合理布局、保护环境、安全畅通、保证质量、建设管理与养护运营并重的原则。
原则适用核对
-/
def check_561d2a8daa56_3 : Rule := ⟨"农村公路事业发展", none, .principle, "全面规划、合理布局、保护环境、安全畅通、保证质量、建设管理与养护运营并重的原则",
    "全面规划、合理布局、保护环境、安全畅通、保证质量、建设管理与养护运营并重的原则", [], none⟩
theorem rule_561d2a8daa56_3 (e : Evidence) :
    review check_561d2a8daa56_3 e = .unmet ↔ gap check_561d2a8daa56_3 e :=
  gap_iff check_561d2a8daa56_3 e
example : tests check_561d2a8daa56_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第三条（节选）　虹山湖公园的保护和管理应当坚持科学规划、保护优先、综合治理、公众参与、永续利用的原则。
原则适用核对
-/
def check_5948e66cd92b_3 : Rule := ⟨"虹山湖公园的保护和管理", none, .principle, "科学规划、保护优先、综合治理、公众参与、永续利用的原则",
    "科学规划、保护优先、综合治理、公众参与、永续利用的原则", [], none⟩
theorem rule_5948e66cd92b_3 (e : Evidence) :
    review check_5948e66cd92b_3 e = .unmet ↔ gap check_5948e66cd92b_3 e :=
  gap_iff check_5948e66cd92b_3 e
example : tests check_5948e66cd92b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
