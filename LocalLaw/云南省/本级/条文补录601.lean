import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十一条（节选）　确需变更或者调整的，应当报经原审批机关批准。
分句条件义务
-/
def check_66a9e790836c_11 : Branch := ⟨.d, "确需变更或者调整的", "", "报经原审批机关批准", ""⟩
theorem rule_66a9e790836c_11 (e) :
    evaluate check_66a9e790836c_11 e = .opposed ↔ Violated check_66a9e790836c_11 e :=
  conflict_iff _ _
example : tests check_66a9e790836c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十六条（节选）　未经授权，任何单位和个人不得使用。
分句条件禁止
-/
def check_66a9e790836c_16 : Branch := ⟨.b, "未经授权", "任何单位和个人", "使用", ""⟩
theorem rule_66a9e790836c_16 (e) :
    evaluate check_66a9e790836c_16 e = .opposed ↔ Violated check_66a9e790836c_16 e :=
  conflict_iff _ _
example : tests check_66a9e790836c_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十八条（节选）　排放污水、烟尘以及产生噪音的，应当符合国家有关规定；
分句条件义务
-/
def check_66a9e790836c_18 : Branch := ⟨.d, "排放污水、烟尘以及产生噪音的", "", "符合国家有关规定", ""⟩
theorem rule_66a9e790836c_18 (e) :
    evaluate check_66a9e790836c_18 e = .opposed ↔ Violated check_66a9e790836c_18 e :=
  conflict_iff _ _
example : tests check_66a9e790836c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第二十一条（节选）　三江并流遗产地风景名胜区对游客开放的，应当符合国家和省规定的开放条件，并经省人民政府三江并流管理机构会同省旅游行政主管部门批准。
条件下的两项义务
-/
def check_66a9e790836c_21 : Branch := ⟨.dd, "三江并流遗产地风景名胜区对游客开放的", "", "符合国家和省规定的开放条件", "经省人民政府三江并流管理机构会同省旅游行政主管部门批准"⟩
theorem rule_66a9e790836c_21 (e) :
    evaluate check_66a9e790836c_21 e = .opposed ↔ Violated check_66a9e790836c_21 e :=
  conflict_iff _ _
example : tests check_66a9e790836c_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第十一条（节选）　同一部门对企业实施多项监督检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_4c7f832d92d2_11 : Branch := ⟨.d, "同一部门对企业实施多项监督检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_4c7f832d92d2_11 (e) :
    evaluate check_4c7f832d92d2_11 e = .opposed ↔ Violated check_4c7f832d92d2_11 e :=
  conflict_iff _ _
example : tests check_4c7f832d92d2_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十五条（节选）　未经授权，任何单位和个人不得使用。
分句条件禁止
-/
def check_94c6a4fb732b_25 : Branch := ⟨.b, "未经授权", "任何单位和个人", "使用", ""⟩
theorem rule_94c6a4fb732b_25 (e) :
    evaluate check_94c6a4fb732b_25 e = .opposed ↔ Violated check_94c6a4fb732b_25 e :=
  conflict_iff _ _
example : tests check_94c6a4fb732b_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第二十八条（节选）　禄劝县、武定县人民政府承担云龙水库保护管理职责的机构、云龙水库及输水设施产权单位发现水体异常的，应当及时报告昆明市人民政府、楚雄州人民政府，并通报有关县级人民政府及其相关部门。
条件下的两项义务
-/
def check_59a511bca632_28 : Branch := ⟨.dd, "禄劝县、武定县人民政府承担云龙水库保护管理职责的机构、云龙水库及输水设施产权单位发现水体异常的", "", "及时报告昆明市人民政府、楚雄州人民政府", "通报有关县级人民政府及其相关部门"⟩
theorem rule_59a511bca632_28 (e) :
    evaluate check_59a511bca632_28 e = .opposed ↔ Violated check_59a511bca632_28 e :=
  conflict_iff _ _
example : tests check_59a511bca632_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三十条（节选）　不属于职责范围的，应当负责移送有管辖权的部门处理。
分句条件义务
-/
def check_59a511bca632_30 : Branch := ⟨.d, "不属于职责范围的", "", "负责移送有管辖权的部门处理", ""⟩
theorem rule_59a511bca632_30 (e) :
    evaluate check_59a511bca632_30 e = .opposed ↔ Violated check_59a511bca632_30 e :=
  conflict_iff _ _
example : tests check_59a511bca632_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十八条（节选）　流动人员应当保守国家秘密、商业秘密，不得侵害原所在单位的合法权益。
义务与禁止
-/
def check_0f5246af47fb_18 : Branch := ⟨.db, "", "流动人员", "保守国家秘密、商业秘密", "侵害原所在单位的合法权益"⟩
theorem rule_0f5246af47fb_18 (e) :
    evaluate check_0f5246af47fb_18 e = .opposed ↔ Violated check_0f5246af47fb_18 e :=
  conflict_iff _ _
example : tests check_0f5246af47fb_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十条（节选）　提请拟任职的，应当报送提请任职报告，并附拟任职人员简历、德才表现、任职理由、照片等材料；
条件下的两项义务
-/
def check_07c036b9f43e_10 : Branch := ⟨.dd, "提请拟任职的", "", "报送提请任职报告", "附拟任职人员简历、德才表现、任职理由、照片等材料"⟩
theorem rule_07c036b9f43e_10 (e) :
    evaluate check_07c036b9f43e_10 e = .opposed ↔ Violated check_07c036b9f43e_10 e :=
  conflict_iff _ _
example : tests check_07c036b9f43e_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十二条（节选）　省人大常委会主任会议讨论任免案时，提名人或者其委托人应当到会作报告；
分句条件义务
-/
def check_07c036b9f43e_12 : Branch := ⟨.d, "省人大常委会主任会议讨论任免案时", "提名人或者其委托人", "到会作报告", ""⟩
theorem rule_07c036b9f43e_12 (e) :
    evaluate check_07c036b9f43e_12 e = .opposed ↔ Violated check_07c036b9f43e_12 e :=
  conflict_iff _ _
example : tests check_07c036b9f43e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第三十条（节选）　省人大常委会主任会议讨论撤职案时，提名人或者其委托人应当到会作报告；
分句条件义务
-/
def check_07c036b9f43e_30 : Branch := ⟨.d, "省人大常委会主任会议讨论撤职案时", "提名人或者其委托人", "到会作报告", ""⟩
theorem rule_07c036b9f43e_30 (e) :
    evaluate check_07c036b9f43e_30 e = .opposed ↔ Violated check_07c036b9f43e_30 e :=
  conflict_iff _ _
example : tests check_07c036b9f43e_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第八条（节选）　常务委员会举行会议时，常务委员会组成人员应当出席会议；
分句条件义务
-/
def check_3160e2171dd0_8 : Branch := ⟨.d, "常务委员会举行会议时", "常务委员会组成人员", "出席会议", ""⟩
theorem rule_3160e2171dd0_8 (e) :
    evaluate check_3160e2171dd0_8 e = .opposed ↔ Violated check_3160e2171dd0_8 e :=
  conflict_iff _ _
example : tests check_3160e2171dd0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十九条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_3160e2171dd0_39 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_3160e2171dd0_39 (e) :
    evaluate check_3160e2171dd0_39 e = .opposed ↔ Violated check_3160e2171dd0_39 e :=
  conflict_iff _ _
example : tests check_3160e2171dd0_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十五条（节选）　省人民代表大会每年举行会议时，省人民政府应当向会议提出关于上一年度全省国民经济和社会发展计划执行情况与本年度计划草案的报告、关于上一年度全省预算执行情况与本年度预算草案的报告，并将计划草案、预算草案及相关资料一并印发会议。
条件下的两项义务
-/
def check_b8a7c30951b7_45 : Branch := ⟨.dd, "省人民代表大会每年举行会议时", "省人民政府", "向会议提出关于上一年度全省国民经济和社会发展计划执行情况与本年度计划草案的报告、关于上一年度全省预算执行情况与本年度预算草案的报告", "将计划草案、预算草案及相关资料一并印发会议"⟩
theorem rule_b8a7c30951b7_45 (e) :
    evaluate check_b8a7c30951b7_45 e = .opposed ↔ Violated check_b8a7c30951b7_45 e :=
  conflict_iff _ _
example : tests check_b8a7c30951b7_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十六条（节选）　企业合并或者分立的，应当同时重新建立工会，并报上一级工会批准。
条件下的两项义务
-/
def check_7f8c9d6542a0_16 : Branch := ⟨.dd, "企业合并或者分立的", "", "同时重新建立工会", "报上一级工会批准"⟩
theorem rule_7f8c9d6542a0_16 (e) :
    evaluate check_7f8c9d6542a0_16 e = .opposed ↔ Violated check_7f8c9d6542a0_16 e :=
  conflict_iff _ _
example : tests check_7f8c9d6542a0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十七条（节选）　企业制定、修改或者决定劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、劳动定额管理等涉及职工切身利益的规章制度或者重大事项时，应当与企业工会平等协商；
分句条件义务
-/
def check_7f8c9d6542a0_17 : Branch := ⟨.d, "企业制定、修改或者决定劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、劳动定额管理等涉及职工切身利益的规章制度或者重大事项时", "", "与企业工会平等协商", ""⟩
theorem rule_7f8c9d6542a0_17 (e) :
    evaluate check_7f8c9d6542a0_17 e = .opposed ↔ Violated check_7f8c9d6542a0_17 e :=
  conflict_iff _ _
example : tests check_7f8c9d6542a0_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十五条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_dbcf27b4b922_15 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_dbcf27b4b922_15 (e) :
    evaluate check_dbcf27b4b922_15 e = .opposed ↔ Violated check_dbcf27b4b922_15 e :=
  conflict_iff _ _
example : tests check_dbcf27b4b922_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第三十条（节选）　各地区、各部门应当加强证明的互认共享，不得向市场主体重复索要。
义务与禁止
-/
def check_dbcf27b4b922_30 : Branch := ⟨.db, "", "各地区、各部门", "加强证明的互认共享", "向市场主体重复索要"⟩
theorem rule_dbcf27b4b922_30 (e) :
    evaluate check_dbcf27b4b922_30 e = .opposed ↔ Violated check_dbcf27b4b922_30 e :=
  conflict_iff _ _
