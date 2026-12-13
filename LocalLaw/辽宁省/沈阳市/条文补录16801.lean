import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第二条（节选）　本市行政区域内养犬行为及其管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c11c48ceb4c5_2 : Rule :=
  ⟨some "本市行政区域内", "养犬行为及其管理", .direct, "本条例", false⟩
theorem rule_c11c48ceb4c5_2 (e : Evidence) :
    review check_c11c48ceb4c5_2 e = expected check_c11c48ceb4c5_2 ↔ applies check_c11c48ceb4c5_2 e :=
  conclusion_iff check_c11c48ceb4c5_2 e
example : tests check_c11c48ceb4c5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第三条（节选）　本市行政区域内再生资源的处理、回收、利用及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_66861cdfde92_3 : Rule :=
  ⟨some "本市行政区域内", "再生资源的处理、回收、利用及其监督管理", .direct, "本条例", false⟩
theorem rule_66861cdfde92_3 (e : Evidence) :
    review check_66861cdfde92_3 e = expected check_66861cdfde92_3 ↔ applies check_66861cdfde92_3 e :=
  conclusion_iff check_66861cdfde92_3 e
example : tests check_66861cdfde92_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第二条（节选）　本市地方性法规的制定、修改、废止、解释以及其他相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_cbc36c1f145c_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止、解释以及其他相关活动", .direct, "本条例", false⟩
theorem rule_cbc36c1f145c_2 (e : Evidence) :
    review check_cbc36c1f145c_2 e = expected check_cbc36c1f145c_2 ↔ applies check_cbc36c1f145c_2 e :=
  conclusion_iff check_cbc36c1f145c_2 e
example : tests check_cbc36c1f145c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二条（节选）　本市行政区域内城市地下空间的开发利用以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_bb6f50f8b131_2 : Rule :=
  ⟨some "本市行政区域内", "城市地下空间的开发利用以及相关管理活动", .direct, "本条例", false⟩
theorem rule_bb6f50f8b131_2 (e : Evidence) :
    review check_bb6f50f8b131_2 e = expected check_bb6f50f8b131_2 ↔ applies check_bb6f50f8b131_2 e :=
  conclusion_iff check_bb6f50f8b131_2 e
example : tests check_bb6f50f8b131_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二条（节选）　本市行政区域内燃气发展规划与建设、燃气经营与应急保障、燃气使用、燃气设施保护、燃气安全事故预防与处置以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0c4013472330_2 : Rule :=
  ⟨some "本市行政区域内", "燃气发展规划与建设、燃气经营与应急保障、燃气使用、燃气设施保护、燃气安全事故预防与处置以及相关管理活动", .direct, "本条例", false⟩
theorem rule_0c4013472330_2 (e : Evidence) :
    review check_0c4013472330_2 e = expected check_0c4013472330_2 ↔ applies check_0c4013472330_2 e :=
  conclusion_iff check_0c4013472330_2 e
example : tests check_0c4013472330_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十九条（节选）　院前医疗急救网络开展突发事件紧急医学救援和重大活动现场医疗保障工作，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_12142d42b192_19 : Rule :=
  ⟨none, "院前医疗急救网络开展突发事件紧急医学救援和重大活动现场医疗保障工作", .byReference, "本条例执行", false⟩
theorem rule_12142d42b192_19 (e : Evidence) :
    review check_12142d42b192_19 e = expected check_12142d42b192_19 ↔ applies check_12142d42b192_19 e :=
  conclusion_iff check_12142d42b192_19 e
example : tests check_12142d42b192_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
