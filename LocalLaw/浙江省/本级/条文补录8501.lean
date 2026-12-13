import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第二条（节选）　本条例适用于具有本省户籍或者在本省行政区域内居住的公民。
直接适用与事项核对
-/
def check_d62b7261030a_2 : Rule :=
  ⟨none, "具有本省户籍或者在本省行政区域内居住的公民", .direct, "本条例", false⟩
theorem rule_d62b7261030a_2 (e : Evidence) :
    review check_d62b7261030a_2 e = expected check_d62b7261030a_2 ↔ applies check_d62b7261030a_2 e :=
  conclusion_iff check_d62b7261030a_2 e
example : tests check_d62b7261030a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三条（节选）　省人民代表大会会议的准备、召开以及会议期间的相关工作，适用本规则。
直接适用与事项核对
-/
def check_c378060d1ceb_3 : Rule :=
  ⟨none, "省人民代表大会会议的准备、召开以及会议期间的相关工作", .direct, "本规则", false⟩
theorem rule_c378060d1ceb_3 (e : Evidence) :
    review check_c378060d1ceb_3 e = expected check_c378060d1ceb_3 ↔ applies check_c378060d1ceb_3 e :=
  conclusion_iff check_c378060d1ceb_3 e
example : tests check_c378060d1ceb_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十八条（节选）　本省行政区域内的事业单位和民办非企业单位开展民主管理活动，可以参照本条例执行。
可选参照与事项核对
-/
def check_4bce3ffa604a_38 : Rule :=
  ⟨some "本省行政区域内", "的事业单位和民办非企业单位开展民主管理活动", .optional, "本条例执行", false⟩
theorem rule_4bce3ffa604a_38 (e : Evidence) :
    review check_4bce3ffa604a_38 e = expected check_4bce3ffa604a_38 ↔ applies check_4bce3ffa604a_38 e :=
  conclusion_iff check_4bce3ffa604a_38 e
example : tests check_4bce3ffa604a_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第二十三条（节选）　香港特别行政区居民、澳门特别行政区居民、外籍华人及其团体、投资企业在本省行政区域内的捐赠活动，参照本条例执行。
参照执行与事项核对
-/
def check_2e8ccd247d08_23 : Rule :=
  ⟨none, "香港特别行政区居民、澳门特别行政区居民、外籍华人及其团体、投资企业在本省行政区域内的捐赠活动", .byReference, "本条例执行", false⟩
theorem rule_2e8ccd247d08_23 (e : Evidence) :
    review check_2e8ccd247d08_23 e = expected check_2e8ccd247d08_23 ↔ applies check_2e8ccd247d08_23 e :=
  conclusion_iff check_2e8ccd247d08_23 e
example : tests check_2e8ccd247d08_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第五十一条（节选）　公民、法人或者其他组织因涉及仲裁、调解或者行政救济等需要委托鉴定的，参照本条例执行。
参照执行与事项核对
-/
def check_e4ea9ff0f7c0_51 : Rule :=
  ⟨none, "公民、法人或者其他组织因涉及仲裁、调解或者行政救济等需要委托鉴定的", .byReference, "本条例执行", false⟩
theorem rule_e4ea9ff0f7c0_51 (e : Evidence) :
    review check_e4ea9ff0f7c0_51 e = expected check_e4ea9ff0f7c0_51 ↔ applies check_e4ea9ff0f7c0_51 e :=
  conclusion_iff check_e4ea9ff0f7c0_51 e
example : tests check_e4ea9ff0f7c0_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二条（节选）　本条例适用于常务委员会行使监督职权及相关活动。
直接适用与事项核对
-/
def check_7dd7269b174e_2 : Rule :=
  ⟨none, "常务委员会行使监督职权及相关活动", .direct, "本条例", false⟩
theorem rule_7dd7269b174e_2 (e : Evidence) :
    review check_7dd7269b174e_2 e = expected check_7dd7269b174e_2 ↔ applies check_7dd7269b174e_2 e :=
  conclusion_iff check_7dd7269b174e_2 e
example : tests check_7dd7269b174e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第二条（节选）　本省各级人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项，以及与人民群众切身利益相关、社会普遍关注的重大事项，适用本规定。
直接适用与事项核对
-/
def check_3c66e5e410a9_2 : Rule :=
  ⟨none, "本省各级人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项，以及与人民群众切身利益相关、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_3c66e5e410a9_2 (e : Evidence) :
    review check_3c66e5e410a9_2 e = expected check_3c66e5e410a9_2 ↔ applies check_3c66e5e410a9_2 e :=
  conclusion_iff check_3c66e5e410a9_2 e
example : tests check_3c66e5e410a9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第二条（节选）　本规定适用于市场监督管理部门和其他有关行政主管部门开展合同指导服务、监督合同格式条款和查处利用合同违法行为的活动。
直接适用与事项核对
-/
def check_268cbc456468_2 : Rule :=
  ⟨none, "市场监督管理部门和其他有关行政主管部门开展合同指导服务、监督合同格式条款和查处利用合同违法行为的活动", .direct, "本规定", false⟩
