import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第十六条（节选）　用人单位通过人才交流会招聘人才，应当遵守有关举办人才交流会的规定。
遵守执行核对
-/
def check_ae28ce52073e_16 : Rule := ⟨"用人单位通过人才交流会招聘人才，", none, .observe, "有关举办人才交流会的规定",
    "有关举办人才交流会的规定", [], none⟩
theorem rule_ae28ce52073e_16 (e : Evidence) :
    review check_ae28ce52073e_16 e = .unmet ↔ gap check_ae28ce52073e_16 e :=
  gap_iff check_ae28ce52073e_16 e
example : tests check_ae28ce52073e_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文节选
第三条（节选）　传统风貌建筑保护应当遵循科学保护、以用促保、社会参与、协调发展的原则。
原则适用核对
-/
def check_c6754fa86e76_3 : Rule := ⟨"传统风貌建筑保护", none, .principle, "科学保护、以用促保、社会参与、协调发展的原则",
    "科学保护、以用促保、社会参与、协调发展的原则", [], none⟩
theorem rule_c6754fa86e76_3 (e : Evidence) :
    review check_c6754fa86e76_3 e = .unmet ↔ gap check_c6754fa86e76_3 e :=
  gap_iff check_c6754fa86e76_3 e
example : tests check_c6754fa86e76_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第十七条（节选）　新建、改建、扩建住宅小区、产业园区、商业街区、公共停车场，应当按照国家、省、市有关规定同步建设电动汽车等设备的充换电设施或者预留建设条件。
依规办理核对
-/
def check_29dd1a75d8ad_17 : Rule := ⟨"新建、改建、扩建住宅小区、产业园区、商业街区、公共停车场，", none, .applyRule, "国家、省、市有关规定",
    "国家、省、市有关规定", [], some "同步建设电动汽车等设备的充换电设施或者预留建设条件"⟩
theorem rule_29dd1a75d8ad_17 (e : Evidence) :
    review check_29dd1a75d8ad_17 e = .unmet ↔ gap check_29dd1a75d8ad_17 e :=
  gap_iff check_29dd1a75d8ad_17 e
example : tests check_29dd1a75d8ad_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十二条（节选）　供电企业和用户应当按照供受电设施的产权归属或者供用电合同的约定，确定供受电设施管理与保护责任范围。
依规办理核对
-/
def check_29dd1a75d8ad_22 : Rule := ⟨"供电企业和用户", none, .applyRule, "供受电设施的产权归属或者供用电合同的约定",
    "供受电设施的产权归属或者供用电合同的约定", [], some "确定供受电设施管理与保护责任范围"⟩
theorem rule_29dd1a75d8ad_22 (e : Evidence) :
    review check_29dd1a75d8ad_22 e = .unmet ↔ gap check_29dd1a75d8ad_22 e :=
  gap_iff check_29dd1a75d8ad_22 e
example : tests check_29dd1a75d8ad_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第五条（节选）　市人民政府其他相关行政管理部门应当按照各自职责协同实施本条例。
依规办理核对
-/
def check_ee33a9bef93f_5 : Rule := ⟨"市人民政府其他相关行政管理部门", none, .applyRule, "各自职责",
    "各自职责", [], some "协同实施本条例"⟩
theorem rule_ee33a9bef93f_5 (e : Evidence) :
    review check_ee33a9bef93f_5 e = .unmet ↔ gap check_ee33a9bef93f_5 e :=
  gap_iff check_ee33a9bef93f_5 e
example : tests check_ee33a9bef93f_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十四条（节选）　公共图书馆应当坚持普遍、平等、免费、开放和便利的服务原则。
原则适用核对
-/
def check_c0555304d246_34 : Rule := ⟨"公共图书馆", none, .principle, "普遍、平等、免费、开放和便利的服务原则",
    "普遍、平等、免费、开放和便利的服务原则", [], none⟩
theorem rule_c0555304d246_34 (e : Evidence) :
    review check_c0555304d246_34 e = .unmet ↔ gap check_c0555304d246_34 e :=
  gap_iff check_c0555304d246_34 e
