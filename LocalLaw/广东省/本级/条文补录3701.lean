import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十条（节选）　流域管理机构、相关县级以上人民政府水行政主管部门以及其他有关部门在制定水资源开发、利用规划和调度水资源时，应当维护流域各河段的合理流量和水库以及地下水的合理水位，维护水体的自然净化能力，保护水环境。
当时履责分支核对
-/
def check_7ddfa9096da2_20 : Rule := ⟨"流域管理机构、相关县级以上人民政府水行政主管部门以及其他有关部门在制定水资源开发、利用规划和调度水资源时", .atEvent, "", .duty, "维护流域各河段的合理流量和水库以及地下水的合理水位，维护水体的自然净化能力，保护水环境"⟩
theorem rule_7ddfa9096da2_20 (e : Evidence) :
    favorable (review check_7ddfa9096da2_20 e) ↔ supported check_7ddfa9096da2_20 e :=
  review_iff check_7ddfa9096da2_20 e
example : tests check_7ddfa9096da2_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第五十五条（节选）　符合本条例免责规定的，应当及时撤销。
条件履责分支核对
-/
def check_e065a9c9c60c_55 : Rule := ⟨"符合本条例免责规定的", .caseFact, "", .duty, "及时撤销"⟩
theorem rule_e065a9c9c60c_55 (e : Evidence) :
    favorable (review check_e065a9c9c60c_55 e) ↔ supported check_e065a9c9c60c_55 e :=
  review_iff check_e065a9c9c60c_55 e
example : tests check_e065a9c9c60c_55 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十八条（节选）　各代表团审议议案和有关报告时，有关机关应当派负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_716516e12e56_48 : Rule := ⟨"各代表团审议议案和有关报告时", .atEvent, "有关机关", .duty, "派负责人员到会，听取意见，回答询问"⟩
theorem rule_716516e12e56_48 (e : Evidence) :
    favorable (review check_716516e12e56_48 e) ↔ supported check_716516e12e56_48 e :=
  review_iff check_716516e12e56_48 e
example : tests check_716516e12e56_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第十六条（节选）　企业产品出口受到国外反倾销、反补贴或者保障措施调查的，相关企业应当做好信息搜集、整理及应诉工作，行业组织依照有关规定做好应诉组织、协调工作，并给予相关支持。
条件履责分支核对
-/
def check_ee848b5b04cf_16 : Rule := ⟨"企业产品出口受到国外反倾销、反补贴或者保障措施调查的", .caseFact, "相关企业", .duty, "做好信息搜集、整理及应诉工作，行业组织依照有关规定做好应诉组织、协调工作，并给予相关支持"⟩
theorem rule_ee848b5b04cf_16 (e : Evidence) :
    favorable (review check_ee848b5b04cf_16 e) ↔ supported check_ee848b5b04cf_16 e :=
  review_iff check_ee848b5b04cf_16 e
example : tests check_ee848b5b04cf_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十七条（节选）　利用本省财政性资金设立的高等院校、科学技术研究开发机构采取向他人转让、合作实施、作价投资等方式转化科技成果的，应当与受让方或者合作方签订投资协议，并明确无形资产投资退出方式。
条件履责分支核对
-/
def check_2f3252d08cc9_17 : Rule := ⟨"利用本省财政性资金设立的高等院校、科学技术研究开发机构采取向他人转让、合作实施、作价投资等方式转化科技成果的", .caseFact, "", .duty, "与受让方或者合作方签订投资协议，并明确无形资产投资退出方式"⟩
theorem rule_2f3252d08cc9_17 (e : Evidence) :
    favorable (review check_2f3252d08cc9_17 e) ↔ supported check_2f3252d08cc9_17 e :=
  review_iff check_2f3252d08cc9_17 e
example : tests check_2f3252d08cc9_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四十三条（节选）　利用本省财政性资金设立的高等院校、科学技术研究开发机构中担任行政职务的科技人员，对完成、转化科技成果做出重要贡献的，可以按照《中华人民共和国促进科技成果转化法》等有关规定获取奖励和报酬。
条件授权分支核对
-/
def check_2f3252d08cc9_43 : Rule := ⟨"利用本省财政性资金设立的高等院校、科学技术研究开发机构中担任行政职务的科技人员，对完成、转化科技成果做出重要贡献的", .caseFact, "", .permission, "按照《中华人民共和国促进科技成果转化法》等有关规定获取奖励和报酬"⟩
theorem rule_2f3252d08cc9_43 (e : Evidence) :
    favorable (review check_2f3252d08cc9_43 e) ↔ supported check_2f3252d08cc9_43 e :=
  review_iff check_2f3252d08cc9_43 e
example : tests check_2f3252d08cc9_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第三十七条（节选）　因城乡建设确需拆除全民阅读服务设施、出版物发行网点，或者改变其功能、用途的，应当依照相关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_ef7378746420_37 : Rule := ⟨"因城乡建设确需拆除全民阅读服务设施、出版物发行网点，或者改变其功能、用途的", .caseFact, "", .duty, "依照相关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_ef7378746420_37 (e : Evidence) :
    favorable (review check_ef7378746420_37 e) ↔ supported check_ef7378746420_37 e :=
  review_iff check_ef7378746420_37 e
example : tests check_ef7378746420_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第二十九条（节选）　捐赠人单独捐赠或者主要由捐赠人出资建设的，可以由捐赠人提出公共文化设施名称，报县级以上人民政府批准。
条件授权分支核对
-/
def check_984b277318d8_29 : Rule := ⟨"捐赠人单独捐赠或者主要由捐赠人出资建设的", .caseFact, "", .permission, "由捐赠人提出公共文化设施名称，报县级以上人民政府批准"⟩
theorem rule_984b277318d8_29 (e : Evidence) :
    favorable (review check_984b277318d8_29 e) ↔ supported check_984b277318d8_29 e :=
  review_iff check_984b277318d8_29 e
example : tests check_984b277318d8_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十六条（节选）　修建与收费公路经营管理无关的设施、超标准修建的公路经营管理设施和服务设施的费用，在核定收费标准时，应当从投资总额中扣除。
当时履责分支核对
-/
def check_98c9515980b5_36 : Rule := ⟨"修建与收费公路经营管理无关的设施、超标准修建的公路经营管理设施和服务设施的费用，在核定收费标准时", .atEvent, "", .duty, "从投资总额中扣除"⟩
theorem rule_98c9515980b5_36 (e : Evidence) :
    favorable (review check_98c9515980b5_36 e) ↔ supported check_98c9515980b5_36 e :=
  review_iff check_98c9515980b5_36 e
example : tests check_98c9515980b5_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第十五条（节选）　因国家建设需要，经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的，应当按照不低于原有规模和标准就近建设或者置换。
条件履责分支核对
-/
def check_5097f06455cc_15 : Rule := ⟨"因国家建设需要，经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的", .caseFact, "", .duty, "按照不低于原有规模和标准就近建设或者置换"⟩
theorem rule_5097f06455cc_15 (e : Evidence) :
    favorable (review check_5097f06455cc_15 e) ↔ supported check_5097f06455cc_15 e :=
  review_iff check_5097f06455cc_15 e
example : tests check_5097f06455cc_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第三十四条（节选）　实名举报人要求反馈处理情况，且有明确、有效的联系方式的，人力资源社会保障行政部门应当将处理情况答复举报人。
条件履责分支核对
-/
def check_65bb8addd3c0_34 : Rule := ⟨"实名举报人要求反馈处理情况，且有明确、有效的联系方式的", .caseFact, "人力资源社会保障行政部门", .duty, "将处理情况答复举报人"⟩
theorem rule_65bb8addd3c0_34 (e : Evidence) :
    favorable (review check_65bb8addd3c0_34 e) ↔ supported check_65bb8addd3c0_34 e :=
  review_iff check_65bb8addd3c0_34 e
example : tests check_65bb8addd3c0_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第十条（节选）　在发生自然灾害时或者境外捐赠人要求县级以上人民政府及其部门作为受赠人时，县级以上人民政府及其部门可以接受捐赠，并依照有关法律、法规规定执行。
当时授权分支核对
-/
def check_6653551a691d_10 : Rule := ⟨"在发生自然灾害时或者境外捐赠人要求县级以上人民政府及其部门作为受赠人时", .atEvent, "县级以上人民政府及其部门", .permission, "接受捐赠，并依照有关法律、法规规定执行"⟩
theorem rule_6653551a691d_10 (e : Evidence) :
    favorable (review check_6653551a691d_10 e) ↔ supported check_6653551a691d_10 e :=
  review_iff check_6653551a691d_10 e
