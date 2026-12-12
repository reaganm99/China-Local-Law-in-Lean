import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第二十二条（节选）　对实行政府定价或者政府指导价的收费停车场，应当按照路内高于路外、地面高于立体、地上高于地下、交通繁忙区段高于外围区段、交通拥堵时段高于空闲时段的原则，制定科学、合理的收费标准。
依规办理核对
-/
def check_e272a4ac54cd_22 : Rule := ⟨"对实行政府定价或者政府指导价的收费停车场，", none, .applyRule, "路内高于路外、地面高于立体、地上高于地下、交通繁忙区段高于外围区段、交通拥堵时段高于空闲时段的原则",
    "路内高于路外、地面高于立体、地上高于地下、交通繁忙区段高于外围区段、交通拥堵时段高于空闲时段的原则", [], some "制定科学、合理的收费标准"⟩
theorem rule_e272a4ac54cd_22 (e : Evidence) :
    review check_e272a4ac54cd_22 e = .unmet ↔ gap check_e272a4ac54cd_22 e :=
  gap_iff check_e272a4ac54cd_22 e
example : tests check_e272a4ac54cd_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三条（节选）　北之江流域水资源保护应当坚持政府主导、科学规划、合理利用、严格管理、公众参与、可持续发展的原则。
原则适用核对
-/
def check_657404751534_3 : Rule := ⟨"北之江流域水资源保护", none, .principle, "政府主导、科学规划、合理利用、严格管理、公众参与、可持续发展的原则",
    "政府主导、科学规划、合理利用、严格管理、公众参与、可持续发展的原则", [], none⟩
theorem rule_657404751534_3 (e : Evidence) :
    review check_657404751534_3 e = .unmet ↔ gap check_657404751534_3 e :=
  gap_iff check_657404751534_3 e
example : tests check_657404751534_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
