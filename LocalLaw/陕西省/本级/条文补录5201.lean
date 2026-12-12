import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十五条（节选）　外商投资需要办理投资项目核准、备案的，按照国家有关规定执行。
单类引用要求核对
-/
def check_614625c854e5_15 : Rule :=
  ⟨"外商投资需要办理投资项目核准、备案的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_614625c854e5_15 (e : Evidence) :
    review check_614625c854e5_15 e = .conforms ↔ aligned check_614625c854e5_15 e :=
  aligned_iff check_614625c854e5_15 e
example : tests check_614625c854e5_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第十八条（节选）　依法取得的国有土地使用权可以依照法律、法规的规定转让、出租、抵押。
两类引用要求核对
-/
def check_2b3f3302ce0d_18 : Rule :=
  ⟨"依法取得的国有土地使用权可以", "依照法律、法规的规定", .laws, (some .regulations), "转让、出租、抵押"⟩
theorem rule_2b3f3302ce0d_18 (e : Evidence) :
    review check_2b3f3302ce0d_18 e = .conforms ↔ aligned check_2b3f3302ce0d_18 e :=
  aligned_iff check_2b3f3302ce0d_18 e
example : tests check_2b3f3302ce0d_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第七条（节选）　村民住宅由个人建设，对特殊困难农户，有条件的村民委员会给予适当补助，各级人民政府及有关部门按照国家规定给予扶持。
单类引用要求核对
-/
def check_8cf4d2f42fa4_7 : Rule :=
  ⟨"村民住宅由个人建设，对特殊困难农户，有条件的村民委员会给予适当补助，各级人民政府及有关部门", "按照国家规定", .national, none, "给予扶持"⟩
theorem rule_8cf4d2f42fa4_7 (e : Evidence) :
    review check_8cf4d2f42fa4_7 e = .conforms ↔ aligned check_8cf4d2f42fa4_7 e :=
  aligned_iff check_8cf4d2f42fa4_7 e
example : tests check_8cf4d2f42fa4_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十八条（节选）　常务委员会立法、讨论决定重大事项、监督、任免等工作，本规则未作规定的，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_52d9ef2a5f71_58 : Rule :=
  ⟨"常务委员会立法、讨论决定重大事项、监督、任免等工作，本规则未作规定的，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_52d9ef2a5f71_58 (e : Evidence) :
    review check_52d9ef2a5f71_58 e = .conforms ↔ aligned check_52d9ef2a5f71_58 e :=
  aligned_iff check_52d9ef2a5f71_58 e
example : tests check_52d9ef2a5f71_58 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十七条（节选）　用人单位破产、终止或者解散的,应当依照法律、法规规定清偿所欠劳动者的工资。
两类引用要求核对
-/
def check_0abbfd823baa_27 : Rule :=
  ⟨"用人单位破产、终止或者解散的,应当", "依照法律、法规规定", .laws, (some .regulations), "清偿所欠劳动者的工资"⟩
theorem rule_0abbfd823baa_27 (e : Evidence) :
    review check_0abbfd823baa_27 e = .conforms ↔ aligned check_0abbfd823baa_27 e :=
  aligned_iff check_0abbfd823baa_27 e
example : tests check_0abbfd823baa_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第三十三条（节选）　创业投资机构向中小型高新技术企业投资的，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_5ca6a00e416d_33 : Rule :=
  ⟨"创业投资机构向中小型高新技术企业投资的，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_5ca6a00e416d_33 (e : Evidence) :
    review check_5ca6a00e416d_33 e = .conforms ↔ aligned check_5ca6a00e416d_33 e :=
  aligned_iff check_5ca6a00e416d_33 e
example : tests check_5ca6a00e416d_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第五十九条（节选）　养老服务机构按照国家和本省有关规定享受税收优惠和行政事业性收费减免政策。
两类引用要求核对
-/
def check_a2b3d4085241_59 : Rule :=
  ⟨"养老服务机构", "按照国家和本省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免政策"⟩
theorem rule_a2b3d4085241_59 (e : Evidence) :
    review check_a2b3d4085241_59 e = .conforms ↔ aligned check_a2b3d4085241_59 e :=
  aligned_iff check_a2b3d4085241_59 e
example : tests check_a2b3d4085241_59 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第十一条（节选）　出租汽车经营权招投标的程序，依照有关法律、法规的规定进行。
两类引用要求核对
-/
def check_10a1aa0ae19d_11 : Rule :=
  ⟨"出租汽车经营权招投标的程序，", "依照有关法律、法规的规定", .laws, (some .regulations), "进行"⟩
theorem rule_10a1aa0ae19d_11 (e : Evidence) :
    review check_10a1aa0ae19d_11 e = .conforms ↔ aligned check_10a1aa0ae19d_11 e :=
  aligned_iff check_10a1aa0ae19d_11 e