example : tests check_dbcf27b4b922_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第十一条（节选）　供电企业应当按照国家规定的质量、计量标准向用户供电，并应当严格执行国家和省规定的电价收费标准。
两项明确义务
-/
def check_84dfb87b5f1a_11 : Branch := ⟨.dd, "", "供电企业", "按照国家规定的质量、计量标准向用户供电", "严格执行国家和省规定的电价收费标准"⟩
theorem rule_84dfb87b5f1a_11 (e) :
    evaluate check_84dfb87b5f1a_11 e = .opposed ↔ Violated check_84dfb87b5f1a_11 e :=
  conflict_iff _ _
example : tests check_84dfb87b5f1a_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第二十五条（节选）　用户对供电可靠性有特殊要求的，应当与供电企业协商约定，并应当有非电性质的应急保安措施；
条件下的两项义务
-/
def check_84dfb87b5f1a_25 : Branch := ⟨.dd, "用户对供电可靠性有特殊要求的", "", "与供电企业协商约定", "有非电性质的应急保安措施"⟩
theorem rule_84dfb87b5f1a_25 (e) :
    evaluate check_84dfb87b5f1a_25 e = .opposed ↔ Violated check_84dfb87b5f1a_25 e :=
  conflict_iff _ _
example : tests check_84dfb87b5f1a_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第四十四条（节选）　给用户造成损失的，供电企业应当依法承担赔偿责任。
分句条件义务
-/
def check_84dfb87b5f1a_44 : Branch := ⟨.d, "给用户造成损失的", "供电企业", "依法承担赔偿责任", ""⟩
theorem rule_84dfb87b5f1a_44 (e) :
    evaluate check_84dfb87b5f1a_44 e = .opposed ↔ Violated check_84dfb87b5f1a_44 e :=
  conflict_iff _ _
example : tests check_84dfb87b5f1a_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第六条（节选）　任何单位和个人不得侵占他人的科技成果，不得泄露科技成果转化涉及的国家秘密和他人的商业秘密。
两项禁止
-/
def check_063ba18f75c9_6 : Branch := ⟨.bb, "", "任何单位和个人", "侵占他人的科技成果", "泄露科技成果转化涉及的国家秘密和他人的商业秘密"⟩
theorem rule_063ba18f75c9_6 (e) :
    evaluate check_063ba18f75c9_6 e = .opposed ↔ Violated check_063ba18f75c9_6 e :=
  conflict_iff _ _
example : tests check_063ba18f75c9_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十八条（节选）　各级人民政府应当保障农业科研、技术推广和农业教学等事业单位用于农业科技成果试验、示范的土地，不得擅自改变其用途。
义务与禁止
-/
def check_063ba18f75c9_28 : Branch := ⟨.db, "", "各级人民政府", "保障农业科研、技术推广和农业教学等事业单位用于农业科技成果试验、示范的土地", "擅自改变其用途"⟩
theorem rule_063ba18f75c9_28 (e) :
    evaluate check_063ba18f75c9_28 e = .opposed ↔ Violated check_063ba18f75c9_28 e :=
  conflict_iff _ _
example : tests check_063ba18f75c9_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第八条（节选）　警务辅助人员应当在公安机关及其人民警察的指挥、带领和监督下依法开展警务辅助工作，不得单独执法或者以个人名义执法。
义务与禁止
-/
def check_78a7762085a8_8 : Branch := ⟨.db, "", "警务辅助人员", "在公安机关及其人民警察的指挥、带领和监督下依法开展警务辅助工作", "单独执法或者以个人名义执法"⟩
theorem rule_78a7762085a8_8 (e) :
    evaluate check_78a7762085a8_8 e = .opposed ↔ Violated check_78a7762085a8_8 e :=
  conflict_iff _ _
example : tests check_78a7762085a8_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第四十条（节选）　指挥或者带领警务辅助人员履行职责的人民警察存在管理失职失责的，应当予以处分。
分句条件义务
-/
def check_78a7762085a8_40 : Branch := ⟨.d, "指挥或者带领警务辅助人员履行职责的人民警察存在管理失职失责的", "", "予以处分", ""⟩
theorem rule_78a7762085a8_40 (e) :
    evaluate check_78a7762085a8_40 e = .opposed ↔ Violated check_78a7762085a8_40 e :=
  conflict_iff _ _
example : tests check_78a7762085a8_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第二十一条（节选）　存在重大安全隐患的，应当及时采取措施进行处理并向当地县级人民政府报告。
分句条件义务
-/
def check_cf49fd4f3a54_21 : Branch := ⟨.d, "存在重大安全隐患的", "", "及时采取措施进行处理并向当地县级人民政府报告", ""⟩
theorem rule_cf49fd4f3a54_21 (e) :
    evaluate check_cf49fd4f3a54_21 e = .opposed ↔ Violated check_cf49fd4f3a54_21 e :=
  conflict_iff _ _
example : tests check_cf49fd4f3a54_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第二十五条（节选）　新建、改建公路时，公路建设单位应当统筹规划、建设公路路政管理执法站所、公路超限运输检测站等配套设施，并在公路设计过程中征求公路路政管理机构的意见。
条件下的两项义务
-/
def check_cf49fd4f3a54_25 : Branch := ⟨.dd, "新建、改建公路时", "公路建设单位", "统筹规划、建设公路路政管理执法站所、公路超限运输检测站等配套设施", "在公路设计过程中征求公路路政管理机构的意见"⟩
theorem rule_cf49fd4f3a54_25 (e) :
    evaluate check_cf49fd4f3a54_25 e = .opposed ↔ Violated check_cf49fd4f3a54_25 e :=
  conflict_iff _ _
example : tests check_cf49fd4f3a54_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第三十二条（节选）　在公路建筑控制区内设置非公路标志的，应当符合交通运输主管部门统一规划和有关设置规范，不得影响公路通行安全、畅通和公路路域环境协调。
条件下的义务与禁止
-/
def check_cf49fd4f3a54_32 : Branch := ⟨.db, "在公路建筑控制区内设置非公路标志的", "", "符合交通运输主管部门统一规划和有关设置规范", "影响公路通行安全、畅通和公路路域环境协调"⟩
theorem rule_cf49fd4f3a54_32 (e) :
    evaluate check_cf49fd4f3a54_32 e = .opposed ↔ Violated check_cf49fd4f3a54_32 e :=
  conflict_iff _ _
example : tests check_cf49fd4f3a54_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十六条（节选）　专门经营不再分装的包装种子或者受具有种子生产经营许可证的种子生产经营者书面委托代销其种子的，应当在种子销售前备案，并建立种子销售台账。
条件下的两项义务
-/
def check_013ccef456ad_26 : Branch := ⟨.dd, "专门经营不再分装的包装种子或者受具有种子生产经营许可证的种子生产经营者书面委托代销其种子的", "", "在种子销售前备案", "建立种子销售台账"⟩
theorem rule_013ccef456ad_26 (e) :
    evaluate check_013ccef456ad_26 e = .opposed ↔ Violated check_013ccef456ad_26 e :=
  conflict_iff _ _
example : tests check_013ccef456ad_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十六条（节选）　在我省发布农药广告的，应当经省农业行政主管部门审查批准；
分句条件义务
-/
def check_7d44156e580f_16 : Branch := ⟨.d, "在我省发布农药广告的", "", "经省农业行政主管部门审查批准", ""⟩
theorem rule_7d44156e580f_16 (e) :
    evaluate check_7d44156e580f_16 e = .opposed ↔ Violated check_7d44156e580f_16 e :=
  conflict_iff _ _
example : tests check_7d44156e580f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第十一条（节选）　县级以上卫生行政部门对拟准予设置医疗机构的，应当向社会公示，公示期为10日。
分句条件义务
-/
def check_eb51bd8a8dac_11 : Branch := ⟨.d, "县级以上卫生行政部门对拟准予设置医疗机构的", "", "向社会公示，公示期为10日", ""⟩
theorem rule_eb51bd8a8dac_11 (e) :
    evaluate check_eb51bd8a8dac_11 e = .opposed ↔ Violated check_eb51bd8a8dac_11 e :=
  conflict_iff _ _
example : tests check_eb51bd8a8dac_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第十八条（节选）　医疗机构的名称、诊疗科目、床位（牙椅）发生变更的，应当办理变更手续；
分句条件义务
-/
def check_eb51bd8a8dac_18 : Branch := ⟨.d, "医疗机构的名称、诊疗科目、床位（牙椅）发生变更的", "", "办理变更手续", ""⟩
theorem rule_eb51bd8a8dac_18 (e) :
    evaluate check_eb51bd8a8dac_18 e = .opposed ↔ Violated check_eb51bd8a8dac_18 e :=
  conflict_iff _ _
example : tests check_eb51bd8a8dac_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二十七条（节选）　产权人有能力维护、修缮而不维护、修缮的，县级以上人民政府应当督促其维护、修缮；
分句条件义务
-/
def check_de6d0d43c97f_27 : Branch := ⟨.d, "产权人有能力维护、修缮而不维护、修缮的", "县级以上人民政府", "督促其维护、修缮", ""⟩
theorem rule_de6d0d43c97f_27 (e) :
    evaluate check_de6d0d43c97f_27 e = .opposed ↔ Violated check_de6d0d43c97f_27 e :=
  conflict_iff _ _
example : tests check_de6d0d43c97f_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十二条（节选）　不属于本街道职权范围的，应当向县级人大常委会报告并按照有关规定办理。
分句条件义务
-/
def check_e59ace26e153_12 : Branch := ⟨.d, "不属于本街道职权范围的", "", "向县级人大常委会报告并按照有关规定办理", ""⟩
theorem rule_e59ace26e153_12 (e) :
    evaluate check_e59ace26e153_12 e = .opposed ↔ Violated check_e59ace26e153_12 e :=
  conflict_iff _ _
