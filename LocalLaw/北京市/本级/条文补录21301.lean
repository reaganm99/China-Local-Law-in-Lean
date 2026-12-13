import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二条（节选）　在本市行政区域内的中小学校（以下简称学校）教育教学活动期间，在校学生人身伤害事故（以下简称事故）的预防与处理适用本条例。
文内指定范围与直接适用
-/
def check_d83eea7a6cd1_2 : Rule :=
  ⟨none, "在本市行政区域内的中小学校（以下简称学校）教育教学活动期间，在校学生人身伤害事故（以下简称事故）的预防与处理", .direct, "本条例", false⟩
theorem rule_d83eea7a6cd1_2 (e : Evidence) :
    review check_d83eea7a6cd1_2 e = expected check_d83eea7a6cd1_2 ↔ applies check_d83eea7a6cd1_2 e :=
  conclusion_iff check_d83eea7a6cd1_2 e
example : tests check_d83eea7a6cd1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第二条（节选）　本市行政区域内国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办学校及其他教育机构（以下统称民办学校）的活动，适用本办法。
文内指定范围与直接适用
-/
def check_637859406bb9_2 : Rule :=
  ⟨none, "本市行政区域内国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办学校及其他教育机构（以下统称民办学校）的活动", .direct, "本办法", false⟩
theorem rule_637859406bb9_2 (e : Evidence) :
    review check_637859406bb9_2 e = expected check_637859406bb9_2 ↔ applies check_637859406bb9_2 e :=
  conclusion_iff check_637859406bb9_2 e
example : tests check_637859406bb9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
