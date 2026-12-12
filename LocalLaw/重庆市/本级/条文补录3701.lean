import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第二十条（节选）　已经生育三个子女的夫妻，子女死亡或者经鉴定为残疾的，可以依法再生育子女。
条件授权分支核对
-/
def check_300e74380f35_20 : Rule := ⟨"已经生育三个子女的夫妻，子女死亡或者经鉴定为残疾的", .caseFact, "", .permission, "依法再生育子女"⟩
theorem rule_300e74380f35_20 (e : Evidence) :
    favorable (review check_300e74380f35_20 e) ↔ supported check_300e74380f35_20 e :=
  review_iff check_300e74380f35_20 e
example : tests check_300e74380f35_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第十一条（节选）　代表提出的议案，经市人民代表大会主席团决定不作为议案处理，且符合代表建议、批评和意见相关要求的，可以转为代表建议、批评和意见。
条件授权分支核对
-/
def check_4dde4c1cf394_11 : Rule := ⟨"代表提出的议案，经市人民代表大会主席团决定不作为议案处理，且符合代表建议、批评和意见相关要求的", .caseFact, "", .permission, "转为代表建议、批评和意见"⟩
theorem rule_4dde4c1cf394_11 (e : Evidence) :
    favorable (review check_4dde4c1cf394_11 e) ↔ supported check_4dde4c1cf394_11 e :=
  review_iff check_4dde4c1cf394_11 e
example : tests check_4dde4c1cf394_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十五条（节选）　承办单位在办理过程中，应当与提出议案的代表加强联系和沟通，充分听取意见，及时通报办理工作的进展情况。
期间履责分支核对
-/
def check_60e5784da9e6_25 : Rule := ⟨"承办单位在办理过程中", .during, "", .duty, "与提出议案的代表加强联系和沟通，充分听取意见，及时通报办理工作的进展情况"⟩
theorem rule_60e5784da9e6_25 (e : Evidence) :
    favorable (review check_60e5784da9e6_25 e) ↔ supported check_60e5784da9e6_25 e :=
  review_iff check_60e5784da9e6_25 e
example : tests check_60e5784da9e6_25 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十六条（节选）　市人民代表大会及其常务委员会会议审议的地方性法规草案、决议决定草案，听取和审议的有关专项工作报告、执法检查报告等吸纳了代表议案有关内容的，应当予以说明。
条件履责分支核对
-/
def check_60e5784da9e6_26 : Rule := ⟨"市人民代表大会及其常务委员会会议审议的地方性法规草案、决议决定草案，听取和审议的有关专项工作报告、执法检查报告等吸纳了代表议案有关内容的", .caseFact, "", .duty, "予以说明"⟩
theorem rule_60e5784da9e6_26 (e : Evidence) :
    favorable (review check_60e5784da9e6_26 e) ↔ supported check_60e5784da9e6_26 e :=
  review_iff check_60e5784da9e6_26 e
example : tests check_60e5784da9e6_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第二条（节选）　本规定所称重大事项，是指本市经济、政治、文化、社会、生态文明建设各方面，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的，应当经市人大常委会讨论决定的事项。
条件履责分支核对
-/
def check_2fd623423ffc_2 : Rule := ⟨"本规定所称重大事项，是指本市经济、政治、文化、社会、生态文明建设各方面，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的", .caseFact, "", .duty, "经市人大常委会讨论决定的事项"⟩
theorem rule_2fd623423ffc_2 (e : Evidence) :
    favorable (review check_2fd623423ffc_2 e) ↔ supported check_2fd623423ffc_2 e :=
  review_iff check_2fd623423ffc_2 e
example : tests check_2fd623423ffc_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第三十条（节选）　经人民调解委员会调解解决的纠纷，有民事权利义务内容的，或者当事人要求制作书面调解协议的，应当按照规定的格式制作人民调解协议书。
条件履责分支核对
-/
def check_d7c2c61d3d90_30 : Rule := ⟨"经人民调解委员会调解解决的纠纷，有民事权利义务内容的，或者当事人要求制作书面调解协议的", .caseFact, "", .duty, "按照规定的格式制作人民调解协议书"⟩
theorem rule_d7c2c61d3d90_30 (e : Evidence) :
    favorable (review check_d7c2c61d3d90_30 e) ↔ supported check_d7c2c61d3d90_30 e :=
  review_iff check_d7c2c61d3d90_30 e
example : tests check_d7c2c61d3d90_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十六条（节选）　有关国家机关接到妨碍开放的举报或者投诉后，应当按有关规定及时调查处理，并将处理结果告知举报人或者投诉人。
事后履责分支核对
-/
def check_6021afe05ab6_46 : Rule := ⟨"有关国家机关接到妨碍开放的举报或者投诉后", .after, "", .duty, "按有关规定及时调查处理，并将处理结果告知举报人或者投诉人"⟩
theorem rule_6021afe05ab6_46 (e : Evidence) :
    favorable (review check_6021afe05ab6_46 e) ↔ supported check_6021afe05ab6_46 e :=
  review_iff check_6021afe05ab6_46 e
example : tests check_6021afe05ab6_46 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二十二条（节选）　信访人提出投诉请求的，应当使用真实姓名（名称），写明身份证号码、通信地址、邮政编码、联系电话、基本事实、要求和理由，并如实提供相关材料和线索。
条件履责分支核对
-/
def check_1c2cf33144fc_22 : Rule := ⟨"信访人提出投诉请求的", .caseFact, "", .duty, "使用真实姓名（名称），写明身份证号码、通信地址、邮政编码、联系电话、基本事实、要求和理由，并如实提供相关材料和线索"⟩
theorem rule_1c2cf33144fc_22 (e : Evidence) :
    favorable (review check_1c2cf33144fc_22 e) ↔ supported check_1c2cf33144fc_22 e :=
  review_iff check_1c2cf33144fc_22 e
example : tests check_1c2cf33144fc_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第五十二条（节选）　国家机关工作人员在信访工作中不履行或者不正确履行职责，造成社会影响或者严重后果的，信访工作机构应当向本级监察机关提出责任追究的建议。
条件履责分支核对
-/
def check_1c2cf33144fc_52 : Rule := ⟨"国家机关工作人员在信访工作中不履行或者不正确履行职责，造成社会影响或者严重后果的", .caseFact, "信访工作机构", .duty, "向本级监察机关提出责任追究的建议"⟩
theorem rule_1c2cf33144fc_52 (e : Evidence) :
    favorable (review check_1c2cf33144fc_52 e) ↔ supported check_1c2cf33144fc_52 e :=
  review_iff check_1c2cf33144fc_52 e
example : tests check_1c2cf33144fc_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第二十三条（节选）　已建成的居民住宅区没有按照规定建设体育设施的，有建设条件的，应当予以补建。
条件履责分支核对
-/
def check_324ff434fc20_23 : Rule := ⟨"已建成的居民住宅区没有按照规定建设体育设施的，有建设条件的", .caseFact, "", .duty, "予以补建"⟩
theorem rule_324ff434fc20_23 (e : Evidence) :
    favorable (review check_324ff434fc20_23 e) ↔ supported check_324ff434fc20_23 e :=
  review_iff check_324ff434fc20_23 e
example : tests check_324ff434fc20_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十一条（节选）　经营企业因线路特许经营协议约定原因或者其他法定原因不能正常运营、影响社会公众出行时，道路运输管理机构应当采取临时指定经营企业、调配车辆、临时接管企业等应对措施，保障社会公众出行需求。
当时履责分支核对
-/
def check_e8bbcef12b25_31 : Rule := ⟨"经营企业因线路特许经营协议约定原因或者其他法定原因不能正常运营、影响社会公众出行时", .atEvent, "道路运输管理机构", .duty, "采取临时指定经营企业、调配车辆、临时接管企业等应对措施，保障社会公众出行需求"⟩
theorem rule_e8bbcef12b25_31 (e : Evidence) :
    favorable (review check_e8bbcef12b25_31 e) ↔ supported check_e8bbcef12b25_31 e :=
  review_iff check_e8bbcef12b25_31 e
example : tests check_e8bbcef12b25_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十五条（节选）　用水、用电、用气，按照规定执行居民生活类价格标准，暂不具备单独计量条件的，可以采取定量、定比等方式计费；
条件授权分支核对
-/
def check_d1e863f783fb_25 : Rule := ⟨"用水、用电、用气，按照规定执行居民生活类价格标准，暂不具备单独计量条件的", .caseFact, "", .permission, "采取定量、定比等方式计费"⟩
theorem rule_d1e863f783fb_25 (e : Evidence) :
    favorable (review check_d1e863f783fb_25 e) ↔ supported check_d1e863f783fb_25 e :=
  review_iff check_d1e863f783fb_25 e