example : tests check_e59ace26e153_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第四十四条（节选）　公安机关在接到被申请人违反人身安全保护令的报案后，应当及时出警处置，并向人民法院通报被申请人违反人身安全保护令的情况。
条件下的两项义务
-/
def check_169c35ea7c19_44 : Branch := ⟨.dd, "公安机关在接到被申请人违反人身安全保护令的报案后", "", "及时出警处置", "向人民法院通报被申请人违反人身安全保护令的情况"⟩
theorem rule_169c35ea7c19_44 (e) :
    evaluate check_169c35ea7c19_44 e = .opposed ↔ Violated check_169c35ea7c19_44 e :=
  conflict_iff _ _
example : tests check_169c35ea7c19_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第四十条（节选）　司法行政部门对公民、法人或者其他组织投诉、举报司法鉴定机构或者司法鉴定人的，应当及时调查处理，并将调查处理结果告知投诉人、举报人。
条件下的两项义务
-/
def check_1e78d0a27883_40 : Branch := ⟨.dd, "司法行政部门对公民、法人或者其他组织投诉、举报司法鉴定机构或者司法鉴定人的", "", "及时调查处理", "将调查处理结果告知投诉人、举报人"⟩
theorem rule_1e78d0a27883_40 (e) :
    evaluate check_1e78d0a27883_40 e = .opposed ↔ Violated check_1e78d0a27883_40 e :=
  conflict_iff _ _
example : tests check_1e78d0a27883_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第十五条（节选）　未经注册登记人许可，任何单位、个人不得以商业为目的生产、销售注册登记品种的繁殖材料，不得以商业为目的将注册登记品种的繁殖材料重复使用于生产另一园艺植物品种的繁殖材料。
条件下的两项禁止
-/
def check_d5fb545428a6_15 : Branch := ⟨.bb, "未经注册登记人许可", "任何单位、个人", "以商业为目的生产、销售注册登记品种的繁殖材料", "以商业为目的将注册登记品种的繁殖材料重复使用于生产另一园艺植物品种的繁殖材料"⟩
theorem rule_d5fb545428a6_15 (e) :
    evaluate check_d5fb545428a6_15 e = .opposed ↔ Violated check_d5fb545428a6_15 e :=
  conflict_iff _ _
example : tests check_d5fb545428a6_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第二十八条（节选）　尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，矿山企业应当按照国家有关生态环境保护等规定进行封场，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_88f520676101_28 : Branch := ⟨.d, "尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后", "矿山企业", "按照国家有关生态环境保护等规定进行封场，防止造成环境污染和生态破坏", ""⟩
theorem rule_88f520676101_28 (e) :
    evaluate check_88f520676101_28 e = .opposed ↔ Violated check_88f520676101_28 e :=
  conflict_iff _ _
example : tests check_88f520676101_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十一条（节选）　确需征收的，应当依法办理。
分句条件义务
-/
def check_2a1f5f75a109_11 : Branch := ⟨.d, "确需征收的", "", "依法办理", ""⟩
theorem rule_2a1f5f75a109_11 (e) :
    evaluate check_2a1f5f75a109_11 e = .opposed ↔ Violated check_2a1f5f75a109_11 e :=
  conflict_iff _ _
example : tests check_2a1f5f75a109_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第十三条（节选）　以方言作为播音用语的，应当经国家或者省级广播电视部门批准。
分句条件义务
-/
def check_9425964b76fa_13 : Branch := ⟨.d, "以方言作为播音用语的", "", "经国家或者省级广播电视部门批准", ""⟩
theorem rule_9425964b76fa_13 (e) :
    evaluate check_9425964b76fa_13 e = .opposed ↔ Violated check_9425964b76fa_13 e :=
  conflict_iff _ _
example : tests check_9425964b76fa_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第十八条（节选）　需要使用汉语拼音的，应当加注在汉字的下方。
分句条件义务
-/
def check_9425964b76fa_18 : Branch := ⟨.d, "需要使用汉语拼音的", "", "加注在汉字的下方", ""⟩
theorem rule_9425964b76fa_18 (e) :
    evaluate check_9425964b76fa_18 e = .opposed ↔ Violated check_9425964b76fa_18 e :=
  conflict_iff _ _
example : tests check_9425964b76fa_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十六条（节选）　非农业建设经依法批准占用永久基本农田的，建设单位应当按照规定开展耕作层剥离利用工作，将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良。
分句条件义务
-/
def check_05f6355fd45e_26 : Branch := ⟨.d, "非农业建设经依法批准占用永久基本农田的", "建设单位", "按照规定开展耕作层剥离利用工作，将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良", ""⟩
theorem rule_05f6355fd45e_26 (e) :
    evaluate check_05f6355fd45e_26 e = .opposed ↔ Violated check_05f6355fd45e_26 e :=
  conflict_iff _ _
example : tests check_05f6355fd45e_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十七条（节选）　一年以上未动工建设的，应当按照规定缴纳闲置费，闲置费的缴纳标准及管理办法由省人民政府制定；
分句条件义务
-/
def check_05f6355fd45e_27 : Branch := ⟨.d, "一年以上未动工建设的", "", "按照规定缴纳闲置费，闲置费的缴纳标准及管理办法由省人民政府制定", ""⟩
theorem rule_05f6355fd45e_27 (e) :
    evaluate check_05f6355fd45e_27 e = .opposed ↔ Violated check_05f6355fd45e_27 e :=
  conflict_iff _ _
example : tests check_05f6355fd45e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第二十九条（节选）　涉及征收土地的，应当依法办理征地审批手续。
分句条件义务
-/
def check_05f6355fd45e_29 : Branch := ⟨.d, "涉及征收土地的", "", "依法办理征地审批手续", ""⟩
theorem rule_05f6355fd45e_29 (e) :
    evaluate check_05f6355fd45e_29 e = .opposed ↔ Violated check_05f6355fd45e_29 e :=
  conflict_iff _ _
example : tests check_05f6355fd45e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十九条（节选）　安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，县级以上人民政府生态环境主管部门应当会同农业农村、林业草原、水利等主管部门制定防治污染的方案，并采取相应的措施。
条件下的两项义务
-/
def check_ab2f3d2a2ddd_39 : Branch := ⟨.dd, "安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的", "县级以上人民政府生态环境主管部门", "会同农业农村、林业草原、水利等主管部门制定防治污染的方案", "采取相应的措施"⟩
theorem rule_ab2f3d2a2ddd_39 (e) :
    evaluate check_ab2f3d2a2ddd_39 e = .opposed ↔ Violated check_ab2f3d2a2ddd_39 e :=
  conflict_iff _ _
example : tests check_ab2f3d2a2ddd_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十一条（节选）　风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，并将效果评估报告报州（市）人民政府农业农村、林业草原主管部门备案。
条件下的两项义务
-/
def check_ab2f3d2a2ddd_41 : Branch := ⟨.dd, "风险管控、修复活动完成后", "土壤污染责任人", "另行委托有关单位对风险管控效果、修复效果进行评估", "将效果评估报告报州（市）人民政府农业农村、林业草原主管部门备案"⟩
theorem rule_ab2f3d2a2ddd_41 (e) :
    evaluate check_ab2f3d2a2ddd_41 e = .opposed ↔ Violated check_ab2f3d2a2ddd_41 e :=
  conflict_iff _ _
example : tests check_ab2f3d2a2ddd_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十四条（节选）　风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，并将效果评估报告报州（市）人民政府生态环境主管部门备案。
条件下的两项义务
-/
def check_ab2f3d2a2ddd_44 : Branch := ⟨.dd, "风险管控、修复活动完成后", "土壤污染责任人", "另行委托有关单位对风险管控效果、修复效果进行评估", "将效果评估报告报州（市）人民政府生态环境主管部门备案"⟩
theorem rule_ab2f3d2a2ddd_44 (e) :
    evaluate check_ab2f3d2a2ddd_44 e = .opposed ↔ Violated check_ab2f3d2a2ddd_44 e :=
  conflict_iff _ _
example : tests check_ab2f3d2a2ddd_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十五条（节选）　已经开工建设的，应当立即停止施工。
分句条件义务
-/
def check_ab2f3d2a2ddd_45 : Branch := ⟨.d, "已经开工建设的", "", "立即停止施工", ""⟩
theorem rule_ab2f3d2a2ddd_45 (e) :
    evaluate check_ab2f3d2a2ddd_45 e = .opposed ↔ Violated check_ab2f3d2a2ddd_45 e :=
  conflict_iff _ _
example : tests check_ab2f3d2a2ddd_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第十九条（节选）　承担地方志工作任务的单位、组织应当按照资料年报制度报送资料，不得无故拖延。
义务与禁止
-/
def check_d100e2576239_19 : Branch := ⟨.db, "", "承担地方志工作任务的单位、组织", "按照资料年报制度报送资料", "无故拖延"⟩
theorem rule_d100e2576239_19 (e) :
    evaluate check_d100e2576239_19 e = .opposed ↔ Violated check_d100e2576239_19 e :=
  conflict_iff _ _
example : tests check_d100e2576239_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第三十一条（节选）　确需延长的，应当在期限届满之日的30日前，向发证的城乡规划主管部门申请办理延期手续。
分句条件义务
-/
def check_bba0e05a6b9b_31 : Branch := ⟨.d, "确需延长的", "", "在期限届满之日的30日前，向发证的城乡规划主管部门申请办理延期手续", ""⟩
theorem rule_bba0e05a6b9b_31 (e) :
    evaluate check_bba0e05a6b9b_31 e = .opposed ↔ Violated check_bba0e05a6b9b_31 e :=
  conflict_iff _ _
example : tests check_bba0e05a6b9b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第三十五条（节选）　作出决定前，应当征求相关利害关系人的意见。
分句条件义务
-/
def check_bba0e05a6b9b_35 : Branch := ⟨.d, "作出决定前", "", "征求相关利害关系人的意见", ""⟩
theorem rule_bba0e05a6b9b_35 (e) :
    evaluate check_bba0e05a6b9b_35 e = .opposed ↔ Violated check_bba0e05a6b9b_35 e :=
  conflict_iff _ _
