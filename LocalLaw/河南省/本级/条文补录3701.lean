import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第十四条（节选）　在评审科学技术奖励和技术创新奖励项目，以及审批科研开发、技术改造和高新技术产业化等财政性资金支持项目时，有关部门应当将项目是否具有或者能否产生专利技术作为评审的重要条件。
当时履责分支核对
-/
def check_7c9c807c1a6a_14 : Rule := ⟨"在评审科学技术奖励和技术创新奖励项目，以及审批科研开发、技术改造和高新技术产业化等财政性资金支持项目时", .atEvent, "有关部门", .duty, "将项目是否具有或者能否产生专利技术作为评审的重要条件"⟩
theorem rule_7c9c807c1a6a_14 (e : Evidence) :
    favorable (review check_7c9c807c1a6a_14 e) ↔ supported check_7c9c807c1a6a_14 e :=
  review_iff check_7c9c807c1a6a_14 e
example : tests check_7c9c807c1a6a_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文节选
第七条（节选）　确需修改的，应当先经省人民政府同意，依法组织修改，并按本条例第五条、第六条规定的程序报批。
条件履责分支核对
-/
def check_118ab34e5335_7 : Rule := ⟨"确需修改的", .caseFact, "", .duty, "先经省人民政府同意，依法组织修改，并按本条例第五条、第六条规定的程序报批"⟩
theorem rule_118ab34e5335_7 (e : Evidence) :
    favorable (review check_118ab34e5335_7 e) ↔ supported check_118ab34e5335_7 e :=
  review_iff check_118ab34e5335_7 e
example : tests check_118ab34e5335_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十条（节选）　因配合城市规划、道路建设或者其他市政建设项目，中小微企业经营活动受到影响或者财产被征收、征用的，县级以上人民政府及其有关部门应当帮助解决资金、建设用地等问题，并依法给予补偿。
条件履责分支核对
-/
def check_5c94361fb9ef_40 : Rule := ⟨"因配合城市规划、道路建设或者其他市政建设项目，中小微企业经营活动受到影响或者财产被征收、征用的", .caseFact, "县级以上人民政府及其有关部门", .duty, "帮助解决资金、建设用地等问题，并依法给予补偿"⟩
theorem rule_5c94361fb9ef_40 (e : Evidence) :
    favorable (review check_5c94361fb9ef_40 e) ↔ supported check_5c94361fb9ef_40 e :=
  review_iff check_5c94361fb9ef_40 e
example : tests check_5c94361fb9ef_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第十七条（节选）　在云台山景区建设控制区内，因保护景区内公共设施及居民生产生活需要，确需挖沙、取土自用的，应当在政府划定的区域内采挖。
条件履责分支核对
-/
def check_9d14d090eaf7_17 : Rule := ⟨"在云台山景区建设控制区内，因保护景区内公共设施及居民生产生活需要，确需挖沙、取土自用的", .caseFact, "", .duty, "在政府划定的区域内采挖"⟩
theorem rule_9d14d090eaf7_17 (e : Evidence) :
    favorable (review check_9d14d090eaf7_17 e) ↔ supported check_9d14d090eaf7_17 e :=
  review_iff check_9d14d090eaf7_17 e
example : tests check_9d14d090eaf7_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十条（节选）　生产者、销售者违反《中华人民共和国产品质量法》和本条例规定，产品有严重质量问题的，产品质量监督部门和有关部门可以公布该企业及其产品名称、违法事实和处理结果。
条件授权分支核对
-/
def check_b58a1ca4ad30_20 : Rule := ⟨"生产者、销售者违反《中华人民共和国产品质量法》和本条例规定，产品有严重质量问题的", .caseFact, "产品质量监督部门和有关部门", .permission, "公布该企业及其产品名称、违法事实和处理结果"⟩
theorem rule_b58a1ca4ad30_20 (e : Evidence) :
    favorable (review check_b58a1ca4ad30_20 e) ↔ supported check_b58a1ca4ad30_20 e :=
  review_iff check_b58a1ca4ad30_20 e
example : tests check_b58a1ca4ad30_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四条（节选）　由省人大常委会任免的职务，在省人大常委会会议未通过之前，任何单位不得以任何方式公布。
事前禁令分支核对
-/
def check_a3d9d05d8c08_4 : Rule := ⟨"由省人大常委会任免的职务，在省人大常委会会议未通过之前", .before, "任何单位", .ban, "以任何方式公布"⟩
theorem rule_a3d9d05d8c08_4 (e : Evidence) :
    favorable (review check_a3d9d05d8c08_4 e) ↔ supported check_a3d9d05d8c08_4 e :=
  review_iff check_a3d9d05d8c08_4 e
example : tests check_a3d9d05d8c08_4 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十一条（节选）　连续两次提名均未获通过的，不得再提名为同一职务的人选。
条件禁令分支核对
-/
def check_a3d9d05d8c08_41 : Rule := ⟨"连续两次提名均未获通过的", .caseFact, "", .ban, "再提名为同一职务的人选"⟩
theorem rule_a3d9d05d8c08_41 (e : Evidence) :
    favorable (review check_a3d9d05d8c08_41 e) ↔ supported check_a3d9d05d8c08_41 e :=
  review_iff check_a3d9d05d8c08_41 e
example : tests check_a3d9d05d8c08_41 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十七条（节选）　由省人大常委会任命的地方国家机关工作人员，任职机构名称改变的，应当提请省人大常委会重新任命；
条件履责分支核对
-/
def check_a3d9d05d8c08_47 : Rule := ⟨"由省人大常委会任命的地方国家机关工作人员，任职机构名称改变的", .caseFact, "", .duty, "提请省人大常委会重新任命"⟩
theorem rule_a3d9d05d8c08_47 (e : Evidence) :
    favorable (review check_a3d9d05d8c08_47 e) ↔ supported check_a3d9d05d8c08_47 e :=
  review_iff check_a3d9d05d8c08_47 e