example : tests check_d1e863f783fb_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十三条（节选）　作业质量不符合标准或者未达到约定验收条件，造成经济损失的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_546193f402a3_23 : Rule := ⟨"作业质量不符合标准或者未达到约定验收条件，造成经济损失的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_546193f402a3_23 (e : Evidence) :
    favorable (review check_546193f402a3_23 e) ↔ supported check_546193f402a3_23 e :=
  review_iff check_546193f402a3_23 e
example : tests check_546193f402a3_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第二十条（节选）　对符合本条例规定条件而没有申报市级历史文化名城、名镇、名村、街区，传统风貌区和历史建筑的，市城乡规划主管部门会同市文物主管部门可以向其所在地区县（自治县）人民政府提出申报建议；
条件授权分支核对
-/
def check_ddf2fb5a196c_20 : Rule := ⟨"对符合本条例规定条件而没有申报市级历史文化名城、名镇、名村、街区，传统风貌区和历史建筑的", .caseFact, "市城乡规划主管部门会同市文物主管部门", .permission, "向其所在地区县（自治县）人民政府提出申报建议"⟩
theorem rule_ddf2fb5a196c_20 (e : Evidence) :
    favorable (review check_ddf2fb5a196c_20 e) ↔ supported check_ddf2fb5a196c_20 e :=
  review_iff check_ddf2fb5a196c_20 e
example : tests check_ddf2fb5a196c_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第二十一条（节选）　因不可抗力导致纳入保护名录的保护对象严重损毁或者灭失，或者保护层级和类型发生变化的，市城乡规划主管部门应当会同市文物主管部门及时提出保护名录调整方案，按照原审批程序报送审批。
条件履责分支核对
-/
def check_ddf2fb5a196c_21 : Rule := ⟨"因不可抗力导致纳入保护名录的保护对象严重损毁或者灭失，或者保护层级和类型发生变化的", .caseFact, "市城乡规划主管部门", .duty, "会同市文物主管部门及时提出保护名录调整方案，按照原审批程序报送审批"⟩
theorem rule_ddf2fb5a196c_21 (e : Evidence) :
    favorable (review check_ddf2fb5a196c_21 e) ↔ supported check_ddf2fb5a196c_21 e :=
  review_iff check_ddf2fb5a196c_21 e
example : tests check_ddf2fb5a196c_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第二十条（节选）　监督检查部门调查不正当竞争行为过程中，发现国家机关、相关组织的工作人员支持、包庇、参与不正当竞争行为的，应当通报该机关、组织，同时抄告该机关、组织的上级或者主管部门。
条件履责分支核对
-/
def check_1e0c451093a7_20 : Rule := ⟨"监督检查部门调查不正当竞争行为过程中，发现国家机关、相关组织的工作人员支持、包庇、参与不正当竞争行为的", .caseFact, "", .duty, "通报该机关、组织，同时抄告该机关、组织的上级或者主管部门"⟩
theorem rule_1e0c451093a7_20 (e : Evidence) :
    favorable (review check_1e0c451093a7_20 e) ↔ supported check_1e0c451093a7_20 e :=
  review_iff check_1e0c451093a7_20 e
example : tests check_1e0c451093a7_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第十二条（节选）　提名的代理人选不是副职领导人员的，应当先决定任命其为副市长、副区长、副县长、任命其为副主任、副院长、副检察长，再决定其为代理市长、代理区长、代理县长、代理主任、代理院长、代理检察长。
条件履责分支核对
-/
def check_d247b3f1c772_12 : Rule := ⟨"提名的代理人选不是副职领导人员的", .caseFact, "", .duty, "先决定任命其为副市长、副区长、副县长、任命其为副主任、副院长、副检察长，再决定其为代理市长、代理区长、代理县长、代理主任、代理院长、代理检察长"⟩
theorem rule_d247b3f1c772_12 (e : Evidence) :
    favorable (review check_d247b3f1c772_12 e) ↔ supported check_d247b3f1c772_12 e :=
  review_iff check_d247b3f1c772_12 e
example : tests check_d247b3f1c772_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三十三条（节选）　备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_db50c4654fe3_33 : Rule := ⟨"备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_db50c4654fe3_33 (e : Evidence) :
    favorable (review check_db50c4654fe3_33 e) ↔ supported check_db50c4654fe3_33 e :=
  review_iff check_db50c4654fe3_33 e
example : tests check_db50c4654fe3_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第十七条（节选）　试卷印制期间，市教育考试机构应当选派监印人员入闱，负责监督试卷印制安全措施的落实和试卷印制质量。
期间履责分支核对
-/
def check_dcc49163d979_17 : Rule := ⟨"试卷印制期间", .during, "市教育考试机构", .duty, "选派监印人员入闱，负责监督试卷印制安全措施的落实和试卷印制质量"⟩
theorem rule_dcc49163d979_17 (e : Evidence) :
    favorable (review check_dcc49163d979_17 e) ↔ supported check_dcc49163d979_17 e :=
  review_iff check_dcc49163d979_17 e
example : tests check_dcc49163d979_17 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第二十三条（节选）　中心城区内被征收人户数在一百户以上或者被征收房屋建筑面积在一万平方米以上的，房屋征收决定作出前，区房屋征收部门应当将征收补偿方案、方案论证意见、资金和房源情况等相关资料报市住房城乡建设主管部门备案。
事前履责分支核对
-/
def check_5ece454ddfa6_23 : Rule := ⟨"中心城区内被征收人户数在一百户以上或者被征收房屋建筑面积在一万平方米以上的，房屋征收决定作出前", .before, "区房屋征收部门", .duty, "将征收补偿方案、方案论证意见、资金和房源情况等相关资料报市住房城乡建设主管部门备案"⟩
theorem rule_5ece454ddfa6_23 (e : Evidence) :
    favorable (review check_5ece454ddfa6_23 e) ↔ supported check_5ece454ddfa6_23 e :=
  review_iff check_5ece454ddfa6_23 e
example : tests check_5ece454ddfa6_23 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十九条（节选）　征收非住宅房屋的，区县（自治县）人民政府可以结合产权调换房源实际情况统筹考虑，提供非住宅或者住宅房源供被征收人选择。
条件授权分支核对
-/
def check_5ece454ddfa6_39 : Rule := ⟨"征收非住宅房屋的", .caseFact, "区县（自治县）人民政府", .permission, "结合产权调换房源实际情况统筹考虑，提供非住宅或者住宅房源供被征收人选择"⟩
theorem rule_5ece454ddfa6_39 (e : Evidence) :
    favorable (review check_5ece454ddfa6_39 e) ↔ supported check_5ece454ddfa6_39 e :=
  review_iff check_5ece454ddfa6_39 e
example : tests check_5ece454ddfa6_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十六条（节选）　被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的，区县（自治县）人民政府应当发出催告书。
条件履责分支核对
-/
def check_5ece454ddfa6_46 : Rule := ⟨"被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的", .caseFact, "区县（自治县）人民政府", .duty, "发出催告书"⟩
theorem rule_5ece454ddfa6_46 (e : Evidence) :
    favorable (review check_5ece454ddfa6_46 e) ↔ supported check_5ece454ddfa6_46 e :=
  review_iff check_5ece454ddfa6_46 e
example : tests check_5ece454ddfa6_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第二十八条（节选）　影响原使用功能或者造成损坏的，应当进行修复，恢复原使用功能后返还。
条件履责分支核对
-/
def check_b2f111a027c4_28 : Rule := ⟨"影响原使用功能或者造成损坏的", .caseFact, "", .duty, "进行修复，恢复原使用功能后返还"⟩
theorem rule_b2f111a027c4_28 (e : Evidence) :
    favorable (review check_b2f111a027c4_28 e) ↔ supported check_b2f111a027c4_28 e :=
  review_iff check_b2f111a027c4_28 e
example : tests check_b2f111a027c4_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十八条（节选）　境外申请人提交的房屋登记申请、委托他人代为申请登记的授权委托书是外文的，应当提供中文译本，并按照法律、法规规定办理公证或者认证。
条件履责分支核对
-/
def check_093e81c0475a_18 : Rule := ⟨"境外申请人提交的房屋登记申请、委托他人代为申请登记的授权委托书是外文的", .caseFact, "", .duty, "提供中文译本，并按照法律、法规规定办理公证或者认证"⟩
theorem rule_093e81c0475a_18 (e : Evidence) :
    favorable (review check_093e81c0475a_18 e) ↔ supported check_093e81c0475a_18 e :=
  review_iff check_093e81c0475a_18 e
