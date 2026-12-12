import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十条（节选）　初步审查结束后，计划预算委员会应当向计划、财政部门通报审查意见，并向常务委员会或者常务委员会主任会议（以下简称主任会议）报告审查情况。
事后履责分支核对
-/
def check_4900fe93bf39_10 : Rule := ⟨"初步审查结束后", .after, "计划预算委员会", .duty, "向计划、财政部门通报审查意见，并向常务委员会或者常务委员会主任会议（以下简称主任会议）报告审查情况"⟩
theorem rule_4900fe93bf39_10 (e : Evidence) :
    favorable (review check_4900fe93bf39_10 e) ↔ supported check_4900fe93bf39_10 e :=
  review_iff check_4900fe93bf39_10 e
example : tests check_4900fe93bf39_10 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十六条（节选）　常务委员会举行会议时，应当听取市人民政府关于计划调整方案或者预算调整方案的报告和计划预算委员会的初审报告，并进行审议。
当时履责分支核对
-/
def check_4900fe93bf39_26 : Rule := ⟨"常务委员会举行会议时", .atEvent, "", .duty, "听取市人民政府关于计划调整方案或者预算调整方案的报告和计划预算委员会的初审报告，并进行审议"⟩
theorem rule_4900fe93bf39_26 (e : Evidence) :
    favorable (review check_4900fe93bf39_26 e) ↔ supported check_4900fe93bf39_26 e :=
  review_iff check_4900fe93bf39_26 e
example : tests check_4900fe93bf39_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十九条（节选）　一人在同一次市人大常委会会议上，同时任命职务和免（辞）去职务的，可以先进行任职项表决，再进行免（辞）职项表决。
条件授权分支核对
-/
def check_35651e14deb9_19 : Rule := ⟨"一人在同一次市人大常委会会议上，同时任命职务和免（辞）去职务的", .caseFact, "", .permission, "先进行任职项表决，再进行免（辞）职项表决"⟩
theorem rule_35651e14deb9_19 (e : Evidence) :
    favorable (review check_35651e14deb9_19 e) ↔ supported check_35651e14deb9_19 e :=
  review_iff check_35651e14deb9_19 e
example : tests check_35651e14deb9_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十条（节选）　听证会举行前，听证机构应当做好必要的准备工作，搜集与听证事项有关的资料。
事前履责分支核对
-/
def check_4c4d338f2d56_20 : Rule := ⟨"听证会举行前", .before, "听证机构", .duty, "做好必要的准备工作，搜集与听证事项有关的资料"⟩
theorem rule_4c4d338f2d56_20 (e : Evidence) :
    favorable (review check_4c4d338f2d56_20 e) ↔ supported check_4c4d338f2d56_20 e :=
  review_iff check_4c4d338f2d56_20 e
example : tests check_4c4d338f2d56_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三十一条（节选）　出席听证会的陈述人认为听证会的程序违反本条例规定的，可以向主持人或者听证机构提出。
条件授权分支核对
-/
def check_4c4d338f2d56_31 : Rule := ⟨"出席听证会的陈述人认为听证会的程序违反本条例规定的", .caseFact, "", .permission, "向主持人或者听证机构提出"⟩
theorem rule_4c4d338f2d56_31 (e : Evidence) :
    favorable (review check_4c4d338f2d56_31 e) ↔ supported check_4c4d338f2d56_31 e :=
  review_iff check_4c4d338f2d56_31 e
example : tests check_4c4d338f2d56_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三十四条（节选）　听证会结束后、听证报告作出前，听证机构认为有必要的，可以就同一听证事项再次举行听证会。
条件授权分支核对
-/
def check_4c4d338f2d56_34 : Rule := ⟨"听证会结束后、听证报告作出前，听证机构认为有必要的", .caseFact, "", .permission, "就同一听证事项再次举行听证会"⟩
theorem rule_4c4d338f2d56_34 (e : Evidence) :
    favorable (review check_4c4d338f2d56_34 e) ↔ supported check_4c4d338f2d56_34 e :=
  review_iff check_4c4d338f2d56_34 e
example : tests check_4c4d338f2d56_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第九条（节选）　相关部门在编制与保障性住房有关的规划、计划时，应当综合考虑交通、生活配套设施等因素，采取保障性住房集中建设或者与商品房搭配建设相结合的方式合理布局。
当时履责分支核对
-/
def check_7257f4aa1490_9 : Rule := ⟨"相关部门在编制与保障性住房有关的规划、计划时", .atEvent, "", .duty, "综合考虑交通、生活配套设施等因素，采取保障性住房集中建设或者与商品房搭配建设相结合的方式合理布局"⟩
theorem rule_7257f4aa1490_9 (e : Evidence) :
    favorable (review check_7257f4aa1490_9 e) ↔ supported check_7257f4aa1490_9 e :=
  review_iff check_7257f4aa1490_9 e
