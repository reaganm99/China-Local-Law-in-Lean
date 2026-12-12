import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第六条（节选）　编制海南国际旅游岛建设发展相关专项规划和旅游区域规划，应当广泛征求专家和社会公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
同案两步履行核对
-/
def check_9227e2f3ffe9_6 : Rule :=
  ⟨"编制海南国际旅游岛建设发展相关专项规划和旅游区域规划，应当", "广泛征求专家和社会公众的意见", "并", "在报送审批的材料中附具意见采纳情况及理由", .must⟩
theorem rule_9227e2f3ffe9_6 (e : Evidence) :
    review check_9227e2f3ffe9_6 e = .met ↔ complete check_9227e2f3ffe9_6 e :=
  met_iff check_9227e2f3ffe9_6 e
example : tests check_9227e2f3ffe9_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二十七条（节选）　对举报案件，有关机关或者单位应当登记造册，并在各自的职责范围内及时处理。
同案两步履行核对
-/
def check_d858a1088755_27 : Rule :=
  ⟨"对举报案件，有关机关或者单位应当", "登记造册", "并", "在各自的职责范围内及时处理", .must⟩
theorem rule_d858a1088755_27 (e : Evidence) :
    review check_d858a1088755_27 e = .met ↔ complete check_d858a1088755_27 e :=
  met_iff check_d858a1088755_27 e
example : tests check_d858a1088755_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十五条（节选）　省人民代表大会有关专门委员会或者省人大常委会有关工作委员会应当跟踪督办，并向省人大常委会主任会议报告督办情况。
同案两步履行核对
-/
def check_a51730f02f87_25 : Rule :=
  ⟨"省人民代表大会有关专门委员会或者省人大常委会有关工作委员会应当", "跟踪督办", "并", "向省人大常委会主任会议报告督办情况", .must⟩
theorem rule_a51730f02f87_25 (e : Evidence) :
    review check_a51730f02f87_25 e = .met ↔ complete check_a51730f02f87_25 e :=
  met_iff check_a51730f02f87_25 e
example : tests check_a51730f02f87_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第十六条（节选）　养老机构提供的服务应当符合养老机构基本规范等有关国家标准、行业标准或者规范，不得擅自降低服务标准。
同案履行及禁止核对
-/
def check_0d894aa28dd8_16 : Rule :=
  ⟨"养老机构提供的服务应当", "符合养老机构基本规范等有关国家标准、行业标准或者规范", "不得", "擅自降低服务标准", .mustNot⟩
theorem rule_0d894aa28dd8_16 (e : Evidence) :
    review check_0d894aa28dd8_16 e = .met ↔ complete check_0d894aa28dd8_16 e :=
  met_iff check_0d894aa28dd8_16 e
example : tests check_0d894aa28dd8_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十七条（节选）　对举报案件，有关机关或者单位应当登记造册，并在各自的职责范围内及时处理。
同案两步履行核对
-/
def check_85a1932dad39_27 : Rule :=
  ⟨"对举报案件，有关机关或者单位应当", "登记造册", "并", "在各自的职责范围内及时处理", .must⟩
theorem rule_85a1932dad39_27 (e : Evidence) :
    review check_85a1932dad39_27 e = .met ↔ complete check_85a1932dad39_27 e :=
  met_iff check_85a1932dad39_27 e
example : tests check_85a1932dad39_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十九条（节选）　城镇各类建设项目附属的绿化工程应当与主体工程同时规划、设计，并统一安排施工。
同案两步履行核对
-/
def check_aeadc4615c3a_19 : Rule :=
  ⟨"城镇各类建设项目附属的绿化工程应当", "与主体工程同时规划、设计", "并", "统一安排施工", .must⟩
theorem rule_aeadc4615c3a_19 (e : Evidence) :
    review check_aeadc4615c3a_19 e = .met ↔ complete check_aeadc4615c3a_19 e :=
  met_iff check_aeadc4615c3a_19 e
example : tests check_aeadc4615c3a_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十二条（节选）　化解纠纷单位和组织收到化解纠纷申请，律师等法律工作者接受法律咨询、委托代理，应当告知当事人各类化解纠纷途径及其特点要求，引导当事人依法理性选择纠纷化解途径。
并列行动分别核对
-/
def check_efdd6ec6e3bf_22 : Rule :=
  ⟨"化解纠纷单位和组织收到化解纠纷申请，律师等法律工作者接受法律咨询、委托代理，应当", "告知当事人各类化解纠纷途径及其特点要求", "", "引导当事人依法理性选择纠纷化解途径", .must⟩