example : tests check_093e81c0475a_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十六条（节选）　因公证、见证、认证材料或者勘测报告导致土地房屋登记错误，给权利人或者他人造成经济损失的，公证、见证、认证、勘测机构应当依法承担赔偿责任。
条件履责分支核对
-/
def check_093e81c0475a_96 : Rule := ⟨"因公证、见证、认证材料或者勘测报告导致土地房屋登记错误，给权利人或者他人造成经济损失的", .caseFact, "公证、见证、认证、勘测机构", .duty, "依法承担赔偿责任"⟩
theorem rule_093e81c0475a_96 (e : Evidence) :
    favorable (review check_093e81c0475a_96 e) ↔ supported check_093e81c0475a_96 e :=
  review_iff check_093e81c0475a_96 e
example : tests check_093e81c0475a_96 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十五条（节选）　对于在城镇开发边界外已依法完成土地征收和农用地转用或者已依法取得国有建设用地使用权证的用地，确需进行建设的，应当编制详细规划，并依法办理相关手续。
条件履责分支核对
-/
def check_22e4e7aa1373_55 : Rule := ⟨"对于在城镇开发边界外已依法完成土地征收和农用地转用或者已依法取得国有建设用地使用权证的用地，确需进行建设的", .caseFact, "", .duty, "编制详细规划，并依法办理相关手续"⟩
theorem rule_22e4e7aa1373_55 (e : Evidence) :
    favorable (review check_22e4e7aa1373_55 e) ↔ supported check_22e4e7aa1373_55 e :=
  review_iff check_22e4e7aa1373_55 e
example : tests check_22e4e7aa1373_55 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第十三条（节选）　基于公共利益的需要，或者地名不符合当地历史文化传统、公序良俗要求的，市、区县（自治县）人民政府及有关部门可以依职权启动地名的命名、更名程序。
条件授权分支核对
-/
def check_57ba35863e8a_13 : Rule := ⟨"基于公共利益的需要，或者地名不符合当地历史文化传统、公序良俗要求的", .caseFact, "市、区县（自治县）人民政府及有关部门", .permission, "依职权启动地名的命名、更名程序"⟩
theorem rule_57ba35863e8a_13 (e : Evidence) :
    favorable (review check_57ba35863e8a_13 e) ↔ supported check_57ba35863e8a_13 e :=
  review_iff check_57ba35863e8a_13 e
example : tests check_57ba35863e8a_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第三十一条（节选）　行政机关依职权主动作出地名命名、更名和废名决定，导致相关证件的地名信息变更的，有关部门应当根据单位和个人的申请，在各自职责范围内免费提供换发证照等服务。
条件履责分支核对
-/
def check_57ba35863e8a_31 : Rule := ⟨"行政机关依职权主动作出地名命名、更名和废名决定，导致相关证件的地名信息变更的", .caseFact, "有关部门", .duty, "根据单位和个人的申请，在各自职责范围内免费提供换发证照等服务"⟩
theorem rule_57ba35863e8a_31 (e : Evidence) :
    favorable (review check_57ba35863e8a_31 e) ↔ supported check_57ba35863e8a_31 e :=
  review_iff check_57ba35863e8a_31 e
example : tests check_57ba35863e8a_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十一条（节选）　市人民代表大会常务委员会在表决法规草案表决稿前，应当召开全体会议，听取法制委员会关于法规草案修改情况的报告或者审议结果的报告，并发送表决稿。
事前履责分支核对
-/
def check_6e1533977beb_51 : Rule := ⟨"市人民代表大会常务委员会在表决法规草案表决稿前", .before, "", .duty, "召开全体会议，听取法制委员会关于法规草案修改情况的报告或者审议结果的报告，并发送表决稿"⟩
theorem rule_6e1533977beb_51 (e : Evidence) :
    favorable (review check_6e1533977beb_51 e) ↔ supported check_6e1533977beb_51 e :=
  review_iff check_6e1533977beb_51 e
example : tests check_6e1533977beb_51 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十七条（节选）　市人民代表大会常务委员会批准自治条例、单行条例，提出修改意见的，自治县人民代表大会常务委员会应当在公布前根据批准决定对自治条例、单行条例作相应修改。
条件履责分支核对
-/
def check_6e1533977beb_57 : Rule := ⟨"市人民代表大会常务委员会批准自治条例、单行条例，提出修改意见的", .caseFact, "自治县人民代表大会常务委员会", .duty, "在公布前根据批准决定对自治条例、单行条例作相应修改"⟩
theorem rule_6e1533977beb_57 (e : Evidence) :
    favorable (review check_6e1533977beb_57 e) ↔ supported check_6e1533977beb_57 e :=
  review_iff check_6e1533977beb_57 e
example : tests check_6e1533977beb_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二十九条（节选）　地质灾害危险性评估单位进行评估时，应当对建设工程遭受地质灾害危害的可能性和该工程建设中、建成后引发地质灾害的可能性做出评价，提出是否适宜建设的结论以及具体的防治措施，并对评估结果负责。
当时履责分支核对
-/
def check_f7dc296989df_29 : Rule := ⟨"地质灾害危险性评估单位进行评估时", .atEvent, "", .duty, "对建设工程遭受地质灾害危害的可能性和该工程建设中、建成后引发地质灾害的可能性做出评价，提出是否适宜建设的结论以及具体的防治措施，并对评估结果负责"⟩
theorem rule_f7dc296989df_29 (e : Evidence) :
    favorable (review check_f7dc296989df_29 e) ↔ supported check_f7dc296989df_29 e :=
  review_iff check_f7dc296989df_29 e
example : tests check_f7dc296989df_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三十三条（节选）　最低生活保障工作人员的近亲属和村民委员会、居民委员会干部的近亲属，申请或者获得最低生活保障的，乡（镇）人民政府、街道办事处应当进行登记，并报区县（自治县）民政部门备案。
条件履责分支核对
-/
def check_5d91112b9b8a_33 : Rule := ⟨"最低生活保障工作人员的近亲属和村民委员会、居民委员会干部的近亲属，申请或者获得最低生活保障的", .caseFact, "乡（镇）人民政府、街道办事处", .duty, "进行登记，并报区县（自治县）民政部门备案"⟩
theorem rule_5d91112b9b8a_33 (e : Evidence) :
    favorable (review check_5d91112b9b8a_33 e) ↔ supported check_5d91112b9b8a_33 e :=
  review_iff check_5d91112b9b8a_33 e
example : tests check_5d91112b9b8a_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第五十四条（节选）　改造后建筑的间距、退让不符合本市的规划管理技术规定，并在原有基础上加剧损害相邻权人合法权益的，应当取得该侧相邻权人同意。
条件履责分支核对
-/
def check_be7bfb6ca5d0_54 : Rule := ⟨"改造后建筑的间距、退让不符合本市的规划管理技术规定，并在原有基础上加剧损害相邻权人合法权益的", .caseFact, "", .duty, "取得该侧相邻权人同意"⟩
theorem rule_be7bfb6ca5d0_54 (e : Evidence) :
    favorable (review check_be7bfb6ca5d0_54 e) ↔ supported check_be7bfb6ca5d0_54 e :=
  review_iff check_be7bfb6ca5d0_54 e
example : tests check_be7bfb6ca5d0_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第五十六条（节选）　供水企业未按国家规定的水质、水压等标准安全供水，造成用水人损失的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_53c41b5a7915_56 : Rule := ⟨"供水企业未按国家规定的水质、水压等标准安全供水，造成用水人损失的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_53c41b5a7915_56 (e : Evidence) :
    favorable (review check_53c41b5a7915_56 e) ↔ supported check_53c41b5a7915_56 e :=
  review_iff check_53c41b5a7915_56 e
example : tests check_53c41b5a7915_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第十八条（节选）　管线建设工程覆土前，管线建设单位应当委托具有相应资质的单位进行竣工测量，形成符合统一数据标准的竣工测量数据文件和管线建设工程测量图。
事前履责分支核对
-/
def check_7b5d1b11c9b6_18 : Rule := ⟨"管线建设工程覆土前", .before, "管线建设单位", .duty, "委托具有相应资质的单位进行竣工测量，形成符合统一数据标准的竣工测量数据文件和管线建设工程测量图"⟩
theorem rule_7b5d1b11c9b6_18 (e : Evidence) :
    favorable (review check_7b5d1b11c9b6_18 e) ↔ supported check_7b5d1b11c9b6_18 e :=
  review_iff check_7b5d1b11c9b6_18 e
