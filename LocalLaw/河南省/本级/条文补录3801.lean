import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四条（节选）　中原农谷的发展促进工作应当坚持党委领导、政府主导、创新驱动、市场引领、多方参与、开放合作、绿色低碳的原则。
原则适用核对
-/
def check_1fe9cc259ca2_4 : Rule := ⟨"中原农谷的发展促进工作", none, .principle, "党委领导、政府主导、创新驱动、市场引领、多方参与、开放合作、绿色低碳的原则",
    "党委领导、政府主导、创新驱动、市场引领、多方参与、开放合作、绿色低碳的原则", [], none⟩
theorem rule_1fe9cc259ca2_4 (e : Evidence) :
    review check_1fe9cc259ca2_4 e = .unmet ↔ gap check_1fe9cc259ca2_4 e :=
  gap_iff check_1fe9cc259ca2_4 e
example : tests check_1fe9cc259ca2_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当执行全国统一的市场准入负面清单制度；
遵守执行核对
-/
def check_5c94361fb9ef_28 : Rule := ⟨"县级以上人民政府及其有关部门", none, .observe, "全国统一的市场准入负面清单制度",
    "全国统一的市场准入负面清单制度", [], none⟩
theorem rule_5c94361fb9ef_28 (e : Evidence) :
    review check_5c94361fb9ef_28 e = .unmet ↔ gap check_5c94361fb9ef_28 e :=
  gap_iff check_5c94361fb9ef_28 e
example : tests check_5c94361fb9ef_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二条（节选）　在本省行政区域内从事人工影响天气活动，应当遵守本条例。
遵守执行核对
-/
def check_8d38401746cb_2 : Rule := ⟨"在本省行政区域内从事人工影响天气活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8d38401746cb_2 (e : Evidence) :
    review check_8d38401746cb_2 e = .unmet ↔ gap check_8d38401746cb_2 e :=
  gap_iff check_8d38401746cb_2 e
example : tests check_8d38401746cb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第十条（节选）　作业组织应当符合省气象主管机构规定的条件。
符合要求核对
-/
def check_8d38401746cb_10 : Rule := ⟨"作业组织", none, .matchRule, "省气象主管机构规定的条件",
    "省气象主管机构规定的条件", [], none⟩
theorem rule_8d38401746cb_10 (e : Evidence) :
    review check_8d38401746cb_10 e = .unmet ↔ gap check_8d38401746cb_10 e :=
  gap_iff check_8d38401746cb_10 e
example : tests check_8d38401746cb_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三条（节选）　提请省人大常委会任命的地方国家机关工作人员，应当符合任职条件。
符合要求核对
-/
def check_a3d9d05d8c08_3 : Rule := ⟨"提请省人大常委会任命的地方国家机关工作人员，", none, .matchRule, "任职条件",
    "任职条件", [], none⟩
theorem rule_a3d9d05d8c08_3 (e : Evidence) :
    review check_a3d9d05d8c08_3 e = .unmet ↔ gap check_a3d9d05d8c08_3 e :=
  gap_iff check_a3d9d05d8c08_3 e
example : tests check_a3d9d05d8c08_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二条（节选）　本省行政区域内的机关、团体、企事业单位、其他组织和个人从事与价格和收费有关的活动，必须遵守本条例。
遵守执行核对
-/
def check_36cc2c82e290_2 : Rule := ⟨"本省行政区域内的机关、团体、企事业单位、其他组织和个人从事与价格和收费有关的活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_36cc2c82e290_2 (e : Evidence) :
    review check_36cc2c82e290_2 e = .unmet ↔ gap check_36cc2c82e290_2 e :=
  gap_iff check_36cc2c82e290_2 e
example : tests check_36cc2c82e290_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第三条（节选）　税收保障和服务工作应当坚持政府主导、部门协作、社会协同、公众参与、数据赋能、征管与服务并重的原则。
原则适用核对
-/
def check_79443357d75e_3 : Rule := ⟨"税收保障和服务工作", none, .principle, "政府主导、部门协作、社会协同、公众参与、数据赋能、征管与服务并重的原则",
    "政府主导、部门协作、社会协同、公众参与、数据赋能、征管与服务并重的原则", [], none⟩