example : tests check_a3d9d05d8c08_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第九条（节选）　常委会组成人员同时担任省人民代表大会专门委员会或者常委会办事机构和工作机构职务的，应当遵守专门委员会或者常委会办事机构和工作机构的工作规则和制度，积极参加相关立法、监督、视察、专题调查研究等工作和活动。
条件履责分支核对
-/
def check_f5dfc67c0671_9 : Rule := ⟨"常委会组成人员同时担任省人民代表大会专门委员会或者常委会办事机构和工作机构职务的", .caseFact, "", .duty, "遵守专门委员会或者常委会办事机构和工作机构的工作规则和制度，积极参加相关立法、监督、视察、专题调查研究等工作和活动"⟩
theorem rule_f5dfc67c0671_9 (e : Evidence) :
    favorable (review check_f5dfc67c0671_9 e) ↔ supported check_f5dfc67c0671_9 e :=
  review_iff check_f5dfc67c0671_9 e
example : tests check_f5dfc67c0671_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第二十二条（节选）　向省人民代表大会提出的地方性法规案，在省人民代表大会闭会期间，可以先向省人大常委会提出；
期间授权分支核对
-/
def check_eeb93629a5ec_22 : Rule := ⟨"向省人民代表大会提出的地方性法规案，在省人民代表大会闭会期间", .during, "", .permission, "先向省人大常委会提出"⟩
theorem rule_eeb93629a5ec_22 (e : Evidence) :
    favorable (review check_eeb93629a5ec_22 e) ↔ supported check_eeb93629a5ec_22 e :=
  review_iff check_eeb93629a5ec_22 e
example : tests check_eeb93629a5ec_22 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十五条（节选）　省人大常委会分组会议对议案或者报告进行审议时，有关部门或者单位应当派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_eeb93629a5ec_35 : Rule := ⟨"省人大常委会分组会议对议案或者报告进行审议时", .atEvent, "有关部门或者单位", .duty, "派人到会，听取意见，回答询问"⟩
theorem rule_eeb93629a5ec_35 (e : Evidence) :
    favorable (review check_eeb93629a5ec_35 e) ↔ supported check_eeb93629a5ec_35 e :=
  review_iff check_eeb93629a5ec_35 e
example : tests check_eeb93629a5ec_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十条（节选）　省人民代表大会会议举行的三十日前，省人民政府有关主管部门应当将上一年度国民经济和社会发展计划执行情况的主要内容与本年度国民经济和社会发展计划草案的初步方案，上一年度预算执行情况的主要内容与本年度预算草案的初步方案，提交省人民代表大会财政经济委员会进行初步审查。
事前履责分支核对
-/
def check_f58f26040028_40 : Rule := ⟨"省人民代表大会会议举行的三十日前", .before, "省人民政府有关主管部门", .duty, "将上一年度国民经济和社会发展计划执行情况的主要内容与本年度国民经济和社会发展计划草案的初步方案，上一年度预算执行情况的主要内容与本年度预算草案的初步方案，提交省人民代表大会财政经济委员会进行初步审查"⟩
theorem rule_f58f26040028_40 (e : Evidence) :
    favorable (review check_f58f26040028_40 e) ↔ supported check_f58f26040028_40 e :=
  review_iff check_f58f26040028_40 e
example : tests check_f58f26040028_40 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十九条（节选）　各代表团对议案和有关报告进行审议时，有关部门或者单位应当派人到会，听取意见，回答代表提出的询问。
当时履责分支核对
-/
def check_f58f26040028_59 : Rule := ⟨"各代表团对议案和有关报告进行审议时", .atEvent, "有关部门或者单位", .duty, "派人到会，听取意见，回答代表提出的询问"⟩
theorem rule_f58f26040028_59 (e : Evidence) :
    favorable (review check_f58f26040028_59 e) ↔ supported check_f58f26040028_59 e :=
  review_iff check_f58f26040028_59 e
example : tests check_f58f26040028_59 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十九条（节选）　价格检查人员执行公务时，与当事人有直接利害关系的，应当依法回避。
条件履责分支核对
-/
def check_36cc2c82e290_19 : Rule := ⟨"价格检查人员执行公务时，与当事人有直接利害关系的", .caseFact, "", .duty, "依法回避"⟩
theorem rule_36cc2c82e290_19 (e : Evidence) :
    favorable (review check_36cc2c82e290_19 e) ↔ supported check_36cc2c82e290_19 e :=
  review_iff check_36cc2c82e290_19 e
example : tests check_36cc2c82e290_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第三十条（节选）　缴存住房公积金的职工购买、建造、翻建、大修自住住房时，提取本人住房公积金账户中存储余额不足的，可以提取配偶、父母、子女的住房公积金账户中的存储余额，但需征得被提取人的书面同意，并提供被提取人的身份证明。
条件授权分支核对
-/
def check_df76a975640b_30 : Rule := ⟨"缴存住房公积金的职工购买、建造、翻建、大修自住住房时，提取本人住房公积金账户中存储余额不足的", .caseFact, "", .permission, "提取配偶、父母、子女的住房公积金账户中的存储余额，但需征得被提取人的书面同意，并提供被提取人的身份证明"⟩
theorem rule_df76a975640b_30 (e : Evidence) :
    favorable (review check_df76a975640b_30 e) ↔ supported check_df76a975640b_30 e :=
  review_iff check_df76a975640b_30 e
example : tests check_df76a975640b_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十八条（节选）　税务机关依法查询从事生产、经营的纳税人和扣缴义务人的账户开设、存款、汇款及证券交易结算资金账户和税收违法案件涉嫌人员的储蓄存款等相关信息，以及需要实施税收保全和强制执行时，银行及其他金融机构应当依法予以协助。
当时履责分支核对
-/
def check_79443357d75e_18 : Rule := ⟨"税务机关依法查询从事生产、经营的纳税人和扣缴义务人的账户开设、存款、汇款及证券交易结算资金账户和税收违法案件涉嫌人员的储蓄存款等相关信息，以及需要实施税收保全和强制执行时", .atEvent, "银行及其他金融机构", .duty, "依法予以协助"⟩
theorem rule_79443357d75e_18 (e : Evidence) :
    favorable (review check_79443357d75e_18 e) ↔ supported check_79443357d75e_18 e :=
  review_iff check_79443357d75e_18 e