example : tests check_10a1aa0ae19d_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十九条（节选）　确因特殊情况需要更名的，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_d3e0ed22b841_39 : Rule :=
  ⟨"确因特殊情况需要更名的，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_d3e0ed22b841_39 (e : Evidence) :
    review check_d3e0ed22b841_39 e = .conforms ↔ aligned check_d3e0ed22b841_39 e :=
  aligned_iff check_d3e0ed22b841_39 e
example : tests check_d3e0ed22b841_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门对支持、协助反间谍工作有重大贡献的组织和个人，按照国家有关规定给予奖励。
单类引用要求核对
-/
def check_956a310048d6_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门对支持、协助反间谍工作有重大贡献的组织和个人，", "按照国家有关规定", .national, none, "给予奖励"⟩
theorem rule_956a310048d6_21 (e : Evidence) :
    review check_956a310048d6_21 e = .conforms ↔ aligned check_956a310048d6_21 e :=
  aligned_iff check_956a310048d6_21 e
example : tests check_956a310048d6_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第八条（节选）　两个以上制定机关联合制定的规范性文件，由牵头制定机关按照国家和本省有关规定负责报送备案。
两类引用要求核对
-/
def check_94ecc577ad9b_8 : Rule :=
  ⟨"两个以上制定机关联合制定的规范性文件，由牵头制定机关", "按照国家和本省有关规定", .national, (some .provincial), "负责报送备案"⟩
theorem rule_94ecc577ad9b_8 (e : Evidence) :
    review check_94ecc577ad9b_8 e = .conforms ↔ aligned check_94ecc577ad9b_8 e :=
  aligned_iff check_94ecc577ad9b_8 e
example : tests check_94ecc577ad9b_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门和国务院金融管理部门分支机构、派出机构应当按照国家有关规定协同开展互联网金融监督管理，加强信息共享、风险排查和处置等方面的协作配合，共同做好维护社会稳定工作。
单类引用要求核对
-/
def check_7c3dff007c0a_47 : Rule :=
  ⟨"县级以上人民政府及其有关部门和国务院金融管理部门分支机构、派出机构应当", "按照国家有关规定", .national, none, "协同开展互联网金融监督管理，加强信息共享、风险排查和处置等方面的协作配合，共同做好维护社会稳定工作"⟩
theorem rule_7c3dff007c0a_47 (e : Evidence) :
    review check_7c3dff007c0a_47 e = .conforms ↔ aligned check_7c3dff007c0a_47 e :=
  aligned_iff check_7c3dff007c0a_47 e
example : tests check_7c3dff007c0a_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十九条（节选）　社会保险经办机构按照国家规定，为参加基本养老保险的职工和城镇个体劳动者建立基本养老保险个人账户。
单类引用要求核对
-/
def check_2445d4f8a228_19 : Rule :=
  ⟨"社会保险经办机构", "按照国家规定", .national, none, "为参加基本养老保险的职工和城镇个体劳动者建立基本养老保险个人账户"⟩
theorem rule_2445d4f8a228_19 (e : Evidence) :
    review check_2445d4f8a228_19 e = .conforms ↔ aligned check_2445d4f8a228_19 e :=
  aligned_iff check_2445d4f8a228_19 e
example : tests check_2445d4f8a228_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第四十四条（节选）　在城镇规划区内，法律、法规规定由林业主管部门等管理的绿化工作，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_71781dd3b785_44 : Rule :=
  ⟨"在城镇规划区内，法律、法规规定由林业主管部门等管理的绿化工作，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_71781dd3b785_44 (e : Evidence) :
    review check_71781dd3b785_44 e = .conforms ↔ aligned check_71781dd3b785_44 e :=
  aligned_iff check_71781dd3b785_44 e
example : tests check_71781dd3b785_44 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十九条（节选）　见义勇为人员以及因见义勇为死亡或者致残人员子女中考、高考按照国家和本省相关规定执行。
两类引用要求核对
-/
def check_4ca281ff9f8d_19 : Rule :=
  ⟨"见义勇为人员以及因见义勇为死亡或者致残人员子女中考、高考", "按照国家和本省相关规定", .national, (some .provincial), "执行"⟩
theorem rule_4ca281ff9f8d_19 (e : Evidence) :
    review check_4ca281ff9f8d_19 e = .conforms ↔ aligned check_4ca281ff9f8d_19 e :=
  aligned_iff check_4ca281ff9f8d_19 e
example : tests check_4ca281ff9f8d_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十七条（节选）　宗教活动场所合并、分立、终止或者变更原登记事项的，应当由该场所的管理组织向原登记机关办理相应的变更登记手续，其财产按照国家有关规定处理。
单类引用要求核对
-/
def check_c35710361adb_17 : Rule :=
  ⟨"宗教活动场所合并、分立、终止或者变更原登记事项的，应当由该场所的管理组织向原登记机关办理相应的变更登记手续，其财产", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_c35710361adb_17 (e : Evidence) :
    review check_c35710361adb_17 e = .conforms ↔ aligned check_c35710361adb_17 e :=
  aligned_iff check_c35710361adb_17 e