theorem rule_79443357d75e_3 (e : Evidence) :
    review check_79443357d75e_3 e = .unmet ↔ gap check_79443357d75e_3 e :=
  gap_iff check_79443357d75e_3 e
example : tests check_79443357d75e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第三十八条（节选）　利用信息网络制作、复制、发布、下载或者传播信息应当遵守国家有关规定。
遵守执行核对
-/
def check_87e005b3f4a7_38 : Rule := ⟨"利用信息网络制作、复制、发布、下载或者传播信息", none, .observe, "国家有关规定",
    "国家有关规定", [], none⟩
theorem rule_87e005b3f4a7_38 (e : Evidence) :
    review check_87e005b3f4a7_38 e = .unmet ↔ gap check_87e005b3f4a7_38 e :=
  gap_iff check_87e005b3f4a7_38 e
example : tests check_87e005b3f4a7_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十条（节选）　一级保护区和二级保护区的水质还应当符合国家《生活饮用水卫生标准》。
符合要求核对
-/
def check_396681e8ad0c_10 : Rule := ⟨"一级保护区和二级保护区的水质还", none, .matchRule, "国家《生活饮用水卫生标准》",
    "国家《生活饮用水卫生标准》", [], none⟩
theorem rule_396681e8ad0c_10 (e : Evidence) :
    review check_396681e8ad0c_10 e = .unmet ↔ gap check_396681e8ad0c_10 e :=
  gap_iff check_396681e8ad0c_10 e
example : tests check_396681e8ad0c_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三条（节选）　农村公路的发展应当遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设养护并重的原则。
原则适用核对
-/
def check_9104310cc12f_3 : Rule := ⟨"农村公路的发展", none, .principle, "全面规划、合理布局、确保质量、保障畅通、保护环境、建设养护并重的原则",
    "全面规划、合理布局、确保质量、保障畅通、保护环境、建设养护并重的原则", [], none⟩
theorem rule_9104310cc12f_3 (e : Evidence) :
    review check_9104310cc12f_3 e = .unmet ↔ gap check_9104310cc12f_3 e :=
  gap_iff check_9104310cc12f_3 e
example : tests check_9104310cc12f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第三条（节选）　本省行政区域内土地所有者、使用者、有关部门和个人都必须遵守本条例。
遵守执行核对
-/
def check_da4667a964d0_3 : Rule := ⟨"本省行政区域内土地所有者、使用者、有关部门和个人都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_da4667a964d0_3 (e : Evidence) :
    review check_da4667a964d0_3 e = .unmet ↔ gap check_da4667a964d0_3 e :=
  gap_iff check_da4667a964d0_3 e
example : tests check_da4667a964d0_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第二条（节选）　在本省行政区域内从事农产品生产、经营、监督管理及其他与农产品质量安全相关活动的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_b94ffa642ef2_2 : Rule := ⟨"在本省行政区域内从事农产品生产、经营、监督管理及其他与农产品质量安全相关活动的单位和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_b94ffa642ef2_2 (e : Evidence) :
    review check_b94ffa642ef2_2 e = .unmet ↔ gap check_b94ffa642ef2_2 e :=
  gap_iff check_b94ffa642ef2_2 e
example : tests check_b94ffa642ef2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二条（节选）　在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，必须遵守《城乡规划法》和本办法。
遵守执行核对
-/
def check_dfa23be1148e_2 : Rule := ⟨"在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，", some "本省行政区域内", .observe, "《城乡规划法》和本办法",
    "《城乡规划法》和本办法", [], none⟩
theorem rule_dfa23be1148e_2 (e : Evidence) :
    review check_dfa23be1148e_2 e = .unmet ↔ gap check_dfa23be1148e_2 e :=
  gap_iff check_dfa23be1148e_2 e
example : tests check_dfa23be1148e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二条（节选）　在本省行政区域内从事水土保持及相关活动的单位和个人，应当遵守《中华人民共和国水土保持法》和本办法。
遵守执行核对
-/
def check_2b68b592b27e_2 : Rule := ⟨"在本省行政区域内从事水土保持及相关活动的单位和个人，", some "本省行政区域内", .observe, "《中华人民共和国水土保持法》和本办法",
    "《中华人民共和国水土保持法》和本办法", [], none⟩
