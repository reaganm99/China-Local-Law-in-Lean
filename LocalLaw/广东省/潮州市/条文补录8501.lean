import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第二条（节选）　本市行政区域内茶产业扶持、茶叶种植与加工、产品质量管控、茶叶品牌建设、茶文化推广等相关活动适用本条例规定。
直接适用与事项核对
-/
def check_11821b26a3c3_2 : Rule :=
  ⟨some "本市行政区域内", "茶产业扶持、茶叶种植与加工、产品质量管控、茶叶品牌建设、茶文化推广等相关活动", .direct, "本条例规定", false⟩
theorem rule_11821b26a3c3_2 (e : Evidence) :
    review check_11821b26a3c3_2 e = expected check_11821b26a3c3_2 ↔ applies check_11821b26a3c3_2 e :=
  conclusion_iff check_11821b26a3c3_2 e
example : tests check_11821b26a3c3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第八十一条（节选）　市人民代表大会及其常务委员会作出的有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_03071e0ac407_81 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_03071e0ac407_81 (e : Evidence) :
    review check_03071e0ac407_81 e = expected check_03071e0ac407_81 ↔ applies check_03071e0ac407_81 e :=
  conclusion_iff check_03071e0ac407_81 e
example : tests check_03071e0ac407_81 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第二条（节选）　本条例适用于在本市行政区域内开展潮州菜制作技艺传承、人才培养、产业资源开发利用、文化传播以及相关服务保障活动。
直接适用与事项核对
-/
def check_1958b54b07d0_2 : Rule :=
  ⟨some "在本市行政区域内", "开展潮州菜制作技艺传承、人才培养、产业资源开发利用、文化传播以及相关服务保障活动", .direct, "本条例", false⟩
theorem rule_1958b54b07d0_2 (e : Evidence) :
    review check_1958b54b07d0_2 e = expected check_1958b54b07d0_2 ↔ applies check_1958b54b07d0_2 e :=
  conclusion_iff check_1958b54b07d0_2 e
example : tests check_1958b54b07d0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