example : tests check_c35710361adb_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十三条（节选）　确需拆迁的，按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_c35710361adb_33 : Rule :=
  ⟨"确需拆迁的，", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c35710361adb_33 (e : Evidence) :
    review check_c35710361adb_33 e = .conforms ↔ aligned check_c35710361adb_33 e :=
  aligned_iff check_c35710361adb_33 e
example : tests check_c35710361adb_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第四十条（节选）　信仰伊斯兰教的本省公民前往国外朝觐，由省伊斯兰教协会按照国家和本省有关规定具体负责组织实施。
两类引用要求核对
-/
def check_c35710361adb_40 : Rule :=
  ⟨"信仰伊斯兰教的本省公民前往国外朝觐，由省伊斯兰教协会", "按照国家和本省有关规定", .national, (some .provincial), "具体负责组织实施"⟩
theorem rule_c35710361adb_40 (e : Evidence) :
    review check_c35710361adb_40 e = .conforms ↔ aligned check_c35710361adb_40 e :=
  aligned_iff check_c35710361adb_40 e
example : tests check_c35710361adb_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第八条（节选）　县级以上人民政府、省政府有关部门对在义务教育工作中做出突出贡献的学校、教育工作者和其他社会组织、个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_d267e6151080_8 : Rule :=
  ⟨"县级以上人民政府、省政府有关部门对在义务教育工作中做出突出贡献的学校、教育工作者和其他社会组织、个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_d267e6151080_8 (e : Evidence) :
    review check_d267e6151080_8 e = .conforms ↔ aligned check_d267e6151080_8 e :=
  aligned_iff check_d267e6151080_8 e
example : tests check_d267e6151080_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第四十七条（节选）　农民专业合作社应当依照国家有关规定，向市场监督管理部门报送年度报告，并向社会公示。
单类引用要求核对
-/
def check_b9076149f48b_47 : Rule :=
  ⟨"农民专业合作社应当", "依照国家有关规定", .national, none, "向市场监督管理部门报送年度报告，并向社会公示"⟩
theorem rule_b9076149f48b_47 (e : Evidence) :
    review check_b9076149f48b_47 e = .conforms ↔ aligned check_b9076149f48b_47 e :=
  aligned_iff check_b9076149f48b_47 e
example : tests check_b9076149f48b_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五十条（节选）　对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，由县级以上人民政府按照国家和本省有关规定给予补偿。
两类引用要求核对
-/
def check_ea4629deffd2_50 : Rule :=
  ⟨"对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，由县级以上人民政府", "按照国家和本省有关规定", .national, (some .provincial), "给予补偿"⟩
theorem rule_ea4629deffd2_50 (e : Evidence) :
    review check_ea4629deffd2_50 e = .conforms ↔ aligned check_ea4629deffd2_50 e :=
  aligned_iff check_ea4629deffd2_50 e
example : tests check_ea4629deffd2_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第十二条（节选）　常务委员会根据法律规定，每年听取和审议本级人民政府关于环境状况和环境保护目标完成情况的报告。
单类引用要求核对
-/
def check_221747cf4789_12 : Rule :=
  ⟨"常务委员会", "根据法律规定", .laws, none, "每年听取和审议本级人民政府关于环境状况和环境保护目标完成情况的报告"⟩
theorem rule_221747cf4789_12 (e : Evidence) :
    review check_221747cf4789_12 e = .conforms ↔ aligned check_221747cf4789_12 e :=
  aligned_iff check_221747cf4789_12 e
example : tests check_221747cf4789_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十二条（节选）　县级以上自然资源、农业农村行政主管部门应当按照国家和本省有关规定，通过合理确定宅基地规模和规划布局、用地指标专项管理等方式，保障本行政区域农村村民宅基地需求。
两类引用要求核对
-/
def check_1882bff3fd14_52 : Rule :=
  ⟨"县级以上自然资源、农业农村行政主管部门应当", "按照国家和本省有关规定", .national, (some .provincial), "通过合理确定宅基地规模和规划布局、用地指标专项管理等方式，保障本行政区域农村村民宅基地需求"⟩
theorem rule_1882bff3fd14_52 (e : Evidence) :
    review check_1882bff3fd14_52 e = .conforms ↔ aligned check_1882bff3fd14_52 e :=
  aligned_iff check_1882bff3fd14_52 e
example : tests check_1882bff3fd14_52 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第六条（节选）　工会依照法律规定通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督。
单类引用要求核对
-/
def check_1e5dcf0eaa52_6 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督"⟩
theorem rule_1e5dcf0eaa52_6 (e : Evidence) :
    review check_1e5dcf0eaa52_6 e = .conforms ↔ aligned check_1e5dcf0eaa52_6 e :=
  aligned_iff check_1e5dcf0eaa52_6 e
