import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第二条（节选）　本市制定、修改、废止、解释地方性法规以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d308f6e77b95_2 : Rule :=
  ⟨none, "本市制定、修改、废止、解释地方性法规以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_d308f6e77b95_2 (e : Evidence) :
    review check_d308f6e77b95_2 e = expected check_d308f6e77b95_2 ↔ applies check_d308f6e77b95_2 e :=
  conclusion_iff check_d308f6e77b95_2 e
example : tests check_d308f6e77b95_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二条（节选）　本市及县（市）城市建成区内养犬行为及其相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3a41ff4b21d5_2 : Rule :=
  ⟨none, "本市及县（市）城市建成区内养犬行为及其相关管理活动", .direct, "本条例", false⟩
theorem rule_3a41ff4b21d5_2 (e : Evidence) :
    review check_3a41ff4b21d5_2 e = expected check_3a41ff4b21d5_2 ↔ applies check_3a41ff4b21d5_2 e :=
  conclusion_iff check_3a41ff4b21d5_2 e
example : tests check_3a41ff4b21d5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