example : tests check_c0555304d246_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第九条（节选）　新建、改建、扩建公共汽车电车客运服务设施应当符合公共汽车电车专项规划和公共汽车电车客运服务设施建设计划。
符合要求核对
-/
def check_ac70a1a9a5c4_9 : Rule := ⟨"新建、改建、扩建公共汽车电车客运服务设施", none, .matchRule, "公共汽车电车专项规划和公共汽车电车客运服务设施建设计划",
    "公共汽车电车专项规划和公共汽车电车客运服务设施建设计划", [], none⟩
theorem rule_ac70a1a9a5c4_9 (e : Evidence) :
    review check_ac70a1a9a5c4_9 e = .unmet ↔ gap check_ac70a1a9a5c4_9 e :=
  gap_iff check_ac70a1a9a5c4_9 e
example : tests check_ac70a1a9a5c4_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十三条（节选）　处置生活垃圾，应当遵守环境卫生质量标准和有关规范。
遵守执行核对
-/
def check_96bfb17d468d_43 : Rule := ⟨"处置生活垃圾，", none, .observe, "环境卫生质量标准和有关规范",
    "环境卫生质量标准和有关规范", [], none⟩
theorem rule_96bfb17d468d_43 (e : Evidence) :
    review check_96bfb17d468d_43 e = .unmet ↔ gap check_96bfb17d468d_43 e :=
  gap_iff check_96bfb17d468d_43 e
example : tests check_96bfb17d468d_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三条（节选）　数字经济发展应当遵循创新驱动、数据赋能、系统协调、开放融合、绿色低碳、普惠共享、聚焦产业、应用先导、包容审慎、安全发展的原则。
原则适用核对
-/
def check_7fd2a85a6232_3 : Rule := ⟨"数字经济发展", none, .principle, "创新驱动、数据赋能、系统协调、开放融合、绿色低碳、普惠共享、聚焦产业、应用先导、包容审慎、安全发展的原则",
    "创新驱动、数据赋能、系统协调、开放融合、绿色低碳、普惠共享、聚焦产业、应用先导、包容审慎、安全发展的原则", [], none⟩
theorem rule_7fd2a85a6232_3 (e : Evidence) :
    review check_7fd2a85a6232_3 e = .unmet ↔ gap check_7fd2a85a6232_3 e :=
  gap_iff check_7fd2a85a6232_3 e
example : tests check_7fd2a85a6232_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三条（节选）　智能网联汽车创新发展应当遵循政府引导、市场推动、创新包容、安全审慎、有序展开的基本原则。
原则适用核对
-/
def check_892ede9c75cb_3 : Rule := ⟨"智能网联汽车创新发展", none, .principle, "政府引导、市场推动、创新包容、安全审慎、有序展开的基本原则",
    "政府引导、市场推动、创新包容、安全审慎、有序展开的基本原则", [], none⟩
theorem rule_892ede9c75cb_3 (e : Evidence) :
    review check_892ede9c75cb_3 e = .unmet ↔ gap check_892ede9c75cb_3 e :=
  gap_iff check_892ede9c75cb_3 e
example : tests check_892ede9c75cb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第三条（节选）　在本市行政区域内从事森林公园规划、建设、管理和在森林公园内旅游观光、生产经营、开展科普教育活动的单位或个人，应当遵守本条例。
遵守执行核对
-/
def check_0b64f3448075_3 : Rule := ⟨"在本市行政区域内从事森林公园规划、建设、管理和在森林公园内旅游观光、生产经营、开展科普教育活动的单位或个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0b64f3448075_3 (e : Evidence) :
    review check_0b64f3448075_3 e = .unmet ↔ gap check_0b64f3448075_3 e :=
  gap_iff check_0b64f3448075_3 e