example : tests check_1e5dcf0eaa52_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十八条（节选）　工会按照国家规定对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督。
单类引用要求核对
-/
def check_1e5dcf0eaa52_28 : Rule :=
  ⟨"工会", "按照国家规定", .national, none, "对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督"⟩
theorem rule_1e5dcf0eaa52_28 (e : Evidence) :
    review check_1e5dcf0eaa52_28 e = .conforms ↔ aligned check_1e5dcf0eaa52_28 e :=
  aligned_iff check_1e5dcf0eaa52_28 e
example : tests check_1e5dcf0eaa52_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十三条（节选）　工会与有关部门按照国家有关规定，共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作。
单类引用要求核对
-/
def check_1e5dcf0eaa52_33 : Rule :=
  ⟨"工会与有关部门", "按照国家有关规定", .national, none, "共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作"⟩
theorem rule_1e5dcf0eaa52_33 (e : Evidence) :
    review check_1e5dcf0eaa52_33 e = .conforms ↔ aligned check_1e5dcf0eaa52_33 e :=
  aligned_iff check_1e5dcf0eaa52_33 e
example : tests check_1e5dcf0eaa52_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十六条（节选）　工会相关设施和活动场所的使用和管理应当坚持公益性、服务性原则，可以按照国家和本省有关规定实行社会化、市场化运作，更好服务职工群众。
两类引用要求核对
-/
def check_1e5dcf0eaa52_46 : Rule :=
  ⟨"工会相关设施和活动场所的使用和管理应当坚持公益性、服务性原则，可以", "按照国家和本省有关规定", .national, (some .provincial), "实行社会化、市场化运作，更好服务职工群众"⟩
theorem rule_1e5dcf0eaa52_46 (e : Evidence) :
    review check_1e5dcf0eaa52_46 e = .conforms ↔ aligned check_1e5dcf0eaa52_46 e :=
  aligned_iff check_1e5dcf0eaa52_46 e
example : tests check_1e5dcf0eaa52_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十八条（节选）　县级以上总工会、产业工会及其所属事业单位的在职职工、离休、退休人员的社会保险和其他待遇，按照国家和本省的有关规定执行。
两类引用要求核对
-/
def check_1e5dcf0eaa52_48 : Rule :=
  ⟨"县级以上总工会、产业工会及其所属事业单位的在职职工、离休、退休人员的社会保险和其他待遇，", "按照国家和本省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_1e5dcf0eaa52_48 (e : Evidence) :
    review check_1e5dcf0eaa52_48 e = .conforms ↔ aligned check_1e5dcf0eaa52_48 e :=
  aligned_iff check_1e5dcf0eaa52_48 e
example : tests check_1e5dcf0eaa52_48 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第五条（节选）　学校和其他教育机构根据国家规定，自主进行教师管理工作。
单类引用要求核对
-/
def check_e0bc554e1d1d_5 : Rule :=
  ⟨"学校和其他教育机构", "根据国家规定", .national, none, "自主进行教师管理工作"⟩
theorem rule_e0bc554e1d1d_5 (e : Evidence) :
    review check_e0bc554e1d1d_5 e = .conforms ↔ aligned check_e0bc554e1d1d_5 e :=
  aligned_iff check_e0bc554e1d1d_5 e
example : tests check_e0bc554e1d1d_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第二十五条（节选）　做出突出贡献的各级各类教师，依照国家规定享受政府特殊津贴。
单类引用要求核对
-/
def check_e0bc554e1d1d_25 : Rule :=
  ⟨"做出突出贡献的各级各类教师，", "依照国家规定", .national, none, "享受政府特殊津贴"⟩
theorem rule_e0bc554e1d1d_25 (e : Evidence) :
    review check_e0bc554e1d1d_25 e = .conforms ↔ aligned check_e0bc554e1d1d_25 e :=
  aligned_iff check_e0bc554e1d1d_25 e
example : tests check_e0bc554e1d1d_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三十七条（节选）　残疾人及其所在单位按照国家有关规定参加社会保险。
单类引用要求核对
-/
def check_bed25dc007e5_37 : Rule :=
  ⟨"残疾人及其所在单位", "按照国家有关规定", .national, none, "参加社会保险"⟩
theorem rule_bed25dc007e5_37 (e : Evidence) :
    review check_bed25dc007e5_37 e = .conforms ↔ aligned check_bed25dc007e5_37 e :=
  aligned_iff check_bed25dc007e5_37 e
example : tests check_bed25dc007e5_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十二条（节选）　县级以上人民政府或者省红十字会根据国家和本省有关规定，对为红十字事业做出突出贡献的组织和个人给予表彰、奖励。
两类引用要求核对
-/
def check_16098ed68b90_12 : Rule :=
  ⟨"县级以上人民政府或者省红十字会", "根据国家和本省有关规定", .national, (some .provincial), "对为红十字事业做出突出贡献的组织和个人给予表彰、奖励"⟩
