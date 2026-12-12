import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二条（节选）　在本市行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，应当遵守本条例。
遵守执行核对
-/
def check_e661935c6fa3_2 : Rule := ⟨"在本市行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e661935c6fa3_2 (e : Evidence) :
    review check_e661935c6fa3_2 e = .unmet ↔ gap check_e661935c6fa3_2 e :=
  gap_iff check_e661935c6fa3_2 e
example : tests check_e661935c6fa3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第三条（节选）　城市绿化应当坚持政府主导、社会参与、科学规划、因地制宜、建管并重的原则。
原则适用核对
-/
def check_e84057daca7b_3 : Rule := ⟨"城市绿化", none, .principle, "政府主导、社会参与、科学规划、因地制宜、建管并重的原则",
    "政府主导、社会参与、科学规划、因地制宜、建管并重的原则", [], none⟩
theorem rule_e84057daca7b_3 (e : Evidence) :
    review check_e84057daca7b_3 e = .unmet ↔ gap check_e84057daca7b_3 e :=
  gap_iff check_e84057daca7b_3 e
example : tests check_e84057daca7b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