example : tests check_79443357d75e_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三十六条（节选）　施工单位在改建、维修公路时未在施工路段设置明显的施工标志和安全标志，致使有关单位和个人受到财产损失和个人人身伤害的，应当依法赔偿。
条件履责分支核对
-/
def check_23b4da955db5_36 : Rule := ⟨"施工单位在改建、维修公路时未在施工路段设置明显的施工标志和安全标志，致使有关单位和个人受到财产损失和个人人身伤害的", .caseFact, "", .duty, "依法赔偿"⟩
theorem rule_23b4da955db5_36 (e : Evidence) :
    favorable (review check_23b4da955db5_36 e) ↔ supported check_23b4da955db5_36 e :=
  review_iff check_23b4da955db5_36 e
example : tests check_23b4da955db5_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十五条（节选）　因部队移防、工作调动或者生活基础变更等原因，军人子女需要转学的，转入地人民政府教育部门应当优先安排到同类同水平学校就读，并及时办理相关手续。
条件履责分支核对
-/
def check_8de74ae6bae2_35 : Rule := ⟨"因部队移防、工作调动或者生活基础变更等原因，军人子女需要转学的", .caseFact, "转入地人民政府教育部门", .duty, "优先安排到同类同水平学校就读，并及时办理相关手续"⟩
theorem rule_8de74ae6bae2_35 (e : Evidence) :
    favorable (review check_8de74ae6bae2_35 e) ↔ supported check_8de74ae6bae2_35 e :=
  review_iff check_8de74ae6bae2_35 e
example : tests check_8de74ae6bae2_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第二十八条（节选）　章程未作规定的，可以通过平等协商，退还土地经营权、林权或者采取出租等方式流转其土地经营权、林权。
条件授权分支核对
-/
def check_7d6005b5c16f_28 : Rule := ⟨"章程未作规定的", .caseFact, "", .permission, "通过平等协商，退还土地经营权、林权或者采取出租等方式流转其土地经营权、林权"⟩
theorem rule_7d6005b5c16f_28 (e : Evidence) :
    favorable (review check_7d6005b5c16f_28 e) ↔ supported check_7d6005b5c16f_28 e :=
  review_iff check_7d6005b5c16f_28 e
example : tests check_7d6005b5c16f_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第四十二条（节选）　被申请人违反人身安全保护令，被人民法院列入失信被执行人名单的，有关部门或者机构应当依法将其失信信息纳入社会信用信息共享平台，实施失信惩戒。
条件履责分支核对
-/
def check_88c8522c2377_42 : Rule := ⟨"被申请人违反人身安全保护令，被人民法院列入失信被执行人名单的", .caseFact, "有关部门或者机构", .duty, "依法将其失信信息纳入社会信用信息共享平台，实施失信惩戒"⟩
theorem rule_88c8522c2377_42 (e : Evidence) :
    favorable (review check_88c8522c2377_42 e) ↔ supported check_88c8522c2377_42 e :=
  review_iff check_88c8522c2377_42 e
example : tests check_88c8522c2377_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第二十二条（节选）　专项规划草案、区域规划草案在提请本级人民政府批准前或者编制部门决定前，应当送本级发展规划主管部门，与发展规划进行衔接。
事前履责分支核对
-/
def check_d8803f276de1_22 : Rule := ⟨"专项规划草案、区域规划草案在提请本级人民政府批准前或者编制部门决定前", .before, "", .duty, "送本级发展规划主管部门，与发展规划进行衔接"⟩
theorem rule_d8803f276de1_22 (e : Evidence) :
    favorable (review check_d8803f276de1_22 e) ↔ supported check_d8803f276de1_22 e :=
  review_iff check_d8803f276de1_22 e
example : tests check_d8803f276de1_22 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第四十一条（节选）　司法鉴定机构和司法鉴定人违反本条例规定，给当事人造成损害的，应当承担赔偿责任。
条件履责分支核对
-/
def check_d3a4547c00b5_41 : Rule := ⟨"司法鉴定机构和司法鉴定人违反本条例规定，给当事人造成损害的", .caseFact, "", .duty, "承担赔偿责任"⟩
theorem rule_d3a4547c00b5_41 (e : Evidence) :
    favorable (review check_d3a4547c00b5_41 e) ↔ supported check_d3a4547c00b5_41 e :=
  review_iff check_d3a4547c00b5_41 e
example : tests check_d3a4547c00b5_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十二条（节选）　代表视察时，可以向被视察单位提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_79487aff9e8d_22 : Rule := ⟨"代表视察时", .atEvent, "", .permission, "向被视察单位提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_79487aff9e8d_22 (e : Evidence) :
    favorable (review check_79487aff9e8d_22 e) ↔ supported check_79487aff9e8d_22 e :=
  review_iff check_79487aff9e8d_22 e
example : tests check_79487aff9e8d_22 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_8f72b9c1c125_50 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_8f72b9c1c125_50 (e : Evidence) :
    favorable (review check_8f72b9c1c125_50 e) ↔ supported check_8f72b9c1c125_50 e :=
  review_iff check_8f72b9c1c125_50 e
example : tests check_8f72b9c1c125_50 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十九条（节选）　土地使用权期满，土地使用者需要继续使用土地的，应当提前半年到县级以上人民政府土地管理部门申请续期，重新签订土地使用权出让合同，支付土地使用权出让金。
条件履责分支核对
-/
def check_169e13b00238_39 : Rule := ⟨"土地使用权期满，土地使用者需要继续使用土地的", .caseFact, "", .duty, "提前半年到县级以上人民政府土地管理部门申请续期，重新签订土地使用权出让合同，支付土地使用权出让金"⟩
theorem rule_169e13b00238_39 (e : Evidence) :
    favorable (review check_169e13b00238_39 e) ↔ supported check_169e13b00238_39 e :=
  review_iff check_169e13b00238_39 e
