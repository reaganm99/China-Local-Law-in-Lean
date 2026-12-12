import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第三条（节选）　儿童友好城市建设应当坚持政府主导、部门协同、社会参与、儿童优先、城乡均衡、普惠共享的原则。
原则适用核对
-/
def check_7c267787f2b9_3 : Rule := ⟨"儿童友好城市建设", none, .principle, "政府主导、部门协同、社会参与、儿童优先、城乡均衡、普惠共享的原则",
    "政府主导、部门协同、社会参与、儿童优先、城乡均衡、普惠共享的原则", [], none⟩
theorem rule_7c267787f2b9_3 (e : Evidence) :
    review check_7c267787f2b9_3 e = .unmet ↔ gap check_7c267787f2b9_3 e :=
  gap_iff check_7c267787f2b9_3 e
example : tests check_7c267787f2b9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
