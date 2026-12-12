import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第十二条（节选）　现有中小学、幼儿园生均占地面积未达到设置规模和占地面积标准的，市、区人民政府应当按照中小学、幼儿园用地控制专项规划，在城镇建设改造时统筹优先解决。
条件履责分支核对
-/
def check_2b08650ee011_12 : Rule := ⟨"现有中小学、幼儿园生均占地面积未达到设置规模和占地面积标准的", .caseFact, "市、区人民政府", .duty, "按照中小学、幼儿园用地控制专项规划，在城镇建设改造时统筹优先解决"⟩
theorem rule_2b08650ee011_12 (e : Evidence) :
    favorable (review check_2b08650ee011_12 e) ↔ supported check_2b08650ee011_12 e :=
  review_iff check_2b08650ee011_12 e
example : tests check_2b08650ee011_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十六条（节选）　主席团决定将修改计划草案和预算草案的议案提交大会表决的，应当先表决修改计划草案和预算草案的议案，再就关于批准计划和预算的决议草案进行表决。
条件履责分支核对
-/
def check_553514854e2c_16 : Rule := ⟨"主席团决定将修改计划草案和预算草案的议案提交大会表决的", .caseFact, "", .duty, "先表决修改计划草案和预算草案的议案，再就关于批准计划和预算的决议草案进行表决"⟩
theorem rule_553514854e2c_16 (e : Evidence) :
    favorable (review check_553514854e2c_16 e) ↔ supported check_553514854e2c_16 e :=
  review_iff check_553514854e2c_16 e
example : tests check_553514854e2c_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第三十九条（节选）　已交付使用物业业主总人数百分之十以上的业主，因对建设单位选聘的物业服务企业的服务质量不满意，要求物业服务第三方评估机构评估的，建设单位应当委托其与业主、物业服务企业协商选定的第三方评估机构，对物业服务企业的履约情况进行评估。
条件履责分支核对
-/
def check_0d36b2fd5de1_39 : Rule := ⟨"已交付使用物业业主总人数百分之十以上的业主，因对建设单位选聘的物业服务企业的服务质量不满意，要求物业服务第三方评估机构评估的", .caseFact, "建设单位", .duty, "委托其与业主、物业服务企业协商选定的第三方评估机构，对物业服务企业的履约情况进行评估"⟩
theorem rule_0d36b2fd5de1_39 (e : Evidence) :
    favorable (review check_0d36b2fd5de1_39 e) ↔ supported check_0d36b2fd5de1_39 e :=
  review_iff check_0d36b2fd5de1_39 e
example : tests check_0d36b2fd5de1_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十二条（节选）　管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度、最长贷款期限等重大事项前，应当采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见，接受社会监督。
事前履责分支核对
-/
def check_3bb4f3e4859a_32 : Rule := ⟨"管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度、最长贷款期限等重大事项前", .before, "", .duty, "采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见，接受社会监督"⟩
theorem rule_3bb4f3e4859a_32 (e : Evidence) :
    favorable (review check_3bb4f3e4859a_32 e) ↔ supported check_3bb4f3e4859a_32 e :=
  review_iff check_3bb4f3e4859a_32 e
example : tests check_3bb4f3e4859a_32 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十八条（节选）　对重大技术成果转化形成的自主创新产品，经认定后，市、区人民政府及有关行政部门应当通过首购、订购产品，或者帮助组织首台（套）重大技术装备试验等方式予以支持。
事后履责分支核对
-/
def check_69fd8b4c0f87_38 : Rule := ⟨"对重大技术成果转化形成的自主创新产品，经认定后", .after, "市、区人民政府及有关行政部门", .duty, "通过首购、订购产品，或者帮助组织首台（套）重大技术装备试验等方式予以支持"⟩
theorem rule_69fd8b4c0f87_38 (e : Evidence) :
    favorable (review check_69fd8b4c0f87_38 e) ↔ supported check_69fd8b4c0f87_38 e :=
  review_iff check_69fd8b4c0f87_38 e
