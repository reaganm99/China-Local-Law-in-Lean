import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第二十条（节选）　专项资金的筹集和使用办法由市教育行政部门会同市财政部门另行制定。
会同办理事项与权限核对
-/
def check_911c981b2ee7_20 : Rule :=
  ⟨"专项资金的筹集和使用办法", "市教育行政部门", some "市财政部门", "另行制定", false⟩
theorem rule_911c981b2ee7_20 (e : Evidence) :
    review check_911c981b2ee7_20 e = seen check_911c981b2ee7_20 ↔
    e.scope check_911c981b2ee7_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_911c981b2ee7_20.principal = .yes ∧ e.competent check_911c981b2ee7_20.principal check_911c981b2ee7_20.act = .yes ∧
    partnerStatus check_911c981b2ee7_20 e = .yes ∧ e.recorded check_911c981b2ee7_20.act = .yes :=
  seen_iff check_911c981b2ee7_20 e
example : tests check_911c981b2ee7_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十七条（节选）　市人民代表大会主席团交付常务委员会审议的议案，由主任会议提请常务委员会会议审议。
办理事项与权限核对
-/
def check_38835c5162f5_17 : Rule :=
  ⟨"市人民代表大会主席团交付常务委员会审议的议案，", "主任会议", none, "提请常务委员会会议审议", false⟩
theorem rule_38835c5162f5_17 (e : Evidence) :
    review check_38835c5162f5_17 e = seen check_38835c5162f5_17 ↔
    e.scope check_38835c5162f5_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_38835c5162f5_17.principal = .yes ∧ e.competent check_38835c5162f5_17.principal check_38835c5162f5_17.act = .yes ∧
    partnerStatus check_38835c5162f5_17 e = .yes ∧ e.recorded check_38835c5162f5_17.act = .yes :=
  seen_iff check_38835c5162f5_17 e
example : tests check_38835c5162f5_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第五十三条（节选）　本规则的解释权和修改权属于常务委员会，执行中的问题，由主任会议进行解释。
办理事项与权限核对
-/
def check_38835c5162f5_53 : Rule :=
  ⟨"本规则的解释权和修改权属于常务委员会，执行中的问题，", "主任会议", none, "进行解释", false⟩
theorem rule_38835c5162f5_53 (e : Evidence) :
    review check_38835c5162f5_53 e = seen check_38835c5162f5_53 ↔
    e.scope check_38835c5162f5_53.context = .yes ∧ e.linked = .yes ∧
    e.actor check_38835c5162f5_53.principal = .yes ∧ e.competent check_38835c5162f5_53.principal check_38835c5162f5_53.act = .yes ∧
    partnerStatus check_38835c5162f5_53 e = .yes ∧ e.recorded check_38835c5162f5_53.act = .yes :=
  seen_iff check_38835c5162f5_53 e
example : tests check_38835c5162f5_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十一条（节选）　小组召集人由代表小组会议推选。
办理事项与权限核对
-/
def check_7de648ef3620_11 : Rule :=
  ⟨"小组召集人", "代表小组会议", none, "推选", false⟩
theorem rule_7de648ef3620_11 (e : Evidence) :
    review check_7de648ef3620_11 e = seen check_7de648ef3620_11 ↔
    e.scope check_7de648ef3620_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7de648ef3620_11.principal = .yes ∧ e.competent check_7de648ef3620_11.principal check_7de648ef3620_11.act = .yes ∧
    partnerStatus check_7de648ef3620_11 e = .yes ∧ e.recorded check_7de648ef3620_11.act = .yes :=
  seen_iff check_7de648ef3620_11 e
example : tests check_7de648ef3620_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第九条（节选）　政府定价由市和区、县人民政府及其价格主管部门按照价格管理权限直接规定商品或者服务的统一价格。
办理事项与权限核对
-/
def check_af5ba4684db7_9 : Rule :=
  ⟨"政府定价", "市和区、县人民政府及其价格主管部门", none, "按照价格管理权限直接规定商品或者服务的统一价格", false⟩