example : tests check_6653551a691d_10 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文节选
第七条（节选）　高速公路服务区设置危险货物运输车辆停车位的，应当划定标志标线，设置警示标牌，配备必要的消防、安全防护等设施设备。
条件履责分支核对
-/
def check_65a54c1eeb4b_7 : Rule := ⟨"高速公路服务区设置危险货物运输车辆停车位的", .caseFact, "", .duty, "划定标志标线，设置警示标牌，配备必要的消防、安全防护等设施设备"⟩
theorem rule_65a54c1eeb4b_7 (e : Evidence) :
    favorable (review check_65a54c1eeb4b_7 e) ↔ supported check_65a54c1eeb4b_7 e :=
  review_iff check_65a54c1eeb4b_7 e
example : tests check_65a54c1eeb4b_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第四十三条（节选）　因违反本条例规定造成历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑损害或者存在损害风险，致使国家利益或者社会公共利益受到侵害的，检察机关可以依法提起公益诉讼。
条件授权分支核对
-/
def check_4d2c208bd80d_43 : Rule := ⟨"因违反本条例规定造成历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑损害或者存在损害风险，致使国家利益或者社会公共利益受到侵害的", .caseFact, "检察机关", .permission, "依法提起公益诉讼"⟩
theorem rule_4d2c208bd80d_43 (e : Evidence) :
    favorable (review check_4d2c208bd80d_43 e) ↔ supported check_4d2c208bd80d_43 e :=
  review_iff check_4d2c208bd80d_43 e
example : tests check_4d2c208bd80d_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第二十五条（节选）　办案机关、其他单位和个人需要对本条例第九条规定的鉴定事项进行司法鉴定的，应当依法委托司法行政部门编制名册中的司法鉴定机构进行鉴定。
条件履责分支核对
-/
def check_30a0141263f9_25 : Rule := ⟨"办案机关、其他单位和个人需要对本条例第九条规定的鉴定事项进行司法鉴定的", .caseFact, "", .duty, "依法委托司法行政部门编制名册中的司法鉴定机构进行鉴定"⟩
theorem rule_30a0141263f9_25 (e : Evidence) :
    favorable (review check_30a0141263f9_25 e) ↔ supported check_30a0141263f9_25 e :=
  review_iff check_30a0141263f9_25 e
example : tests check_30a0141263f9_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第十四条（节选）　对规范性文件进行审查，发现存在与党中央重大决策部署不相符或者与国家重大改革方向不一致问题的，应当提出意见。
条件履责分支核对
-/
def check_b392c501fc4c_14 : Rule := ⟨"对规范性文件进行审查，发现存在与党中央重大决策部署不相符或者与国家重大改革方向不一致问题的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_b392c501fc4c_14 (e : Evidence) :
    favorable (review check_b392c501fc4c_14 e) ↔ supported check_b392c501fc4c_14 e :=
  review_iff check_b392c501fc4c_14 e
example : tests check_b392c501fc4c_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十九条（节选）　制定机关收到有关的专门委员会、常务委员会工作机构提出的书面审查意见后，应当在两个月内研究提出是否修改或者废止的意见，并向有关的专门委员会、常务委员会工作机构反馈。
事后履责分支核对
-/
def check_b392c501fc4c_29 : Rule := ⟨"制定机关收到有关的专门委员会、常务委员会工作机构提出的书面审查意见后", .after, "", .duty, "在两个月内研究提出是否修改或者废止的意见，并向有关的专门委员会、常务委员会工作机构反馈"⟩
theorem rule_b392c501fc4c_29 (e : Evidence) :
    favorable (review check_b392c501fc4c_29 e) ↔ supported check_b392c501fc4c_29 e :=
  review_iff check_b392c501fc4c_29 e
example : tests check_b392c501fc4c_29 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十八条（节选）　人大常委会审议重大事项时，认为需要提交本级人民代表大会讨论、决定的，应当提请本级人民代表大会讨论、决定。
条件履责分支核对
-/
def check_5feec32a7dcd_18 : Rule := ⟨"人大常委会审议重大事项时，认为需要提交本级人民代表大会讨论、决定的", .caseFact, "", .duty, "提请本级人民代表大会讨论、决定"⟩
theorem rule_5feec32a7dcd_18 (e : Evidence) :
    favorable (review check_5feec32a7dcd_18 e) ↔ supported check_5feec32a7dcd_18 e :=
  review_iff check_5feec32a7dcd_18 e
example : tests check_5feec32a7dcd_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十条（节选）　一人同时被提名为多项职务候选人的，应当列入候选人名单，分别进行选举。
条件履责分支核对
-/
def check_de57a38d7235_40 : Rule := ⟨"一人同时被提名为多项职务候选人的", .caseFact, "", .duty, "列入候选人名单，分别进行选举"⟩
theorem rule_de57a38d7235_40 (e : Evidence) :
    favorable (review check_de57a38d7235_40 e) ↔ supported check_de57a38d7235_40 e :=
  review_iff check_de57a38d7235_40 e
example : tests check_de57a38d7235_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十九条（节选）　经营者转租其承租的摊位或者其他设施时，应当事先征得市场开办者或者市场服务管理机构的同意，并办理相关手续。
当时履责分支核对
-/
def check_a240eddbb710_19 : Rule := ⟨"经营者转租其承租的摊位或者其他设施时", .atEvent, "", .duty, "事先征得市场开办者或者市场服务管理机构的同意，并办理相关手续"⟩
theorem rule_a240eddbb710_19 (e : Evidence) :
    favorable (review check_a240eddbb710_19 e) ↔ supported check_a240eddbb710_19 e :=
  review_iff check_a240eddbb710_19 e
example : tests check_a240eddbb710_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十六条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_a9ef6a47ad76_46 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a9ef6a47ad76_46 (e : Evidence) :
    favorable (review check_a9ef6a47ad76_46 e) ↔ supported check_a9ef6a47ad76_46 e :=
  review_iff check_a9ef6a47ad76_46 e
example : tests check_a9ef6a47ad76_46 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a9ef6a47ad76_60 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a9ef6a47ad76_60 (e : Evidence) :
    favorable (review check_a9ef6a47ad76_60 e) ↔ supported check_a9ef6a47ad76_60 e :=
  review_iff check_a9ef6a47ad76_60 e
example : tests check_a9ef6a47ad76_60 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十三条（节选）　县人民政府组织编制的总体规划报送审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_af315c3996bd_13 : Rule := ⟨"县人民政府组织编制的总体规划报送审批前", .before, "", .duty, "先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_af315c3996bd_13 (e : Evidence) :
    favorable (review check_af315c3996bd_13 e) ↔ supported check_af315c3996bd_13 e :=
  review_iff check_af315c3996bd_13 e
example : tests check_af315c3996bd_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十四条（节选）　镇人民政府组织编制的总体规划报送审批前，应当先经镇人民代表大会审议，代表的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_af315c3996bd_14 : Rule := ⟨"镇人民政府组织编制的总体规划报送审批前", .before, "", .duty, "先经镇人民代表大会审议，代表的审议意见交由本级人民政府研究处理"⟩
theorem rule_af315c3996bd_14 (e : Evidence) :
    favorable (review check_af315c3996bd_14 e) ↔ supported check_af315c3996bd_14 e :=
  review_iff check_af315c3996bd_14 e
example : tests check_af315c3996bd_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十条（节选）　原租期在一年以上，承租人需要继续承租的，应当在合同终止三个月前提出，并经出租人同意，重新签订租赁合同。
条件履责分支核对
-/
def check_82befb60cb79_10 : Rule := ⟨"原租期在一年以上，承租人需要继续承租的", .caseFact, "", .duty, "在合同终止三个月前提出，并经出租人同意，重新签订租赁合同"⟩
theorem rule_82befb60cb79_10 (e : Evidence) :
    favorable (review check_82befb60cb79_10 e) ↔ supported check_82befb60cb79_10 e :=
  review_iff check_82befb60cb79_10 e
