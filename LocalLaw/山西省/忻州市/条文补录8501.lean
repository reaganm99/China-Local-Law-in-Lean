import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第二条（节选）　五台山风景名胜区的规划、保护、利用、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_0862ef7bf1b2_2 : Rule :=
  ⟨none, "五台山风景名胜区的规划、保护、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_0862ef7bf1b2_2 (e : Evidence) :
    review check_0862ef7bf1b2_2 e = expected check_0862ef7bf1b2_2 ↔ applies check_0862ef7bf1b2_2 e :=
  conclusion_iff check_0862ef7bf1b2_2 e
example : tests check_0862ef7bf1b2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第二条（节选）　佛光寺文化景观的保护管理、弘扬利用、保障监督等相关活动，适用本条例。
直接适用与事项核对
-/
def check_77e73790b1e4_2 : Rule :=
  ⟨none, "佛光寺文化景观的保护管理、弘扬利用、保障监督等相关活动", .direct, "本条例", false⟩
theorem rule_77e73790b1e4_2 (e : Evidence) :
    review check_77e73790b1e4_2 e = expected check_77e73790b1e4_2 ↔ applies check_77e73790b1e4_2 e :=
  conclusion_iff check_77e73790b1e4_2 e
example : tests check_77e73790b1e4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第二条（节选）　本市行政区域内城镇开发边界以外，农村集体建设用地上村民新建、改建、扩建和翻建农村自建房屋的规划、建设、管理活动适用本条例。
直接适用与事项核对
-/
def check_43854c23a3e5_2 : Rule :=
  ⟨some "本市行政区域内", "城镇开发边界以外，农村集体建设用地上村民新建、改建、扩建和翻建农村自建房屋的规划、建设、管理活动", .direct, "本条例", false⟩
theorem rule_43854c23a3e5_2 (e : Evidence) :
    review check_43854c23a3e5_2 e = expected check_43854c23a3e5_2 ↔ applies check_43854c23a3e5_2 e :=
  conclusion_iff check_43854c23a3e5_2 e
example : tests check_43854c23a3e5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第二条（节选）　本行政区域内发展有机旱作农业的相关活动适用本条例。
直接适用与事项核对
-/
def check_f9ee8a9e03da_2 : Rule :=
  ⟨none, "本行政区域内发展有机旱作农业的相关活动", .direct, "本条例", false⟩
theorem rule_f9ee8a9e03da_2 (e : Evidence) :
    review check_f9ee8a9e03da_2 e = expected check_f9ee8a9e03da_2 ↔ applies check_f9ee8a9e03da_2 e :=
  conclusion_iff check_f9ee8a9e03da_2 e
example : tests check_f9ee8a9e03da_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二条（节选）　本条例适用于在本市行政区域内从事长城保护、管理、研究、利用等活动。
直接适用与事项核对
-/
def check_b2f38f12b7e2_2 : Rule :=
  ⟨some "在本市行政区域内", "从事长城保护、管理、研究、利用等活动", .direct, "本条例", false⟩
theorem rule_b2f38f12b7e2_2 (e : Evidence) :
    review check_b2f38f12b7e2_2 e = expected check_b2f38f12b7e2_2 ↔ applies check_b2f38f12b7e2_2 e :=
  conclusion_iff check_b2f38f12b7e2_2 e
example : tests check_b2f38f12b7e2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
