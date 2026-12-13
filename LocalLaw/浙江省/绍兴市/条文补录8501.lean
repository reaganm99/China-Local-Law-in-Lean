import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二条（节选）　绍兴古城的保护、利用、管理和监督检查等活动,适用本条例。
直接适用与事项核对
-/
def check_d94837381a7b_2 : Rule :=
  ⟨none, "绍兴古城的保护、利用、管理和监督检查等活动,", .direct, "本条例", false⟩
theorem rule_d94837381a7b_2 (e : Evidence) :
    review check_d94837381a7b_2 e = expected check_d94837381a7b_2 ↔ applies check_d94837381a7b_2 e :=
  conclusion_iff check_d94837381a7b_2 e
example : tests check_d94837381a7b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第二条（节选）　绍兴老字号的认定、保护、发展以及相关的管理活动，适用本条例。
直接适用与事项核对
-/
def check_bb72ebc40a63_2 : Rule :=
  ⟨none, "绍兴老字号的认定、保护、发展以及相关的管理活动", .direct, "本条例", false⟩
theorem rule_bb72ebc40a63_2 (e : Evidence) :
    review check_bb72ebc40a63_2 e = expected check_bb72ebc40a63_2 ↔ applies check_bb72ebc40a63_2 e :=
  conclusion_iff check_bb72ebc40a63_2 e
example : tests check_bb72ebc40a63_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