theorem rule_af5ba4684db7_9 (e : Evidence) :
    review check_af5ba4684db7_9 e = seen check_af5ba4684db7_9 ↔
    e.scope check_af5ba4684db7_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_af5ba4684db7_9.principal = .yes ∧ e.competent check_af5ba4684db7_9.principal check_af5ba4684db7_9.act = .yes ∧
    partnerStatus check_af5ba4684db7_9 e = .yes ∧ e.recorded check_af5ba4684db7_9.act = .yes :=
  seen_iff check_af5ba4684db7_9 e
example : tests check_af5ba4684db7_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第三十条（节选）　管理单位或者其工作人员弄虚作假，提供虚假材料获取大型科学仪器设施共享服务奖励资金的，由市科技行政管理部门依法追回，并将相关信息依法纳入市公共信用信息服务平台。
办理事项与权限核对
-/
def check_3530722c2e52_30 : Rule :=
  ⟨"管理单位或者其工作人员弄虚作假，提供虚假材料获取大型科学仪器设施共享服务奖励资金的，", "市科技行政管理部门", none, "依法追回，并将相关信息依法纳入市公共信用信息服务平台", false⟩
theorem rule_3530722c2e52_30 (e : Evidence) :
    review check_3530722c2e52_30 e = seen check_3530722c2e52_30 ↔
    e.scope check_3530722c2e52_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3530722c2e52_30.principal = .yes ∧ e.competent check_3530722c2e52_30.principal check_3530722c2e52_30.act = .yes ∧
    partnerStatus check_3530722c2e52_30 e = .yes ∧ e.recorded check_3530722c2e52_30.act = .yes :=
  seen_iff check_3530722c2e52_30 e
example : tests check_3530722c2e52_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第二十二条（节选）　因特殊情况设置的室内吸烟室的具体要求，由市人民政府作出规定。
办理事项与权限核对
-/
def check_e3130a318148_22 : Rule :=
  ⟨"因特殊情况设置的室内吸烟室的具体要求，", "市人民政府", none, "作出规定", false⟩
theorem rule_e3130a318148_22 (e : Evidence) :
    review check_e3130a318148_22 e = seen check_e3130a318148_22 ↔
    e.scope check_e3130a318148_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e3130a318148_22.principal = .yes ∧ e.competent check_e3130a318148_22.principal check_e3130a318148_22.act = .yes ∧
    partnerStatus check_e3130a318148_22 e = .yes ∧ e.recorded check_e3130a318148_22.act = .yes :=
  seen_iff check_e3130a318148_22 e
example : tests check_e3130a318148_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四十九条（节选）　高速公路上的故障车、肇事车、抛撒物等障碍物的清除由市、区交通行政管理部门负责。
办理事项与权限核对
-/
def check_a738fb39af4d_49 : Rule :=
  ⟨"高速公路上的故障车、肇事车、抛撒物等障碍物的清除", "市、区交通行政管理部门", none, "负责", false⟩
theorem rule_a738fb39af4d_49 (e : Evidence) :
    review check_a738fb39af4d_49 e = seen check_a738fb39af4d_49 ↔
    e.scope check_a738fb39af4d_49.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a738fb39af4d_49.principal = .yes ∧ e.competent check_a738fb39af4d_49.principal check_a738fb39af4d_49.act = .yes ∧
    partnerStatus check_a738fb39af4d_49 e = .yes ∧ e.recorded check_a738fb39af4d_49.act = .yes :=
  seen_iff check_a738fb39af4d_49 e
example : tests check_a738fb39af4d_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第十一条（节选）　劳动合同期限由用人单位和劳动者协商确定。
办理事项与权限核对
-/
def check_0c5515efa38c_11 : Rule :=
  ⟨"劳动合同期限", "用人单位和劳动者", none, "协商确定", false⟩
theorem rule_0c5515efa38c_11 (e : Evidence) :
    review check_0c5515efa38c_11 e = seen check_0c5515efa38c_11 ↔
    e.scope check_0c5515efa38c_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0c5515efa38c_11.principal = .yes ∧ e.competent check_0c5515efa38c_11.principal check_0c5515efa38c_11.act = .yes ∧
    partnerStatus check_0c5515efa38c_11 e = .yes ∧ e.recorded check_0c5515efa38c_11.act = .yes :=
  seen_iff check_0c5515efa38c_11 e
