import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第六十五条（节选）　本省按照国家规定实行乡村振兴战略实施目标责任制和考核评价制度。
单类引用要求核对
-/
def check_2774f6746c99_65 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "实行乡村振兴战略实施目标责任制和考核评价制度"⟩
theorem rule_2774f6746c99_65 (e : Evidence) :
    review check_2774f6746c99_65 e = .conforms ↔ aligned check_2774f6746c99_65 e :=
  aligned_iff check_2774f6746c99_65 e
example : tests check_2774f6746c99_65 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三条（节选）　省建设、水利、林业、环保、旅游、农业、畜牧等部门依照法律、法规规定，履行监督职责。
两类引用要求核对
-/
def check_c8471662bcb3_3 : Rule :=
  ⟨"省建设、水利、林业、环保、旅游、农业、畜牧等部门", "依照法律、法规规定", .laws, (some .regulations), "履行监督职责"⟩
theorem rule_c8471662bcb3_3 (e : Evidence) :
    review check_c8471662bcb3_3 e = .conforms ↔ aligned check_c8471662bcb3_3 e :=
  aligned_iff check_c8471662bcb3_3 e
example : tests check_c8471662bcb3_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十五条（节选）　重大体育竞赛，其名称、徽记、旗帜及吉祥物等标识按照国家有关规定予以管理和保护。
单类引用要求核对
-/
def check_bb38994544c2_35 : Rule :=
  ⟨"重大体育竞赛，其名称、徽记、旗帜及吉祥物等标识", "按照国家有关规定", .national, none, "予以管理和保护"⟩
theorem rule_bb38994544c2_35 (e : Evidence) :
    review check_bb38994544c2_35 e = .conforms ↔ aligned check_bb38994544c2_35 e :=
  aligned_iff check_bb38994544c2_35 e
example : tests check_bb38994544c2_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第十一条（节选）　从事体育经营活动的社会体育指导员和场地工，应当按照国家有关规定，经资格认定取得体育行业特有工种职业资格证书后持证上岗。
单类引用要求核对
-/
def check_cb96892ab8e8_11 : Rule :=
  ⟨"从事体育经营活动的社会体育指导员和场地工，应当", "按照国家有关规定", .national, none, "经资格认定取得体育行业特有工种职业资格证书后持证上岗"⟩
theorem rule_cb96892ab8e8_11 (e : Evidence) :
    review check_cb96892ab8e8_11 e = .conforms ↔ aligned check_cb96892ab8e8_11 e :=
  aligned_iff check_cb96892ab8e8_11 e
example : tests check_cb96892ab8e8_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第五十七条（节选）　符合条件的大数据企业事业单位，按照国家和省有关规定享受电价优惠政策。
两类引用要求核对
-/
def check_c60da1b0126d_57 : Rule :=
  ⟨"符合条件的大数据企业事业单位，", "按照国家和省有关规定", .national, (some .provincial), "享受电价优惠政策"⟩
theorem rule_c60da1b0126d_57 (e : Evidence) :
    review check_c60da1b0126d_57 e = .conforms ↔ aligned check_c60da1b0126d_57 e :=
  aligned_iff check_c60da1b0126d_57 e
example : tests check_c60da1b0126d_57 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第十六条（节选）　离岗人员的人事关系按照省有关规定保留。
单类引用要求核对
-/
def check_e2406d99cb28_16 : Rule :=
  ⟨"离岗人员的人事关系", "按照省有关规定", .provincial, none, "保留"⟩
theorem rule_e2406d99cb28_16 (e : Evidence) :
    review check_e2406d99cb28_16 e = .conforms ↔ aligned check_e2406d99cb28_16 e :=
  aligned_iff check_e2406d99cb28_16 e