example : tests check_0b64f3448075_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第十一条（节选）　责任区的责任人应当按照本条例的要求，做好责任区内的水域市容环境卫生工作。
依规办理核对
-/
def check_d3b001ac09d2_11 : Rule := ⟨"责任区的责任人", none, .applyRule, "本条例的要求",
    "本条例的要求", [], some "做好责任区内的水域市容环境卫生工作"⟩
theorem rule_d3b001ac09d2_11 (e : Evidence) :
    review check_d3b001ac09d2_11 e = .unmet ↔ gap check_d3b001ac09d2_11 e :=
  gap_iff check_d3b001ac09d2_11 e
example : tests check_d3b001ac09d2_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四条（节选）　流溪河流域的保护和管理应当坚持政府主导、社会参与、统筹规划、综合管理、保护优先、合理利用和生态补偿的原则。
原则适用核对
-/
def check_d74ff28c1361_4 : Rule := ⟨"流溪河流域的保护和管理", none, .principle, "政府主导、社会参与、统筹规划、综合管理、保护优先、合理利用和生态补偿的原则",
    "政府主导、社会参与、统筹规划、综合管理、保护优先、合理利用和生态补偿的原则", [], none⟩
theorem rule_d74ff28c1361_4 (e : Evidence) :
    review check_d74ff28c1361_4 e = .unmet ↔ gap check_d74ff28c1361_4 e :=
  gap_iff check_d74ff28c1361_4 e
example : tests check_d74ff28c1361_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二十一条（节选）　流溪河流域内涉及水资源保护、开发利用的养殖、航运、旅游等规划，应当符合水功能区划和水环境功能区划的有关要求。
符合要求核对
-/
def check_d74ff28c1361_21 : Rule := ⟨"流溪河流域内涉及水资源保护、开发利用的养殖、航运、旅游等规划，", none, .matchRule, "水功能区划和水环境功能区划的有关要求",
    "水功能区划和水环境功能区划的有关要求", [], none⟩
theorem rule_d74ff28c1361_21 (e : Evidence) :
    review check_d74ff28c1361_21 e = .unmet ↔ gap check_d74ff28c1361_21 e :=
  gap_iff check_d74ff28c1361_21 e
example : tests check_d74ff28c1361_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二十二条（节选）　流溪河流域水质应当符合水功能区划和水环境功能区划的要求。
符合要求核对
-/
def check_d74ff28c1361_22 : Rule := ⟨"流溪河流域水质", none, .matchRule, "水功能区划和水环境功能区划的要求",
    "水功能区划和水环境功能区划的要求", [], none⟩
theorem rule_d74ff28c1361_22 (e : Evidence) :
    review check_d74ff28c1361_22 e = .unmet ↔ gap check_d74ff28c1361_22 e :=
  gap_iff check_d74ff28c1361_22 e
example : tests check_d74ff28c1361_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第三十六条（节选）　业主委员会委员、候补委员应当符合国家、省规定的条件。
符合要求核对
-/
def check_0297df22a88d_36 : Rule := ⟨"业主委员会委员、候补委员", none, .matchRule, "国家、省规定的条件",
    "国家、省规定的条件", [], none⟩
theorem rule_0297df22a88d_36 (e : Evidence) :
    review check_0297df22a88d_36 e = .unmet ↔ gap check_0297df22a88d_36 e :=
  gap_iff check_0297df22a88d_36 e
example : tests check_0297df22a88d_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第二十一条（节选）　在地下建（构）筑物的地面上绿化或者在建（构）筑物上进行立体绿化的，绿地有效覆土层和土壤质量必须符合绿化工程规范。
符合要求核对
-/
def check_68e198947cb1_21 : Rule := ⟨"在地下建（构）筑物的地面上绿化或者在建（构）筑物上进行立体绿化的，绿地有效覆土层和土壤质量", none, .matchRule, "绿化工程规范",
    "绿化工程规范", [], none⟩
theorem rule_68e198947cb1_21 (e : Evidence) :
    review check_68e198947cb1_21 e = .unmet ↔ gap check_68e198947cb1_21 e :=
  gap_iff check_68e198947cb1_21 e
example : tests check_68e198947cb1_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