example : tests check_0c5515efa38c_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十四条（节选）　主干道以上城市道路及其桥梁名称，由市市政工程主管部门向市地名办申报。
办理事项与权限核对
-/
def check_ca0bdcdcb82c_14 : Rule :=
  ⟨"主干道以上城市道路及其桥梁名称，", "市市政工程主管部门", none, "向市地名办申报", false⟩
theorem rule_ca0bdcdcb82c_14 (e : Evidence) :
    review check_ca0bdcdcb82c_14 e = seen check_ca0bdcdcb82c_14 ↔
    e.scope check_ca0bdcdcb82c_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ca0bdcdcb82c_14.principal = .yes ∧ e.competent check_ca0bdcdcb82c_14.principal check_ca0bdcdcb82c_14.act = .yes ∧
    partnerStatus check_ca0bdcdcb82c_14 e = .yes ∧ e.recorded check_ca0bdcdcb82c_14.act = .yes :=
  seen_iff check_ca0bdcdcb82c_14 e
example : tests check_ca0bdcdcb82c_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十七条（节选）　海塘、江堤名称，由市水行政主管部门报市地名办审批。
办理事项与权限核对
-/
def check_ca0bdcdcb82c_17 : Rule :=
  ⟨"海塘、江堤名称，", "市水行政主管部门", none, "报市地名办审批", false⟩
theorem rule_ca0bdcdcb82c_17 (e : Evidence) :
    review check_ca0bdcdcb82c_17 e = seen check_ca0bdcdcb82c_17 ↔
    e.scope check_ca0bdcdcb82c_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ca0bdcdcb82c_17.principal = .yes ∧ e.competent check_ca0bdcdcb82c_17.principal check_ca0bdcdcb82c_17.act = .yes ∧
    partnerStatus check_ca0bdcdcb82c_17 e = .yes ∧ e.recorded check_ca0bdcdcb82c_17.act = .yes :=
  seen_iff check_ca0bdcdcb82c_17 e
example : tests check_ca0bdcdcb82c_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十三条（节选）　就近入学的范围，由区教育行政部门根据本行政区域内学校布局以及适龄儿童、少年数量和分布状况合理确定，并向社会公布。
办理事项与权限核对
-/
def check_3cfef4b3db1f_13 : Rule :=
  ⟨"就近入学的范围，", "区教育行政部门", none, "根据本行政区域内学校布局以及适龄儿童、少年数量和分布状况合理确定，并向社会公布", false⟩
theorem rule_3cfef4b3db1f_13 (e : Evidence) :
    review check_3cfef4b3db1f_13 e = seen check_3cfef4b3db1f_13 ↔
    e.scope check_3cfef4b3db1f_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3cfef4b3db1f_13.principal = .yes ∧ e.competent check_3cfef4b3db1f_13.principal check_3cfef4b3db1f_13.act = .yes ∧
    partnerStatus check_3cfef4b3db1f_13 e = .yes ∧ e.recorded check_3cfef4b3db1f_13.act = .yes :=
  seen_iff check_3cfef4b3db1f_13 e
example : tests check_3cfef4b3db1f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三条（节选）　同华侨、归侨有五年以上扶养关系的其他亲属，其侨眷身份由区、县政府侨务部门根据公证机关出具的扶养公证审核认定。
办理事项与权限核对
-/
def check_ddbce27c6e02_3 : Rule :=
  ⟨"同华侨、归侨有五年以上扶养关系的其他亲属，其侨眷身份", "区、县政府侨务部门", none, "根据公证机关出具的扶养公证审核认定", false⟩
theorem rule_ddbce27c6e02_3 (e : Evidence) :
    review check_ddbce27c6e02_3 e = seen check_ddbce27c6e02_3 ↔
    e.scope check_ddbce27c6e02_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ddbce27c6e02_3.principal = .yes ∧ e.competent check_ddbce27c6e02_3.principal check_ddbce27c6e02_3.act = .yes ∧
    partnerStatus check_ddbce27c6e02_3 e = .yes ∧ e.recorded check_ddbce27c6e02_3.act = .yes :=
  seen_iff check_ddbce27c6e02_3 e
