import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二条（节选）　本省行政区域内交通建设工程质量与安全生产，以及对其实施的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_27bf1934bd0d_2 : Rule :=
  ⟨some "本省行政区域内", "交通建设工程质量与安全生产，以及对其实施的监督管理", .direct, "本条例", false⟩
theorem rule_27bf1934bd0d_2 (e : Evidence) :
    review check_27bf1934bd0d_2 e = expected check_27bf1934bd0d_2 ↔ applies check_27bf1934bd0d_2 e :=
  conclusion_iff check_27bf1934bd0d_2 e
example : tests check_27bf1934bd0d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十九条（节选）　幼儿园的幼儿人身伤害事故预防与处理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_16bc05201aec_59 : Rule :=
  ⟨none, "幼儿园的幼儿人身伤害事故预防与处理", .byReference, "本条例执行", false⟩
theorem rule_16bc05201aec_59 (e : Evidence) :
    review check_16bc05201aec_59 e = expected check_16bc05201aec_59 ↔ applies check_16bc05201aec_59 e :=
  conclusion_iff check_16bc05201aec_59 e
example : tests check_16bc05201aec_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第二条（节选）　自然人、法人和其他组织在本省行政区域内开展《慈善法》规定的慈善活动以及与慈善有关的活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_b7594f51f245_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本省行政区域内开展《慈善法》规定的慈善活动以及与慈善有关的活动", .direct, "本办法", false⟩
theorem rule_b7594f51f245_2 (e : Evidence) :
    review check_b7594f51f245_2 e = expected check_b7594f51f245_2 ↔ applies check_b7594f51f245_2 e :=
  conclusion_iff check_b7594f51f245_2 e
example : tests check_b7594f51f245_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第二十五条（节选）　城市街道办事处所辖的村民委员会，经济技术开发区、工业园区、风景名胜区、国有场（矿）等区域内的村民委员会，适用本办法。
独立分句的直接适用与事项核对
-/
def check_a76189e16ff2_25 : Rule :=
  ⟨none, "城市街道办事处所辖的村民委员会，经济技术开发区、工业园区、风景名胜区、国有场（矿）等区域内的村民委员会", .direct, "本办法", false⟩
theorem rule_a76189e16ff2_25 (e : Evidence) :
    review check_a76189e16ff2_25 e = expected check_a76189e16ff2_25 ↔ applies check_a76189e16ff2_25 e :=
  conclusion_iff check_a76189e16ff2_25 e
example : tests check_a76189e16ff2_25 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二条（节选）　国家机构以外的社会组织或者个人，利用非国家财政性经费，在本省行政区域内面向社会举办民办学校及其他教育机构（以下统称民办学校）的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f367c1328ca0_2 : Rule :=
  ⟨none, "国家机构以外的社会组织或者个人，利用非国家财政性经费，在本省行政区域内面向社会举办民办学校及其他教育机构（以下统称民办学校）的活动", .direct, "本条例", false⟩
theorem rule_f367c1328ca0_2 (e : Evidence) :
    review check_f367c1328ca0_2 e = expected check_f367c1328ca0_2 ↔ applies check_f367c1328ca0_2 e :=
  conclusion_iff check_f367c1328ca0_2 e
example : tests check_f367c1328ca0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二条（节选）　本省行政区域内航道和港口的规划、建设、养护、保护，港口和水路运输经营，水上交通安全及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_44737141bb83_2 : Rule :=
  ⟨some "本省行政区域内", "航道和港口的规划、建设、养护、保护，港口和水路运输经营，水上交通安全及其监督管理", .direct, "本条例", false⟩
theorem rule_44737141bb83_2 (e : Evidence) :
    review check_44737141bb83_2 e = expected check_44737141bb83_2 ↔ applies check_44737141bb83_2 e :=
  conclusion_iff check_44737141bb83_2 e
example : tests check_44737141bb83_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准设区的市的地方性法规等立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_797d3d25c0f4_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会批准设区的市的地方性法规等立法活动", .direct, "本条例", false⟩
theorem rule_797d3d25c0f4_2 (e : Evidence) :
    review check_797d3d25c0f4_2 e = expected check_797d3d25c0f4_2 ↔ applies check_797d3d25c0f4_2 e :=
  conclusion_iff check_797d3d25c0f4_2 e
example : tests check_797d3d25c0f4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二条（节选）　本条例适用于本省行政区域内遗体捐献及其相关活动。
独立分句的直接适用与事项核对
-/
def check_81daaf1c6ef2_2 : Rule :=
  ⟨some "本省行政区域内", "遗体捐献及其相关活动", .direct, "本条例", false⟩
theorem rule_81daaf1c6ef2_2 (e : Evidence) :
    review check_81daaf1c6ef2_2 e = expected check_81daaf1c6ef2_2 ↔ applies check_81daaf1c6ef2_2 e :=
  conclusion_iff check_81daaf1c6ef2_2 e
example : tests check_81daaf1c6ef2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第二条（节选）　本条例适用于在本省行政区域内长江干流和与长江干流相连的赣江、抚河、信江、饶河、修河、鄱阳湖等通航水域（以下统称通航水域）航行、停泊的船舶，以及船舶相关作业活动的污染防治和监督管理。
独立分句的直接适用与事项核对
-/
def check_9105903affcf_2 : Rule :=
  ⟨some "在本省行政区域内", "长江干流和与长江干流相连的赣江、抚河、信江、饶河、修河、鄱阳湖等通航水域（以下统称通航水域）航行、停泊的船舶，以及船舶相关作业活动的污染防治和监督管理", .direct, "本条例", false⟩
theorem rule_9105903affcf_2 (e : Evidence) :
    review check_9105903affcf_2 e = expected check_9105903affcf_2 ↔ applies check_9105903affcf_2 e :=
  conclusion_iff check_9105903affcf_2 e
example : tests check_9105903affcf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第二条（节选）　本省行政区域内非道路移动机械排气污染防治及其监督管理等活动,适用本条例。
独立分句的直接适用与事项核对
-/
def check_272ee52d9bcb_2 : Rule :=
  ⟨some "本省行政区域内", "非道路移动机械排气污染防治及其监督管理等活动,", .direct, "本条例", false⟩
theorem rule_272ee52d9bcb_2 (e : Evidence) :
    review check_272ee52d9bcb_2 e = expected check_272ee52d9bcb_2 ↔ applies check_272ee52d9bcb_2 e :=
  conclusion_iff check_272ee52d9bcb_2 e
example : tests check_272ee52d9bcb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
