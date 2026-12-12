import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第三条（节选）　城乡社区体育健身设施管理应当坚持政府主导、社会参与、建管并重、安全有序、普惠共享、绿色低碳的原则。
原则适用核对
-/
def check_62ccfc1bdc97_3 : Rule := ⟨"城乡社区体育健身设施管理", none, .principle, "政府主导、社会参与、建管并重、安全有序、普惠共享、绿色低碳的原则",
    "政府主导、社会参与、建管并重、安全有序、普惠共享、绿色低碳的原则", [], none⟩
theorem rule_62ccfc1bdc97_3 (e : Evidence) :
    review check_62ccfc1bdc97_3 e = .unmet ↔ gap check_62ccfc1bdc97_3 e :=
  gap_iff check_62ccfc1bdc97_3 e
example : tests check_62ccfc1bdc97_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三条（节选）　美丽乡村建设应当遵循政府主导、村民主体、多方参与、因地制宜、注重长效的原则。
原则适用核对
-/
def check_bc287a6484ac_3 : Rule := ⟨"美丽乡村建设", none, .principle, "政府主导、村民主体、多方参与、因地制宜、注重长效的原则",
    "政府主导、村民主体、多方参与、因地制宜、注重长效的原则", [], none⟩
theorem rule_bc287a6484ac_3 (e : Evidence) :
    review check_bc287a6484ac_3 e = .unmet ↔ gap check_bc287a6484ac_3 e :=
  gap_iff check_bc287a6484ac_3 e
example : tests check_bc287a6484ac_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
