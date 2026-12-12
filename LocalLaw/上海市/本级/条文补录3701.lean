import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十八条（节选）　按照约定设定地役权的，当事人可以持需役地、供役地的不动产权属证书和地役权合同以及其他必要材料，申请地役权首次登记。
条件授权分支核对
-/
def check_bf55877ae53a_28 : Rule := ⟨"按照约定设定地役权的", .caseFact, "当事人", .permission, "持需役地、供役地的不动产权属证书和地役权合同以及其他必要材料，申请地役权首次登记"⟩
theorem rule_bf55877ae53a_28 (e : Evidence) :
    favorable (review check_bf55877ae53a_28 e) ↔ supported check_bf55877ae53a_28 e :=
  review_iff check_bf55877ae53a_28 e
example : tests check_bf55877ae53a_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第十六条（节选）　未经专利权人许可实施其专利，引起侵权纠纷的，专利权人或者利害关系人可以依照法律、法规的规定，向人民法院提起民事诉讼，或者请求市知识产权局处理。
条件授权分支核对
-/
def check_2bfa62861a85_16 : Rule := ⟨"未经专利权人许可实施其专利，引起侵权纠纷的", .caseFact, "专利权人或者利害关系人", .permission, "依照法律、法规的规定，向人民法院提起民事诉讼，或者请求市知识产权局处理"⟩
theorem rule_2bfa62861a85_16 (e : Evidence) :
    favorable (review check_2bfa62861a85_16 e) ↔ supported check_2bfa62861a85_16 e :=
  review_iff check_2bfa62861a85_16 e
example : tests check_2bfa62861a85_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第三十二条（节选）　当事人对市知识产权局或者其他行政部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_2bfa62861a85_32 : Rule := ⟨"当事人对市知识产权局或者其他行政部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_2bfa62861a85_32 (e : Evidence) :
    favorable (review check_2bfa62861a85_32 e) ↔ supported check_2bfa62861a85_32 e :=
  review_iff check_2bfa62861a85_32 e
example : tests check_2bfa62861a85_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第二十条（节选）　经批准的开发利用活动或者工程建设项目对中华鲟产生不利影响的，应当制定并落实生态修复方案和措施，使用生态环保材料，并向市渔业行政主管部门备案。
条件履责分支核对
-/
def check_33c7f98e845e_20 : Rule := ⟨"经批准的开发利用活动或者工程建设项目对中华鲟产生不利影响的", .caseFact, "", .duty, "制定并落实生态修复方案和措施，使用生态环保材料，并向市渔业行政主管部门备案"⟩
theorem rule_33c7f98e845e_20 (e : Evidence) :
    favorable (review check_33c7f98e845e_20 e) ↔ supported check_33c7f98e845e_20 e :=
  review_iff check_33c7f98e845e_20 e
example : tests check_33c7f98e845e_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第十五条（节选）　学生伤害事故发生后，受伤害学生、其父母或者其他监护人不愿协商、调解的，或者协商、调解不成的，可以依法向人民法院提起诉讼。
条件授权分支核对
-/
def check_911c981b2ee7_15 : Rule := ⟨"学生伤害事故发生后，受伤害学生、其父母或者其他监护人不愿协商、调解的，或者协商、调解不成的", .caseFact, "", .permission, "依法向人民法院提起诉讼"⟩
theorem rule_911c981b2ee7_15 (e : Evidence) :
    favorable (review check_911c981b2ee7_15 e) ↔ supported check_911c981b2ee7_15 e :=
  review_iff check_911c981b2ee7_15 e
example : tests check_911c981b2ee7_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第八条（节选）　企业在生产活动中，没有国家标准、行业标准或者地方标准的，应当制定企业标准。
条件履责分支核对
-/
def check_2515c7d45b79_8 : Rule := ⟨"企业在生产活动中，没有国家标准、行业标准或者地方标准的", .caseFact, "", .duty, "制定企业标准"⟩
theorem rule_2515c7d45b79_8 (e : Evidence) :
    favorable (review check_2515c7d45b79_8 e) ↔ supported check_2515c7d45b79_8 e :=
  review_iff check_2515c7d45b79_8 e
example : tests check_2515c7d45b79_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十五条（节选）　一方为本市户籍，另一方为外省、自治区、直辖市户籍的夫妻，要求安排再生育子女的，可以选择适用本条例的规定。
条件授权分支核对
-/
def check_638d23623fa4_25 : Rule := ⟨"一方为本市户籍，另一方为外省、自治区、直辖市户籍的夫妻，要求安排再生育子女的", .caseFact, "", .permission, "选择适用本条例的规定"⟩
theorem rule_638d23623fa4_25 (e : Evidence) :
    favorable (review check_638d23623fa4_25 e) ↔ supported check_638d23623fa4_25 e :=
  review_iff check_638d23623fa4_25 e
example : tests check_638d23623fa4_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十六条（节选）　当事人对行政管理部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_638d23623fa4_46 : Rule := ⟨"当事人对行政管理部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_638d23623fa4_46 (e : Evidence) :
    favorable (review check_638d23623fa4_46 e) ↔ supported check_638d23623fa4_46 e :=
  review_iff check_638d23623fa4_46 e
example : tests check_638d23623fa4_46 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第九条（节选）　对不符合本规定第五条要求的，可以建议代表修改、完善后重新提出，或者改作建议、批评和意见提出。
条件授权分支核对
-/
def check_8b14ba6289a5_9 : Rule := ⟨"对不符合本规定第五条要求的", .caseFact, "", .permission, "建议代表修改、完善后重新提出，或者改作建议、批评和意见提出"⟩
theorem rule_8b14ba6289a5_9 (e : Evidence) :
    favorable (review check_8b14ba6289a5_9 e) ↔ supported check_8b14ba6289a5_9 e :=
  review_iff check_8b14ba6289a5_9 e
example : tests check_8b14ba6289a5_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十三条（节选）　由市人大常委会任命的国家机关工作人员，因工作机构名称改变的，应当提请市人大常委会任命；
条件履责分支核对
-/
def check_01c31fa0278a_23 : Rule := ⟨"由市人大常委会任命的国家机关工作人员，因工作机构名称改变的", .caseFact, "", .duty, "提请市人大常委会任命"⟩
theorem rule_01c31fa0278a_23 (e : Evidence) :
    favorable (review check_01c31fa0278a_23 e) ↔ supported check_01c31fa0278a_23 e :=
  review_iff check_01c31fa0278a_23 e
example : tests check_01c31fa0278a_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第十三条（节选）　每年一月三十一日前，制定机关应当将其上一年度制定、修改和废止的规范性文件目录报送常委会办公厅备查。
事前履责分支核对
-/
def check_5b5b877011dc_13 : Rule := ⟨"每年一月三十一日前", .before, "制定机关", .duty, "将其上一年度制定、修改和废止的规范性文件目录报送常委会办公厅备查"⟩
theorem rule_5b5b877011dc_13 (e : Evidence) :
    favorable (review check_5b5b877011dc_13 e) ↔ supported check_5b5b877011dc_13 e :=
  review_iff check_5b5b877011dc_13 e
example : tests check_5b5b877011dc_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十二条（节选）　规范性文件存在涉及其他机关备案审查职责范围的共性问题的，常委会工作机构可以与其他机关备案审查机构开展联合调研或者联合审查，共同研究提出审查意见和建议。
条件授权分支核对
-/
def check_5b5b877011dc_22 : Rule := ⟨"规范性文件存在涉及其他机关备案审查职责范围的共性问题的", .caseFact, "常委会工作机构", .permission, "与其他机关备案审查机构开展联合调研或者联合审查，共同研究提出审查意见和建议"⟩
theorem rule_5b5b877011dc_22 (e : Evidence) :
    favorable (review check_5b5b877011dc_22 e) ↔ supported check_5b5b877011dc_22 e :=
  review_iff check_5b5b877011dc_22 e
example : tests check_5b5b877011dc_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十九条（节选）　对规范性文件进行审查，发现规范性文件存在与党中央的重大决策部署不相符或者与国家重大改革方向不一致问题的，应当提出意见。
条件履责分支核对
-/
def check_5b5b877011dc_29 : Rule := ⟨"对规范性文件进行审查，发现规范性文件存在与党中央的重大决策部署不相符或者与国家重大改革方向不一致问题的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_5b5b877011dc_29 (e : Evidence) :
    favorable (review check_5b5b877011dc_29 e) ↔ supported check_5b5b877011dc_29 e :=
  review_iff check_5b5b877011dc_29 e
example : tests check_5b5b877011dc_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第六条（节选）　拟提请市人大常委会审议并作决议或者决定的重大事项议案，提议案的国家机关在拟订决策方案或者议案草案时，应当听取市人大常委会组成人员和人大代表的意见。
当时履责分支核对
-/
def check_d5224918ca12_6 : Rule := ⟨"拟提请市人大常委会审议并作决议或者决定的重大事项议案，提议案的国家机关在拟订决策方案或者议案草案时", .atEvent, "", .duty, "听取市人大常委会组成人员和人大代表的意见"⟩
theorem rule_d5224918ca12_6 (e : Evidence) :
    favorable (review check_d5224918ca12_6 e) ↔ supported check_d5224918ca12_6 e :=
  review_iff check_d5224918ca12_6 e
example : tests check_d5224918ca12_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十四条（节选）　分组会议审议时，有关机关应当派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_38835c5162f5_34 : Rule := ⟨"分组会议审议时", .atEvent, "有关机关", .duty, "派人到会，听取意见，回答询问"⟩
theorem rule_38835c5162f5_34 (e : Evidence) :
    favorable (review check_38835c5162f5_34 e) ↔ supported check_38835c5162f5_34 e :=
  review_iff check_38835c5162f5_34 e
example : tests check_38835c5162f5_34 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十六条（节选）　公司董事对公司负有忠实义务和勤勉义务，审议公司股东关联交易等事项时，应当维护公司利益和中小股东合法权益。
当时履责分支核对
-/
def check_9f983cac7d49_16 : Rule := ⟨"公司董事对公司负有忠实义务和勤勉义务，审议公司股东关联交易等事项时", .atEvent, "", .duty, "维护公司利益和中小股东合法权益"⟩
theorem rule_9f983cac7d49_16 (e : Evidence) :
    favorable (review check_9f983cac7d49_16 e) ↔ supported check_9f983cac7d49_16 e :=
  review_iff check_9f983cac7d49_16 e