example : tests check_7257f4aa1490_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第四十一条（节选）　住宅区停车场管理单位收取停放服务费的，管理单位应当按照本条例第三章的规定办理《深圳市经营性停车场许可证》。
条件履责分支核对
-/
def check_e77d893e5646_41 : Rule := ⟨"住宅区停车场管理单位收取停放服务费的", .caseFact, "管理单位", .duty, "按照本条例第三章的规定办理《深圳市经营性停车场许可证》"⟩
theorem rule_e77d893e5646_41 (e : Evidence) :
    favorable (review check_e77d893e5646_41 e) ↔ supported check_e77d893e5646_41 e :=
  review_iff check_e77d893e5646_41 e
example : tests check_e77d893e5646_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第十九条（节选）　特许经营期限届满后，市政府应当按照本条例的规定，重新进行特许经营权的授予。
事后履责分支核对
-/
def check_0549520b35d8_19 : Rule := ⟨"特许经营期限届满后", .after, "市政府", .duty, "按照本条例的规定，重新进行特许经营权的授予"⟩
theorem rule_0549520b35d8_19 (e : Evidence) :
    favorable (review check_0549520b35d8_19 e) ↔ supported check_0549520b35d8_19 e :=
  review_iff check_0549520b35d8_19 e
example : tests check_0549520b35d8_19 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第四十四条（节选）　对申请审核后，认为符合价格制定或者调整条件的，应当予以受理。
条件履责分支核对
-/
def check_0549520b35d8_44 : Rule := ⟨"对申请审核后，认为符合价格制定或者调整条件的", .caseFact, "", .duty, "予以受理"⟩
theorem rule_0549520b35d8_44 (e : Evidence) :
    favorable (review check_0549520b35d8_44 e) ↔ supported check_0549520b35d8_44 e :=
  review_iff check_0549520b35d8_44 e
example : tests check_0549520b35d8_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第十条（节选）　饲养两只以上犬只的，应当符合所在社区或者住宅区相关公约，并出具居民委员会或者业主委员会同意饲养的证明。
条件履责分支核对
-/
def check_34e6d804f432_10 : Rule := ⟨"饲养两只以上犬只的", .caseFact, "", .duty, "符合所在社区或者住宅区相关公约，并出具居民委员会或者业主委员会同意饲养的证明"⟩
theorem rule_34e6d804f432_10 (e : Evidence) :
    favorable (review check_34e6d804f432_10 e) ↔ supported check_34e6d804f432_10 e :=
  review_iff check_34e6d804f432_10 e
example : tests check_34e6d804f432_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十二条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构可以对法规草案中主要制度的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_eed50226ea34_52 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_eed50226ea34_52 (e : Evidence) :
    favorable (review check_eed50226ea34_52 e) ↔ supported check_eed50226ea34_52 e :=
  review_iff check_eed50226ea34_52 e
example : tests check_eed50226ea34_52 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第七十三条（节选）　根据本条例第十二条规定作出决定的，应当按照本条例的规定报送备案。
条件履责分支核对
-/
def check_eed50226ea34_73 : Rule := ⟨"根据本条例第十二条规定作出决定的", .caseFact, "", .duty, "按照本条例的规定报送备案"⟩
theorem rule_eed50226ea34_73 (e : Evidence) :
    favorable (review check_eed50226ea34_73 e) ↔ supported check_eed50226ea34_73 e :=
  review_iff check_eed50226ea34_73 e
example : tests check_eed50226ea34_73 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十条（节选）　在建筑活动中，建设单位、施工总承包企业等单位违法将工程发包、分包或者转包给未经工商登记不具备用工主体资格或者不具备相应资质条件的组织或者个人，该组织或者个人拖欠员工工资的，发包单位应当向员工垫付拖欠的工资。
条件履责分支核对
-/
def check_6ddc9235b69d_50 : Rule := ⟨"在建筑活动中，建设单位、施工总承包企业等单位违法将工程发包、分包或者转包给未经工商登记不具备用工主体资格或者不具备相应资质条件的组织或者个人，该组织或者个人拖欠员工工资的", .caseFact, "发包单位", .duty, "向员工垫付拖欠的工资"⟩
theorem rule_6ddc9235b69d_50 (e : Evidence) :
    favorable (review check_6ddc9235b69d_50 e) ↔ supported check_6ddc9235b69d_50 e :=
  review_iff check_6ddc9235b69d_50 e
