import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第二十七条（节选）　在水生动物洄游通道建闸、筑坝或者其他水下工程作业，对渔业资源有影响的，建设单位应当建造过鱼设施、渔业资源增殖放流站或者采取其他补救措施；
条件履责分支核对
-/
def check_10943c2a2fd2_27 : Rule := ⟨"在水生动物洄游通道建闸、筑坝或者其他水下工程作业，对渔业资源有影响的", .caseFact, "建设单位", .duty, "建造过鱼设施、渔业资源增殖放流站或者采取其他补救措施"⟩
theorem rule_10943c2a2fd2_27 (e : Evidence) :
    favorable (review check_10943c2a2fd2_27 e) ↔ supported check_10943c2a2fd2_27 e :=
  review_iff check_10943c2a2fd2_27 e
example : tests check_10943c2a2fd2_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十一条（节选）　国家规定实施安全认证强制性监督管理的产品，未经安全认证或者认证不合格的，不得出厂、销售。
条件禁令分支核对
-/
def check_6c9af649edd1_11 : Rule := ⟨"国家规定实施安全认证强制性监督管理的产品，未经安全认证或者认证不合格的", .caseFact, "", .ban, "出厂、销售"⟩
theorem rule_6c9af649edd1_11 (e : Evidence) :
    favorable (review check_6c9af649edd1_11 e) ↔ supported check_6c9af649edd1_11 e :=
  review_iff check_6c9af649edd1_11 e
example : tests check_6c9af649edd1_11 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十三条（节选）　提请市人大常委会任命的国家机关工作人员人选，两次未获通过的，不得再提请本届市人大常委会任命为同一职务。
条件禁令分支核对
-/
def check_fd803b1c39d5_13 : Rule := ⟨"提请市人大常委会任命的国家机关工作人员人选，两次未获通过的", .caseFact, "", .ban, "再提请本届市人大常委会任命为同一职务"⟩
theorem rule_fd803b1c39d5_13 (e : Evidence) :
    favorable (review check_fd803b1c39d5_13 e) ↔ supported check_fd803b1c39d5_13 e :=
  review_iff check_fd803b1c39d5_13 e
example : tests check_fd803b1c39d5_13 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第十八条（节选）　同一年度内，市人大常委会既采取执法检查又采取听取专项工作报告方式，对同一事项实施监督的，应当将执法检查报告和专项工作报告的审议，列入同一次常委会会议议程。
条件履责分支核对
-/
def check_f1fee392650e_18 : Rule := ⟨"同一年度内，市人大常委会既采取执法检查又采取听取专项工作报告方式，对同一事项实施监督的", .caseFact, "", .duty, "将执法检查报告和专项工作报告的审议，列入同一次常委会会议议程"⟩
theorem rule_f1fee392650e_18 (e : Evidence) :
    favorable (review check_f1fee392650e_18 e) ↔ supported check_f1fee392650e_18 e :=
  review_iff check_f1fee392650e_18 e
example : tests check_f1fee392650e_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三十二条（节选）　用户对结算水表计量有异议，提出送法定计量检定机构检定的，供水单位应当负责提供替换水表。
条件履责分支核对
-/
def check_2b41c3236617_32 : Rule := ⟨"用户对结算水表计量有异议，提出送法定计量检定机构检定的", .caseFact, "供水单位", .duty, "负责提供替换水表"⟩
theorem rule_2b41c3236617_32 (e : Evidence) :
    favorable (review check_2b41c3236617_32 e) ↔ supported check_2b41c3236617_32 e :=
  review_iff check_2b41c3236617_32 e
example : tests check_2b41c3236617_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第十八条（节选）　举办大型商业、文化、体育、教育、公益等活动时，活动场所内及附近没有公厕或者现有公厕不能满足用厕需求的，举办单位应当设置环保移动厕所，按照标准做好保洁服务，并在活动结束后及时撤除。
条件履责分支核对
-/
def check_a88d2e34a41d_18 : Rule := ⟨"举办大型商业、文化、体育、教育、公益等活动时，活动场所内及附近没有公厕或者现有公厕不能满足用厕需求的", .caseFact, "举办单位", .duty, "设置环保移动厕所，按照标准做好保洁服务，并在活动结束后及时撤除"⟩
theorem rule_a88d2e34a41d_18 (e : Evidence) :
    favorable (review check_a88d2e34a41d_18 e) ↔ supported check_a88d2e34a41d_18 e :=
  review_iff check_a88d2e34a41d_18 e