example : tests check_9f983cac7d49_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第六十六条（节选）　行政执法部门开展行政检查时确需第三方进行专业技术协助的，应当与第三方签订协议，明确工作内容及要求。
条件履责分支核对
-/
def check_9f983cac7d49_66 : Rule := ⟨"行政执法部门开展行政检查时确需第三方进行专业技术协助的", .caseFact, "", .duty, "与第三方签订协议，明确工作内容及要求"⟩
theorem rule_9f983cac7d49_66 (e : Evidence) :
    favorable (review check_9f983cac7d49_66 e) ↔ supported check_9f983cac7d49_66 e :=
  review_iff check_9f983cac7d49_66 e
example : tests check_9f983cac7d49_66 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十三条（节选）　确需实施行政强制的，应当限定在所必需的范围内，尽可能减少对企业等经营主体正常生产经营活动的影响。
条件履责分支核对
-/
def check_9f983cac7d49_73 : Rule := ⟨"确需实施行政强制的", .caseFact, "", .duty, "限定在所必需的范围内，尽可能减少对企业等经营主体正常生产经营活动的影响"⟩
theorem rule_9f983cac7d49_73 (e : Evidence) :
    favorable (review check_9f983cac7d49_73 e) ↔ supported check_9f983cac7d49_73 e :=
  review_iff check_9f983cac7d49_73 e
example : tests check_9f983cac7d49_73 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十一条（节选）　商务部门发现会展活动各方主体存在违反本条例规定行为的，可以会同市场监管等部门约谈有关单位主要负责人，要求其采取有效措施予以整改。
条件授权分支核对
-/
def check_56181f5cf451_41 : Rule := ⟨"商务部门发现会展活动各方主体存在违反本条例规定行为的", .caseFact, "", .permission, "会同市场监管等部门约谈有关单位主要负责人，要求其采取有效措施予以整改"⟩
theorem rule_56181f5cf451_41 (e : Evidence) :
    favorable (review check_56181f5cf451_41 e) ↔ supported check_56181f5cf451_41 e :=
  review_iff check_56181f5cf451_41 e
example : tests check_56181f5cf451_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第八条（节选）　住宅小区，包括分期建设或者两个以上单位共同开发建设的住宅小区，其设置的配套设施设备是共用的，应当划分为一个物业管理区域；
条件履责分支核对
-/
def check_8951bc663b8b_8 : Rule := ⟨"住宅小区，包括分期建设或者两个以上单位共同开发建设的住宅小区，其设置的配套设施设备是共用的", .caseFact, "", .duty, "划分为一个物业管理区域"⟩
theorem rule_8951bc663b8b_8 (e : Evidence) :
    favorable (review check_8951bc663b8b_8 e) ↔ supported check_8951bc663b8b_8 e :=
  review_iff check_8951bc663b8b_8 e
example : tests check_8951bc663b8b_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第十三条（节选）　一个物业管理区域内，房屋出售并交付使用的建筑面积达到百分之五十以上，或者首套房屋出售并交付使用已满两年的，应当召开首次业主大会会议，成立业主大会。
条件履责分支核对
-/
def check_8951bc663b8b_13 : Rule := ⟨"一个物业管理区域内，房屋出售并交付使用的建筑面积达到百分之五十以上，或者首套房屋出售并交付使用已满两年的", .caseFact, "", .duty, "召开首次业主大会会议，成立业主大会"⟩
theorem rule_8951bc663b8b_13 (e : Evidence) :
    favorable (review check_8951bc663b8b_13 e) ↔ supported check_8951bc663b8b_13 e :=
  review_iff check_8951bc663b8b_13 e
example : tests check_8951bc663b8b_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第四十一条（节选）　建设单位在申请房屋预售许可前，应当参照市房屋行政管理部门制作的示范文本，制定临时管理规约和房屋使用说明书，作为房屋销售合同的附件。
事前履责分支核对
-/
def check_8951bc663b8b_41 : Rule := ⟨"建设单位在申请房屋预售许可前", .before, "", .duty, "参照市房屋行政管理部门制作的示范文本，制定临时管理规约和房屋使用说明书，作为房屋销售合同的附件"⟩
theorem rule_8951bc663b8b_41 (e : Evidence) :
    favorable (review check_8951bc663b8b_41 e) ↔ supported check_8951bc663b8b_41 e :=
  review_iff check_8951bc663b8b_41 e
example : tests check_8951bc663b8b_41 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第九十条（节选）　当事人对房屋行政管理部门以及其他有关行政管理部门的行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_8951bc663b8b_90 : Rule := ⟨"当事人对房屋行政管理部门以及其他有关行政管理部门的行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_8951bc663b8b_90 (e : Evidence) :
    favorable (review check_8951bc663b8b_90 e) ↔ supported check_8951bc663b8b_90 e :=
  review_iff check_8951bc663b8b_90 e
example : tests check_8951bc663b8b_90 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第十一条（节选）　单位和职工均无法提供职工工资基数证明材料的，可以按照本市统计部门公布的上年度职工平均工资计算。
条件授权分支核对
-/
def check_0ef1299d72aa_11 : Rule := ⟨"单位和职工均无法提供职工工资基数证明材料的", .caseFact, "", .permission, "按照本市统计部门公布的上年度职工平均工资计算"⟩
theorem rule_0ef1299d72aa_11 (e : Evidence) :
    favorable (review check_0ef1299d72aa_11 e) ↔ supported check_0ef1299d72aa_11 e :=
  review_iff check_0ef1299d72aa_11 e
example : tests check_0ef1299d72aa_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第二十条（节选）　当事人对市公积金管理中心的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_0ef1299d72aa_20 : Rule := ⟨"当事人对市公积金管理中心的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_0ef1299d72aa_20 (e : Evidence) :
    favorable (review check_0ef1299d72aa_20 e) ↔ supported check_0ef1299d72aa_20 e :=
  review_iff check_0ef1299d72aa_20 e
example : tests check_0ef1299d72aa_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第六十二条（节选）　体育健身行业经营者以预收费方式开展经营活动的，应当在经营服务场所、网络经营页面的显著位置公示体育健身服务项目内容、收费标准、经营场地租赁期限等信息，并以书面形式告知消费者预收资金用途和管理方式、余额查询渠道、退费办法等内容，提示预付费风险。
条件履责分支核对
-/
def check_5ebc768aea75_62 : Rule := ⟨"体育健身行业经营者以预收费方式开展经营活动的", .caseFact, "", .duty, "在经营服务场所、网络经营页面的显著位置公示体育健身服务项目内容、收费标准、经营场地租赁期限等信息，并以书面形式告知消费者预收资金用途和管理方式、余额查询渠道、退费办法等内容，提示预付费风险"⟩
theorem rule_5ebc768aea75_62 (e : Evidence) :
    favorable (review check_5ebc768aea75_62 e) ↔ supported check_5ebc768aea75_62 e :=
  review_iff check_5ebc768aea75_62 e
example : tests check_5ebc768aea75_62 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四十五条（节选）　当事人对行政管理部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_40a5d7374c2c_45 : Rule := ⟨"当事人对行政管理部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_40a5d7374c2c_45 (e : Evidence) :
    favorable (review check_40a5d7374c2c_45 e) ↔ supported check_40a5d7374c2c_45 e :=
  review_iff check_40a5d7374c2c_45 e
example : tests check_40a5d7374c2c_45 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第十五条（节选）　供电企业因计划检修采用公告方式通知停电的，应当至少提前七日在相关社区、供电企业网站和服务应用软件公告停电区域、停电线路和停电时间，或者通过本市媒体公告。
条件履责分支核对
-/
def check_bcdf40d25b74_15 : Rule := ⟨"供电企业因计划检修采用公告方式通知停电的", .caseFact, "", .duty, "至少提前七日在相关社区、供电企业网站和服务应用软件公告停电区域、停电线路和停电时间，或者通过本市媒体公告"⟩
theorem rule_bcdf40d25b74_15 (e : Evidence) :
    favorable (review check_bcdf40d25b74_15 e) ↔ supported check_bcdf40d25b74_15 e :=
  review_iff check_bcdf40d25b74_15 e
example : tests check_bcdf40d25b74_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第三十一条（节选）　对已经建成的输电线路通道、变电站增加容量，或者进行改建、扩建的，发展改革、规划国土、住房城乡建设、环境保护、交通、水务、绿化等部门应当根据各自职责和实际情况简化审批程序。
条件履责分支核对
-/
def check_bcdf40d25b74_31 : Rule := ⟨"对已经建成的输电线路通道、变电站增加容量，或者进行改建、扩建的", .caseFact, "发展改革、规划国土、住房城乡建设、环境保护、交通、水务、绿化等部门", .duty, "根据各自职责和实际情况简化审批程序"⟩
theorem rule_bcdf40d25b74_31 (e : Evidence) :
    favorable (review check_bcdf40d25b74_31 e) ↔ supported check_bcdf40d25b74_31 e :=
  review_iff check_bcdf40d25b74_31 e
example : tests check_bcdf40d25b74_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十七条（节选）　经人民调解组织调解达成的调解协议，相关委托或者移交的行政机关经审查符合自愿性、合法性原则的，应当予以支持、认可，并督促当事人依法履行。
条件履责分支核对
-/
def check_6fc2556db1f8_47 : Rule := ⟨"经人民调解组织调解达成的调解协议，相关委托或者移交的行政机关经审查符合自愿性、合法性原则的", .caseFact, "", .duty, "予以支持、认可，并督促当事人依法履行"⟩
theorem rule_6fc2556db1f8_47 (e : Evidence) :
    favorable (review check_6fc2556db1f8_47 e) ↔ supported check_6fc2556db1f8_47 e :=
  review_iff check_6fc2556db1f8_47 e
example : tests check_6fc2556db1f8_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十九条（节选）　获得共享服务奖励的管理单位，在申请本市财政资金出资购置、建设其他大型科学仪器设施时，有关行政管理部门应当在同等条件下优先批准其申请。
当时履责分支核对
-/
def check_3530722c2e52_19 : Rule := ⟨"获得共享服务奖励的管理单位，在申请本市财政资金出资购置、建设其他大型科学仪器设施时", .atEvent, "有关行政管理部门", .duty, "在同等条件下优先批准其申请"⟩
theorem rule_3530722c2e52_19 (e : Evidence) :
    favorable (review check_3530722c2e52_19 e) ↔ supported check_3530722c2e52_19 e :=
  review_iff check_3530722c2e52_19 e
example : tests check_3530722c2e52_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十三条（节选）　职务科技成果转化后，科技成果完成单位应当按照规定或者与科技人员的约定，对完成、转化科技成果做出重要贡献的人员给予奖励和报酬。
事后履责分支核对
-/
def check_b064a02fb8d5_33 : Rule := ⟨"职务科技成果转化后", .after, "科技成果完成单位", .duty, "按照规定或者与科技人员的约定，对完成、转化科技成果做出重要贡献的人员给予奖励和报酬"⟩
theorem rule_b064a02fb8d5_33 (e : Evidence) :
    favorable (review check_b064a02fb8d5_33 e) ↔ supported check_b064a02fb8d5_33 e :=
  review_iff check_b064a02fb8d5_33 e