example : tests check_e2406d99cb28_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十三条（节选）　其他内部审计程序，按照国家有关规定执行。
单类引用要求核对
-/
def check_b8a8b0246b34_23 : Rule :=
  ⟨"其他内部审计程序，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b8a8b0246b34_23 (e : Evidence) :
    review check_b8a8b0246b34_23 e = .conforms ↔ aligned check_b8a8b0246b34_23 e :=
  aligned_iff check_b8a8b0246b34_23 e
example : tests check_b8a8b0246b34_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第三十一条（节选）　农田水利工程供水价格的构成和定价权限、范围按照国家有关规定执行。
单类引用要求核对
-/
def check_342de8a767b8_31 : Rule :=
  ⟨"农田水利工程供水价格的构成和定价权限、范围", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_342de8a767b8_31 (e : Evidence) :
    review check_342de8a767b8_31 e = .conforms ↔ aligned check_342de8a767b8_31 e :=
  aligned_iff check_342de8a767b8_31 e
example : tests check_342de8a767b8_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第二十三条（节选）　公共职业中介机构的有偿服务项目及收费标准按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_84da2867285b_23 : Rule :=
  ⟨"公共职业中介机构的有偿服务项目及收费标准", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_84da2867285b_23 (e : Evidence) :
    review check_84da2867285b_23 e = .conforms ↔ aligned check_84da2867285b_23 e :=
  aligned_iff check_84da2867285b_23 e
example : tests check_84da2867285b_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第九条（节选）　建（构）筑物认定为不可移动文物，以及认定为不可移动文物的建（构）筑物核定公布为文物保护单位的，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_6a7768162515_9 : Rule :=
  ⟨"建（构）筑物认定为不可移动文物，以及认定为不可移动文物的建（构）筑物核定公布为文物保护单位的，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_6a7768162515_9 (e : Evidence) :
    review check_6a7768162515_9 e = .conforms ↔ aligned check_6a7768162515_9 e :=
  aligned_iff check_6a7768162515_9 e
example : tests check_6a7768162515_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十一条（节选）　建设所占用耕地耕作层的土壤利用按照国家和省有关规定执行。
两类引用要求核对
-/
def check_c35184502caf_21 : Rule :=
  ⟨"建设所占用耕地耕作层的土壤利用", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_c35184502caf_21 (e : Evidence) :
    review check_c35184502caf_21 e = .conforms ↔ aligned check_c35184502caf_21 e :=
  aligned_iff check_c35184502caf_21 e
example : tests check_c35184502caf_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十六条（节选）　供热基础设施配套费的标准，按照省有关规定执行。
单类引用要求核对
-/
def check_4e963ceef32e_16 : Rule :=
  ⟨"供热基础设施配套费的标准，", "按照省有关规定", .provincial, none, "执行"⟩
theorem rule_4e963ceef32e_16 (e : Evidence) :
    review check_4e963ceef32e_16 e = .conforms ↔ aligned check_4e963ceef32e_16 e :=
  aligned_iff check_4e963ceef32e_16 e
example : tests check_4e963ceef32e_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第六条（节选）　有关单位和个人应当按照国家和省的有关规定，取得经营许可证后方可从事特许经营活动。
两类引用要求核对
-/
def check_0de4efdd2590_6 : Rule :=
  ⟨"有关单位和个人应当", "按照国家和省的有关规定", .national, (some .provincial), "取得经营许可证后方可从事特许经营活动"⟩
theorem rule_0de4efdd2590_6 (e : Evidence) :
    review check_0de4efdd2590_6 e = .conforms ↔ aligned check_0de4efdd2590_6 e :=
  aligned_iff check_0de4efdd2590_6 e
example : tests check_0de4efdd2590_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第十五条（节选）　管道燃气设施的特许经营活动，按照国家有关规定执行。
单类引用要求核对
-/
def check_0a5e361c8c30_15 : Rule :=
  ⟨"管道燃气设施的特许经营活动，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_0a5e361c8c30_15 (e : Evidence) :
    review check_0a5e361c8c30_15 e = .conforms ↔ aligned check_0a5e361c8c30_15 e :=
  aligned_iff check_0a5e361c8c30_15 e