example : tests check_69fd8b4c0f87_38 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第三十三条（节选）　农村公路监督检查人员执行公务时，应当佩戴标志，持证上岗。
当时履责分支核对
-/
def check_a7603b28a18e_33 : Rule := ⟨"农村公路监督检查人员执行公务时", .atEvent, "", .duty, "佩戴标志，持证上岗"⟩
theorem rule_a7603b28a18e_33 (e : Evidence) :
    favorable (review check_a7603b28a18e_33 e) ↔ supported check_a7603b28a18e_33 e :=
  review_iff check_a7603b28a18e_33 e
example : tests check_a7603b28a18e_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十五条（节选）　经过立法后评估提出修改或者废止地方性法规的，应当对存在的主要问题、原因，以及修改的主要条文内容等，作出具体说明。
条件履责分支核对
-/
def check_6e31a4b6b7a9_75 : Rule := ⟨"经过立法后评估提出修改或者废止地方性法规的", .caseFact, "", .duty, "对存在的主要问题、原因，以及修改的主要条文内容等，作出具体说明"⟩
theorem rule_6e31a4b6b7a9_75 (e : Evidence) :
    favorable (review check_6e31a4b6b7a9_75 e) ↔ supported check_6e31a4b6b7a9_75 e :=
  review_iff check_6e31a4b6b7a9_75 e
example : tests check_6e31a4b6b7a9_75 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十五条（节选）　因公共利益需要迁移华侨祖墓的，征收部门应当告知华侨或者其在国内的眷属，并给予合理补偿或者迁置。
条件履责分支核对
-/
def check_1e1b99f27bb0_15 : Rule := ⟨"因公共利益需要迁移华侨祖墓的", .caseFact, "征收部门", .duty, "告知华侨或者其在国内的眷属，并给予合理补偿或者迁置"⟩
theorem rule_1e1b99f27bb0_15 (e : Evidence) :
    favorable (review check_1e1b99f27bb0_15 e) ↔ supported check_1e1b99f27bb0_15 e :=
  review_iff check_1e1b99f27bb0_15 e
example : tests check_1e1b99f27bb0_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二十八条（节选）　消费者在市场购买商品，其合法权益受到损害的，可以依法向场内经营者要求赔偿。
条件授权分支核对
-/
def check_6b0c94a089c5_28 : Rule := ⟨"消费者在市场购买商品，其合法权益受到损害的", .caseFact, "", .permission, "依法向场内经营者要求赔偿"⟩
theorem rule_6b0c94a089c5_28 (e : Evidence) :
    favorable (review check_6b0c94a089c5_28 e) ↔ supported check_6b0c94a089c5_28 e :=
  review_iff check_6b0c94a089c5_28 e
example : tests check_6b0c94a089c5_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十二条（节选）　确因改善基础公共设施和基本生活条件而增加面积、层数、高度的，以及确需移动房屋原址进行改建的，应当保障相邻建筑的采光、通风等权益，征得利害关系人同意。
条件履责分支核对
-/
def check_569a40208a01_42 : Rule := ⟨"确因改善基础公共设施和基本生活条件而增加面积、层数、高度的，以及确需移动房屋原址进行改建的", .caseFact, "", .duty, "保障相邻建筑的采光、通风等权益，征得利害关系人同意"⟩
theorem rule_569a40208a01_42 (e : Evidence) :
    favorable (review check_569a40208a01_42 e) ↔ supported check_569a40208a01_42 e :=
  review_iff check_569a40208a01_42 e
example : tests check_569a40208a01_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二十七条（节选）　本市行政区域内的出土文物，经考古发掘单位整理后，应当依法登记造册，妥善保管，并按照国家有关规定移交相关文物行政主管部门指定的博物馆、纪念馆或者其他国有收藏单位用于展览展示和科学研究。
事后履责分支核对
-/
def check_e5fb432bb24b_27 : Rule := ⟨"本市行政区域内的出土文物，经考古发掘单位整理后", .after, "", .duty, "依法登记造册，妥善保管，并按照国家有关规定移交相关文物行政主管部门指定的博物馆、纪念馆或者其他国有收藏单位用于展览展示和科学研究"⟩
theorem rule_e5fb432bb24b_27 (e : Evidence) :
    favorable (review check_e5fb432bb24b_27 e) ↔ supported check_e5fb432bb24b_27 e :=
  review_iff check_e5fb432bb24b_27 e
