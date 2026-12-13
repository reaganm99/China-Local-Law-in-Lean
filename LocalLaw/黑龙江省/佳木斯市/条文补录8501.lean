import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第七十七条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例的有关规定。
直接适用与事项核对
-/
def check_90be3d8a3bbb_77 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例的有关规定", true⟩
theorem rule_90be3d8a3bbb_77 (e : Evidence) :
    review check_90be3d8a3bbb_77 e = expected check_90be3d8a3bbb_77 ↔ applies check_90be3d8a3bbb_77 e :=
  conclusion_iff check_90be3d8a3bbb_77 e
example : tests check_90be3d8a3bbb_77 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第三十九条（节选）　政府派出机关所辖区域的市容和环境卫生管理活动适用本条例。
直接适用与事项核对
-/
def check_a084b2183d8e_39 : Rule :=
  ⟨none, "政府派出机关所辖区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_a084b2183d8e_39 (e : Evidence) :
    review check_a084b2183d8e_39 e = expected check_a084b2183d8e_39 ↔ applies check_a084b2183d8e_39 e :=
  conclusion_iff check_a084b2183d8e_39 e
example : tests check_a084b2183d8e_39 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第二条（节选）　本条例适用于本市城市（含建制镇）规划区内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_ef3f9f89286a_2 : Rule :=
  ⟨none, "本市城市（含建制镇）规划区内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_ef3f9f89286a_2 (e : Evidence) :
    review check_ef3f9f89286a_2 e = expected check_ef3f9f89286a_2 ↔ applies check_ef3f9f89286a_2 e :=
  conclusion_iff check_ef3f9f89286a_2 e
example : tests check_ef3f9f89286a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
