import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第一条（节选）　本规定适用于本市行政区域内开展的专利保护、促进以及相关活动。
直接适用与事项核对
-/
def check_710ef395e3dc_1 : Rule :=
  ⟨some "本市行政区域内", "开展的专利保护、促进以及相关活动", .direct, "本规定", false⟩
theorem rule_710ef395e3dc_1 (e : Evidence) :
    review check_710ef395e3dc_1 e = expected check_710ef395e3dc_1 ↔ applies check_710ef395e3dc_1 e :=
  conclusion_iff check_710ef395e3dc_1 e
example : tests check_710ef395e3dc_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二条（节选）　本条例适用于临空经济区的规划、建设、发展以及与临空经济区经济社会发展相关的管理、服务等活动。
直接适用与事项核对
-/
def check_4c678874e1e1_2 : Rule :=
  ⟨none, "临空经济区的规划、建设、发展以及与临空经济区经济社会发展相关的管理、服务等活动", .direct, "本条例", false⟩
theorem rule_4c678874e1e1_2 (e : Evidence) :
    review check_4c678874e1e1_2 e = expected check_4c678874e1e1_2 ↔ applies check_4c678874e1e1_2 e :=
  conclusion_iff check_4c678874e1e1_2 e
example : tests check_4c678874e1e1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第二条（节选）　市人民代表大会代表议案的提出和处理以及代表提议案权的保障，适用本条例。
直接适用与事项核对
-/
def check_9fcdfb0695fa_2 : Rule :=
  ⟨none, "市人民代表大会代表议案的提出和处理以及代表提议案权的保障", .direct, "本条例", false⟩
theorem rule_9fcdfb0695fa_2 (e : Evidence) :
    review check_9fcdfb0695fa_2 e = expected check_9fcdfb0695fa_2 ↔ applies check_9fcdfb0695fa_2 e :=
  conclusion_iff check_9fcdfb0695fa_2 e
example : tests check_9fcdfb0695fa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第二十五条（节选）　区人民代表大会代表议案的提出和处理以及代表提议案权的保障，可以参照本条例执行。
可选参照与事项核对
-/
def check_9fcdfb0695fa_25 : Rule :=
  ⟨none, "区人民代表大会代表议案的提出和处理以及代表提议案权的保障", .optional, "本条例执行", false⟩
theorem rule_9fcdfb0695fa_25 (e : Evidence) :
    review check_9fcdfb0695fa_25 e = expected check_9fcdfb0695fa_25 ↔ applies check_9fcdfb0695fa_25 e :=
  conclusion_iff check_9fcdfb0695fa_25 e
example : tests check_9fcdfb0695fa_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第二条（节选）　本条例适用于本市行政机关、法律法规授权的组织和行政机关委托的组织等依法行使行政职权的主体实施行政行为以及对其进行监督管理等活动。
直接适用与事项核对
-/
def check_d6ee9170b8fc_2 : Rule :=
  ⟨none, "本市行政机关、法律法规授权的组织和行政机关委托的组织等依法行使行政职权的主体实施行政行为以及对其进行监督管理等活动", .direct, "本条例", false⟩
theorem rule_d6ee9170b8fc_2 (e : Evidence) :
    review check_d6ee9170b8fc_2 e = expected check_d6ee9170b8fc_2 ↔ applies check_d6ee9170b8fc_2 e :=
  conclusion_iff check_d6ee9170b8fc_2 e
example : tests check_d6ee9170b8fc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第二条（节选）　本条例适用于本市信息化规划与建设、信息产业发展、信息技术推广应用、信息资源开发利用及其相关管理活动。
直接适用与事项核对
-/
def check_ee33a9bef93f_2 : Rule :=
  ⟨none, "本市信息化规划与建设、信息产业发展、信息技术推广应用、信息资源开发利用及其相关管理活动", .direct, "本条例", false⟩
theorem rule_ee33a9bef93f_2 (e : Evidence) :
    review check_ee33a9bef93f_2 e = expected check_ee33a9bef93f_2 ↔ applies check_ee33a9bef93f_2 e :=
  conclusion_iff check_ee33a9bef93f_2 e
example : tests check_ee33a9bef93f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第一条（节选）　本条例适用于本市行政区域内停车场的规划、建设、使用和管理等活动。
直接适用与事项核对
-/
def check_bf1f06d0e7b9_1 : Rule :=
  ⟨some "本市行政区域内", "停车场的规划、建设、使用和管理等活动", .direct, "本条例", false⟩
