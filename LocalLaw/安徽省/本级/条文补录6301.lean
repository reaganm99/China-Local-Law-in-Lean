import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第三十四条（节选）　对符合条件的创新产品和服务可以按照规定采取非招标方式采购。
可选办理依据核对
-/
def check_409956503a72_34 : Rule :=
  ⟨"对符合条件的创新产品和服务可以", true, "按照规定", "采取非招标方式采购", .rules, false⟩
theorem rule_409956503a72_34 (e : Evidence) :
    review check_409956503a72_34 e = .met ↔ observed check_409956503a72_34 e :=
  met_iff check_409956503a72_34 e
example : tests check_409956503a72_34 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十九条（节选）　县级以上人民政府及其部门对战略性新兴产业集聚发展重大创新改革事项，应当依照法定程序决策，
明示办理依据核对
-/
def check_7e7f5cd456b2_49 : Rule :=
  ⟨"县级以上人民政府及其部门对战略性新兴产业集聚发展重大创新改革事项，应当", false, "依照法定程序", "决策", .process, false⟩
theorem rule_7e7f5cd456b2_49 (e : Evidence) :
    review check_7e7f5cd456b2_49 e = .met ↔ observed check_7e7f5cd456b2_49 e :=
  met_iff check_7e7f5cd456b2_49 e
example : tests check_7e7f5cd456b2_49 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十九条（节选）　政府设立的研究开发机构、高等院校的科技人员可以按照有关规定，通过离岗创业、在职创业或者到企业兼职等方式，
可选办理依据核对
-/
def check_b856d81d772a_19 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校的科技人员可以", true, "按照有关规定", "通过离岗创业、在职创业或者到企业兼职等方式", .rules, false⟩
theorem rule_b856d81d772a_19 (e : Evidence) :
    review check_b856d81d772a_19 e = .met ↔ observed check_b856d81d772a_19 e :=
  met_iff check_b856d81d772a_19 e
example : tests check_b856d81d772a_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第九条（节选）　实际出资人与登记出资人不一致，作为实际出资人的台湾同胞投资者请求确认其为出资人身份的，可以依照有关规定，向工商、司法等有关国家机关提出申请，
可选办理依据核对
-/
def check_e4eaec802e44_9 : Rule :=
  ⟨"实际出资人与登记出资人不一致，作为实际出资人的台湾同胞投资者请求确认其为出资人身份的，可以", true, "依照有关规定", "向工商、司法等有关国家机关提出申请", .rules, false⟩
theorem rule_e4eaec802e44_9 (e : Evidence) :
    review check_e4eaec802e44_9 e = .met ↔ observed check_e4eaec802e44_9 e :=
  met_iff check_e4eaec802e44_9 e
example : tests check_e4eaec802e44_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第十四条（节选）　城乡规划主管部门审批临近公路建筑控制区的建设项目，应当按照规定明确建筑物与公路的控制距离。
明示办理依据核对
-/
def check_1546c9175fe3_14 : Rule :=
  ⟨"城乡规划主管部门审批临近公路建筑控制区的建设项目，应当", false, "按照规定", "明确建筑物与公路的控制距离", .rules, false⟩
theorem rule_1546c9175fe3_14 (e : Evidence) :
    review check_1546c9175fe3_14 e = .met ↔ observed check_1546c9175fe3_14 e :=
  met_iff check_1546c9175fe3_14 e
example : tests check_1546c9175fe3_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十五条（节选）　依法属于审计机关审计监督对象的单位，应当按照规定向审计机关报告内部审计工作情况。
明示办理依据核对
-/
def check_403083af73ea_25 : Rule :=
  ⟨"依法属于审计机关审计监督对象的单位，应当", false, "按照规定", "向审计机关报告内部审计工作情况", .rules, false⟩
theorem rule_403083af73ea_25 (e : Evidence) :
    review check_403083af73ea_25 e = .met ↔ observed check_403083af73ea_25 e :=
  met_iff check_403083af73ea_25 e
example : tests check_403083af73ea_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十六条（节选）　承办单位对人大代表建议、批评和意见办理的答复函件应当按规定要求书写，
明示办理依据核对
-/
def check_ae8044a84025_16 : Rule :=
  ⟨"承办单位对人大代表建议、批评和意见办理的答复函件应当", false, "按规定要求", "书写", .rules, false⟩
theorem rule_ae8044a84025_16 (e : Evidence) :
    review check_ae8044a84025_16 e = .met ↔ observed check_ae8044a84025_16 e :=
  met_iff check_ae8044a84025_16 e
example : tests check_ae8044a84025_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十六条（节选）　地方金融组织应当按照规定向所在地人民银行分支机构报送金融综合统计信息。
明示办理依据核对
-/
def check_1397b993d278_16 : Rule :=
  ⟨"地方金融组织应当", false, "按照规定", "向所在地人民银行分支机构报送金融综合统计信息", .rules, false⟩
theorem rule_1397b993d278_16 (e : Evidence) :
    review check_1397b993d278_16 e = .met ↔ observed check_1397b993d278_16 e :=
  met_iff check_1397b993d278_16 e
example : tests check_1397b993d278_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第四十条（节选）　县级以上人民政府标准化主管部门应当依照法定职责，对团体标准、企业标准的制定和实施进行事中、事后监管，
明示办理依据核对
-/
def check_bf4738d333a2_40 : Rule :=
  ⟨"县级以上人民政府标准化主管部门应当", false, "依照法定职责", "对团体标准、企业标准的制定和实施进行事中、事后监管", .division, false⟩
