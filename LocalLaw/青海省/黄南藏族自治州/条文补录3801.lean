import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三条（节选）　城乡社区治理应当坚持党建引领、以人为本、改革创新、城乡统筹、因地制宜、突出特色和共建共治共享的原则。
原则适用核对
-/
def check_d296dc6e4d52_3 : Rule := ⟨"城乡社区治理", none, .principle, "党建引领、以人为本、改革创新、城乡统筹、因地制宜、突出特色和共建共治共享的原则",
    "党建引领、以人为本、改革创新、城乡统筹、因地制宜、突出特色和共建共治共享的原则", [], none⟩
theorem rule_d296dc6e4d52_3 (e : Evidence) :
    review check_d296dc6e4d52_3 e = .unmet ↔ gap check_d296dc6e4d52_3 e :=
  gap_iff check_d296dc6e4d52_3 e
example : tests check_d296dc6e4d52_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