theorem rule_16098ed68b90_12 (e : Evidence) :
    review check_16098ed68b90_12 e = .conforms ↔ aligned check_16098ed68b90_12 e :=
  aligned_iff check_16098ed68b90_12 e
example : tests check_16098ed68b90_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十四条（节选）　县级以上人民政府统计机构依照国家有关规定定期发布本行政区域内的国民经济和社会发展情况的统计公报。
单类引用要求核对
-/
def check_6130e969ab9d_14 : Rule :=
  ⟨"县级以上人民政府统计机构", "依照国家有关规定", .national, none, "定期发布本行政区域内的国民经济和社会发展情况的统计公报"⟩
theorem rule_6130e969ab9d_14 (e : Evidence) :
    review check_6130e969ab9d_14 e = .conforms ↔ aligned check_6130e969ab9d_14 e :=
  aligned_iff check_6130e969ab9d_14 e
example : tests check_6130e969ab9d_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三十条（节选）　对符合条件的获奖单位按照国家和本省相关规定给予奖励，对符合条件的获奖人员在升学、职业技能等级晋升、公开招聘和职称晋升等方面给予激励或者倾斜。
两类引用要求核对
-/
def check_732fcf0854bd_30 : Rule :=
  ⟨"对符合条件的获奖单位", "按照国家和本省相关规定", .national, (some .provincial), "给予奖励，对符合条件的获奖人员在升学、职业技能等级晋升、公开招聘和职称晋升等方面给予激励或者倾斜"⟩
theorem rule_732fcf0854bd_30 (e : Evidence) :
    review check_732fcf0854bd_30 e = .conforms ↔ aligned check_732fcf0854bd_30 e :=
  aligned_iff check_732fcf0854bd_30 e
example : tests check_732fcf0854bd_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第六条（节选）　对在野生动物保护、科学研究等方面成绩显著的组织和个人，按照国家和本省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_0c9f6a7a60d7_6 : Rule :=
  ⟨"对在野生动物保护、科学研究等方面成绩显著的组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_0c9f6a7a60d7_6 (e : Evidence) :
    review check_0c9f6a7a60d7_6 e = .conforms ↔ aligned check_0c9f6a7a60d7_6 e :=
  aligned_iff check_0c9f6a7a60d7_6 e
example : tests check_0c9f6a7a60d7_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十九条（节选）　在河道管理范围内培修加固堤防，进行河道整治等防洪工程占用的土地、工程管理用地，依照国家规定免缴土地使用税。
单类引用要求核对
-/
def check_0fe6b905fee2_39 : Rule :=
  ⟨"在河道管理范围内培修加固堤防，进行河道整治等防洪工程占用的土地、工程管理用地，", "依照国家规定", .national, none, "免缴土地使用税"⟩
theorem rule_0fe6b905fee2_39 (e : Evidence) :
    review check_0fe6b905fee2_39 e = .conforms ↔ aligned check_0fe6b905fee2_39 e :=
  aligned_iff check_0fe6b905fee2_39 e
example : tests check_0fe6b905fee2_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第六条（节选）　在建筑市场管理中做出显著成绩的单位和个人，按照国家有关规定，由县级以上人民政府或者省住房和城乡建设主管部门予以表彰、奖励。
单类引用要求核对
-/
def check_7e62a9b07b49_6 : Rule :=
  ⟨"在建筑市场管理中做出显著成绩的单位和个人，", "按照国家有关规定", .national, none, "由县级以上人民政府或者省住房和城乡建设主管部门予以表彰、奖励"⟩
theorem rule_7e62a9b07b49_6 (e : Evidence) :
    review check_7e62a9b07b49_6 e = .conforms ↔ aligned check_7e62a9b07b49_6 e :=
  aligned_iff check_7e62a9b07b49_6 e
example : tests check_7e62a9b07b49_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第八条（节选）　司法行政部门对在社会主义法治建设中做出突出贡献的律师、律师事务所，按照国家和本省有关规定予以表彰。
两类引用要求核对
-/
def check_90dd1051502b_8 : Rule :=
  ⟨"司法行政部门对在社会主义法治建设中做出突出贡献的律师、律师事务所，", "按照国家和本省有关规定", .national, (some .provincial), "予以表彰"⟩
theorem rule_90dd1051502b_8 (e : Evidence) :
    review check_90dd1051502b_8 e = .conforms ↔ aligned check_90dd1051502b_8 e :=
  aligned_iff check_90dd1051502b_8 e
