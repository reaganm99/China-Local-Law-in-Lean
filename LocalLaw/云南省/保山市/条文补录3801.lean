import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第十三条（节选）　纳入集中式饮用水水源地名录的水源地，应当依照国家有关技术规范划定集中式饮用水水源保护区。
依规办理核对
-/
def check_98ccfe2faed2_13 : Rule := ⟨"纳入集中式饮用水水源地名录的水源地，", none, .applyRule, "国家有关技术规范",
    "国家有关技术规范", [], some "划定集中式饮用水水源保护区"⟩
theorem rule_98ccfe2faed2_13 (e : Evidence) :
    review check_98ccfe2faed2_13 e = .unmet ↔ gap check_98ccfe2faed2_13 e :=
  gap_iff check_98ccfe2faed2_13 e
example : tests check_98ccfe2faed2_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