theorem rule_2b68b592b27e_2 (e : Evidence) :
    review check_2b68b592b27e_2 e = .unmet ↔ gap check_2b68b592b27e_2 e :=
  gap_iff check_2b68b592b27e_2 e
example : tests check_2b68b592b27e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十条（节选）　开发利用水资源、水域的活动以及向水体排污应当符合经批准的水功能区划的要求。
符合要求核对
-/
def check_3241d34b8d9a_20 : Rule := ⟨"开发利用水资源、水域的活动以及向水体排污", none, .matchRule, "经批准的水功能区划的要求",
    "经批准的水功能区划的要求", [], none⟩
theorem rule_3241d34b8d9a_20 (e : Evidence) :
    review check_3241d34b8d9a_20 e = .unmet ↔ gap check_3241d34b8d9a_20 e :=
  gap_iff check_3241d34b8d9a_20 e
example : tests check_3241d34b8d9a_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第二条（节选）　在本省行政区域内从事矿产资源开采活动的一切矿山企业、个体采矿者及与采矿活动有关的部门和单位，在矿山开采及与矿山开采活动有关的矿产资源勘探、矿山设计、建设、生产的全过程中都必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_6ecc53321c72_2 : Rule := ⟨"在本省行政区域内从事矿产资源开采活动的一切矿山企业、个体采矿者及与采矿活动有关的部门和单位，在矿山开采及与矿山开采活动有关的矿产资源勘探、矿山设计、建设、生产的全过程中都", some "本省行政区域内", .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_6ecc53321c72_2 (e : Evidence) :
    review check_6ecc53321c72_2 e = .unmet ↔ gap check_6ecc53321c72_2 e :=
  gap_iff check_6ecc53321c72_2 e
example : tests check_6ecc53321c72_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二条（节选）　在本省行政区域内从事防洪及与防洪有关的活动，必须遵守本办法。
遵守执行核对
-/
def check_2c856d295ec0_2 : Rule := ⟨"在本省行政区域内从事防洪及与防洪有关的活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_2c856d295ec0_2 (e : Evidence) :
    review check_2c856d295ec0_2 e = .unmet ↔ gap check_2c856d295ec0_2 e :=
  gap_iff check_2c856d295ec0_2 e
example : tests check_2c856d295ec0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第十三条（节选）　在河道、水库管理范围内，水域、土地和岸线的利用，应当符合行洪、输水的要求。
符合要求核对
-/
def check_2c856d295ec0_13 : Rule := ⟨"在河道、水库管理范围内，水域、土地和岸线的利用，", none, .matchRule, "行洪、输水的要求",
    "行洪、输水的要求", [], none⟩
theorem rule_2c856d295ec0_13 (e : Evidence) :
    review check_2c856d295ec0_13 e = .unmet ↔ gap check_2c856d295ec0_13 e :=
  gap_iff check_2c856d295ec0_13 e
example : tests check_2c856d295ec0_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第二十八条（节选）　黄河干支流水工程的管理和保护应当坚持统一规划、分级管理、建管并重、合理利用的原则。
原则适用核对
-/
def check_4cc19201a494_28 : Rule := ⟨"黄河干支流水工程的管理和保护", none, .principle, "统一规划、分级管理、建管并重、合理利用的原则",
    "统一规划、分级管理、建管并重、合理利用的原则", [], none⟩
theorem rule_4cc19201a494_28 (e : Evidence) :
    review check_4cc19201a494_28 e = .unmet ↔ gap check_4cc19201a494_28 e :=
  gap_iff check_4cc19201a494_28 e
example : tests check_4cc19201a494_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二条（节选）　凡在本省行政区域内勘查、开采矿产资源，必须遵守本办法。
遵守执行核对
-/
def check_82a48a07c49f_2 : Rule := ⟨"凡在本省行政区域内勘查、开采矿产资源，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_82a48a07c49f_2 (e : Evidence) :
    review check_82a48a07c49f_2 e = .unmet ↔ gap check_82a48a07c49f_2 e :=
  gap_iff check_82a48a07c49f_2 e