theorem rule_bf4738d333a2_40 (e : Evidence) :
    review check_bf4738d333a2_40 e = .met ↔ observed check_bf4738d333a2_40 e :=
  met_iff check_bf4738d333a2_40 e
example : tests check_bf4738d333a2_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十三条（节选）　不具备独立登记条件的组织，可以按照规定向依法登记的志愿服务组织申请成为其团体会员。
可选办理依据核对
-/
def check_66b8747fe55b_13 : Rule :=
  ⟨"不具备独立登记条件的组织，可以", true, "按照规定", "向依法登记的志愿服务组织申请成为其团体会员", .rules, false⟩
theorem rule_66b8747fe55b_13 (e : Evidence) :
    review check_66b8747fe55b_13 e = .met ↔ observed check_66b8747fe55b_13 e :=
  met_iff check_66b8747fe55b_13 e
example : tests check_66b8747fe55b_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十七条（节选）　平台企业、平台用工合作企业应当按照规定对新就业形态劳动者开展职业技能培训。
明示办理依据核对
-/
def check_e09639a590d7_17 : Rule :=
  ⟨"平台企业、平台用工合作企业应当", false, "按照规定", "对新就业形态劳动者开展职业技能培训", .rules, false⟩
theorem rule_e09639a590d7_17 (e : Evidence) :
    review check_e09639a590d7_17 e = .met ↔ observed check_e09639a590d7_17 e :=
  met_iff check_e09639a590d7_17 e
example : tests check_e09639a590d7_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十六条（节选）　公共文化设施应当按照规定对未成年人实施免费或者优惠开放。
明示办理依据核对
-/
def check_c64f875be52e_26 : Rule :=
  ⟨"公共文化设施应当", false, "按照规定", "对未成年人实施免费或者优惠开放", .rules, false⟩
theorem rule_c64f875be52e_26 (e : Evidence) :
    review check_c64f875be52e_26 e = .met ↔ observed check_c64f875be52e_26 e :=
  met_iff check_c64f875be52e_26 e
example : tests check_c64f875be52e_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十三条（节选）　申请补办电动自行车号牌或者临时通行标识，应当按照规定缴纳工本费。
明示办理依据核对
-/
def check_8b0b2a698710_33 : Rule :=
  ⟨"申请补办电动自行车号牌或者临时通行标识，应当", false, "按照规定", "缴纳工本费", .rules, false⟩
theorem rule_8b0b2a698710_33 (e : Evidence) :
    review check_8b0b2a698710_33 e = .met ↔ observed check_8b0b2a698710_33 e :=
  met_iff check_8b0b2a698710_33 e
example : tests check_8b0b2a698710_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第六条（节选）　沿江县级以上人民政府应当按照规定采取资金支持或者政策扶持措施，
明示办理依据核对
-/
def check_a0207cd7bf41_6 : Rule :=
  ⟨"沿江县级以上人民政府应当", false, "按照规定", "采取资金支持或者政策扶持措施", .rules, false⟩
theorem rule_a0207cd7bf41_6 (e : Evidence) :
    review check_a0207cd7bf41_6 e = .met ↔ observed check_a0207cd7bf41_6 e :=
  met_iff check_a0207cd7bf41_6 e
example : tests check_a0207cd7bf41_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第十一条（节选）　港口、码头、装卸站、水上服务区等单位应当按照规定接收靠泊船舶的污染物。
明示办理依据核对
-/
def check_a0207cd7bf41_11 : Rule :=
  ⟨"港口、码头、装卸站、水上服务区等单位应当", false, "按照规定", "接收靠泊船舶的污染物", .rules, false⟩
theorem rule_a0207cd7bf41_11 (e : Evidence) :
    review check_a0207cd7bf41_11 e = .met ↔ observed check_a0207cd7bf41_11 e :=
  met_iff check_a0207cd7bf41_11 e
example : tests check_a0207cd7bf41_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第十九条（节选）　生产经营转基因食品应当按照规定显著标示。
明示办理依据核对
-/
def check_fc44524b33ec_19 : Rule :=
  ⟨"生产经营转基因食品应当", false, "按照规定", "显著标示", .rules, false⟩
theorem rule_fc44524b33ec_19 (e : Evidence) :
    review check_fc44524b33ec_19 e = .met ↔ observed check_fc44524b33ec_19 e :=
  met_iff check_fc44524b33ec_19 e
example : tests check_fc44524b33ec_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第三十条（节选）　县级以上人民政府环境保护、水行政、住房和城乡建设等部门或者江河、湖泊、水库的管理单位应当按照各自职责对集中式饮用水水源保护区进行巡查，
明示办理依据核对
-/
def check_18b619e11c8a_30 : Rule :=
  ⟨"县级以上人民政府环境保护、水行政、住房和城乡建设等部门或者江河、湖泊、水库的管理单位应当", false, "按照各自职责", "对集中式饮用水水源保护区进行巡查", .division, false⟩
theorem rule_18b619e11c8a_30 (e : Evidence) :
    review check_18b619e11c8a_30 e = .met ↔ observed check_18b619e11c8a_30 e :=
  met_iff check_18b619e11c8a_30 e
example : tests check_18b619e11c8a_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