example : tests check_bba0e05a6b9b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三十一条（节选）　超过3个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_7174976d2d29_31 : Branch := ⟨.d, "超过3个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_7174976d2d29_31 (e) :
    evaluate check_7174976d2d29_31 e = .opposed ↔ Violated check_7174976d2d29_31 e :=
  conflict_iff _ _
example : tests check_7174976d2d29_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第十八条（节选）　对不符合规定条件的，应当书面告知。
分句条件义务
-/
def check_5613db692789_18 : Branch := ⟨.d, "对不符合规定条件的", "", "书面告知", ""⟩
theorem rule_5613db692789_18 (e) :
    evaluate check_5613db692789_18 e = .opposed ↔ Violated check_5613db692789_18 e :=
  conflict_iff _ _
example : tests check_5613db692789_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第二十条（节选）　任何单位和个人不得向学前教育机构进行任何形式的摊派，不得挪用学前教育机构所收取的费用。
两项禁止
-/
def check_f8a63c1ff232_20 : Branch := ⟨.bb, "", "任何单位和个人", "向学前教育机构进行任何形式的摊派", "挪用学前教育机构所收取的费用"⟩
theorem rule_f8a63c1ff232_20 (e) :
    evaluate check_f8a63c1ff232_20 e = .opposed ↔ Violated check_f8a63c1ff232_20 e :=
  conflict_iff _ _
example : tests check_f8a63c1ff232_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第二十二条（节选）　学前教育机构不得教授小学内容和进行其他超前教育或者强化训练，不得开展任何违背学龄前儿童身心发展规律的活动。
两项禁止
-/
def check_f8a63c1ff232_22 : Branch := ⟨.bb, "", "学前教育机构", "教授小学内容和进行其他超前教育或者强化训练", "开展任何违背学龄前儿童身心发展规律的活动"⟩
theorem rule_f8a63c1ff232_22 (e) :
    evaluate check_f8a63c1ff232_22 e = .opposed ↔ Violated check_f8a63c1ff232_22 e :=
  conflict_iff _ _
example : tests check_f8a63c1ff232_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第三十条（节选）　已建成的城镇居住小区没有配套学前教育机构的，所在地县级人民政府应当根据居住区规划和居住人口数量，按照国家有关规定配套建设学前教育机构。
分句条件义务
-/
def check_f8a63c1ff232_30 : Branch := ⟨.d, "已建成的城镇居住小区没有配套学前教育机构的", "所在地县级人民政府", "根据居住区规划和居住人口数量，按照国家有关规定配套建设学前教育机构", ""⟩
theorem rule_f8a63c1ff232_30 (e) :
    evaluate check_f8a63c1ff232_30 e = .opposed ↔ Violated check_f8a63c1ff232_30 e :=
  conflict_iff _ _
example : tests check_f8a63c1ff232_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十四条（节选）　学校安全事故符合启动安全事故应急预案条件的，县级以上人民政府有关部门应当立即启动应急预案；
分句条件义务
-/
def check_97b28c9ae061_44 : Branch := ⟨.d, "学校安全事故符合启动安全事故应急预案条件的", "县级以上人民政府有关部门", "立即启动应急预案", ""⟩
theorem rule_97b28c9ae061_44 (e) :
    evaluate check_97b28c9ae061_44 e = .opposed ↔ Violated check_97b28c9ae061_44 e :=
  conflict_iff _ _
example : tests check_97b28c9ae061_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十五条（节选）　出现可能影响社会稳定、扰乱社会秩序的虚假、不实信息的，应当及时澄清。
分句条件义务
-/
def check_97b28c9ae061_45 : Branch := ⟨.d, "出现可能影响社会稳定、扰乱社会秩序的虚假、不实信息的", "", "及时澄清", ""⟩
theorem rule_97b28c9ae061_45 (e) :
    evaluate check_97b28c9ae061_45 e = .opposed ↔ Violated check_97b28c9ae061_45 e :=
  conflict_iff _ _
example : tests check_97b28c9ae061_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第十六条（节选）　从业人员在100人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_2f23ad7f1a9c_16 : Branch := ⟨.d, "从业人员在100人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_2f23ad7f1a9c_16 (e) :
    evaluate check_2f23ad7f1a9c_16 e = .opposed ↔ Violated check_2f23ad7f1a9c_16 e :=
  conflict_iff _ _
example : tests check_2f23ad7f1a9c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十九条（节选）　大型群众性活动的举办或者承办单位需要设置临时性建筑物、构筑物及设施、设备的，应当对其安全性能进行检测、检验，确保其符合安全标准。
分句条件义务
-/
def check_2f23ad7f1a9c_29 : Branch := ⟨.d, "大型群众性活动的举办或者承办单位需要设置临时性建筑物、构筑物及设施、设备的", "", "对其安全性能进行检测、检验，确保其符合安全标准", ""⟩
theorem rule_2f23ad7f1a9c_29 (e) :
    evaluate check_2f23ad7f1a9c_29 e = .opposed ↔ Violated check_2f23ad7f1a9c_29 e :=
  conflict_iff _ _
example : tests check_2f23ad7f1a9c_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十条（节选）　对存在重大事故隐患的，应当及时报告所在地乡（镇）人民政府或者街道办事处和负有安全生产监督管理职责的部门。
分句条件义务
-/
def check_2f23ad7f1a9c_30 : Branch := ⟨.d, "对存在重大事故隐患的", "", "及时报告所在地乡（镇）人民政府或者街道办事处和负有安全生产监督管理职责的部门", ""⟩
theorem rule_2f23ad7f1a9c_30 (e) :
    evaluate check_2f23ad7f1a9c_30 e = .opposed ↔ Violated check_2f23ad7f1a9c_30 e :=
  conflict_iff _ _
example : tests check_2f23ad7f1a9c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三条（节选）　任何组织和个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）和不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_e4e4c62831a2_3 : Branch := ⟨.bb, "", "任何组织和个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）和不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_e4e4c62831a2_3 (e) :
    evaluate check_e4e4c62831a2_3 e = .opposed ↔ Violated check_e4e4c62831a2_3 e :=
  conflict_iff _ _
example : tests check_e4e4c62831a2_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第四十条（节选）　宗教团体、宗教院校、宗教活动场所接受境外组织和个人捐赠金额超过10万元的，应当报县级以上人民政府宗教事务部门审批；
分句条件义务
-/
def check_e4e4c62831a2_40 : Branch := ⟨.d, "宗教团体、宗教院校、宗教活动场所接受境外组织和个人捐赠金额超过10万元的", "", "报县级以上人民政府宗教事务部门审批", ""⟩
theorem rule_e4e4c62831a2_40 (e) :
    evaluate check_e4e4c62831a2_40 e = .opposed ↔ Violated check_e4e4c62831a2_40 e :=
  conflict_iff _ _
example : tests check_e4e4c62831a2_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第十九条（节选）　开展文艺、体育等专业训练的单位自行实施义务教育的，应当将招生方案、办学条件、师资经费保障、课程设置和教学计划等事项，报所在地县级教育行政部门审批。
分句条件义务
-/
def check_e8176409a317_19 : Branch := ⟨.d, "开展文艺、体育等专业训练的单位自行实施义务教育的", "", "将招生方案、办学条件、师资经费保障、课程设置和教学计划等事项，报所在地县级教育行政部门审批", ""⟩
theorem rule_e8176409a317_19 (e) :
    evaluate check_e8176409a317_19 e = .opposed ↔ Violated check_e8176409a317_19 e :=
  conflict_iff _ _
example : tests check_e8176409a317_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第十八条（节选）　确须改造、拆除的，必须报经人民防空主管部门批准。
分句条件义务
-/
def check_18edefbcb7cf_18 : Branch := ⟨.d, "确须改造、拆除的", "", "报经人民防空主管部门批准", ""⟩
theorem rule_18edefbcb7cf_18 (e) :
    evaluate check_18edefbcb7cf_18 e = .opposed ↔ Violated check_18edefbcb7cf_18 e :=
  conflict_iff _ _
example : tests check_18edefbcb7cf_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十三条（节选）　需要进一步研究办理的，应当在闭会之日起2个月内向代表反馈办理结果；
分句条件义务
-/
def check_45c62a798ac7_13 : Branch := ⟨.d, "需要进一步研究办理的", "", "在闭会之日起2个月内向代表反馈办理结果", ""⟩
theorem rule_45c62a798ac7_13 (e) :
    evaluate check_45c62a798ac7_13 e = .opposed ↔ Violated check_45c62a798ac7_13 e :=
  conflict_iff _ _
example : tests check_45c62a798ac7_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十七条（节选）　父母或者其他监护人应当保障适龄女性儿童少年接受义务教育，不得以任何理由剥夺其受教育的权利。
义务与禁止
-/
def check_8db231baf677_17 : Branch := ⟨.db, "", "父母或者其他监护人", "保障适龄女性儿童少年接受义务教育", "以任何理由剥夺其受教育的权利"⟩
theorem rule_8db231baf677_17 (e) :
    evaluate check_8db231baf677_17 e = .opposed ↔ Violated check_8db231baf677_17 e :=
  conflict_iff _ _
example : tests check_8db231baf677_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第二十五条（节选）　用人单位应当严格执行国家退休制度，不得强迫女职工提前退休或者降低其退休待遇。
义务与禁止
-/
def check_8db231baf677_25 : Branch := ⟨.db, "", "用人单位", "严格执行国家退休制度", "强迫女职工提前退休或者降低其退休待遇"⟩
theorem rule_8db231baf677_25 (e) :
    evaluate check_8db231baf677_25 e = .opposed ↔ Violated check_8db231baf677_25 e :=
  conflict_iff _ _