example : tests check_82a48a07c49f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第二条（节选）　凡在本省行政区域内从事土木工程、管线敷设工程、设备安装工程和建筑装饰工程等建设活动及实施建设工程质量监督管理的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_904001405ac8_2 : Rule := ⟨"凡在本省行政区域内从事土木工程、管线敷设工程、设备安装工程和建筑装饰工程等建设活动及实施建设工程质量监督管理的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_904001405ac8_2 (e : Evidence) :
    review check_904001405ac8_2 e = .unmet ↔ gap check_904001405ac8_2 e :=
  gap_iff check_904001405ac8_2 e
example : tests check_904001405ac8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三条（节选）　标准化工作应当坚持市场驱动、政府引导、企业为主、社会参与、开放融合的原则。
原则适用核对
-/
def check_e1751eec006a_3 : Rule := ⟨"标准化工作", none, .principle, "市场驱动、政府引导、企业为主、社会参与、开放融合的原则",
    "市场驱动、政府引导、企业为主、社会参与、开放融合的原则", [], none⟩
theorem rule_e1751eec006a_3 (e : Evidence) :
    review check_e1751eec006a_3 e = .unmet ↔ gap check_e1751eec006a_3 e :=
  gap_iff check_e1751eec006a_3 e
example : tests check_e1751eec006a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第二条（节选）　本省行政区域内的气象灾害防御活动，应当遵守本条例。
遵守执行核对
-/
def check_c040931188e8_2 : Rule := ⟨"本省行政区域内的气象灾害防御活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c040931188e8_2 (e : Evidence) :
    review check_c040931188e8_2 e = .unmet ↔ gap check_c040931188e8_2 e :=
  gap_iff check_c040931188e8_2 e
example : tests check_c040931188e8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第十条（节选）　编制土地利用总体规划、城乡规划和区域、流域的建设开发利用规划，以及农业、林业、能源、环境保护、水利、交通、旅游等专业规划，应当符合气象灾害防御的要求。
符合要求核对
-/
def check_c040931188e8_10 : Rule := ⟨"编制土地利用总体规划、城乡规划和区域、流域的建设开发利用规划，以及农业、林业、能源、环境保护、水利、交通、旅游等专业规划，", none, .matchRule, "气象灾害防御的要求",
    "气象灾害防御的要求", [], none⟩
theorem rule_c040931188e8_10 (e : Evidence) :
    review check_c040931188e8_10 e = .unmet ↔ gap check_c040931188e8_10 e :=
  gap_iff check_c040931188e8_10 e
example : tests check_c040931188e8_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第二条（节选）　经营者为消费者提供商品或者服务，应当遵守本条例。
遵守执行核对
-/
def check_c45a9b0f604d_2 : Rule := ⟨"经营者为消费者提供商品或者服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c45a9b0f604d_2 (e : Evidence) :
    review check_c45a9b0f604d_2 e = .unmet ↔ gap check_c45a9b0f604d_2 e :=
  gap_iff check_c45a9b0f604d_2 e
example : tests check_c45a9b0f604d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第二十七条（节选）　搭建临时建筑物、构筑物或者改变建筑物用途应当符合消防安全要求。
符合要求核对
-/
def check_c61207ddad50_27 : Rule := ⟨"搭建临时建筑物、构筑物或者改变建筑物用途", none, .matchRule, "消防安全要求",
    "消防安全要求", [], none⟩
theorem rule_c61207ddad50_27 (e : Evidence) :
    review check_c61207ddad50_27 e = .unmet ↔ gap check_c61207ddad50_27 e :=
  gap_iff check_c61207ddad50_27 e
example : tests check_c61207ddad50_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二条（节选）　在本省行政区域内从事盐资源开发和盐产品生产、运输、储存、购销活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_8dffd0848354_2 : Rule := ⟨"在本省行政区域内从事盐资源开发和盐产品生产、运输、储存、购销活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8dffd0848354_2 (e : Evidence) :
    review check_8dffd0848354_2 e = .unmet ↔ gap check_8dffd0848354_2 e :=
  gap_iff check_8dffd0848354_2 e
example : tests check_8dffd0848354_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三条（节选）　发展绿色建筑应当坚持统筹规划、政府引导、市场推动、社会参与、因地制宜、经济适用的原则。
原则适用核对
-/
def check_9e22f5844bb1_3 : Rule := ⟨"发展绿色建筑", none, .principle, "统筹规划、政府引导、市场推动、社会参与、因地制宜、经济适用的原则",
    "统筹规划、政府引导、市场推动、社会参与、因地制宜、经济适用的原则", [], none⟩