example : tests check_7b5d1b11c9b6_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三十条（节选）　已设定抵押的房地产，抵押人如需对房屋翻建、扩建或者改变用途时，应当对抵押合同的内容作相应变更，并到原抵押登记机构办理抵押变更登记。
当时履责分支核对
-/
def check_5ac1555f3637_30 : Rule := ⟨"已设定抵押的房地产，抵押人如需对房屋翻建、扩建或者改变用途时", .atEvent, "", .duty, "对抵押合同的内容作相应变更，并到原抵押登记机构办理抵押变更登记"⟩
theorem rule_5ac1555f3637_30 (e : Evidence) :
    favorable (review check_5ac1555f3637_30 e) ↔ supported check_5ac1555f3637_30 e :=
  review_iff check_5ac1555f3637_30 e
example : tests check_5ac1555f3637_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三十八条（节选）　承租人在租赁期限内，将承租房屋转租给他人的，应当征得出租人同意，签订房屋租赁合同或者转租协议，并到住房城乡建设主管部门办理登记备案手续。
条件履责分支核对
-/
def check_5ac1555f3637_38 : Rule := ⟨"承租人在租赁期限内，将承租房屋转租给他人的", .caseFact, "", .duty, "征得出租人同意，签订房屋租赁合同或者转租协议，并到住房城乡建设主管部门办理登记备案手续"⟩
theorem rule_5ac1555f3637_38 (e : Evidence) :
    favorable (review check_5ac1555f3637_38 e) ↔ supported check_5ac1555f3637_38 e :=
  review_iff check_5ac1555f3637_38 e
example : tests check_5ac1555f3637_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十九条（节选）　矿产资源开采过程中，应当在矿山开采现场以及堆场配套建设、使用控制扬尘和粉尘等污染治理设施，确保达标排放，并按规定进行生态修复。
期间履责分支核对
-/
def check_01c5111672d9_59 : Rule := ⟨"矿产资源开采过程中", .during, "", .duty, "在矿山开采现场以及堆场配套建设、使用控制扬尘和粉尘等污染治理设施，确保达标排放，并按规定进行生态修复"⟩
theorem rule_01c5111672d9_59 (e : Evidence) :
    favorable (review check_01c5111672d9_59 e) ↔ supported check_01c5111672d9_59 e :=
  review_iff check_01c5111672d9_59 e
example : tests check_01c5111672d9_59 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十五条（节选）　代表在出席本级人民代表大会会议前，应当通过走访、座谈等多种方式听取人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备。
事前履责分支核对
-/
def check_a75e051f3c19_15 : Rule := ⟨"代表在出席本级人民代表大会会议前", .before, "", .duty, "通过走访、座谈等多种方式听取人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备"⟩
theorem rule_a75e051f3c19_15 (e : Evidence) :
    favorable (review check_a75e051f3c19_15 e) ↔ supported check_a75e051f3c19_15 e :=
  review_iff check_a75e051f3c19_15 e
example : tests check_a75e051f3c19_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十六条（节选）　代表参加视察、专题调研活动时，可以向有关机关、组织提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_a75e051f3c19_36 : Rule := ⟨"代表参加视察、专题调研活动时", .atEvent, "", .permission, "向有关机关、组织提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_a75e051f3c19_36 (e : Evidence) :
    favorable (review check_a75e051f3c19_36 e) ↔ supported check_a75e051f3c19_36 e :=
  review_iff check_a75e051f3c19_36 e
example : tests check_a75e051f3c19_36 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十七条（节选）　本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团接到代表提议后，应当及时研究，作出决定。
事后履责分支核对
-/
def check_a75e051f3c19_37 : Rule := ⟨"本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团接到代表提议后", .after, "", .duty, "及时研究，作出决定"⟩
theorem rule_a75e051f3c19_37 (e : Evidence) :
    favorable (review check_a75e051f3c19_37 e) ↔ supported check_a75e051f3c19_37 e :=
  review_iff check_a75e051f3c19_37 e
example : tests check_a75e051f3c19_37 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第二十五条（节选）　旅居国外的中华人民共和国公民在区县（自治县）和乡、民族乡、镇人民代表大会代表选举期间在国内的，可以在原籍地、出国前居住地，或者现住地登记，并参加选举。
条件授权分支核对
-/
def check_2a1150c521ab_25 : Rule := ⟨"旅居国外的中华人民共和国公民在区县（自治县）和乡、民族乡、镇人民代表大会代表选举期间在国内的", .caseFact, "", .permission, "在原籍地、出国前居住地，或者现住地登记，并参加选举"⟩
theorem rule_2a1150c521ab_25 (e : Evidence) :
    favorable (review check_2a1150c521ab_25 e) ↔ supported check_2a1150c521ab_25 e :=
  review_iff check_2a1150c521ab_25 e
example : tests check_2a1150c521ab_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第四十条（节选）　在同时选举区县（自治县）和乡、民族乡、镇的人民代表大会代表时，应当印制不同选票，分别计票。
当时履责分支核对
-/
def check_2a1150c521ab_40 : Rule := ⟨"在同时选举区县（自治县）和乡、民族乡、镇的人民代表大会代表时", .atEvent, "", .duty, "印制不同选票，分别计票"⟩
theorem rule_2a1150c521ab_40 (e : Evidence) :
    favorable (review check_2a1150c521ab_40 e) ↔ supported check_2a1150c521ab_40 e :=
  review_iff check_2a1150c521ab_40 e
example : tests check_2a1150c521ab_40 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十七条（节选）　因城乡建设确需拆除公共文化设施或者改变其功能、用途的，应当按照不低于原有建筑面积和配置标准的要求进行重建或者改建，并坚持先建设后拆除或者建设、拆除同时进行的原则。
条件履责分支核对
-/
def check_e5e70d0fa486_17 : Rule := ⟨"因城乡建设确需拆除公共文化设施或者改变其功能、用途的", .caseFact, "", .duty, "按照不低于原有建筑面积和配置标准的要求进行重建或者改建，并坚持先建设后拆除或者建设、拆除同时进行的原则"⟩
theorem rule_e5e70d0fa486_17 (e : Evidence) :
    favorable (review check_e5e70d0fa486_17 e) ↔ supported check_e5e70d0fa486_17 e :=
  review_iff check_e5e70d0fa486_17 e
example : tests check_e5e70d0fa486_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十二条（节选）　向农业劳动者推广农业新技术的，必须坚持自愿原则，尊重农业劳动者的意愿。
条件履责分支核对
-/
def check_103868b70616_22 : Rule := ⟨"向农业劳动者推广农业新技术的", .caseFact, "", .duty, "坚持自愿原则，尊重农业劳动者的意愿"⟩
theorem rule_103868b70616_22 (e : Evidence) :
    favorable (review check_103868b70616_22 e) ↔ supported check_103868b70616_22 e :=
  review_iff check_103868b70616_22 e
example : tests check_103868b70616_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十四条（节选）　通过招标、拍卖、公开协商等方式承包农村土地，承包方经依法登记取得权属证书的，可以依法采取出租、入股、抵押或者其他方式流转土地经营权。
条件授权分支核对
-/
def check_209bd84f4ce5_24 : Rule := ⟨"通过招标、拍卖、公开协商等方式承包农村土地，承包方经依法登记取得权属证书的", .caseFact, "", .permission, "依法采取出租、入股、抵押或者其他方式流转土地经营权"⟩
theorem rule_209bd84f4ce5_24 (e : Evidence) :
    favorable (review check_209bd84f4ce5_24 e) ↔ supported check_209bd84f4ce5_24 e :=
  review_iff check_209bd84f4ce5_24 e
example : tests check_209bd84f4ce5_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十九条（节选）　受让方通过流转取得的土地经营权，依法经承包方书面同意并向发包方备案的，可以向金融机构融资担保。
条件授权分支核对
-/
def check_209bd84f4ce5_29 : Rule := ⟨"受让方通过流转取得的土地经营权，依法经承包方书面同意并向发包方备案的", .caseFact, "", .permission, "向金融机构融资担保"⟩
theorem rule_209bd84f4ce5_29 (e : Evidence) :
    favorable (review check_209bd84f4ce5_29 e) ↔ supported check_209bd84f4ce5_29 e :=
  review_iff check_209bd84f4ce5_29 e
example : tests check_209bd84f4ce5_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十九条（节选）　在人大常委会听取和审议专项工作报告三十日前，人大有关专门委员会或者常委会有关工作机构应当将视察、专题调研中发现的问题以及各方面对该项工作的意见进行汇总，交由报告机关研究，并在专项工作报告中作出回应。
事前履责分支核对
-/
def check_5da8a2c44507_19 : Rule := ⟨"在人大常委会听取和审议专项工作报告三十日前", .before, "人大有关专门委员会或者常委会有关工作机构", .duty, "将视察、专题调研中发现的问题以及各方面对该项工作的意见进行汇总，交由报告机关研究，并在专项工作报告中作出回应"⟩
theorem rule_5da8a2c44507_19 (e : Evidence) :
    favorable (review check_5da8a2c44507_19 e) ↔ supported check_5da8a2c44507_19 e :=
  review_iff check_5da8a2c44507_19 e