example : tests check_ddbce27c6e02_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第十三条（节选）　对高等学校中连续担任副教授、教授职务并且能履行岗位职责的教师，每满五年由所在学校安排半学年的专业进修或者学术假。
办理事项与权限核对
-/
def check_338df1f281c2_13 : Rule :=
  ⟨"对高等学校中连续担任副教授、教授职务并且能履行岗位职责的教师，每满五年", "所在学校", none, "安排半学年的专业进修或者学术假", false⟩
theorem rule_338df1f281c2_13 (e : Evidence) :
    review check_338df1f281c2_13 e = seen check_338df1f281c2_13 ↔
    e.scope check_338df1f281c2_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_338df1f281c2_13.principal = .yes ∧ e.competent check_338df1f281c2_13.principal check_338df1f281c2_13.act = .yes ∧
    partnerStatus check_338df1f281c2_13 e = .yes ∧ e.recorded check_338df1f281c2_13.act = .yes :=
  seen_iff check_338df1f281c2_13 e
example : tests check_338df1f281c2_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第十六条（节选）　地震安全性评价由专业单位实施，并出具地震安全性评价报告。
办理事项与权限核对
-/
def check_5883591698f6_16 : Rule :=
  ⟨"地震安全性评价", "专业单位", none, "实施，并出具地震安全性评价报告", false⟩
theorem rule_5883591698f6_16 (e : Evidence) :
    review check_5883591698f6_16 e = seen check_5883591698f6_16 ↔
    e.scope check_5883591698f6_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5883591698f6_16.principal = .yes ∧ e.competent check_5883591698f6_16.principal check_5883591698f6_16.act = .yes ∧
    partnerStatus check_5883591698f6_16 e = .yes ∧ e.recorded check_5883591698f6_16.act = .yes :=
  seen_iff check_5883591698f6_16 e
example : tests check_5883591698f6_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十二条（节选）　尚未核定公布为文物保护单位的不可移动文物，由区、县人民政府文物行政管理部门予以登记，并公布为文物保护点。
办理事项与权限核对
-/
def check_016c7267f7f9_12 : Rule :=
  ⟨"尚未核定公布为文物保护单位的不可移动文物，", "区、县人民政府文物行政管理部门", none, "予以登记，并公布为文物保护点", false⟩
theorem rule_016c7267f7f9_12 (e : Evidence) :
    review check_016c7267f7f9_12 e = seen check_016c7267f7f9_12 ↔
    e.scope check_016c7267f7f9_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_016c7267f7f9_12.principal = .yes ∧ e.competent check_016c7267f7f9_12.principal check_016c7267f7f9_12.act = .yes ∧
    partnerStatus check_016c7267f7f9_12 e = .yes ∧ e.recorded check_016c7267f7f9_12.act = .yes :=
  seen_iff check_016c7267f7f9_12 e
example : tests check_016c7267f7f9_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第七条（节选）　具体管理范围，由区以上人民政府划定。
办理事项与权限核对
-/
def check_b15b03ef2e8b_7 : Rule :=
  ⟨"具体管理范围，", "区以上人民政府", none, "划定", false⟩
theorem rule_b15b03ef2e8b_7 (e : Evidence) :
    review check_b15b03ef2e8b_7 e = seen check_b15b03ef2e8b_7 ↔
    e.scope check_b15b03ef2e8b_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b15b03ef2e8b_7.principal = .yes ∧ e.competent check_b15b03ef2e8b_7.principal check_b15b03ef2e8b_7.act = .yes ∧
    partnerStatus check_b15b03ef2e8b_7 e = .yes ∧ e.recorded check_b15b03ef2e8b_7.act = .yes :=
  seen_iff check_b15b03ef2e8b_7 e