example : tests check_6ddc9235b69d_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第十七条（节选）　没有行人过街设施的，应当施划人行横道线，设置提示标志。
条件履责分支核对
-/
def check_63f3a9233628_17 : Rule := ⟨"没有行人过街设施的", .caseFact, "", .duty, "施划人行横道线，设置提示标志"⟩
theorem rule_63f3a9233628_17 (e : Evidence) :
    favorable (review check_63f3a9233628_17 e) ↔ supported check_63f3a9233628_17 e :=
  review_iff check_63f3a9233628_17 e
example : tests check_63f3a9233628_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三十三条（节选）　用人单位违反劳动法律、法规，严重侵害会员和职工合法权益的，工会应当根据需要支持和帮助会员和职工依法申请仲裁或者提起诉讼。
条件履责分支核对
-/
def check_9e380eab44db_33 : Rule := ⟨"用人单位违反劳动法律、法规，严重侵害会员和职工合法权益的", .caseFact, "工会", .duty, "根据需要支持和帮助会员和职工依法申请仲裁或者提起诉讼"⟩
theorem rule_9e380eab44db_33 (e : Evidence) :
    favorable (review check_9e380eab44db_33 e) ↔ supported check_9e380eab44db_33 e :=
  review_iff check_9e380eab44db_33 e
example : tests check_9e380eab44db_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十二条（节选）　业主对建筑物进行装修时，应当将装修产生的建筑废弃物进行分类，并交由物业管理单位或者符合规定的运输单位及车辆运至建筑废弃物受纳场所。
当时履责分支核对
-/
def check_520bbccb31f3_32 : Rule := ⟨"业主对建筑物进行装修时", .atEvent, "", .duty, "将装修产生的建筑废弃物进行分类，并交由物业管理单位或者符合规定的运输单位及车辆运至建筑废弃物受纳场所"⟩
theorem rule_520bbccb31f3_32 (e : Evidence) :
    favorable (review check_520bbccb31f3_32 e) ↔ supported check_520bbccb31f3_32 e :=
  review_iff check_520bbccb31f3_32 e
example : tests check_520bbccb31f3_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第三十五条（节选）　工程竣工验收前，施工单位应当按照设计图纸的具体规定，在建筑物显著部位镶刻永久性责任铭牌，标明工程名称、建设、勘察、设计、施工、监理单位名称、相应的项目负责人姓名和工程竣工日期。
事前履责分支核对
-/
def check_0fff5969e256_35 : Rule := ⟨"工程竣工验收前", .before, "施工单位", .duty, "按照设计图纸的具体规定，在建筑物显著部位镶刻永久性责任铭牌，标明工程名称、建设、勘察、设计、施工、监理单位名称、相应的项目负责人姓名和工程竣工日期"⟩
theorem rule_0fff5969e256_35 (e : Evidence) :
    favorable (review check_0fff5969e256_35 e) ↔ supported check_0fff5969e256_35 e :=
  review_iff check_0fff5969e256_35 e
example : tests check_0fff5969e256_35 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四十五条（节选）　对可能影响工程结构安全的，应当在二十四小时内报告质监机构，并抄报住房建设部门或者有关专业工程主管部门。
条件履责分支核对
-/
def check_0fff5969e256_45 : Rule := ⟨"对可能影响工程结构安全的", .caseFact, "", .duty, "在二十四小时内报告质监机构，并抄报住房建设部门或者有关专业工程主管部门"⟩
theorem rule_0fff5969e256_45 (e : Evidence) :
    favorable (review check_0fff5969e256_45 e) ↔ supported check_0fff5969e256_45 e :=
  review_iff check_0fff5969e256_45 e
example : tests check_0fff5969e256_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十五条（节选）　对因情况紧急、不及时处理有可能引发严重后果，或者涉及人数较多的案件，当事人申请法律援助的，法律援助机构应当及时受理并先行指派法律援助人员提供法律援助。
条件履责分支核对
-/
def check_f5ff2b8418a7_15 : Rule := ⟨"对因情况紧急、不及时处理有可能引发严重后果，或者涉及人数较多的案件，当事人申请法律援助的", .caseFact, "法律援助机构", .duty, "及时受理并先行指派法律援助人员提供法律援助"⟩
theorem rule_f5ff2b8418a7_15 (e : Evidence) :
    favorable (review check_f5ff2b8418a7_15 e) ↔ supported check_f5ff2b8418a7_15 e :=
  review_iff check_f5ff2b8418a7_15 e