example : tests check_0a5e361c8c30_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第九条（节选）　归侨、侨眷接受境外亲友赠送直接用于生产的小型生产工具、设备和维修用的零配件，以及经批准进口的优良种苗、种畜、种蛋，按照国家有关规定办理。
单类引用要求核对
-/
def check_4a7fc570db0b_9 : Rule :=
  ⟨"归侨、侨眷接受境外亲友赠送直接用于生产的小型生产工具、设备和维修用的零配件，以及经批准进口的优良种苗、种畜、种蛋，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_4a7fc570db0b_9 (e : Evidence) :
    review check_4a7fc570db0b_9 e = .conforms ↔ aligned check_4a7fc570db0b_9 e :=
  aligned_iff check_4a7fc570db0b_9 e
example : tests check_4a7fc570db0b_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十八条（节选）　归侨、侨眷将其在境外的财产调入国内的，按照国家有关规定办理；
单类引用要求核对
-/
def check_4a7fc570db0b_18 : Rule :=
  ⟨"归侨、侨眷将其在境外的财产调入国内的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_4a7fc570db0b_18 (e : Evidence) :
    review check_4a7fc570db0b_18 e = .conforms ↔ aligned check_4a7fc570db0b_18 e :=
  aligned_iff check_4a7fc570db0b_18 e
example : tests check_4a7fc570db0b_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二十一条（节选）　国家机关、社会团体、国有企业事业单位的归侨、侨眷职工出境探亲，其假期由所在单位按照国家和省的有关规定安排，其工资、福利待遇按照现行规定执行。
两类引用要求核对
-/
def check_4a7fc570db0b_21 : Rule :=
  ⟨"国家机关、社会团体、国有企业事业单位的归侨、侨眷职工出境探亲，其假期由所在单位", "按照国家和省的有关规定", .national, (some .provincial), "安排，其工资、福利待遇按照现行规定执行"⟩
theorem rule_4a7fc570db0b_21 (e : Evidence) :
    review check_4a7fc570db0b_21 e = .conforms ↔ aligned check_4a7fc570db0b_21 e :=
  aligned_iff check_4a7fc570db0b_21 e
example : tests check_4a7fc570db0b_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十七条（节选）　取水许可和水资源费征收使用，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_abb45b412ec9_17 : Rule :=
  ⟨"取水许可和水资源费征收使用，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_abb45b412ec9_17 (e : Evidence) :
    review check_abb45b412ec9_17 e = .conforms ↔ aligned check_abb45b412ec9_17 e :=
  aligned_iff check_abb45b412ec9_17 e
example : tests check_abb45b412ec9_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第三十一条（节选）　用水实行计量收费和超定额累进加价制度，具体征收办法和标准按照省有关规定执行。
单类引用要求核对
-/
def check_abb45b412ec9_31 : Rule :=
  ⟨"用水实行计量收费和超定额累进加价制度，具体征收办法和标准", "按照省有关规定", .provincial, none, "执行"⟩
theorem rule_abb45b412ec9_31 (e : Evidence) :
    review check_abb45b412ec9_31 e = .conforms ↔ aligned check_abb45b412ec9_31 e :=
  aligned_iff check_abb45b412ec9_31 e
example : tests check_abb45b412ec9_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十一条（节选）　防共规划确定的河道整治计划用地、堤防建设用地及管理用地，由有关人民政府依照法律、法规的规定划拨或征用。
两类引用要求核对
-/
def check_d2e42380659c_11 : Rule :=
  ⟨"防共规划确定的河道整治计划用地、堤防建设用地及管理用地，由有关人民政府", "依照法律、法规的规定", .laws, (some .regulations), "划拨或征用"⟩
theorem rule_d2e42380659c_11 (e : Evidence) :
    review check_d2e42380659c_11 e = .conforms ↔ aligned check_d2e42380659c_11 e :=
  aligned_iff check_d2e42380659c_11 e