example : tests check_8db231baf677_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十二条（节选）　医疗卫生机构在对家庭暴力受害妇女诊疗时，应当做好诊疗记录，并协助公安机关调查。
条件下的两项义务
-/
def check_8db231baf677_42 : Branch := ⟨.dd, "医疗卫生机构在对家庭暴力受害妇女诊疗时", "", "做好诊疗记录", "协助公安机关调查"⟩
theorem rule_8db231baf677_42 (e) :
    evaluate check_8db231baf677_42 e = .opposed ↔ Violated check_8db231baf677_42 e :=
  conflict_iff _ _
example : tests check_8db231baf677_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十四条（节选）　夫妻离婚时，不得因女方劳动收入少、无劳动收入等理由少分或者不分财产给女方；
分句条件禁止
-/
def check_8db231baf677_44 : Branch := ⟨.b, "夫妻离婚时", "", "因女方劳动收入少、无劳动收入等理由少分或者不分财产给女方", ""⟩
theorem rule_8db231baf677_44 (e) :
    evaluate check_8db231baf677_44 e = .opposed ↔ Violated check_8db231baf677_44 e :=
  conflict_iff _ _
example : tests check_8db231baf677_44 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十八条（节选）　律师事务所、公证处、法律服务所、司法鉴定等机构为贫困妇女提供法律服务的，应当减免相关费用。
分句条件义务
-/
def check_8db231baf677_48 : Branch := ⟨.d, "律师事务所、公证处、法律服务所、司法鉴定等机构为贫困妇女提供法律服务的", "", "减免相关费用", ""⟩
theorem rule_8db231baf677_48 (e) :
    evaluate check_8db231baf677_48 e = .opposed ↔ Violated check_8db231baf677_48 e :=
  conflict_iff _ _
example : tests check_8db231baf677_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十一条（节选）　未经批准，不得改变工会所属企业、事业单位的产权关系，不得随意改变其隶属关系。
条件下的两项禁止
-/
def check_422f3b11db0d_31 : Branch := ⟨.bb, "未经批准", "", "改变工会所属企业、事业单位的产权关系", "随意改变其隶属关系"⟩
theorem rule_422f3b11db0d_31 (e) :
    evaluate check_422f3b11db0d_31 e = .opposed ↔ Violated check_422f3b11db0d_31 e :=
  conflict_iff _ _
example : tests check_422f3b11db0d_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第十二条（节选）　劝返无效的，应当及时向乡（镇）人民政府、街道办事处和县级教育行政部门书面报告。
分句条件义务
-/
def check_56303d26da9f_12 : Branch := ⟨.d, "劝返无效的", "", "及时向乡（镇）人民政府、街道办事处和县级教育行政部门书面报告", ""⟩
theorem rule_56303d26da9f_12 (e) :
    evaluate check_56303d26da9f_12 e = .opposed ↔ Violated check_56303d26da9f_12 e :=
  conflict_iff _ _
example : tests check_56303d26da9f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第二十四条（节选）　任何企业、组织和个人不得向未成年人提供文身服务，不得胁迫、引诱、教唆未成年人文身。
两项禁止
-/
def check_56303d26da9f_24 : Branch := ⟨.bb, "", "任何企业、组织和个人", "向未成年人提供文身服务", "胁迫、引诱、教唆未成年人文身"⟩
theorem rule_56303d26da9f_24 (e) :
    evaluate check_56303d26da9f_24 e = .opposed ↔ Violated check_56303d26da9f_24 e :=
  conflict_iff _ _
example : tests check_56303d26da9f_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三十一条（节选）　采访涉及未成年人时，应当安排熟悉未成年人身心特点的从业人员进行采访，不得直接采访受害未成年人。
条件下的义务与禁止
-/
def check_56303d26da9f_31 : Branch := ⟨.db, "采访涉及未成年人时", "", "安排熟悉未成年人身心特点的从业人员进行采访", "直接采访受害未成年人"⟩
theorem rule_56303d26da9f_31 (e) :
    evaluate check_56303d26da9f_31 e = .opposed ↔ Violated check_56303d26da9f_31 e :=
  conflict_iff _ _
example : tests check_56303d26da9f_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三十三条（节选）　村（居）民委员会发现未成年人因生活、教育、医疗、住房、监护等陷入困境的，应当及时报告乡（镇）人民政府、街道办事处，并提供帮助。
条件下的两项义务
-/
def check_56303d26da9f_33 : Branch := ⟨.dd, "村（居）民委员会发现未成年人因生活、教育、医疗、住房、监护等陷入困境的", "", "及时报告乡（镇）人民政府、街道办事处", "提供帮助"⟩
theorem rule_56303d26da9f_33 (e) :
    evaluate check_56303d26da9f_33 e = .opposed ↔ Violated check_56303d26da9f_33 e :=
  conflict_iff _ _
example : tests check_56303d26da9f_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三十六条（节选）　已经建成的，应当进行物理隔离和分别管理。
分句条件义务
-/
def check_56303d26da9f_36 : Branch := ⟨.d, "已经建成的", "", "进行物理隔离和分别管理", ""⟩
theorem rule_56303d26da9f_36 (e) :
    evaluate check_56303d26da9f_36 e = .opposed ↔ Violated check_56303d26da9f_36 e :=
  conflict_iff _ _
example : tests check_56303d26da9f_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十二条（节选）　情节严重的，村（居）民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_56303d26da9f_42 : Branch := ⟨.d, "情节严重的", "村（居）民委员会", "及时向公安机关报告", ""⟩
theorem rule_56303d26da9f_42 (e) :
    evaluate check_56303d26da9f_42 e = .opposed ↔ Violated check_56303d26da9f_42 e :=
  conflict_iff _ _
example : tests check_56303d26da9f_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十四条（节选）　教职工对未成年人实施性骚扰性侵害行为的，学校应当依法予以开除或者解聘；
分句条件义务
-/
def check_56303d26da9f_44 : Branch := ⟨.d, "教职工对未成年人实施性骚扰性侵害行为的", "学校", "依法予以开除或者解聘", ""⟩
theorem rule_56303d26da9f_44 (e) :
    evaluate check_56303d26da9f_44 e = .opposed ↔ Violated check_56303d26da9f_44 e :=
  conflict_iff _ _
example : tests check_56303d26da9f_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第四十一条（节选）　民族自治地方配备各级领导干部、录用公务员时，应当合理确定少数民族领导干部、公务员的名额和比例，并适当放宽任职和录用的条件。
条件下的两项义务
-/
def check_f6470282491c_41 : Branch := ⟨.dd, "民族自治地方配备各级领导干部、录用公务员时", "", "合理确定少数民族领导干部、公务员的名额和比例", "适当放宽任职和录用的条件"⟩
theorem rule_f6470282491c_41 (e) :
    evaluate check_f6470282491c_41 e = .opposed ↔ Violated check_f6470282491c_41 e :=
  conflict_iff _ _
example : tests check_f6470282491c_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十六条（节选）　《水土保持法》施行前已建或者在建的生产建设项目造成水土流失的，其生产建设单位或者个人必须在县级以上水行政主管部门规定的期限内，进行治理。
分句条件义务
-/
def check_0ce113956418_16 : Branch := ⟨.d, "《水土保持法》施行前已建或者在建的生产建设项目造成水土流失的", "其生产建设单位或者个人", "在县级以上水行政主管部门规定的期限内，进行治理", ""⟩
theorem rule_0ce113956418_16 (e) :
    evaluate check_0ce113956418_16 e = .opposed ↔ Violated check_0ce113956418_16 e :=
  conflict_iff _ _
example : tests check_0ce113956418_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十条（节选）　凡损坏水土保持设施的，应当向水行政主管部门缴纳水土保持设施补偿费，并负责对造成的水土流失进行治理。
条件下的两项义务
-/
def check_0ce113956418_20 : Branch := ⟨.dd, "凡损坏水土保持设施的", "", "向水行政主管部门缴纳水土保持设施补偿费", "负责对造成的水土流失进行治理"⟩
theorem rule_0ce113956418_20 (e) :
    evaluate check_0ce113956418_20 e = .opposed ↔ Violated check_0ce113956418_20 e :=
  conflict_iff _ _
example : tests check_0ce113956418_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第三十三条（节选）　州、市、县之间或者乡（镇）之间发生水事纠纷的，应当协商处理；
分句条件义务
-/
def check_69744c08ff10_33 : Branch := ⟨.d, "州、市、县之间或者乡（镇）之间发生水事纠纷的", "", "协商处理", ""⟩
theorem rule_69744c08ff10_33 (e) :
    evaluate check_69744c08ff10_33 e = .opposed ↔ Violated check_69744c08ff10_33 e :=
  conflict_iff _ _
example : tests check_69744c08ff10_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第二十四条（节选）　有条件的，应当为职工提供公益性家庭教育指导服务。
分句条件义务
-/
def check_d0a85bb772f3_24 : Branch := ⟨.d, "有条件的", "", "为职工提供公益性家庭教育指导服务", ""⟩
theorem rule_d0a85bb772f3_24 (e) :
    evaluate check_d0a85bb772f3_24 e = .opposed ↔ Violated check_d0a85bb772f3_24 e :=
  conflict_iff _ _
example : tests check_d0a85bb772f3_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十八条（节选）　少数民族语言文字和汉语言文字相互翻译或者转写时，应当符合少数民族语言文字和汉语言文字的特点和规律，不得使用带有歧视和不尊重少数民族的语言文字。
条件下的义务与禁止
-/
def check_8eb53944d164_18 : Branch := ⟨.db, "少数民族语言文字和汉语言文字相互翻译或者转写时", "", "符合少数民族语言文字和汉语言文字的特点和规律", "使用带有歧视和不尊重少数民族的语言文字"⟩
theorem rule_8eb53944d164_18 (e) :
    evaluate check_8eb53944d164_18 e = .opposed ↔ Violated check_8eb53944d164_18 e :=
  conflict_iff _ _
example : tests check_8eb53944d164_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十六条（节选）　情况复杂的，应当及时报请上级工会劳动法律监督委员会处理。
分句条件义务
-/
def check_b1b055269ebd_16 : Branch := ⟨.d, "情况复杂的", "", "及时报请上级工会劳动法律监督委员会处理", ""⟩
theorem rule_b1b055269ebd_16 (e) :
    evaluate check_b1b055269ebd_16 e = .opposed ↔ Violated check_b1b055269ebd_16 e :=
  conflict_iff _ _
