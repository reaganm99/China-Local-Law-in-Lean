import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十八条（节选）　法制委员会审议设区的市、自治州的人民代表大会常务委员会提请省人民代表大会常务委员会批准的地方性法规案，向省人民代表大会常务委员会提出审议意见的报告。
明示公共机构与工作事项核对
-/
def check_3f7a809d3a08_18 : Rule :=
  ⟨"法制委员会", "审议设区的市、自治州的人民代表大会常务委员会提请省人民代表大会常务委员会批准的地方性法规案，向省人民代表大会常务委员会提出审议意见的报告", .responsible⟩
theorem rule_3f7a809d3a08_18 (e : Evidence) :
    review check_3f7a809d3a08_18 e = finding check_3f7a809d3a08_18.role true ↔ e.sameCase = true ∧
    e.identity check_3f7a809d3a08_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f7a809d3a08_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f7a809d3a08_18.office check_3f7a809d3a08_18.remit = .yes :=
  seen_iff check_3f7a809d3a08_18 e
example : tests check_3f7a809d3a08_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第四十二条（节选）　常务委员会决定任命的国家工作人员，在依照法定程序产生后，公开进行宪法宣誓。
明示公共机构与工作事项核对
-/
def check_f38deb8c9401_42 : Rule :=
  ⟨"常务委员会", "决定任命的国家工作人员，在依照法定程序产生后，公开进行宪法宣誓", .responsible⟩
theorem rule_f38deb8c9401_42 (e : Evidence) :
    review check_f38deb8c9401_42 e = finding check_f38deb8c9401_42.role true ↔ e.sameCase = true ∧
    e.identity check_f38deb8c9401_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f38deb8c9401_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f38deb8c9401_42.office check_f38deb8c9401_42.remit = .yes :=
  seen_iff check_f38deb8c9401_42 e
example : tests check_f38deb8c9401_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第五条（节选）　县级以上人民政府建立促进科技成果转化议事协调机制，研究、协调科技成果转化工作中的重大事项，制定并督促落实科技成果转化工作目标和措施。
明示公共机构与工作事项核对
-/
def check_4624ad00a18e_5 : Rule :=
  ⟨"县级以上人民政府", "建立促进科技成果转化议事协调机制，研究、协调科技成果转化工作中的重大事项，制定并督促落实科技成果转化工作目标和措施", .responsible⟩
theorem rule_4624ad00a18e_5 (e : Evidence) :
    review check_4624ad00a18e_5 e = finding check_4624ad00a18e_5.role true ↔ e.sameCase = true ∧
    e.identity check_4624ad00a18e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4624ad00a18e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4624ad00a18e_5.office check_4624ad00a18e_5.remit = .yes :=
  seen_iff check_4624ad00a18e_5 e
example : tests check_4624ad00a18e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第五条（节选）　县级以上人民政府劳动保障主管部门按照分级管理体制负责劳动合同制度实施的监督管理工作。
明示公共机构与工作事项核对
-/
def check_3d8c3a79e706_5 : Rule :=
  ⟨"县级以上人民政府劳动保障主管部门", "按照分级管理体制负责劳动合同制度实施的监督管理工作", .responsible⟩
theorem rule_3d8c3a79e706_5 (e : Evidence) :
    review check_3d8c3a79e706_5 e = finding check_3d8c3a79e706_5.role true ↔ e.sameCase = true ∧
    e.identity check_3d8c3a79e706_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d8c3a79e706_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d8c3a79e706_5.office check_3d8c3a79e706_5.remit = .yes :=
  seen_iff check_3d8c3a79e706_5 e
example : tests check_3d8c3a79e706_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第五条（节选）　省、设区的市、自治州人大常委会指导本行政区域内不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_b609e7393bec_5 : Rule :=
  ⟨"省、设区的市、自治州人大常委会", "指导本行政区域内不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表的选举工作", .responsible⟩
theorem rule_b609e7393bec_5 (e : Evidence) :
    review check_b609e7393bec_5 e = finding check_b609e7393bec_5.role true ↔ e.sameCase = true ∧
    e.identity check_b609e7393bec_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b609e7393bec_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b609e7393bec_5.office check_b609e7393bec_5.remit = .yes :=
  seen_iff check_b609e7393bec_5 e