example : tests check_e5fb432bb24b_27 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第二十二条（节选）　规划、房管等有关部门和单位在办理新建居民住宅区的工程项目建设规划、房产销售和房地产广告等手续时，对申请人未能提供标准地名使用证的，应当告知到地名主管部门办理。
条件履责分支核对
-/
def check_607306b04582_22 : Rule := ⟨"规划、房管等有关部门和单位在办理新建居民住宅区的工程项目建设规划、房产销售和房地产广告等手续时，对申请人未能提供标准地名使用证的", .caseFact, "", .duty, "告知到地名主管部门办理"⟩
theorem rule_607306b04582_22 (e : Evidence) :
    favorable (review check_607306b04582_22 e) ↔ supported check_607306b04582_22 e :=
  review_iff check_607306b04582_22 e
example : tests check_607306b04582_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十四条（节选）　市绿化行政主管部门对本条例第三十三条第一、二项事项进行审批前，应当按照有关规定进行必要性和可行性论证，向社会公示并征求公众意见。
事前履责分支核对
-/
def check_6b6011b9f5ed_34 : Rule := ⟨"市绿化行政主管部门对本条例第三十三条第一、二项事项进行审批前", .before, "", .duty, "按照有关规定进行必要性和可行性论证，向社会公示并征求公众意见"⟩
theorem rule_6b6011b9f5ed_34 (e : Evidence) :
    favorable (review check_6b6011b9f5ed_34 e) ↔ supported check_6b6011b9f5ed_34 e :=
  review_iff check_6b6011b9f5ed_34 e
example : tests check_6b6011b9f5ed_34 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第五十二条（节选）　农村集体经济组织章程、村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定侵害妇女合法权益，导致社会公共利益受损的，检察机关可以发出检察建议或者依法提起公益诉讼。
条件授权分支核对
-/
def check_b4f23f7b5c93_52 : Rule := ⟨"农村集体经济组织章程、村民自治章程、村规民约，村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定侵害妇女合法权益，导致社会公共利益受损的", .caseFact, "检察机关", .permission, "发出检察建议或者依法提起公益诉讼"⟩
theorem rule_b4f23f7b5c93_52 (e : Evidence) :
    favorable (review check_b4f23f7b5c93_52 e) ↔ supported check_b4f23f7b5c93_52 e :=
  review_iff check_b4f23f7b5c93_52 e
example : tests check_b4f23f7b5c93_52 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第二十九条（节选）　旅游经营者违反本条例规定损害旅游者合法权益的，应当依法承担民事责任。
条件履责分支核对
-/
def check_8467310cf4b0_29 : Rule := ⟨"旅游经营者违反本条例规定损害旅游者合法权益的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_8467310cf4b0_29 (e : Evidence) :
    favorable (review check_8467310cf4b0_29 e) ↔ supported check_8467310cf4b0_29 e :=
  review_iff check_8467310cf4b0_29 e
example : tests check_8467310cf4b0_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第二十二条（节选）　父母处理离婚事务时，应当协商处理好涉及未成年子女的财产、受教育等权益以及抚养、探望等事宜，避免对未成年子女生活、学习和心理健康造成不利影响。
当时履责分支核对
-/
def check_5e2eff7eb2ce_22 : Rule := ⟨"父母处理离婚事务时", .atEvent, "", .duty, "协商处理好涉及未成年子女的财产、受教育等权益以及抚养、探望等事宜，避免对未成年子女生活、学习和心理健康造成不利影响"⟩
theorem rule_5e2eff7eb2ce_22 (e : Evidence) :
    favorable (review check_5e2eff7eb2ce_22 e) ↔ supported check_5e2eff7eb2ce_22 e :=
  review_iff check_5e2eff7eb2ce_22 e