example : tests check_82befb60cb79_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十二条（节选）　经国务院批准占用基本农田的，当地人民政府应当按照国务院的批准文件修改土地利用总体规划，并依照补充耕地方案，补充划入数量和质量相当的基本农田。
条件履责分支核对
-/
def check_7d307a6cf9f1_12 : Rule := ⟨"经国务院批准占用基本农田的", .caseFact, "当地人民政府", .duty, "按照国务院的批准文件修改土地利用总体规划，并依照补充耕地方案，补充划入数量和质量相当的基本农田"⟩
theorem rule_7d307a6cf9f1_12 (e : Evidence) :
    favorable (review check_7d307a6cf9f1_12 e) ↔ supported check_7d307a6cf9f1_12 e :=
  review_iff check_7d307a6cf9f1_12 e
example : tests check_7d307a6cf9f1_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十三条（节选）　用地单位对基本农田保护区内受损害的农田水利等设施未予修复或者毁坏种植条件未能恢复的，受损害的单位和个人可以要求用地单位限期修复或恢复，并赔偿所造成的实际损失。
条件授权分支核对
-/
def check_7d307a6cf9f1_13 : Rule := ⟨"用地单位对基本农田保护区内受损害的农田水利等设施未予修复或者毁坏种植条件未能恢复的", .caseFact, "受损害的单位和个人", .permission, "要求用地单位限期修复或恢复，并赔偿所造成的实际损失"⟩
theorem rule_7d307a6cf9f1_13 (e : Evidence) :
    favorable (review check_7d307a6cf9f1_13 e) ↔ supported check_7d307a6cf9f1_13 e :=
  review_iff check_7d307a6cf9f1_13 e
example : tests check_7d307a6cf9f1_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十三条（节选）　对超过标准排放大气污染物的，应当维修、加装或者更换符合要求的排放控制系统，使其符合排放标准。
条件履责分支核对
-/
def check_2365ca7868c5_43 : Rule := ⟨"对超过标准排放大气污染物的", .caseFact, "", .duty, "维修、加装或者更换符合要求的排放控制系统，使其符合排放标准"⟩
theorem rule_2365ca7868c5_43 (e : Evidence) :
    favorable (review check_2365ca7868c5_43 e) ↔ supported check_2365ca7868c5_43 e :=
  review_iff check_2365ca7868c5_43 e
example : tests check_2365ca7868c5_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第三十一条（节选）　生产经营单位将生产经营项目、场所、设备发包或者出租的，应当与承包单位、承租单位签订专门的安全生产管理协议，或者在承包合同、租赁合同中规定各自的安全生产管理职责。
条件履责分支核对
-/
def check_030df7071791_31 : Rule := ⟨"生产经营单位将生产经营项目、场所、设备发包或者出租的", .caseFact, "", .duty, "与承包单位、承租单位签订专门的安全生产管理协议，或者在承包合同、租赁合同中规定各自的安全生产管理职责"⟩
theorem rule_030df7071791_31 (e : Evidence) :
    favorable (review check_030df7071791_31 e) ↔ supported check_030df7071791_31 e :=
  review_iff check_030df7071791_31 e
example : tests check_030df7071791_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十条（节选）　符合本宗教规定的宗教教职人员以外的其他人员需要主持宗教活动的，应当经本地宗教团体认可，报地级以上市人民政府宗教事务部门备案，并参照宗教教职人员进行管理。
条件履责分支核对
-/
def check_64a6d65d61f0_30 : Rule := ⟨"符合本宗教规定的宗教教职人员以外的其他人员需要主持宗教活动的", .caseFact, "", .duty, "经本地宗教团体认可，报地级以上市人民政府宗教事务部门备案，并参照宗教教职人员进行管理"⟩
theorem rule_64a6d65d61f0_30 (e : Evidence) :
    favorable (review check_64a6d65d61f0_30 e) ↔ supported check_64a6d65d61f0_30 e :=
  review_iff check_64a6d65d61f0_30 e
example : tests check_64a6d65d61f0_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十四条（节选）　非农村集体经济组织成员的妇女，因继承房屋占用农村宅基地的，可以按照相关规定办理不动产登记。
条件授权分支核对
-/
def check_085a7ebd5578_44 : Rule := ⟨"非农村集体经济组织成员的妇女，因继承房屋占用农村宅基地的", .caseFact, "", .permission, "按照相关规定办理不动产登记"⟩
theorem rule_085a7ebd5578_44 (e : Evidence) :
    favorable (review check_085a7ebd5578_44 e) ↔ supported check_085a7ebd5578_44 e :=
  review_iff check_085a7ebd5578_44 e
example : tests check_085a7ebd5578_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十八条（节选）　夫妻一方持身份证、结婚证等证明夫妻关系的有效证件，依法向不动产登记、车辆管理单位申请查询另一方财产状况的，有关单位应当受理，并为其出具相应的书面材料。
条件履责分支核对
-/
def check_085a7ebd5578_48 : Rule := ⟨"夫妻一方持身份证、结婚证等证明夫妻关系的有效证件，依法向不动产登记、车辆管理单位申请查询另一方财产状况的", .caseFact, "有关单位", .duty, "受理，并为其出具相应的书面材料"⟩
theorem rule_085a7ebd5578_48 (e : Evidence) :
    favorable (review check_085a7ebd5578_48 e) ↔ supported check_085a7ebd5578_48 e :=
  review_iff check_085a7ebd5578_48 e
example : tests check_085a7ebd5578_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第三十条（节选）　补领、换领或者被注销后再次申领的，应当缴纳工本费，收费标准由省价格主管部门会同省财政部门制定。
条件履责分支核对
-/
def check_2445601d2c54_30 : Rule := ⟨"补领、换领或者被注销后再次申领的", .caseFact, "", .duty, "缴纳工本费，收费标准由省价格主管部门会同省财政部门制定"⟩
theorem rule_2445601d2c54_30 (e : Evidence) :
    favorable (review check_2445601d2c54_30 e) ↔ supported check_2445601d2c54_30 e :=
  review_iff check_2445601d2c54_30 e
example : tests check_2445601d2c54_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十三条（节选）　律师事务所因分立、合并，需要对原律师事务所进行变更或者注销原律师事务所、设立新律师事务所的，应当依法处理相关律师事务所的业务衔接、人员安排、资产处置、债务承担等事务，提交分立协议或者合并协议等申请材料，按照国家和省人民政府司法行政部门的有关规定办理。
条件履责分支核对
-/
def check_3f7309f9e04f_13 : Rule := ⟨"律师事务所因分立、合并，需要对原律师事务所进行变更或者注销原律师事务所、设立新律师事务所的", .caseFact, "", .duty, "依法处理相关律师事务所的业务衔接、人员安排、资产处置、债务承担等事务，提交分立协议或者合并协议等申请材料，按照国家和省人民政府司法行政部门的有关规定办理"⟩
theorem rule_3f7309f9e04f_13 (e : Evidence) :
    favorable (review check_3f7309f9e04f_13 e) ↔ supported check_3f7309f9e04f_13 e :=
  review_iff check_3f7309f9e04f_13 e
example : tests check_3f7309f9e04f_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第十三条（节选）　新发现的具有重要价值的不可移动文物，所在地文物行政主管部门在申报省级文物保护单位前，应当先征得本级人民政府同意。
事前履责分支核对
-/
def check_796684305ebc_13 : Rule := ⟨"新发现的具有重要价值的不可移动文物，所在地文物行政主管部门在申报省级文物保护单位前", .before, "", .duty, "先征得本级人民政府同意"⟩
theorem rule_796684305ebc_13 (e : Evidence) :
    favorable (review check_796684305ebc_13 e) ↔ supported check_796684305ebc_13 e :=
  review_iff check_796684305ebc_13 e
example : tests check_796684305ebc_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第六条（节选）　省、市人民政府及其有关部门在制定国民经济和社会发展规划时，应当照顾民族自治地方的特点和需要，作出适当的安排，支持民族自治地方加快发展。
当时履责分支核对
-/
def check_20b9e05bf9b0_6 : Rule := ⟨"省、市人民政府及其有关部门在制定国民经济和社会发展规划时", .atEvent, "", .duty, "照顾民族自治地方的特点和需要，作出适当的安排，支持民族自治地方加快发展"⟩
theorem rule_20b9e05bf9b0_6 (e : Evidence) :
    favorable (review check_20b9e05bf9b0_6 e) ↔ supported check_20b9e05bf9b0_6 e :=
  review_iff check_20b9e05bf9b0_6 e
