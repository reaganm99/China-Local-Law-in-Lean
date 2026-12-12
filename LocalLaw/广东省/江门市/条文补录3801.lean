import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第三条（节选）　山体保护应当遵循科学规划、保护为主、公众参与和损害担责的原则。
原则适用核对
-/
def check_9579775e6cac_3 : Rule := ⟨"山体保护", none, .principle, "科学规划、保护为主、公众参与和损害担责的原则",
    "科学规划、保护为主、公众参与和损害担责的原则", [], none⟩
theorem rule_9579775e6cac_3 (e : Evidence) :
    review check_9579775e6cac_3 e = .unmet ↔ gap check_9579775e6cac_3 e :=
  gap_iff check_9579775e6cac_3 e
example : tests check_9579775e6cac_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第三条（节选）　流域水质保护应当坚持保护优先、预防为主、统筹规划、综合治理、公众参与的原则。
原则适用核对
-/
def check_ed93aaefa81e_3 : Rule := ⟨"流域水质保护", none, .principle, "保护优先、预防为主、统筹规划、综合治理、公众参与的原则",
    "保护优先、预防为主、统筹规划、综合治理、公众参与的原则", [], none⟩
theorem rule_ed93aaefa81e_3 (e : Evidence) :
    review check_ed93aaefa81e_3 e = .unmet ↔ gap check_ed93aaefa81e_3 e :=
  gap_iff check_ed93aaefa81e_3 e
example : tests check_ed93aaefa81e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