theorem rule_268cbc456468_2 (e : Evidence) :
    review check_268cbc456468_2 e = expected check_268cbc456468_2 ↔ applies check_268cbc456468_2 e :=
  conclusion_iff check_268cbc456468_2 e
example : tests check_268cbc456468_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十九条（节选）　香港、澳门特别行政区居民居住在本省的眷属及外籍华人居住在本省的眷属的权益保护，参照本办法执行。
参照执行与事项核对
-/
def check_964c4b0f9b44_29 : Rule :=
  ⟨none, "香港、澳门特别行政区居民居住在本省的眷属及外籍华人居住在本省的眷属的权益保护", .byReference, "本办法执行", false⟩
theorem rule_964c4b0f9b44_29 (e : Evidence) :
    review check_964c4b0f9b44_29 e = expected check_964c4b0f9b44_29 ↔ applies check_964c4b0f9b44_29 e :=
  conclusion_iff check_964c4b0f9b44_29 e
example : tests check_964c4b0f9b44_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第二条（节选）　本办法适用于在本省各级各类学校和其他教育机构中专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_8862429a8bcc_2 : Rule :=
  ⟨none, "在本省各级各类学校和其他教育机构中专门从事教育教学工作的教师", .direct, "本办法", false⟩
theorem rule_8862429a8bcc_2 (e : Evidence) :
    review check_8862429a8bcc_2 e = expected check_8862429a8bcc_2 ↔ applies check_8862429a8bcc_2 e :=
  conclusion_iff check_8862429a8bcc_2 e
example : tests check_8862429a8bcc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二条（节选）　本条例适用于本省行政区域内的征兵工作。
直接适用与事项核对
-/
def check_639556777e20_2 : Rule :=
  ⟨some "本省行政区域内", "的征兵工作", .direct, "本条例", false⟩
theorem rule_639556777e20_2 (e : Evidence) :
    review check_639556777e20_2 e = expected check_639556777e20_2 ↔ applies check_639556777e20_2 e :=
  conclusion_iff check_639556777e20_2 e
example : tests check_639556777e20_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二条（节选）　外卖配送等点到点直接送达物品的活动，不适用本条例。
排除适用与事项核对
-/
def check_8621638f3179_2 : Rule :=
  ⟨none, "外卖配送等点到点直接送达物品的活动", .exclude, "本条例", false⟩
theorem rule_8621638f3179_2 (e : Evidence) :
    review check_8621638f3179_2 e = expected check_8621638f3179_2 ↔ applies check_8621638f3179_2 e :=
  conclusion_iff check_8621638f3179_2 e
example : tests check_8621638f3179_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第二条（节选）　自然人、法人和其他组织在本省行政区域内从事技术交易、技术交易服务以及与技术市场相关的活动，适用本条例。
直接适用与事项核对
-/
def check_ab5d506e1e08_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本省行政区域内从事技术交易、技术交易服务以及与技术市场相关的活动", .direct, "本条例", false⟩
theorem rule_ab5d506e1e08_2 (e : Evidence) :
    review check_ab5d506e1e08_2 e = expected check_ab5d506e1e08_2 ↔ applies check_ab5d506e1e08_2 e :=
  conclusion_iff check_ab5d506e1e08_2 e
example : tests check_ab5d506e1e08_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第二条（节选）　本省的政府非税收入管理适用本条例。
直接适用与事项核对
-/
def check_bfbeabfd8dc9_2 : Rule :=
  ⟨none, "本省的政府非税收入管理", .direct, "本条例", false⟩
theorem rule_bfbeabfd8dc9_2 (e : Evidence) :
    review check_bfbeabfd8dc9_2 e = expected check_bfbeabfd8dc9_2 ↔ applies check_bfbeabfd8dc9_2 e :=
  conclusion_iff check_bfbeabfd8dc9_2 e
example : tests check_bfbeabfd8dc9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二条（节选）　本省行政区域内文物的保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_50e39c7537f2_2 : Rule :=
  ⟨some "本省行政区域内", "文物的保护、利用和管理", .direct, "本条例", false⟩
theorem rule_50e39c7537f2_2 (e : Evidence) :
    review check_50e39c7537f2_2 e = expected check_50e39c7537f2_2 ↔ applies check_50e39c7537f2_2 e :=
  conclusion_iff check_50e39c7537f2_2 e
example : tests check_50e39c7537f2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第三十八条（节选）　绍兴市行政区域外的曹娥江源头水环境保护工作参照本条例有关规定执行。
参照执行与事项核对
-/
def check_cd402b52b1fa_38 : Rule :=
  ⟨none, "绍兴市行政区域外的曹娥江源头水环境保护工作", .byReference, "本条例有关规定执行", true⟩
theorem rule_cd402b52b1fa_38 (e : Evidence) :
    review check_cd402b52b1fa_38 e = expected check_cd402b52b1fa_38 ↔ applies check_cd402b52b1fa_38 e :=
  conclusion_iff check_cd402b52b1fa_38 e
