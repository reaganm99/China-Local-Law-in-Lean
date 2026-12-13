import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二条（节选）　本条例适用于徽州古城的规划、保护、管理和利用等活动。
直接适用与事项核对
-/
def check_e00c3f7fa86a_2 : Rule :=
  ⟨none, "徽州古城的规划、保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_e00c3f7fa86a_2 (e : Evidence) :
    review check_e00c3f7fa86a_2 e = expected check_e00c3f7fa86a_2 ↔ applies check_e00c3f7fa86a_2 e :=
  conclusion_iff check_e00c3f7fa86a_2 e
example : tests check_e00c3f7fa86a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第二条（节选）　本市行政区域内其他名茶的保护和管理，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_804c3d8efeb6_2 : Rule :=
  ⟨some "本市行政区域内", "其他名茶的保护和管理", .byReference, "本条例的有关规定执行", true⟩
theorem rule_804c3d8efeb6_2 (e : Evidence) :
    review check_804c3d8efeb6_2 e = expected check_804c3d8efeb6_2 ↔ applies check_804c3d8efeb6_2 e :=
  conclusion_iff check_804c3d8efeb6_2 e
example : tests check_804c3d8efeb6_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第二条（节选）　本条例适用于屯溪老街的保护、管理和利用。
直接适用与事项核对
-/
def check_0a4f9a15755d_2 : Rule :=
  ⟨none, "屯溪老街的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_0a4f9a15755d_2 (e : Evidence) :
    review check_0a4f9a15755d_2 e = expected check_0a4f9a15755d_2 ↔ applies check_0a4f9a15755d_2 e :=
  conclusion_iff check_0a4f9a15755d_2 e
example : tests check_0a4f9a15755d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第二条（节选）　本条例适用于齐云山风景名胜区保护管理活动。
直接适用与事项核对
-/
def check_cd4986b2bce7_2 : Rule :=
  ⟨none, "齐云山风景名胜区保护管理活动", .direct, "本条例", false⟩
theorem rule_cd4986b2bce7_2 (e : Evidence) :
    review check_cd4986b2bce7_2 e = expected check_cd4986b2bce7_2 ↔ applies check_cd4986b2bce7_2 e :=
  conclusion_iff check_cd4986b2bce7_2 e
example : tests check_cd4986b2bce7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