example : tests check_d2e42380659c_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二十七条（节选）　提供居家和社区养老服务的纳税人依法按照国家规定享受税收优惠政策。
单类引用要求核对
-/
def check_fce799a30c2e_27 : Rule :=
  ⟨"提供居家和社区养老服务的纳税人依法", "按照国家规定", .national, none, "享受税收优惠政策"⟩
theorem rule_fce799a30c2e_27 (e : Evidence) :
    review check_fce799a30c2e_27 e = .conforms ↔ aligned check_fce799a30c2e_27 e :=
  aligned_iff check_fce799a30c2e_27 e
example : tests check_fce799a30c2e_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十四条（节选）　所需经费按照国家和省有关规定执行。
两类引用要求核对
-/
def check_d15cef4cd80c_24 : Rule :=
  ⟨"所需经费", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d15cef4cd80c_24 (e : Evidence) :
    review check_d15cef4cd80c_24 e = .conforms ↔ aligned check_d15cef4cd80c_24 e :=
  aligned_iff check_d15cef4cd80c_24 e
example : tests check_d15cef4cd80c_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三十一条（节选）　工会开展活动的场所、设施等不动产的使用和管理应当坚持公益性、服务性原则，可以按照国家和省有关规定实行社会化、市场化运作。
两类引用要求核对
-/
def check_d15cef4cd80c_31 : Rule :=
  ⟨"工会开展活动的场所、设施等不动产的使用和管理应当坚持公益性、服务性原则，可以", "按照国家和省有关规定", .national, (some .provincial), "实行社会化、市场化运作"⟩
theorem rule_d15cef4cd80c_31 (e : Evidence) :
    review check_d15cef4cd80c_31 e = .conforms ↔ aligned check_d15cef4cd80c_31 e :=
  aligned_iff check_d15cef4cd80c_31 e
example : tests check_d15cef4cd80c_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三十三条（节选）　地方总工会、地方产业工会及其所属事业单位离休、退休人员待遇的标准和资金来源，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_d15cef4cd80c_33 : Rule :=
  ⟨"地方总工会、地方产业工会及其所属事业单位离休、退休人员待遇的标准和资金来源，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d15cef4cd80c_33 (e : Evidence) :
    review check_d15cef4cd80c_33 e = .conforms ↔ aligned check_d15cef4cd80c_33 e :=
  aligned_iff check_d15cef4cd80c_33 e
example : tests check_d15cef4cd80c_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十三条（节选）　实行电子招标投标的，电子招标投标交易平台和公共服务平台应当按照国家有关规定，向建筑市场监管服务平台开放数据接口、公布接口要求，并按照规定及时对接交换、推送、公布有关招标投标信息和数据。
单类引用要求核对
-/
def check_ad3088d52116_23 : Rule :=
  ⟨"实行电子招标投标的，电子招标投标交易平台和公共服务平台应当", "按照国家有关规定", .national, none, "向建筑市场监管服务平台开放数据接口、公布接口要求，并按照规定及时对接交换、推送、公布有关招标投标信息和数据"⟩
theorem rule_ad3088d52116_23 (e : Evidence) :
    review check_ad3088d52116_23 e = .conforms ↔ aligned check_ad3088d52116_23 e :=
  aligned_iff check_ad3088d52116_23 e
example : tests check_ad3088d52116_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第九条（节选）　勘察、设计单位资质的标准、类别、级别和核定、升级、增项、变更等，以及审批程序按照国家有关规定执行。
单类引用要求核对
-/
def check_c2c080fa5a85_9 : Rule :=
  ⟨"勘察、设计单位资质的标准、类别、级别和核定、升级、增项、变更等，以及审批程序", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_c2c080fa5a85_9 (e : Evidence) :
    review check_c2c080fa5a85_9 e = .conforms ↔ aligned check_c2c080fa5a85_9 e :=
  aligned_iff check_c2c080fa5a85_9 e
