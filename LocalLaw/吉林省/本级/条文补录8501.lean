import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第二条（节选）　本条例适用于在本省行政区域内通过人力资源市场求职、招聘和开展人力资源服务。
直接适用与事项核对
-/
def check_e3d8dc5376ba_2 : Rule :=
  ⟨some "在本省行政区域内", "通过人力资源市场求职、招聘和开展人力资源服务", .direct, "本条例", false⟩
theorem rule_e3d8dc5376ba_2 (e : Evidence) :
    review check_e3d8dc5376ba_2 e = expected check_e3d8dc5376ba_2 ↔ applies check_e3d8dc5376ba_2 e :=
  conclusion_iff check_e3d8dc5376ba_2 e
example : tests check_e3d8dc5376ba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第二十一条（节选）　其他企业从事技术创新活动，参照本条例执行。
参照执行与事项核对
-/
def check_8abb7fa66e9d_21 : Rule :=
  ⟨none, "其他企业从事技术创新活动", .byReference, "本条例执行", false⟩
theorem rule_8abb7fa66e9d_21 (e : Evidence) :
    review check_8abb7fa66e9d_21 e = expected check_8abb7fa66e9d_21 ↔ applies check_8abb7fa66e9d_21 e :=
  conclusion_iff check_8abb7fa66e9d_21 e
example : tests check_8abb7fa66e9d_21 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二条（节选）　本条例适用于我省境内农村集体经济组织所有资产的管理。
直接适用与事项核对
-/
def check_4837add5bd72_2 : Rule :=
  ⟨none, "我省境内农村集体经济组织所有资产的管理", .direct, "本条例", false⟩
theorem rule_4837add5bd72_2 (e : Evidence) :
    review check_4837add5bd72_2 e = expected check_4837add5bd72_2 ↔ applies check_4837add5bd72_2 e :=
  conclusion_iff check_4837add5bd72_2 e
example : tests check_4837add5bd72_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十五条（节选）　省人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_cd18224d19e5_85 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_cd18224d19e5_85 (e : Evidence) :
    review check_cd18224d19e5_85 e = expected check_cd18224d19e5_85 ↔ applies check_cd18224d19e5_85 e :=
  conclusion_iff check_cd18224d19e5_85 e
example : tests check_cd18224d19e5_85 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二条（节选）　本省城市（含独立工矿区）规划区内房产的管理，适用本规定。
直接适用与事项核对
-/
def check_3c433f1e91c9_2 : Rule :=
  ⟨none, "本省城市（含独立工矿区）规划区内房产的管理", .direct, "本规定", false⟩
theorem rule_3c433f1e91c9_2 (e : Evidence) :
    review check_3c433f1e91c9_2 e = expected check_3c433f1e91c9_2 ↔ applies check_3c433f1e91c9_2 e :=
  conclusion_iff check_3c433f1e91c9_2 e
example : tests check_3c433f1e91c9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第五十条（节选）　集中工矿区、林区、旅游区及农村集中式饮用水水源的保护参照本条例执行。
参照执行与事项核对
-/
def check_38d11e89674b_50 : Rule :=
  ⟨none, "集中工矿区、林区、旅游区及农村集中式饮用水水源的保护", .byReference, "本条例执行", false⟩
theorem rule_38d11e89674b_50 (e : Evidence) :
    review check_38d11e89674b_50 e = expected check_38d11e89674b_50 ↔ applies check_38d11e89674b_50 e :=
  conclusion_iff check_38d11e89674b_50 e
example : tests check_38d11e89674b_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第二十六条（节选）　因结婚男方到女方居住地落户的，适用本规定。
直接适用与事项核对
-/
def check_f642563e0525_26 : Rule :=
  ⟨none, "因结婚男方到女方居住地落户的", .direct, "本规定", false⟩
theorem rule_f642563e0525_26 (e : Evidence) :
    review check_f642563e0525_26 e = expected check_f642563e0525_26 ↔ applies check_f642563e0525_26 e :=
  conclusion_iff check_f642563e0525_26 e
example : tests check_f642563e0525_26 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二条（节选）　本条例适用于自然人、法人和非法人组织在本省行政区域内开展慈善活动以及与慈善有关的活动。
直接适用与事项核对
-/
def check_5fa4f7e55716_2 : Rule :=
  ⟨none, "自然人、法人和非法人组织在本省行政区域内开展慈善活动以及与慈善有关的活动", .direct, "本条例", false⟩
theorem rule_5fa4f7e55716_2 (e : Evidence) :
    review check_5fa4f7e55716_2 e = expected check_5fa4f7e55716_2 ↔ applies check_5fa4f7e55716_2 e :=
  conclusion_iff check_5fa4f7e55716_2 e