example : tests check_20b9e05bf9b0_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十二条（节选）　从事照相冲印业的经营者，造成消费者胶卷、底片损坏或者丢失的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_4b7ae1f89117_22 : Rule := ⟨"从事照相冲印业的经营者，造成消费者胶卷、底片损坏或者丢失的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_4b7ae1f89117_22 (e : Evidence) :
    favorable (review check_4b7ae1f89117_22 e) ↔ supported check_4b7ae1f89117_22 e :=
  review_iff check_4b7ae1f89117_22 e
example : tests check_4b7ae1f89117_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十二条（节选）　以销售为目的制造列入中华人民共和国依法管理的计量器具目录型式批准部分的计量器具，或者对社会开展经营性修理计量器具业务的，应当依法取得制造计量器具许可证或者修理计量器具许可证。
条件履责分支核对
-/
def check_ee598fe0c04e_12 : Rule := ⟨"以销售为目的制造列入中华人民共和国依法管理的计量器具目录型式批准部分的计量器具，或者对社会开展经营性修理计量器具业务的", .caseFact, "", .duty, "依法取得制造计量器具许可证或者修理计量器具许可证"⟩
theorem rule_ee598fe0c04e_12 (e : Evidence) :
    favorable (review check_ee598fe0c04e_12 e) ↔ supported check_ee598fe0c04e_12 e :=
  review_iff check_ee598fe0c04e_12 e
example : tests check_ee598fe0c04e_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十三条（节选）　国家计量检定规程和国家其他计量技术规范有要求的，应当同时符合其要求。
条件履责分支核对
-/
def check_ee598fe0c04e_13 : Rule := ⟨"国家计量检定规程和国家其他计量技术规范有要求的", .caseFact, "", .duty, "同时符合其要求"⟩
theorem rule_ee598fe0c04e_13 (e : Evidence) :
    favorable (review check_ee598fe0c04e_13 e) ↔ supported check_ee598fe0c04e_13 e :=
  review_iff check_ee598fe0c04e_13 e
example : tests check_ee598fe0c04e_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第十四条（节选）　珠江三角洲地区地级以上市依照法定的权限制定涉及实施规划纲要的地方性法规、政府规章和其他规范性文件，或者编制产业发展规划、城乡规划、土地利用总体规划、交通规划、环境保护规划和水资源利用规划等，可能对其他地区造成影响的，应当征求所涉地区地级以上市人民政府的意见，并对意见的采纳情况作出说明，及时反馈给提出意见的地级以上市人民政府。
条件履责分支核对
-/
def check_7ac62ae1d96d_14 : Rule := ⟨"珠江三角洲地区地级以上市依照法定的权限制定涉及实施规划纲要的地方性法规、政府规章和其他规范性文件，或者编制产业发展规划、城乡规划、土地利用总体规划、交通规划、环境保护规划和水资源利用规划等，可能对其他地区造成影响的", .caseFact, "", .duty, "征求所涉地区地级以上市人民政府的意见，并对意见的采纳情况作出说明，及时反馈给提出意见的地级以上市人民政府"⟩
theorem rule_7ac62ae1d96d_14 (e : Evidence) :
    favorable (review check_7ac62ae1d96d_14 e) ↔ supported check_7ac62ae1d96d_14 e :=
  review_iff check_7ac62ae1d96d_14 e
example : tests check_7ac62ae1d96d_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第四十三条（节选）　未成年人的父母或者其他监护人违反本条例规定，不依法履行监护职责或者不正确实施家庭教育严重侵犯被监护的未成年人合法权益的，人民法院可以依据有关人员或者单位的申请，依法作出人身安全保护令或者撤销其监护人资格。
条件授权分支核对
-/
def check_b7f049e921a7_43 : Rule := ⟨"未成年人的父母或者其他监护人违反本条例规定，不依法履行监护职责或者不正确实施家庭教育严重侵犯被监护的未成年人合法权益的", .caseFact, "人民法院", .permission, "依据有关人员或者单位的申请，依法作出人身安全保护令或者撤销其监护人资格"⟩
theorem rule_b7f049e921a7_43 (e : Evidence) :
    favorable (review check_b7f049e921a7_43 e) ↔ supported check_b7f049e921a7_43 e :=
  review_iff check_b7f049e921a7_43 e
example : tests check_b7f049e921a7_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第十一条（节选）　对权属有争议的林地，暂缓列入封山育林年度计划，在争议解决前，不得从事采伐或者其他生产经营活动。
事前禁令分支核对
-/
def check_5507fd7bc510_11 : Rule := ⟨"对权属有争议的林地，暂缓列入封山育林年度计划，在争议解决前", .before, "", .ban, "从事采伐或者其他生产经营活动"⟩
theorem rule_5507fd7bc510_11 (e : Evidence) :
    favorable (review check_5507fd7bc510_11 e) ↔ supported check_5507fd7bc510_11 e :=
  review_iff check_5507fd7bc510_11 e
example : tests check_5507fd7bc510_11 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第六条（节选）　用人单位不予接受而形成争议的，工会可以支持职工向劳动争议仲裁机构申请仲裁或者向人民法院提起诉讼。
条件授权分支核对
-/
def check_b96782351f07_6 : Rule := ⟨"用人单位不予接受而形成争议的", .caseFact, "工会", .permission, "支持职工向劳动争议仲裁机构申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_b96782351f07_6 (e : Evidence) :
    favorable (review check_b96782351f07_6 e) ↔ supported check_b96782351f07_6 e :=
  review_iff check_b96782351f07_6 e
example : tests check_b96782351f07_6 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十一条（节选）　租用场地、厂房的用人单位的经营者拖欠工资逃匿的，当地政府和有关部门应当采取有效措施，及时组织相关单位和人员处理垫付临时生活费及追偿等事宜。
条件履责分支核对
-/
def check_f9550d03b971_31 : Rule := ⟨"租用场地、厂房的用人单位的经营者拖欠工资逃匿的", .caseFact, "当地政府和有关部门", .duty, "采取有效措施，及时组织相关单位和人员处理垫付临时生活费及追偿等事宜"⟩
theorem rule_f9550d03b971_31 (e : Evidence) :
    favorable (review check_f9550d03b971_31 e) ↔ supported check_f9550d03b971_31 e :=
  review_iff check_f9550d03b971_31 e
example : tests check_f9550d03b971_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第五十二条（节选）　用人单位拖欠或者克扣工资，劳动者要求工会组织协助解决的，工会组织应当代表职工与用人单位进行协商，并协助用人单位维护正常的生产、工作秩序。
条件履责分支核对
-/
def check_f9550d03b971_52 : Rule := ⟨"用人单位拖欠或者克扣工资，劳动者要求工会组织协助解决的", .caseFact, "工会组织", .duty, "代表职工与用人单位进行协商，并协助用人单位维护正常的生产、工作秩序"⟩
theorem rule_f9550d03b971_52 (e : Evidence) :
    favorable (review check_f9550d03b971_52 e) ↔ supported check_f9550d03b971_52 e :=
  review_iff check_f9550d03b971_52 e
example : tests check_f9550d03b971_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十九条（节选）　申请出境定居的归侨、侨眷在职职工，在获得前往国家或者地区的入境签证之前，符合货币分房条件的，应当与所在单位同等条件人员同等对待。
条件履责分支核对
-/
def check_a17c065ff8c9_19 : Rule := ⟨"申请出境定居的归侨、侨眷在职职工，在获得前往国家或者地区的入境签证之前，符合货币分房条件的", .caseFact, "", .duty, "与所在单位同等条件人员同等对待"⟩
theorem rule_a17c065ff8c9_19 (e : Evidence) :
    favorable (review check_a17c065ff8c9_19 e) ↔ supported check_a17c065ff8c9_19 e :=
  review_iff check_a17c065ff8c9_19 e