example : tests check_b609e7393bec_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四十四条（节选）　县级的人民代表大会常务委员会或者乡级的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_b609e7393bec_44 : Rule :=
  ⟨"县级的人民代表大会常务委员会或者乡级的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_b609e7393bec_44 (e : Evidence) :
    review check_b609e7393bec_44 e = finding check_b609e7393bec_44.role true ↔ e.sameCase = true ∧
    e.identity check_b609e7393bec_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b609e7393bec_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b609e7393bec_44.office check_b609e7393bec_44.remit = .yes :=
  seen_iff check_b609e7393bec_44 e
example : tests check_b609e7393bec_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十一条（节选）　县级以上地方人民政府国土资源主管部门会同同级建设、水利、交通、气象等部门，结合地质环境状况组织开展本行政区域的地质灾害调查。
明示公共机构与工作事项核对
-/
def check_2d8205710ad5_11 : Rule :=
  ⟨"县级以上地方人民政府国土资源主管部门", "会同同级建设、水利、交通、气象等部门，结合地质环境状况组织开展本行政区域的地质灾害调查", .responsible⟩
theorem rule_2d8205710ad5_11 (e : Evidence) :
    review check_2d8205710ad5_11 e = finding check_2d8205710ad5_11.role true ↔ e.sameCase = true ∧
    e.identity check_2d8205710ad5_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d8205710ad5_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d8205710ad5_11.office check_2d8205710ad5_11.remit = .yes :=
  seen_iff check_2d8205710ad5_11 e
example : tests check_2d8205710ad5_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三十六条（节选）　县级以上人民政府自然资源主管部门依法管理水文地质、工程地质、环境地质勘查和评价工作，监测、监督防治地下水过量开采和污染，指导地下水动态监测、评价和预报。
明示公共机构与工作事项核对
-/
def check_38d11e89674b_36 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "依法管理水文地质、工程地质、环境地质勘查和评价工作，监测、监督防治地下水过量开采和污染，指导地下水动态监测、评价和预报", .responsible⟩
theorem rule_38d11e89674b_36 (e : Evidence) :
    review check_38d11e89674b_36 e = finding check_38d11e89674b_36.role true ↔ e.sameCase = true ∧
    e.identity check_38d11e89674b_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_38d11e89674b_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_38d11e89674b_36.office check_38d11e89674b_36.remit = .yes :=
  seen_iff check_38d11e89674b_36 e
example : tests check_38d11e89674b_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四条（节选）　常务委员会按照民主集中制的原则，依照法定权限和程序，集体行使监督职权。
明示公共机构与工作事项核对
-/
def check_8c311be551e7_4 : Rule :=
  ⟨"常务委员会", "按照民主集中制的原则，依照法定权限和程序，集体行使监督职权", .responsible⟩
theorem rule_8c311be551e7_4 (e : Evidence) :
    review check_8c311be551e7_4 e = finding check_8c311be551e7_4.role true ↔ e.sameCase = true ∧
    e.identity check_8c311be551e7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c311be551e7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c311be551e7_4.office check_8c311be551e7_4.remit = .yes :=
  seen_iff check_8c311be551e7_4 e
example : tests check_8c311be551e7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六条（节选）　常务委员会行使监督职权的情况，向本级人民代表大会报告，接受监督并向社会公开。
明示公共机构与工作事项核对
-/
def check_8c311be551e7_6 : Rule :=
  ⟨"常务委员会", "行使监督职权的情况，向本级人民代表大会报告，接受监督并向社会公开", .responsible⟩
theorem rule_8c311be551e7_6 (e : Evidence) :
    review check_8c311be551e7_6 e = finding check_8c311be551e7_6.role true ↔ e.sameCase = true ∧
    e.identity check_8c311be551e7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c311be551e7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c311be551e7_6.office check_8c311be551e7_6.remit = .yes :=
  seen_iff check_8c311be551e7_6 e