example : tests check_169e13b00238_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二十二条（节选）　在安阳殷墟建设控制地带内发现的文化遗址，经评估属于与安阳殷墟直接关联的商代重要文化遗址的，应当依法及时纳入安阳殷墟保护范围。
条件履责分支核对
-/
def check_76fb7f13717f_22 : Rule := ⟨"在安阳殷墟建设控制地带内发现的文化遗址，经评估属于与安阳殷墟直接关联的商代重要文化遗址的", .caseFact, "", .duty, "依法及时纳入安阳殷墟保护范围"⟩
theorem rule_76fb7f13717f_22 (e : Evidence) :
    favorable (review check_76fb7f13717f_22 e) ↔ supported check_76fb7f13717f_22 e :=
  review_iff check_76fb7f13717f_22 e
example : tests check_76fb7f13717f_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十五条（节选）　宗教活动场所扩建、异地重建的，应当按照国家和本条例规定的筹备设立宗教活动场所的程序办理。
条件履责分支核对
-/
def check_8ac7202f8442_25 : Rule := ⟨"宗教活动场所扩建、异地重建的", .caseFact, "", .duty, "按照国家和本条例规定的筹备设立宗教活动场所的程序办理"⟩
theorem rule_8ac7202f8442_25 (e : Evidence) :
    favorable (review check_8ac7202f8442_25 e) ↔ supported check_8ac7202f8442_25 e :=
  review_iff check_8ac7202f8442_25 e
example : tests check_8ac7202f8442_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十八条（节选）　景区内已有宗教活动场所的，其所在地的县级以上人民政府应当协调、处理宗教活动场所与景区管理组织及园林、林业、文物、旅游等方面的利益关系，维护宗教活动场所、宗教教职人员和信教公民的合法权益，保护正常宗教活动。
条件履责分支核对
-/
def check_8ac7202f8442_28 : Rule := ⟨"景区内已有宗教活动场所的", .caseFact, "其所在地的县级以上人民政府", .duty, "协调、处理宗教活动场所与景区管理组织及园林、林业、文物、旅游等方面的利益关系，维护宗教活动场所、宗教教职人员和信教公民的合法权益，保护正常宗教活动"⟩
theorem rule_8ac7202f8442_28 (e : Evidence) :
    favorable (review check_8ac7202f8442_28 e) ↔ supported check_8ac7202f8442_28 e :=
  review_iff check_8ac7202f8442_28 e
example : tests check_8ac7202f8442_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十九条（节选）　景区或者游览参观点内有宗教活动场所的，确定门票价格时，应当听取主管的人民政府宗教事务部门、相关宗教团体、宗教活动场所及有关方面的意见。
当时履责分支核对
-/
def check_8ac7202f8442_29 : Rule := ⟨"景区或者游览参观点内有宗教活动场所的，确定门票价格时", .atEvent, "", .duty, "听取主管的人民政府宗教事务部门、相关宗教团体、宗教活动场所及有关方面的意见"⟩
theorem rule_8ac7202f8442_29 (e : Evidence) :
    favorable (review check_8ac7202f8442_29 e) ↔ supported check_8ac7202f8442_29 e :=
  review_iff check_8ac7202f8442_29 e
example : tests check_8ac7202f8442_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第十九条（节选）　县级人民政府在建设和撤并农村学校时，应当根据需要，在交通不便或者偏远的农村保留必要的教学点,方便学生就学。
当时履责分支核对
-/
def check_4f5560a58513_19 : Rule := ⟨"县级人民政府在建设和撤并农村学校时", .atEvent, "", .duty, "根据需要，在交通不便或者偏远的农村保留必要的教学点,方便学生就学"⟩
theorem rule_4f5560a58513_19 (e : Evidence) :
    favorable (review check_4f5560a58513_19 e) ↔ supported check_4f5560a58513_19 e :=
  review_iff check_4f5560a58513_19 e
example : tests check_4f5560a58513_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十二条（节选）　乡镇企业依法实行民主管理，投资者在确定企业经营管理制度和企业负责人，作出重大经营和决定职工工资、生活福利、劳动保护、劳动安全等重大问题时，应当听取本企业工会或者职工的意见，实施情况定期向职工公布，接受职工监督。
当时履责分支核对
-/
def check_40d2b33f9872_12 : Rule := ⟨"乡镇企业依法实行民主管理，投资者在确定企业经营管理制度和企业负责人，作出重大经营和决定职工工资、生活福利、劳动保护、劳动安全等重大问题时", .atEvent, "", .duty, "听取本企业工会或者职工的意见，实施情况定期向职工公布，接受职工监督"⟩
theorem rule_40d2b33f9872_12 (e : Evidence) :
    favorable (review check_40d2b33f9872_12 e) ↔ supported check_40d2b33f9872_12 e :=
  review_iff check_40d2b33f9872_12 e
example : tests check_40d2b33f9872_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十一条（节选）　代表在出席本级人民代表大会会议前，应当通过走访、视察、调研、座谈等多种方式听取人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备。
事前履责分支核对
-/
def check_f1c7849e8b92_11 : Rule := ⟨"代表在出席本级人民代表大会会议前", .before, "", .duty, "通过走访、视察、调研、座谈等多种方式听取人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备"⟩
theorem rule_f1c7849e8b92_11 (e : Evidence) :
    favorable (review check_f1c7849e8b92_11 e) ↔ supported check_f1c7849e8b92_11 e :=
  review_iff check_f1c7849e8b92_11 e
example : tests check_f1c7849e8b92_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十四条（节选）　提出议案的部分代表要求撤回，另一部分代表坚持提出且符合法定人数的，会议应当继续对该项议案的审议。
条件履责分支核对
-/
def check_f1c7849e8b92_14 : Rule := ⟨"提出议案的部分代表要求撤回，另一部分代表坚持提出且符合法定人数的", .caseFact, "会议", .duty, "继续对该项议案的审议"⟩
theorem rule_f1c7849e8b92_14 (e : Evidence) :
    favorable (review check_f1c7849e8b92_14 e) ↔ supported check_f1c7849e8b92_14 e :=
  review_iff check_f1c7849e8b92_14 e