example : tests check_5fa4f7e55716_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第二条（节选）　凡在本省行政区域内涉及文物的保护、考古发掘、收藏及监督管理适用本条例。
直接适用与事项核对
-/
def check_79b0a8d5c013_2 : Rule :=
  ⟨some "凡在本省行政区域内", "涉及文物的保护、考古发掘、收藏及监督管理", .direct, "本条例", false⟩
theorem rule_79b0a8d5c013_2 (e : Evidence) :
    review check_79b0a8d5c013_2 e = expected check_79b0a8d5c013_2 ↔ applies check_79b0a8d5c013_2 e :=
  conclusion_iff check_79b0a8d5c013_2 e
example : tests check_79b0a8d5c013_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二条（节选）　城市规划区内的村镇以及国家征用集体所有的土地进行的重点项目建设不适用本条例。
排除适用与事项核对
-/
def check_19385eb33238_2 : Rule :=
  ⟨none, "城市规划区内的村镇以及国家征用集体所有的土地进行的重点项目建设", .exclude, "本条例", false⟩
theorem rule_19385eb33238_2 (e : Evidence) :
    review check_19385eb33238_2 e = expected check_19385eb33238_2 ↔ applies check_19385eb33238_2 e :=
  conclusion_iff check_19385eb33238_2 e
example : tests check_19385eb33238_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第五十二条（节选）　草种、花卉种的种质资源管理和选育、生产经营、管理等活动，参照本条例执行。
参照执行与事项核对
-/
def check_5ef15016643f_52 : Rule :=
  ⟨none, "草种、花卉种的种质资源管理和选育、生产经营、管理等活动", .byReference, "本条例执行", false⟩
theorem rule_5ef15016643f_52 (e : Evidence) :
    review check_5ef15016643f_52 e = expected check_5ef15016643f_52 ↔ applies check_5ef15016643f_52 e :=
  conclusion_iff check_5ef15016643f_52 e
example : tests check_5ef15016643f_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三十八条（节选）　民用建筑以外的其他建筑参照本条例执行。
参照执行与事项核对
-/
def check_c31abd5f85ef_38 : Rule :=
  ⟨none, "民用建筑以外的其他建筑", .byReference, "本条例执行", false⟩
theorem rule_c31abd5f85ef_38 (e : Evidence) :
    review check_c31abd5f85ef_38 e = expected check_c31abd5f85ef_38 ↔ applies check_c31abd5f85ef_38 e :=
  conclusion_iff check_c31abd5f85ef_38 e
example : tests check_c31abd5f85ef_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第四十四条（节选）　水网建设规划之外的其他大中型水工程的管理和保护，参照本条例执行。
参照执行与事项核对
-/
def check_c24229e3dc52_44 : Rule :=
  ⟨none, "水网建设规划之外的其他大中型水工程的管理和保护", .byReference, "本条例执行", false⟩
theorem rule_c24229e3dc52_44 (e : Evidence) :
    review check_c24229e3dc52_44 e = expected check_c24229e3dc52_44 ↔ applies check_c24229e3dc52_44 e :=
  conclusion_iff check_c24229e3dc52_44 e
example : tests check_c24229e3dc52_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二条（节选）　本省范围内河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的管理、保护和利用适用本条例。
直接适用与事项核对
-/
def check_01dab53e3469_2 : Rule :=
  ⟨none, "本省范围内河道（包括湖泊、人工水道、行洪区、蓄洪区、滞洪区）的管理、保护和利用", .direct, "本条例", false⟩
theorem rule_01dab53e3469_2 (e : Evidence) :
    review check_01dab53e3469_2 e = expected check_01dab53e3469_2 ↔ applies check_01dab53e3469_2 e :=
  conclusion_iff check_01dab53e3469_2 e
example : tests check_01dab53e3469_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第七十条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_e9cd50e8c94a_70 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_e9cd50e8c94a_70 (e : Evidence) :
    review check_e9cd50e8c94a_70 e = expected check_e9cd50e8c94a_70 ↔ applies check_e9cd50e8c94a_70 e :=
  conclusion_iff check_e9cd50e8c94a_70 e
example : tests check_e9cd50e8c94a_70 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第三十六条（节选）　学校与国家机关、事业单位和其他社会组织开展职业教育合作，可以参照本条例执行。
可选参照与事项核对
-/
def check_0cf2fb8e93ea_36 : Rule :=
  ⟨none, "学校与国家机关、事业单位和其他社会组织开展职业教育合作", .optional, "本条例执行", false⟩
theorem rule_0cf2fb8e93ea_36 (e : Evidence) :
    review check_0cf2fb8e93ea_36 e = expected check_0cf2fb8e93ea_36 ↔ applies check_0cf2fb8e93ea_36 e :=
  conclusion_iff check_0cf2fb8e93ea_36 e
