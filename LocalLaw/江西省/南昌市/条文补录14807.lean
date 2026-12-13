import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三条（节选）　本条例适用于市城市规划区和航空港的出租汽车经营者、驾驶员和乘客、承租人以及与出租汽车业务相关的单位、个人。
直接适用与事项核对
-/
def check_0f9b0e745a36_3 : Rule :=
  ⟨none, "市城市规划区和航空港的出租汽车经营者、驾驶员和乘客、承租人以及与出租汽车业务相关的单位、个人", .direct, "本条例", false⟩
theorem rule_0f9b0e745a36_3 (e : Evidence) :
    review check_0f9b0e745a36_3 e = expected check_0f9b0e745a36_3 ↔ applies check_0f9b0e745a36_3 e :=
  conclusion_iff check_0f9b0e745a36_3 e
example : tests check_0f9b0e745a36_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三条（节选）　本条例适用于高新区内的组织和个人。
直接适用与事项核对
-/
def check_047e107cf487_3 : Rule :=
  ⟨none, "高新区内的组织和个人", .direct, "本条例", false⟩
theorem rule_047e107cf487_3 (e : Evidence) :
    review check_047e107cf487_3 e = expected check_047e107cf487_3 ↔ applies check_047e107cf487_3 e :=
  conclusion_iff check_047e107cf487_3 e
example : tests check_047e107cf487_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