example : tests check_f1c7849e8b92_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_e172c3ca7463_50 : Rule := ⟨"如遇票数相等不能确定当选人时", .atEvent, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_e172c3ca7463_50 (e : Evidence) :
    favorable (review check_e172c3ca7463_50 e) ↔ supported check_e172c3ca7463_50 e :=
  review_iff check_e172c3ca7463_50 e
example : tests check_e172c3ca7463_50 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第二十四条（节选）　农业科研单位和有关学校的科技人员从事农业技术推广工作的，在评定职称时，应当将他们从事农业技术推广工作的实绩作为考核的重要内容。
当时履责分支核对
-/
def check_961dcc051eac_24 : Rule := ⟨"农业科研单位和有关学校的科技人员从事农业技术推广工作的，在评定职称时", .atEvent, "", .duty, "将他们从事农业技术推广工作的实绩作为考核的重要内容"⟩
theorem rule_961dcc051eac_24 (e : Evidence) :
    favorable (review check_961dcc051eac_24 e) ↔ supported check_961dcc051eac_24 e :=
  review_iff check_961dcc051eac_24 e
example : tests check_961dcc051eac_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第三十条（节选）　国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_139da42093eb_30 : Rule := ⟨"国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "县级以上人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_139da42093eb_30 (e : Evidence) :
    favorable (review check_139da42093eb_30 e) ↔ supported check_139da42093eb_30 e :=
  review_iff check_139da42093eb_30 e
example : tests check_139da42093eb_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十四条（节选）　人民代表大会常务委员会会议审议议案和有关报告时，本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_139da42093eb_54 : Rule := ⟨"人民代表大会常务委员会会议审议议案和有关报告时", .atEvent, "本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_139da42093eb_54 (e : Evidence) :
    favorable (review check_139da42093eb_54 e) ↔ supported check_139da42093eb_54 e :=
  review_iff check_139da42093eb_54 e
example : tests check_139da42093eb_54 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第四十五条（节选）　未纳入近期建设或改造计划，确需进行企业、公益事业、公共服务设施、住宅建设的，必须依法办理建设工程规划许可证。
条件履责分支核对
-/
def check_dfa23be1148e_45 : Rule := ⟨"未纳入近期建设或改造计划，确需进行企业、公益事业、公共服务设施、住宅建设的", .caseFact, "", .duty, "依法办理建设工程规划许可证"⟩
theorem rule_dfa23be1148e_45 (e : Evidence) :
    favorable (review check_dfa23be1148e_45 e) ↔ supported check_dfa23be1148e_45 e :=
  review_iff check_dfa23be1148e_45 e
example : tests check_dfa23be1148e_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第六十八条（节选）　城乡规划主管部门、有关执法部门或者机构、乡镇人民政府对违法建设的举报或者控告，属于本部门职责范围的，应当及时受理，依法进行核实、处理，并公开核查处理结果；
条件履责分支核对
-/
def check_dfa23be1148e_68 : Rule := ⟨"城乡规划主管部门、有关执法部门或者机构、乡镇人民政府对违法建设的举报或者控告，属于本部门职责范围的", .caseFact, "", .duty, "及时受理，依法进行核实、处理，并公开核查处理结果"⟩
theorem rule_dfa23be1148e_68 (e : Evidence) :
    favorable (review check_dfa23be1148e_68 e) ↔ supported check_dfa23be1148e_68 e :=
  review_iff check_dfa23be1148e_68 e
example : tests check_dfa23be1148e_68 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第三十一条（节选）　女方丧失生育能力的，在离婚处理子女抚养问题时，应当在最有利于未成年子女的条件下，优先考虑女方的抚养要求。
当时履责分支核对
-/
def check_cdbfca7e26ee_31 : Rule := ⟨"女方丧失生育能力的，在离婚处理子女抚养问题时", .atEvent, "", .duty, "在最有利于未成年子女的条件下，优先考虑女方的抚养要求"⟩
theorem rule_cdbfca7e26ee_31 (e : Evidence) :
    favorable (review check_cdbfca7e26ee_31 e) ↔ supported check_cdbfca7e26ee_31 e :=
  review_iff check_cdbfca7e26ee_31 e
example : tests check_cdbfca7e26ee_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十条（节选）　使用国有资金、国家融资、国际组织或外国政府资金的项目，符合本办法第十一条规定的，必须进行招标。
条件履责分支核对
-/
def check_25a91bd07b24_10 : Rule := ⟨"使用国有资金、国家融资、国际组织或外国政府资金的项目，符合本办法第十一条规定的", .caseFact, "", .duty, "进行招标"⟩
theorem rule_25a91bd07b24_10 (e : Evidence) :
    favorable (review check_25a91bd07b24_10 e) ↔ supported check_25a91bd07b24_10 e :=
  review_iff check_25a91bd07b24_10 e
example : tests check_25a91bd07b24_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第二十三条（节选）　候选人放弃被选举权或者被依法取消候选人资格，造成候选人等于或者少于应选名额的，应当从原被提名候选人中按照推选结果依次递补。
条件履责分支核对
-/
def check_d0c5150030bb_23 : Rule := ⟨"候选人放弃被选举权或者被依法取消候选人资格，造成候选人等于或者少于应选名额的", .caseFact, "", .duty, "从原被提名候选人中按照推选结果依次递补"⟩
theorem rule_d0c5150030bb_23 (e : Evidence) :
    favorable (review check_d0c5150030bb_23 e) ↔ supported check_d0c5150030bb_23 e :=
  review_iff check_d0c5150030bb_23 e
example : tests check_d0c5150030bb_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十七条（节选）　由铁路、公路和城市园林等部门营造和管理的护路林和城镇林木，需要更新采伐的，应当分别由铁路、公路和城建等主管部门依照国家有关规定审核发放林木采伐许可证。
条件履责分支核对
-/
def check_e22dfacb51db_37 : Rule := ⟨"由铁路、公路和城市园林等部门营造和管理的护路林和城镇林木，需要更新采伐的", .caseFact, "", .duty, "分别由铁路、公路和城建等主管部门依照国家有关规定审核发放林木采伐许可证"⟩
theorem rule_e22dfacb51db_37 (e : Evidence) :
    favorable (review check_e22dfacb51db_37 e) ↔ supported check_e22dfacb51db_37 e :=
  review_iff check_e22dfacb51db_37 e
