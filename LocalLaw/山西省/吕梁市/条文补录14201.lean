import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第二条（节选）　本条例适用于本市行政区域城镇开发边界以外绿化的规划、建设、管护及其监督活动。
直接适用与事项核对
-/
def check_9fe9c63433b4_2 : Rule :=
  ⟨none, "本市行政区域城镇开发边界以外绿化的规划、建设、管护及其监督活动", .direct, "本条例", false⟩
theorem rule_9fe9c63433b4_2 (e : Evidence) :
    review check_9fe9c63433b4_2 e = expected check_9fe9c63433b4_2 ↔ applies check_9fe9c63433b4_2 e :=
  conclusion_iff check_9fe9c63433b4_2 e
example : tests check_9fe9c63433b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第二条（节选）　公共交通、道路客货运输等专用车辆的停车管理活动，不适用本条例。
排除适用与事项核对
-/
def check_c0ab153d938a_2 : Rule :=
  ⟨none, "公共交通、道路客货运输等专用车辆的停车管理活动", .exclude, "本条例", false⟩
theorem rule_c0ab153d938a_2 (e : Evidence) :
    review check_c0ab153d938a_2 e = expected check_c0ab153d938a_2 ↔ applies check_c0ab153d938a_2 e :=
  conclusion_iff check_c0ab153d938a_2 e
example : tests check_c0ab153d938a_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第三条（节选）　凡在柳林泉域水资源保护区域内从事开发、利用、保护和管理泉域水资源的活动，均适用本条例。
直接适用与事项核对
-/
def check_df5ebb7a5476_3 : Rule :=
  ⟨none, "凡在柳林泉域水资源保护区域内从事开发、利用、保护和管理泉域水资源的活动", .direct, "本条例", false⟩
theorem rule_df5ebb7a5476_3 (e : Evidence) :
    review check_df5ebb7a5476_3 e = expected check_df5ebb7a5476_3 ↔ applies check_df5ebb7a5476_3 e :=
  conclusion_iff check_df5ebb7a5476_3 e
example : tests check_df5ebb7a5476_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