example : tests check_b1b055269ebd_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第二十六条（节选）　人力资源社会保障等有关行政部门对用人单位遵守劳动法律、法规情况进行专项检查时，应当邀请同级地方总工会参加；
分句条件义务
-/
def check_b1b055269ebd_26 : Branch := ⟨.d, "人力资源社会保障等有关行政部门对用人单位遵守劳动法律、法规情况进行专项检查时", "", "邀请同级地方总工会参加", ""⟩
theorem rule_b1b055269ebd_26 (e) :
    evaluate check_b1b055269ebd_26 e = .opposed ↔ Violated check_b1b055269ebd_26 e :=
  conflict_iff _ _
example : tests check_b1b055269ebd_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十九条（节选）　单位设置卫星地面接收设施的，应当按照规定提出申请，报省广播电视行政部门审批。
分句条件义务
-/
def check_729dd2e81900_19 : Branch := ⟨.d, "单位设置卫星地面接收设施的", "", "按照规定提出申请，报省广播电视行政部门审批", ""⟩
theorem rule_729dd2e81900_19 (e) :
    evaluate check_729dd2e81900_19 e = .opposed ↔ Violated check_729dd2e81900_19 e :=
  conflict_iff _ _
example : tests check_729dd2e81900_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第九条（节选）　各级住房城乡建设行政主管部门在收到资质申请报告及有关材料后，应当在一个月以内予以答复，不得无故拖延。
条件下的义务与禁止
-/
def check_5ef6de54a6c4_9 : Branch := ⟨.db, "各级住房城乡建设行政主管部门在收到资质申请报告及有关材料后", "", "在一个月以内予以答复", "无故拖延"⟩
theorem rule_5ef6de54a6c4_9 (e) :
    evaluate check_5ef6de54a6c4_9 e = .opposed ↔ Violated check_5ef6de54a6c4_9 e :=
  conflict_iff _ _
example : tests check_5ef6de54a6c4_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十二条（节选）　取得资质证书的单位撤销、分立、合并时，应当到原资质审批部门办理资质证书注销手续；
分句条件义务
-/
def check_5ef6de54a6c4_12 : Branch := ⟨.d, "取得资质证书的单位撤销、分立、合并时", "", "到原资质审批部门办理资质证书注销手续", ""⟩
theorem rule_5ef6de54a6c4_12 (e) :
    evaluate check_5ef6de54a6c4_12 e = .opposed ↔ Violated check_5ef6de54a6c4_12 e :=
  conflict_iff _ _
example : tests check_5ef6de54a6c4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十三条（节选）　建设工程勘察、设计成果提交建设单位时，应当有设计、校对、审核、审定人的本人签字和打印实名，并加盖出图专用章及相应注册建筑师、勘察设计注册工程师执业专用章。
条件下的两项义务
-/
def check_15849bb47fa9_23 : Branch := ⟨.dd, "建设工程勘察、设计成果提交建设单位时", "", "有设计、校对、审核、审定人的本人签字和打印实名", "加盖出图专用章及相应注册建筑师、勘察设计注册工程师执业专用章"⟩
theorem rule_15849bb47fa9_23 (e) :
    evaluate check_15849bb47fa9_23 e = .opposed ↔ Violated check_15849bb47fa9_23 e :=
  conflict_iff _ _
example : tests check_15849bb47fa9_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第三十五条（节选）　地震等自然灾害发生后，勘察、设计单位应当参与建设工程灾害评估鉴定，并提出相应的技术处理方案。
条件下的两项义务
-/
def check_15849bb47fa9_35 : Branch := ⟨.dd, "地震等自然灾害发生后", "勘察、设计单位", "参与建设工程灾害评估鉴定", "提出相应的技术处理方案"⟩
theorem rule_15849bb47fa9_35 (e) :
    evaluate check_15849bb47fa9_35 e = .opposed ↔ Violated check_15849bb47fa9_35 e :=
  conflict_iff _ _
example : tests check_15849bb47fa9_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第二十一条（节选）　建设、交通、水利、电力、铁路、民航等有关部门在进行建设工程初步设计审查时，应当审查抗震设防的内容；
分句条件义务
-/
def check_6f45621a6835_21 : Branch := ⟨.d, "建设、交通、水利、电力、铁路、民航等有关部门在进行建设工程初步设计审查时", "", "审查抗震设防的内容", ""⟩
theorem rule_6f45621a6835_21 (e) :
    evaluate check_6f45621a6835_21 e = .opposed ↔ Violated check_6f45621a6835_21 e :=
  conflict_iff _ _
example : tests check_6f45621a6835_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第二十五条（节选）　施工图退还建设单位后，建设单位应当要求原勘察设计单位进行修改，并将修改后的施工图报原审查机构审查。
条件下的两项义务
-/
def check_6f45621a6835_25 : Branch := ⟨.dd, "施工图退还建设单位后", "建设单位", "要求原勘察设计单位进行修改", "将修改后的施工图报原审查机构审查"⟩
theorem rule_6f45621a6835_25 (e) :
    evaluate check_6f45621a6835_25 e = .opposed ↔ Violated check_6f45621a6835_25 e :=
  conflict_iff _ _
example : tests check_6f45621a6835_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十一条（节选）　工程量清单编制单位应当对其编制质量及深度负责，并不得同时接受投标单位的投标报价咨询等活动。
义务与禁止
-/
def check_573adf6dec53_11 : Branch := ⟨.db, "", "工程量清单编制单位", "对其编制质量及深度负责", "同时接受投标单位的投标报价咨询等活动"⟩
theorem rule_573adf6dec53_11 (e) :
    evaluate check_573adf6dec53_11 e = .opposed ↔ Violated check_573adf6dec53_11 e :=
  conflict_iff _ _
example : tests check_573adf6dec53_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十八条（节选）　勘察、设计单位应当按资质等级、业务范围承接业务，不得无证或者超越资质等级承接勘察、设计任务。
义务与禁止
-/
def check_4b13c7f8c6f2_18 : Branch := ⟨.db, "", "勘察、设计单位", "按资质等级、业务范围承接业务", "无证或者超越资质等级承接勘察、设计任务"⟩
theorem rule_4b13c7f8c6f2_18 (e) :
    evaluate check_4b13c7f8c6f2_18 e = .opposed ↔ Violated check_4b13c7f8c6f2_18 e :=
  conflict_iff _ _
example : tests check_4b13c7f8c6f2_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第二十三条（节选）　施工单位必须按资质等级承接工程，不得无证施工或者超越资质等级承包工程。
义务与禁止
-/
def check_4b13c7f8c6f2_23 : Branch := ⟨.db, "", "施工单位", "按资质等级承接工程", "无证施工或者超越资质等级承包工程"⟩
theorem rule_4b13c7f8c6f2_23 (e) :
    evaluate check_4b13c7f8c6f2_23 e = .opposed ↔ Violated check_4b13c7f8c6f2_23 e :=
  conflict_iff _ _
example : tests check_4b13c7f8c6f2_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十六条（节选）　本人因特殊原因不能前往登记的，应当委托其亲属或者所在单位代为登记。
分句条件义务
-/
def check_4cf538d97d2c_16 : Branch := ⟨.d, "本人因特殊原因不能前往登记的", "", "委托其亲属或者所在单位代为登记", ""⟩
theorem rule_4cf538d97d2c_16 (e) :
    evaluate check_4cf538d97d2c_16 e = .opposed ↔ Violated check_4cf538d97d2c_16 e :=
  conflict_iff _ _
example : tests check_4cf538d97d2c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十二条（节选）　签订劳动合同并且本人要求顺延劳动合同期限的，原单位应当按其服役年限顺延。
分句条件义务
-/
def check_4cf538d97d2c_32 : Branch := ⟨.d, "签订劳动合同并且本人要求顺延劳动合同期限的", "原单位", "按其服役年限顺延", ""⟩
theorem rule_4cf538d97d2c_32 (e) :
    evaluate check_4cf538d97d2c_32 e = .opposed ↔ Violated check_4cf538d97d2c_32 e :=
  conflict_iff _ _
example : tests check_4cf538d97d2c_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十八条（节选）　原是机关、团体、企业事业单位职工的，原单位应当准予复工、复职；
分句条件义务
-/
def check_4cf538d97d2c_38 : Branch := ⟨.d, "原是机关、团体、企业事业单位职工的", "原单位", "准予复工、复职", ""⟩
theorem rule_4cf538d97d2c_38 (e) :
    evaluate check_4cf538d97d2c_38 e = .opposed ↔ Violated check_4cf538d97d2c_38 e :=
  conflict_iff _ _
example : tests check_4cf538d97d2c_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第三十六条（节选）　民政部门、其他有关部门或者慈善行业组织接到投诉、举报后，应当及时调查处理，并向投诉、举报的单位和个人反馈调查处理结果。
条件下的两项义务
-/
def check_df51939f6279_36 : Branch := ⟨.dd, "民政部门、其他有关部门或者慈善行业组织接到投诉、举报后", "", "及时调查处理", "向投诉、举报的单位和个人反馈调查处理结果"⟩
theorem rule_df51939f6279_36 (e) :
    evaluate check_df51939f6279_36 e = .opposed ↔ Violated check_df51939f6279_36 e :=
  conflict_iff _ _
example : tests check_df51939f6279_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十一条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_825220ef7a38_31 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_825220ef7a38_31 (e) :
    evaluate check_825220ef7a38_31 e = .opposed ↔ Violated check_825220ef7a38_31 e :=
  conflict_iff _ _
example : tests check_825220ef7a38_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十五条（节选）　招标人不得对招标代理机构提出不符合招标投标法律、法规规定的要求，不得与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益。
两项禁止
-/
def check_9f542fa7761f_15 : Branch := ⟨.bb, "", "招标人", "对招标代理机构提出不符合招标投标法律、法规规定的要求", "与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_9f542fa7761f_15 (e) :
    evaluate check_9f542fa7761f_15 e = .opposed ↔ Violated check_9f542fa7761f_15 e :=
  conflict_iff _ _
