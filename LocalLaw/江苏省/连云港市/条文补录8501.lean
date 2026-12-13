import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第二条（节选）　本市城市化地区以外的乡村清洁活动，适用本条例。
直接适用与事项核对
-/
def check_93087593f13e_2 : Rule :=
  ⟨none, "本市城市化地区以外的乡村清洁活动", .direct, "本条例", false⟩
theorem rule_93087593f13e_2 (e : Evidence) :
    review check_93087593f13e_2 e = expected check_93087593f13e_2 ↔ applies check_93087593f13e_2 e :=
  conclusion_iff check_93087593f13e_2 e
example : tests check_93087593f13e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第三十条（节选）　本市行政区域内中心城区以外区域的农贸市场规划、建设、经营和管理活动，参照本条例执行。
参照执行与事项核对
-/
def check_066b49700ce5_30 : Rule :=
  ⟨some "本市行政区域内", "中心城区以外区域的农贸市场规划、建设、经营和管理活动", .byReference, "本条例执行", false⟩
theorem rule_066b49700ce5_30 (e : Evidence) :
    review check_066b49700ce5_30 e = expected check_066b49700ce5_30 ↔ applies check_066b49700ce5_30 e :=
  conclusion_iff check_066b49700ce5_30 e
example : tests check_066b49700ce5_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第二条（节选）　本市行政区域和管辖海域内旅游的规划建设、资源保护、产业促进、经营服务以及保障支持等活动，适用本条例。
直接适用与事项核对
-/
def check_1f5b34e1be37_2 : Rule :=
  ⟨none, "本市行政区域和管辖海域内旅游的规划建设、资源保护、产业促进、经营服务以及保障支持等活动", .direct, "本条例", false⟩
theorem rule_1f5b34e1be37_2 (e : Evidence) :
    review check_1f5b34e1be37_2 e = expected check_1f5b34e1be37_2 ↔ applies check_1f5b34e1be37_2 e :=
  conclusion_iff check_1f5b34e1be37_2 e
example : tests check_1f5b34e1be37_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二条（节选）　本条例适用于本市管辖海域内海岛及其周边海域生态系统的规划、保护、利用以及相关活动。
直接适用与事项核对
-/
def check_6cff3ba4926c_2 : Rule :=
  ⟨none, "本市管辖海域内海岛及其周边海域生态系统的规划、保护、利用以及相关活动", .direct, "本条例", false⟩
theorem rule_6cff3ba4926c_2 (e : Evidence) :
    review check_6cff3ba4926c_2 e = expected check_6cff3ba4926c_2 ↔ applies check_6cff3ba4926c_2 e :=
  conclusion_iff check_6cff3ba4926c_2 e
example : tests check_6cff3ba4926c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第二条（节选）　本条例适用于本市管辖海域内海洋牧场的规划建设、开发经营、生态保护、监督管理等相关活动。
直接适用与事项核对
-/
def check_a6b684cc7f61_2 : Rule :=
  ⟨none, "本市管辖海域内海洋牧场的规划建设、开发经营、生态保护、监督管理等相关活动", .direct, "本条例", false⟩
theorem rule_a6b684cc7f61_2 (e : Evidence) :
    review check_a6b684cc7f61_2 e = expected check_a6b684cc7f61_2 ↔ applies check_a6b684cc7f61_2 e :=
  conclusion_iff check_a6b684cc7f61_2 e
example : tests check_a6b684cc7f61_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第五十三条（节选）　乡镇区域供水水源的保护和监督管理工作，参照本条例执行。
参照执行与事项核对
-/
def check_52b7c05a78a8_53 : Rule :=
  ⟨none, "乡镇区域供水水源的保护和监督管理工作", .byReference, "本条例执行", false⟩
theorem rule_52b7c05a78a8_53 (e : Evidence) :
    review check_52b7c05a78a8_53 e = expected check_52b7c05a78a8_53 ↔ applies check_52b7c05a78a8_53 e :=
  conclusion_iff check_52b7c05a78a8_53 e
example : tests check_52b7c05a78a8_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第四十三条（节选）　石化产业基地拓展区和柘汪临港产业区化工园区的建设和管理，参照本条例执行。
参照执行与事项核对
-/
def check_b1fcfe8310a3_43 : Rule :=
  ⟨none, "石化产业基地拓展区和柘汪临港产业区化工园区的建设和管理", .byReference, "本条例执行", false⟩
theorem rule_b1fcfe8310a3_43 (e : Evidence) :
    review check_b1fcfe8310a3_43 e = expected check_b1fcfe8310a3_43 ↔ applies check_b1fcfe8310a3_43 e :=
  conclusion_iff check_b1fcfe8310a3_43 e
example : tests check_b1fcfe8310a3_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