example : tests check_b064a02fb8d5_33 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十八条（节选）　科技成果完成单位或者个人以科技成果作价投资获得股权的，可以按照国家有关规定，在投资入股当期暂不纳税，递延至股权转让时缴纳所得税。
条件授权分支核对
-/
def check_b064a02fb8d5_38 : Rule := ⟨"科技成果完成单位或者个人以科技成果作价投资获得股权的", .caseFact, "", .permission, "按照国家有关规定，在投资入股当期暂不纳税，递延至股权转让时缴纳所得税"⟩
theorem rule_b064a02fb8d5_38 (e : Evidence) :
    favorable (review check_b064a02fb8d5_38 e) ↔ supported check_b064a02fb8d5_38 e :=
  review_iff check_b064a02fb8d5_38 e
example : tests check_b064a02fb8d5_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第五十二条（节选）　当事人对市和区交通行政管理部门或者市运输管理处、市交通执法总队、区运输管理机构、区交通执法机构的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_af824487afce_52 : Rule := ⟨"当事人对市和区交通行政管理部门或者市运输管理处、市交通执法总队、区运输管理机构、区交通执法机构的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_af824487afce_52 (e : Evidence) :
    favorable (review check_af824487afce_52 e) ↔ supported check_af824487afce_52 e :=
  review_iff check_af824487afce_52 e
example : tests check_af824487afce_52 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第三十二条（节选）　当事人对有关行政管理部门的具体行政行为不服的，可以按照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_90f9289fdf52_32 : Rule := ⟨"当事人对有关行政管理部门的具体行政行为不服的", .caseFact, "", .permission, "按照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_90f9289fdf52_32 (e : Evidence) :
    favorable (review check_90f9289fdf52_32 e) ↔ supported check_90f9289fdf52_32 e :=
  review_iff check_90f9289fdf52_32 e
example : tests check_90f9289fdf52_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第七十五条（节选）　当事人对行政管理部门的行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_a738fb39af4d_75 : Rule := ⟨"当事人对行政管理部门的行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_a738fb39af4d_75 (e : Evidence) :
    favorable (review check_a738fb39af4d_75 e) ↔ supported check_a738fb39af4d_75 e :=
  review_iff check_a738fb39af4d_75 e
example : tests check_a738fb39af4d_75 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第三十三条（节选）　农村经营管理机构在监督检查中，发现农村集体经济组织存在违法违规风险或者管理疏漏的，应当发出风险预警或者整改通知，并跟踪检查。
条件履责分支核对
-/
def check_9bb66f7a66d1_33 : Rule := ⟨"农村经营管理机构在监督检查中，发现农村集体经济组织存在违法违规风险或者管理疏漏的", .caseFact, "", .duty, "发出风险预警或者整改通知，并跟踪检查"⟩
theorem rule_9bb66f7a66d1_33 (e : Evidence) :
    favorable (review check_9bb66f7a66d1_33 e) ↔ supported check_9bb66f7a66d1_33 e :=
  review_iff check_9bb66f7a66d1_33 e
example : tests check_9bb66f7a66d1_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第三十九条（节选）　农村集体经济组织理事、监事、主要管理人员等违反本条例规定，情节严重的，市、区农业农村部门和乡镇人民政府可以向农村集体经济组织提出暂停职务或者罢免的建议。
条件授权分支核对
-/
def check_9bb66f7a66d1_39 : Rule := ⟨"农村集体经济组织理事、监事、主要管理人员等违反本条例规定，情节严重的", .caseFact, "市、区农业农村部门和乡镇人民政府", .permission, "向农村集体经济组织提出暂停职务或者罢免的建议"⟩
theorem rule_9bb66f7a66d1_39 (e : Evidence) :
    favorable (review check_9bb66f7a66d1_39 e) ↔ supported check_9bb66f7a66d1_39 e :=
  review_iff check_9bb66f7a66d1_39 e
example : tests check_9bb66f7a66d1_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十一条（节选）　市出版主管部门或者区负责出版管理的部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违法从事出版物发行活动的行为进行查处时，可以检查与涉嫌违法活动有关的物品和经营场所；
当时授权分支核对
-/
def check_d51453dc2516_21 : Rule := ⟨"市出版主管部门或者区负责出版管理的部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违法从事出版物发行活动的行为进行查处时", .atEvent, "", .permission, "检查与涉嫌违法活动有关的物品和经营场所"⟩
theorem rule_d51453dc2516_21 (e : Evidence) :
    favorable (review check_d51453dc2516_21 e) ↔ supported check_d51453dc2516_21 e :=
  review_iff check_d51453dc2516_21 e
example : tests check_d51453dc2516_21 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十五条（节选）　当事人对市出版主管部门或者区负责出版管理的部门的行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_d51453dc2516_25 : Rule := ⟨"当事人对市出版主管部门或者区负责出版管理的部门的行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_d51453dc2516_25 (e : Evidence) :
    favorable (review check_d51453dc2516_25 e) ↔ supported check_d51453dc2516_25 e :=
  review_iff check_d51453dc2516_25 e
example : tests check_d51453dc2516_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第四十条（节选）　出租汽车从业人员发生违反本条例行为或者被投诉后，其所在企业应当在规定期限内指派专人陪同从业人员到市运输管理处或者区运输管理机构接受查询。
事后履责分支核对
-/
def check_b73823c17155_40 : Rule := ⟨"出租汽车从业人员发生违反本条例行为或者被投诉后", .after, "其所在企业", .duty, "在规定期限内指派专人陪同从业人员到市运输管理处或者区运输管理机构接受查询"⟩
theorem rule_b73823c17155_40 (e : Evidence) :
    favorable (review check_b73823c17155_40 e) ↔ supported check_b73823c17155_40 e :=
  review_iff check_b73823c17155_40 e
example : tests check_b73823c17155_40 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，如果提出专业性问题需要进一步研究的，可以由主任会议交有关的专门委员会进行研究，提出审议意见报告，并印发常务委员会会议和法制委员会。
条件授权分支核对
-/
def check_46784262d050_32 : Rule := ⟨"常务委员会会议审议地方性法规案时，如果提出专业性问题需要进一步研究的", .caseFact, "", .permission, "由主任会议交有关的专门委员会进行研究，提出审议意见报告，并印发常务委员会会议和法制委员会"⟩
theorem rule_46784262d050_32 (e : Evidence) :
    favorable (review check_46784262d050_32 e) ↔ supported check_46784262d050_32 e :=
  review_iff check_46784262d050_32 e
example : tests check_46784262d050_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出修改情况报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_46784262d050_39 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出修改情况报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_46784262d050_39 (e : Evidence) :
    favorable (review check_46784262d050_39 e) ↔ supported check_46784262d050_39 e :=
  review_iff check_46784262d050_39 e
example : tests check_46784262d050_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第六条（节选）　用人单位侵犯劳动者合法权益的，工会应当代表劳动者与用人单位交涉，依法维护劳动者在订立和履行劳动合同中的合法权益。
条件履责分支核对
-/
def check_0c5515efa38c_6 : Rule := ⟨"用人单位侵犯劳动者合法权益的", .caseFact, "工会", .duty, "代表劳动者与用人单位交涉，依法维护劳动者在订立和履行劳动合同中的合法权益"⟩
theorem rule_0c5515efa38c_6 (e : Evidence) :
    favorable (review check_0c5515efa38c_6 e) ↔ supported check_0c5515efa38c_6 e :=
  review_iff check_0c5515efa38c_6 e
example : tests check_0c5515efa38c_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十三条（节选）　劳动合同约定的终止条件和本条例规定的解除条件相同的，用人单位应当依照本条例相应的解除合同的补偿标准，给予劳动者经济补偿。
条件履责分支核对
-/
def check_0c5515efa38c_43 : Rule := ⟨"劳动合同约定的终止条件和本条例规定的解除条件相同的", .caseFact, "用人单位", .duty, "依照本条例相应的解除合同的补偿标准，给予劳动者经济补偿"⟩
theorem rule_0c5515efa38c_43 (e : Evidence) :
    favorable (review check_0c5515efa38c_43 e) ↔ supported check_0c5515efa38c_43 e :=
  review_iff check_0c5515efa38c_43 e
example : tests check_0c5515efa38c_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十四条（节选）　由于劳动合同一方当事人的原因导致劳动合同无效或者部分无效，给对方造成损害的，应当承担赔偿责任。
条件履责分支核对
-/
def check_0c5515efa38c_54 : Rule := ⟨"由于劳动合同一方当事人的原因导致劳动合同无效或者部分无效，给对方造成损害的", .caseFact, "", .duty, "承担赔偿责任"⟩
theorem rule_0c5515efa38c_54 (e : Evidence) :
    favorable (review check_0c5515efa38c_54 e) ↔ supported check_0c5515efa38c_54 e :=
  review_iff check_0c5515efa38c_54 e
example : tests check_0c5515efa38c_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十九条（节选）　劳动合同当事人对劳动保障行政部门作出的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_0c5515efa38c_59 : Rule := ⟨"劳动合同当事人对劳动保障行政部门作出的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_0c5515efa38c_59 (e : Evidence) :
    favorable (review check_0c5515efa38c_59 e) ↔ supported check_0c5515efa38c_59 e :=
  review_iff check_0c5515efa38c_59 e
example : tests check_0c5515efa38c_59 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第十六条（节选）　机关、团体、企业事业单位，产生一名以上代表的，可以划分为一个或者几个独立选区；
条件授权分支核对
-/
def check_c4eb1675a11e_16 : Rule := ⟨"机关、团体、企业事业单位，产生一名以上代表的", .caseFact, "", .permission, "划分为一个或者几个独立选区"⟩
theorem rule_c4eb1675a11e_16 (e : Evidence) :
    favorable (review check_c4eb1675a11e_16 e) ↔ supported check_c4eb1675a11e_16 e :=
  review_iff check_c4eb1675a11e_16 e
example : tests check_c4eb1675a11e_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第八条（节选）　区人民政府在制定和组织实施保护对象活化利用的具体计划时，应当注重调动市民参与保护的积极性，统筹改善居民居住条件、提升公共服务功能等需求。
当时履责分支核对
-/
def check_2fb566997ab1_8 : Rule := ⟨"区人民政府在制定和组织实施保护对象活化利用的具体计划时", .atEvent, "", .duty, "注重调动市民参与保护的积极性，统筹改善居民居住条件、提升公共服务功能等需求"⟩
theorem rule_2fb566997ab1_8 (e : Evidence) :
    favorable (review check_2fb566997ab1_8 e) ↔ supported check_2fb566997ab1_8 e :=
  review_iff check_2fb566997ab1_8 e
