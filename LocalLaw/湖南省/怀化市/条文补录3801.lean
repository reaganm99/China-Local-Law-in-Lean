import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第四条（节选）　城市公园发展应当坚持政府主导、社会参与、统一规划、规范建设、科学管理的原则。
原则适用核对
-/
def check_946653ca0774_4 : Rule := ⟨"城市公园发展", none, .principle, "政府主导、社会参与、统一规划、规范建设、科学管理的原则",
    "政府主导、社会参与、统一规划、规范建设、科学管理的原则", [], none⟩
theorem rule_946653ca0774_4 (e : Evidence) :
    review check_946653ca0774_4 e = .unmet ↔ gap check_946653ca0774_4 e :=
  gap_iff check_946653ca0774_4 e
example : tests check_946653ca0774_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