example : tests check_9f542fa7761f_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三十八条（节选）　招标人不得指定分包人，不得同意中标人将主体、关键性工作分包他人。
两项禁止
-/
def check_9f542fa7761f_38 : Branch := ⟨.bb, "", "招标人", "指定分包人", "同意中标人将主体、关键性工作分包他人"⟩
theorem rule_9f542fa7761f_38 (e) :
    evaluate check_9f542fa7761f_38 e = .opposed ↔ Violated check_9f542fa7761f_38 e :=
  conflict_iff _ _
example : tests check_9f542fa7761f_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第十七条（节选）　县级以上人民政府交通运输行政主管部门在编制交通运输发展规划时，应当合理布局旅游交通线路、旅游公共服务设施等，并征求同级旅游行政主管部门的意见。
条件下的两项义务
-/
def check_2b4b74dd4243_17 : Branch := ⟨.dd, "县级以上人民政府交通运输行政主管部门在编制交通运输发展规划时", "", "合理布局旅游交通线路、旅游公共服务设施等", "征求同级旅游行政主管部门的意见"⟩
theorem rule_2b4b74dd4243_17 (e) :
    evaluate check_2b4b74dd4243_17 e = .opposed ↔ Violated check_2b4b74dd4243_17 e :=
  conflict_iff _ _
example : tests check_2b4b74dd4243_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十五条（节选）　无线电管理机构作出是否许可决定前，应当组织专家论证；
分句条件义务
-/
def check_7de1530649c5_15 : Branch := ⟨.d, "无线电管理机构作出是否许可决定前", "", "组织专家论证", ""⟩
theorem rule_7de1530649c5_15 (e) :
    evaluate check_7de1530649c5_15 e = .opposed ↔ Violated check_7de1530649c5_15 e :=
  conflict_iff _ _
example : tests check_7de1530649c5_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十九条（节选）　不能达成一致意见的，无线电管理机构应当及时协调处理。
分句条件义务
-/
def check_7de1530649c5_19 : Branch := ⟨.d, "不能达成一致意见的", "无线电管理机构", "及时协调处理", ""⟩
theorem rule_7de1530649c5_19 (e) :
    evaluate check_7de1530649c5_19 e = .opposed ↔ Violated check_7de1530649c5_19 e :=
  conflict_iff _ _
example : tests check_7de1530649c5_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十二条（节选）　不符合电磁环境保护规划的，建设单位应当变更选址方案；
分句条件义务
-/
def check_7de1530649c5_22 : Branch := ⟨.d, "不符合电磁环境保护规划的", "建设单位", "变更选址方案", ""⟩
theorem rule_7de1530649c5_22 (e) :
    evaluate check_7de1530649c5_22 e = .opposed ↔ Violated check_7de1530649c5_22 e :=
  conflict_iff _ _
example : tests check_7de1530649c5_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第三十条（节选）　进行无线电监督检查时，应当有两名以上监督检查人员并出示行政执法的有关证件。
分句条件义务
-/
def check_aeea00442006_30 : Branch := ⟨.d, "进行无线电监督检查时", "", "有两名以上监督检查人员并出示行政执法的有关证件", ""⟩
theorem rule_aeea00442006_30 (e) :
    evaluate check_aeea00442006_30 e = .opposed ↔ Violated check_aeea00442006_30 e :=
  conflict_iff _ _
example : tests check_aeea00442006_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第三十条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_ca9129c41251_30 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_ca9129c41251_30 (e) :
    evaluate check_ca9129c41251_30 e = .opposed ↔ Violated check_ca9129c41251_30 e :=
  conflict_iff _ _
example : tests check_ca9129c41251_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第三十三条（节选）　未取得污水排入排水管网许可证的，不得向城镇排水设施排放污水。
分句条件禁止
-/
def check_ca9129c41251_33 : Branch := ⟨.b, "未取得污水排入排水管网许可证的", "", "向城镇排水设施排放污水", ""⟩
theorem rule_ca9129c41251_33 (e) :
    evaluate check_ca9129c41251_33 e = .opposed ↔ Violated check_ca9129c41251_33 e :=
  conflict_iff _ _
example : tests check_ca9129c41251_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十五条（节选）　已耕种的，应当退耕还林。
分句条件义务
-/
def check_bd7f344690f6_15 : Branch := ⟨.d, "已耕种的", "", "退耕还林", ""⟩
theorem rule_bd7f344690f6_15 (e) :
    evaluate check_bd7f344690f6_15 e = .opposed ↔ Violated check_bd7f344690f6_15 e :=
  conflict_iff _ _
example : tests check_bd7f344690f6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第十五条（节选）　当事人不在场的，应当在事后通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_9374027db797_15 : Branch := ⟨.dd, "当事人不在场的", "", "在事后通知当事人", "依法作出处理"⟩
theorem rule_9374027db797_15 (e) :
    evaluate check_9374027db797_15 e = .opposed ↔ Violated check_9374027db797_15 e :=
  conflict_iff _ _
example : tests check_9374027db797_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十六条（节选）　确需改变绿地用途的，应当报经园林绿化行政主管部门批准。
分句条件义务
-/
def check_1b5e79f708cb_36 : Branch := ⟨.d, "确需改变绿地用途的", "", "报经园林绿化行政主管部门批准", ""⟩
theorem rule_1b5e79f708cb_36 (e) :
    evaluate check_1b5e79f708cb_36 e = .opposed ↔ Violated check_1b5e79f708cb_36 e :=
  conflict_iff _ _
example : tests check_1b5e79f708cb_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第二十八条（节选）　事业单位经批准合并、分设的，应当重新核定事业编制；
分句条件义务
-/
def check_9e3bf129cc3b_28 : Branch := ⟨.d, "事业单位经批准合并、分设的", "", "重新核定事业编制", ""⟩
theorem rule_9e3bf129cc3b_28 (e) :
    evaluate check_9e3bf129cc3b_28 e = .opposed ↔ Violated check_9e3bf129cc3b_28 e :=
  conflict_iff _ _
example : tests check_9e3bf129cc3b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第三十七条（节选）　村民委员会成员因为辞职、罢免、职务终止而出现主任缺额或者成员人数不足3人时，村民委员会应当在3个月内召开村民会议或者村民代表会议，按照本办法有关规定进行补选。
分句条件义务
-/
def check_b17795a7fa49_37 : Branch := ⟨.d, "村民委员会成员因为辞职、罢免、职务终止而出现主任缺额或者成员人数不足3人时", "村民委员会", "在3个月内召开村民会议或者村民代表会议，按照本办法有关规定进行补选", ""⟩
theorem rule_b17795a7fa49_37 (e) :
    evaluate check_b17795a7fa49_37 e = .opposed ↔ Violated check_b17795a7fa49_37 e :=
  conflict_iff _ _
example : tests check_b17795a7fa49_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十六条（节选）　生态保护缓冲区、绿色发展区内原建成的和在建的工矿企业和其他项目未做到达标排放的，应当限期治理；
分句条件义务
-/
def check_3987c82b6028_26 : Branch := ⟨.d, "生态保护缓冲区、绿色发展区内原建成的和在建的工矿企业和其他项目未做到达标排放的", "", "限期治理", ""⟩
theorem rule_3987c82b6028_26 (e) :
    evaluate check_3987c82b6028_26 e = .opposed ↔ Violated check_3987c82b6028_26 e :=
  conflict_iff _ _
example : tests check_3987c82b6028_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十三条（节选）　需要填报排污登记表的，应当依法填报有关排污信息。
分句条件义务
-/
def check_3987c82b6028_33 : Branch := ⟨.d, "需要填报排污登记表的", "", "依法填报有关排污信息", ""⟩
theorem rule_3987c82b6028_33 (e) :
    evaluate check_3987c82b6028_33 e = .opposed ↔ Violated check_3987c82b6028_33 e :=
  conflict_iff _ _
example : tests check_3987c82b6028_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十八条（节选）　杞麓湖流域内的住宿、餐饮等经营者应当配套建设污水处理和垃圾收集设施，不得将污水和垃圾直接排入杞麓湖及入湖河道、沟渠、水库等。
义务与禁止
-/
def check_3987c82b6028_38 : Branch := ⟨.db, "", "杞麓湖流域内的住宿、餐饮等经营者", "配套建设污水处理和垃圾收集设施", "将污水和垃圾直接排入杞麓湖及入湖河道、沟渠、水库等"⟩
theorem rule_3987c82b6028_38 (e) :
    evaluate check_3987c82b6028_38 e = .opposed ↔ Violated check_3987c82b6028_38 e :=
  conflict_iff _ _
example : tests check_3987c82b6028_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第十七条（节选）　以互换、转让或者其他方式改变林地权属的，应当签订书面协议，并向原发证机关申请办理变更登记手续。
条件下的两项义务
-/
def check_728fa0ad8392_17 : Branch := ⟨.dd, "以互换、转让或者其他方式改变林地权属的", "", "签订书面协议", "向原发证机关申请办理变更登记手续"⟩
theorem rule_728fa0ad8392_17 (e) :
    evaluate check_728fa0ad8392_17 e = .opposed ↔ Violated check_728fa0ad8392_17 e :=
  conflict_iff _ _
example : tests check_728fa0ad8392_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十二条（节选）　造成损害的，当事人应当依法承担赔偿责任。
分句条件义务
-/
def check_728fa0ad8392_22 : Branch := ⟨.d, "造成损害的", "当事人", "依法承担赔偿责任", ""⟩
theorem rule_728fa0ad8392_22 (e) :
    evaluate check_728fa0ad8392_22 e = .opposed ↔ Violated check_728fa0ad8392_22 e :=
  conflict_iff _ _
example : tests check_728fa0ad8392_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十七条（节选）　确需占用林地的，应当依法办理审批手续。
分句条件义务
-/
def check_728fa0ad8392_37 : Branch := ⟨.d, "确需占用林地的", "", "依法办理审批手续", ""⟩
theorem rule_728fa0ad8392_37 (e) :
    evaluate check_728fa0ad8392_37 e = .opposed ↔ Violated check_728fa0ad8392_37 e :=
  conflict_iff _ _