example : tests check_8c311be551e7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第四十三条（节选）　县级以上人民政府按照国家和省有关规定鼓励和引导金融机构为林木种子生产经营者提供信贷支持，鼓励和引导担保机构为林木种子生产经营者提供融资担保，鼓励和支持保险机构开展林木种子生产保险，支持林木种业发展。
明示公共机构与工作事项核对
-/
def check_5ef15016643f_43 : Rule :=
  ⟨"县级以上人民政府", "按照国家和省有关规定鼓励和引导金融机构为林木种子生产经营者提供信贷支持，鼓励和引导担保机构为林木种子生产经营者提供融资担保，鼓励和支持保险机构开展林木种子生产保险，支持林木种业发展", .responsible⟩
theorem rule_5ef15016643f_43 (e : Evidence) :
    review check_5ef15016643f_43 e = finding check_5ef15016643f_43.role true ↔ e.sameCase = true ∧
    e.identity check_5ef15016643f_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ef15016643f_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ef15016643f_43.office check_5ef15016643f_43.remit = .yes :=
  seen_iff check_5ef15016643f_43 e
example : tests check_5ef15016643f_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第六条（节选）　机场管理机构依法对机场的安全和运营、机场内公共秩序和场容环境等实施管理。
明示公共机构与工作事项核对
-/
def check_91b31d7a41ce_6 : Rule :=
  ⟨"机场管理机构", "依法对机场的安全和运营、机场内公共秩序和场容环境等实施管理", .responsible⟩
theorem rule_91b31d7a41ce_6 (e : Evidence) :
    review check_91b31d7a41ce_6 e = finding check_91b31d7a41ce_6.role true ↔ e.sameCase = true ∧
    e.identity check_91b31d7a41ce_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_91b31d7a41ce_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_91b31d7a41ce_6.office check_91b31d7a41ce_6.remit = .yes :=
  seen_iff check_91b31d7a41ce_6 e
example : tests check_91b31d7a41ce_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十四条（节选）　市场监管等部门按照职责权限，预防和制止市场经济活动中的垄断、不正当竞争行为，对滥用行政权力排除、限制竞争的行为依法处理，为民营经济组织提供良好的市场环境。
明示公共机构与工作事项核对
-/
def check_18a634f3a76b_14 : Rule :=
  ⟨"市场监管等部门", "按照职责权限，预防和制止市场经济活动中的垄断、不正当竞争行为，对滥用行政权力排除、限制竞争的行为依法处理，为民营经济组织提供良好的市场环境", .responsible⟩
theorem rule_18a634f3a76b_14 (e : Evidence) :
    review check_18a634f3a76b_14 e = finding check_18a634f3a76b_14.role true ↔ e.sameCase = true ∧
    e.identity check_18a634f3a76b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18a634f3a76b_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18a634f3a76b_14.office check_18a634f3a76b_14.remit = .yes :=
  seen_iff check_18a634f3a76b_14 e
example : tests check_18a634f3a76b_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十三条（节选）　县级以上人民政府水行政主管部门、生态环境主管部门按照职责组织对本级水网工程的水量、水质进行监测，建立水量、水质信息共享机制。
明示公共机构与工作事项核对
-/
def check_c24229e3dc52_23 : Rule :=
  ⟨"县级以上人民政府水行政主管部门、生态环境主管部门", "按照职责组织对本级水网工程的水量、水质进行监测，建立水量、水质信息共享机制", .responsible⟩
theorem rule_c24229e3dc52_23 (e : Evidence) :
    review check_c24229e3dc52_23 e = finding check_c24229e3dc52_23.role true ↔ e.sameCase = true ∧
    e.identity check_c24229e3dc52_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c24229e3dc52_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c24229e3dc52_23.office check_c24229e3dc52_23.remit = .yes :=
  seen_iff check_c24229e3dc52_23 e
example : tests check_c24229e3dc52_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十九条（节选）　县级以上人民政府对本级人民政府有关部门和下级人民政府履行消防安全职责的情况进行监督检查。
明示公共机构与工作事项核对
-/
def check_25a3e998ed82_49 : Rule :=
  ⟨"县级以上人民政府", "对本级人民政府有关部门和下级人民政府履行消防安全职责的情况进行监督检查", .responsible⟩