example : tests check_c2c080fa5a85_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二十八条（节选）　建设工程实行质量保修制度，保修范围及期限按照国家和省有关规定执行。
两类引用要求核对
-/
def check_751d72f078e2_28 : Rule :=
  ⟨"建设工程实行质量保修制度，保修范围及期限", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_751d72f078e2_28 (e : Evidence) :
    review check_751d72f078e2_28 e = .conforms ↔ aligned check_751d72f078e2_28 e :=
  aligned_iff check_751d72f078e2_28 e
example : tests check_751d72f078e2_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十二条（节选）　对营业性歌舞娱乐场所由主管部门责令改正，给予警告，并依据国家有关规定予以处罚。
单类引用要求核对
-/
def check_8e306630cda0_62 : Rule :=
  ⟨"对营业性歌舞娱乐场所由主管部门责令改正，给予警告，并", "依据国家有关规定", .national, none, "予以处罚"⟩
theorem rule_8e306630cda0_62 (e : Evidence) :
    review check_8e306630cda0_62 e = .conforms ↔ aligned check_8e306630cda0_62 e :=
  aligned_iff check_8e306630cda0_62 e
example : tests check_8e306630cda0_62 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第十八条（节选）　考核按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_08e2b34a6958_18 : Rule :=
  ⟨"考核", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_08e2b34a6958_18 (e : Evidence) :
    review check_08e2b34a6958_18 e = .conforms ↔ aligned check_08e2b34a6958_18 e :=
  aligned_iff check_08e2b34a6958_18 e
example : tests check_08e2b34a6958_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第十九条（节选）　具体办法按照国家和省有关规定执行。
两类引用要求核对
-/
def check_08e2b34a6958_19 : Rule :=
  ⟨"具体办法", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_08e2b34a6958_19 (e : Evidence) :
    review check_08e2b34a6958_19 e = .conforms ↔ aligned check_08e2b34a6958_19 e :=
  aligned_iff check_08e2b34a6958_19 e
example : tests check_08e2b34a6958_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第二十七条（节选）　残疾人就业保障金的征收、使用和管理，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_0c10d98d54c1_27 : Rule :=
  ⟨"残疾人就业保障金的征收、使用和管理，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_0c10d98d54c1_27 (e : Evidence) :
    review check_0c10d98d54c1_27 e = .conforms ↔ aligned check_0c10d98d54c1_27 e :=
  aligned_iff check_0c10d98d54c1_27 e
example : tests check_0c10d98d54c1_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第三十四条（节选）　民办学校资产中的国有资产和受赠财产的监督和管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_22f965fc617c_34 : Rule :=
  ⟨"民办学校资产中的国有资产和受赠财产的监督和管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_22f965fc617c_34 (e : Evidence) :
    review check_22f965fc617c_34 e = .conforms ↔ aligned check_22f965fc617c_34 e :=
  aligned_iff check_22f965fc617c_34 e
example : tests check_22f965fc617c_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第四十二条（节选）　遇险财产的救助，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_918676760e8d_42 : Rule :=
  ⟨"遇险财产的救助，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_918676760e8d_42 (e : Evidence) :
    review check_918676760e8d_42 e = .conforms ↔ aligned check_918676760e8d_42 e :=
  aligned_iff check_918676760e8d_42 e
example : tests check_918676760e8d_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第七条（节选）　村级河湖长按照省有关规定开展相关工作。
单类引用要求核对
-/
def check_2c25f6946a96_7 : Rule :=
  ⟨"村级河湖长", "按照省有关规定", .provincial, none, "开展相关工作"⟩
theorem rule_2c25f6946a96_7 (e : Evidence) :
    review check_2c25f6946a96_7 e = .conforms ↔ aligned check_2c25f6946a96_7 e :=
  aligned_iff check_2c25f6946a96_7 e
example : tests check_2c25f6946a96_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第四十一条（节选）　按照国家规定，落实跨省流域上下游突发水污染事件联防联控机制。
单类引用要求核对
-/
def check_2c25f6946a96_41 : Rule :=
  ⟨"", "按照国家规定", .national, none, "落实跨省流域上下游突发水污染事件联防联控机制"⟩