example : tests check_b15b03ef2e8b_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第十二条（节选）　本市法律援助经济困难标准不低于本市最低生活保障边缘家庭经济状况认定标准，具体标准由市人民政府另行确定，并动态调整。
办理事项与权限核对
-/
def check_3d46e120560d_12 : Rule :=
  ⟨"本市法律援助经济困难标准不低于本市最低生活保障边缘家庭经济状况认定标准，具体标准", "市人民政府", none, "另行确定，并动态调整", false⟩
theorem rule_3d46e120560d_12 (e : Evidence) :
    review check_3d46e120560d_12 e = seen check_3d46e120560d_12 ↔
    e.scope check_3d46e120560d_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3d46e120560d_12.principal = .yes ∧ e.competent check_3d46e120560d_12.principal check_3d46e120560d_12.act = .yes ∧
    partnerStatus check_3d46e120560d_12 e = .yes ∧ e.recorded check_3d46e120560d_12.act = .yes :=
  seen_iff check_3d46e120560d_12 e
example : tests check_3d46e120560d_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第二十九条（节选）　职工代表大会的议题和议程，由企事业单位与工会协商确定。
办理事项与权限核对
-/
def check_2e3e8cbd58a1_29 : Rule :=
  ⟨"职工代表大会的议题和议程，", "企事业单位与工会", none, "协商确定", false⟩
theorem rule_2e3e8cbd58a1_29 (e : Evidence) :
    review check_2e3e8cbd58a1_29 e = seen check_2e3e8cbd58a1_29 ↔
    e.scope check_2e3e8cbd58a1_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2e3e8cbd58a1_29.principal = .yes ∧ e.competent check_2e3e8cbd58a1_29.principal check_2e3e8cbd58a1_29.act = .yes ∧
    partnerStatus check_2e3e8cbd58a1_29 e = .yes ∧ e.recorded check_2e3e8cbd58a1_29.act = .yes :=
  seen_iff check_2e3e8cbd58a1_29 e
example : tests check_2e3e8cbd58a1_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十九条（节选）　在黄浦江和其他内河通航水域航行、停泊、作业的内河船舶产生的船舶生活垃圾、生活污水、含油污水，由市、区人民政府通过政府购买服务方式，进行接收、转运和处置。
办理事项与权限核对
-/
def check_9a97b3fe4cc8_19 : Rule :=
  ⟨"在黄浦江和其他内河通航水域航行、停泊、作业的内河船舶产生的船舶生活垃圾、生活污水、含油污水，", "市、区人民政府", none, "通过政府购买服务方式，进行接收、转运和处置", false⟩
theorem rule_9a97b3fe4cc8_19 (e : Evidence) :
    review check_9a97b3fe4cc8_19 e = seen check_9a97b3fe4cc8_19 ↔
    e.scope check_9a97b3fe4cc8_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9a97b3fe4cc8_19.principal = .yes ∧ e.competent check_9a97b3fe4cc8_19.principal check_9a97b3fe4cc8_19.act = .yes ∧
    partnerStatus check_9a97b3fe4cc8_19 e = .yes ∧ e.recorded check_9a97b3fe4cc8_19.act = .yes :=
  seen_iff check_9a97b3fe4cc8_19 e
example : tests check_9a97b3fe4cc8_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第七条（节选）　街道办事处实行主任负责制，街道办事处主任、副主任由区人民政府任命。
办理事项与权限核对
-/
def check_bc3d8a37042e_7 : Rule :=
  ⟨"街道办事处实行主任负责制，街道办事处主任、副主任", "区人民政府", none, "任命", false⟩
theorem rule_bc3d8a37042e_7 (e : Evidence) :
    review check_bc3d8a37042e_7 e = seen check_bc3d8a37042e_7 ↔
    e.scope check_bc3d8a37042e_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bc3d8a37042e_7.principal = .yes ∧ e.competent check_bc3d8a37042e_7.principal check_bc3d8a37042e_7.act = .yes ∧
    partnerStatus check_bc3d8a37042e_7 e = .yes ∧ e.recorded check_bc3d8a37042e_7.act = .yes :=
  seen_iff check_bc3d8a37042e_7 e
example : tests check_bc3d8a37042e_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