example : tests check_0cf2fb8e93ea_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第三条（节选）　本条例适用于本省行政区域内本省见义勇为人员的奖励和保护。
直接适用与事项核对
-/
def check_3fee857051a3_3 : Rule :=
  ⟨some "本省行政区域内", "本省见义勇为人员的奖励和保护", .direct, "本条例", false⟩
theorem rule_3fee857051a3_3 (e : Evidence) :
    review check_3fee857051a3_3 e = expected check_3fee857051a3_3 ↔ applies check_3fee857051a3_3 e :=
  conclusion_iff check_3fee857051a3_3 e
example : tests check_3fee857051a3_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二条（节选）　本条例适用于在本省行政区域内的财会监督活动。
直接适用与事项核对
-/
def check_1dc403572e10_2 : Rule :=
  ⟨some "在本省行政区域内", "的财会监督活动", .direct, "本条例", false⟩
theorem rule_1dc403572e10_2 (e : Evidence) :
    review check_1dc403572e10_2 e = expected check_1dc403572e10_2 ↔ applies check_1dc403572e10_2 e :=
  conclusion_iff check_1dc403572e10_2 e
example : tests check_1dc403572e10_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第二条（节选）　本条例适用于吉林省辽河流域的水污染防治、水资源保护、水生态修复等水环境保护活动。
直接适用与事项核对
-/
def check_219ff7648ca9_2 : Rule :=
  ⟨none, "吉林省辽河流域的水污染防治、水资源保护、水生态修复等水环境保护活动", .direct, "本条例", false⟩
theorem rule_219ff7648ca9_2 (e : Evidence) :
    review check_219ff7648ca9_2 e = expected check_219ff7648ca9_2 ↔ applies check_219ff7648ca9_2 e :=
  conclusion_iff check_219ff7648ca9_2 e
example : tests check_219ff7648ca9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第六十条（节选）　出租车客运和城市公共汽车客运不适用本条例。
排除适用与事项核对
-/
def check_116a26f32e0c_60 : Rule :=
  ⟨none, "出租车客运和城市公共汽车客运", .exclude, "本条例", false⟩
theorem rule_116a26f32e0c_60 (e : Evidence) :
    review check_116a26f32e0c_60 e = expected check_116a26f32e0c_60 ↔ applies check_116a26f32e0c_60 e :=
  conclusion_iff check_116a26f32e0c_60 e
example : tests check_116a26f32e0c_60 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二条（节选）　在本省境内进行防汛抗洪活动，适用本条例。
直接适用与事项核对
-/
def check_b7f3355d82a7_2 : Rule :=
  ⟨none, "在本省境内进行防汛抗洪活动", .direct, "本条例", false⟩
theorem rule_b7f3355d82a7_2 (e : Evidence) :
    review check_b7f3355d82a7_2 e = expected check_b7f3355d82a7_2 ↔ applies check_b7f3355d82a7_2 e :=
  conclusion_iff check_b7f3355d82a7_2 e
example : tests check_b7f3355d82a7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第二条（节选）　在本省行政区域内，从事黑土地保护、利用、治理、修复等活动，适用本条例。
直接适用与事项核对
-/
def check_39b7b0810824_2 : Rule :=
  ⟨some "在本省行政区域内", "，从事黑土地保护、利用、治理、修复等活动", .direct, "本条例", false⟩
theorem rule_39b7b0810824_2 (e : Evidence) :
    review check_39b7b0810824_2 e = expected check_39b7b0810824_2 ↔ applies check_39b7b0810824_2 e :=
  conclusion_iff check_39b7b0810824_2 e
example : tests check_39b7b0810824_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第三条（节选）　本条例适用于合作区的开发、建设和管理。
直接适用与事项核对
-/
def check_5f28983519d0_3 : Rule :=
  ⟨none, "合作区的开发、建设和管理", .direct, "本条例", false⟩
theorem rule_5f28983519d0_3 (e : Evidence) :
    review check_5f28983519d0_3 e = expected check_5f28983519d0_3 ↔ applies check_5f28983519d0_3 e :=
  conclusion_iff check_5f28983519d0_3 e
example : tests check_5f28983519d0_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第二条（节选）　本条例适用于长春经济技术开发区的建设和管理。
直接适用与事项核对
-/
def check_5cb5a7048bcc_2 : Rule :=
  ⟨none, "长春经济技术开发区的建设和管理", .direct, "本条例", false⟩
theorem rule_5cb5a7048bcc_2 (e : Evidence) :
    review check_5cb5a7048bcc_2 e = expected check_5cb5a7048bcc_2 ↔ applies check_5cb5a7048bcc_2 e :=
  conclusion_iff check_5cb5a7048bcc_2 e
example : tests check_5cb5a7048bcc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
