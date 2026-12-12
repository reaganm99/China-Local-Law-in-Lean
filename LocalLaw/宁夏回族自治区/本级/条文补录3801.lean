import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三条（节选）　社会救助工作应当遵循公开、公平、公正、便民、及时的原则。
原则适用核对
-/
def check_719fa6e5c2d3_3 : Rule := ⟨"社会救助工作", none, .principle, "公开、公平、公正、便民、及时的原则",
    "公开、公平、公正、便民、及时的原则", [], none⟩
theorem rule_719fa6e5c2d3_3 (e : Evidence) :
    review check_719fa6e5c2d3_3 e = .unmet ↔ gap check_719fa6e5c2d3_3 e :=
  gap_iff check_719fa6e5c2d3_3 e
example : tests check_719fa6e5c2d3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
