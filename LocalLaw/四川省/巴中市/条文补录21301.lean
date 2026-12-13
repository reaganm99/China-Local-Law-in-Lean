import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十九条（节选）　市人民政府规章的备案审查，适用《四川省各级人民代表大会常务委员会备案审查条例》。
文内指定范围与直接适用
-/
def check_a86a5b2b49ea_69 : Rule :=
  ⟨none, "市人民政府规章的备案审查", .direct, "《四川省各级人民代表大会常务委员会备案审查条例》", false⟩
theorem rule_a86a5b2b49ea_69 (e : Evidence) :
    review check_a86a5b2b49ea_69 e = expected check_a86a5b2b49ea_69 ↔ applies check_a86a5b2b49ea_69 e :=
  conclusion_iff check_a86a5b2b49ea_69 e
example : tests check_a86a5b2b49ea_69 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第十八条（节选）　孔明灯的燃放管理参照适用本条例。
文内指定范围与参照适用
-/
def check_7226f18ca2a7_18 : Rule :=
  ⟨none, "孔明灯的燃放管理", .byReference, "本条例", false⟩
theorem rule_7226f18ca2a7_18 (e : Evidence) :
    review check_7226f18ca2a7_18 e = expected check_7226f18ca2a7_18 ↔ applies check_7226f18ca2a7_18 e :=
  conclusion_iff check_7226f18ca2a7_18 e
example : tests check_7226f18ca2a7_18 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
