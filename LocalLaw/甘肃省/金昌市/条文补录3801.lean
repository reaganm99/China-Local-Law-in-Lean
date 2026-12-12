import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第四条（节选）　生活垃圾分类工作应当遵循政府推动、全民参与、因地制宜、简便易行、系统治理的原则。
原则适用核对
-/
def check_640436e9e365_4 : Rule := ⟨"生活垃圾分类工作", none, .principle, "政府推动、全民参与、因地制宜、简便易行、系统治理的原则",
    "政府推动、全民参与、因地制宜、简便易行、系统治理的原则", [], none⟩
theorem rule_640436e9e365_4 (e : Evidence) :
    review check_640436e9e365_4 e = .unmet ↔ gap check_640436e9e365_4 e :=
  gap_iff check_640436e9e365_4 e
example : tests check_640436e9e365_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