example : tests check_2fb566997ab1_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第五十三条（节选）　当事人对行政管理部门的行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_2fb566997ab1_53 : Rule := ⟨"当事人对行政管理部门的行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_2fb566997ab1_53 (e : Evidence) :
    favorable (review check_2fb566997ab1_53 e) ↔ supported check_2fb566997ab1_53 e :=
  review_iff check_2fb566997ab1_53 e
example : tests check_2fb566997ab1_53 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二十八条（节选）　当事人对市绿化行政管理部门、区管理古树名木的部门、市绿化监察大队的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_494cf19965a3_28 : Rule := ⟨"当事人对市绿化行政管理部门、区管理古树名木的部门、市绿化监察大队的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_494cf19965a3_28 (e : Evidence) :
    favorable (review check_494cf19965a3_28 e) ↔ supported check_494cf19965a3_28 e :=
  review_iff check_494cf19965a3_28 e
example : tests check_494cf19965a3_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十九条（节选）　计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，市、区人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_c63def2813fc_29 : Rule := ⟨"计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "市、区人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_c63def2813fc_29 (e : Evidence) :
    favorable (review check_c63def2813fc_29 e) ↔ supported check_c63def2813fc_29 e :=
  review_iff check_c63def2813fc_29 e
example : tests check_c63def2813fc_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五十三条（节选）　常务委员会会议审议议案和有关报告时，常务委员会组成人员可以就议案或者报告相关事项，向本级人民政府或者有关部门、监察委员会、人民法院、人民检察院提出询问。
当时授权分支核对
-/
def check_c63def2813fc_53 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "常务委员会组成人员", .permission, "就议案或者报告相关事项，向本级人民政府或者有关部门、监察委员会、人民法院、人民检察院提出询问"⟩
theorem rule_c63def2813fc_53 (e : Evidence) :
    favorable (review check_c63def2813fc_53 e) ↔ supported check_c63def2813fc_53 e :=
  review_iff check_c63def2813fc_53 e
example : tests check_c63def2813fc_53 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十四条（节选）　常务委员会收到人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况的报告后，应当交有关专门委员会或者常务委员会有关工作机构进行研究，提出评价意见。
事后履责分支核对
-/
def check_c63def2813fc_64 : Rule := ⟨"常务委员会收到人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况的报告后", .after, "", .duty, "交有关专门委员会或者常务委员会有关工作机构进行研究，提出评价意见"⟩
theorem rule_c63def2813fc_64 (e : Evidence) :
    favorable (review check_c63def2813fc_64 e) ↔ supported check_c63def2813fc_64 e :=
  review_iff check_c63def2813fc_64 e
example : tests check_c63def2813fc_64 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十八条（节选）　当事人对行政行为不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_c6cf1b4271b6_18 : Rule := ⟨"当事人对行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_c6cf1b4271b6_18 (e : Evidence) :
    favorable (review check_c6cf1b4271b6_18 e) ↔ supported check_c6cf1b4271b6_18 e :=
  review_iff check_c6cf1b4271b6_18 e
example : tests check_c6cf1b4271b6_18 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十三条（节选）　衔接段的地下通道需要穿越城市道路、公路用地的，规划资源行政管理部门应当征询建设行政管理部门的意见，并在土地划拨决定书或者出让合同中明确建设单位建设地下通道的义务、地下通道建成后的使用方式和维修养护义务。
条件履责分支核对
-/
def check_4e0a855a74b7_23 : Rule := ⟨"衔接段的地下通道需要穿越城市道路、公路用地的", .caseFact, "规划资源行政管理部门", .duty, "征询建设行政管理部门的意见，并在土地划拨决定书或者出让合同中明确建设单位建设地下通道的义务、地下通道建成后的使用方式和维修养护义务"⟩
theorem rule_4e0a855a74b7_23 (e : Evidence) :
    favorable (review check_4e0a855a74b7_23 e) ↔ supported check_4e0a855a74b7_23 e :=
  review_iff check_4e0a855a74b7_23 e
example : tests check_4e0a855a74b7_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第二十二条（节选）　在地面沉降易发区内进行基坑开挖深度七米以上的建设工程（以下简称深基坑工程），建设单位在可行性研究阶段进行地质灾害危险性评估时，应当将地面沉降危险性评估作为主要内容。
当时履责分支核对
-/
def check_655bb45f217c_22 : Rule := ⟨"在地面沉降易发区内进行基坑开挖深度七米以上的建设工程（以下简称深基坑工程），建设单位在可行性研究阶段进行地质灾害危险性评估时", .atEvent, "", .duty, "将地面沉降危险性评估作为主要内容"⟩
theorem rule_655bb45f217c_22 (e : Evidence) :
    favorable (review check_655bb45f217c_22 e) ↔ supported check_655bb45f217c_22 e :=
  review_iff check_655bb45f217c_22 e
example : tests check_655bb45f217c_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十七条（节选）　对规划区域内的建筑、公共空间的形态、布局和景观控制要求需要作出特别规定的，在编制或者修改控制性详细规划时，规划行政管理部门应当组织编制城市设计。
当时履责分支核对
-/
def check_f9563f9fdfd6_17 : Rule := ⟨"对规划区域内的建筑、公共空间的形态、布局和景观控制要求需要作出特别规定的，在编制或者修改控制性详细规划时", .atEvent, "规划行政管理部门", .duty, "组织编制城市设计"⟩
theorem rule_f9563f9fdfd6_17 (e : Evidence) :
    favorable (review check_f9563f9fdfd6_17 e) ↔ supported check_f9563f9fdfd6_17 e :=
  review_iff check_f9563f9fdfd6_17 e
example : tests check_f9563f9fdfd6_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十一条（节选）　在城市更新过程中，为了促进国民经济和社会发展等公共利益，按照国家和本市有关房屋征收与补偿规定确需征收房屋提升城市功能的，应当遵循决策民主、程序正当、结果公开的原则，广泛征求被征收人的意愿，科学论证征收补偿方案。
条件履责分支核对
-/
def check_6b4826a0ef79_31 : Rule := ⟨"在城市更新过程中，为了促进国民经济和社会发展等公共利益，按照国家和本市有关房屋征收与补偿规定确需征收房屋提升城市功能的", .caseFact, "", .duty, "遵循决策民主、程序正当、结果公开的原则，广泛征求被征收人的意愿，科学论证征收补偿方案"⟩
theorem rule_6b4826a0ef79_31 (e : Evidence) :
    favorable (review check_6b4826a0ef79_31 e) ↔ supported check_6b4826a0ef79_31 e :=
  review_iff check_6b4826a0ef79_31 e
example : tests check_6b4826a0ef79_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十七条（节选）　浦东新区人民政府编制更新行动计划时，应当优化地上、地表和地下分层空间设计，明确强制性和引导性规划管控要求，探索建设用地垂直空间分层设立使用权。
当时履责分支核对
-/
def check_6b4826a0ef79_57 : Rule := ⟨"浦东新区人民政府编制更新行动计划时", .atEvent, "", .duty, "优化地上、地表和地下分层空间设计，明确强制性和引导性规划管控要求，探索建设用地垂直空间分层设立使用权"⟩
theorem rule_6b4826a0ef79_57 (e : Evidence) :
    favorable (review check_6b4826a0ef79_57 e) ↔ supported check_6b4826a0ef79_57 e :=
  review_iff check_6b4826a0ef79_57 e
example : tests check_6b4826a0ef79_57 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第四十二条（节选）　城管执法部门以及街道办事处、乡镇人民政府及其执法人员违法行使职权，对公民、法人或者其他组织的合法权益造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_36f69333fd7f_42 : Rule := ⟨"城管执法部门以及街道办事处、乡镇人民政府及其执法人员违法行使职权，对公民、法人或者其他组织的合法权益造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_36f69333fd7f_42 (e : Evidence) :
    favorable (review check_36f69333fd7f_42 e) ↔ supported check_36f69333fd7f_42 e :=
  review_iff check_36f69333fd7f_42 e
example : tests check_36f69333fd7f_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十六条（节选）　建设单位自愿无偿移交城市道路，且其移交的城市道路符合市建设行政管理部门规定的接管条件的，市市管处或者区、县市政工程管理部门应当按规定程序接管，并承担养护、维修责任。
条件履责分支核对
-/
def check_228b198d9dc6_16 : Rule := ⟨"建设单位自愿无偿移交城市道路，且其移交的城市道路符合市建设行政管理部门规定的接管条件的", .caseFact, "市市管处或者区、县市政工程管理部门", .duty, "按规定程序接管，并承担养护、维修责任"⟩
theorem rule_228b198d9dc6_16 (e : Evidence) :
    favorable (review check_228b198d9dc6_16 e) ↔ supported check_228b198d9dc6_16 e :=
  review_iff check_228b198d9dc6_16 e
example : tests check_228b198d9dc6_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第六十六条（节选）　本市有关部门在制定本条例第二十一条、第二十三条规定的产业结构调整指导目录和淘汰名录时，应当统筹考虑与长三角区域相关省的协调性。
当时履责分支核对
-/
def check_8cf39f0bccc5_66 : Rule := ⟨"本市有关部门在制定本条例第二十一条、第二十三条规定的产业结构调整指导目录和淘汰名录时", .atEvent, "", .duty, "统筹考虑与长三角区域相关省的协调性"⟩
theorem rule_8cf39f0bccc5_66 (e : Evidence) :
    favorable (review check_8cf39f0bccc5_66 e) ↔ supported check_8cf39f0bccc5_66 e :=
  review_iff check_8cf39f0bccc5_66 e
example : tests check_8cf39f0bccc5_66 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一百零五条（节选）　企事业单位和其他生产经营者违法排放大气污染物，造成或者可能造成严重污染的，生态环境部门可以查封、扣押造成污染物排放的设施、设备。
条件授权分支核对
-/
def check_8cf39f0bccc5_105 : Rule := ⟨"企事业单位和其他生产经营者违法排放大气污染物，造成或者可能造成严重污染的", .caseFact, "生态环境部门", .permission, "查封、扣押造成污染物排放的设施、设备"⟩
theorem rule_8cf39f0bccc5_105 (e : Evidence) :
    favorable (review check_8cf39f0bccc5_105 e) ↔ supported check_8cf39f0bccc5_105 e :=
  review_iff check_8cf39f0bccc5_105 e