example : tests check_5da8a2c44507_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十四条（节选）　人大常委会组成人员提出询问、专题询问、质询案时，要求有关单位提供相关材料的，有关单位应当如实提供。
条件履责分支核对
-/
def check_5da8a2c44507_54 : Rule := ⟨"人大常委会组成人员提出询问、专题询问、质询案时，要求有关单位提供相关材料的", .caseFact, "有关单位", .duty, "如实提供"⟩
theorem rule_5da8a2c44507_54 (e : Evidence) :
    favorable (review check_5da8a2c44507_54 e) ↔ supported check_5da8a2c44507_54 e :=
  review_iff check_5da8a2c44507_54 e
example : tests check_5da8a2c44507_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三条（节选）　国家机关及其工作人员在行使职权时侵犯公民、法人和其他组织合法权益并造成损害，职权行为被纠正的，作出纠正决定的国家机关应当告知受害人或者其权利承受人有依法取得国家赔偿的权利。
条件履责分支核对
-/
def check_c9128369c006_3 : Rule := ⟨"国家机关及其工作人员在行使职权时侵犯公民、法人和其他组织合法权益并造成损害，职权行为被纠正的", .caseFact, "作出纠正决定的国家机关", .duty, "告知受害人或者其权利承受人有依法取得国家赔偿的权利"⟩
theorem rule_c9128369c006_3 (e : Evidence) :
    favorable (review check_c9128369c006_3 e) ↔ supported check_c9128369c006_3 e :=
  review_iff check_c9128369c006_3 e
example : tests check_c9128369c006_3 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十四条（节选）　准许赔偿请求人撤回赔偿申请后，赔偿请求人再次申请赔偿，其申请符合法律、法规规定条件的，赔偿义务机关应当予以受理。
条件履责分支核对
-/
def check_c9128369c006_14 : Rule := ⟨"准许赔偿请求人撤回赔偿申请后，赔偿请求人再次申请赔偿，其申请符合法律、法规规定条件的", .caseFact, "赔偿义务机关", .duty, "予以受理"⟩
theorem rule_c9128369c006_14 (e : Evidence) :
    favorable (review check_c9128369c006_14 e) ↔ supported check_c9128369c006_14 e :=
  review_iff check_c9128369c006_14 e
example : tests check_c9128369c006_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第十九条（节选）　因延期进行考古调查、勘探、发掘，或需要实施原址保护，给建设单位造成损失的，应当给予补偿。
条件履责分支核对
-/
def check_03ddb6e88d9a_19 : Rule := ⟨"因延期进行考古调查、勘探、发掘，或需要实施原址保护，给建设单位造成损失的", .caseFact, "", .duty, "给予补偿"⟩
theorem rule_03ddb6e88d9a_19 (e : Evidence) :
    favorable (review check_03ddb6e88d9a_19 e) ↔ supported check_03ddb6e88d9a_19 e :=
  review_iff check_03ddb6e88d9a_19 e
example : tests check_03ddb6e88d9a_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十二条（节选）　占地面积不满五万平方米，开挖、堆弃土石方总量不满五万立方米的，应当编制水土保持方案报告表。
条件履责分支核对
-/
def check_8216a44c56b8_22 : Rule := ⟨"占地面积不满五万平方米，开挖、堆弃土石方总量不满五万立方米的", .caseFact, "", .duty, "编制水土保持方案报告表"⟩
theorem rule_8216a44c56b8_22 (e : Evidence) :
    favorable (review check_8216a44c56b8_22 e) ↔ supported check_8216a44c56b8_22 e :=
  review_iff check_8216a44c56b8_22 e
example : tests check_8216a44c56b8_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十四条（节选）　水土保持方案实施过程中，水土保持措施需要做出重大变更的，应当经原审批机关批准。
条件履责分支核对
-/
def check_8216a44c56b8_24 : Rule := ⟨"水土保持方案实施过程中，水土保持措施需要做出重大变更的", .caseFact, "", .duty, "经原审批机关批准"⟩
theorem rule_8216a44c56b8_24 (e : Evidence) :
    favorable (review check_8216a44c56b8_24 e) ↔ supported check_8216a44c56b8_24 e :=
  review_iff check_8216a44c56b8_24 e
example : tests check_8216a44c56b8_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十三条（节选）　在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的，应当缴纳水土保持补偿费，专项用于水土流失预防和治理。
条件履责分支核对
-/
def check_8216a44c56b8_33 : Rule := ⟨"在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的", .caseFact, "", .duty, "缴纳水土保持补偿费，专项用于水土流失预防和治理"⟩
theorem rule_8216a44c56b8_33 (e : Evidence) :
    favorable (review check_8216a44c56b8_33 e) ↔ supported check_8216a44c56b8_33 e :=
  review_iff check_8216a44c56b8_33 e
example : tests check_8216a44c56b8_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第三十条（节选）　如果票数相等，不能确定当选人时，应当就票数相等的候选人再次投票，以得票多者当选。
当时履责分支核对
-/
def check_5dc78122069b_30 : Rule := ⟨"如果票数相等，不能确定当选人时", .atEvent, "", .duty, "就票数相等的候选人再次投票，以得票多者当选"⟩
theorem rule_5dc78122069b_30 (e : Evidence) :
    favorable (review check_5dc78122069b_30 e) ↔ supported check_5dc78122069b_30 e :=
  review_iff check_5dc78122069b_30 e
example : tests check_5dc78122069b_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第三十八条（节选）　在推选日的三日前，居民委员会应当将推选的时间、地点、投票方式等通知到各户居民。
事前履责分支核对
-/
def check_5dc78122069b_38 : Rule := ⟨"在推选日的三日前", .before, "居民委员会", .duty, "将推选的时间、地点、投票方式等通知到各户居民"⟩
theorem rule_5dc78122069b_38 (e : Evidence) :
    favorable (review check_5dc78122069b_38 e) ↔ supported check_5dc78122069b_38 e :=
  review_iff check_5dc78122069b_38 e
example : tests check_5dc78122069b_38 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十六条（节选）　企业事业单位因生产经营严重困难或濒临破产进行法定整顿期间确需裁减人员，以及企业申请破产、兼并、转制的，应当提前向工会或者全体职工说明情况；
条件履责分支核对
-/
def check_bbaa37f8d789_26 : Rule := ⟨"企业事业单位因生产经营严重困难或濒临破产进行法定整顿期间确需裁减人员，以及企业申请破产、兼并、转制的", .caseFact, "", .duty, "提前向工会或者全体职工说明情况"⟩
theorem rule_bbaa37f8d789_26 (e : Evidence) :
    favorable (review check_bbaa37f8d789_26 e) ↔ supported check_bbaa37f8d789_26 e :=
  review_iff check_bbaa37f8d789_26 e
example : tests check_bbaa37f8d789_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十六条（节选）　单位建立一年后，经帮助指导仍未建立工会的，单位应当自下个月起按全部职工工资总额的百分之二向上级工会缴纳工会筹备金。
条件履责分支核对
-/
def check_bbaa37f8d789_36 : Rule := ⟨"单位建立一年后，经帮助指导仍未建立工会的", .caseFact, "单位", .duty, "自下个月起按全部职工工资总额的百分之二向上级工会缴纳工会筹备金"⟩
theorem rule_bbaa37f8d789_36 (e : Evidence) :
    favorable (review check_bbaa37f8d789_36 e) ↔ supported check_bbaa37f8d789_36 e :=
  review_iff check_bbaa37f8d789_36 e
example : tests check_bbaa37f8d789_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五十九条（节选）　市政设施维护管理单位违反本条例规定，在市政设施的养护、维修作业中造成人身伤害或者财产损失的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_c13323a40263_59 : Rule := ⟨"市政设施维护管理单位违反本条例规定，在市政设施的养护、维修作业中造成人身伤害或者财产损失的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_c13323a40263_59 (e : Evidence) :
    favorable (review check_c13323a40263_59 e) ↔ supported check_c13323a40263_59 e :=
  review_iff check_c13323a40263_59 e
example : tests check_c13323a40263_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十三条（节选）　参加有职业资格要求的志愿服务活动时，志愿者应当具有相应的职业资格证书或者职业许可证书。
当时履责分支核对
-/
def check_b0e86174e2ee_23 : Rule := ⟨"参加有职业资格要求的志愿服务活动时", .atEvent, "志愿者", .duty, "具有相应的职业资格证书或者职业许可证书"⟩
theorem rule_b0e86174e2ee_23 (e : Evidence) :
    favorable (review check_b0e86174e2ee_23 e) ↔ supported check_b0e86174e2ee_23 e :=
  review_iff check_b0e86174e2ee_23 e