example : tests check_a88d2e34a41d_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第十六条（节选）　因公共利益需要搬迁、拆除养老服务设施的，应当征求市和区（市）县民政部门的意见，并根据养老服务设施专项规划予以补偿或者重建。
条件履责分支核对
-/
def check_f429f881d0e9_16 : Rule := ⟨"因公共利益需要搬迁、拆除养老服务设施的", .caseFact, "", .duty, "征求市和区（市）县民政部门的意见，并根据养老服务设施专项规划予以补偿或者重建"⟩
theorem rule_f429f881d0e9_16 (e : Evidence) :
    favorable (review check_f429f881d0e9_16 e) ↔ supported check_f429f881d0e9_16 e :=
  review_iff check_f429f881d0e9_16 e
example : tests check_f429f881d0e9_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第十七条（节选）　符合本条例规定的申报条件而没有申报市级历史文化名镇、名村和传统村落的，市住建主管部门会同市文物主管部门、市规划和自然资源主管部门可以向其所在地区（市）县人民政府提出申报建议；
条件授权分支核对
-/
def check_9df9ff1376d5_17 : Rule := ⟨"符合本条例规定的申报条件而没有申报市级历史文化名镇、名村和传统村落的", .caseFact, "市住建主管部门会同市文物主管部门、市规划和自然资源主管部门", .permission, "向其所在地区（市）县人民政府提出申报建议"⟩
theorem rule_9df9ff1376d5_17 (e : Evidence) :
    favorable (review check_9df9ff1376d5_17 e) ↔ supported check_9df9ff1376d5_17 e :=
  review_iff check_9df9ff1376d5_17 e
example : tests check_9df9ff1376d5_17 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十四条（节选）　常务委员会法制工作机构会同有关专门委员会、常务委员会其他工作机构在审查中认为，规章同法律、行政法规、本省法规以及省人民政府规章、本市法规的规定相抵触，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；
条件授权分支核对
-/
def check_13842227fe27_64 : Rule := ⟨"常务委员会法制工作机构会同有关专门委员会、常务委员会其他工作机构在审查中认为，规章同法律、行政法规、本省法规以及省人民政府规章、本市法规的规定相抵触，或者存在其他合法性问题的", .caseFact, "", .permission, "向制定机关提出书面审查意见"⟩
theorem rule_13842227fe27_64 (e : Evidence) :
    favorable (review check_13842227fe27_64 e) ↔ supported check_13842227fe27_64 e :=
  review_iff check_13842227fe27_64 e
example : tests check_13842227fe27_64 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十一条（节选）　在城乡规划区内进行各项建设的，应当遵循先规划后建设的原则，符合城乡规划，服从规划管理。
条件履责分支核对
-/
def check_e8fa2328d344_31 : Rule := ⟨"在城乡规划区内进行各项建设的", .caseFact, "", .duty, "遵循先规划后建设的原则，符合城乡规划，服从规划管理"⟩
theorem rule_e8fa2328d344_31 (e : Evidence) :
    favorable (review check_e8fa2328d344_31 e) ↔ supported check_e8fa2328d344_31 e :=
  review_iff check_e8fa2328d344_31 e
example : tests check_e8fa2328d344_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第四十四条（节选）　符合本条例第四十条规定的，建设单位应当在取得建设工程规划许可证一年内，向建设主管部门申请并取得施工许可证。
条件履责分支核对
-/
def check_e8fa2328d344_44 : Rule := ⟨"符合本条例第四十条规定的", .caseFact, "建设单位", .duty, "在取得建设工程规划许可证一年内，向建设主管部门申请并取得施工许可证"⟩
theorem rule_e8fa2328d344_44 (e : Evidence) :
    favorable (review check_e8fa2328d344_44 e) ↔ supported check_e8fa2328d344_44 e :=
  review_iff check_e8fa2328d344_44 e
example : tests check_e8fa2328d344_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十四条（节选）　在使用期限内，因城乡建设需要拆除的，建设单位或者个人应当在规定期限内无条件自行拆除。
条件履责分支核对
-/
def check_e8fa2328d344_54 : Rule := ⟨"在使用期限内，因城乡建设需要拆除的", .caseFact, "建设单位或者个人", .duty, "在规定期限内无条件自行拆除"⟩
theorem rule_e8fa2328d344_54 (e : Evidence) :
    favorable (review check_e8fa2328d344_54 e) ↔ supported check_e8fa2328d344_54 e :=
  review_iff check_e8fa2328d344_54 e
