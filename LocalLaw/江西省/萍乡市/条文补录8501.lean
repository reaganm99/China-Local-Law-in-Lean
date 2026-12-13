import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第二条（节选）　本市与株洲市开展区域大气污染协同防治以及本市行政区域内开展大气污染协同防治适用本条例。
直接适用与事项核对
-/
def check_a1b2cdf143f9_2 : Rule :=
  ⟨none, "本市与株洲市开展区域大气污染协同防治以及本市行政区域内开展大气污染协同防治", .direct, "本条例", false⟩
theorem rule_a1b2cdf143f9_2 (e : Evidence) :
    review check_a1b2cdf143f9_2 e = expected check_a1b2cdf143f9_2 ↔ applies check_a1b2cdf143f9_2 e :=
  conclusion_iff check_a1b2cdf143f9_2 e
example : tests check_a1b2cdf143f9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第三十一条（节选）　萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构开展文明行为促进活动参照本条例执行。
参照执行与事项核对
-/
def check_2555d66fe92e_31 : Rule :=
  ⟨none, "萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构开展文明行为促进活动", .byReference, "本条例执行", false⟩
theorem rule_2555d66fe92e_31 (e : Evidence) :
    review check_2555d66fe92e_31 e = expected check_2555d66fe92e_31 ↔ applies check_2555d66fe92e_31 e :=
  conclusion_iff check_2555d66fe92e_31 e
example : tests check_2555d66fe92e_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第三条（节选）　本市行政区域内燃气发展规划、燃气设施建设与保护、燃气经营与服务、燃气使用与器具管理、燃气安全应急处置及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_481862debaf4_3 : Rule :=
  ⟨some "本市行政区域内", "燃气发展规划、燃气设施建设与保护、燃气经营与服务、燃气使用与器具管理、燃气安全应急处置及相关管理活动", .direct, "本条例", false⟩
theorem rule_481862debaf4_3 (e : Evidence) :
    review check_481862debaf4_3 e = expected check_481862debaf4_3 ↔ applies check_481862debaf4_3 e :=
  conclusion_iff check_481862debaf4_3 e
example : tests check_481862debaf4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第二十一条（节选）　萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构开展爱国卫生工作参照本条例执行。
参照执行与事项核对
-/
def check_76e8e76704ba_21 : Rule :=
  ⟨none, "萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构开展爱国卫生工作", .byReference, "本条例执行", false⟩
theorem rule_76e8e76704ba_21 (e : Evidence) :
    review check_76e8e76704ba_21 e = expected check_76e8e76704ba_21 ↔ applies check_76e8e76704ba_21 e :=
  conclusion_iff check_76e8e76704ba_21 e
example : tests check_76e8e76704ba_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第二十九条（节选）　萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构开展雷电灾害防御工作参照本条例执行。
参照执行与事项核对
-/
def check_b44bc086ec0b_29 : Rule :=
  ⟨none, "萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构开展雷电灾害防御工作", .byReference, "本条例执行", false⟩
theorem rule_b44bc086ec0b_29 (e : Evidence) :
    review check_b44bc086ec0b_29 e = expected check_b44bc086ec0b_29 ↔ applies check_b44bc086ec0b_29 e :=
  conclusion_iff check_b44bc086ec0b_29 e
example : tests check_b44bc086ec0b_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