example : tests check_b0e86174e2ee_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十四条（节选）　项目有关情况发生变化，需要变更已经审批、核准的招标范围、招标方式、招标组织形式的，应当按照原审批、核准程序依法重新办理。
条件履责分支核对
-/
def check_52e643524797_14 : Rule := ⟨"项目有关情况发生变化，需要变更已经审批、核准的招标范围、招标方式、招标组织形式的", .caseFact, "", .duty, "按照原审批、核准程序依法重新办理"⟩
theorem rule_52e643524797_14 (e : Evidence) :
    favorable (review check_52e643524797_14 e) ↔ supported check_52e643524797_14 e :=
  review_iff check_52e643524797_14 e
example : tests check_52e643524797_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十四条（节选）　评标委员会认为有效投标人的经济、技术等指标仍然具有市场竞争力，能够满足招标文件要求的，可以继续评标并确定中标候选人。
条件授权分支核对
-/
def check_52e643524797_44 : Rule := ⟨"评标委员会认为有效投标人的经济、技术等指标仍然具有市场竞争力，能够满足招标文件要求的", .caseFact, "", .permission, "继续评标并确定中标候选人"⟩
theorem rule_52e643524797_44 (e : Evidence) :
    favorable (review check_52e643524797_44 e) ↔ supported check_52e643524797_44 e :=
  review_iff check_52e643524797_44 e
example : tests check_52e643524797_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第四十一条（节选）　有关部门、单位在履行数据安全监督管理职责中，发现数据处理活动存在较大风险的，可以按照规定权限和程序对有关个人、组织进行约谈，并要求有关个人、组织采取整改措施，消除隐患。
条件授权分支核对
-/
def check_6bd4072b5580_41 : Rule := ⟨"有关部门、单位在履行数据安全监督管理职责中，发现数据处理活动存在较大风险的", .caseFact, "", .permission, "按照规定权限和程序对有关个人、组织进行约谈，并要求有关个人、组织采取整改措施，消除隐患"⟩
theorem rule_6bd4072b5580_41 (e : Evidence) :
    favorable (review check_6bd4072b5580_41 e) ↔ supported check_6bd4072b5580_41 e :=
  review_iff check_6bd4072b5580_41 e
example : tests check_6bd4072b5580_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第七条（节选）　宗教教职人员死亡后，可以按照宗教习俗安置处理遗体，但应遵守国家法律、法规。
事后授权分支核对
-/
def check_30103694f75a_7 : Rule := ⟨"宗教教职人员死亡后", .after, "", .permission, "按照宗教习俗安置处理遗体，但应遵守国家法律、法规"⟩
theorem rule_30103694f75a_7 (e : Evidence) :
    favorable (review check_30103694f75a_7 e) ↔ supported check_30103694f75a_7 e :=
  review_iff check_30103694f75a_7 e
example : tests check_30103694f75a_7 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第九条（节选）　民兵、预备役人员外出一个月以上的，应将所在地址及通讯方式告知所在民兵组织或预备役部队，在接到召回的通知后，必须按时归队。
事后履责分支核对
-/
def check_dd5608711513_9 : Rule := ⟨"民兵、预备役人员外出一个月以上的，应将所在地址及通讯方式告知所在民兵组织或预备役部队，在接到召回的通知后", .after, "", .duty, "按时归队"⟩
theorem rule_dd5608711513_9 (e : Evidence) :
    favorable (review check_dd5608711513_9 e) ↔ supported check_dd5608711513_9 e :=
  review_iff check_dd5608711513_9 e
example : tests check_dd5608711513_9 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四十一条（节选）　涉及民营经济组织经济活动的政策措施出台后，制定机关以及相关部门应当进行广泛宣传，指导民营经济组织制定科学过渡方案，帮助其在适应调整期届满前符合政策要求。
事后履责分支核对
-/
def check_b9136bcbbbc2_41 : Rule := ⟨"涉及民营经济组织经济活动的政策措施出台后", .after, "制定机关以及相关部门", .duty, "进行广泛宣传，指导民营经济组织制定科学过渡方案，帮助其在适应调整期届满前符合政策要求"⟩
theorem rule_b9136bcbbbc2_41 (e : Evidence) :
    favorable (review check_b9136bcbbbc2_41 e) ↔ supported check_b9136bcbbbc2_41 e :=
  review_iff check_b9136bcbbbc2_41 e
example : tests check_b9136bcbbbc2_41 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第五十八条（节选）　不具备外引条件的，应当通过农田灌溉、植树、造林等方式回用，或者排入湿地进行二次处理。
条件履责分支核对
-/
def check_a2ce1adef102_58 : Rule := ⟨"不具备外引条件的", .caseFact, "", .duty, "通过农田灌溉、植树、造林等方式回用，或者排入湿地进行二次处理"⟩
theorem rule_a2ce1adef102_58 (e : Evidence) :
    favorable (review check_a2ce1adef102_58 e) ↔ supported check_a2ce1adef102_58 e :=
  review_iff check_a2ce1adef102_58 e
example : tests check_a2ce1adef102_58 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十二条（节选）　开采（勘查）煤、石油、天然气、页岩气以及其他矿产资源，修建隧道（洞）等地下工程，建设单位在依法进行环境影响评价时，应当对水环境进行科学评价，并根据评价结果采取相应的工程、非工程防治措施或者搬迁措施。
当时履责分支核对
-/
def check_53a67d8c3adb_22 : Rule := ⟨"开采（勘查）煤、石油、天然气、页岩气以及其他矿产资源，修建隧道（洞）等地下工程，建设单位在依法进行环境影响评价时", .atEvent, "", .duty, "对水环境进行科学评价，并根据评价结果采取相应的工程、非工程防治措施或者搬迁措施"⟩
theorem rule_53a67d8c3adb_22 (e : Evidence) :
    favorable (review check_53a67d8c3adb_22 e) ↔ supported check_53a67d8c3adb_22 e :=
  review_iff check_53a67d8c3adb_22 e
example : tests check_53a67d8c3adb_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十九条（节选）　因防洪、河势改变、水工程设施出现险情、发生地质灾害、水生态环境遭到破坏等情形不宜采砂的，水行政主管部门应当确定临时禁采期，要求撤离采砂作业机具。
条件履责分支核对
-/
def check_d67616795869_29 : Rule := ⟨"因防洪、河势改变、水工程设施出现险情、发生地质灾害、水生态环境遭到破坏等情形不宜采砂的", .caseFact, "水行政主管部门", .duty, "确定临时禁采期，要求撤离采砂作业机具"⟩
theorem rule_d67616795869_29 (e : Evidence) :
    favorable (review check_d67616795869_29 e) ↔ supported check_d67616795869_29 e :=
  review_iff check_d67616795869_29 e
example : tests check_d67616795869_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第三十九条（节选）　消费者与经营者发生消费者权益争议，没有仲裁协议的，可以直接向人民法院起诉。
条件授权分支核对
-/
def check_04601ef9c3f2_39 : Rule := ⟨"消费者与经营者发生消费者权益争议，没有仲裁协议的", .caseFact, "", .permission, "直接向人民法院起诉"⟩
theorem rule_04601ef9c3f2_39 (e : Evidence) :
    favorable (review check_04601ef9c3f2_39 e) ↔ supported check_04601ef9c3f2_39 e :=
  review_iff check_04601ef9c3f2_39 e
example : tests check_04601ef9c3f2_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十条（节选）　经营者在保险公司投保的商品，给消费者造成损失的，消费者可以直接向经营者索赔。
条件授权分支核对
-/
def check_04601ef9c3f2_40 : Rule := ⟨"经营者在保险公司投保的商品，给消费者造成损失的", .caseFact, "消费者", .permission, "直接向经营者索赔"⟩
theorem rule_04601ef9c3f2_40 (e : Evidence) :
    favorable (review check_04601ef9c3f2_40 e) ↔ supported check_04601ef9c3f2_40 e :=
  review_iff check_04601ef9c3f2_40 e
example : tests check_04601ef9c3f2_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十四条（节选）　经营者提供商品或者服务损害消费者权益的，应当依据《中华人民共和国消费者权益保护法》等有关法律、法规和本条例的规定，承担民事责任。
条件履责分支核对
-/
def check_04601ef9c3f2_44 : Rule := ⟨"经营者提供商品或者服务损害消费者权益的", .caseFact, "", .duty, "依据《中华人民共和国消费者权益保护法》等有关法律、法规和本条例的规定，承担民事责任"⟩
theorem rule_04601ef9c3f2_44 (e : Evidence) :
    favorable (review check_04601ef9c3f2_44 e) ↔ supported check_04601ef9c3f2_44 e :=
  review_iff check_04601ef9c3f2_44 e