example : tests check_cd402b52b1fa_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第四十四条（节选）　其他社区性集体经济组织，包括乡镇集体经济组织和村内集体经济组织参照本条例执行。
参照执行与事项核对
-/
def check_edb23f184acc_44 : Rule :=
  ⟨none, "其他社区性集体经济组织，包括乡镇集体经济组织和村内集体经济组织", .byReference, "本条例执行", false⟩
theorem rule_edb23f184acc_44 (e : Evidence) :
    review check_edb23f184acc_44 e = expected check_edb23f184acc_44 ↔ applies check_edb23f184acc_44 e :=
  conclusion_iff check_edb23f184acc_44 e
example : tests check_edb23f184acc_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十六条（节选）　街道民生实事项目的征集、提出、票选推荐、实施和监督等工作，参照本规定执行。
参照执行与事项核对
-/
def check_c7aa86c76a68_26 : Rule :=
  ⟨none, "街道民生实事项目的征集、提出、票选推荐、实施和监督等工作", .byReference, "本规定执行", false⟩
theorem rule_c7aa86c76a68_26 (e : Evidence) :
    review check_c7aa86c76a68_26 e = expected check_c7aa86c76a68_26 ↔ applies check_c7aa86c76a68_26 e :=
  conclusion_iff check_c7aa86c76a68_26 e
example : tests check_c7aa86c76a68_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二条（节选）　本条例适用于本省行政区域和本省管辖的其他海域内的气象灾害防御活动。
直接适用与事项核对
-/
def check_97c2d006f5e4_2 : Rule :=
  ⟨none, "本省行政区域和本省管辖的其他海域内的气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_97c2d006f5e4_2 (e : Evidence) :
    review check_97c2d006f5e4_2 e = expected check_97c2d006f5e4_2 ↔ applies check_97c2d006f5e4_2 e :=
  conclusion_iff check_97c2d006f5e4_2 e
example : tests check_97c2d006f5e4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二条（节选）　在本省沿海、内河水域的船舶航行、船舶停泊和作业、船舶和船员管理、通航保障、水上搜救以及与水上交通安全有关的活动，适用本条例。
直接适用与事项核对
-/
def check_b99909327e05_2 : Rule :=
  ⟨none, "在本省沿海、内河水域的船舶航行、船舶停泊和作业、船舶和船员管理、通航保障、水上搜救以及与水上交通安全有关的活动", .direct, "本条例", false⟩
theorem rule_b99909327e05_2 (e : Evidence) :
    review check_b99909327e05_2 e = expected check_b99909327e05_2 ↔ applies check_b99909327e05_2 e :=
  conclusion_iff check_b99909327e05_2 e
example : tests check_b99909327e05_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第二条（节选）　本省行政区域内河湖的规划、保护、治理、利用等活动适用本条例。
直接适用与事项核对
-/
def check_0f4c5c2f849f_2 : Rule :=
  ⟨some "本省行政区域内", "河湖的规划、保护、治理、利用等活动", .direct, "本条例", false⟩
theorem rule_0f4c5c2f849f_2 (e : Evidence) :
    review check_0f4c5c2f849f_2 e = expected check_0f4c5c2f849f_2 ↔ applies check_0f4c5c2f849f_2 e :=
  conclusion_iff check_0f4c5c2f849f_2 e
example : tests check_0f4c5c2f849f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二条（节选）　本省行政区域内的物业管理、使用及其监督管理适用本条例。
直接适用与事项核对
-/
def check_5c9164b4ade8_2 : Rule :=
  ⟨some "本省行政区域内", "的物业管理、使用及其监督管理", .direct, "本条例", false⟩
theorem rule_5c9164b4ade8_2 (e : Evidence) :
    review check_5c9164b4ade8_2 e = expected check_5c9164b4ade8_2 ↔ applies check_5c9164b4ade8_2 e :=
  conclusion_iff check_5c9164b4ade8_2 e
example : tests check_5c9164b4ade8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第二条（节选）　本省行政区域以及毗邻海域内的电力规划与建设、生产与交易、运行安全、供应与使用和电力设施保护以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_db3c70e51283_2 : Rule :=
  ⟨none, "本省行政区域以及毗邻海域内的电力规划与建设、生产与交易、运行安全、供应与使用和电力设施保护以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_db3c70e51283_2 (e : Evidence) :
    review check_db3c70e51283_2 e = expected check_db3c70e51283_2 ↔ applies check_db3c70e51283_2 e :=
  conclusion_iff check_db3c70e51283_2 e
example : tests check_db3c70e51283_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第五十四条（节选）　油料、食用植物油的收购、销售、储存、运输、加工等经营活动，适用本条例。
直接适用与事项核对
-/
def check_eb63b04da706_54 : Rule :=
  ⟨none, "油料、食用植物油的收购、销售、储存、运输、加工等经营活动", .direct, "本条例", false⟩
theorem rule_eb63b04da706_54 (e : Evidence) :
    review check_eb63b04da706_54 e = expected check_eb63b04da706_54 ↔ applies check_eb63b04da706_54 e :=
  conclusion_iff check_eb63b04da706_54 e
example : tests check_eb63b04da706_54 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