theorem rule_bf1f06d0e7b9_1 (e : Evidence) :
    review check_bf1f06d0e7b9_1 e = expected check_bf1f06d0e7b9_1 ↔ applies check_bf1f06d0e7b9_1 e :=
  conclusion_iff check_bf1f06d0e7b9_1 e
example : tests check_bf1f06d0e7b9_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第三十八条（节选）　公共汽车和电车、道路旅客运输车辆、道路货物运输车辆等专业运输车辆停放场所的规划、建设、使用和管理等活动不适用本条例。
排除适用与事项核对
-/
def check_bf1f06d0e7b9_38 : Rule :=
  ⟨none, "公共汽车和电车、道路旅客运输车辆、道路货物运输车辆等专业运输车辆停放场所的规划、建设、使用和管理等活动", .exclude, "本条例", false⟩
theorem rule_bf1f06d0e7b9_38 (e : Evidence) :
    review check_bf1f06d0e7b9_38 e = expected check_bf1f06d0e7b9_38 ↔ applies check_bf1f06d0e7b9_38 e :=
  conclusion_iff check_bf1f06d0e7b9_38 e
example : tests check_bf1f06d0e7b9_38 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第一条（节选）　本条例适用于南沙人才引进、培养、使用、评价、激励、服务等工作。
直接适用与事项核对
-/
def check_8a8bb6c8741e_1 : Rule :=
  ⟨none, "南沙人才引进、培养、使用、评价、激励、服务等工作", .direct, "本条例", false⟩
theorem rule_8a8bb6c8741e_1 (e : Evidence) :
    review check_8a8bb6c8741e_1 e = expected check_8a8bb6c8741e_1 ↔ applies check_8a8bb6c8741e_1 e :=
  conclusion_iff check_8a8bb6c8741e_1 e
example : tests check_8a8bb6c8741e_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本办法的有关规定。
直接适用与事项核对
-/
def check_c864b564e634_69 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本办法的有关规定", true⟩
theorem rule_c864b564e634_69 (e : Evidence) :
    review check_c864b564e634_69 e = expected check_c864b564e634_69 ↔ applies check_c864b564e634_69 e :=
  conclusion_iff check_c864b564e634_69 e
example : tests check_c864b564e634_69 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第二条（节选）　本条例适用于本市内城市管理综合执法活动。
直接适用与事项核对
-/
def check_cc21165aaf13_2 : Rule :=
  ⟨none, "本市内城市管理综合执法活动", .direct, "本条例", false⟩
theorem rule_cc21165aaf13_2 (e : Evidence) :
    review check_cc21165aaf13_2 e = expected check_cc21165aaf13_2 ↔ applies check_cc21165aaf13_2 e :=
  conclusion_iff check_cc21165aaf13_2 e
example : tests check_cc21165aaf13_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第二条（节选）　本市行政区域国有土地范围内的房地产登记适用本办法。
直接适用与事项核对
-/
def check_05334fdfe300_2 : Rule :=
  ⟨none, "本市行政区域国有土地范围内的房地产登记", .direct, "本办法", false⟩
theorem rule_05334fdfe300_2 (e : Evidence) :
    review check_05334fdfe300_2 e = expected check_05334fdfe300_2 ↔ applies check_05334fdfe300_2 e :=
  conclusion_iff check_05334fdfe300_2 e
example : tests check_05334fdfe300_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第五十九条（节选）　校外培训机构的安全管理应当参照本条例执行。
参照执行与事项核对
-/
def check_ae4730b3c2da_59 : Rule :=
  ⟨none, "校外培训机构的安全管理", .byReference, "本条例执行", false⟩
theorem rule_ae4730b3c2da_59 (e : Evidence) :
    review check_ae4730b3c2da_59 e = expected check_ae4730b3c2da_59 ↔ applies check_ae4730b3c2da_59 e :=
  conclusion_iff check_ae4730b3c2da_59 e
example : tests check_ae4730b3c2da_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第二条（节选）　外卖配送等点到点直接送达物品的活动不适用本条例。
排除适用与事项核对
-/
def check_66dcc5a3f5d9_2 : Rule :=
  ⟨none, "外卖配送等点到点直接送达物品的活动", .exclude, "本条例", false⟩
theorem rule_66dcc5a3f5d9_2 (e : Evidence) :
    review check_66dcc5a3f5d9_2 e = expected check_66dcc5a3f5d9_2 ↔ applies check_66dcc5a3f5d9_2 e :=
  conclusion_iff check_66dcc5a3f5d9_2 e
example : tests check_66dcc5a3f5d9_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第二条（节选）　本条例适用于本市行政区域内支持民营经济发展工作。
直接适用与事项核对
-/
def check_74a02a9f1691_2 : Rule :=
  ⟨some "本市行政区域内", "支持民营经济发展工作", .direct, "本条例", false⟩