example : tests check_04601ef9c3f2_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十五条（节选）　经营者提供商品或者服务有本条例所指欺诈行为的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的一倍。
条件履责分支核对
-/
def check_04601ef9c3f2_45 : Rule := ⟨"经营者提供商品或者服务有本条例所指欺诈行为的", .caseFact, "", .duty, "按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的一倍"⟩
theorem rule_04601ef9c3f2_45 (e : Evidence) :
    favorable (review check_04601ef9c3f2_45 e) ↔ supported check_04601ef9c3f2_45 e :=
  review_iff check_04601ef9c3f2_45 e
example : tests check_04601ef9c3f2_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第三十三条（节选）　实行承包、租赁或者委托经营管理的，业主应当提供符合消防安全要求的建筑物或者场所，并与承包人、承租人或者受委托人等以书面形式约定消防安全责任。
条件履责分支核对
-/
def check_e044c29a15fc_33 : Rule := ⟨"实行承包、租赁或者委托经营管理的", .caseFact, "业主", .duty, "提供符合消防安全要求的建筑物或者场所，并与承包人、承租人或者受委托人等以书面形式约定消防安全责任"⟩
theorem rule_e044c29a15fc_33 (e : Evidence) :
    favorable (review check_e044c29a15fc_33 e) ↔ supported check_e044c29a15fc_33 e :=
  review_iff check_e044c29a15fc_33 e
example : tests check_e044c29a15fc_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第二十八条（节选）　因气候变化、自然灾害等造成湿地生态功能退化或者破坏，经科学论证需要恢复的，市、区县（自治县）人民政府应当采取生态补水、封育、禁牧、退耕、截污、恢复植被、生态移民等措施，进行重建或者修复改造，逐步恢复湿地生态功能。
条件履责分支核对
-/
def check_9640681e89ec_28 : Rule := ⟨"因气候变化、自然灾害等造成湿地生态功能退化或者破坏，经科学论证需要恢复的", .caseFact, "市、区县（自治县）人民政府", .duty, "采取生态补水、封育、禁牧、退耕、截污、恢复植被、生态移民等措施，进行重建或者修复改造，逐步恢复湿地生态功能"⟩
theorem rule_9640681e89ec_28 (e : Evidence) :
    favorable (review check_9640681e89ec_28 e) ↔ supported check_9640681e89ec_28 e :=
  review_iff check_9640681e89ec_28 e
example : tests check_9640681e89ec_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第二十五条（节选）　住宅小区未依法选举产生业主委员会或者业主委员会已经解散的，居（村）民委员会应当在街道办事处、乡（镇）人民政府的指导下，组织业主讨论决定物业管理事项，或者经业主大会委托暂时代行业主委员会职责。
条件履责分支核对
-/
def check_53b44a05d5c7_25 : Rule := ⟨"住宅小区未依法选举产生业主委员会或者业主委员会已经解散的", .caseFact, "居（村）民委员会", .duty, "在街道办事处、乡（镇）人民政府的指导下，组织业主讨论决定物业管理事项，或者经业主大会委托暂时代行业主委员会职责"⟩
theorem rule_53b44a05d5c7_25 (e : Evidence) :
    favorable (review check_53b44a05d5c7_25 e) ↔ supported check_53b44a05d5c7_25 e :=
  review_iff check_53b44a05d5c7_25 e
example : tests check_53b44a05d5c7_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百零五条（节选）　违反物业服务合同约定，业主逾期不交纳物业服务费用的，物业服务企业应当书面催交；
条件履责分支核对
-/
def check_53b44a05d5c7_105 : Rule := ⟨"违反物业服务合同约定，业主逾期不交纳物业服务费用的", .caseFact, "物业服务企业", .duty, "书面催交"⟩
theorem rule_53b44a05d5c7_105 (e : Evidence) :
    favorable (review check_53b44a05d5c7_105 e) ↔ supported check_53b44a05d5c7_105 e :=
  review_iff check_53b44a05d5c7_105 e
example : tests check_53b44a05d5c7_105 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十三条（节选）　使用单位不是产权所有者的，使用单位办理特种设备报废注销手续时，应当提供产权单位的书面委托或者授权文件。
当时履责分支核对
-/
def check_27101f8a98b3_23 : Rule := ⟨"使用单位不是产权所有者的，使用单位办理特种设备报废注销手续时", .atEvent, "", .duty, "提供产权单位的书面委托或者授权文件"⟩
theorem rule_27101f8a98b3_23 (e : Evidence) :
    favorable (review check_27101f8a98b3_23 e) ↔ supported check_27101f8a98b3_23 e :=
  review_iff check_27101f8a98b3_23 e
example : tests check_27101f8a98b3_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第十六条（节选）　市、区县（自治县）人民政府及其有关部门组织编制的规划，依法需要进行生态环境影响评价的，应当编写生态环境影响篇章（说明）或者生态环境影响报告书。
条件履责分支核对
-/
def check_35b3ceb95a12_16 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门组织编制的规划，依法需要进行生态环境影响评价的", .caseFact, "", .duty, "编写生态环境影响篇章（说明）或者生态环境影响报告书"⟩
theorem rule_35b3ceb95a12_16 (e : Evidence) :
    favorable (review check_35b3ceb95a12_16 e) ↔ supported check_35b3ceb95a12_16 e :=
  review_iff check_35b3ceb95a12_16 e
example : tests check_35b3ceb95a12_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十一条（节选）　建设项目生态环境影响报告书或者报告表批准后，建设项目的性质、规模、地点、采用的生产工艺，污染防治、生态保护与辐射安全防护措施发生重大变化的，建设单位应当重新报批建设项目的生态环境影响报告书或者报告表。
条件履责分支核对
-/
def check_35b3ceb95a12_21 : Rule := ⟨"建设项目生态环境影响报告书或者报告表批准后，建设项目的性质、规模、地点、采用的生产工艺，污染防治、生态保护与辐射安全防护措施发生重大变化的", .caseFact, "建设单位", .duty, "重新报批建设项目的生态环境影响报告书或者报告表"⟩
theorem rule_35b3ceb95a12_21 (e : Evidence) :
    favorable (review check_35b3ceb95a12_21 e) ↔ supported check_35b3ceb95a12_21 e :=
  review_iff check_35b3ceb95a12_21 e
example : tests check_35b3ceb95a12_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第十四条（节选）　经营业务范围限于本市的增值电信业务，未取得《跨地区增值电信业务经营许可证》的，应当按本条例第十四条的规定取得市电信主管部门颁发的《增值电信业务经营许可证》。
条件履责分支核对
-/
def check_e02e0e62e5fa_14 : Rule := ⟨"经营业务范围限于本市的增值电信业务，未取得《跨地区增值电信业务经营许可证》的", .caseFact, "", .duty, "按本条例第十四条的规定取得市电信主管部门颁发的《增值电信业务经营许可证》"⟩
theorem rule_e02e0e62e5fa_14 (e : Evidence) :
    favorable (review check_e02e0e62e5fa_14 e) ↔ supported check_e02e0e62e5fa_14 e :=
  review_iff check_e02e0e62e5fa_14 e
example : tests check_e02e0e62e5fa_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十一条（节选）　通过互联网等信息网络经营种子的，应当在其首页显著位置持续公示种子生产经营许可证或者备案情况等信息，在销售网页全面、真实、准确、及时披露种子类别、品种名称、适宜种植区域、质量指标、主要性状、主要栽培措施、风险提示等信息，并向购买者提供发票等购货凭证。
条件履责分支核对
-/
def check_a6e075c21a58_21 : Rule := ⟨"通过互联网等信息网络经营种子的", .caseFact, "", .duty, "在其首页显著位置持续公示种子生产经营许可证或者备案情况等信息，在销售网页全面、真实、准确、及时披露种子类别、品种名称、适宜种植区域、质量指标、主要性状、主要栽培措施、风险提示等信息，并向购买者提供发票等购货凭证"⟩
theorem rule_a6e075c21a58_21 (e : Evidence) :
    favorable (review check_a6e075c21a58_21 e) ↔ supported check_a6e075c21a58_21 e :=
  review_iff check_a6e075c21a58_21 e