example : tests check_8cf39f0bccc5_105 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第一百零八条（节选）　当事人对生态环境部门和其他有关行政管理部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_8cf39f0bccc5_108 : Rule := ⟨"当事人对生态环境部门和其他有关行政管理部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_8cf39f0bccc5_108 (e : Evidence) :
    favorable (review check_8cf39f0bccc5_108 e) ↔ supported check_8cf39f0bccc5_108 e :=
  review_iff check_8cf39f0bccc5_108 e
example : tests check_8cf39f0bccc5_108 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第八条（节选）　服刑人员、社区矫正对象刑释解矫后，其居住地的乡镇、街道司法行政机构应当主动关心，及时了解其生活、就业等情况。
事后履责分支核对
-/
def check_892a2dba3afb_8 : Rule := ⟨"服刑人员、社区矫正对象刑释解矫后", .after, "其居住地的乡镇、街道司法行政机构", .duty, "主动关心，及时了解其生活、就业等情况"⟩
theorem rule_892a2dba3afb_8 (e : Evidence) :
    favorable (review check_892a2dba3afb_8 e) ↔ supported check_892a2dba3afb_8 e :=
  review_iff check_892a2dba3afb_8 e
example : tests check_892a2dba3afb_8 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十四条（节选）　代表在出席本级人民代表大会会议前，应当通过多种方式听取原选区选民或者原选举单位和人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备。
事前履责分支核对
-/
def check_862463fa6200_14 : Rule := ⟨"代表在出席本级人民代表大会会议前", .before, "", .duty, "通过多种方式听取原选区选民或者原选举单位和人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备"⟩
theorem rule_862463fa6200_14 (e : Evidence) :
    favorable (review check_862463fa6200_14 e) ↔ supported check_862463fa6200_14 e :=
  review_iff check_862463fa6200_14 e
example : tests check_862463fa6200_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第九条（节选）　既有住宅建筑未配置信报箱或者配置的信报箱不符合国家和本市标准的，在进行住宅综合改造和房屋修缮时，应当配置或者改造。
当时履责分支核对
-/
def check_363926a23f66_9 : Rule := ⟨"既有住宅建筑未配置信报箱或者配置的信报箱不符合国家和本市标准的，在进行住宅综合改造和房屋修缮时", .atEvent, "", .duty, "配置或者改造"⟩
theorem rule_363926a23f66_9 (e : Evidence) :
    favorable (review check_363926a23f66_9 e) ↔ supported check_363926a23f66_9 e :=
  review_iff check_363926a23f66_9 e
example : tests check_363926a23f66_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十六条（节选）　审计机关实施审计和专项审计调查，对被审计单位所执行的上级主管部门有关财政收支、财务收支的规定与法律、行政法规相抵触的，应当建议有关主管部门纠正；
条件履责分支核对
-/
def check_6bc15019d46f_26 : Rule := ⟨"审计机关实施审计和专项审计调查，对被审计单位所执行的上级主管部门有关财政收支、财务收支的规定与法律、行政法规相抵触的", .caseFact, "", .duty, "建议有关主管部门纠正"⟩
theorem rule_6bc15019d46f_26 (e : Evidence) :
    favorable (review check_6bc15019d46f_26 e) ↔ supported check_6bc15019d46f_26 e :=
  review_iff check_6bc15019d46f_26 e
example : tests check_6bc15019d46f_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第四十条（节选）　家政服务活动中，家政服务机构、家政服务人员或者用户侵犯他人合法权益的，应当依法承担相应的民事责任。
条件履责分支核对
-/
def check_473182527b7b_40 : Rule := ⟨"家政服务活动中，家政服务机构、家政服务人员或者用户侵犯他人合法权益的", .caseFact, "", .duty, "依法承担相应的民事责任"⟩
theorem rule_473182527b7b_40 (e : Evidence) :
    favorable (review check_473182527b7b_40 e) ↔ supported check_473182527b7b_40 e :=
  review_iff check_473182527b7b_40 e
example : tests check_473182527b7b_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十四条（节选）　对因城市建设等原因需要拆迁少数民族公民住房的，有关部门应当尊重其风俗习惯，给予适当照顾，妥善安置。
条件履责分支核对
-/
def check_6ff44c957235_24 : Rule := ⟨"对因城市建设等原因需要拆迁少数民族公民住房的", .caseFact, "有关部门", .duty, "尊重其风俗习惯，给予适当照顾，妥善安置"⟩
theorem rule_6ff44c957235_24 (e : Evidence) :
    favorable (review check_6ff44c957235_24 e) ↔ supported check_6ff44c957235_24 e :=
  review_iff check_6ff44c957235_24 e
example : tests check_6ff44c957235_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十三条（节选）　市、区人民政府及其发展改革、经济信息化、住房城乡建设管理等部门在安排政府投资和确定重大建设项目时，应当发挥政府投资和重大建设项目带动就业的作用，在同等条件下优先安排就业质量高和就业带动能力强的项目。
当时履责分支核对
-/
def check_cec54cbf2876_13 : Rule := ⟨"市、区人民政府及其发展改革、经济信息化、住房城乡建设管理等部门在安排政府投资和确定重大建设项目时", .atEvent, "", .duty, "发挥政府投资和重大建设项目带动就业的作用，在同等条件下优先安排就业质量高和就业带动能力强的项目"⟩
theorem rule_cec54cbf2876_13 (e : Evidence) :
    favorable (review check_cec54cbf2876_13 e) ↔ supported check_cec54cbf2876_13 e :=
  review_iff check_cec54cbf2876_13 e
example : tests check_cec54cbf2876_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十二条（节选）　企业、实行企业化管理的事业单位、社会组织无正当理由拒绝平等协商，或者因签订集体合同发生争议，双方协商解决不成的，工会可以要求当地人民政府人力资源社会保障部门依法协调处理。
条件授权分支核对
-/
def check_104aa92e6ec7_22 : Rule := ⟨"企业、实行企业化管理的事业单位、社会组织无正当理由拒绝平等协商，或者因签订集体合同发生争议，双方协商解决不成的", .caseFact, "工会", .permission, "要求当地人民政府人力资源社会保障部门依法协调处理"⟩
theorem rule_104aa92e6ec7_22 (e : Evidence) :
    favorable (review check_104aa92e6ec7_22 e) ↔ supported check_104aa92e6ec7_22 e :=
  review_iff check_104aa92e6ec7_22 e
example : tests check_104aa92e6ec7_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十条（节选）　没有规定的，可以由本单位工会或者上级工会与用人单位协商约定。
条件授权分支核对
-/
def check_104aa92e6ec7_40 : Rule := ⟨"没有规定的", .caseFact, "", .permission, "由本单位工会或者上级工会与用人单位协商约定"⟩
theorem rule_104aa92e6ec7_40 (e : Evidence) :
    favorable (review check_104aa92e6ec7_40 e) ↔ supported check_104aa92e6ec7_40 e :=
  review_iff check_104aa92e6ec7_40 e
example : tests check_104aa92e6ec7_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第五十条（节选）　侵占、挪用或者任意调拨工会财产、经费拒不返还的，工会可以向人民法院提起诉讼，要求返还，并赔偿损失。
条件授权分支核对
-/
def check_104aa92e6ec7_50 : Rule := ⟨"侵占、挪用或者任意调拨工会财产、经费拒不返还的", .caseFact, "工会", .permission, "向人民法院提起诉讼，要求返还，并赔偿损失"⟩
theorem rule_104aa92e6ec7_50 (e : Evidence) :
    favorable (review check_104aa92e6ec7_50 e) ↔ supported check_104aa92e6ec7_50 e :=
  review_iff check_104aa92e6ec7_50 e
example : tests check_104aa92e6ec7_50 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第五十五条（节选）　突发事件发生后，区人民政府应当根据突发事件相关应急预案，落实解决环境卫生作业服务人员临时居住和作业条件保障以及其他有关问题，避免对环境卫生正常维护造成重大影响。
事后履责分支核对
-/
def check_99d08ad3a950_55 : Rule := ⟨"突发事件发生后", .after, "区人民政府", .duty, "根据突发事件相关应急预案，落实解决环境卫生作业服务人员临时居住和作业条件保障以及其他有关问题，避免对环境卫生正常维护造成重大影响"⟩
theorem rule_99d08ad3a950_55 (e : Evidence) :
    favorable (review check_99d08ad3a950_55 e) ↔ supported check_99d08ad3a950_55 e :=
  review_iff check_99d08ad3a950_55 e
example : tests check_99d08ad3a950_55 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三十四条（节选）　合同履行过程中，市场价格波动超过正常幅度且合同未予约定的，合同当事人应当对合同价款的调整进行协商。
条件履责分支核对
-/
def check_0520e5e1d2ae_34 : Rule := ⟨"合同履行过程中，市场价格波动超过正常幅度且合同未予约定的", .caseFact, "合同当事人", .duty, "对合同价款的调整进行协商"⟩
theorem rule_0520e5e1d2ae_34 (e : Evidence) :
    favorable (review check_0520e5e1d2ae_34 e) ↔ supported check_0520e5e1d2ae_34 e :=
  review_iff check_0520e5e1d2ae_34 e
example : tests check_0520e5e1d2ae_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第二十条（节选）　建设工程竣工验收合格后，建设单位应当在建筑物、构筑物的明显部位镶刻建筑铭牌，标注竣工时间，建设、勘察、设计、施工、监理等单位名称和项目主要负责人姓名。
事后履责分支核对
-/
def check_d7062fcb715b_20 : Rule := ⟨"建设工程竣工验收合格后", .after, "建设单位", .duty, "在建筑物、构筑物的明显部位镶刻建筑铭牌，标注竣工时间，建设、勘察、设计、施工、监理等单位名称和项目主要负责人姓名"⟩
theorem rule_d7062fcb715b_20 (e : Evidence) :
    favorable (review check_d7062fcb715b_20 e) ↔ supported check_d7062fcb715b_20 e :=
  review_iff check_d7062fcb715b_20 e
example : tests check_d7062fcb715b_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第四十四条（节选）　当事人对区、县人民政府征兵办公室及有关行政管理部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_881baf7c18cf_44 : Rule := ⟨"当事人对区、县人民政府征兵办公室及有关行政管理部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_881baf7c18cf_44 (e : Evidence) :
    favorable (review check_881baf7c18cf_44 e) ↔ supported check_881baf7c18cf_44 e :=
  review_iff check_881baf7c18cf_44 e