example : tests check_e22dfacb51db_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第四十七条（节选）　在办理案件的过程中，应当根据残疾人的特殊困难，给予照顾，提供方便。
期间履责分支核对
-/
def check_69a281abd2c7_47 : Rule := ⟨"在办理案件的过程中", .during, "", .duty, "根据残疾人的特殊困难，给予照顾，提供方便"⟩
theorem rule_69a281abd2c7_47 (e : Evidence) :
    favorable (review check_69a281abd2c7_47 e) ↔ supported check_69a281abd2c7_47 e :=
  review_iff check_69a281abd2c7_47 e
example : tests check_69a281abd2c7_47 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第十三条（节选）　有关基础设施建设、城镇建设、公共服务设施建设、矿产资源开发、土地开发整理、旅游开发以及产业集聚区、各类工业园区建设等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在报请审批前征求本级人民政府水行政主管部门的意见。
条件履责分支核对
-/
def check_2b68b592b27e_13 : Rule := ⟨"有关基础设施建设、城镇建设、公共服务设施建设、矿产资源开发、土地开发整理、旅游开发以及产业集聚区、各类工业园区建设等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "在规划中提出水土流失预防和治理的对策和措施，并在报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_2b68b592b27e_13 (e : Evidence) :
    favorable (review check_2b68b592b27e_13 e) ↔ supported check_2b68b592b27e_13 e :=
  review_iff check_2b68b592b27e_13 e
example : tests check_2b68b592b27e_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十三条（节选）　从事工程建设，占用农业灌溉水源、灌排工程设施，或者对原有灌溉用水、供水水源有不利影响的，建设单位应当事先报有管辖权的水行政主管部门批准，并采取相应的补救措施；
条件履责分支核对
-/
def check_3241d34b8d9a_23 : Rule := ⟨"从事工程建设，占用农业灌溉水源、灌排工程设施，或者对原有灌溉用水、供水水源有不利影响的", .caseFact, "建设单位", .duty, "事先报有管辖权的水行政主管部门批准，并采取相应的补救措施"⟩
theorem rule_3241d34b8d9a_23 (e : Evidence) :
    favorable (review check_3241d34b8d9a_23 e) ↔ supported check_3241d34b8d9a_23 e :=
  review_iff check_3241d34b8d9a_23 e
example : tests check_3241d34b8d9a_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十七条（节选）　广告经营者、发布者在发布广告时，应当查验种子生产者或者经营者提供的营业执照、种子生产许可证或者经营许可证，以及该品种的审定证明。
当时履责分支核对
-/
def check_58f859f8a158_17 : Rule := ⟨"广告经营者、发布者在发布广告时", .atEvent, "", .duty, "查验种子生产者或者经营者提供的营业执照、种子生产许可证或者经营许可证，以及该品种的审定证明"⟩
theorem rule_58f859f8a158_17 (e : Evidence) :
    favorable (review check_58f859f8a158_17 e) ↔ supported check_58f859f8a158_17 e :=
  review_iff check_58f859f8a158_17 e
example : tests check_58f859f8a158_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第八条（节选）　各级国家机关在处理涉及少数民族的特殊问题时，应当与少数民族的代表和有关部门充分协商，按照国家有关法律和政策妥善处理。
当时履责分支核对
-/
def check_07f843d22685_8 : Rule := ⟨"各级国家机关在处理涉及少数民族的特殊问题时", .atEvent, "", .duty, "与少数民族的代表和有关部门充分协商，按照国家有关法律和政策妥善处理"⟩
theorem rule_07f843d22685_8 (e : Evidence) :
    favorable (review check_07f843d22685_8 e) ↔ supported check_07f843d22685_8 e :=
  review_iff check_07f843d22685_8 e
example : tests check_07f843d22685_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十三条（节选）　工伤职工经劳动能力再次鉴定，鉴定结论发生变化的，应当按照再次鉴定结论享受相应待遇，享受待遇的起始时间为原鉴定时间的次月。
条件履责分支核对
-/
def check_8c347c7af640_43 : Rule := ⟨"工伤职工经劳动能力再次鉴定，鉴定结论发生变化的", .caseFact, "", .duty, "按照再次鉴定结论享受相应待遇，享受待遇的起始时间为原鉴定时间的次月"⟩
theorem rule_8c347c7af640_43 (e : Evidence) :
    favorable (review check_8c347c7af640_43 e) ↔ supported check_8c347c7af640_43 e :=
  review_iff check_8c347c7af640_43 e
example : tests check_8c347c7af640_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十条（节选）　负有保护开封城墙职责的部门和单位，接到举报后，应当依法及时查处。
事后履责分支核对
-/
def check_56719b7be624_10 : Rule := ⟨"负有保护开封城墙职责的部门和单位，接到举报后", .after, "", .duty, "依法及时查处"⟩
theorem rule_56719b7be624_10 (e : Evidence) :
    favorable (review check_56719b7be624_10 e) ↔ supported check_56719b7be624_10 e :=
  review_iff check_56719b7be624_10 e
example : tests check_56719b7be624_10 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十九条（节选）　公民、法人和其他组织在贫困地区兴办符合国家和省产业政策的扶贫开发项目，带动贫困群众脱贫增收的，相关部门应当依照国家有关规定优先给予税收优惠、社会保险补贴、职业培训补贴、贷款贴息，并依照有关规定减免行政事业性收费。
条件履责分支核对
-/
def check_67d22869f36d_39 : Rule := ⟨"公民、法人和其他组织在贫困地区兴办符合国家和省产业政策的扶贫开发项目，带动贫困群众脱贫增收的", .caseFact, "相关部门", .duty, "依照国家有关规定优先给予税收优惠、社会保险补贴、职业培训补贴、贷款贴息，并依照有关规定减免行政事业性收费"⟩
theorem rule_67d22869f36d_39 (e : Evidence) :
    favorable (review check_67d22869f36d_39 e) ↔ supported check_67d22869f36d_39 e :=
  review_iff check_67d22869f36d_39 e