example : tests check_90dd1051502b_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第十六条（节选）　律师、律师事务所在律师法律服务欠缺的地区设立律师事务所、分所的，按照国家和本省有关规定可以放宽设立条件。
两类引用要求核对
-/
def check_90dd1051502b_16 : Rule :=
  ⟨"律师、律师事务所在律师法律服务欠缺的地区设立律师事务所、分所的，", "按照国家和本省有关规定", .national, (some .provincial), "可以放宽设立条件"⟩
theorem rule_90dd1051502b_16 (e : Evidence) :
    review check_90dd1051502b_16 e = .conforms ↔ aligned check_90dd1051502b_16 e :=
  aligned_iff check_90dd1051502b_16 e
example : tests check_90dd1051502b_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十六条（节选）　香港特别行政区、澳门特别行政区的律师事务所按照国家和本省有关规定可以与本省律师事务所合伙联营。
两类引用要求核对
-/
def check_90dd1051502b_26 : Rule :=
  ⟨"香港特别行政区、澳门特别行政区的律师事务所", "按照国家和本省有关规定", .national, (some .provincial), "可以与本省律师事务所合伙联营"⟩
theorem rule_90dd1051502b_26 (e : Evidence) :
    review check_90dd1051502b_26 e = .conforms ↔ aligned check_90dd1051502b_26 e :=
  aligned_iff check_90dd1051502b_26 e
example : tests check_90dd1051502b_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十九条（节选）　公职律师、公司律师在本省范围内从事法律服务活动，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_90dd1051502b_59 : Rule :=
  ⟨"公职律师、公司律师在本省范围内从事法律服务活动，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_90dd1051502b_59 (e : Evidence) :
    review check_90dd1051502b_59 e = .conforms ↔ aligned check_90dd1051502b_59 e :=
  aligned_iff check_90dd1051502b_59 e
example : tests check_90dd1051502b_59 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十条（节选）　宾馆饭店用水、用电和用气价格按照国家有关规定执行与一般工业企业同等价格政策。
单类引用要求核对
-/
def check_115f71d614de_50 : Rule :=
  ⟨"宾馆饭店用水、用电和用气价格", "按照国家有关规定", .national, none, "执行与一般工业企业同等价格政策"⟩
theorem rule_115f71d614de_50 (e : Evidence) :
    review check_115f71d614de_50 e = .conforms ↔ aligned check_115f71d614de_50 e :=
  aligned_iff check_115f71d614de_50 e
example : tests check_115f71d614de_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第二十五条（节选）　二十五度以上的坡耕地应当按照国家有关规定逐步退耕，植树种草。
单类引用要求核对
-/
def check_d5a3e04a9e1a_25 : Rule :=
  ⟨"二十五度以上的坡耕地应当", "按照国家有关规定", .national, none, "逐步退耕，植树种草"⟩
theorem rule_d5a3e04a9e1a_25 (e : Evidence) :
    review check_d5a3e04a9e1a_25 e = .conforms ↔ aligned check_d5a3e04a9e1a_25 e :=
  aligned_iff check_d5a3e04a9e1a_25 e
example : tests check_d5a3e04a9e1a_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三十一条（节选）　在符合公益林生态区位保护要求和不影响公益林生态功能的前提下，经科学论证，可以按照国家有关规定合理利用公益林林地资源和森林景观资源，适度开展林下经济、森林旅游等。
单类引用要求核对
-/
def check_d5a3e04a9e1a_31 : Rule :=
  ⟨"在符合公益林生态区位保护要求和不影响公益林生态功能的前提下，经科学论证，可以", "按照国家有关规定", .national, none, "合理利用公益林林地资源和森林景观资源，适度开展林下经济、森林旅游等"⟩
theorem rule_d5a3e04a9e1a_31 (e : Evidence) :
    review check_d5a3e04a9e1a_31 e = .conforms ↔ aligned check_d5a3e04a9e1a_31 e :=
  aligned_iff check_d5a3e04a9e1a_31 e
example : tests check_d5a3e04a9e1a_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第四十条（节选）　民兵、预备役训练补助费的经费保障、发放标准和使用管理，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_44d0d7093bf8_40 : Rule :=
  ⟨"民兵、预备役训练补助费的经费保障、发放标准和使用管理，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_44d0d7093bf8_40 (e : Evidence) :
    review check_44d0d7093bf8_40 e = .conforms ↔ aligned check_44d0d7093bf8_40 e :=
  aligned_iff check_44d0d7093bf8_40 e
example : tests check_44d0d7093bf8_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第十条（节选）　县级以上人民政府按照国家和本省有关规定，对在法律援助工作中做出突出贡献的组织和个人给予表彰、奖励。
两类引用要求核对
-/
def check_2567c2f6331b_10 : Rule :=
  ⟨"县级以上人民政府", "按照国家和本省有关规定", .national, (some .provincial), "对在法律援助工作中做出突出贡献的组织和个人给予表彰、奖励"⟩