example : tests check_881baf7c18cf_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第十三条（节选）　组织未成年人参加志愿服务活动的，应当符合其身心特点，落实安全保护措施，并征得其监护人同意。
条件履责分支核对
-/
def check_bfa4b7a34e12_13 : Rule := ⟨"组织未成年人参加志愿服务活动的", .caseFact, "", .duty, "符合其身心特点，落实安全保护措施，并征得其监护人同意"⟩
theorem rule_bfa4b7a34e12_13 (e : Evidence) :
    favorable (review check_bfa4b7a34e12_13 e) ↔ supported check_bfa4b7a34e12_13 e :=
  review_iff check_bfa4b7a34e12_13 e
example : tests check_bfa4b7a34e12_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十一条（节选）　基金会、社会团体、社会服务机构等非营利性组织设立登记时，符合慈善组织设立条件的，可以同步登记为慈善组织。
条件授权分支核对
-/
def check_c72788648042_11 : Rule := ⟨"基金会、社会团体、社会服务机构等非营利性组织设立登记时，符合慈善组织设立条件的", .caseFact, "", .permission, "同步登记为慈善组织"⟩
theorem rule_c72788648042_11 (e : Evidence) :
    favorable (review check_c72788648042_11 e) ↔ supported check_c72788648042_11 e :=
  review_iff check_c72788648042_11 e
example : tests check_c72788648042_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第六十三条（节选）　为慈善事业作出较大贡献的个人，因其本人或者家庭生活遇到困难，向慈善组织提出救助申请的，慈善组织应当优先予以救助。
条件履责分支核对
-/
def check_c72788648042_63 : Rule := ⟨"为慈善事业作出较大贡献的个人，因其本人或者家庭生活遇到困难，向慈善组织提出救助申请的", .caseFact, "慈善组织", .duty, "优先予以救助"⟩
theorem rule_c72788648042_63 (e : Evidence) :
    favorable (review check_c72788648042_63 e) ↔ supported check_c72788648042_63 e :=
  review_iff check_c72788648042_63 e
example : tests check_c72788648042_63 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十二条（节选）　当事人未在技术合同中订立仲裁条款，事后又未达成书面仲裁协议的，可以向人民法院提起诉讼。
条件授权分支核对
-/
def check_2c0142faf49a_22 : Rule := ⟨"当事人未在技术合同中订立仲裁条款，事后又未达成书面仲裁协议的", .caseFact, "", .permission, "向人民法院提起诉讼"⟩
theorem rule_2c0142faf49a_22 (e : Evidence) :
    favorable (review check_2c0142faf49a_22 e) ↔ supported check_2c0142faf49a_22 e :=
  review_iff check_2c0142faf49a_22 e
example : tests check_2c0142faf49a_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第十八条（节选）　当事人对拆违实施部门作出的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_074fa8033073_18 : Rule := ⟨"当事人对拆违实施部门作出的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_074fa8033073_18 (e : Evidence) :
    favorable (review check_074fa8033073_18 e) ↔ supported check_074fa8033073_18 e :=
  review_iff check_074fa8033073_18 e
example : tests check_074fa8033073_18 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十五条（节选）　经评估，不可移动文物保护价值发生明显改变的，可以依法予以升级、降级或者撤销。
条件授权分支核对
-/
def check_016c7267f7f9_15 : Rule := ⟨"经评估，不可移动文物保护价值发生明显改变的", .caseFact, "", .permission, "依法予以升级、降级或者撤销"⟩
theorem rule_016c7267f7f9_15 (e : Evidence) :
    favorable (review check_016c7267f7f9_15 e) ↔ supported check_016c7267f7f9_15 e :=
  review_iff check_016c7267f7f9_15 e
example : tests check_016c7267f7f9_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第七十二条（节选）　当事人对旅游行政管理部门以及相关行政管理部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_e522a675232f_72 : Rule := ⟨"当事人对旅游行政管理部门以及相关行政管理部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_e522a675232f_72 (e : Evidence) :
    favorable (review check_e522a675232f_72 e) ↔ supported check_e522a675232f_72 e :=
  review_iff check_e522a675232f_72 e
example : tests check_e522a675232f_72 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十一条（节选）　规划资源部门在审核建设工程设计方案时，应当就配套的无障碍设施建设要求，征询住房城乡建设管理、交通等相关部门的意见。
当时履责分支核对
-/
def check_8ffd735b1987_21 : Rule := ⟨"规划资源部门在审核建设工程设计方案时", .atEvent, "", .duty, "就配套的无障碍设施建设要求，征询住房城乡建设管理、交通等相关部门的意见"⟩
theorem rule_8ffd735b1987_21 (e : Evidence) :
    favorable (review check_8ffd735b1987_21 e) ↔ supported check_8ffd735b1987_21 e :=
  review_iff check_8ffd735b1987_21 e
example : tests check_8ffd735b1987_21 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第四十三条（节选）　基础电信业务经营者提供电信服务时，应当创造条件，为有无障碍需求的社会成员提供必要的文字和语音信息服务；
当时履责分支核对
-/
def check_8ffd735b1987_43 : Rule := ⟨"基础电信业务经营者提供电信服务时", .atEvent, "", .duty, "创造条件，为有无障碍需求的社会成员提供必要的文字和语音信息服务"⟩
theorem rule_8ffd735b1987_43 (e : Evidence) :
    favorable (review check_8ffd735b1987_43 e) ↔ supported check_8ffd735b1987_43 e :=
  review_iff check_8ffd735b1987_43 e
example : tests check_8ffd735b1987_43 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第四十四条（节选）　提供基本公共服务使用手语、盲文，以及学校开展手语、盲文教育教学的，应当使用国家通用手语、国家通用盲文。
条件履责分支核对
-/
def check_8ffd735b1987_44 : Rule := ⟨"提供基本公共服务使用手语、盲文，以及学校开展手语、盲文教育教学的", .caseFact, "", .duty, "使用国家通用手语、国家通用盲文"⟩
theorem rule_8ffd735b1987_44 (e : Evidence) :
    favorable (review check_8ffd735b1987_44 e) ↔ supported check_8ffd735b1987_44 e :=
  review_iff check_8ffd735b1987_44 e
example : tests check_8ffd735b1987_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十一条（节选）　对违反无障碍环境建设相关法律、法规规定，损害公共利益的，人民检察院可以依法提起公益诉讼。
条件授权分支核对
-/
def check_8ffd735b1987_71 : Rule := ⟨"对违反无障碍环境建设相关法律、法规规定，损害公共利益的", .caseFact, "人民检察院", .permission, "依法提起公益诉讼"⟩
theorem rule_8ffd735b1987_71 (e : Evidence) :
    favorable (review check_8ffd735b1987_71 e) ↔ supported check_8ffd735b1987_71 e :=
  review_iff check_8ffd735b1987_71 e
example : tests check_8ffd735b1987_71 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十一条（节选）　对具有法定情形，需要为未成年人指定监护人的，居民委员会、村民委员会、民政部门或者人民法院应当依法尊重未成年人的意愿，按照最有利于未成年人的原则，在依法具有监护资格的人中指定监护人。
条件履责分支核对
-/
def check_c997d5bb5253_81 : Rule := ⟨"对具有法定情形，需要为未成年人指定监护人的", .caseFact, "居民委员会、村民委员会、民政部门或者人民法院", .duty, "依法尊重未成年人的意愿，按照最有利于未成年人的原则，在依法具有监护资格的人中指定监护人"⟩
theorem rule_c997d5bb5253_81 (e : Evidence) :
    favorable (review check_c997d5bb5253_81 e) ↔ supported check_c997d5bb5253_81 e :=
  review_iff check_c997d5bb5253_81 e
example : tests check_c997d5bb5253_81 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第二十条（节选）　如遇票数相等，不能确定当选人时，应当就票数相等的人员再次投票，以得票多的当选。
当时履责分支核对
-/
def check_c9dfe2428413_20 : Rule := ⟨"如遇票数相等，不能确定当选人时", .atEvent, "", .duty, "就票数相等的人员再次投票，以得票多的当选"⟩
theorem rule_c9dfe2428413_20 (e : Evidence) :
    favorable (review check_c9dfe2428413_20 e) ↔ supported check_c9dfe2428413_20 e :=
  review_iff check_c9dfe2428413_20 e
example : tests check_c9dfe2428413_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第十五条（节选）　团体标准、企业标准的核心要素和关键技术指标达到国际、国内先进水平，实施效果显著的，可以在标准化工作奖励或者政府质量奖评选等方面予以激励。
条件授权分支核对
-/
def check_d4b3f4024383_15 : Rule := ⟨"团体标准、企业标准的核心要素和关键技术指标达到国际、国内先进水平，实施效果显著的", .caseFact, "", .permission, "在标准化工作奖励或者政府质量奖评选等方面予以激励"⟩
theorem rule_d4b3f4024383_15 (e : Evidence) :
    favorable (review check_d4b3f4024383_15 e) ↔ supported check_d4b3f4024383_15 e :=
  review_iff check_d4b3f4024383_15 e
example : tests check_d4b3f4024383_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十八条（节选）　部门档案馆和企业事业单位档案馆保管的档案，属于国家档案馆收集范围的，应当按照规定时限向国家档案馆移交。
条件履责分支核对
-/
def check_d5645e67f5b6_18 : Rule := ⟨"部门档案馆和企业事业单位档案馆保管的档案，属于国家档案馆收集范围的", .caseFact, "", .duty, "按照规定时限向国家档案馆移交"⟩
theorem rule_d5645e67f5b6_18 (e : Evidence) :
    favorable (review check_d5645e67f5b6_18 e) ↔ supported check_d5645e67f5b6_18 e :=
  review_iff check_d5645e67f5b6_18 e
example : tests check_d5645e67f5b6_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十五条（节选）　机关、团体、企业事业单位和其他组织形成的电子档案，列入档案馆收集范围或者具有其他重要价值的，应当按照规定时限向有关档案馆移交；
条件履责分支核对
-/
def check_d5645e67f5b6_45 : Rule := ⟨"机关、团体、企业事业单位和其他组织形成的电子档案，列入档案馆收集范围或者具有其他重要价值的", .caseFact, "", .duty, "按照规定时限向有关档案馆移交"⟩
theorem rule_d5645e67f5b6_45 (e : Evidence) :
    favorable (review check_d5645e67f5b6_45 e) ↔ supported check_d5645e67f5b6_45 e :=
  review_iff check_d5645e67f5b6_45 e
example : tests check_d5645e67f5b6_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五十六条（节选）　当事人对机场管理机构的具体行政行为不服的，可以依照《中华人民共和国行政复议法》的规定，向市交通港口行政管理部门申请行政复议，或者依照《中华人民共和国行政诉讼法》的规定提起行政诉讼。
条件授权分支核对
-/
def check_a263785f8cf4_56 : Rule := ⟨"当事人对机场管理机构的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》的规定，向市交通港口行政管理部门申请行政复议，或者依照《中华人民共和国行政诉讼法》的规定提起行政诉讼"⟩
theorem rule_a263785f8cf4_56 (e : Evidence) :
    favorable (review check_a263785f8cf4_56 e) ↔ supported check_a263785f8cf4_56 e :=
  review_iff check_a263785f8cf4_56 e