theorem rule_25a3e998ed82_49 (e : Evidence) :
    review check_25a3e998ed82_49 e = finding check_25a3e998ed82_49.role true ↔ e.sameCase = true ∧
    e.identity check_25a3e998ed82_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25a3e998ed82_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25a3e998ed82_49.office check_25a3e998ed82_49.remit = .yes :=
  seen_iff check_25a3e998ed82_49 e
example : tests check_25a3e998ed82_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第十条（节选）　县级以上人民政府畜牧兽医主管部门鼓励建立标准化肉牛繁育服务站点，加强肉牛优良品种推广。
明示公共机构与工作事项核对
-/
def check_e6a6128832ef_10 : Rule :=
  ⟨"县级以上人民政府畜牧兽医主管部门", "鼓励建立标准化肉牛繁育服务站点，加强肉牛优良品种推广", .responsible⟩
theorem rule_e6a6128832ef_10 (e : Evidence) :
    review check_e6a6128832ef_10 e = finding check_e6a6128832ef_10.role true ↔ e.sameCase = true ∧
    e.identity check_e6a6128832ef_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6a6128832ef_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6a6128832ef_10.office check_e6a6128832ef_10.remit = .yes :=
  seen_iff check_e6a6128832ef_10 e
example : tests check_e6a6128832ef_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第三十条（节选）　邮政管理部门会同县级以上人民政府公安机关交通管理等部门，依法规范快递服务车辆的管理和使用。
明示公共机构与工作事项核对
-/
def check_efd5e265efff_30 : Rule :=
  ⟨"邮政管理部门", "会同县级以上人民政府公安机关交通管理等部门，依法规范快递服务车辆的管理和使用", .responsible⟩
theorem rule_efd5e265efff_30 (e : Evidence) :
    review check_efd5e265efff_30 e = finding check_efd5e265efff_30.role true ↔ e.sameCase = true ∧
    e.identity check_efd5e265efff_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efd5e265efff_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efd5e265efff_30.office check_efd5e265efff_30.remit = .yes :=
  seen_iff check_efd5e265efff_30 e
example : tests check_efd5e265efff_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第七条（节选）　铁路消防行政主管部门依法履行铁路消防监督管理职责，督促铁路运输企业落实消防安全措施、消除火灾事故隐患。
明示公共机构与工作事项核对
-/
def check_72b5d14dd88c_7 : Rule :=
  ⟨"铁路消防行政主管部门", "依法履行铁路消防监督管理职责，督促铁路运输企业落实消防安全措施、消除火灾事故隐患", .responsible⟩
theorem rule_72b5d14dd88c_7 (e : Evidence) :
    review check_72b5d14dd88c_7 e = finding check_72b5d14dd88c_7.role true ↔ e.sameCase = true ∧
    e.identity check_72b5d14dd88c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_72b5d14dd88c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_72b5d14dd88c_7.office check_72b5d14dd88c_7.remit = .yes :=
  seen_iff check_72b5d14dd88c_7 e
example : tests check_72b5d14dd88c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第二十六条（节选）　县级以上人民政府财政、审计部门对非物质文化遗产保护专项经费的使用情况进行监督和审计。
明示公共机构与工作事项核对
-/
def check_fbe185460fad_26 : Rule :=
  ⟨"县级以上人民政府财政、审计部门", "对非物质文化遗产保护专项经费的使用情况进行监督和审计", .responsible⟩
theorem rule_fbe185460fad_26 (e : Evidence) :
    review check_fbe185460fad_26 e = finding check_fbe185460fad_26.role true ↔ e.sameCase = true ∧
    e.identity check_fbe185460fad_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbe185460fad_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbe185460fad_26.office check_fbe185460fad_26.remit = .yes :=
  seen_iff check_fbe185460fad_26 e
example : tests check_fbe185460fad_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第十九条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构承担对本级人民政府预算执行情况日常监督的具体工作。
明示公共机构与工作事项核对
-/
def check_18f635aab24a_19 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会、常务委员会有关工作机构", "承担对本级人民政府预算执行情况日常监督的具体工作", .responsible⟩
theorem rule_18f635aab24a_19 (e : Evidence) :
    review check_18f635aab24a_19 e = finding check_18f635aab24a_19.role true ↔ e.sameCase = true ∧
    e.identity check_18f635aab24a_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18f635aab24a_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18f635aab24a_19.office check_18f635aab24a_19.remit = .yes :=
  seen_iff check_18f635aab24a_19 e