theorem rule_2567c2f6331b_10 (e : Evidence) :
    review check_2567c2f6331b_10 e = .conforms ↔ aligned check_2567c2f6331b_10 e :=
  aligned_iff check_2567c2f6331b_10 e
example : tests check_2567c2f6331b_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第十九条（节选）　在本省行政区域内采用航空摄影与遥感技术实施测绘的，按照国家有关规定执行。
单类引用要求核对
-/
def check_e5abfe534a05_19 : Rule :=
  ⟨"在本省行政区域内采用航空摄影与遥感技术实施测绘的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e5abfe534a05_19 (e : Evidence) :
    review check_e5abfe534a05_19 e = .conforms ↔ aligned check_e5abfe534a05_19 e :=
  aligned_iff check_e5abfe534a05_19 e
example : tests check_e5abfe534a05_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第九十三条（节选）　房屋灭失的，结余维修资金应返还给缴存主体，缴存主体灭失的依照有关法律规定处理。
单类引用要求核对
-/
def check_8fbd45f5ed53_93 : Rule :=
  ⟨"房屋灭失的，结余维修资金应返还给缴存主体，缴存主体灭失的", "依照有关法律规定", .laws, none, "处理"⟩
theorem rule_8fbd45f5ed53_93 (e : Evidence) :
    review check_8fbd45f5ed53_93 e = .conforms ↔ aligned check_8fbd45f5ed53_93 e :=
  aligned_iff check_8fbd45f5ed53_93 e
example : tests check_8fbd45f5ed53_93 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第十条（节选）　申请单位应当按照国家有关规定由特种设备鉴定评审机构对其进行相应的鉴定评审。
单类引用要求核对
-/
def check_0d63188a0bfd_10 : Rule :=
  ⟨"申请单位应当", "按照国家有关规定", .national, none, "由特种设备鉴定评审机构对其进行相应的鉴定评审"⟩
theorem rule_0d63188a0bfd_10 (e : Evidence) :
    review check_0d63188a0bfd_10 e = .conforms ↔ aligned check_0d63188a0bfd_10 e :=
  aligned_iff check_0d63188a0bfd_10 e
example : tests check_0d63188a0bfd_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第十五条（节选）　特种设备销售单位应当销售取得相应许可单位制造的特种设备，建立进货检查验收和销售台账制度，验明产品质量证明及其他按照国家规定应当提供的文件。
单类引用要求核对
-/
def check_0d63188a0bfd_15 : Rule :=
  ⟨"特种设备销售单位应当销售取得相应许可单位制造的特种设备，建立进货检查验收和销售台账制度，验明产品质量证明及其他", "按照国家规定", .national, none, "应当提供的文件"⟩
theorem rule_0d63188a0bfd_15 (e : Evidence) :
    review check_0d63188a0bfd_15 e = .conforms ↔ aligned check_0d63188a0bfd_15 e :=
  aligned_iff check_0d63188a0bfd_15 e
example : tests check_0d63188a0bfd_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十一条（节选）　畜禽定点屠宰厂（场）建成后，由设区的市畜牧兽医主管部门按照国家有关规定，对厂房、设施设备、工艺、人员等具体要求进行核查。
单类引用要求核对
-/
def check_68a00af2e0b4_11 : Rule :=
  ⟨"畜禽定点屠宰厂（场）建成后，由设区的市畜牧兽医主管部门", "按照国家有关规定", .national, none, "对厂房、设施设备、工艺、人员等具体要求进行核查"⟩
theorem rule_68a00af2e0b4_11 (e : Evidence) :
    review check_68a00af2e0b4_11 e = .conforms ↔ aligned check_68a00af2e0b4_11 e :=
  aligned_iff check_68a00af2e0b4_11 e
example : tests check_68a00af2e0b4_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第十八条（节选）　公共信用信息目录由省社会信用体系建设主管部门会同其他有关部门和单位按照国家规定统一编制，经省人民政府批准后公布实施。
单类引用要求核对
-/
def check_4f2315f8572f_18 : Rule :=
  ⟨"公共信用信息目录由省社会信用体系建设主管部门会同其他有关部门和单位", "按照国家规定", .national, none, "统一编制，经省人民政府批准后公布实施"⟩
theorem rule_4f2315f8572f_18 (e : Evidence) :
    review check_4f2315f8572f_18 e = .conforms ↔ aligned check_4f2315f8572f_18 e :=
  aligned_iff check_4f2315f8572f_18 e
example : tests check_4f2315f8572f_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十条（节选）　科普工作者按照国家有关规定参加相应系列的专业技术职称评定时，其科普工作实绩、科普著作、论文或者直接参与指导的科普竞赛成绩和获得市级以上的科普奖励，应当作为晋升专业技术职称的依据。
单类引用要求核对
-/
def check_e3264b2340ff_20 : Rule :=
  ⟨"科普工作者", "按照国家有关规定", .national, none, "参加相应系列的专业技术职称评定时，其科普工作实绩、科普著作、论文或者直接参与指导的科普竞赛成绩和获得市级以上的科普奖励，应当作为晋升专业技术职称的依据"⟩