example : tests check_a17c065ff8c9_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第十九条（节选）　两个以上快递经营企业使用统一的商标、字号或者快递运单经营快递业务的，应当在服务质量、安全保障、业务流程、生态环保和快递从业人员权益保障等方面实行统一管理，按照统一的收费规则、投递规范等提供服务，保证经营网络的正常运转。
条件履责分支核对
-/
def check_cddbaa8c4725_19 : Rule := ⟨"两个以上快递经营企业使用统一的商标、字号或者快递运单经营快递业务的", .caseFact, "", .duty, "在服务质量、安全保障、业务流程、生态环保和快递从业人员权益保障等方面实行统一管理，按照统一的收费规则、投递规范等提供服务，保证经营网络的正常运转"⟩
theorem rule_cddbaa8c4725_19 (e : Evidence) :
    favorable (review check_cddbaa8c4725_19 e) ↔ supported check_cddbaa8c4725_19 e :=
  review_iff check_cddbaa8c4725_19 e
example : tests check_cddbaa8c4725_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第二十一条（节选）　政务服务机构对申请事项审查后不予通过的，应当出具加盖印章和注明日期的电子凭证或者书面凭证，说明理由，并告知申请人进行投诉、依法申请行政复议或者提起行政诉讼的途径和期限。
条件履责分支核对
-/
def check_dfc53b17879f_21 : Rule := ⟨"政务服务机构对申请事项审查后不予通过的", .caseFact, "", .duty, "出具加盖印章和注明日期的电子凭证或者书面凭证，说明理由，并告知申请人进行投诉、依法申请行政复议或者提起行政诉讼的途径和期限"⟩
theorem rule_dfc53b17879f_21 (e : Evidence) :
    favorable (review check_dfc53b17879f_21 e) ↔ supported check_dfc53b17879f_21 e :=
  review_iff check_dfc53b17879f_21 e
example : tests check_dfc53b17879f_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第十条（节选）　散居少数民族人口较多地方的人民政府，在制定国民经济计划和社会发展规划时，应当考虑到少数民族的特点和需要，作出有利于少数民族经济和社会发展的安排。
当时履责分支核对
-/
def check_6476eff2df5f_10 : Rule := ⟨"散居少数民族人口较多地方的人民政府，在制定国民经济计划和社会发展规划时", .atEvent, "", .duty, "考虑到少数民族的特点和需要，作出有利于少数民族经济和社会发展的安排"⟩
theorem rule_6476eff2df5f_10 (e : Evidence) :
    favorable (review check_6476eff2df5f_10 e) ↔ supported check_6476eff2df5f_10 e :=
  review_iff check_6476eff2df5f_10 e
example : tests check_6476eff2df5f_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第十九条（节选）　散居少数民族人口较集中的地方，需要兴办广播电视站、电视差转台、文化馆(站)、图书发行网点等文化事业的，上级人民政府应当给予帮助。
条件履责分支核对
-/
def check_6476eff2df5f_19 : Rule := ⟨"散居少数民族人口较集中的地方，需要兴办广播电视站、电视差转台、文化馆(站)、图书发行网点等文化事业的", .caseFact, "上级人民政府", .duty, "给予帮助"⟩
theorem rule_6476eff2df5f_19 (e : Evidence) :
    favorable (review check_6476eff2df5f_19 e) ↔ supported check_6476eff2df5f_19 e :=
  review_iff check_6476eff2df5f_19 e
example : tests check_6476eff2df5f_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第三十条（节选）　重大社会活动需要无线电安全保障的，主办单位或者承办单位应当向无线电主管部门提出保障需求，报告其使用的无线电频率、台（站）、设备情况，并提供场所、电力等条件。
条件履责分支核对
-/
def check_ef99b9ac4dbb_30 : Rule := ⟨"重大社会活动需要无线电安全保障的", .caseFact, "主办单位或者承办单位", .duty, "向无线电主管部门提出保障需求，报告其使用的无线电频率、台（站）、设备情况，并提供场所、电力等条件"⟩
theorem rule_ef99b9ac4dbb_30 (e : Evidence) :
    favorable (review check_ef99b9ac4dbb_30 e) ↔ supported check_ef99b9ac4dbb_30 e :=
  review_iff check_ef99b9ac4dbb_30 e
example : tests check_ef99b9ac4dbb_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二十六条（节选）　有关主管部门按照本条例规定对机动车排气污染进行抽检的，不得收取费用。
条件禁令分支核对
-/
def check_648788fd1c7e_26 : Rule := ⟨"有关主管部门按照本条例规定对机动车排气污染进行抽检的", .caseFact, "", .ban, "收取费用"⟩
theorem rule_648788fd1c7e_26 (e : Evidence) :
    favorable (review check_648788fd1c7e_26 e) ↔ supported check_648788fd1c7e_26 e :=
  review_iff check_648788fd1c7e_26 e
example : tests check_648788fd1c7e_26 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十七条（节选）　属于人工种植的林木，种植管护期间林木权属未发生争议的，应当维护林木经营者的合法权益，仅对争议的林地权属依法调处。
条件履责分支核对
-/
def check_49b213a3db02_17 : Rule := ⟨"属于人工种植的林木，种植管护期间林木权属未发生争议的", .caseFact, "", .duty, "维护林木经营者的合法权益，仅对争议的林地权属依法调处"⟩
theorem rule_49b213a3db02_17 (e : Evidence) :
    favorable (review check_49b213a3db02_17 e) ↔ supported check_49b213a3db02_17 e :=
  review_iff check_49b213a3db02_17 e
example : tests check_49b213a3db02_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十条（节选）　林权争议调解协议书或者行政裁决书涉及国有单位林地权属变更的，在签订调解协议或者作出行政裁决前，应当按照国家和省的有关规定办理。
事前履责分支核对
-/
def check_49b213a3db02_20 : Rule := ⟨"林权争议调解协议书或者行政裁决书涉及国有单位林地权属变更的，在签订调解协议或者作出行政裁决前", .before, "", .duty, "按照国家和省的有关规定办理"⟩
theorem rule_49b213a3db02_20 (e : Evidence) :
    favorable (review check_49b213a3db02_20 e) ↔ supported check_49b213a3db02_20 e :=
  review_iff check_49b213a3db02_20 e
example : tests check_49b213a3db02_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第二十二条（节选）　监督管理部门查处案件时，发现制假窝点和假货集散地的，应当予以取缔。
条件履责分支核对
-/
def check_cc1bc7fc310f_22 : Rule := ⟨"监督管理部门查处案件时，发现制假窝点和假货集散地的", .caseFact, "", .duty, "予以取缔"⟩
theorem rule_cc1bc7fc310f_22 (e : Evidence) :
    favorable (review check_cc1bc7fc310f_22 e) ↔ supported check_cc1bc7fc310f_22 e :=
  review_iff check_cc1bc7fc310f_22 e
example : tests check_cc1bc7fc310f_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十五条（节选）　寄存在档案馆的档案，档案馆需要提供利用的，应当征得档案所有者的同意。
条件履责分支核对
-/
def check_a0809deadbb0_35 : Rule := ⟨"寄存在档案馆的档案，档案馆需要提供利用的", .caseFact, "", .duty, "征得档案所有者的同意"⟩
theorem rule_a0809deadbb0_35 (e : Evidence) :
    favorable (review check_a0809deadbb0_35 e) ↔ supported check_a0809deadbb0_35 e :=
  review_iff check_a0809deadbb0_35 e
example : tests check_a0809deadbb0_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十五条（节选）　工程建设占用林地，在依法办理使用林地审核手续后，需要采伐林木的，应当向所在地县级以上人民政府林业主管部门申请办理采伐许可证。
条件履责分支核对
-/
def check_3dc273cf44ae_45 : Rule := ⟨"工程建设占用林地，在依法办理使用林地审核手续后，需要采伐林木的", .caseFact, "", .duty, "向所在地县级以上人民政府林业主管部门申请办理采伐许可证"⟩
theorem rule_3dc273cf44ae_45 (e : Evidence) :
    favorable (review check_3dc273cf44ae_45 e) ↔ supported check_3dc273cf44ae_45 e :=
  review_iff check_3dc273cf44ae_45 e