example : tests check_e8fa2328d344_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第十四条（节选）　编制片区策划方案时，确需对国土空间详细规划进行调整的，应当同步开展规划调整论证工作，依法按程序进行调整。
条件履责分支核对
-/
def check_8b551e7085db_14 : Rule := ⟨"编制片区策划方案时，确需对国土空间详细规划进行调整的", .caseFact, "", .duty, "同步开展规划调整论证工作，依法按程序进行调整"⟩
theorem rule_8b551e7085db_14 (e : Evidence) :
    favorable (review check_8b551e7085db_14 e) ↔ supported check_8b551e7085db_14 e :=
  review_iff check_8b551e7085db_14 e
example : tests check_8b551e7085db_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十二条（节选）　城市更新项目在符合国土空间详细规划的前提下，土地使用权人申请改变用地性质、容积率等规划条件的，应当依法签订土地使用权出让合同变更协议或者重新签订土地使用权出让合同。
条件履责分支核对
-/
def check_8b551e7085db_32 : Rule := ⟨"城市更新项目在符合国土空间详细规划的前提下，土地使用权人申请改变用地性质、容积率等规划条件的", .caseFact, "", .duty, "依法签订土地使用权出让合同变更协议或者重新签订土地使用权出让合同"⟩
theorem rule_8b551e7085db_32 (e : Evidence) :
    favorable (review check_8b551e7085db_32 e) ↔ supported check_8b551e7085db_32 e :=
  review_iff check_8b551e7085db_32 e
example : tests check_8b551e7085db_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十三条（节选）　因历史文化保护需要，城市更新项目容积率受到限制的，可以按照规划实行异地补偿；
条件授权分支核对
-/
def check_8b551e7085db_33 : Rule := ⟨"因历史文化保护需要，城市更新项目容积率受到限制的", .caseFact, "", .permission, "按照规划实行异地补偿"⟩
theorem rule_8b551e7085db_33 (e : Evidence) :
    favorable (review check_8b551e7085db_33 e) ↔ supported check_8b551e7085db_33 e :=
  review_iff check_8b551e7085db_33 e
example : tests check_8b551e7085db_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十三条（节选）　城市轨道交通车站周边建（构）筑物与车站互连互通的，建（构）筑物建设单位或者业主应当与城市轨道交通运营单位签订安全协议，明确安全管理责任，做好连接通道使用中的消防值守、防汛巡视和维护工作。
条件履责分支核对
-/
def check_41d7b33bcc53_33 : Rule := ⟨"城市轨道交通车站周边建（构）筑物与车站互连互通的", .caseFact, "建（构）筑物建设单位或者业主", .duty, "与城市轨道交通运营单位签订安全协议，明确安全管理责任，做好连接通道使用中的消防值守、防汛巡视和维护工作"⟩
theorem rule_41d7b33bcc53_33 (e : Evidence) :
    favorable (review check_41d7b33bcc53_33 e) ↔ supported check_41d7b33bcc53_33 e :=
  review_iff check_41d7b33bcc53_33 e
example : tests check_41d7b33bcc53_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第五十六条（节选）　城市管理部门及有关行政执法机关查处违反本条例规定的行为时，可以扣押当事人从事违法活动的运输工具、经营工具和物品，并依法处理扣押的工具和物品。
当时授权分支核对
-/
def check_20990d653258_56 : Rule := ⟨"城市管理部门及有关行政执法机关查处违反本条例规定的行为时", .atEvent, "", .permission, "扣押当事人从事违法活动的运输工具、经营工具和物品，并依法处理扣押的工具和物品"⟩
theorem rule_20990d653258_56 (e : Evidence) :
    favorable (review check_20990d653258_56 e) ↔ supported check_20990d653258_56 e :=
  review_iff check_20990d653258_56 e
example : tests check_20990d653258_56 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第十四条（节选）　建筑区划实行委托管理的，物业服务企业或者其他管理人应当按照（前期）物业服务合同的约定，承担共有部分的检查、维修、养护等日常管理责任，并建立相应的管理档案；
条件履责分支核对
-/
def check_fdf4e9e1e583_14 : Rule := ⟨"建筑区划实行委托管理的", .caseFact, "物业服务企业或者其他管理人", .duty, "按照（前期）物业服务合同的约定，承担共有部分的检查、维修、养护等日常管理责任，并建立相应的管理档案"⟩
theorem rule_fdf4e9e1e583_14 (e : Evidence) :
    favorable (review check_fdf4e9e1e583_14 e) ↔ supported check_fdf4e9e1e583_14 e :=
  review_iff check_fdf4e9e1e583_14 e