theorem rule_e3264b2340ff_20 (e : Evidence) :
    review check_e3264b2340ff_20 e = .conforms ↔ aligned check_e3264b2340ff_20 e :=
  aligned_iff check_e3264b2340ff_20 e
example : tests check_e3264b2340ff_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第十五条（节选）　本省按照国家有关规定推行职务科技成果所有权、长期使用权和收益权改革，深化职务科技成果单列管理机制。
单类引用要求核对
-/
def check_44af9bd304ee_15 : Rule :=
  ⟨"本省", "按照国家有关规定", .national, none, "推行职务科技成果所有权、长期使用权和收益权改革，深化职务科技成果单列管理机制"⟩
theorem rule_44af9bd304ee_15 (e : Evidence) :
    review check_44af9bd304ee_15 e = .conforms ↔ aligned check_44af9bd304ee_15 e :=
  aligned_iff check_44af9bd304ee_15 e
example : tests check_44af9bd304ee_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第三十四条（节选）　承担财政资金投入的重大科技创新项目的科学技术研究开发机构、高等学校、国有企业，可以按照国家有关规定提取间接费用用于绩效支出。
单类引用要求核对
-/
def check_44af9bd304ee_34 : Rule :=
  ⟨"承担财政资金投入的重大科技创新项目的科学技术研究开发机构、高等学校、国有企业，可以", "按照国家有关规定", .national, none, "提取间接费用用于绩效支出"⟩
theorem rule_44af9bd304ee_34 (e : Evidence) :
    review check_44af9bd304ee_34 e = .conforms ↔ aligned check_44af9bd304ee_34 e :=
  aligned_iff check_44af9bd304ee_34 e
example : tests check_44af9bd304ee_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第二条（节选）　对实行垂直领导的行政执法机关的行政执法监督以及行政复议、政府督查、审计监督、统计监督等，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_7a14496b584e_2 : Rule :=
  ⟨"对实行垂直领导的行政执法机关的行政执法监督以及行政复议、政府督查、审计监督、统计监督等，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_7a14496b584e_2 (e : Evidence) :
    review check_7a14496b584e_2 e = .conforms ↔ aligned check_7a14496b584e_2 e :=
  aligned_iff check_7a14496b584e_2 e
example : tests check_7a14496b584e_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第三十一条（节选）　对工作中表现突出、有显著成绩或者作出突出贡献的辅警，按照国家和本省有关规定给予奖励。
两类引用要求核对
-/
def check_e4fbd3fe73ca_31 : Rule :=
  ⟨"对工作中表现突出、有显著成绩或者作出突出贡献的辅警，", "按照国家和本省有关规定", .national, (some .provincial), "给予奖励"⟩
theorem rule_e4fbd3fe73ca_31 (e : Evidence) :
    review check_e4fbd3fe73ca_31 e = .conforms ↔ aligned check_e4fbd3fe73ca_31 e :=
  aligned_iff check_e4fbd3fe73ca_31 e
example : tests check_e4fbd3fe73ca_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第五条（节选）　国家法定计量单位的名称、符号按照国家有关规定执行。
单类引用要求核对
-/
def check_8f2b8b2069c3_5 : Rule :=
  ⟨"国家法定计量单位的名称、符号", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_8f2b8b2069c3_5 (e : Evidence) :
    review check_8f2b8b2069c3_5 e = .conforms ↔ aligned check_8f2b8b2069c3_5 e :=
  aligned_iff check_8f2b8b2069c3_5 e
example : tests check_8f2b8b2069c3_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第七条（节选）　进出口商品，出版古籍和文艺作品及其他需要使用非法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_8f2b8b2069c3_7 : Rule :=
  ⟨"进出口商品，出版古籍和文艺作品及其他需要使用非法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_8f2b8b2069c3_7 (e : Evidence) :
    review check_8f2b8b2069c3_7 e = .conforms ↔ aligned check_8f2b8b2069c3_7 e :=
  aligned_iff check_8f2b8b2069c3_7 e
example : tests check_8f2b8b2069c3_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十二条（节选）　经认定的高新技术企业，按照国家有关规定享受企业所得税优惠政策。
单类引用要求核对
-/
def check_28b65dc24aef_22 : Rule :=
  ⟨"经认定的高新技术企业，", "按照国家有关规定", .national, none, "享受企业所得税优惠政策"⟩
theorem rule_28b65dc24aef_22 (e : Evidence) :
    review check_28b65dc24aef_22 e = .conforms ↔ aligned check_28b65dc24aef_22 e :=
  aligned_iff check_28b65dc24aef_22 e
example : tests check_28b65dc24aef_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