theorem rule_2c25f6946a96_41 (e : Evidence) :
    review check_2c25f6946a96_41 e = .conforms ↔ aligned check_2c25f6946a96_41 e :=
  aligned_iff check_2c25f6946a96_41 e
example : tests check_2c25f6946a96_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第七条（节选）　省、市、县、乡级河湖长按照国家和省有关规定，做好河道管理相关工作，协调解决河道管理重大问题。
两类引用要求核对
-/
def check_e30c4a30459d_7 : Rule :=
  ⟨"省、市、县、乡级河湖长", "按照国家和省有关规定", .national, (some .provincial), "做好河道管理相关工作，协调解决河道管理重大问题"⟩
theorem rule_e30c4a30459d_7 (e : Evidence) :
    review check_e30c4a30459d_7 e = .conforms ↔ aligned check_e30c4a30459d_7 e :=
  aligned_iff check_e30c4a30459d_7 e
example : tests check_e30c4a30459d_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第九条（节选）　河道名录的编制和公布，按照国家有关规定执行。
单类引用要求核对
-/
def check_e30c4a30459d_9 : Rule :=
  ⟨"河道名录的编制和公布，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e30c4a30459d_9 (e : Evidence) :
    review check_e30c4a30459d_9 e = .conforms ↔ aligned check_e30c4a30459d_9 e :=
  aligned_iff check_e30c4a30459d_9 e
example : tests check_e30c4a30459d_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第三十六条（节选）　县级以上人民政府水行政主管部门对通过受理举报、卫星遥感监测、河湖巡查、部门移送等途径获取的非法侵占河道、围垦湖泊、占用水库库容，以及违法违规取水、排污、设障、养殖、采砂等损害河湖、造成重大损失或者严重后果的突出问题，按照国家有关规定开展调查与处置。
单类引用要求核对
-/
def check_e30c4a30459d_36 : Rule :=
  ⟨"县级以上人民政府水行政主管部门对通过受理举报、卫星遥感监测、河湖巡查、部门移送等途径获取的非法侵占河道、围垦湖泊、占用水库库容，以及违法违规取水、排污、设障、养殖、采砂等损害河湖、造成重大损失或者严重后果的突出问题，", "按照国家有关规定", .national, none, "开展调查与处置"⟩
theorem rule_e30c4a30459d_36 (e : Evidence) :
    review check_e30c4a30459d_36 e = .conforms ↔ aligned check_e30c4a30459d_36 e :=
  aligned_iff check_e30c4a30459d_36 e
example : tests check_e30c4a30459d_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第十三条（节选）　县级以上人民政府住房和城乡建设主管部门按照国家有关规定开展建设工程消防设计审查、消防验收、备案和抽查。
单类引用要求核对
-/
def check_b3b514684164_13 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门", "按照国家有关规定", .national, none, "开展建设工程消防设计审查、消防验收、备案和抽查"⟩
theorem rule_b3b514684164_13 (e : Evidence) :
    review check_b3b514684164_13 e = .conforms ↔ aligned check_b3b514684164_13 e :=
  aligned_iff check_b3b514684164_13 e
example : tests check_b3b514684164_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第五十九条（节选）　新能源汽车停放、充电按照国家有关规定执行。
单类引用要求核对
-/
def check_b3b514684164_59 : Rule :=
  ⟨"新能源汽车停放、充电", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b3b514684164_59 (e : Evidence) :
    review check_b3b514684164_59 e = .conforms ↔ aligned check_b3b514684164_59 e :=
  aligned_iff check_b3b514684164_59 e
example : tests check_b3b514684164_59 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第四十六条（节选）　专用电信网、广播电视传输网的建设与保护，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_dd381af9db56_46 : Rule :=
  ⟨"专用电信网、广播电视传输网的建设与保护，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_dd381af9db56_46 (e : Evidence) :
    review check_dd381af9db56_46 e = .conforms ↔ aligned check_dd381af9db56_46 e :=
  aligned_iff check_dd381af9db56_46 e