theorem rule_74a02a9f1691_2 (e : Evidence) :
    review check_74a02a9f1691_2 e = expected check_74a02a9f1691_2 ↔ applies check_74a02a9f1691_2 e :=
  conclusion_iff check_74a02a9f1691_2 e
example : tests check_74a02a9f1691_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三条（节选）　本条例适用于流溪河流域水环境保护、水资源管理、防洪和河道管理等活动。
直接适用与事项核对
-/
def check_d74ff28c1361_3 : Rule :=
  ⟨none, "流溪河流域水环境保护、水资源管理、防洪和河道管理等活动", .direct, "本条例", false⟩
theorem rule_d74ff28c1361_3 (e : Evidence) :
    review check_d74ff28c1361_3 e = expected check_d74ff28c1361_3 ↔ applies check_d74ff28c1361_3 e :=
  conclusion_iff check_d74ff28c1361_3 e
example : tests check_d74ff28c1361_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第三条（节选）　白云山风景名胜区保护范围内的水土、林木、植被、矿产、鸟类与其他野生动物等自然资源和文物古迹、园林建筑等人文资源的保护、利用，工程项目和公共设施等的建设、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_3eb914793bf4_3 : Rule :=
  ⟨none, "白云山风景名胜区保护范围内的水土、林木、植被、矿产、鸟类与其他野生动物等自然资源和文物古迹、园林建筑等人文资源的保护、利用，工程项目和公共设施等的建设、管理等活动", .direct, "本条例", false⟩
theorem rule_3eb914793bf4_3 (e : Evidence) :
    review check_3eb914793bf4_3 e = expected check_3eb914793bf4_3 ↔ applies check_3eb914793bf4_3 e :=
  conclusion_iff check_3eb914793bf4_3 e
example : tests check_3eb914793bf4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第四十六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等有关人民团体以及使用财政资金购买服务的其他单位依法聘用人员从事社会工作服务的，参照本条例相关规定执行。
参照执行与事项核对
-/
def check_6b7cfa451e48_46 : Rule :=
  ⟨none, "工会、共产主义青年团、妇女联合会、残疾人联合会等有关人民团体以及使用财政资金购买服务的其他单位依法聘用人员从事社会工作服务的", .byReference, "本条例相关规定执行", true⟩
theorem rule_6b7cfa451e48_46 (e : Evidence) :
    review check_6b7cfa451e48_46 e = expected check_6b7cfa451e48_46 ↔ applies check_6b7cfa451e48_46 e :=
  conclusion_iff check_6b7cfa451e48_46 e
example : tests check_6b7cfa451e48_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第一条（节选）　本条例适用于本市职业学校教育及其相关管理活动。
直接适用与事项核对
-/
def check_3b41dc34f9c9_1 : Rule :=
  ⟨none, "本市职业学校教育及其相关管理活动", .direct, "本条例", false⟩
theorem rule_3b41dc34f9c9_1 (e : Evidence) :
    review check_3b41dc34f9c9_1 e = expected check_3b41dc34f9c9_1 ↔ applies check_3b41dc34f9c9_1 e :=
  conclusion_iff check_3b41dc34f9c9_1 e
example : tests check_3b41dc34f9c9_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第二条（节选）　本规定适用于本市饮用水水源的污染防治。
直接适用与事项核对
-/
def check_3f6dbab5c7fe_2 : Rule :=
  ⟨none, "本市饮用水水源的污染防治", .direct, "本规定", false⟩
theorem rule_3f6dbab5c7fe_2 (e : Evidence) :
    review check_3f6dbab5c7fe_2 e = expected check_3f6dbab5c7fe_2 ↔ applies check_3f6dbab5c7fe_2 e :=
  conclusion_iff check_3f6dbab5c7fe_2 e
example : tests check_3f6dbab5c7fe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第三十三条（节选）　市人民政府确定的开发区辐射带动区域的规划、建设、发展、管理和服务等活动，参照本条例规定执行。
参照执行与事项核对
-/
def check_fcb849798720_33 : Rule :=
  ⟨none, "市人民政府确定的开发区辐射带动区域的规划、建设、发展、管理和服务等活动", .byReference, "本条例规定执行", false⟩
theorem rule_fcb849798720_33 (e : Evidence) :
    review check_fcb849798720_33 e = expected check_fcb849798720_33 ↔ applies check_fcb849798720_33 e :=
  conclusion_iff check_fcb849798720_33 e
example : tests check_fcb849798720_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