example : tests check_a6e075c21a58_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十六条（节选）　不能亲自照料的，可以按照老年人的意愿，或者有利于保护老年人权益的原则，委托他人或者养老机构等照料、护理。
条件授权分支核对
-/
def check_829fc067c267_16 : Rule := ⟨"不能亲自照料的", .caseFact, "", .permission, "按照老年人的意愿，或者有利于保护老年人权益的原则，委托他人或者养老机构等照料、护理"⟩
theorem rule_829fc067c267_16 (e : Evidence) :
    favorable (review check_829fc067c267_16 e) ↔ supported check_829fc067c267_16 e :=
  review_iff check_829fc067c267_16 e
example : tests check_829fc067c267_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第十七条（节选）　见义勇为人员或者其配偶、父母、子女申请从事个体经营的，有关部门应当给予优先办理证照等优待，依法落实税费减免等优惠政策。
条件履责分支核对
-/
def check_96d0ed89e8f3_17 : Rule := ⟨"见义勇为人员或者其配偶、父母、子女申请从事个体经营的", .caseFact, "有关部门", .duty, "给予优先办理证照等优待，依法落实税费减免等优惠政策"⟩
theorem rule_96d0ed89e8f3_17 (e : Evidence) :
    favorable (review check_96d0ed89e8f3_17 e) ↔ supported check_96d0ed89e8f3_17 e :=
  review_iff check_96d0ed89e8f3_17 e
example : tests check_96d0ed89e8f3_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第九条（节选）　本市地方国家权力机关、监察机关、司法机关等为执行法律、法规或者规范履职行为，经研究论证认为确有必要的，可以在职权范围内依法制定规范性文件。
条件授权分支核对
-/
def check_4b078fa4f571_9 : Rule := ⟨"本市地方国家权力机关、监察机关、司法机关等为执行法律、法规或者规范履职行为，经研究论证认为确有必要的", .caseFact, "", .permission, "在职权范围内依法制定规范性文件"⟩
theorem rule_4b078fa4f571_9 (e : Evidence) :
    favorable (review check_4b078fa4f571_9 e) ↔ supported check_4b078fa4f571_9 e :=
  review_iff check_4b078fa4f571_9 e
example : tests check_4b078fa4f571_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第二十二条（节选）　依照法律、法规以及国家有关规定，需要对规范性文件开展公平竞争审查、宏观政策取向一致性评估、社会稳定风险评估和为基层减负一致性评估等工作的，应当由有关国家机关或者工作机构按照职责分工有序开展相关审查或者评估工作。
条件履责分支核对
-/
def check_4b078fa4f571_22 : Rule := ⟨"依照法律、法规以及国家有关规定，需要对规范性文件开展公平竞争审查、宏观政策取向一致性评估、社会稳定风险评估和为基层减负一致性评估等工作的", .caseFact, "", .duty, "由有关国家机关或者工作机构按照职责分工有序开展相关审查或者评估工作"⟩
theorem rule_4b078fa4f571_22 (e : Evidence) :
    favorable (review check_4b078fa4f571_22 e) ↔ supported check_4b078fa4f571_22 e :=
  review_iff check_4b078fa4f571_22 e
example : tests check_4b078fa4f571_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第二十九条（节选）　在规范性文件实施后，制定机关应当根据维护法制统一的原则和改革发展的需要，适时对规范性文件进行清理或者实施情况评估，重点对规范性文件的合法性、适当性以及实施效果等进行研究。
事后履责分支核对
-/
def check_4b078fa4f571_29 : Rule := ⟨"在规范性文件实施后", .after, "制定机关", .duty, "根据维护法制统一的原则和改革发展的需要，适时对规范性文件进行清理或者实施情况评估，重点对规范性文件的合法性、适当性以及实施效果等进行研究"⟩
theorem rule_4b078fa4f571_29 (e : Evidence) :
    favorable (review check_4b078fa4f571_29 e) ↔ supported check_4b078fa4f571_29 e :=
  review_iff check_4b078fa4f571_29 e
example : tests check_4b078fa4f571_29 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十九条（节选）　经营者在经营活动中，发生商品量、服务量短缺的，应当给消费者、用户补足缺量、补偿损失。
条件履责分支核对
-/
def check_450c84cac489_39 : Rule := ⟨"经营者在经营活动中，发生商品量、服务量短缺的", .caseFact, "", .duty, "给消费者、用户补足缺量、补偿损失"⟩
theorem rule_450c84cac489_39 (e : Evidence) :
    favorable (review check_450c84cac489_39 e) ↔ supported check_450c84cac489_39 e :=
  review_iff check_450c84cac489_39 e
example : tests check_450c84cac489_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十四条（节选）　分期完工并验收合格的轨道交通工程项目，具备独立运营条件的，可以分期组织不载客试运行。
条件授权分支核对
-/
def check_ffbbccced29c_24 : Rule := ⟨"分期完工并验收合格的轨道交通工程项目，具备独立运营条件的", .caseFact, "", .permission, "分期组织不载客试运行"⟩
theorem rule_ffbbccced29c_24 (e : Evidence) :
    favorable (review check_ffbbccced29c_24 e) ↔ supported check_ffbbccced29c_24 e :=
  review_iff check_ffbbccced29c_24 e
example : tests check_ffbbccced29c_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第三十八条（节选）　机动车进入实线标线划分车道的路段后，以及进入导向车道后，不得变更车道。
事后禁令分支核对
-/
def check_01e10a361e8c_38 : Rule := ⟨"机动车进入实线标线划分车道的路段后，以及进入导向车道后", .after, "", .ban, "变更车道"⟩
theorem rule_01e10a361e8c_38 (e : Evidence) :
    favorable (review check_01e10a361e8c_38 e) ↔ supported check_01e10a361e8c_38 e :=
  review_iff check_01e10a361e8c_38 e
example : tests check_01e10a361e8c_38 =
    [.pending, .pending, .forbiddenAct, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十九条（节选）　从事大型物件运输的，应当具有装载整体大型物件实际能力在二十吨以上的超重型车组，包括牵引车和挂车。
条件履责分支核对
-/
def check_054a00526d21_29 : Rule := ⟨"从事大型物件运输的", .caseFact, "", .duty, "具有装载整体大型物件实际能力在二十吨以上的超重型车组，包括牵引车和挂车"⟩
theorem rule_054a00526d21_29 (e : Evidence) :
    favorable (review check_054a00526d21_29 e) ↔ supported check_054a00526d21_29 e :=
  review_iff check_054a00526d21_29 e
example : tests check_054a00526d21_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十六条（节选）　已经发生或者即将发生洪旱灾害时，市、区县（自治县）人民政府防汛抗旱指挥机构应当按照防汛抗旱应急预案规定的级别和权限，及时发布洪旱灾害预警，启动防汛抗旱应急预案。
当时履责分支核对
-/
def check_fc6ab9ce9327_26 : Rule := ⟨"已经发生或者即将发生洪旱灾害时", .atEvent, "市、区县（自治县）人民政府防汛抗旱指挥机构", .duty, "按照防汛抗旱应急预案规定的级别和权限，及时发布洪旱灾害预警，启动防汛抗旱应急预案"⟩
theorem rule_fc6ab9ce9327_26 (e : Evidence) :
    favorable (review check_fc6ab9ce9327_26 e) ↔ supported check_fc6ab9ce9327_26 e :=
  review_iff check_fc6ab9ce9327_26 e
example : tests check_fc6ab9ce9327_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第十五条（节选）　协商代表因撤销、辞职等情形造成空缺的，应当在下一次协商会议召开前依照本条例的规定产生新的协商代表。
条件履责分支核对
-/
def check_eb6d09f35f2d_15 : Rule := ⟨"协商代表因撤销、辞职等情形造成空缺的", .caseFact, "", .duty, "在下一次协商会议召开前依照本条例的规定产生新的协商代表"⟩
theorem rule_eb6d09f35f2d_15 (e : Evidence) :
    favorable (review check_eb6d09f35f2d_15 e) ↔ supported check_eb6d09f35f2d_15 e :=
  review_iff check_eb6d09f35f2d_15 e
example : tests check_eb6d09f35f2d_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第三十一条（节选）　食品摊贩发现其经营的食品不符合食品安全要求或者存在食品安全隐患的，应当采取措施，进行整改，消除隐患。
条件履责分支核对
-/
def check_979be1d2888f_31 : Rule := ⟨"食品摊贩发现其经营的食品不符合食品安全要求或者存在食品安全隐患的", .caseFact, "", .duty, "采取措施，进行整改，消除隐患"⟩
theorem rule_979be1d2888f_31 (e : Evidence) :
    favorable (review check_979be1d2888f_31 e) ↔ supported check_979be1d2888f_31 e :=
  review_iff check_979be1d2888f_31 e
example : tests check_979be1d2888f_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
