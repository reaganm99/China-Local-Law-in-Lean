import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十三条（节选）　市辖区集中式饮用水水源保护区、准保护区及相关流域的产业布局和产业结构调整，应当优先考虑生态环境承载能力以及饮用水水源安全的需要，
履行方式限定核对
-/
def check_45ea263bbe27_13 : Rule :=
  ⟨"市辖区集中式饮用水水源保护区、准保护区及相关流域的产业布局和产业结构调整，应当", "考虑生态环境承载能力以及饮用水水源安全的需要", .priority, none⟩
theorem rule_45ea263bbe27_13 (e : Evidence) :
    review check_45ea263bbe27_13 e = .met ↔ fulfilled check_45ea263bbe27_13 e :=
  met_iff check_45ea263bbe27_13 e
example : tests check_45ea263bbe27_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