example : tests check_67d22869f36d_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十七条（节选）　经认定登记的技术合同，当事人协商一致予以变更、解除的，应当向原技术合同登记机构办理变更或注销手续。
条件履责分支核对
-/
def check_d08c58887238_17 : Rule := ⟨"经认定登记的技术合同，当事人协商一致予以变更、解除的", .caseFact, "", .duty, "向原技术合同登记机构办理变更或注销手续"⟩
theorem rule_d08c58887238_17 (e : Evidence) :
    favorable (review check_d08c58887238_17 e) ↔ supported check_d08c58887238_17 e :=
  review_iff check_d08c58887238_17 e
example : tests check_d08c58887238_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第四十四条（节选）　审计机关聘请的专业人员或者委托的社会中介机构在政府投资建设项目审计中，违反有关法律、法规和本条例规定的，有关主管部门或者司法机关应当依法处理。
条件履责分支核对
-/
def check_53c7c4463d2e_44 : Rule := ⟨"审计机关聘请的专业人员或者委托的社会中介机构在政府投资建设项目审计中，违反有关法律、法规和本条例规定的", .caseFact, "有关主管部门或者司法机关", .duty, "依法处理"⟩
theorem rule_53c7c4463d2e_44 (e : Evidence) :
    favorable (review check_53c7c4463d2e_44 e) ↔ supported check_53c7c4463d2e_44 e :=
  review_iff check_53c7c4463d2e_44 e
example : tests check_53c7c4463d2e_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十八条（节选）　临时使用林地的，应当按照本条例第二十七条的规定支付林地补偿费、林木补偿费和缴纳森林植被恢复费，并按照土地复垦的有关规定对使用后的林地进行复垦。
条件履责分支核对
-/
def check_d27e3fa95473_28 : Rule := ⟨"临时使用林地的", .caseFact, "", .duty, "按照本条例第二十七条的规定支付林地补偿费、林木补偿费和缴纳森林植被恢复费，并按照土地复垦的有关规定对使用后的林地进行复垦"⟩
theorem rule_d27e3fa95473_28 (e : Evidence) :
    favorable (review check_d27e3fa95473_28 e) ↔ supported check_d27e3fa95473_28 e :=
  review_iff check_d27e3fa95473_28 e
example : tests check_d27e3fa95473_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第二十二条（节选）　团体标准、企业标准实施效果良好，符合地方标准要求的，可以转化为地方标准。
条件授权分支核对
-/
def check_e1751eec006a_22 : Rule := ⟨"团体标准、企业标准实施效果良好，符合地方标准要求的", .caseFact, "", .permission, "转化为地方标准"⟩
theorem rule_e1751eec006a_22 (e : Evidence) :
    favorable (review check_e1751eec006a_22 e) ↔ supported check_e1751eec006a_22 e :=
  review_iff check_e1751eec006a_22 e
example : tests check_e1751eec006a_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第三十九条（节选）　驾驶车辆进入机场范围的，应当服从机场管理机构的管理，遵守机场管理秩序，按照规定的路线、规则行驶或者停放。
条件履责分支核对
-/
def check_4f52c375c26f_39 : Rule := ⟨"驾驶车辆进入机场范围的", .caseFact, "", .duty, "服从机场管理机构的管理，遵守机场管理秩序，按照规定的路线、规则行驶或者停放"⟩
theorem rule_4f52c375c26f_39 (e : Evidence) :
    favorable (review check_4f52c375c26f_39 e) ↔ supported check_4f52c375c26f_39 e :=
  review_iff check_4f52c375c26f_39 e
example : tests check_4f52c375c26f_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第三十三条（节选）　城镇污水集中处理设施因维修而停运或者部分停运的，应当采取有效应急措施，事先向县级以上人民政府城镇排水主管部门、生态环境主管部门报告，并在规定的时限内恢复正常运行。
条件履责分支核对
-/
def check_59572cad7cb7_33 : Rule := ⟨"城镇污水集中处理设施因维修而停运或者部分停运的", .caseFact, "", .duty, "采取有效应急措施，事先向县级以上人民政府城镇排水主管部门、生态环境主管部门报告，并在规定的时限内恢复正常运行"⟩
theorem rule_59572cad7cb7_33 (e : Evidence) :
    favorable (review check_59572cad7cb7_33 e) ↔ supported check_59572cad7cb7_33 e :=
  review_iff check_59572cad7cb7_33 e
example : tests check_59572cad7cb7_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四十六条（节选）　有关行政部门在处理侵犯消费者合法权益案件时，对已经查明经营者提供的商品或者服务给消费者人身、财产造成损害的，应当督促经营者赔偿消费者损失。
条件履责分支核对
-/
def check_c45a9b0f604d_46 : Rule := ⟨"有关行政部门在处理侵犯消费者合法权益案件时，对已经查明经营者提供的商品或者服务给消费者人身、财产造成损害的", .caseFact, "", .duty, "督促经营者赔偿消费者损失"⟩
theorem rule_c45a9b0f604d_46 (e : Evidence) :
    favorable (review check_c45a9b0f604d_46 e) ↔ supported check_c45a9b0f604d_46 e :=
  review_iff check_c45a9b0f604d_46 e
example : tests check_c45a9b0f604d_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第二十二条（节选）　价格认定机构受理后，应当指定两名以上价格认定人员承办，对涉案财物进行实物查验、价格调查、分析测算等。
事后履责分支核对
-/
def check_7a7a9e3bc31f_22 : Rule := ⟨"价格认定机构受理后", .after, "", .duty, "指定两名以上价格认定人员承办，对涉案财物进行实物查验、价格调查、分析测算等"⟩
theorem rule_7a7a9e3bc31f_22 (e : Evidence) :
    favorable (review check_7a7a9e3bc31f_22 e) ↔ supported check_7a7a9e3bc31f_22 e :=
  review_iff check_7a7a9e3bc31f_22 e