theorem rule_9e22f5844bb1_3 (e : Evidence) :
    review check_9e22f5844bb1_3 e = .unmet ↔ gap check_9e22f5844bb1_3 e :=
  gap_iff check_9e22f5844bb1_3 e
example : tests check_9e22f5844bb1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四条（节选）　节能应当遵循政府引导、市场调节、科技推动、政策激励和社会参与的原则。
原则适用核对
-/
def check_2c3736ee30c7_4 : Rule := ⟨"节能", none, .principle, "政府引导、市场调节、科技推动、政策激励和社会参与的原则",
    "政府引导、市场调节、科技推动、政策激励和社会参与的原则", [], none⟩
theorem rule_2c3736ee30c7_4 (e : Evidence) :
    review check_2c3736ee30c7_4 e = .unmet ↔ gap check_2c3736ee30c7_4 e :=
  gap_iff check_2c3736ee30c7_4 e
example : tests check_2c3736ee30c7_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二条（节选）　在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守道路交通安全法律、行政法规和本条例。
遵守执行核对
-/
def check_3964195a0ce9_2 : Rule := ⟨"在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "道路交通安全法律、行政法规和本条例",
    "道路交通安全法律、行政法规和本条例", [], none⟩
theorem rule_3964195a0ce9_2 (e : Evidence) :
    review check_3964195a0ce9_2 e = .unmet ↔ gap check_3964195a0ce9_2 e :=
  gap_iff check_3964195a0ce9_2 e
example : tests check_3964195a0ce9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三条（节选）　道路交通安全工作应当坚持安全第一、预防为主、依法管理、方便群众的原则。
原则适用核对
-/
def check_3964195a0ce9_3 : Rule := ⟨"道路交通安全工作", none, .principle, "安全第一、预防为主、依法管理、方便群众的原则",
    "安全第一、预防为主、依法管理、方便群众的原则", [], none⟩
theorem rule_3964195a0ce9_3 (e : Evidence) :
    review check_3964195a0ce9_3 e = .unmet ↔ gap check_3964195a0ce9_3 e :=
  gap_iff check_3964195a0ce9_3 e
example : tests check_3964195a0ce9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第二条（节选）　在本省行政区域内从事野生植物的保护、发展和利用活动，必须遵守本条例。
遵守执行核对
-/
def check_172c9066cf00_2 : Rule := ⟨"在本省行政区域内从事野生植物的保护、发展和利用活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_172c9066cf00_2 (e : Evidence) :
    review check_172c9066cf00_2 e = .unmet ↔ gap check_172c9066cf00_2 e :=
  gap_iff check_172c9066cf00_2 e
example : tests check_172c9066cf00_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三条（节选）　预算审查监督应当遵循依法实施、公开透明、全面规范、重点突出、注重实效的原则。
原则适用核对
-/
def check_cf2a0aa1c7dd_3 : Rule := ⟨"预算审查监督", none, .principle, "依法实施、公开透明、全面规范、重点突出、注重实效的原则",
    "依法实施", ["公开透明", "全面规范", "重点突出", "注重实效"], none⟩
theorem rule_cf2a0aa1c7dd_3 (e : Evidence) :
    review check_cf2a0aa1c7dd_3 e = .unmet ↔ gap check_cf2a0aa1c7dd_3 e :=
  gap_iff check_cf2a0aa1c7dd_3 e
example : tests check_cf2a0aa1c7dd_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第四条（节选）　高标准粮田的规划、建设、管理和保护应当遵循统筹规划、综合配套、加强管理、严格保护的原则。
原则适用核对
-/
def check_5a858afb2679_4 : Rule := ⟨"高标准粮田的规划、建设、管理和保护", none, .principle, "统筹规划、综合配套、加强管理、严格保护的原则",
    "统筹规划", ["综合配套", "加强管理", "严格保护"], none⟩
theorem rule_5a858afb2679_4 (e : Evidence) :
    review check_5a858afb2679_4 e = .unmet ↔ gap check_5a858afb2679_4 e :=
  gap_iff check_5a858afb2679_4 e
example : tests check_5a858afb2679_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