theorem rule_efdd6ec6e3bf_22 (e : Evidence) :
    review check_efdd6ec6e3bf_22 e = .met ↔ complete check_efdd6ec6e3bf_22 e :=
  met_iff check_efdd6ec6e3bf_22 e
example : tests check_efdd6ec6e3bf_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十二条（节选）　承包期内，承包方家庭成员因分户、离婚而申请分别签订承包合同的，发包方应当与分立后的集体经济组织成员签订承包合同，并报有关部门换发土地承包经营权证或者林权证。
同案两步履行核对
-/
def check_12f4262db827_12 : Rule :=
  ⟨"承包期内，承包方家庭成员因分户、离婚而申请分别签订承包合同的，发包方应当", "与分立后的集体经济组织成员签订承包合同", "并", "报有关部门换发土地承包经营权证或者林权证", .must⟩
theorem rule_12f4262db827_12 (e : Evidence) :
    review check_12f4262db827_12 e = .met ↔ complete check_12f4262db827_12 e :=
  met_iff check_12f4262db827_12 e
example : tests check_12f4262db827_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第十二条（节选）　鱼、虾、蟹、贝、藻类的自然产卵场、索饵场、重要的洄游通道以及船舶避风锚地等停泊场地必须予以保护，不得划作养殖场所。
同案履行及禁止核对
-/
def check_0e1f08581592_12 : Rule :=
  ⟨"鱼、虾、蟹、贝、藻类的自然产卵场、索饵场、重要的洄游通道以及船舶避风锚地等停泊场地必须", "予以保护", "不得", "划作养殖场所", .mustNot⟩
theorem rule_0e1f08581592_12 (e : Evidence) :
    review check_0e1f08581592_12 e = .met ↔ complete check_0e1f08581592_12 e :=
  met_iff check_0e1f08581592_12 e
example : tests check_0e1f08581592_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文节选
第十五条（节选）　外国人在本省对有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物进行野外考察或者在野外拍摄视听作品，应当向市、县、自治县人民政府野生动物保护主管部门或者省人民政府野生动物保护主管部门授权的单位报告，并遵守有关法律法规的规定。
同案两步履行核对
-/
def check_a98e0f40762a_15 : Rule :=
  ⟨"外国人在本省对有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物进行野外考察或者在野外拍摄视听作品，应当", "向市、县、自治县人民政府野生动物保护主管部门或者省人民政府野生动物保护主管部门授权的单位报告", "并", "遵守有关法律法规的规定", .must⟩
theorem rule_a98e0f40762a_15 (e : Evidence) :
    review check_a98e0f40762a_15 e = .met ↔ complete check_a98e0f40762a_15 e :=
  met_iff check_a98e0f40762a_15 e
example : tests check_a98e0f40762a_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第八条（节选）　使用不可移动文物，必须遵守不改变文物原状和最小干预的原则，不得损毁、改建、添建或者拆除不可移动文物。
同案履行及禁止核对
-/
def check_de2f62edfbfe_8 : Rule :=
  ⟨"使用不可移动文物，必须", "遵守不改变文物原状和最小干预的原则", "不得", "损毁、改建、添建或者拆除不可移动文物", .mustNot⟩
theorem rule_de2f62edfbfe_8 (e : Evidence) :
    review check_de2f62edfbfe_8 e = .met ↔ complete check_de2f62edfbfe_8 e :=
  met_iff check_de2f62edfbfe_8 e
example : tests check_de2f62edfbfe_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十九条（节选）　设置、使用无线电台（站）的单位或者个人，应当建立健全值班制度，加强调度和管理；
并列行动分别核对
-/
def check_f42452526143_29 : Rule :=
  ⟨"设置、使用无线电台（站）的单位或者个人，应当", "建立健全值班制度", "", "加强调度和管理", .must⟩
theorem rule_f42452526143_29 (e : Evidence) :
    review check_f42452526143_29 e = .met ↔ complete check_f42452526143_29 e :=
  met_iff check_f42452526143_29 e
example : tests check_f42452526143_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十五条（节选）　用于防治无线电电磁辐射污染环境的设施、设备应当保持正常运行，不得擅自拆除或者停止使用。
同案履行及禁止核对
-/
def check_f42452526143_35 : Rule :=
  ⟨"用于防治无线电电磁辐射污染环境的设施、设备应当", "保持正常运行", "不得", "擅自拆除或者停止使用", .mustNot⟩
theorem rule_f42452526143_35 (e : Evidence) :
    review check_f42452526143_35 e = .met ↔ complete check_f42452526143_35 e :=
  met_iff check_f42452526143_35 e
