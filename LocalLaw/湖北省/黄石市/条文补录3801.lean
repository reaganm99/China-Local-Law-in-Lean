import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第三条（节选）　城镇排水与污水处理应当遵循科学规划、配套建设、建管并重、雨污分流、保障安全、综合利用的原则。
原则适用核对
-/
def check_81ad4ce469b3_3 : Rule := ⟨"城镇排水与污水处理", none, .principle, "科学规划、配套建设、建管并重、雨污分流、保障安全、综合利用的原则",
    "科学规划、配套建设、建管并重、雨污分流、保障安全、综合利用的原则", [], none⟩
theorem rule_81ad4ce469b3_3 (e : Evidence) :
    review check_81ad4ce469b3_3 e = .unmet ↔ gap check_81ad4ce469b3_3 e :=
  gap_iff check_81ad4ce469b3_3 e
example : tests check_81ad4ce469b3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第十三条（节选）　饮用水水源地应当按照国家有关技术规范划定饮用水水源保护区。
依规办理核对
-/
def check_915e26d67ffc_13 : Rule := ⟨"饮用水水源地", none, .applyRule, "国家有关技术规范",
    "国家有关技术规范", [], some "划定饮用水水源保护区"⟩
theorem rule_915e26d67ffc_13 (e : Evidence) :
    review check_915e26d67ffc_13 e = .unmet ↔ gap check_915e26d67ffc_13 e :=
  gap_iff check_915e26d67ffc_13 e
example : tests check_915e26d67ffc_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