example : tests check_dd381af9db56_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第四十九条（节选）　供应少数民族食用畜禽的定点屠宰活动，应当尊重少数民族风俗习惯，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_3ad135230c5a_49 : Rule :=
  ⟨"供应少数民族食用畜禽的定点屠宰活动，应当尊重少数民族风俗习惯，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_3ad135230c5a_49 (e : Evidence) :
    review check_3ad135230c5a_49 e = .conforms ↔ aligned check_3ad135230c5a_49 e :=
  aligned_iff check_3ad135230c5a_49 e
example : tests check_3ad135230c5a_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第三十条（节选）　在自然保护区、饮用水水源保护区、风景名胜区等区域从事油气勘探开发活动，按照法律、行政法规的规定执行。
两类引用要求核对
-/
def check_e1b3c5ba3ab0_30 : Rule :=
  ⟨"在自然保护区、饮用水水源保护区、风景名胜区等区域从事油气勘探开发活动，", "按照法律、行政法规的规定", .laws, (some .administrative), "执行"⟩
theorem rule_e1b3c5ba3ab0_30 (e : Evidence) :
    review check_e1b3c5ba3ab0_30 e = .conforms ↔ aligned check_e1b3c5ba3ab0_30 e :=
  aligned_iff check_e1b3c5ba3ab0_30 e
example : tests check_e1b3c5ba3ab0_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第三十七条（节选）　失信信息的公示期限按照国家有关规定执行。
单类引用要求核对
-/
def check_2d20dc786b57_37 : Rule :=
  ⟨"失信信息的公示期限", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_2d20dc786b57_37 (e : Evidence) :
    review check_2d20dc786b57_37 e = .conforms ↔ aligned check_2d20dc786b57_37 e :=
  aligned_iff check_2d20dc786b57_37 e
example : tests check_2d20dc786b57_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第三十一条（节选）　经认定的高新技术企业，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_93e5f2919bfa_31 : Rule :=
  ⟨"经认定的高新技术企业，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_93e5f2919bfa_31 (e : Evidence) :
    review check_93e5f2919bfa_31 e = .conforms ↔ aligned check_93e5f2919bfa_31 e :=
  aligned_iff check_93e5f2919bfa_31 e
example : tests check_93e5f2919bfa_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第八条（节选）　省人民政府对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家有关规定给予表彰或者奖励。
单类引用要求核对
-/
def check_73a0691bbe17_8 : Rule :=
  ⟨"省人民政府对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，", "按照国家有关规定", .national, none, "给予表彰或者奖励"⟩
theorem rule_73a0691bbe17_8 (e : Evidence) :
    review check_73a0691bbe17_8 e = .conforms ↔ aligned check_73a0691bbe17_8 e :=
  aligned_iff check_73a0691bbe17_8 e
example : tests check_73a0691bbe17_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第四十条（节选）　养老机构的建设和运营按照国家有关规定，享受税收和行政事业性收费减免优惠政策。
单类引用要求核对
-/
def check_73a0691bbe17_40 : Rule :=
  ⟨"养老机构的建设和运营", "按照国家有关规定", .national, none, "享受税收和行政事业性收费减免优惠政策"⟩
theorem rule_73a0691bbe17_40 (e : Evidence) :
    review check_73a0691bbe17_40 e = .conforms ↔ aligned check_73a0691bbe17_40 e :=
  aligned_iff check_73a0691bbe17_40 e
example : tests check_73a0691bbe17_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十四条（节选）　永久基本农田的划定，按照国家有关规定执行。
单类引用要求核对
-/
def check_cb770fcd9e39_14 : Rule :=
  ⟨"永久基本农田的划定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_cb770fcd9e39_14 (e : Evidence) :
    review check_cb770fcd9e39_14 e = .conforms ↔ aligned check_cb770fcd9e39_14 e :=
  aligned_iff check_cb770fcd9e39_14 e