example : tests check_18f635aab24a_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二十九条（节选）　乡（镇）人民政府在乡（镇）人民代表大会审查和批准预算调整方案的二十日前，将预算调整方案的初步方案提交乡（镇）人民代表大会主席团。
明示公共机构与工作事项核对
-/
def check_18f635aab24a_29 : Rule :=
  ⟨"乡（镇）人民政府在乡（镇）人民代表大会", "审查和批准预算调整方案的二十日前，将预算调整方案的初步方案提交乡（镇）人民代表大会主席团", .responsible⟩
theorem rule_18f635aab24a_29 (e : Evidence) :
    review check_18f635aab24a_29 e = finding check_18f635aab24a_29.role true ↔ e.sameCase = true ∧
    e.identity check_18f635aab24a_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18f635aab24a_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18f635aab24a_29.office check_18f635aab24a_29.remit = .yes :=
  seen_iff check_18f635aab24a_29 e
example : tests check_18f635aab24a_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三十条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构对预算调整的初步方案提出意见，并转交本级人民政府财政部门研究处理。
明示公共机构与工作事项核对
-/
def check_18f635aab24a_30 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会、常务委员会有关工作机构", "对预算调整的初步方案提出意见，并转交本级人民政府财政部门研究处理", .responsible⟩
theorem rule_18f635aab24a_30 (e : Evidence) :
    review check_18f635aab24a_30 e = finding check_18f635aab24a_30.role true ↔ e.sameCase = true ∧
    e.identity check_18f635aab24a_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18f635aab24a_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18f635aab24a_30.office check_18f635aab24a_30.remit = .yes :=
  seen_iff check_18f635aab24a_30 e
example : tests check_18f635aab24a_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三十四条（节选）　乡（镇）人民政府在乡（镇）人民代表大会审查和批准决算草案的二十日前，将决算草案及编制说明提交乡（镇）人民代表大会主席团。
明示公共机构与工作事项核对
-/
def check_18f635aab24a_34 : Rule :=
  ⟨"乡（镇）人民政府在乡（镇）人民代表大会", "审查和批准决算草案的二十日前，将决算草案及编制说明提交乡（镇）人民代表大会主席团", .responsible⟩
theorem rule_18f635aab24a_34 (e : Evidence) :
    review check_18f635aab24a_34 e = finding check_18f635aab24a_34.role true ↔ e.sameCase = true ∧
    e.identity check_18f635aab24a_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18f635aab24a_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18f635aab24a_34.office check_18f635aab24a_34.remit = .yes :=
  seen_iff check_18f635aab24a_34 e
example : tests check_18f635aab24a_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三十五条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构对决算草案提出意见，并转交本级人民政府财政部门研究处理。
明示公共机构与工作事项核对
-/
def check_18f635aab24a_35 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会、常务委员会有关工作机构", "对决算草案提出意见，并转交本级人民政府财政部门研究处理", .responsible⟩
theorem rule_18f635aab24a_35 (e : Evidence) :
    review check_18f635aab24a_35 e = finding check_18f635aab24a_35.role true ↔ e.sameCase = true ∧
    e.identity check_18f635aab24a_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18f635aab24a_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18f635aab24a_35.office check_18f635aab24a_35.remit = .yes :=
  seen_iff check_18f635aab24a_35 e
example : tests check_18f635aab24a_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十一条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构承担对本级部门预算的编制、执行、决算等有关情况审查监督的具体工作。
明示公共机构与工作事项核对
-/
def check_18f635aab24a_41 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会、常务委员会有关工作机构", "承担对本级部门预算的编制、执行、决算等有关情况审查监督的具体工作", .responsible⟩
theorem rule_18f635aab24a_41 (e : Evidence) :
    review check_18f635aab24a_41 e = finding check_18f635aab24a_41.role true ↔ e.sameCase = true ∧
    e.identity check_18f635aab24a_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18f635aab24a_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18f635aab24a_41.office check_18f635aab24a_41.remit = .yes :=
  seen_iff check_18f635aab24a_41 e
example : tests check_18f635aab24a_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