example : tests check_f42452526143_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十四条（节选）　任何单位和个人都应当遵守无障碍设施的相关规定，不得破坏、侵占无障碍设施或者改变无障碍设施的用途。
同案履行及禁止核对
-/
def check_a5a87b670d7f_24 : Rule :=
  ⟨"任何单位和个人都应当", "遵守无障碍设施的相关规定", "不得", "破坏、侵占无障碍设施或者改变无障碍设施的用途", .mustNot⟩
theorem rule_a5a87b670d7f_24 (e : Evidence) :
    review check_a5a87b670d7f_24 e = .met ↔ complete check_a5a87b670d7f_24 e :=
  met_iff check_a5a87b670d7f_24 e
example : tests check_a5a87b670d7f_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第四十条（节选）　罢免要求应当以书面形式向村民委员会或者乡镇人民政府提出，并写明罢免理由。
同案两步履行核对
-/
def check_95be9d924bec_40 : Rule :=
  ⟨"罢免要求应当", "以书面形式向村民委员会或者乡镇人民政府提出", "并", "写明罢免理由", .must⟩
theorem rule_95be9d924bec_40 (e : Evidence) :
    review check_95be9d924bec_40 e = .met ↔ complete check_95be9d924bec_40 e :=
  met_iff check_95be9d924bec_40 e
example : tests check_95be9d924bec_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第十九条（节选）　在道路上行驶的运输河砂的车辆，应当密闭、全覆盖，不得泄漏、遗撒、飘散河砂。
同案履行及禁止核对
-/
def check_b021d08ccdaf_19 : Rule :=
  ⟨"在道路上行驶的运输河砂的车辆，应当", "密闭、全覆盖", "不得", "泄漏、遗撒、飘散河砂", .mustNot⟩
theorem rule_b021d08ccdaf_19 (e : Evidence) :
    review check_b021d08ccdaf_19 e = .met ↔ complete check_b021d08ccdaf_19 e :=
  met_iff check_b021d08ccdaf_19 e
example : tests check_b021d08ccdaf_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十条（节选）　现场指挥应当执行海上搜救机构的搜救指令，并及时向海上搜救机构报告现场情况和搜救进展情况。
同案两步履行核对
-/
def check_40a5c8f5e54a_20 : Rule :=
  ⟨"现场指挥应当", "执行海上搜救机构的搜救指令", "并", "及时向海上搜救机构报告现场情况和搜救进展情况", .must⟩
theorem rule_40a5c8f5e54a_20 (e : Evidence) :
    review check_40a5c8f5e54a_20 e = .met ↔ complete check_40a5c8f5e54a_20 e :=
  met_iff check_40a5c8f5e54a_20 e
example : tests check_40a5c8f5e54a_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第二十条（节选）　对生态环境主管部门和有关部门依法实施的监督检查，被检查单位及其人员应当予以配合，不得拒绝、阻碍。
同案履行及禁止核对
-/
def check_764739cdae21_20 : Rule :=
  ⟨"对生态环境主管部门和有关部门依法实施的监督检查，被检查单位及其人员应当", "予以配合", "不得", "拒绝、阻碍", .mustNot⟩
theorem rule_764739cdae21_20 (e : Evidence) :
    review check_764739cdae21_20 e = .met ↔ complete check_764739cdae21_20 e :=
  met_iff check_764739cdae21_20 e
example : tests check_764739cdae21_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第二十条（节选）　探矿权人应当在批准的勘查作业区范围内进行勘查活动，不得越界勘查。
同案履行及禁止核对
-/
def check_06c0be1e6aae_20 : Rule :=
  ⟨"探矿权人应当", "在批准的勘查作业区范围内进行勘查活动", "不得", "越界勘查", .mustNot⟩
theorem rule_06c0be1e6aae_20 (e : Evidence) :
    review check_06c0be1e6aae_20 e = .met ↔ complete check_06c0be1e6aae_20 e :=
  met_iff check_06c0be1e6aae_20 e
example : tests check_06c0be1e6aae_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十条（节选）　餐饮业中经营以量计价的商品，应当用符合规定的计量器具计量计价，不得估算计价。
同案履行及禁止核对
-/
def check_80853f44d315_20 : Rule :=
  ⟨"餐饮业中经营以量计价的商品，应当", "用符合规定的计量器具计量计价", "不得", "估算计价", .mustNot⟩
theorem rule_80853f44d315_20 (e : Evidence) :
    review check_80853f44d315_20 e = .met ↔ complete check_80853f44d315_20 e :=
  met_iff check_80853f44d315_20 e
example : tests check_80853f44d315_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
