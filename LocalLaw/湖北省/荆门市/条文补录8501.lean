import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会作出的有关法规性决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_fcaf3647d60e_67 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的有关法规性决定", .direct, "本条例的有关规定", true⟩
theorem rule_fcaf3647d60e_67 (e : Evidence) :
    review check_fcaf3647d60e_67 e = expected check_fcaf3647d60e_67 ↔ applies check_fcaf3647d60e_67 e :=
  conclusion_iff check_fcaf3647d60e_67 e
example : tests check_fcaf3647d60e_67 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第二条（节选）　本条例适用于屈家岭遗址的考古发掘、文物保护、科学研究、展示利用、传播交流等活动。
直接适用与事项核对
-/
def check_7f8ef39a9961_2 : Rule :=
  ⟨none, "屈家岭遗址的考古发掘、文物保护、科学研究、展示利用、传播交流等活动", .direct, "本条例", false⟩
theorem rule_7f8ef39a9961_2 (e : Evidence) :
    review check_7f8ef39a9961_2 e = expected check_7f8ef39a9961_2 ↔ applies check_7f8ef39a9961_2 e :=
  conclusion_iff check_7f8ef39a9961_2 e
example : tests check_7f8ef39a9961_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第二条（节选）　本条例适用于荆门市行政区域内苏家垄遗址的考古发掘、文物保护、科学研究、展示利用、传播交流及其监督管理等活动。
直接适用与事项核对
-/
def check_4fc121543f21_2 : Rule :=
  ⟨none, "荆门市行政区域内苏家垄遗址的考古发掘、文物保护、科学研究、展示利用、传播交流及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_4fc121543f21_2 (e : Evidence) :
    review check_4fc121543f21_2 e = expected check_4fc121543f21_2 ↔ applies check_4fc121543f21_2 e :=
  conclusion_iff check_4fc121543f21_2 e
example : tests check_4fc121543f21_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