example : tests check_a263785f8cf4_56 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第四十六条（节选）　当事人对有关部门根据本条例作出的具体行政行为不服的，可以依照国家有关行政复议的法律、法规或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_aca421d320bd_46 : Rule := ⟨"当事人对有关部门根据本条例作出的具体行政行为不服的", .caseFact, "", .permission, "依照国家有关行政复议的法律、法规或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_aca421d320bd_46 (e : Evidence) :
    favorable (review check_aca421d320bd_46 e) ↔ supported check_aca421d320bd_46 e :=
  review_iff check_aca421d320bd_46 e
example : tests check_aca421d320bd_46 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第三十条（节选）　因不可抗力等因素需要临时取消班次的，应当事先公告，并办理乘客全额退票或者换票。
条件履责分支核对
-/
def check_8e8be50d9280_30 : Rule := ⟨"因不可抗力等因素需要临时取消班次的", .caseFact, "", .duty, "事先公告，并办理乘客全额退票或者换票"⟩
theorem rule_8e8be50d9280_30 (e : Evidence) :
    favorable (review check_8e8be50d9280_30 e) ↔ supported check_8e8be50d9280_30 e :=
  review_iff check_8e8be50d9280_30 e
example : tests check_8e8be50d9280_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第三十八条（节选）　水路运输服务经营者在从事代理业务时，必须以被代理人的名义与承运人或者托运人、收货人签订水路货物运输合同，或者向旅客出售客票。
当时履责分支核对
-/
def check_8e8be50d9280_38 : Rule := ⟨"水路运输服务经营者在从事代理业务时", .atEvent, "", .duty, "以被代理人的名义与承运人或者托运人、收货人签订水路货物运输合同，或者向旅客出售客票"⟩
theorem rule_8e8be50d9280_38 (e : Evidence) :
    favorable (review check_8e8be50d9280_38 e) ↔ supported check_8e8be50d9280_38 e :=
  review_iff check_8e8be50d9280_38 e
example : tests check_8e8be50d9280_38 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十六条（节选）　沿河新建、扩建、改建的建设项目，建设单位在建设项目立项或者申请建设许可时，应当将区域内河段的部分整治项目纳入建设项目计划并与建设项目同步实施。
当时履责分支核对
-/
def check_b15b03ef2e8b_16 : Rule := ⟨"沿河新建、扩建、改建的建设项目，建设单位在建设项目立项或者申请建设许可时", .atEvent, "", .duty, "将区域内河段的部分整治项目纳入建设项目计划并与建设项目同步实施"⟩
theorem rule_b15b03ef2e8b_16 (e : Evidence) :
    favorable (review check_b15b03ef2e8b_16 e) ↔ supported check_b15b03ef2e8b_16 e :=
  review_iff check_b15b03ef2e8b_16 e
example : tests check_b15b03ef2e8b_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十九条（节选）　经批准在河道管理范围内的建设项目施工前，建设单位应当按照河道管理权限，将施工方案报市水行政主管部门或者区河道行政主管部门审核，并在规定的界限内进行施工。
事前履责分支核对
-/
def check_b15b03ef2e8b_19 : Rule := ⟨"经批准在河道管理范围内的建设项目施工前", .before, "建设单位", .duty, "按照河道管理权限，将施工方案报市水行政主管部门或者区河道行政主管部门审核，并在规定的界限内进行施工"⟩
theorem rule_b15b03ef2e8b_19 (e : Evidence) :
    favorable (review check_b15b03ef2e8b_19 e) ↔ supported check_b15b03ef2e8b_19 e :=
  review_iff check_b15b03ef2e8b_19 e
example : tests check_b15b03ef2e8b_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十一条（节选）　需要利用河道堤顶或者平台兼做道路的，建设单位应当报市水行政主管部门或者区河道行政主管部门批准，并向土地行政管理部门办理有关手续；
条件履责分支核对
-/
def check_b15b03ef2e8b_21 : Rule := ⟨"需要利用河道堤顶或者平台兼做道路的", .caseFact, "建设单位", .duty, "报市水行政主管部门或者区河道行政主管部门批准，并向土地行政管理部门办理有关手续"⟩
theorem rule_b15b03ef2e8b_21 (e : Evidence) :
    favorable (review check_b15b03ef2e8b_21 e) ↔ supported check_b15b03ef2e8b_21 e :=
  review_iff check_b15b03ef2e8b_21 e
example : tests check_b15b03ef2e8b_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十二条（节选）　利用河道、水闸等水工程实施引清调水，改善水环境的，应当按照引清调水方案统一调度。
条件履责分支核对
-/
def check_b15b03ef2e8b_22 : Rule := ⟨"利用河道、水闸等水工程实施引清调水，改善水环境的", .caseFact, "", .duty, "按照引清调水方案统一调度"⟩
theorem rule_b15b03ef2e8b_22 (e : Evidence) :
    favorable (review check_b15b03ef2e8b_22 e) ↔ supported check_b15b03ef2e8b_22 e :=
  review_iff check_b15b03ef2e8b_22 e
example : tests check_b15b03ef2e8b_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第四十七条（节选）　当事人对河道行政主管部门或者组织的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼。
条件授权分支核对
-/
def check_b15b03ef2e8b_47 : Rule := ⟨"当事人对河道行政主管部门或者组织的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼"⟩
theorem rule_b15b03ef2e8b_47 (e : Evidence) :
    favorable (review check_b15b03ef2e8b_47 e) ↔ supported check_b15b03ef2e8b_47 e :=
  review_iff check_b15b03ef2e8b_47 e
example : tests check_b15b03ef2e8b_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第二十条（节选）　法律援助人员在办理法律援助事项时，依法调查取证和查阅、调取、复印相关资料的，本市有关部门和单位应当予以协助，并免收或者减收相关费用。
条件履责分支核对
-/
def check_3d46e120560d_20 : Rule := ⟨"法律援助人员在办理法律援助事项时，依法调查取证和查阅、调取、复印相关资料的", .caseFact, "本市有关部门和单位", .duty, "予以协助，并免收或者减收相关费用"⟩
theorem rule_3d46e120560d_20 (e : Evidence) :
    favorable (review check_3d46e120560d_20 e) ↔ supported check_3d46e120560d_20 e :=
  review_iff check_3d46e120560d_20 e
example : tests check_3d46e120560d_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十八条（节选）　经营者经营商品或者提供服务以量值作为结算依据的，应当标明法定计量单位，并配备和使用与其经营的商品或者提供的服务相适应的计量器具。
条件履责分支核对
-/
def check_f4f5dee5a30b_28 : Rule := ⟨"经营者经营商品或者提供服务以量值作为结算依据的", .caseFact, "", .duty, "标明法定计量单位，并配备和使用与其经营的商品或者提供的服务相适应的计量器具"⟩
theorem rule_f4f5dee5a30b_28 (e : Evidence) :
    favorable (review check_f4f5dee5a30b_28 e) ↔ supported check_f4f5dee5a30b_28 e :=
  review_iff check_f4f5dee5a30b_28 e
example : tests check_f4f5dee5a30b_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第十二条（节选）　申领清真标志牌的，应当根据本条例第十一条的规定，向市或者区、县民族事务行政主管部门提供相应材料。
条件履责分支核对
-/
def check_75d74e810280_12 : Rule := ⟨"申领清真标志牌的", .caseFact, "", .duty, "根据本条例第十一条的规定，向市或者区、县民族事务行政主管部门提供相应材料"⟩
theorem rule_75d74e810280_12 (e : Evidence) :
    favorable (review check_75d74e810280_12 e) ↔ supported check_75d74e810280_12 e :=
  review_iff check_75d74e810280_12 e
example : tests check_75d74e810280_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十七条（节选）　当事人对民族事务行政主管部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_75d74e810280_27 : Rule := ⟨"当事人对民族事务行政主管部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_75d74e810280_27 (e : Evidence) :
    favorable (review check_75d74e810280_27 e) ↔ supported check_75d74e810280_27 e :=
  review_iff check_75d74e810280_27 e
example : tests check_75d74e810280_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三十七条（节选）　当事人对行政部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼。
条件授权分支核对
-/
def check_467b73f31d73_37 : Rule := ⟨"当事人对行政部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼"⟩
theorem rule_467b73f31d73_37 (e : Evidence) :
    favorable (review check_467b73f31d73_37 e) ↔ supported check_467b73f31d73_37 e :=
  review_iff check_467b73f31d73_37 e
example : tests check_467b73f31d73_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十七条（节选）　最低生活保障家庭中就业年龄段、有劳动能力的成员实现就业，导致其家庭人均可支配收入发生变化，主动申报收入变化情况的，可以按照本市有关规定，在一定期限内继续享受相应的社会救助待遇。
条件授权分支核对
-/
def check_f63336d1b683_27 : Rule := ⟨"最低生活保障家庭中就业年龄段、有劳动能力的成员实现就业，导致其家庭人均可支配收入发生变化，主动申报收入变化情况的", .caseFact, "", .permission, "按照本市有关规定，在一定期限内继续享受相应的社会救助待遇"⟩
theorem rule_f63336d1b683_27 (e : Evidence) :
    favorable (review check_f63336d1b683_27 e) ↔ supported check_f63336d1b683_27 e :=
  review_iff check_f63336d1b683_27 e
example : tests check_f63336d1b683_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十九条（节选）　规划资源、住房城乡建设管理、房屋管理等部门履行编制国土空间规划或者确定土地、房屋征收范围等职责，涉及政府投资建设的粮食流通基础设施以及其他具备政策性功能的粮食流通基础设施的，应当征询市粮食物资储备部门意见。
条件履责分支核对
-/
def check_184b7bdb6999_29 : Rule := ⟨"规划资源、住房城乡建设管理、房屋管理等部门履行编制国土空间规划或者确定土地、房屋征收范围等职责，涉及政府投资建设的粮食流通基础设施以及其他具备政策性功能的粮食流通基础设施的", .caseFact, "", .duty, "征询市粮食物资储备部门意见"⟩
theorem rule_184b7bdb6999_29 (e : Evidence) :
    favorable (review check_184b7bdb6999_29 e) ↔ supported check_184b7bdb6999_29 e :=
  review_iff check_184b7bdb6999_29 e