example : tests check_7a7a9e3bc31f_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第四十一条（节选）　调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的，应当依法终止调解，并如实记载终止理由。
条件履责分支核对
-/
def check_2b4ffb3c0643_41 : Rule := ⟨"调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的", .caseFact, "", .duty, "依法终止调解，并如实记载终止理由"⟩
theorem rule_2b4ffb3c0643_41 (e : Evidence) :
    favorable (review check_2b4ffb3c0643_41 e) ↔ supported check_2b4ffb3c0643_41 e :=
  review_iff check_2b4ffb3c0643_41 e
example : tests check_2b4ffb3c0643_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第九条（节选）　已批准的相关规划，内容有重大调整的，应当重新进行水资源论证。
条件履责分支核对
-/
def check_4e4c26197269_9 : Rule := ⟨"已批准的相关规划，内容有重大调整的", .caseFact, "", .duty, "重新进行水资源论证"⟩
theorem rule_4e4c26197269_9 (e : Evidence) :
    favorable (review check_4e4c26197269_9 e) ↔ supported check_4e4c26197269_9 e :=
  review_iff check_4e4c26197269_9 e
example : tests check_4e4c26197269_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第二十条（节选）　劳动合同被依法确认无效，务工人员已付出劳动的，用人单位应当向务工人员支付劳动报酬。
条件履责分支核对
-/
def check_22cf6d0080c0_20 : Rule := ⟨"劳动合同被依法确认无效，务工人员已付出劳动的", .caseFact, "用人单位", .duty, "向务工人员支付劳动报酬"⟩
theorem rule_22cf6d0080c0_20 (e : Evidence) :
    favorable (review check_22cf6d0080c0_20 e) ↔ supported check_22cf6d0080c0_20 e :=
  review_iff check_22cf6d0080c0_20 e
example : tests check_22cf6d0080c0_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十二条（节选）　车辆通过有交通信号控制的交叉路口，遇有放行信号时，应当让先被放行的车辆行驶。
当时履责分支核对
-/
def check_3964195a0ce9_22 : Rule := ⟨"车辆通过有交通信号控制的交叉路口，遇有放行信号时", .atEvent, "", .duty, "让先被放行的车辆行驶"⟩
theorem rule_3964195a0ce9_22 (e : Evidence) :
    favorable (review check_3964195a0ce9_22 e) ↔ supported check_3964195a0ce9_22 e :=
  review_iff check_3964195a0ce9_22 e
example : tests check_3964195a0ce9_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第六十九条（节选）　从事非经营性危险货物运输的，应当遵守本条例有关规定。
条件履责分支核对
-/
def check_aaf8dcfed04b_69 : Rule := ⟨"从事非经营性危险货物运输的", .caseFact, "", .duty, "遵守本条例有关规定"⟩
theorem rule_aaf8dcfed04b_69 (e : Evidence) :
    favorable (review check_aaf8dcfed04b_69 e) ↔ supported check_aaf8dcfed04b_69 e :=
  review_iff check_aaf8dcfed04b_69 e
example : tests check_aaf8dcfed04b_69 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第三十二条（节选）　邮政企业、快递企业为寄件人长期、批量提供邮政服务、快递服务的，应当与寄件人签订安全协议，明确双方的安全保障义务，并按照有关规定将寄件人名单报邮政管理部门备案。
条件履责分支核对
-/
def check_4bce119aadf3_32 : Rule := ⟨"邮政企业、快递企业为寄件人长期、批量提供邮政服务、快递服务的", .caseFact, "", .duty, "与寄件人签订安全协议，明确双方的安全保障义务，并按照有关规定将寄件人名单报邮政管理部门备案"⟩
theorem rule_4bce119aadf3_32 (e : Evidence) :
    favorable (review check_4bce119aadf3_32 e) ↔ supported check_4bce119aadf3_32 e :=
  review_iff check_4bce119aadf3_32 e
example : tests check_4bce119aadf3_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第十八条（节选）　公民、法人和其他组织认为某项非物质文化遗产体现优秀传统文化，具有历史、文学、艺术、科学价值的，可以向县级以上人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的申请或者建议。
条件授权分支核对
-/
def check_29e69fa4323d_18 : Rule := ⟨"公民、法人和其他组织认为某项非物质文化遗产体现优秀传统文化，具有历史、文学、艺术、科学价值的", .caseFact, "", .permission, "向县级以上人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的申请或者建议"⟩
theorem rule_29e69fa4323d_18 (e : Evidence) :
    favorable (review check_29e69fa4323d_18 e) ↔ supported check_29e69fa4323d_18 e :=
  review_iff check_29e69fa4323d_18 e
example : tests check_29e69fa4323d_18 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十三条（节选）　县级以上人民政府审计机关研究提出下一年度审计监督重点内容和重点项目时，应当征求本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构的意见建议，并将年度预算执行审计项目计划正式文本报送本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构。
当时履责分支核对
-/
def check_cf2a0aa1c7dd_13 : Rule := ⟨"县级以上人民政府审计机关研究提出下一年度审计监督重点内容和重点项目时", .atEvent, "", .duty, "征求本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构的意见建议，并将年度预算执行审计项目计划正式文本报送本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构"⟩
theorem rule_cf2a0aa1c7dd_13 (e : Evidence) :
    favorable (review check_cf2a0aa1c7dd_13 e) ↔ supported check_cf2a0aa1c7dd_13 e :=
  review_iff check_cf2a0aa1c7dd_13 e
example : tests check_cf2a0aa1c7dd_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第二十一条（节选）　政府投资的高标准粮田建设项目经验收合格后，项目建设主管部门应当与乡（镇）人民政府办理设施产权移交手续，同时报县（市、区）人民政府农业部门备案。
事后履责分支核对
-/
def check_5a858afb2679_21 : Rule := ⟨"政府投资的高标准粮田建设项目经验收合格后", .after, "项目建设主管部门", .duty, "与乡（镇）人民政府办理设施产权移交手续，同时报县（市、区）人民政府农业部门备案"⟩
theorem rule_5a858afb2679_21 (e : Evidence) :
    favorable (review check_5a858afb2679_21 e) ↔ supported check_5a858afb2679_21 e :=
  review_iff check_5a858afb2679_21 e
example : tests check_5a858afb2679_21 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