example : tests check_fdf4e9e1e583_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第四十条（节选）　市和区（市）县精神文明建设委员会办事机构对于有关单位未履行文明行为规范实施工作职责的，可以会同有关主管部门发出提示函，要求其限期改正。
条件授权分支核对
-/
def check_fb6b8ec3676f_40 : Rule := ⟨"市和区（市）县精神文明建设委员会办事机构对于有关单位未履行文明行为规范实施工作职责的", .caseFact, "", .permission, "会同有关主管部门发出提示函，要求其限期改正"⟩
theorem rule_fb6b8ec3676f_40 (e : Evidence) :
    favorable (review check_fb6b8ec3676f_40 e) ↔ supported check_fb6b8ec3676f_40 e :=
  review_iff check_fb6b8ec3676f_40 e
example : tests check_fb6b8ec3676f_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第十二条（节选）　带未成年人在动物园等游乐场所游玩时，应当注意游乐场所内的特别警示，防止未成年人进人不安全的区域。
当时履责分支核对
-/
def check_999769ae7558_12 : Rule := ⟨"带未成年人在动物园等游乐场所游玩时", .atEvent, "", .duty, "注意游乐场所内的特别警示，防止未成年人进人不安全的区域"⟩
theorem rule_999769ae7558_12 (e : Evidence) :
    favorable (review check_999769ae7558_12 e) ↔ supported check_999769ae7558_12 e :=
  review_iff check_999769ae7558_12 e
example : tests check_999769ae7558_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三十一条（节选）　住宅小区内配建停车场不能满足业主和物业使用人停车需求的，在不影响道路安全和畅通、不占用消防车通道及绿地的情况下，按照相关法定程序决定后，可以在住宅小区内业主共有道路及其他场地设置停车泊位。
事后授权分支核对
-/
def check_7ec8d810156a_31 : Rule := ⟨"住宅小区内配建停车场不能满足业主和物业使用人停车需求的，在不影响道路安全和畅通、不占用消防车通道及绿地的情况下，按照相关法定程序决定后", .after, "", .permission, "在住宅小区内业主共有道路及其他场地设置停车泊位"⟩
theorem rule_7ec8d810156a_31 (e : Evidence) :
    favorable (review check_7ec8d810156a_31 e) ↔ supported check_7ec8d810156a_31 e :=
  review_iff check_7ec8d810156a_31 e
example : tests check_7ec8d810156a_31 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第二十二条（节选）　公共供水管网覆盖的区域，确需开采地下水的，应当进行科学论证，依法取水。
条件履责分支核对
-/
def check_a0564e1806c3_22 : Rule := ⟨"公共供水管网覆盖的区域，确需开采地下水的", .caseFact, "", .duty, "进行科学论证，依法取水"⟩
theorem rule_a0564e1806c3_22 (e : Evidence) :
    favorable (review check_a0564e1806c3_22 e) ↔ supported check_a0564e1806c3_22 e :=
  review_iff check_a0564e1806c3_22 e
example : tests check_a0564e1806c3_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第二十八条（节选）　新建、改建、扩建的建设项目需要取水的，建设单位或者个人应当委托具有相应资质的单位进行水资源论证，编制建设项目水资源论证报告书。
条件履责分支核对
-/
def check_a0564e1806c3_28 : Rule := ⟨"新建、改建、扩建的建设项目需要取水的", .caseFact, "建设单位或者个人", .duty, "委托具有相应资质的单位进行水资源论证，编制建设项目水资源论证报告书"⟩
theorem rule_a0564e1806c3_28 (e : Evidence) :
    favorable (review check_a0564e1806c3_28 e) ↔ supported check_a0564e1806c3_28 e :=
  review_iff check_a0564e1806c3_28 e
example : tests check_a0564e1806c3_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第二十七条（节选）　在燃气设施保护范围内，有关单位和个人从事管道敷设、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，应当与燃气经营者或者燃气设施产权人共同制定燃气设施保护方案，并采取相应的安全保护措施。
条件履责分支核对
-/
def check_4188d2d5268c_27 : Rule := ⟨"在燃气设施保护范围内，有关单位和个人从事管道敷设、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的", .caseFact, "", .duty, "与燃气经营者或者燃气设施产权人共同制定燃气设施保护方案，并采取相应的安全保护措施"⟩
theorem rule_4188d2d5268c_27 (e : Evidence) :
    favorable (review check_4188d2d5268c_27 e) ↔ supported check_4188d2d5268c_27 e :=
  review_iff check_4188d2d5268c_27 e