example : tests check_5e2eff7eb2ce_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第二十三条（节选）　森林火灾明火扑灭后，必须对火灾现场进行全面检查，消除余火，并留有足够人员看守火场。
事后履责分支核对
-/
def check_70f6535ed6b5_23 : Rule := ⟨"森林火灾明火扑灭后", .after, "", .duty, "对火灾现场进行全面检查，消除余火，并留有足够人员看守火场"⟩
theorem rule_70f6535ed6b5_23 (e : Evidence) :
    favorable (review check_70f6535ed6b5_23 e) ↔ supported check_70f6535ed6b5_23 e :=
  review_iff check_70f6535ed6b5_23 e
example : tests check_70f6535ed6b5_23 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第二十六条（节选）　电梯装修完成后，使用单位应当组织维护保养单位对电梯进行安全性能验证，保证电梯曳引能力、制动性能、平衡系数等符合安全技术规范和相关标准要求，保障电梯安全使用。
事后履责分支核对
-/
def check_f55a0c3ff2b0_26 : Rule := ⟨"电梯装修完成后", .after, "使用单位", .duty, "组织维护保养单位对电梯进行安全性能验证，保证电梯曳引能力、制动性能、平衡系数等符合安全技术规范和相关标准要求，保障电梯安全使用"⟩
theorem rule_f55a0c3ff2b0_26 (e : Evidence) :
    favorable (review check_f55a0c3ff2b0_26 e) ↔ supported check_f55a0c3ff2b0_26 e :=
  review_iff check_f55a0c3ff2b0_26 e
example : tests check_f55a0c3ff2b0_26 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十五条（节选）　拟纳入公共信用信息目录清单的事项涉及重大利益调整或者争议较大的，市社会信用行政主管部门应当组织开展论证，听取相关群体代表、专家等方面意见。
条件履责分支核对
-/
def check_515e0fb155dc_25 : Rule := ⟨"拟纳入公共信用信息目录清单的事项涉及重大利益调整或者争议较大的", .caseFact, "市社会信用行政主管部门", .duty, "组织开展论证，听取相关群体代表、专家等方面意见"⟩
theorem rule_515e0fb155dc_25 (e : Evidence) :
    favorable (review check_515e0fb155dc_25 e) ↔ supported check_515e0fb155dc_25 e :=
  review_iff check_515e0fb155dc_25 e
example : tests check_515e0fb155dc_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第二十二条（节选）　建设、设置本条例第二十条所列设施过程中，施工设计图、施工方案确需变更，或者影响航道通航条件的客观情况发生重大变化的，建设单位应当向原申请的航道管理机构申请变更。
条件履责分支核对
-/
def check_24d951f38b16_22 : Rule := ⟨"建设、设置本条例第二十条所列设施过程中，施工设计图、施工方案确需变更，或者影响航道通航条件的客观情况发生重大变化的", .caseFact, "建设单位", .duty, "向原申请的航道管理机构申请变更"⟩
theorem rule_24d951f38b16_22 (e : Evidence) :
    favorable (review check_24d951f38b16_22 e) ↔ supported check_24d951f38b16_22 e :=
  review_iff check_24d951f38b16_22 e
example : tests check_24d951f38b16_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第二十九条（节选）　因航道等级提高，造成原有建筑物不符合通航标准和技术规范的，市、区人民政府应当制定改建或者重建的具体计划并组织实施，改建或者重建的费用按照相关规定执行。
条件履责分支核对
-/
def check_24d951f38b16_29 : Rule := ⟨"因航道等级提高，造成原有建筑物不符合通航标准和技术规范的", .caseFact, "市、区人民政府", .duty, "制定改建或者重建的具体计划并组织实施，改建或者重建的费用按照相关规定执行"⟩
theorem rule_24d951f38b16_29 (e : Evidence) :
    favorable (review check_24d951f38b16_29 e) ↔ supported check_24d951f38b16_29 e :=
  review_iff check_24d951f38b16_29 e