example : tests check_184b7bdb6999_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十七条（节选）　按照本条例规定开展绿色建筑建设的，建设单位应当履行主体责任，实施绿色建筑建设全过程管理；
条件履责分支核对
-/
def check_83b95ecc25f1_17 : Rule := ⟨"按照本条例规定开展绿色建筑建设的", .caseFact, "建设单位", .duty, "履行主体责任，实施绿色建筑建设全过程管理"⟩
theorem rule_83b95ecc25f1_17 (e : Evidence) :
    favorable (review check_83b95ecc25f1_17 e) ↔ supported check_83b95ecc25f1_17 e :=
  review_iff check_83b95ecc25f1_17 e
example : tests check_83b95ecc25f1_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十九条（节选）　经营者经营商品或者提供服务以量值作为结算依据的，应当标明法定计量单位，并配备和使用与其经营或者服务项目相适应的、符合国家或者本市规定的计量器具。
条件履责分支核对
-/
def check_65e3201e740e_19 : Rule := ⟨"经营者经营商品或者提供服务以量值作为结算依据的", .caseFact, "", .duty, "标明法定计量单位，并配备和使用与其经营或者服务项目相适应的、符合国家或者本市规定的计量器具"⟩
theorem rule_65e3201e740e_19 (e : Evidence) :
    favorable (review check_65e3201e740e_19 e) ↔ supported check_65e3201e740e_19 e :=
  review_iff check_65e3201e740e_19 e
example : tests check_65e3201e740e_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五十四条（节选）　区人民政府所属的城市网格化管理机构网格监督员，在对工作责任网格进行巡查的过程中，发现道路交通违法行为的，应当及时收集证据、上报信息，并对反馈的处置结果进行核查。
条件履责分支核对
-/
def check_6554fedcb342_54 : Rule := ⟨"区人民政府所属的城市网格化管理机构网格监督员，在对工作责任网格进行巡查的过程中，发现道路交通违法行为的", .caseFact, "", .duty, "及时收集证据、上报信息，并对反馈的处置结果进行核查"⟩
theorem rule_6554fedcb342_54 (e : Evidence) :
    favorable (review check_6554fedcb342_54 e) ↔ supported check_6554fedcb342_54 e :=
  review_iff check_6554fedcb342_54 e
example : tests check_6554fedcb342_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二十四条（节选）　机动车维修经营者承接机动车二级维护、总成修理、整车修理的，应当与托修方签订维修合同，并建立维修档案，做好维修记录。
条件履责分支核对
-/
def check_2306ce51d710_24 : Rule := ⟨"机动车维修经营者承接机动车二级维护、总成修理、整车修理的", .caseFact, "", .duty, "与托修方签订维修合同，并建立维修档案，做好维修记录"⟩
theorem rule_2306ce51d710_24 (e : Evidence) :
    favorable (review check_2306ce51d710_24 e) ↔ supported check_2306ce51d710_24 e :=
  review_iff check_2306ce51d710_24 e
example : tests check_2306ce51d710_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三十七条（节选）　当事人对市交通行政管理部门、区交通行政管理部门、道路运输管理机构的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_2306ce51d710_37 : Rule := ⟨"当事人对市交通行政管理部门、区交通行政管理部门、道路运输管理机构的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_2306ce51d710_37 (e : Evidence) :
    favorable (review check_2306ce51d710_37 e) ↔ supported check_2306ce51d710_37 e :=
  review_iff check_2306ce51d710_37 e
example : tests check_2306ce51d710_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二十七条（节选）　当事人对市卫生健康行政部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_ab8a3b0368e8_27 : Rule := ⟨"当事人对市卫生健康行政部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_ab8a3b0368e8_27 (e : Evidence) :
    favorable (review check_ab8a3b0368e8_27 e) ↔ supported check_ab8a3b0368e8_27 e :=
  review_iff check_ab8a3b0368e8_27 e
example : tests check_ab8a3b0368e8_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第十三条（节选）　新建、改建铁路与既有道路、轨道交通、渡槽、航道、管线等设施交叉，或者新建、改建相关设施与既有铁路交叉的，建设单位与设施管理单位或者铁路运输企业应当就安全防护措施等进行协商，相互提供必要的便利。
条件履责分支核对
-/
def check_3e5067337c17_13 : Rule := ⟨"新建、改建铁路与既有道路、轨道交通、渡槽、航道、管线等设施交叉，或者新建、改建相关设施与既有铁路交叉的", .caseFact, "建设单位与设施管理单位或者铁路运输企业", .duty, "就安全防护措施等进行协商，相互提供必要的便利"⟩
theorem rule_3e5067337c17_13 (e : Evidence) :
    favorable (review check_3e5067337c17_13 e) ↔ supported check_3e5067337c17_13 e :=
  review_iff check_3e5067337c17_13 e
example : tests check_3e5067337c17_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第五十七条（节选）　当事人对行政主管部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_80cb2a349fed_57 : Rule := ⟨"当事人对行政主管部门的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_80cb2a349fed_57 (e : Evidence) :
    favorable (review check_80cb2a349fed_57 e) ↔ supported check_80cb2a349fed_57 e :=
  review_iff check_80cb2a349fed_57 e
example : tests check_80cb2a349fed_57 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十条（节选）　企业合并、分立、重组的，合并、分立、重组后的企业应当就集体合同继续履行事宜，与职工一方进行集体协商。
条件履责分支核对
-/
def check_1a6e6038a7bd_20 : Rule := ⟨"企业合并、分立、重组的", .caseFact, "合并、分立、重组后的企业", .duty, "就集体合同继续履行事宜，与职工一方进行集体协商"⟩
theorem rule_1a6e6038a7bd_20 (e : Evidence) :
    favorable (review check_1a6e6038a7bd_20 e) ↔ supported check_1a6e6038a7bd_20 e :=
  review_iff check_1a6e6038a7bd_20 e
example : tests check_1a6e6038a7bd_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十六条（节选）　企业违反集体合同，侵犯职工劳动权益的，工会可以依法要求企业承担责任；
条件授权分支核对
-/
def check_1a6e6038a7bd_36 : Rule := ⟨"企业违反集体合同，侵犯职工劳动权益的", .caseFact, "工会", .permission, "依法要求企业承担责任"⟩
theorem rule_1a6e6038a7bd_36 (e : Evidence) :
    favorable (review check_1a6e6038a7bd_36 e) ↔ supported check_1a6e6038a7bd_36 e :=
  review_iff check_1a6e6038a7bd_36 e
example : tests check_1a6e6038a7bd_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十条（节选）　非物质文化遗产代表性项目的代表性传承人丧失传承能力的，文化行政管理部门可以按照本条例规定的条件和程序，重新或者补充认定该项目的代表性传承人。
条件授权分支核对
-/
def check_866ab8169fa6_30 : Rule := ⟨"非物质文化遗产代表性项目的代表性传承人丧失传承能力的", .caseFact, "文化行政管理部门", .permission, "按照本条例规定的条件和程序，重新或者补充认定该项目的代表性传承人"⟩
theorem rule_866ab8169fa6_30 (e : Evidence) :
    favorable (review check_866ab8169fa6_30 e) ↔ supported check_866ab8169fa6_30 e :=
  review_iff check_866ab8169fa6_30 e
example : tests check_866ab8169fa6_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十八条（节选）　对合理利用非物质文化遗产代表性项目发展文化产业的单位和个人，符合国家文化产业发展专项资金支持方向的，在申报文化产业发展专项资金时，应当予以支持。
当时履责分支核对
-/
def check_866ab8169fa6_38 : Rule := ⟨"对合理利用非物质文化遗产代表性项目发展文化产业的单位和个人，符合国家文化产业发展专项资金支持方向的，在申报文化产业发展专项资金时", .atEvent, "", .duty, "予以支持"⟩
theorem rule_866ab8169fa6_38 (e : Evidence) :
    favorable (review check_866ab8169fa6_38 e) ↔ supported check_866ab8169fa6_38 e :=
  review_iff check_866ab8169fa6_38 e
example : tests check_866ab8169fa6_38 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十四条（节选）　市、区人大常委会监督预算执行时，可以就特定事项要求本级政府进行专项审计或者审计调查，并向人大常委会报告审计结果。
当时授权分支核对
-/
def check_9b22b1f1488f_54 : Rule := ⟨"市、区人大常委会监督预算执行时", .atEvent, "", .permission, "就特定事项要求本级政府进行专项审计或者审计调查，并向人大常委会报告审计结果"⟩
theorem rule_9b22b1f1488f_54 (e : Evidence) :
    favorable (review check_9b22b1f1488f_54 e) ↔ supported check_9b22b1f1488f_54 e :=
  review_iff check_9b22b1f1488f_54 e
example : tests check_9b22b1f1488f_54 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第十八条（节选）　因滨水公共空间贯通开放需要的建设项目，经依法优化详细规划后，可以在战略预留区内实施。
事后授权分支核对
-/
def check_4eb9d9312d05_18 : Rule := ⟨"因滨水公共空间贯通开放需要的建设项目，经依法优化详细规划后", .after, "", .permission, "在战略预留区内实施"⟩
theorem rule_4eb9d9312d05_18 (e : Evidence) :
    favorable (review check_4eb9d9312d05_18 e) ↔ supported check_4eb9d9312d05_18 e :=
  review_iff check_4eb9d9312d05_18 e
example : tests check_4eb9d9312d05_18 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十三条（节选）　用于吸收与创新的关键设备、测试仪器，单价在规定数额以下的，可以一次或者分次计入成本。
条件授权分支核对
-/
def check_c7d5c65f8696_13 : Rule := ⟨"用于吸收与创新的关键设备、测试仪器，单价在规定数额以下的", .caseFact, "", .permission, "一次或者分次计入成本"⟩
theorem rule_c7d5c65f8696_13 (e : Evidence) :
    favorable (review check_c7d5c65f8696_13 e) ↔ supported check_c7d5c65f8696_13 e :=
  review_iff check_c7d5c65f8696_13 e
example : tests check_c7d5c65f8696_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四条（节选）　本市地方性法规和政府规章中有关规定不适应临港新片区发展的，管委会应当会同市人民政府有关部门按照程序提出调整或者停止该规定在临港新片区适用的建议。
条件履责分支核对
-/
def check_cfdad18b2283_4 : Rule := ⟨"本市地方性法规和政府规章中有关规定不适应临港新片区发展的", .caseFact, "管委会", .duty, "会同市人民政府有关部门按照程序提出调整或者停止该规定在临港新片区适用的建议"⟩
theorem rule_cfdad18b2283_4 (e : Evidence) :
    favorable (review check_cfdad18b2283_4 e) ↔ supported check_cfdad18b2283_4 e :=
  review_iff check_cfdad18b2283_4 e
example : tests check_cfdad18b2283_4 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
