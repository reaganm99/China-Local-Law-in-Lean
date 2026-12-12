import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第三条（节选）　不可降解塑料制品管理工作应当坚持政府引导、源头管控、综合治理、公众参与的原则。
原则适用核对
-/
def check_91f41f89ee51_3 : Rule := ⟨"不可降解塑料制品管理工作", none, .principle, "政府引导、源头管控、综合治理、公众参与的原则",
    "政府引导、源头管控、综合治理、公众参与的原则", [], none⟩
theorem rule_91f41f89ee51_3 (e : Evidence) :
    review check_91f41f89ee51_3 e = .unmet ↔ gap check_91f41f89ee51_3 e :=
  gap_iff check_91f41f89ee51_3 e
example : tests check_91f41f89ee51_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