example : tests check_3dc273cf44ae_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十二条（节选）　抽样检验或者快速检测后，市场开办者或者市场服务管理机构应当在市场信息公示栏公示抽样检验或者快速检测结果，并及时更新，为消费者了解水产品质量安全情况提供便利。
事后履责分支核对
-/
def check_60ca16bfb4cf_32 : Rule := ⟨"抽样检验或者快速检测后", .after, "市场开办者或者市场服务管理机构", .duty, "在市场信息公示栏公示抽样检验或者快速检测结果，并及时更新，为消费者了解水产品质量安全情况提供便利"⟩
theorem rule_60ca16bfb4cf_32 (e : Evidence) :
    favorable (review check_60ca16bfb4cf_32 e) ↔ supported check_60ca16bfb4cf_32 e :=
  review_iff check_60ca16bfb4cf_32 e
example : tests check_60ca16bfb4cf_32 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十七条（节选）　在水利工程管理范围内从事生产经营活动的，必须经地级以上市或者县级人民政府水行政主管部门同意，并与水利工程管理单位签订协议。
条件履责分支核对
-/
def check_986893156eb5_27 : Rule := ⟨"在水利工程管理范围内从事生产经营活动的", .caseFact, "", .duty, "经地级以上市或者县级人民政府水行政主管部门同意，并与水利工程管理单位签订协议"⟩
theorem rule_986893156eb5_27 (e : Evidence) :
    favorable (review check_986893156eb5_27 e) ↔ supported check_986893156eb5_27 e :=
  review_iff check_986893156eb5_27 e
example : tests check_986893156eb5_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十条（节选）　不能综合利用的，应当堆放在依法建设经营的消纳场或者符合本条例规定的专门存放地。
条件履责分支核对
-/
def check_ffbf3ebc24fb_20 : Rule := ⟨"不能综合利用的", .caseFact, "", .duty, "堆放在依法建设经营的消纳场或者符合本条例规定的专门存放地"⟩
theorem rule_ffbf3ebc24fb_20 (e : Evidence) :
    favorable (review check_ffbf3ebc24fb_20 e) ↔ supported check_ffbf3ebc24fb_20 e :=
  review_iff check_ffbf3ebc24fb_20 e
example : tests check_ffbf3ebc24fb_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十四条（节选）　确定为应急水源或者备用水源的，应当划定饮用水水源保护区，配备供水设施，并采取措施加强保护。
条件履责分支核对
-/
def check_fa0ffd2b5a0f_44 : Rule := ⟨"确定为应急水源或者备用水源的", .caseFact, "", .duty, "划定饮用水水源保护区，配备供水设施，并采取措施加强保护"⟩
theorem rule_fa0ffd2b5a0f_44 (e : Evidence) :
    favorable (review check_fa0ffd2b5a0f_44 e) ↔ supported check_fa0ffd2b5a0f_44 e :=
  review_iff check_fa0ffd2b5a0f_44 e
example : tests check_fa0ffd2b5a0f_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十五条（节选）　因划定或者调整饮用水水源保护区，对饮用水水源保护区内的公民、法人和其他组织的合法权益造成损害的，有关人民政府应当依法予以补偿。
条件履责分支核对
-/
def check_fa0ffd2b5a0f_45 : Rule := ⟨"因划定或者调整饮用水水源保护区，对饮用水水源保护区内的公民、法人和其他组织的合法权益造成损害的", .caseFact, "有关人民政府", .duty, "依法予以补偿"⟩
theorem rule_fa0ffd2b5a0f_45 (e : Evidence) :
    favorable (review check_fa0ffd2b5a0f_45 e) ↔ supported check_fa0ffd2b5a0f_45 e :=
  review_iff check_fa0ffd2b5a0f_45 e
example : tests check_fa0ffd2b5a0f_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十三条（节选）　在鱼、虾、蟹洄游通道建设拦河建筑物，对渔业资源有严重影响的，建设单位应当建造洄游设施或者采取其他补救措施。
条件履责分支核对
-/
def check_0a4d2fb00dff_33 : Rule := ⟨"在鱼、虾、蟹洄游通道建设拦河建筑物，对渔业资源有严重影响的", .caseFact, "建设单位", .duty, "建造洄游设施或者采取其他补救措施"⟩
theorem rule_0a4d2fb00dff_33 (e : Evidence) :
    favorable (review check_0a4d2fb00dff_33 e) ↔ supported check_0a4d2fb00dff_33 e :=
  review_iff check_0a4d2fb00dff_33 e
example : tests check_0a4d2fb00dff_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十九条（节选）　县级以上人民政府水行政主管部门发现涉河建设项目或者其他有关活动违反本条例规定的，应当向建设项目的行政主管部门通报有关情况；
条件履责分支核对
-/
def check_0a4d2fb00dff_39 : Rule := ⟨"县级以上人民政府水行政主管部门发现涉河建设项目或者其他有关活动违反本条例规定的", .caseFact, "", .duty, "向建设项目的行政主管部门通报有关情况"⟩
theorem rule_0a4d2fb00dff_39 (e : Evidence) :
    favorable (review check_0a4d2fb00dff_39 e) ↔ supported check_0a4d2fb00dff_39 e :=
  review_iff check_0a4d2fb00dff_39 e
example : tests check_0a4d2fb00dff_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第四十一条（节选）　建立河长制湖长制工作激励问责机制，河长湖长和相关责任单位履行职责成效明显的，应当给予表彰；
条件履责分支核对
-/
def check_0a4d2fb00dff_41 : Rule := ⟨"建立河长制湖长制工作激励问责机制，河长湖长和相关责任单位履行职责成效明显的", .caseFact, "", .duty, "给予表彰"⟩
theorem rule_0a4d2fb00dff_41 (e : Evidence) :
    favorable (review check_0a4d2fb00dff_41 e) ↔ supported check_0a4d2fb00dff_41 e :=
  review_iff check_0a4d2fb00dff_41 e
example : tests check_0a4d2fb00dff_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第二十四条（节选）　没有法定代理人的，可以由申请人所在地的村民委员会、居民委员会、民政部门或者法律法规规定的单位或者人员代为申请。
条件授权分支核对
-/
def check_722b769ff7dd_24 : Rule := ⟨"没有法定代理人的", .caseFact, "", .permission, "由申请人所在地的村民委员会、居民委员会、民政部门或者法律法规规定的单位或者人员代为申请"⟩
theorem rule_722b769ff7dd_24 (e : Evidence) :
    favorable (review check_722b769ff7dd_24 e) ↔ supported check_722b769ff7dd_24 e :=
  review_iff check_722b769ff7dd_24 e
example : tests check_722b769ff7dd_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第十九条（节选）　海域使用申请涉及公共利益需要听证的，以及海域使用申请直接涉及申请人与他人之间重大利益关系，利害关系人提出听证申请的，海洋行政主管部门应当依法组织听证。
条件履责分支核对
-/
def check_fc170a2f30e4_19 : Rule := ⟨"海域使用申请涉及公共利益需要听证的，以及海域使用申请直接涉及申请人与他人之间重大利益关系，利害关系人提出听证申请的", .caseFact, "海洋行政主管部门", .duty, "依法组织听证"⟩
theorem rule_fc170a2f30e4_19 (e : Evidence) :
    favorable (review check_fc170a2f30e4_19 e) ↔ supported check_fc170a2f30e4_19 e :=
  review_iff check_fc170a2f30e4_19 e
example : tests check_fc170a2f30e4_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十三条（节选）　具有审批权的县级以上人民政府海洋行政主管部门制订海域使用权招标或者拍卖方案时，应当组织对拟招标或者拍卖的海域进行评估，并确定招标的标底或者拍卖保留价。
当时履责分支核对
-/
def check_fc170a2f30e4_23 : Rule := ⟨"具有审批权的县级以上人民政府海洋行政主管部门制订海域使用权招标或者拍卖方案时", .atEvent, "", .duty, "组织对拟招标或者拍卖的海域进行评估，并确定招标的标底或者拍卖保留价"⟩
theorem rule_fc170a2f30e4_23 (e : Evidence) :
    favorable (review check_fc170a2f30e4_23 e) ↔ supported check_fc170a2f30e4_23 e :=
  review_iff check_fc170a2f30e4_23 e