example : tests check_728fa0ad8392_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十三条（节选）　未经审定但生产确需使用的，应当经省林木品种审定委员会认定。
分句条件义务
-/
def check_b940776861cd_13 : Branch := ⟨.d, "未经审定但生产确需使用的", "", "经省林木品种审定委员会认定", ""⟩
theorem rule_b940776861cd_13 (e) :
    evaluate check_b940776861cd_13 e = .opposed ↔ Violated check_b940776861cd_13 e :=
  conflict_iff _ _
example : tests check_b940776861cd_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第二十二条（节选）　林木种子生产经营者利用广告宣传其产品的，应当提供林木种子质量检验证书；
分句条件义务
-/
def check_b940776861cd_22 : Branch := ⟨.d, "林木种子生产经营者利用广告宣传其产品的", "", "提供林木种子质量检验证书", ""⟩
theorem rule_b940776861cd_22 (e) :
    evaluate check_b940776861cd_22 e = .opposed ↔ Violated check_b940776861cd_22 e :=
  conflict_iff _ _
example : tests check_b940776861cd_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第四条（节选）　对举报窃电的，应当给予保密；
分句条件义务
-/
def check_14a00067ac08_4 : Branch := ⟨.d, "对举报窃电的", "", "给予保密", ""⟩
theorem rule_14a00067ac08_4 (e) :
    evaluate check_14a00067ac08_4 e = .opposed ↔ Violated check_14a00067ac08_4 e :=
  conflict_iff _ _
example : tests check_14a00067ac08_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织委托档案服务时，应当对档案服务企业的服务进行全程指导和监督，确保档案安全和服务质量。
分句条件义务
-/
def check_771023c484ae_32 : Branch := ⟨.d, "档案馆和机关、团体、企业事业单位以及其他组织委托档案服务时", "", "对档案服务企业的服务进行全程指导和监督，确保档案安全和服务质量", ""⟩
theorem rule_771023c484ae_32 (e) :
    evaluate check_771023c484ae_32 e = .opposed ↔ Violated check_771023c484ae_32 e :=
  conflict_iff _ _
example : tests check_771023c484ae_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十七条（节选）　任何单位和个人不得破坏和侵占森林防火通道、标志、宣传碑（牌）、瞭望台（塔）、隔离带、设施设备，不得干扰依法设置的森林防火专用电台频率的正常使用。
两项禁止
-/
def check_329dec0875f5_27 : Branch := ⟨.bb, "", "任何单位和个人", "破坏和侵占森林防火通道、标志、宣传碑（牌）、瞭望台（塔）、隔离带、设施设备", "干扰依法设置的森林防火专用电台频率的正常使用"⟩
theorem rule_329dec0875f5_27 (e) :
    evaluate check_329dec0875f5_27 e = .opposed ↔ Violated check_329dec0875f5_27 e :=
  conflict_iff _ _
example : tests check_329dec0875f5_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第十七条（节选）　有产妇和婴儿死亡以及新生儿出生缺陷情况的，应当向卫生健康行政主管部门报告。
分句条件义务
-/
def check_edad8907ec2f_17 : Branch := ⟨.d, "有产妇和婴儿死亡以及新生儿出生缺陷情况的", "", "向卫生健康行政主管部门报告", ""⟩
theorem rule_edad8907ec2f_17 (e) :
    evaluate check_edad8907ec2f_17 e = .opposed ↔ Violated check_edad8907ec2f_17 e :=
  conflict_iff _ _
example : tests check_edad8907ec2f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十条（节选）　对不予批准的，应当书面说明理由。
分句条件义务
-/
def check_3235798723b2_10 : Branch := ⟨.d, "对不予批准的", "", "书面说明理由", ""⟩
theorem rule_3235798723b2_10 (e) :
    evaluate check_3235798723b2_10 e = .opposed ↔ Violated check_3235798723b2_10 e :=
  conflict_iff _ _
example : tests check_3235798723b2_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二十四条（节选）　以货币、实物形式出资的，应当由具有资质的会计师事务所出具验资报告；
分句条件义务
-/
def check_3235798723b2_24 : Branch := ⟨.d, "以货币、实物形式出资的", "", "由具有资质的会计师事务所出具验资报告", ""⟩
theorem rule_3235798723b2_24 (e) :
    evaluate check_3235798723b2_24 e = .opposed ↔ Violated check_3235798723b2_24 e :=
  conflict_iff _ _
example : tests check_3235798723b2_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二十八条（节选）　民办学校应当按照国家有关规定面向社会自主招生，不得委托个人进行招生活动。
义务与禁止
-/
def check_3235798723b2_28 : Branch := ⟨.db, "", "民办学校", "按照国家有关规定面向社会自主招生", "委托个人进行招生活动"⟩
theorem rule_3235798723b2_28 (e) :
    evaluate check_3235798723b2_28 e = .opposed ↔ Violated check_3235798723b2_28 e :=
  conflict_iff _ _
example : tests check_3235798723b2_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第十五条（节选）　不能收回的，应当采取安全措施并及时通报民航云南安全监管机构、民航云南空管机构。
分句条件义务
-/
def check_bbc689f75d0d_15 : Branch := ⟨.d, "不能收回的", "", "采取安全措施并及时通报民航云南安全监管机构、民航云南空管机构", ""⟩
theorem rule_bbc689f75d0d_15 (e) :
    evaluate check_bbc689f75d0d_15 e = .opposed ↔ Violated check_bbc689f75d0d_15 e :=
  conflict_iff _ _
example : tests check_bbc689f75d0d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第十一条（节选）　因重点工程建设、城市建设规划需要迁移一般气象台（站）的，建设单位必须提前一年报经省气象主管部门批准；
分句条件义务
-/
def check_c062fce615cc_11 : Branch := ⟨.d, "因重点工程建设、城市建设规划需要迁移一般气象台（站）的", "建设单位", "提前一年报经省气象主管部门批准", ""⟩
theorem rule_c062fce615cc_11 (e) :
    evaluate check_c062fce615cc_11 e = .opposed ↔ Violated check_c062fce615cc_11 e :=
  conflict_iff _ _
example : tests check_c062fce615cc_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二十七条（节选）　防雷装置设计图纸不符合国务院气象主管部门规定的要求的，不得交付施工；
分句条件禁止
-/
def check_c062fce615cc_27 : Branch := ⟨.b, "防雷装置设计图纸不符合国务院气象主管部门规定的要求的", "", "交付施工", ""⟩
theorem rule_c062fce615cc_27 (e) :
    evaluate check_c062fce615cc_27 e = .opposed ↔ Violated check_c062fce615cc_27 e :=
  conflict_iff _ _
example : tests check_c062fce615cc_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第三十七条（节选）　作出解除气象灾害应急措施决定时，应当立即向社会公布，并解除已经采取的有关措施。
条件下的两项义务
-/
def check_f9edccf1ee61_37 : Branch := ⟨.dd, "作出解除气象灾害应急措施决定时", "", "立即向社会公布", "解除已经采取的有关措施"⟩
theorem rule_f9edccf1ee61_37 (e) :
    evaluate check_f9edccf1ee61_37 e = .opposed ↔ Violated check_f9edccf1ee61_37 e :=
  conflict_iff _ _
example : tests check_f9edccf1ee61_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第六条（节选）　水利工程建成并确定水利工程管理单位后，应当按照水利建设工程验收规程组织竣工验收，验收合格后方能交付管理使用。
分句条件义务
-/
def check_9b95c1a0a03f_6 : Branch := ⟨.d, "水利工程建成并确定水利工程管理单位后", "", "按照水利建设工程验收规程组织竣工验收，验收合格后方能交付管理使用", ""⟩
theorem rule_9b95c1a0a03f_6 (e) :
    evaluate check_9b95c1a0a03f_6 e = .opposed ↔ Violated check_9b95c1a0a03f_6 e :=
  conflict_iff _ _
example : tests check_9b95c1a0a03f_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第三十一条（节选）　开发水利风景资源和开展水利工程经营的，应当确保工程、生态和水质安全，不得损害公共利益。
条件下的义务与禁止
-/
def check_9b95c1a0a03f_31 : Branch := ⟨.db, "开发水利风景资源和开展水利工程经营的", "", "确保工程、生态和水质安全", "损害公共利益"⟩
theorem rule_9b95c1a0a03f_31 (e) :
    evaluate check_9b95c1a0a03f_31 e = .opposed ↔ Violated check_9b95c1a0a03f_31 e :=
  conflict_iff _ _
example : tests check_9b95c1a0a03f_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第十五条（节选）　在25度以上陡坡地种植林木的，应当对原生植被进行保护利用，并采取梯地、鱼鳞坑、水平阶、蓄排水设施等水土保持措施。
条件下的两项义务
-/
def check_abd02babb14d_15 : Branch := ⟨.dd, "在25度以上陡坡地种植林木的", "", "对原生植被进行保护利用", "采取梯地、鱼鳞坑、水平阶、蓄排水设施等水土保持措施"⟩
theorem rule_abd02babb14d_15 (e) :
    evaluate check_abd02babb14d_15 e = .opposed ↔ Violated check_abd02babb14d_15 e :=
  conflict_iff _ _
example : tests check_abd02babb14d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第十八条（节选）　生产建设单位在进行主体工程初步设计或者施工图设计时，应当根据水土保持方案和有关标准，同时开展水土保持初步设计或者施工图设计。
分句条件义务
-/
def check_abd02babb14d_18 : Branch := ⟨.d, "生产建设单位在进行主体工程初步设计或者施工图设计时", "", "根据水土保持方案和有关标准，同时开展水土保持初步设计或者施工图设计", ""⟩
theorem rule_abd02babb14d_18 (e) :
    evaluate check_abd02babb14d_18 e = .opposed ↔ Violated check_abd02babb14d_18 e :=
  conflict_iff _ _
example : tests check_abd02babb14d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