example : tests check_24d951f38b16_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十九条（节选）　办理机动车转移、变更、注销登记，以及办理机动车驾驶证换证、审验手续的，应当按照国家规定，将涉及的交通事故和道路交通安全违法行为处理完毕。
条件履责分支核对
-/
def check_e3b6f3942ad4_19 : Rule := ⟨"办理机动车转移、变更、注销登记，以及办理机动车驾驶证换证、审验手续的", .caseFact, "", .duty, "按照国家规定，将涉及的交通事故和道路交通安全违法行为处理完毕"⟩
theorem rule_e3b6f3942ad4_19 (e : Evidence) :
    favorable (review check_e3b6f3942ad4_19 e) ↔ supported check_e3b6f3942ad4_19 e :=
  review_iff check_e3b6f3942ad4_19 e
example : tests check_e3b6f3942ad4_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第二十四条（节选）　无法直接投递至收件人或者收件人指定的代收人时，投递人员征得收件人同意后，可以与机关、团体、企业事业单位、住宅小区、商用写字楼、学校等的收发（传达）室、物业服务企业协商代投，或者采取其他方式代投。
事后授权分支核对
-/
def check_263f170233a2_24 : Rule := ⟨"无法直接投递至收件人或者收件人指定的代收人时，投递人员征得收件人同意后", .after, "", .permission, "与机关、团体、企业事业单位、住宅小区、商用写字楼、学校等的收发（传达）室、物业服务企业协商代投，或者采取其他方式代投"⟩
theorem rule_263f170233a2_24 (e : Evidence) :
    favorable (review check_263f170233a2_24 e) ↔ supported check_263f170233a2_24 e :=
  review_iff check_263f170233a2_24 e
example : tests check_263f170233a2_24 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十五条（节选）　整修长江堤防确需吹填固基，或者整治长江河道、长江航道以及通江口门、码头、锚地等确需疏浚采砂的，应当按照规定办理相关手续。
条件履责分支核对
-/
def check_44474dc3f795_25 : Rule := ⟨"整修长江堤防确需吹填固基，或者整治长江河道、长江航道以及通江口门、码头、锚地等确需疏浚采砂的", .caseFact, "", .duty, "按照规定办理相关手续"⟩
theorem rule_44474dc3f795_25 (e : Evidence) :
    favorable (review check_44474dc3f795_25 e) ↔ supported check_44474dc3f795_25 e :=
  review_iff check_44474dc3f795_25 e
example : tests check_44474dc3f795_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第三十三条（节选）　船舶通过长江桥梁隧道水域时，应当按照航标设置和桥梁设计净空要求，在限定的航道内按照规定航速通过。
当时履责分支核对
-/
def check_0bd80b8b2bd0_33 : Rule := ⟨"船舶通过长江桥梁隧道水域时", .atEvent, "", .duty, "按照航标设置和桥梁设计净空要求，在限定的航道内按照规定航速通过"⟩
theorem rule_0bd80b8b2bd0_33 (e : Evidence) :
    favorable (review check_0bd80b8b2bd0_33 e) ↔ supported check_0bd80b8b2bd0_33 e :=
  review_iff check_0bd80b8b2bd0_33 e
example : tests check_0bd80b8b2bd0_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十一条（节选）　新建防洪堤投入使用后，水行政主管部门应当根据所在地的防洪要求和防汛情况，对是否废弃原有的防洪堤作出确认。
事后履责分支核对
-/
def check_4a06e3ccb353_11 : Rule := ⟨"新建防洪堤投入使用后", .after, "水行政主管部门", .duty, "根据所在地的防洪要求和防汛情况，对是否废弃原有的防洪堤作出确认"⟩
theorem rule_4a06e3ccb353_11 (e : Evidence) :
    favorable (review check_4a06e3ccb353_11 e) ↔ supported check_4a06e3ccb353_11 e :=
  review_iff check_4a06e3ccb353_11 e
example : tests check_4a06e3ccb353_11 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