example : tests check_f5ff2b8418a7_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十六条（节选）　符合本条例规定的公民就法律援助事项向法律援助机构申请法律咨询的，法律援助机构应当依照有关规定直接决定予以办理。
条件履责分支核对
-/
def check_f5ff2b8418a7_16 : Rule := ⟨"符合本条例规定的公民就法律援助事项向法律援助机构申请法律咨询的", .caseFact, "法律援助机构", .duty, "依照有关规定直接决定予以办理"⟩
theorem rule_f5ff2b8418a7_16 (e : Evidence) :
    favorable (review check_f5ff2b8418a7_16 e) ↔ supported check_f5ff2b8418a7_16 e :=
  review_iff check_f5ff2b8418a7_16 e
example : tests check_f5ff2b8418a7_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第三十五条（节选）　设置、拆除或者调整航标的，应当提前告知海事部门，依法办理相关审批手续。
条件履责分支核对
-/
def check_160e86615b3c_35 : Rule := ⟨"设置、拆除或者调整航标的", .caseFact, "", .duty, "提前告知海事部门，依法办理相关审批手续"⟩
theorem rule_160e86615b3c_35 (e : Evidence) :
    favorable (review check_160e86615b3c_35 e) ↔ supported check_160e86615b3c_35 e :=
  review_iff check_160e86615b3c_35 e
example : tests check_160e86615b3c_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十九条（节选）　因维护和管理不当，造成水资源严重浪费，拒不改正的，水务主管部门可以按照浪费数量相应核减其用水计划。
条件授权分支核对
-/
def check_cbe905faf8ac_29 : Rule := ⟨"因维护和管理不当，造成水资源严重浪费，拒不改正的", .caseFact, "水务主管部门", .permission, "按照浪费数量相应核减其用水计划"⟩
theorem rule_cbe905faf8ac_29 (e : Evidence) :
    favorable (review check_cbe905faf8ac_29 e) ↔ supported check_cbe905faf8ac_29 e :=
  review_iff check_cbe905faf8ac_29 e
example : tests check_cbe905faf8ac_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十四条（节选）　从事洗车业务的，应当采用低耗水洗车技术，使用循环用水洗车设备或者经处理的废水洗车。
条件履责分支核对
-/
def check_cbe905faf8ac_34 : Rule := ⟨"从事洗车业务的", .caseFact, "", .duty, "采用低耗水洗车技术，使用循环用水洗车设备或者经处理的废水洗车"⟩
theorem rule_cbe905faf8ac_34 (e : Evidence) :
    favorable (review check_cbe905faf8ac_34 e) ↔ supported check_cbe905faf8ac_34 e :=
  review_iff check_cbe905faf8ac_34 e
example : tests check_cbe905faf8ac_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第七条（节选）　市人民政府及其有关部门、宝安区和光明区人民政府编制涉及茅洲河流域治理与保护等规划时，应当加强与东莞市人民政府及其有关部门、相关镇人民政府的沟通协商，确保规划目标协调统一、规划措施相互衔接。
当时履责分支核对
-/
def check_2a2904070819_7 : Rule := ⟨"市人民政府及其有关部门、宝安区和光明区人民政府编制涉及茅洲河流域治理与保护等规划时", .atEvent, "", .duty, "加强与东莞市人民政府及其有关部门、相关镇人民政府的沟通协商，确保规划目标协调统一、规划措施相互衔接"⟩
theorem rule_2a2904070819_7 (e : Evidence) :
    favorable (review check_2a2904070819_7 e) ↔ supported check_2a2904070819_7 e :=
  review_iff check_2a2904070819_7 e
example : tests check_2a2904070819_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十七条（节选）　生产大型机电设备、机动运输工具、耐用机电消费品的，应当在主要零部件上注明材料的型号，以利于分类回收利用。
条件履责分支核对
-/
def check_b8df6aa54308_17 : Rule := ⟨"生产大型机电设备、机动运输工具、耐用机电消费品的", .caseFact, "", .duty, "在主要零部件上注明材料的型号，以利于分类回收利用"⟩
theorem rule_b8df6aa54308_17 (e : Evidence) :
    favorable (review check_b8df6aa54308_17 e) ↔ supported check_b8df6aa54308_17 e :=
  review_iff check_b8df6aa54308_17 e
example : tests check_b8df6aa54308_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
