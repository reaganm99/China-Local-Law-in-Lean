import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第二十三条（节选）　本省其他水域与港澳的搜救合作参照适用本条例。
文内指定范围与参照适用
-/
def check_336f6937fc80_23 : Rule :=
  ⟨none, "本省其他水域与港澳的搜救合作", .byReference, "本条例", false⟩
theorem rule_336f6937fc80_23 (e : Evidence) :
    review check_336f6937fc80_23 e = expected check_336f6937fc80_23 ↔ applies check_336f6937fc80_23 e :=
  conclusion_iff check_336f6937fc80_23 e
example : tests check_336f6937fc80_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十七条（节选）　台湾同胞以其在台湾地区以外开设的公司、企业、其他经济组织作为投资者在本省的投资适用本办法。
文内指定范围与直接适用
-/
def check_96c1fcec6903_27 : Rule :=
  ⟨none, "台湾同胞以其在台湾地区以外开设的公司、企业、其他经济组织作为投资者在本省的投资", .direct, "本办法", false⟩
theorem rule_96c1fcec6903_27 (e : Evidence) :
    review check_96c1fcec6903_27 e = expected check_96c1fcec6903_27 ↔ applies check_96c1fcec6903_27 e :=
  conclusion_iff check_96c1fcec6903_27 e
example : tests check_96c1fcec6903_27 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四十五条（节选）　街道办事处属下的村，适用本办法；
文内指定范围与直接适用
-/
def check_232e4e643036_45 : Rule :=
  ⟨none, "街道办事处属下的村", .direct, "本办法", false⟩
theorem rule_232e4e643036_45 (e : Evidence) :
    review check_232e4e643036_45 e = expected check_232e4e643036_45 ↔ applies check_232e4e643036_45 e :=
  conclusion_iff check_232e4e643036_45 e
example : tests check_232e4e643036_45 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第六十九条（节选）　法律、法规授权的具有管理公共事务职能的组织在法定授权范围内实施市场监管，适用本条例有关规定。
文内指定范围与直接适用
-/
def check_4dc9ee201108_69 : Rule :=
  ⟨none, "法律、法规授权的具有管理公共事务职能的组织在法定授权范围内实施市场监管", .direct, "本条例有关规定", true⟩
theorem rule_4dc9ee201108_69 (e : Evidence) :
    review check_4dc9ee201108_69 e = expected check_4dc9ee201108_69 ↔ applies check_4dc9ee201108_69 e :=
  conclusion_iff check_4dc9ee201108_69 e
example : tests check_4dc9ee201108_69 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
