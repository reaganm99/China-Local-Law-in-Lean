import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
原文节选
第二条（节选）　本规定适用于本市与中山市、江门市固体废物污染协同防治及有关活动。
直接适用与事项核对
-/
def check_03ce6f31901d_2 : Rule :=
  ⟨none, "本市与中山市、江门市固体废物污染协同防治及有关活动", .direct, "本规定", false⟩
theorem rule_03ce6f31901d_2 (e : Evidence) :
    review check_03ce6f31901d_2 e = expected check_03ce6f31901d_2 ↔ applies check_03ce6f31901d_2 e :=
  conclusion_iff check_03ce6f31901d_2 e
example : tests check_03ce6f31901d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二条（节选）　本条例适用于本市行政区域。
直接适用与事项核对
-/
def check_13467acd212a_2 : Rule :=
  ⟨none, "本市行政区域", .direct, "本条例", false⟩
theorem rule_13467acd212a_2 (e : Evidence) :
    review check_13467acd212a_2 e = expected check_13467acd212a_2 ↔ applies check_13467acd212a_2 e :=
  conclusion_iff check_13467acd212a_2 e
example : tests check_13467acd212a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第二条（节选）　本市各级政府非税收入的征收管理、资金管理、票据管理及监督检查，适用本条例。
直接适用与事项核对
-/
def check_020f70037f84_2 : Rule :=
  ⟨none, "本市各级政府非税收入的征收管理、资金管理、票据管理及监督检查", .direct, "本条例", false⟩
theorem rule_020f70037f84_2 (e : Evidence) :
    review check_020f70037f84_2 e = expected check_020f70037f84_2 ↔ applies check_020f70037f84_2 e :=
  conclusion_iff check_020f70037f84_2 e
example : tests check_020f70037f84_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