example : tests check_fc170a2f30e4_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十四条（节选）　确需改变的，应当符合海洋功能区划，按照本条例第十五条规定的权限，报具有批准权的人民政府批准。
条件履责分支核对
-/
def check_fc170a2f30e4_24 : Rule := ⟨"确需改变的", .caseFact, "", .duty, "符合海洋功能区划，按照本条例第十五条规定的权限，报具有批准权的人民政府批准"⟩
theorem rule_fc170a2f30e4_24 (e : Evidence) :
    favorable (review check_fc170a2f30e4_24 e) ↔ supported check_fc170a2f30e4_24 e :=
  review_iff check_fc170a2f30e4_24 e
example : tests check_fc170a2f30e4_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十六条（节选）　合作区管委会负责合作区自然资源相关事项的管理，涉及国家、省或者深圳市权限的，应当报深圳市人民政府按照相关规定和程序办理。
条件履责分支核对
-/
def check_4b047e1ff6a9_16 : Rule := ⟨"合作区管委会负责合作区自然资源相关事项的管理，涉及国家、省或者深圳市权限的", .caseFact, "", .duty, "报深圳市人民政府按照相关规定和程序办理"⟩
theorem rule_4b047e1ff6a9_16 (e : Evidence) :
    favorable (review check_4b047e1ff6a9_16 e) ↔ supported check_4b047e1ff6a9_16 e :=
  review_iff check_4b047e1ff6a9_16 e
example : tests check_4b047e1ff6a9_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十一条（节选）　从事特种设备生产的单位，其法定代表人或者主要负责人变更的，应当自变更之日起三十日内报原发证部门备案；
条件履责分支核对
-/
def check_ecbb29321be5_11 : Rule := ⟨"从事特种设备生产的单位，其法定代表人或者主要负责人变更的", .caseFact, "", .duty, "自变更之日起三十日内报原发证部门备案"⟩
theorem rule_ecbb29321be5_11 (e : Evidence) :
    favorable (review check_ecbb29321be5_11 e) ↔ supported check_ecbb29321be5_11 e :=
  review_iff check_ecbb29321be5_11 e
example : tests check_ecbb29321be5_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第二十三条（节选）　特种设备进行改造、修理，按照规定需要变更使用登记的，或者特种设备使用管理人变更的，应当办理变更登记手续。
条件履责分支核对
-/
def check_ecbb29321be5_23 : Rule := ⟨"特种设备进行改造、修理，按照规定需要变更使用登记的，或者特种设备使用管理人变更的", .caseFact, "", .duty, "办理变更登记手续"⟩
theorem rule_ecbb29321be5_23 (e : Evidence) :
    favorable (review check_ecbb29321be5_23 e) ↔ supported check_ecbb29321be5_23 e :=
  review_iff check_ecbb29321be5_23 e
example : tests check_ecbb29321be5_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第二十六条（节选）　国家规定特种设备安装、改造或者修理过程需要监督检验的，在监督检验合格前，特种设备使用管理人不得将特种设备投入使用。
事前禁令分支核对
-/
def check_ecbb29321be5_26 : Rule := ⟨"国家规定特种设备安装、改造或者修理过程需要监督检验的，在监督检验合格前", .before, "特种设备使用管理人", .ban, "将特种设备投入使用"⟩
theorem rule_ecbb29321be5_26 (e : Evidence) :
    favorable (review check_ecbb29321be5_26 e) ↔ supported check_ecbb29321be5_26 e :=
  review_iff check_ecbb29321be5_26 e
example : tests check_ecbb29321be5_26 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第十六条（节选）　经家庭经济状况信息化核对，符合当地最低生活保障家庭经济状况规定及认定标准的，乡镇人民政府、街道办事处应当予以受理，并在两个工作日内出具受理通知书；
条件履责分支核对
-/
def check_8df9b92c80c1_16 : Rule := ⟨"经家庭经济状况信息化核对，符合当地最低生活保障家庭经济状况规定及认定标准的", .caseFact, "乡镇人民政府、街道办事处", .duty, "予以受理，并在两个工作日内出具受理通知书"⟩
theorem rule_8df9b92c80c1_16 (e : Evidence) :
    favorable (review check_8df9b92c80c1_16 e) ↔ supported check_8df9b92c80c1_16 e :=
  review_iff check_8df9b92c80c1_16 e
example : tests check_8df9b92c80c1_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十一条（节选）　自然灾害危险消除后，受灾地区人民政府应当统筹研究制订居民住房恢复重建规划和优惠政策，组织重建或者修缮因灾损毁的居民住房，对恢复重建确有困难的家庭予以重点帮扶。
事后履责分支核对
-/
def check_8df9b92c80c1_31 : Rule := ⟨"自然灾害危险消除后", .after, "受灾地区人民政府", .duty, "统筹研究制订居民住房恢复重建规划和优惠政策，组织重建或者修缮因灾损毁的居民住房，对恢复重建确有困难的家庭予以重点帮扶"⟩
theorem rule_8df9b92c80c1_31 (e : Evidence) :
    favorable (review check_8df9b92c80c1_31 e) ↔ supported check_8df9b92c80c1_31 e :=
  review_iff check_8df9b92c80c1_31 e
example : tests check_8df9b92c80c1_31 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第二十条（节选）　突发事件发生后，任何单位和个人应当服从指挥部作出的决定和命令，配合落实应急处理措施。
事后履责分支核对
-/
def check_e2a7e3873933_20 : Rule := ⟨"突发事件发生后", .after, "任何单位和个人", .duty, "服从指挥部作出的决定和命令，配合落实应急处理措施"⟩
theorem rule_e2a7e3873933_20 (e : Evidence) :
    favorable (review check_e2a7e3873933_20 e) ↔ supported check_e2a7e3873933_20 e :=
  review_iff check_e2a7e3873933_20 e
example : tests check_e2a7e3873933_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第二十七条（节选）　政府粮食储备因不可抗力造成损失的，承储政府粮食储备的企业或者其他组织可以向政府粮食储备所属人民政府粮食和储备主管部门申请核销，粮食和储备主管部门会同财政主管部门报政府粮食储备所属人民政府按照规定予以核销。
条件授权分支核对
-/
def check_456221371312_27 : Rule := ⟨"政府粮食储备因不可抗力造成损失的", .caseFact, "承储政府粮食储备的企业或者其他组织", .permission, "向政府粮食储备所属人民政府粮食和储备主管部门申请核销，粮食和储备主管部门会同财政主管部门报政府粮食储备所属人民政府按照规定予以核销"⟩
theorem rule_456221371312_27 (e : Evidence) :
    favorable (review check_456221371312_27 e) ↔ supported check_456221371312_27 e :=
  review_iff check_456221371312_27 e
example : tests check_456221371312_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十二条（节选）　任何单位或个人在航道范围内开采河砂、砂石、砂金的，必须经水行政主管部门会同航道部门批准，到地矿主管部门办理登记手续，并按划定的区域和指定的方式作业。
条件履责分支核对
-/
def check_07285a1726b2_22 : Rule := ⟨"任何单位或个人在航道范围内开采河砂、砂石、砂金的", .caseFact, "", .duty, "经水行政主管部门会同航道部门批准，到地矿主管部门办理登记手续，并按划定的区域和指定的方式作业"⟩
theorem rule_07285a1726b2_22 (e : Evidence) :
    favorable (review check_07285a1726b2_22 e) ↔ supported check_07285a1726b2_22 e :=
  review_iff check_07285a1726b2_22 e
example : tests check_07285a1726b2_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三十五条（节选）　县级以上人民代表大会常务委员会对本级人民政府发布的规章或者其他规范性文件进行备案审查时，发现以备案、登记、年检、监制、认定、认证、审定等形式变相设定行政许可的，应当建议其修改或者依法予以撤销。
条件履责分支核对
-/
def check_dcb392ab084b_35 : Rule := ⟨"县级以上人民代表大会常务委员会对本级人民政府发布的规章或者其他规范性文件进行备案审查时，发现以备案、登记、年检、监制、认定、认证、审定等形式变相设定行政许可的", .caseFact, "", .duty, "建议其修改或者依法予以撤销"⟩
theorem rule_dcb392ab084b_35 (e : Evidence) :
    favorable (review check_dcb392ab084b_35 e) ↔ supported check_dcb392ab084b_35 e :=
  review_iff check_dcb392ab084b_35 e
