import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第二条（节选）　本市行政区域内养犬行为以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c36c09a03563_2 : Rule :=
  ⟨some "本市行政区域内", "养犬行为以及相关管理活动", .direct, "本条例", false⟩
theorem rule_c36c09a03563_2 (e : Evidence) :
    review check_c36c09a03563_2 e = expected check_c36c09a03563_2 ↔ applies check_c36c09a03563_2 e :=
  conclusion_iff check_c36c09a03563_2 e
example : tests check_c36c09a03563_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_35f278c2ae71_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动", .direct, "本条例", false⟩
theorem rule_35f278c2ae71_2 (e : Evidence) :
    review check_35f278c2ae71_2 e = expected check_35f278c2ae71_2 ↔ applies check_35f278c2ae71_2 e :=
  conclusion_iff check_35f278c2ae71_2 e
example : tests check_35f278c2ae71_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