example : tests check_4188d2d5268c_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十一条（节选）　同一建设项目内包含住宅和非住宅等不同物业类型，具有独立的配套设施设备并能够独立管理的，可以划分为不同的物业管理区域。
条件授权分支核对
-/
def check_82d30cd49249_11 : Rule := ⟨"同一建设项目内包含住宅和非住宅等不同物业类型，具有独立的配套设施设备并能够独立管理的", .caseFact, "", .permission, "划分为不同的物业管理区域"⟩
theorem rule_82d30cd49249_11 (e : Evidence) :
    favorable (review check_82d30cd49249_11 e) ↔ supported check_82d30cd49249_11 e :=
  review_iff check_82d30cd49249_11 e
example : tests check_82d30cd49249_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第十九条（节选）　既有住宅区增设生活垃圾分类收集容器的，镇人民政府、街道办事处应当适当给予补贴。
条件履责分支核对
-/
def check_2a90d6335968_19 : Rule := ⟨"既有住宅区增设生活垃圾分类收集容器的", .caseFact, "镇人民政府、街道办事处", .duty, "适当给予补贴"⟩
theorem rule_2a90d6335968_19 (e : Evidence) :
    favorable (review check_2a90d6335968_19 e) ↔ supported check_2a90d6335968_19 e :=
  review_iff check_2a90d6335968_19 e
example : tests check_2a90d6335968_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第四十三条（节选）　生活垃圾处理单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类要求的，可以要求生活垃圾收集、运输单位进行分拣；
条件授权分支核对
-/
def check_2a90d6335968_43 : Rule := ⟨"生活垃圾处理单位在接收生活垃圾收集、运输单位交付的生活垃圾时，发现不符合分类要求的", .caseFact, "", .permission, "要求生活垃圾收集、运输单位进行分拣"⟩
theorem rule_2a90d6335968_43 (e : Evidence) :
    favorable (review check_2a90d6335968_43 e) ↔ supported check_2a90d6335968_43 e :=
  review_iff check_2a90d6335968_43 e
example : tests check_2a90d6335968_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第二条（节选）　在本市行政区域内从事取水、供水、用水及相关活动的，应当遵守本条例。
条件履责分支核对
-/
def check_62f076ed3d17_2 : Rule := ⟨"在本市行政区域内从事取水、供水、用水及相关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_62f076ed3d17_2 (e : Evidence) :
    favorable (review check_62f076ed3d17_2 e) ↔ supported check_62f076ed3d17_2 e :=
  review_iff check_62f076ed3d17_2 e
example : tests check_62f076ed3d17_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第二十一条（节选）　经批准从事洗车业务的，应当采用节水洗车技术，安装使用循环用水洗车设备，使用节水器具。
条件履责分支核对
-/
def check_62f076ed3d17_21 : Rule := ⟨"经批准从事洗车业务的", .caseFact, "", .duty, "采用节水洗车技术，安装使用循环用水洗车设备，使用节水器具"⟩
theorem rule_62f076ed3d17_21 (e : Evidence) :
    favorable (review check_62f076ed3d17_21 e) ↔ supported check_62f076ed3d17_21 e :=
  review_iff check_62f076ed3d17_21 e
example : tests check_62f076ed3d17_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二十八条（节选）　行政执法机关在收到《行政执法监督检查建议书》后，应当立即办理，并在规定时限内将办理结果向市、区（市）县人民政府或者有关机关报告。
事后履责分支核对
-/
def check_007131cf00a5_28 : Rule := ⟨"行政执法机关在收到《行政执法监督检查建议书》后", .after, "", .duty, "立即办理，并在规定时限内将办理结果向市、区（市）县人民政府或者有关机关报告"⟩
theorem rule_007131cf00a5_28 (e : Evidence) :
    favorable (review check_007131cf00a5_28 e) ↔ supported check_007131cf00a5_28 e :=
  review_iff check_007131cf00a5_28 e
example : tests check_007131cf00a5_28 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第九条（节选）　因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的财产造成损害的，市或者区（市）县人民政府应当依法予以补偿。
条件履责分支核对
-/
def check_316db6803b46_9 : Rule := ⟨"因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的财产造成损害的", .caseFact, "市或者区（市）县人民政府", .duty, "依法予以补偿"⟩
theorem rule_316db6803b46_9 (e : Evidence) :
    favorable (review check_316db6803b46_9 e) ↔ supported check_316db6803b46_9 e :=
  review_iff check_316db6803b46_9 e
example : tests check_316db6803b46_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