example : tests check_dcb392ab084b_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第四十五条（节选）　发生交通事故后，当事人为了逃避法律追究，驾驶车辆或者遗弃车辆逃离交通事故现场的，逃逸的当事人应当承担事故的全部责任。
条件履责分支核对
-/
def check_9798e26ad56c_45 : Rule := ⟨"发生交通事故后，当事人为了逃避法律追究，驾驶车辆或者遗弃车辆逃离交通事故现场的", .caseFact, "逃逸的当事人", .duty, "承担事故的全部责任"⟩
theorem rule_9798e26ad56c_45 (e : Evidence) :
    favorable (review check_9798e26ad56c_45 e) ↔ supported check_9798e26ad56c_45 e :=
  review_iff check_9798e26ad56c_45 e
example : tests check_9798e26ad56c_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第十五条（节选）　县境内或者毗邻县间至少有一端在乡（镇）、行政村，且途经的农村公路符合安全通行农村客运车辆标准的，可以开行农村客运班线。
条件授权分支核对
-/
def check_853061e5b1f4_15 : Rule := ⟨"县境内或者毗邻县间至少有一端在乡（镇）、行政村，且途经的农村公路符合安全通行农村客运车辆标准的", .caseFact, "", .permission, "开行农村客运班线"⟩
theorem rule_853061e5b1f4_15 (e : Evidence) :
    favorable (review check_853061e5b1f4_15 e) ↔ supported check_853061e5b1f4_15 e :=
  review_iff check_853061e5b1f4_15 e
example : tests check_853061e5b1f4_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五十四条（节选）　道路运输车辆逾期未进行年度审验超过六个月的，或者客运经营者取得道路运输经营许可后无正当理由超过一百八十日不投入运营或者运营后连续一百八十日以上停运的，交通运输主管部门应当依法办理有关道路运输经营许可证的注销手续。
条件履责分支核对
-/
def check_853061e5b1f4_54 : Rule := ⟨"道路运输车辆逾期未进行年度审验超过六个月的，或者客运经营者取得道路运输经营许可后无正当理由超过一百八十日不投入运营或者运营后连续一百八十日以上停运的", .caseFact, "交通运输主管部门", .duty, "依法办理有关道路运输经营许可证的注销手续"⟩
theorem rule_853061e5b1f4_54 (e : Evidence) :
    favorable (review check_853061e5b1f4_54 e) ↔ supported check_853061e5b1f4_54 e :=
  review_iff check_853061e5b1f4_54 e
example : tests check_853061e5b1f4_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第二十四条（节选）　发现非法交易信息的，应当停止传输，保存记录，报告有关部门。
条件履责分支核对
-/
def check_325032f06bc0_24 : Rule := ⟨"发现非法交易信息的", .caseFact, "", .duty, "停止传输，保存记录，报告有关部门"⟩
theorem rule_325032f06bc0_24 (e : Evidence) :
    favorable (review check_325032f06bc0_24 e) ↔ supported check_325032f06bc0_24 e :=
  review_iff check_325032f06bc0_24 e
example : tests check_325032f06bc0_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十九条（节选）　各级人民政府及其有关部门编制土地利用总体规划、城乡规划时，应当采用地震烈度区划图、地震动参数区划图或者地震小区划图的结果，确保规划符合防震减灾的总体要求。
当时履责分支核对
-/
def check_eb38f7e91d65_19 : Rule := ⟨"各级人民政府及其有关部门编制土地利用总体规划、城乡规划时", .atEvent, "", .duty, "采用地震烈度区划图、地震动参数区划图或者地震小区划图的结果，确保规划符合防震减灾的总体要求"⟩
theorem rule_eb38f7e91d65_19 (e : Evidence) :
    favorable (review check_eb38f7e91d65_19 e) ↔ supported check_eb38f7e91d65_19 e :=
  review_iff check_eb38f7e91d65_19 e
example : tests check_eb38f7e91d65_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二十二条（节选）　非国有革命遗址存在损毁危险，且革命遗址保护管理人不具备修缮能力的，所在地县级以上人民政府应当给予修缮帮助，或者在自愿、平等协商的基础上通过产权置换、购买、租赁等方式予以保护。
条件履责分支核对
-/
def check_7bb08f1a1c01_22 : Rule := ⟨"非国有革命遗址存在损毁危险，且革命遗址保护管理人不具备修缮能力的", .caseFact, "所在地县级以上人民政府", .duty, "给予修缮帮助，或者在自愿、平等协商的基础上通过产权置换、购买、租赁等方式予以保护"⟩
theorem rule_7bb08f1a1c01_22 (e : Evidence) :
    favorable (review check_7bb08f1a1c01_22 e) ↔ supported check_7bb08f1a1c01_22 e :=
  review_iff check_7bb08f1a1c01_22 e
example : tests check_7bb08f1a1c01_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四十二条（节选）　人民代表大会常务委员会举行会议审查和批准本级决算草案的三十日前，人民政府审计部门应当向本级人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构汇报对本级预算执行和其他财政收支的审计结果，并提交有关材料；
事前履责分支核对
-/
def check_591612901918_42 : Rule := ⟨"人民代表大会常务委员会举行会议审查和批准本级决算草案的三十日前", .before, "人民政府审计部门", .duty, "向本级人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构汇报对本级预算执行和其他财政收支的审计结果，并提交有关材料"⟩
theorem rule_591612901918_42 (e : Evidence) :
    favorable (review check_591612901918_42 e) ↔ supported check_591612901918_42 e :=
  review_iff check_591612901918_42 e
example : tests check_591612901918_42 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第十五条（节选）　审计机关在预算执行审计中，发现被审计单位或者有关责任人员违反法律、法规有关财政收支、财务收支规定，涉嫌犯罪的，应当按管辖权限及时将案件移送有关司法机关。
条件履责分支核对
-/
def check_25e18ebc5137_15 : Rule := ⟨"审计机关在预算执行审计中，发现被审计单位或者有关责任人员违反法律、法规有关财政收支、财务收支规定，涉嫌犯罪的", .caseFact, "", .duty, "按管辖权限及时将案件移送有关司法机关"⟩
theorem rule_25e18ebc5137_15 (e : Evidence) :
    favorable (review check_25e18ebc5137_15 e) ↔ supported check_25e18ebc5137_15 e :=
  review_iff check_25e18ebc5137_15 e
example : tests check_25e18ebc5137_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第二十九条（节选）　广播电视、网信等有关部门依据各自职责加强对广播电视节目、网络视听节目的审查，对有展示暴力、凶杀、恐怖和渲染犯罪细节等内容的，应当删减、弱化，对广播电视播出机构、网络视听节目服务机构、节目制作机构落实禁播规定的情况进行监督，防止对未成年人产生不良影响。
条件履责分支核对
-/
def check_f20e1015ece9_29 : Rule := ⟨"广播电视、网信等有关部门依据各自职责加强对广播电视节目、网络视听节目的审查，对有展示暴力、凶杀、恐怖和渲染犯罪细节等内容的", .caseFact, "", .duty, "删减、弱化，对广播电视播出机构、网络视听节目服务机构、节目制作机构落实禁播规定的情况进行监督，防止对未成年人产生不良影响"⟩
theorem rule_f20e1015ece9_29 (e : Evidence) :
    favorable (review check_f20e1015ece9_29 e) ↔ supported check_f20e1015ece9_29 e :=
  review_iff check_f20e1015ece9_29 e
example : tests check_f20e1015ece9_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四十八条（节选）　县级以上人民政府未履行食品安全职责，未及时消除区域性重大食品安全隐患的，上级人民政府可以对其主要负责人进行责任约谈。
条件授权分支核对
-/
def check_963e732d8d37_48 : Rule := ⟨"县级以上人民政府未履行食品安全职责，未及时消除区域性重大食品安全隐患的", .caseFact, "上级人民政府", .permission, "对其主要负责人进行责任约谈"⟩
theorem rule_963e732d8d37_48 (e : Evidence) :
    favorable (review check_963e732d8d37_48 e) ↔ supported check_963e732d8d37_48 e :=
  review_iff check_963e732d8d37_48 e
example : tests check_963e732d8d37_48 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