example : tests check_cb770fcd9e39_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第四十五条（节选）　耕地的耕作层土壤剥离按照国家和省有关规定执行。
两类引用要求核对
-/
def check_cb770fcd9e39_45 : Rule :=
  ⟨"耕地的耕作层土壤剥离", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_cb770fcd9e39_45 (e : Evidence) :
    review check_cb770fcd9e39_45 e = .conforms ↔ aligned check_cb770fcd9e39_45 e :=
  aligned_iff check_cb770fcd9e39_45 e
example : tests check_cb770fcd9e39_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三十九条（节选）　行政许可中介服务收费根据国家有关规定，实行政府定价、政府指导价和市场调节价。
单类引用要求核对
-/
def check_5c0b07f7e66c_39 : Rule :=
  ⟨"行政许可中介服务收费", "根据国家有关规定", .national, none, "实行政府定价、政府指导价和市场调节价"⟩
theorem rule_5c0b07f7e66c_39 (e : Evidence) :
    review check_5c0b07f7e66c_39 e = .conforms ↔ aligned check_5c0b07f7e66c_39 e :=
  aligned_iff check_5c0b07f7e66c_39 e
example : tests check_5c0b07f7e66c_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第十二条（节选）　用于邮政普遍服务的非营利性邮政设施用地，应当按照国家有关规定，以划拨方式提供给邮政企业。
单类引用要求核对
-/
def check_1189bf0ba1b8_12 : Rule :=
  ⟨"用于邮政普遍服务的非营利性邮政设施用地，应当", "按照国家有关规定", .national, none, "以划拨方式提供给邮政企业"⟩
theorem rule_1189bf0ba1b8_12 (e : Evidence) :
    review check_1189bf0ba1b8_12 e = .conforms ↔ aligned check_1189bf0ba1b8_12 e :=
  aligned_iff check_1189bf0ba1b8_12 e
example : tests check_1189bf0ba1b8_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第九条（节选）　对在非物质文化遗产保护工作中做出显著贡献的组织和个人，按照国家有关规定予以表彰、奖励。
单类引用要求核对
-/
def check_6ca64c738f2d_9 : Rule :=
  ⟨"对在非物质文化遗产保护工作中做出显著贡献的组织和个人，", "按照国家有关规定", .national, none, "予以表彰、奖励"⟩
theorem rule_6ca64c738f2d_9 (e : Evidence) :
    review check_6ca64c738f2d_9 e = .conforms ↔ aligned check_6ca64c738f2d_9 e :=
  aligned_iff check_6ca64c738f2d_9 e
example : tests check_6ca64c738f2d_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第三十八条（节选）　省有关单位、高等学校、科研机构应当按照国家和省有关规定，通过对口支援、技术研发、成果转化、人才服务、文化旅游指导等方式，帮扶革命老区发展。
两类引用要求核对
-/
def check_1c689c164d0a_38 : Rule :=
  ⟨"省有关单位、高等学校、科研机构应当", "按照国家和省有关规定", .national, (some .provincial), "通过对口支援、技术研发、成果转化、人才服务、文化旅游指导等方式，帮扶革命老区发展"⟩
theorem rule_1c689c164d0a_38 (e : Evidence) :
    review check_1c689c164d0a_38 e = .conforms ↔ aligned check_1c689c164d0a_38 e :=
  aligned_iff check_1c689c164d0a_38 e
example : tests check_1c689c164d0a_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第八条（节选）　确需迁移的，按照国家有关规定执行。
单类引用要求核对
-/
def check_baa0f220def7_8 : Rule :=
  ⟨"确需迁移的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_baa0f220def7_8 (e : Evidence) :
    review check_baa0f220def7_8 e = .conforms ↔ aligned check_baa0f220def7_8 e :=
  aligned_iff check_baa0f220def7_8 e
example : tests check_baa0f220def7_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
