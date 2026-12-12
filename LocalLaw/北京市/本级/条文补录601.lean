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

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十一条（节选）　企业获得批准后，应当申请变更登记。
分句条件义务
-/
def check_735b9808b856_11 : Branch := ⟨.d, "企业获得批准后", "", "申请变更登记", ""⟩
theorem rule_735b9808b856_11 (e) :
    evaluate check_735b9808b856_11 e = .opposed ↔ Violated check_735b9808b856_11 e :=
  conflict_iff _ _
example : tests check_735b9808b856_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十四条（节选）　法律、行政法规未规定认定标准的，北京历史文化名城保护委员会应当组织相关部门制定职责范围内保护对象的认定标准。
分句条件义务
-/
def check_dfbd274d6aa0_14 : Branch := ⟨.d, "法律、行政法规未规定认定标准的", "北京历史文化名城保护委员会", "组织相关部门制定职责范围内保护对象的认定标准", ""⟩
theorem rule_dfbd274d6aa0_14 (e) :
    evaluate check_dfbd274d6aa0_14 e = .opposed ↔ Violated check_dfbd274d6aa0_14 e :=
  conflict_iff _ _
example : tests check_dfbd274d6aa0_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十七条（节选）　历史建筑保护责任人对历史建筑进行维护和修缮的，应当按照历史建筑保护图则和修缮技术标准编制保护设计方案，报区规划和自然资源主管部门审批；
分句条件义务
-/
def check_dfbd274d6aa0_47 : Branch := ⟨.d, "历史建筑保护责任人对历史建筑进行维护和修缮的", "", "按照历史建筑保护图则和修缮技术标准编制保护设计方案，报区规划和自然资源主管部门审批", ""⟩
theorem rule_dfbd274d6aa0_47 (e) :
    evaluate check_dfbd274d6aa0_47 e = .opposed ↔ Violated check_dfbd274d6aa0_47 e :=
  conflict_iff _ _
example : tests check_dfbd274d6aa0_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十五条（节选）　未能达成协议的，市专利管理部门应当依法处理。
分句条件义务
-/
def check_a8bf81800eda_15 : Branch := ⟨.d, "未能达成协议的", "市专利管理部门", "依法处理", ""⟩
theorem rule_a8bf81800eda_15 (e) :
    evaluate check_a8bf81800eda_15 e = .opposed ↔ Violated check_a8bf81800eda_15 e :=
  conflict_iff _ _
example : tests check_a8bf81800eda_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十八条（节选）　参展方以专利产品或者专利技术的名义进场参展的，应当提供专利证书或者专利实施许可合同等相关证明材料；
分句条件义务
-/
def check_a8bf81800eda_18 : Branch := ⟨.d, "参展方以专利产品或者专利技术的名义进场参展的", "", "提供专利证书或者专利实施许可合同等相关证明材料", ""⟩
theorem rule_a8bf81800eda_18 (e) :
    evaluate check_a8bf81800eda_18 e = .opposed ↔ Violated check_a8bf81800eda_18 e :=
  conflict_iff _ _
example : tests check_a8bf81800eda_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十条（节选）　本市进行专业技术职称评审时，应当将发明人、设计人已经实施并取得经济或者社会效益的相关专利作为评价考核的重要因素；
分句条件义务
-/
def check_a8bf81800eda_40 : Branch := ⟨.d, "本市进行专业技术职称评审时", "", "将发明人、设计人已经实施并取得经济或者社会效益的相关专利作为评价考核的重要因素", ""⟩
theorem rule_a8bf81800eda_40 (e) :
    evaluate check_a8bf81800eda_40 e = .opposed ↔ Violated check_a8bf81800eda_40 e :=
  conflict_iff _ _
example : tests check_a8bf81800eda_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第二十二条（节选）　举办中医医疗机构的，应当按照国家和本市有关规定办理审批手续，并进行医疗机构执业登记。
条件下的两项义务
-/
def check_45fd5cbb52ca_22 : Branch := ⟨.dd, "举办中医医疗机构的", "", "按照国家和本市有关规定办理审批手续", "进行医疗机构执业登记"⟩
theorem rule_45fd5cbb52ca_22 (e) :
    evaluate check_45fd5cbb52ca_22 e = .opposed ↔ Violated check_45fd5cbb52ca_22 e :=
  conflict_iff _ _
example : tests check_45fd5cbb52ca_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第二十三条（节选）　举办中医诊所的，应当按照国家有关规定办理备案手续，并应当符合本市产业布局的规定。
条件下的两项义务
-/
def check_45fd5cbb52ca_23 : Branch := ⟨.dd, "举办中医诊所的", "", "按照国家有关规定办理备案手续", "符合本市产业布局的规定"⟩
theorem rule_45fd5cbb52ca_23 (e) :
    evaluate check_45fd5cbb52ca_23 e = .opposed ↔ Violated check_45fd5cbb52ca_23 e :=
  conflict_iff _ _
example : tests check_45fd5cbb52ca_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第二十九条（节选）　医疗机构提供或者委托中药饮片生产经营企业提供中药饮片代煎、配送服务的，应当加强对代煎、配送服务的监督管理，并对代煎中药的质量负责。
条件下的两项义务
-/
def check_45fd5cbb52ca_29 : Branch := ⟨.dd, "医疗机构提供或者委托中药饮片生产经营企业提供中药饮片代煎、配送服务的", "", "加强对代煎、配送服务的监督管理", "对代煎中药的质量负责"⟩
theorem rule_45fd5cbb52ca_29 (e) :
    evaluate check_45fd5cbb52ca_29 e = .opposed ↔ Violated check_45fd5cbb52ca_29 e :=
  conflict_iff _ _
example : tests check_45fd5cbb52ca_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十一条（节选）　提供中医养生保健服务的企业不得开展医疗活动，不得进行带有医疗性质的宣传。
两项禁止
-/
def check_45fd5cbb52ca_31 : Branch := ⟨.bb, "", "提供中医养生保健服务的企业", "开展医疗活动", "进行带有医疗性质的宣传"⟩
theorem rule_45fd5cbb52ca_31 (e) :
    evaluate check_45fd5cbb52ca_31 e = .opposed ↔ Violated check_45fd5cbb52ca_31 e :=
  conflict_iff _ _
example : tests check_45fd5cbb52ca_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四十三条（节选）　任何组织或者个人不得对中医药作虚假、夸大宣传，不得冒用中医药名义牟取不正当利益、损害社会公共利益。
两项禁止
-/
def check_45fd5cbb52ca_43 : Branch := ⟨.bb, "", "任何组织或者个人", "对中医药作虚假、夸大宣传", "冒用中医药名义牟取不正当利益、损害社会公共利益"⟩
theorem rule_45fd5cbb52ca_43 (e) :
    evaluate check_45fd5cbb52ca_43 e = .opposed ↔ Violated check_45fd5cbb52ca_43 e :=
  conflict_iff _ _
example : tests check_45fd5cbb52ca_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十一条（节选）　对存在重大安全隐患的，应当立即停止使用。
分句条件义务
-/
def check_d83eea7a6cd1_11 : Branch := ⟨.d, "对存在重大安全隐患的", "", "立即停止使用", ""⟩
theorem rule_d83eea7a6cd1_11 (e) :
    evaluate check_d83eea7a6cd1_11 e = .opposed ↔ Violated check_d83eea7a6cd1_11 e :=
  conflict_iff _ _
example : tests check_d83eea7a6cd1_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十八条（节选）　事故发生后，学校应当及时调查事故原因；
分句条件义务
-/
def check_d83eea7a6cd1_18 : Branch := ⟨.d, "事故发生后", "学校", "及时调查事故原因", ""⟩
theorem rule_d83eea7a6cd1_18 (e) :
    evaluate check_d83eea7a6cd1_18 e = .opposed ↔ Violated check_d83eea7a6cd1_18 e :=
  conflict_iff _ _
example : tests check_d83eea7a6cd1_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十一条（节选）　事故处理结束后，学校应当将事故处理结果书面报告学校所在地的区教育部门；
分句条件义务
-/
def check_d83eea7a6cd1_21 : Branch := ⟨.d, "事故处理结束后", "学校", "将事故处理结果书面报告学校所在地的区教育部门", ""⟩
theorem rule_d83eea7a6cd1_21 (e) :
    evaluate check_d83eea7a6cd1_21 e = .opposed ↔ Violated check_d83eea7a6cd1_21 e :=
  conflict_iff _ _
example : tests check_d83eea7a6cd1_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十六条（节选）　给学校造成损失的，应当依法赔偿损失。
分句条件义务
-/
def check_d83eea7a6cd1_26 : Branch := ⟨.d, "给学校造成损失的", "", "依法赔偿损失", ""⟩
theorem rule_d83eea7a6cd1_26 (e) :
    evaluate check_d83eea7a6cd1_26 e = .opposed ↔ Violated check_d83eea7a6cd1_26 e :=
  conflict_iff _ _
example : tests check_d83eea7a6cd1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十二条（节选）　质询案以口头答复的，应当由人民政府的负责人到会答复；
分句条件义务
-/
def check_e99c62bae113_22 : Branch := ⟨.d, "质询案以口头答复的", "", "由人民政府的负责人到会答复", ""⟩
theorem rule_e99c62bae113_22 (e) :
    evaluate check_e99c62bae113_22 e = .opposed ↔ Violated check_e99c62bae113_22 e :=
  conflict_iff _ _
example : tests check_e99c62bae113_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二十八条（节选）　因情况变化导致不能落实的，应当以书面形式向代表说明原因，并告知常务委员会代表工作委员会。
条件下的两项义务
-/
def check_c744bcdb48a6_28 : Branch := ⟨.dd, "因情况变化导致不能落实的", "", "以书面形式向代表说明原因", "告知常务委员会代表工作委员会"⟩
theorem rule_c744bcdb48a6_28 (e) :
    evaluate check_c744bcdb48a6_28 e = .opposed ↔ Violated check_c744bcdb48a6_28 e :=
  conflict_iff _ _
example : tests check_c744bcdb48a6_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十条（节选）　承办单位不履行或者不正确履行办理职责的，常务委员会应当向有关机关、组织提出意见，要求承办单位限期改正并报告处理结果。
分句条件义务
-/
def check_c744bcdb48a6_30 : Branch := ⟨.d, "承办单位不履行或者不正确履行办理职责的", "常务委员会", "向有关机关、组织提出意见，要求承办单位限期改正并报告处理结果", ""⟩
theorem rule_c744bcdb48a6_30 (e) :
    evaluate check_c744bcdb48a6_30 e = .opposed ↔ Violated check_c744bcdb48a6_30 e :=
  conflict_iff _ _
example : tests check_c744bcdb48a6_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第十一条（节选）　有关国家机关和组织接到代表书面提出的建议、批评和意见后，应当按照《北京市人民代表大会代表建议、批评和意见办理条例》的规定认真办理，并答复代表。
条件下的两项义务
-/
def check_18a44c7ae0a5_11 : Branch := ⟨.dd, "有关国家机关和组织接到代表书面提出的建议、批评和意见后", "", "按照《北京市人民代表大会代表建议、批评和意见办理条例》的规定认真办理", "答复代表"⟩
theorem rule_18a44c7ae0a5_11 (e) :
    evaluate check_18a44c7ae0a5_11 e = .opposed ↔ Violated check_18a44c7ae0a5_11 e :=
  conflict_iff _ _
example : tests check_18a44c7ae0a5_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第二十一条（节选）　对市人大常委会作出的决议、决定不执行或者执行不力造成严重后果的，应当责令其限期改正，并依法追究有关国家机关主要负责人的责任。
条件下的两项义务
-/
def check_e3ac9ceea7c0_21 : Branch := ⟨.dd, "对市人大常委会作出的决议、决定不执行或者执行不力造成严重后果的", "", "责令其限期改正", "依法追究有关国家机关主要负责人的责任"⟩
theorem rule_e3ac9ceea7c0_21 (e) :
    evaluate check_e3ac9ceea7c0_21 e = .opposed ↔ Violated check_e3ac9ceea7c0_21 e :=
  conflict_iff _ _
example : tests check_e3ac9ceea7c0_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十九条（节选）　受质询机关不能在常务委员会会议或者专门委员会会议上口头答复的，应当说明情况，并在主任会议确定的时限内作出书面答复。
条件下的两项义务
-/
def check_69b9fa6a7fff_39 : Branch := ⟨.dd, "受质询机关不能在常务委员会会议或者专门委员会会议上口头答复的", "", "说明情况", "在主任会议确定的时限内作出书面答复"⟩
theorem rule_69b9fa6a7fff_39 (e) :
    evaluate check_69b9fa6a7fff_39 e = .opposed ↔ Violated check_69b9fa6a7fff_39 e :=
  conflict_iff _ _
example : tests check_69b9fa6a7fff_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十六条（节选）　市人民政府有关部门对已建成的市政府投资项目进行后评价的，应当在后评价报告完成后的三个月内，将评价结果报告送财政经济委员会。
分句条件义务
-/
def check_c1a93b6a9d2c_36 : Branch := ⟨.d, "市人民政府有关部门对已建成的市政府投资项目进行后评价的", "", "在后评价报告完成后的三个月内，将评价结果报告送财政经济委员会", ""⟩
theorem rule_c1a93b6a9d2c_36 (e) :
    evaluate check_c1a93b6a9d2c_36 e = .opposed ↔ Violated check_c1a93b6a9d2c_36 e :=
  conflict_iff _ _
example : tests check_c1a93b6a9d2c_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第四十三条（节选）　财政经济委员会召开初步审查会议时，市发展改革、财政等部门的相关负责人应当到会对相关调整方案进行说明，并听取意见、回答询问。
条件下的两项义务
-/
def check_c1a93b6a9d2c_43 : Branch := ⟨.dd, "财政经济委员会召开初步审查会议时", "市发展改革、财政等部门的相关负责人", "到会对相关调整方案进行说明", "听取意见、回答询问"⟩
theorem rule_c1a93b6a9d2c_43 (e) :
    evaluate check_c1a93b6a9d2c_43 e = .opposed ↔ Violated check_c1a93b6a9d2c_43 e :=
  conflict_iff _ _
example : tests check_c1a93b6a9d2c_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第五十六条（节选）　常务委员会审查和批准市级决算草案时，应当听取和审议市人民政府关于决算草案的报告及审计工作报告；
分句条件义务
-/
def check_c1a93b6a9d2c_56 : Branch := ⟨.d, "常务委员会审查和批准市级决算草案时", "", "听取和审议市人民政府关于决算草案的报告及审计工作报告", ""⟩
theorem rule_c1a93b6a9d2c_56 (e) :
    evaluate check_c1a93b6a9d2c_56 e = .opposed ↔ Violated check_c1a93b6a9d2c_56 e :=
  conflict_iff _ _
example : tests check_c1a93b6a9d2c_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十四条（节选）　发生突发事件的，市、区人民政府应当根据经营主体遭受的损失和采取应急处置措施的情况，制定并组织实施救助、补偿、补贴、减免、抚慰、抚恤、安置等措施。
分句条件义务
-/
def check_00d0640f5c72_24 : Branch := ⟨.d, "发生突发事件的", "市、区人民政府", "根据经营主体遭受的损失和采取应急处置措施的情况，制定并组织实施救助、补偿、补贴、减免、抚慰、抚恤、安置等措施", ""⟩
theorem rule_00d0640f5c72_24 (e) :
    evaluate check_00d0640f5c72_24 e = .opposed ↔ Violated check_00d0640f5c72_24 e :=
  conflict_iff _ _
example : tests check_00d0640f5c72_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十三条（节选）　申请人承诺符合办理条件的，有关政府部门应当直接作出同意的决定；
分句条件义务
-/
def check_00d0640f5c72_33 : Branch := ⟨.d, "申请人承诺符合办理条件的", "有关政府部门", "直接作出同意的决定", ""⟩
theorem rule_00d0640f5c72_33 (e) :
    evaluate check_00d0640f5c72_33 e = .opposed ↔ Violated check_00d0640f5c72_33 e :=
  conflict_iff _ _
example : tests check_00d0640f5c72_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六十二条（节选）　对完成信用修复的，有关政府部门应当及时停止公示其失信信息，并将修复结果共享至本市公共信用信息服务平台。
条件下的两项义务
-/
def check_00d0640f5c72_62 : Branch := ⟨.dd, "对完成信用修复的", "有关政府部门", "及时停止公示其失信信息", "将修复结果共享至本市公共信用信息服务平台"⟩
theorem rule_00d0640f5c72_62 (e) :
    evaluate check_00d0640f5c72_62 e = .opposed ↔ Violated check_00d0640f5c72_62 e :=
  conflict_iff _ _
example : tests check_00d0640f5c72_62 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三十五条（节选）　合同内容发生变更的，住房租赁企业应当即时通过平台变更相关信息。
分句条件义务
-/
def check_22d355d9b812_35 : Branch := ⟨.d, "合同内容发生变更的", "住房租赁企业", "即时通过平台变更相关信息", ""⟩
theorem rule_22d355d9b812_35 (e) :
    evaluate check_22d355d9b812_35 e = .opposed ↔ Violated check_22d355d9b812_35 e :=
  conflict_iff _ _
example : tests check_22d355d9b812_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三十八条（节选）　金融机构向承租人发放租金贷款的，应当以备案的住房租赁合同为依据，划入承租人账户。
分句条件义务
-/
def check_22d355d9b812_38 : Branch := ⟨.d, "金融机构向承租人发放租金贷款的", "", "以备案的住房租赁合同为依据，划入承租人账户", ""⟩
theorem rule_22d355d9b812_38 (e) :
    evaluate check_22d355d9b812_38 e = .opposed ↔ Violated check_22d355d9b812_38 e :=
  conflict_iff _ _
example : tests check_22d355d9b812_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十条（节选）　出租人在互联网信息平台上发布房源信息、推荐房源的，应当向平台提交能够证明房源信息真实、准确的证明材料；
分句条件义务
-/
def check_22d355d9b812_50 : Branch := ⟨.d, "出租人在互联网信息平台上发布房源信息、推荐房源的", "", "向平台提交能够证明房源信息真实、准确的证明材料", ""⟩
theorem rule_22d355d9b812_50 (e) :
    evaluate check_22d355d9b812_50 e = .opposed ↔ Violated check_22d355d9b812_50 e :=
  conflict_iff _ _
example : tests check_22d355d9b812_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第五十条（节选）　无法解决的，应当及时告知并说明情况。
分句条件义务
-/
def check_6c2c6488da41_50 : Branch := ⟨.d, "无法解决的", "", "及时告知并说明情况", ""⟩
theorem rule_6c2c6488da41_50 (e) :
    evaluate check_6c2c6488da41_50 e = .opposed ↔ Violated check_6c2c6488da41_50 e :=
  conflict_iff _ _
example : tests check_6c2c6488da41_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十三条（节选）　有关采购人或者采购代理机构应当合理设置首创性、先进性等评审因素，不得以企业规模、成立年限、市场业绩等为由限制企业的参与资格。
义务与禁止
-/
def check_832c2986d018_33 : Branch := ⟨.db, "", "有关采购人或者采购代理机构", "合理设置首创性、先进性等评审因素", "以企业规模、成立年限、市场业绩等为由限制企业的参与资格"⟩
theorem rule_832c2986d018_33 (e) :
    evaluate check_832c2986d018_33 e = .opposed ↔ Violated check_832c2986d018_33 e :=
  conflict_iff _ _
example : tests check_832c2986d018_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十四条（节选）　解密事项涉及其他机关、单位的，应当征求其他机关、单位意见。
分句条件义务
-/
def check_b82d056c48b1_14 : Branch := ⟨.d, "解密事项涉及其他机关、单位的", "", "征求其他机关、单位意见", ""⟩
theorem rule_b82d056c48b1_14 (e) :
    evaluate check_b82d056c48b1_14 e = .opposed ↔ Violated check_b82d056c48b1_14 e :=
  conflict_iff _ _
example : tests check_b82d056c48b1_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十九条（节选）　机关、单位应当加强对工作人员使用智能终端设备、即时通信工具、网络社交媒体和互联网存储服务等的保密管理，不得在互联网以及其他公共信息网络或者未采取保密措施的有线和无线通信中存储、处理、传输国家秘密。
义务与禁止
-/
def check_b82d056c48b1_19 : Branch := ⟨.db, "", "机关、单位", "加强对工作人员使用智能终端设备、即时通信工具、网络社交媒体和互联网存储服务等的保密管理", "在互联网以及其他公共信息网络或者未采取保密措施的有线和无线通信中存储、处理、传输国家秘密"⟩
theorem rule_b82d056c48b1_19 (e) :
    evaluate check_b82d056c48b1_19 e = .opposed ↔ Violated check_b82d056c48b1_19 e :=
  conflict_iff _ _
example : tests check_b82d056c48b1_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第九条（节选）　国家机关发现重大、紧急信访信息时，应当按照有关规定及时上报，并在职责范围内依法及时采取措施。
条件下的两项义务
-/
def check_dc11849470fc_9 : Branch := ⟨.dd, "国家机关发现重大、紧急信访信息时", "", "按照有关规定及时上报", "在职责范围内依法及时采取措施"⟩
theorem rule_dc11849470fc_9 (e) :
    evaluate check_dc11849470fc_9 e = .opposed ↔ Violated check_dc11849470fc_9 e :=
  conflict_iff _ _
example : tests check_dc11849470fc_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第四十六条（节选）　不能按期办结的，应当说明原因并报告阶段性工作情况。
分句条件义务
-/
def check_dc11849470fc_46 : Branch := ⟨.d, "不能按期办结的", "", "说明原因并报告阶段性工作情况", ""⟩
theorem rule_dc11849470fc_46 (e) :
    evaluate check_dc11849470fc_46 e = .opposed ↔ Violated check_dc11849470fc_46 e :=
  conflict_iff _ _
example : tests check_dc11849470fc_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十一条（节选）　任何单位和个人不得侵占、损坏公共体育设施，不得擅自改变公共体育设施的功能、用途。
两项禁止
-/
def check_a0ef8dd9b933_21 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏公共体育设施", "擅自改变公共体育设施的功能、用途"⟩
theorem rule_a0ef8dd9b933_21 (e) :
    evaluate check_a0ef8dd9b933_21 e = .opposed ↔ Violated check_a0ef8dd9b933_21 e :=
  conflict_iff _ _
example : tests check_a0ef8dd9b933_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三十四条（节选）　因交通事故造成公路及其附属设施损坏的，公安交通管理部门应当及时通知市公路管理机构或者其派出机构；
分句条件义务
-/
def check_45c91a7b44e6_34 : Branch := ⟨.d, "因交通事故造成公路及其附属设施损坏的", "公安交通管理部门", "及时通知市公路管理机构或者其派出机构", ""⟩
theorem rule_45c91a7b44e6_34 (e) :
    evaluate check_45c91a7b44e6_34 e = .opposed ↔ Violated check_45c91a7b44e6_34 e :=
  conflict_iff _ _
example : tests check_45c91a7b44e6_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三十五条（节选）　经许可挖掘公路的，挖掘单位应当在批准期限届满前委托该公路的养护作业单位及时修复完毕，并按照标准向养护作业单位交纳挖掘修复费。
条件下的两项义务
-/
def check_45c91a7b44e6_35 : Branch := ⟨.dd, "经许可挖掘公路的", "挖掘单位", "在批准期限届满前委托该公路的养护作业单位及时修复完毕", "按照标准向养护作业单位交纳挖掘修复费"⟩
theorem rule_45c91a7b44e6_35 (e) :
    evaluate check_45c91a7b44e6_35 e = .opposed ↔ Violated check_45c91a7b44e6_35 e :=
  conflict_iff _ _
example : tests check_45c91a7b44e6_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十三条（节选）　改建设立的，应当事先经企业职工大会或者职工代表大会讨论通过；
分句条件义务
-/
def check_60370634f57d_13 : Branch := ⟨.d, "改建设立的", "", "事先经企业职工大会或者职工代表大会讨论通过", ""⟩
theorem rule_60370634f57d_13 (e) :
    evaluate check_60370634f57d_13 e = .opposed ↔ Violated check_60370634f57d_13 e :=
  conflict_iff _ _
example : tests check_60370634f57d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十一条（节选）　清算时，应当由具有资产评估资格的机构对企业资产进行评估。
分句条件义务
-/
def check_60370634f57d_51 : Branch := ⟨.d, "清算时", "", "由具有资产评估资格的机构对企业资产进行评估", ""⟩
theorem rule_60370634f57d_51 (e) :
    evaluate check_60370634f57d_51 e = .opposed ↔ Violated check_60370634f57d_51 e :=
  conflict_iff _ _
example : tests check_60370634f57d_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十二条（节选）　清算组织在清理企业财产、编制资产负债表和财产清单后，应当制定清算方案，并报合作股东大会确认。
条件下的两项义务
-/
def check_60370634f57d_52 : Branch := ⟨.dd, "清算组织在清理企业财产、编制资产负债表和财产清单后", "", "制定清算方案", "报合作股东大会确认"⟩
theorem rule_60370634f57d_52 (e) :
    evaluate check_60370634f57d_52 e = .opposed ↔ Violated check_60370634f57d_52 e :=
  conflict_iff _ _
example : tests check_60370634f57d_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十五条（节选）　集体资产实行承包经营的，应当合理确定承包款；
分句条件义务
-/
def check_e89f1cef2b5d_15 : Branch := ⟨.d, "集体资产实行承包经营的", "", "合理确定承包款", ""⟩
theorem rule_e89f1cef2b5d_15 (e) :
    evaluate check_e89f1cef2b5d_15 e = .opposed ↔ Violated check_e89f1cef2b5d_15 e :=
  conflict_iff _ _
example : tests check_e89f1cef2b5d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第十一条（节选）　停运或者歇业的，应当向市交通行政主管部门备案，并到工商行政管理机关办理有关手续。
条件下的两项义务
-/
def check_c78ade3f8e20_11 : Branch := ⟨.dd, "停运或者歇业的", "", "向市交通行政主管部门备案", "到工商行政管理机关办理有关手续"⟩
theorem rule_c78ade3f8e20_11 (e) :
    evaluate check_c78ade3f8e20_11 e = .opposed ↔ Violated check_c78ade3f8e20_11 e :=
  conflict_iff _ _
example : tests check_c78ade3f8e20_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第十五条（节选）　上述情况在载客过程中发生时，应当立即告知乘客，并与乘客协商解决；
条件下的两项义务
-/
def check_c78ade3f8e20_15 : Branch := ⟨.dd, "上述情况在载客过程中发生时", "", "立即告知乘客", "与乘客协商解决"⟩
theorem rule_c78ade3f8e20_15 (e) :
    evaluate check_c78ade3f8e20_15 e = .opposed ↔ Violated check_c78ade3f8e20_15 e :=
  conflict_iff _ _
example : tests check_c78ade3f8e20_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十条（节选）　提案人提出法规案时，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
条件下的两项义务
-/
def check_8d2ac0144783_60 : Branch := ⟨.dd, "提案人提出法规案时", "", "同时提出法规草案文本及其说明", "提供必要的参阅资料"⟩
theorem rule_8d2ac0144783_60 (e) :
    evaluate check_8d2ac0144783_60 e = .opposed ↔ Violated check_8d2ac0144783_60 e :=
  conflict_iff _ _
example : tests check_8d2ac0144783_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第四条（节选）　任何组织或者个人不得威胁、危害医务人员人身安全，不得侵犯医务人员人格尊严。
两项禁止
-/
def check_407049c81aa3_4 : Branch := ⟨.bb, "", "任何组织或者个人", "威胁、危害医务人员人身安全", "侵犯医务人员人格尊严"⟩
theorem rule_407049c81aa3_4 (e) :
    evaluate check_407049c81aa3_4 e = .opposed ↔ Violated check_407049c81aa3_4 e :=
  conflict_iff _ _
example : tests check_407049c81aa3_4 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第十八条（节选）　因身体或者其他特殊原因不适宜接受设备安全检查的，应当接受人工检查。
分句条件义务
-/
def check_407049c81aa3_18 : Branch := ⟨.d, "因身体或者其他特殊原因不适宜接受设备安全检查的", "", "接受人工检查", ""⟩
theorem rule_407049c81aa3_18 (e) :
    evaluate check_407049c81aa3_18 e = .opposed ↔ Violated check_407049c81aa3_18 e :=
  conflict_iff _ _
example : tests check_407049c81aa3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第十条（节选）　经营者发行预付卡的，应当真实、全面、准确向消费者介绍预付卡购买、使用相关信息，不得作虚假或者引人误解的宣传。
条件下的义务与禁止
-/
def check_490acade2619_10 : Branch := ⟨.db, "经营者发行预付卡的", "", "真实、全面、准确向消费者介绍预付卡购买、使用相关信息", "作虚假或者引人误解的宣传"⟩
theorem rule_490acade2619_10 (e) :
    evaluate check_490acade2619_10 e = .opposed ↔ Violated check_490acade2619_10 e :=
  conflict_iff _ _
example : tests check_490acade2619_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第十七条（节选）　危险废物收集、利用、处置单位应当按照规定及书面委托合同的约定及时收集、接收危险废物，不得无故拒收。
义务与禁止
-/
def check_e7a45bffd17e_17 : Branch := ⟨.db, "", "危险废物收集、利用、处置单位", "按照规定及书面委托合同的约定及时收集、接收危险废物", "无故拒收"⟩
theorem rule_e7a45bffd17e_17 (e) :
    evaluate check_e7a45bffd17e_17 e = .opposed ↔ Violated check_e7a45bffd17e_17 e :=
  conflict_iff _ _
example : tests check_e7a45bffd17e_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第二十九条（节选）　回收的废弃电池属于危险废物的，应当提供或者委托给有危险废物经营许可证的单位利用、处置。
分句条件义务
-/
def check_e7a45bffd17e_29 : Branch := ⟨.d, "回收的废弃电池属于危险废物的", "", "提供或者委托给有危险废物经营许可证的单位利用、处置", ""⟩
theorem rule_e7a45bffd17e_29 (e) :
    evaluate check_e7a45bffd17e_29 e = .opposed ↔ Violated check_e7a45bffd17e_29 e :=
  conflict_iff _ _
example : tests check_e7a45bffd17e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第十八条（节选）　办案机关需要司法鉴定的，应当依法委托司法行政部门编制名册中的司法鉴定机构、司法鉴定人进行司法鉴定，并向司法鉴定机构出具委托书。
条件下的两项义务
-/
def check_366595abd7c7_18 : Branch := ⟨.dd, "办案机关需要司法鉴定的", "", "依法委托司法行政部门编制名册中的司法鉴定机构、司法鉴定人进行司法鉴定", "向司法鉴定机构出具委托书"⟩
theorem rule_366595abd7c7_18 (e) :
    evaluate check_366595abd7c7_18 e = .opposed ↔ Violated check_366595abd7c7_18 e :=
  conflict_iff _ _
example : tests check_366595abd7c7_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第十二条（节选）　图书馆通过开展文献信息资源开发、利用等业务服务收取费用的，应当执行市物价行政主管部门核定的收费标准，并向社会公示。
条件下的两项义务
-/
def check_f4d13b260f20_12 : Branch := ⟨.dd, "图书馆通过开展文献信息资源开发、利用等业务服务收取费用的", "", "执行市物价行政主管部门核定的收费标准", "向社会公示"⟩
theorem rule_f4d13b260f20_12 (e) :
    evaluate check_f4d13b260f20_12 e = .opposed ↔ Violated check_f4d13b260f20_12 e :=
  conflict_iff _ _
example : tests check_f4d13b260f20_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第十八条（节选）　任何单位和个人不得损坏或者侵占公共图书馆的馆舍、设施、设备和文献信息资料，不得改变图书馆馆舍的用途。
两项禁止
-/
def check_f4d13b260f20_18 : Branch := ⟨.bb, "", "任何单位和个人", "损坏或者侵占公共图书馆的馆舍、设施、设备和文献信息资料", "改变图书馆馆舍的用途"⟩
theorem rule_f4d13b260f20_18 (e) :
    evaluate check_f4d13b260f20_18 e = .opposed ↔ Violated check_f4d13b260f20_18 e :=
  conflict_iff _ _
example : tests check_f4d13b260f20_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十八条（节选）　发现可能因土壤原因导致农产品不符合质量安全标准时，应当对土壤环境质量开展监测；
分句条件义务
-/
def check_d51425112e1d_18 : Branch := ⟨.d, "发现可能因土壤原因导致农产品不符合质量安全标准时", "", "对土壤环境质量开展监测", ""⟩
theorem rule_d51425112e1d_18 (e) :
    evaluate check_d51425112e1d_18 e = .opposed ↔ Violated check_d51425112e1d_18 e :=
  conflict_iff _ _
example : tests check_d51425112e1d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第二十五条（节选）　生产时间不足五年的，应当至少监测一次土壤气和地下水；
分句条件义务
-/
def check_d51425112e1d_25 : Branch := ⟨.d, "生产时间不足五年的", "", "至少监测一次土壤气和地下水", ""⟩
theorem rule_d51425112e1d_25 (e) :
    evaluate check_d51425112e1d_25 e = .opposed ↔ Violated check_d51425112e1d_25 e :=
  conflict_iff _ _
example : tests check_d51425112e1d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第四十二条（节选）　发生金融突发事件的，应当按照国家和本市有关规定，及时提出启动金融风险应急响应建议。
分句条件义务
-/
def check_29dd9e4fd8af_42 : Branch := ⟨.d, "发生金融突发事件的", "", "按照国家和本市有关规定，及时提出启动金融风险应急响应建议", ""⟩
theorem rule_29dd9e4fd8af_42 (e) :
    evaluate check_29dd9e4fd8af_42 e = .opposed ↔ Violated check_29dd9e4fd8af_42 e :=
  conflict_iff _ _
example : tests check_29dd9e4fd8af_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第三十四条（节选）　承接取得规划许可的建设项目的，应当按照符合相关标准的施工图设计文件施工。
分句条件义务
-/
def check_6265f046b122_34 : Branch := ⟨.d, "承接取得规划许可的建设项目的", "", "按照符合相关标准的施工图设计文件施工", ""⟩
theorem rule_6265f046b122_34 (e) :
    evaluate check_6265f046b122_34 e = .opposed ↔ Violated check_6265f046b122_34 e :=
  conflict_iff _ _
example : tests check_6265f046b122_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十条（节选）　进行乡镇企业、乡村公共设施、公益事业建设和村民住宅建设的，不得占用农用地；
分句条件禁止
-/
def check_6265f046b122_40 : Branch := ⟨.b, "进行乡镇企业、乡村公共设施、公益事业建设和村民住宅建设的", "", "占用农用地", ""⟩
theorem rule_6265f046b122_40 (e) :
    evaluate check_6265f046b122_40 e = .opposed ↔ Violated check_6265f046b122_40 e :=
  conflict_iff _ _
example : tests check_6265f046b122_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十六条（节选）　建设工程使用用途确需改变的，应当符合本市规划用途管制的有关规定；
分句条件义务
-/
def check_6265f046b122_46 : Branch := ⟨.d, "建设工程使用用途确需改变的", "", "符合本市规划用途管制的有关规定", ""⟩
theorem rule_6265f046b122_46 (e) :
    evaluate check_6265f046b122_46 e = .opposed ↔ Violated check_6265f046b122_46 e :=
  conflict_iff _ _
example : tests check_6265f046b122_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十八条（节选）　城市总体规划、分区规划和乡、镇域规划确需修改的，应当依照法定程序和权限进行；
分句条件义务
-/
def check_6265f046b122_48 : Branch := ⟨.d, "城市总体规划、分区规划和乡、镇域规划确需修改的", "", "依照法定程序和权限进行", ""⟩
theorem rule_6265f046b122_48 (e) :
    evaluate check_6265f046b122_48 e = .opposed ↔ Violated check_6265f046b122_48 e :=
  conflict_iff _ _
example : tests check_6265f046b122_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第五十一条（节选）　确需修改的，规划自然资源主管部门应当听取利害关系人的意见；
分句条件义务
-/
def check_6265f046b122_51 : Branch := ⟨.d, "确需修改的", "规划自然资源主管部门", "听取利害关系人的意见", ""⟩
theorem rule_6265f046b122_51 (e) :
    evaluate check_6265f046b122_51 e = .opposed ↔ Violated check_6265f046b122_51 e :=
  conflict_iff _ _
example : tests check_6265f046b122_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十五条（节选）　未取得规划许可的建设项目进行施工的，市政公用服务单位及其他单位不得提供施工用水、用电。
分句条件禁止
-/
def check_6265f046b122_65 : Branch := ⟨.b, "未取得规划许可的建设项目进行施工的", "市政公用服务单位及其他单位", "提供施工用水、用电", ""⟩
theorem rule_6265f046b122_65 (e) :
    evaluate check_6265f046b122_65 e = .opposed ↔ Violated check_6265f046b122_65 e :=
  conflict_iff _ _
example : tests check_6265f046b122_65 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七十条（节选）　不属于本部门职责范围的，应当将有关案件线索转交负有查处职责的部门，并告知举报人。
条件下的两项义务
-/
def check_6265f046b122_70 : Branch := ⟨.dd, "不属于本部门职责范围的", "", "将有关案件线索转交负有查处职责的部门", "告知举报人"⟩
theorem rule_6265f046b122_70 (e) :
    evaluate check_6265f046b122_70 e = .opposed ↔ Violated check_6265f046b122_70 e :=
  conflict_iff _ _
example : tests check_6265f046b122_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八十九条（节选）　建设单位进行建设对公民、法人和其他组织的合法权益造成损害的，应当依法承担相应的民事责任；
分句条件义务
-/
def check_6265f046b122_89 : Branch := ⟨.d, "建设单位进行建设对公民、法人和其他组织的合法权益造成损害的", "", "依法承担相应的民事责任", ""⟩
theorem rule_6265f046b122_89 (e) :
    evaluate check_6265f046b122_89 e = .opposed ↔ Violated check_6265f046b122_89 e :=
  conflict_iff _ _
example : tests check_6265f046b122_89 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第二十一条（节选）　按照市和区、县人民政府的决定或者特许经营协议约定由实施机关接管城市基础设施的，特许经营者应当在完成接管前善意履行看守职责，维持正常的经营服务。
分句条件义务
-/
def check_fa34ceb6e8d4_21 : Branch := ⟨.d, "按照市和区、县人民政府的决定或者特许经营协议约定由实施机关接管城市基础设施的", "特许经营者", "在完成接管前善意履行看守职责，维持正常的经营服务", ""⟩
theorem rule_fa34ceb6e8d4_21 (e) :
    evaluate check_fa34ceb6e8d4_21 e = .opposed ↔ Violated check_fa34ceb6e8d4_21 e :=
  conflict_iff _ _
example : tests check_fa34ceb6e8d4_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第七条（节选）　国家机关、国有企业事业单位作为物业权利人的，应当主动进行更新；
分句条件义务
-/
def check_491eeed24ef3_7 : Branch := ⟨.d, "国家机关、国有企业事业单位作为物业权利人的", "", "主动进行更新", ""⟩
theorem rule_491eeed24ef3_7 (e) :
    evaluate check_491eeed24ef3_7 e = .opposed ↔ Violated check_491eeed24ef3_7 e :=
  conflict_iff _ _
example : tests check_491eeed24ef3_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第七条（节选）　市、区人民政府及其有关部门在制定产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与市场主体生产经营活动密切相关的政策措施时，应当进行公平竞争审查，不得针对外商投资企业制定、实施或者变相实施歧视性政策措施。
条件下的义务与禁止
-/
def check_2139762f0f55_7 : Branch := ⟨.db, "市、区人民政府及其有关部门在制定产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与市场主体生产经营活动密切相关的政策措施时", "", "进行公平竞争审查", "针对外商投资企业制定、实施或者变相实施歧视性政策措施"⟩
theorem rule_2139762f0f55_7 (e) :
    evaluate check_2139762f0f55_7 e = .opposed ↔ Violated check_2139762f0f55_7 e :=
  conflict_iff _ _
example : tests check_2139762f0f55_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十三条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对外国投资者、外商投资企业因此受到的损失予以补偿。
条件下的两项义务
-/
def check_2139762f0f55_23 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对外国投资者、外商投资企业因此受到的损失予以补偿"⟩
theorem rule_2139762f0f55_23 (e) :
    evaluate check_2139762f0f55_23 e = .opposed ↔ Violated check_2139762f0f55_23 e :=
  conflict_iff _ _
example : tests check_2139762f0f55_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第二十八条（节选）　在活动举办过程中发生公共安全事故、治安案件的，安全责任人应当立即启动应急救援预案，并立即报告公安机关。
条件下的两项义务
-/
def check_6975d7e377d9_28 : Branch := ⟨.dd, "在活动举办过程中发生公共安全事故、治安案件的", "安全责任人", "立即启动应急救援预案", "立即报告公安机关"⟩
theorem rule_6975d7e377d9_28 (e) :
    evaluate check_6975d7e377d9_28 e = .opposed ↔ Violated check_6975d7e377d9_28 e :=
  conflict_iff _ _
example : tests check_6975d7e377d9_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十六条（节选）　无法密闭的，应当采取措施减少废气排放。
分句条件义务
-/
def check_070b03337fb1_56 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_070b03337fb1_56 (e) :
    evaluate check_070b03337fb1_56 e = .opposed ↔ Violated check_070b03337fb1_56 e :=
  conflict_iff _ _
example : tests check_070b03337fb1_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十五条（节选）　机动车排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_070b03337fb1_75 : Branch := ⟨.d, "机动车排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_070b03337fb1_75 (e) :
    evaluate check_070b03337fb1_75 e = .opposed ↔ Violated check_070b03337fb1_75 e :=
  conflict_iff _ _
example : tests check_070b03337fb1_75 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十二条（节选）　不具备密闭贮存条件的，应当在其周围设置不低于堆放物高度的围挡并有效覆盖，不得产生扬尘。
条件下的义务与禁止
-/
def check_070b03337fb1_82 : Branch := ⟨.db, "不具备密闭贮存条件的", "", "在其周围设置不低于堆放物高度的围挡并有效覆盖", "产生扬尘"⟩
theorem rule_070b03337fb1_82 (e) :
    evaluate check_070b03337fb1_82 e = .opposed ↔ Violated check_070b03337fb1_82 e :=
  conflict_iff _ _
example : tests check_070b03337fb1_82 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十六条（节选）　超过三个月的，应当进行临时绿化或铺装；
分句条件义务
-/
def check_070b03337fb1_86 : Branch := ⟨.d, "超过三个月的", "", "进行临时绿化或铺装", ""⟩
theorem rule_070b03337fb1_86 (e) :
    evaluate check_070b03337fb1_86 e = .opposed ↔ Violated check_070b03337fb1_86 e :=
  conflict_iff _ _
example : tests check_070b03337fb1_86 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第二十条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_714a6aeecc12_20 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_714a6aeecc12_20 (e) :
    evaluate check_714a6aeecc12_20 e = .opposed ↔ Violated check_714a6aeecc12_20 e :=
  conflict_iff _ _
example : tests check_714a6aeecc12_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十条（节选）　发现生产安全事故隐患的，应当及时予以消除。
分句条件义务
-/
def check_714a6aeecc12_30 : Branch := ⟨.d, "发现生产安全事故隐患的", "", "及时予以消除", ""⟩
theorem rule_714a6aeecc12_30 (e) :
    evaluate check_714a6aeecc12_30 e = .opposed ↔ Violated check_714a6aeecc12_30 e :=
  conflict_iff _ _
example : tests check_714a6aeecc12_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十五条（节选）　生产经营单位承办大型群众性活动的，应当制定符合规定要求的活动方案和突发事件应急预案，并按照国家和本市有关规定履行审批手续；
条件下的两项义务
-/
def check_714a6aeecc12_35 : Branch := ⟨.dd, "生产经营单位承办大型群众性活动的", "", "制定符合规定要求的活动方案和突发事件应急预案", "按照国家和本市有关规定履行审批手续"⟩
theorem rule_714a6aeecc12_35 (e) :
    evaluate check_714a6aeecc12_35 e = .opposed ↔ Violated check_714a6aeecc12_35 e :=
  conflict_iff _ _
example : tests check_714a6aeecc12_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第四十九条（节选）　负有安全生产监督管理职责的部门发现生产安全事故隐患的，应当责令生产经营单位采取措施立即消除；
分句条件义务
-/
def check_714a6aeecc12_49 : Branch := ⟨.d, "负有安全生产监督管理职责的部门发现生产安全事故隐患的", "", "责令生产经营单位采取措施立即消除", ""⟩
theorem rule_714a6aeecc12_49 (e) :
    evaluate check_714a6aeecc12_49 e = .opposed ↔ Violated check_714a6aeecc12_49 e :=
  conflict_iff _ _
example : tests check_714a6aeecc12_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第五十条（节选）　收到举报后，负有安全生产监督管理职责的部门应当及时处理，并不得泄露举报人个人信息。
条件下的义务与禁止
-/
def check_714a6aeecc12_50 : Branch := ⟨.db, "收到举报后", "负有安全生产监督管理职责的部门", "及时处理", "泄露举报人个人信息"⟩
theorem rule_714a6aeecc12_50 (e) :
    evaluate check_714a6aeecc12_50 e = .opposed ↔ Violated check_714a6aeecc12_50 e :=
  conflict_iff _ _
example : tests check_714a6aeecc12_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第五十六条（节选）　造成人员伤害需要抢救的，应当及时将受伤人员送至医疗机构救治。
分句条件义务
-/
def check_714a6aeecc12_56 : Branch := ⟨.d, "造成人员伤害需要抢救的", "", "及时将受伤人员送至医疗机构救治", ""⟩
theorem rule_714a6aeecc12_56 (e) :
    evaluate check_714a6aeecc12_56 e = .opposed ↔ Violated check_714a6aeecc12_56 e :=
  conflict_iff _ _
example : tests check_714a6aeecc12_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_30bb351ee42a_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_30bb351ee42a_3 (e) :
    evaluate check_30bb351ee42a_3 e = .opposed ↔ Violated check_30bb351ee42a_3 e :=
  conflict_iff _ _
example : tests check_30bb351ee42a_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第十条（节选）　属于其他部门职责范围的，应当及时移送有关部门。
分句条件义务
-/
def check_30bb351ee42a_10 : Branch := ⟨.d, "属于其他部门职责范围的", "", "及时移送有关部门", ""⟩
theorem rule_30bb351ee42a_10 (e) :
    evaluate check_30bb351ee42a_10 e = .opposed ↔ Violated check_30bb351ee42a_10 e :=
  conflict_iff _ _
example : tests check_30bb351ee42a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十五条（节选）　景区管理组织应当为宗教活动场所开展正常宗教活动提供便利和必要的服务保障，不得干涉宗教活动场所的正常宗教活动和内部事务；
义务与禁止
-/
def check_30bb351ee42a_25 : Branch := ⟨.db, "", "景区管理组织", "为宗教活动场所开展正常宗教活动提供便利和必要的服务保障", "干涉宗教活动场所的正常宗教活动和内部事务"⟩
theorem rule_30bb351ee42a_25 (e) :
    evaluate check_30bb351ee42a_25 e = .opposed ↔ Violated check_30bb351ee42a_25 e :=
  conflict_iff _ _
example : tests check_30bb351ee42a_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十三条（节选）　市和区、县人民政府及其教育行政部门不得将学校分为重点学校和非重点学校，不得利用财政性教育经费重点建设办学条件超标准学校。
两项禁止
-/
def check_92bcc0147d61_23 : Branch := ⟨.bb, "", "市和区、县人民政府及其教育行政部门", "将学校分为重点学校和非重点学校", "利用财政性教育经费重点建设办学条件超标准学校"⟩
theorem rule_92bcc0147d61_23 (e) :
    evaluate check_92bcc0147d61_23 e = .opposed ↔ Violated check_92bcc0147d61_23 e :=
  conflict_iff _ _
example : tests check_92bcc0147d61_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十五条（节选）　学校不得违反国家规定收取费用，不得以向学生推销或者变相推销商品、服务等方式谋取利益。
两项禁止
-/
def check_92bcc0147d61_25 : Branch := ⟨.bb, "", "学校", "违反国家规定收取费用", "以向学生推销或者变相推销商品、服务等方式谋取利益"⟩
theorem rule_92bcc0147d61_25 (e) :
    evaluate check_92bcc0147d61_25 e = .opposed ↔ Violated check_92bcc0147d61_25 e :=
  conflict_iff _ _
example : tests check_92bcc0147d61_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第十八条（节选）　农民专业合作社在进行年终盈余分配或者返还前，应当准确核算全年的收入和支出；
分句条件义务
-/
def check_964a54902e2e_18 : Branch := ⟨.d, "农民专业合作社在进行年终盈余分配或者返还前", "", "准确核算全年的收入和支出", ""⟩
theorem rule_964a54902e2e_18 (e) :
    evaluate check_964a54902e2e_18 e = .opposed ↔ Violated check_964a54902e2e_18 e :=
  conflict_iff _ _
example : tests check_964a54902e2e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十五条（节选）　农民专业合作社与成员之间发生纠纷时，应当依照章程和有关约定协商解决；
分句条件义务
-/
def check_964a54902e2e_25 : Branch := ⟨.d, "农民专业合作社与成员之间发生纠纷时", "", "依照章程和有关约定协商解决", ""⟩
theorem rule_964a54902e2e_25 (e) :
    evaluate check_964a54902e2e_25 e = .opposed ↔ Violated check_964a54902e2e_25 e :=
  conflict_iff _ _
example : tests check_964a54902e2e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第四十四条（节选）　使用农用地的，应当依法办理农用地转用审批手续。
分句条件义务
-/
def check_964a54902e2e_44 : Branch := ⟨.d, "使用农用地的", "", "依法办理农用地转用审批手续", ""⟩
theorem rule_964a54902e2e_44 (e) :
    evaluate check_964a54902e2e_44 e = .opposed ↔ Violated check_964a54902e2e_44 e :=
  conflict_iff _ _
example : tests check_964a54902e2e_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第十九条（节选）　开展自助取还车业务的，应当采用技术手段确认实际取车人与承租人身份一致。
分句条件义务
-/
def check_51829f9577e9_19 : Branch := ⟨.d, "开展自助取还车业务的", "", "采用技术手段确认实际取车人与承租人身份一致", ""⟩
theorem rule_51829f9577e9_19 (e) :
    evaluate check_51829f9577e9_19 e = .opposed ↔ Violated check_51829f9577e9_19 e :=
  conflict_iff _ _
example : tests check_51829f9577e9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第二十三条（节选）　发生出售、转让、损毁、报废、丢失或者被盗等情况的，应当及时更新登记信息。
分句条件义务
-/
def check_51829f9577e9_23 : Branch := ⟨.d, "发生出售、转让、损毁、报废、丢失或者被盗等情况的", "", "及时更新登记信息", ""⟩
theorem rule_51829f9577e9_23 (e) :
    evaluate check_51829f9577e9_23 e = .opposed ↔ Violated check_51829f9577e9_23 e :=
  conflict_iff _ _
example : tests check_51829f9577e9_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第二十六条（节选）　对身份不明或者拒绝身份查验的，不得提供住宿。
分句条件禁止
-/
def check_51829f9577e9_26 : Branch := ⟨.b, "对身份不明或者拒绝身份查验的", "", "提供住宿", ""⟩
theorem rule_51829f9577e9_26 (e) :
    evaluate check_51829f9577e9_26 e = .opposed ↔ Violated check_51829f9577e9_26 e :=
  conflict_iff _ _
example : tests check_51829f9577e9_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三条（节选）　居民委员会批准设立后，应当依法组织选举，并按照规定办理基层群众性自治组织法人备案。
条件下的两项义务
-/
def check_d951e40849cc_3 : Branch := ⟨.dd, "居民委员会批准设立后", "", "依法组织选举", "按照规定办理基层群众性自治组织法人备案"⟩
theorem rule_d951e40849cc_3 (e) :
    evaluate check_d951e40849cc_3 e = .opposed ↔ Violated check_d951e40849cc_3 e :=
  conflict_iff _ _
example : tests check_d951e40849cc_3 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第二十六条（节选）　需要提交居民会议或者居民代表会议的，应当召集相关会议讨论决定。
分句条件义务
-/
def check_d951e40849cc_26 : Branch := ⟨.d, "需要提交居民会议或者居民代表会议的", "", "召集相关会议讨论决定", ""⟩
theorem rule_d951e40849cc_26 (e) :
    evaluate check_d951e40849cc_26 e = .opposed ↔ Violated check_d951e40849cc_26 e :=
  conflict_iff _ _
example : tests check_d951e40849cc_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_b6dee3f2f244_10 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_b6dee3f2f244_10 (e) :
    evaluate check_b6dee3f2f244_10 e = .opposed ↔ Violated check_b6dee3f2f244_10 e :=
  conflict_iff _ _
example : tests check_b6dee3f2f244_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十五条（节选）　乡镇、街道职工人数较多的，应当根据工作需要，设工会专职工作人员。
分句条件义务
-/
def check_b6dee3f2f244_15 : Branch := ⟨.d, "乡镇、街道职工人数较多的", "", "根据工作需要，设工会专职工作人员", ""⟩
theorem rule_b6dee3f2f244_15 (e) :
    evaluate check_b6dee3f2f244_15 e = .opposed ↔ Violated check_b6dee3f2f244_15 e :=
  conflict_iff _ _
example : tests check_b6dee3f2f244_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十四条（节选）　企业、事业单位、社会组织违反劳动法律法规的，工会或者工会劳动法律监督组织应当以书面形式提出意见和建议；
分句条件义务
-/
def check_b6dee3f2f244_24 : Branch := ⟨.d, "企业、事业单位、社会组织违反劳动法律法规的", "工会或者工会劳动法律监督组织", "以书面形式提出意见和建议", ""⟩
theorem rule_b6dee3f2f244_24 (e) :
    evaluate check_b6dee3f2f244_24 e = .opposed ↔ Violated check_b6dee3f2f244_24 e :=
  conflict_iff _ _
example : tests check_b6dee3f2f244_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十九条（节选）　企业、事业单位、社会组织发生职工因工伤亡事故或者职业病危害事故时，应当立即报告有关部门并通报同级工会；
分句条件义务
-/
def check_b6dee3f2f244_29 : Branch := ⟨.d, "企业、事业单位、社会组织发生职工因工伤亡事故或者职业病危害事故时", "", "立即报告有关部门并通报同级工会", ""⟩
theorem rule_b6dee3f2f244_29 (e) :
    evaluate check_b6dee3f2f244_29 e = .opposed ↔ Violated check_b6dee3f2f244_29 e :=
  conflict_iff _ _
example : tests check_b6dee3f2f244_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十六条（节选）　组织监督检查直接涉及职工切身利益的法律、法规、规章的贯彻执行情况时，应当吸收工会参加。
分句条件义务
-/
def check_b6dee3f2f244_36 : Branch := ⟨.d, "组织监督检查直接涉及职工切身利益的法律、法规、规章的贯彻执行情况时", "", "吸收工会参加", ""⟩
theorem rule_b6dee3f2f244_36 (e) :
    evaluate check_b6dee3f2f244_36 e = .opposed ↔ Violated check_b6dee3f2f244_36 e :=
  conflict_iff _ _
example : tests check_b6dee3f2f244_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十七条（节选）　企业、事业单位、社会组织逾期未缴或者少缴工会经费的，应当及时补缴；
分句条件义务
-/
def check_b6dee3f2f244_47 : Branch := ⟨.d, "企业、事业单位、社会组织逾期未缴或者少缴工会经费的", "", "及时补缴", ""⟩
theorem rule_b6dee3f2f244_47 (e) :
    evaluate check_b6dee3f2f244_47 e = .opposed ↔ Violated check_b6dee3f2f244_47 e :=
  conflict_iff _ _
example : tests check_b6dee3f2f244_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十一条（节选）　依法征用、拆迁归侨、侨眷私有房屋的，建设单位应当按照国家和本市的规定给予相应补偿和妥善安置，并给予适当照顾。
条件下的两项义务
-/
def check_5a30ec14cc75_11 : Branch := ⟨.dd, "依法征用、拆迁归侨、侨眷私有房屋的", "建设单位", "按照国家和本市的规定给予相应补偿和妥善安置", "给予适当照顾"⟩
theorem rule_5a30ec14cc75_11 (e) :
    evaluate check_5a30ec14cc75_11 e = .opposed ↔ Violated check_5a30ec14cc75_11 e :=
  conflict_iff _ _
example : tests check_5a30ec14cc75_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三条（节选）　村民委员会批准设立后，应当依法组织选举，并按照规定办理基层群众性自治组织法人备案。
条件下的两项义务
-/
def check_7a1c3c943ebe_3 : Branch := ⟨.dd, "村民委员会批准设立后", "", "依法组织选举", "按照规定办理基层群众性自治组织法人备案"⟩
theorem rule_7a1c3c943ebe_3 (e) :
    evaluate check_7a1c3c943ebe_3 e = .opposed ↔ Violated check_7a1c3c943ebe_3 e :=
  conflict_iff _ _
example : tests check_7a1c3c943ebe_3 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第二十八条（节选）　需要提交村民会议或者村民代表会议的，应当召集相关会议讨论决定。
分句条件义务
-/
def check_7a1c3c943ebe_28 : Branch := ⟨.d, "需要提交村民会议或者村民代表会议的", "", "召集相关会议讨论决定", ""⟩
theorem rule_7a1c3c943ebe_28 (e) :
    evaluate check_7a1c3c943ebe_28 e = .opposed ↔ Violated check_7a1c3c943ebe_28 e :=
  conflict_iff _ _
example : tests check_7a1c3c943ebe_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第八条（节选）　对患有医学上认为不宜生育的严重遗传性疾病的，应当在婚前医学检查证明上写明医学意见。
分句条件义务
-/
def check_2d953da17fac_8 : Branch := ⟨.d, "对患有医学上认为不宜生育的严重遗传性疾病的", "", "在婚前医学检查证明上写明医学意见", ""⟩
theorem rule_2d953da17fac_8 (e) :
    evaluate check_2d953da17fac_8 e = .opposed ↔ Violated check_2d953da17fac_8 e :=
  conflict_iff _ _
example : tests check_2d953da17fac_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十六条（节选）　区、县人民政府委托民办学校承担义务教育任务的，应当根据接受义务教育学生的数量和本地区实施义务教育的公办学校的学生人均教育经费标准，拨付相应的教育经费。
分句条件义务
-/
def check_637859406bb9_36 : Branch := ⟨.d, "区、县人民政府委托民办学校承担义务教育任务的", "", "根据接受义务教育学生的数量和本地区实施义务教育的公办学校的学生人均教育经费标准，拨付相应的教育经费", ""⟩
theorem rule_637859406bb9_36 (e) :
    evaluate check_637859406bb9_36 e = .opposed ↔ Violated check_637859406bb9_36 e :=
  conflict_iff _ _
example : tests check_637859406bb9_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十条（节选）　需要迁移其他气象台站的，建设单位应当报经市气象主管机构批准。
分句条件义务
-/
def check_de0bb4aa3ade_10 : Branch := ⟨.d, "需要迁移其他气象台站的", "建设单位", "报经市气象主管机构批准", ""⟩
theorem rule_de0bb4aa3ade_10 (e) :
    evaluate check_de0bb4aa3ade_10 e = .opposed ↔ Violated check_de0bb4aa3ade_10 e :=
  conflict_iff _ _
example : tests check_de0bb4aa3ade_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十九条（节选）　广播、电视、报纸、电信、网站等媒体以及其他信息载体向社会传播本市气象预报和灾害性天气警报的，应当使用气象主管机构所属的气象台站直接提供的适时气象信息，并标明发布时间和气象台站的名称。
条件下的两项义务
-/
def check_de0bb4aa3ade_19 : Branch := ⟨.dd, "广播、电视、报纸、电信、网站等媒体以及其他信息载体向社会传播本市气象预报和灾害性天气警报的", "", "使用气象主管机构所属的气象台站直接提供的适时气象信息", "标明发布时间和气象台站的名称"⟩
theorem rule_de0bb4aa3ade_19 (e) :
    evaluate check_de0bb4aa3ade_19 e = .opposed ↔ Violated check_de0bb4aa3ade_19 e :=
  conflict_iff _ _
example : tests check_de0bb4aa3ade_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十二条（节选）　涉及其他地区和行业的，建设单位应当事先征求有关地区和部门的意见。
分句条件义务
-/
def check_2799126a165f_12 : Branch := ⟨.d, "涉及其他地区和行业的", "建设单位", "事先征求有关地区和部门的意见", ""⟩
theorem rule_2799126a165f_12 (e) :
    evaluate check_2799126a165f_12 e = .opposed ↔ Violated check_2799126a165f_12 e :=
  conflict_iff _ _
example : tests check_2799126a165f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十条（节选）　确需开采基岩水的，应当经市水务部门批准，并实行限量开采。
条件下的两项义务
-/
def check_2799126a165f_20 : Branch := ⟨.dd, "确需开采基岩水的", "", "经市水务部门批准", "实行限量开采"⟩
theorem rule_2799126a165f_20 (e) :
    evaluate check_2799126a165f_20 e = .opposed ↔ Violated check_2799126a165f_20 e :=
  conflict_iff _ _
example : tests check_2799126a165f_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十五条（节选）　发生故障的，应当及时组织排除故障；
分句条件义务
-/
def check_2799126a165f_25 : Branch := ⟨.d, "发生故障的", "", "及时组织排除故障", ""⟩
theorem rule_2799126a165f_25 (e) :
    evaluate check_2799126a165f_25 e = .opposed ↔ Violated check_2799126a165f_25 e :=
  conflict_iff _ _
example : tests check_2799126a165f_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第五条（节选）　租赁他人柜台或者场地从事经营活动的，应当标明其自身的真实名称和标记。
分句条件义务
-/
def check_6a7f1ac0321c_5 : Branch := ⟨.d, "租赁他人柜台或者场地从事经营活动的", "", "标明其自身的真实名称和标记", ""⟩
theorem rule_6a7f1ac0321c_5 (e) :
    evaluate check_6a7f1ac0321c_5 e = .opposed ↔ Violated check_6a7f1ac0321c_5 e :=
  conflict_iff _ _
example : tests check_6a7f1ac0321c_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第十一条（节选）　不能提供无过错证据的，应当承担责任。
分句条件义务
-/
def check_6a7f1ac0321c_11 : Branch := ⟨.d, "不能提供无过错证据的", "", "承担责任", ""⟩
theorem rule_6a7f1ac0321c_11 (e) :
    evaluate check_6a7f1ac0321c_11 e = .opposed ↔ Violated check_6a7f1ac0321c_11 e :=
  conflict_iff _ _
example : tests check_6a7f1ac0321c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十六条（节选）　已有的城乡规划不符合突发事件应对需要的，应当依照法定程序进行修改；
分句条件义务
-/
def check_c747a087ce4a_16 : Branch := ⟨.d, "已有的城乡规划不符合突发事件应对需要的", "", "依照法定程序进行修改", ""⟩
theorem rule_c747a087ce4a_16 (e) :
    evaluate check_c747a087ce4a_16 e = .opposed ↔ Violated check_c747a087ce4a_16 e :=
  conflict_iff _ _
example : tests check_c747a087ce4a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十八条（节选）　市和区、县人民政府因应对突发事件采取措施造成公民、法人和其他组织财产损失的，应当按照国家规定给予补偿；
分句条件义务
-/
def check_c747a087ce4a_58 : Branch := ⟨.d, "市和区、县人民政府因应对突发事件采取措施造成公民、法人和其他组织财产损失的", "", "按照国家规定给予补偿", ""⟩
theorem rule_c747a087ce4a_58 (e) :
    evaluate check_c747a087ce4a_58 e = .opposed ↔ Violated check_c747a087ce4a_58 e :=
  conflict_iff _ _
example : tests check_c747a087ce4a_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十二条（节选）　新建民用建筑安装太阳能利用系统或者预留安装位置的，应当符合国家和本市有关太阳能利用系统与建筑一体化设计、施工的技术标准，并与建筑主体工程同步设计、同步施工、同步验收。
条件下的两项义务
-/
def check_5f0023bddd78_32 : Branch := ⟨.dd, "新建民用建筑安装太阳能利用系统或者预留安装位置的", "", "符合国家和本市有关太阳能利用系统与建筑一体化设计、施工的技术标准", "与建筑主体工程同步设计、同步施工、同步验收"⟩
theorem rule_5f0023bddd78_32 (e) :
    evaluate check_5f0023bddd78_32 e = .opposed ↔ Violated check_5f0023bddd78_32 e :=
  conflict_iff _ _
example : tests check_5f0023bddd78_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第五十三条（节选）　机动车发生交通事故或者故障确需在应急车道内临时停车时，应当按照规定使用灯光、设置故障车警告标志；
分句条件义务
-/
def check_b63be49b9f98_53 : Branch := ⟨.d, "机动车发生交通事故或者故障确需在应急车道内临时停车时", "", "按照规定使用灯光、设置故障车警告标志", ""⟩
theorem rule_b63be49b9f98_53 (e) :
    evaluate check_b63be49b9f98_53 e = .opposed ↔ Violated check_b63be49b9f98_53 e :=
  conflict_iff _ _
example : tests check_b63be49b9f98_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第五十八条（节选）　机动车需要上高速公路行驶的，驾驶人应当事先检查车辆的轮胎、燃料、润滑油、制动器、灯光、灭火器具、反光的故障车警告标志等，并保证齐全有效。
条件下的两项义务
-/
def check_b63be49b9f98_58 : Branch := ⟨.dd, "机动车需要上高速公路行驶的", "驾驶人", "事先检查车辆的轮胎、燃料、润滑油、制动器、灯光、灭火器具、反光的故障车警告标志等", "保证齐全有效"⟩
theorem rule_b63be49b9f98_58 (e) :
    evaluate check_b63be49b9f98_58 e = .opposed ↔ Violated check_b63be49b9f98_58 e :=
  conflict_iff _ _
example : tests check_b63be49b9f98_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十八条（节选）　公安机关交通管理部门经过调查后，应当根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的责任。
分句条件义务
-/
def check_b63be49b9f98_68 : Branch := ⟨.d, "公安机关交通管理部门经过调查后", "", "根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的责任", ""⟩
theorem rule_b63be49b9f98_68 (e) :
    evaluate check_b63be49b9f98_68 e = .opposed ↔ Violated check_b63be49b9f98_68 e :=
  conflict_iff _ _
example : tests check_b63be49b9f98_68 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三十二条（节选）　任何组织和个人不得拒绝、阻碍审计人员依法执行职务，不得威胁、打击报复审计人员。
两项禁止
-/
def check_acffbde165ae_32 : Branch := ⟨.bb, "", "任何组织和个人", "拒绝、阻碍审计人员依法执行职务", "威胁、打击报复审计人员"⟩
theorem rule_acffbde165ae_32 (e) :
    evaluate check_acffbde165ae_32 e = .opposed ↔ Violated check_acffbde165ae_32 e :=
  conflict_iff _ _
example : tests check_acffbde165ae_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三十二条（节选）　未设立的，应当按照本市有关规定给予补助。
分句条件义务
-/
def check_3a418b23f3a3_32 : Branch := ⟨.d, "未设立的", "", "按照本市有关规定给予补助", ""⟩
theorem rule_3a418b23f3a3_32 (e) :
    evaluate check_3a418b23f3a3_32 e = .opposed ↔ Violated check_3a418b23f3a3_32 e :=
  conflict_iff _ _
example : tests check_3a418b23f3a3_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三十六条（节选）　任何组织和个人不得强制少数民族公民信仰宗教或者不信仰宗教，不得歧视信仰宗教或者不信仰宗教的少数民族公民。
两项禁止
-/
def check_3a418b23f3a3_36 : Branch := ⟨.bb, "", "任何组织和个人", "强制少数民族公民信仰宗教或者不信仰宗教", "歧视信仰宗教或者不信仰宗教的少数民族公民"⟩
theorem rule_3a418b23f3a3_36 (e) :
    evaluate check_3a418b23f3a3_36 e = .opposed ↔ Violated check_3a418b23f3a3_36 e :=
  conflict_iff _ _
example : tests check_3a418b23f3a3_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第二十九条（节选）　街道两侧的建筑物前，应当按照本市容貌景观标准的要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界并保持整洁、美观。
分句条件义务
-/
def check_eece1816ecf7_29 : Branch := ⟨.d, "街道两侧的建筑物前", "", "按照本市容貌景观标准的要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界并保持整洁、美观", ""⟩
theorem rule_eece1816ecf7_29 (e) :
    evaluate check_eece1816ecf7_29 e = .opposed ↔ Violated check_eece1816ecf7_29 e :=
  conflict_iff _ _
example : tests check_eece1816ecf7_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第三十条（节选）　出现破损、短缺的，应当及时修复。
分句条件义务
-/
def check_eece1816ecf7_30 : Branch := ⟨.d, "出现破损、短缺的", "", "及时修复", ""⟩
theorem rule_eece1816ecf7_30 (e) :
    evaluate check_eece1816ecf7_30 e = .opposed ↔ Violated check_eece1816ecf7_30 e :=
  conflict_iff _ _
example : tests check_eece1816ecf7_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十二条（节选）　勘察、设计、施工总承包单位依法实施分包的，分包单位应当具备相应资质、技术条件，并对承担的勘察、设计、施工质量负责。
条件下的两项义务
-/
def check_635dcb8af2d1_12 : Branch := ⟨.dd, "勘察、设计、施工总承包单位依法实施分包的", "分包单位", "具备相应资质、技术条件", "对承担的勘察、设计、施工质量负责"⟩
theorem rule_635dcb8af2d1_12 (e) :
    evaluate check_635dcb8af2d1_12 e = .opposed ↔ Violated check_635dcb8af2d1_12 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三十三条（节选）　其他施工许可条件发生变更的，建设单位应当依法办理变更手续。
分句条件义务
-/
def check_635dcb8af2d1_33 : Branch := ⟨.d, "其他施工许可条件发生变更的", "建设单位", "依法办理变更手续", ""⟩
theorem rule_635dcb8af2d1_33 (e) :
    evaluate check_635dcb8af2d1_33 e = .opposed ↔ Violated check_635dcb8af2d1_33 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三十九条（节选）　建设单位采购混凝土预制构件、钢筋和钢结构构件的，应当组织到货检验，并向施工单位出具检验合格证明。
条件下的两项义务
-/
def check_635dcb8af2d1_39 : Branch := ⟨.dd, "建设单位采购混凝土预制构件、钢筋和钢结构构件的", "", "组织到货检验", "向施工单位出具检验合格证明"⟩
theorem rule_635dcb8af2d1_39 (e) :
    evaluate check_635dcb8af2d1_39 e = .opposed ↔ Violated check_635dcb8af2d1_39 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第四十条（节选）　未经审查或者经审查不合格的，不得使用。
分句条件禁止
-/
def check_635dcb8af2d1_40 : Branch := ⟨.b, "未经审查或者经审查不合格的", "", "使用", ""⟩
theorem rule_635dcb8af2d1_40 (e) :
    evaluate check_635dcb8af2d1_40 e = .opposed ↔ Violated check_635dcb8af2d1_40 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第四十五条（节选）　施工单位拒不停工整改的，监理单位应当报告住房城乡建设或者其他专业工程行政主管部门。
分句条件义务
-/
def check_635dcb8af2d1_45 : Branch := ⟨.d, "施工单位拒不停工整改的", "监理单位", "报告住房城乡建设或者其他专业工程行政主管部门", ""⟩
theorem rule_635dcb8af2d1_45 (e) :
    evaluate check_635dcb8af2d1_45 e = .opposed ↔ Violated check_635dcb8af2d1_45 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第四十七条（节选）　单位工程完工后，施工总承包单位应当按照规定进行质量自检；
分句条件义务
-/
def check_635dcb8af2d1_47 : Branch := ⟨.d, "单位工程完工后", "施工总承包单位", "按照规定进行质量自检", ""⟩
theorem rule_635dcb8af2d1_47 (e) :
    evaluate check_635dcb8af2d1_47 e = .opposed ↔ Violated check_635dcb8af2d1_47 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第四十八条（节选）　单位工程质量竣工验收合格并具备法律法规规定的其他条件后，建设单位应当组织勘察、设计、施工、监理等单位进行工程竣工验收；
分句条件义务
-/
def check_635dcb8af2d1_48 : Branch := ⟨.d, "单位工程质量竣工验收合格并具备法律法规规定的其他条件后", "建设单位", "组织勘察、设计、施工、监理等单位进行工程竣工验收", ""⟩
theorem rule_635dcb8af2d1_48 (e) :
    evaluate check_635dcb8af2d1_48 e = .opposed ↔ Violated check_635dcb8af2d1_48 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第七十一条（节选）　在质量监督职责出现交叉或者不明确时，综合协调部门应当及时协调；
分句条件义务
-/
def check_635dcb8af2d1_71 : Branch := ⟨.d, "在质量监督职责出现交叉或者不明确时", "综合协调部门", "及时协调", ""⟩
theorem rule_635dcb8af2d1_71 (e) :
    evaluate check_635dcb8af2d1_71 e = .opposed ↔ Violated check_635dcb8af2d1_71 e :=
  conflict_iff _ _
example : tests check_635dcb8af2d1_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十九条（节选）　原是机关、团体、企业事业单位职工的，原单位应当准予复职、复工；
分句条件义务
-/
def check_c8e0383d6045_29 : Branch := ⟨.d, "原是机关、团体、企业事业单位职工的", "原单位", "准予复职、复工", ""⟩
theorem rule_c8e0383d6045_29 (e) :
    evaluate check_c8e0383d6045_29 e = .opposed ↔ Violated check_c8e0383d6045_29 e :=
  conflict_iff _ _
example : tests check_c8e0383d6045_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十二条（节选）　住房被拆迁或者其所在地土地被征用的，应当按照有关规定给予补偿安置。
分句条件义务
-/
def check_c8e0383d6045_32 : Branch := ⟨.d, "住房被拆迁或者其所在地土地被征用的", "", "按照有关规定给予补偿安置", ""⟩
theorem rule_c8e0383d6045_32 (e) :
    evaluate check_c8e0383d6045_32 e = .opposed ↔ Violated check_c8e0383d6045_32 e :=
  conflict_iff _ _
example : tests check_c8e0383d6045_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十三条（节选）　义务兵退出现役后，本市各级人民政府和有关单位应当按照国家和本市有关规定妥善安置，不得拒绝接收。
条件下的义务与禁止
-/
def check_c8e0383d6045_33 : Branch := ⟨.db, "义务兵退出现役后", "本市各级人民政府和有关单位", "按照国家和本市有关规定妥善安置", "拒绝接收"⟩
theorem rule_c8e0383d6045_33 (e) :
    evaluate check_c8e0383d6045_33 e = .opposed ↔ Violated check_c8e0383d6045_33 e :=
  conflict_iff _ _
example : tests check_c8e0383d6045_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十九条（节选）　志愿服务对象在接受志愿服务过程中对志愿者造成损害的，志愿服务组织应当支持志愿者向有关志愿服务对象要求赔偿损失，并提供必要的帮助。
条件下的两项义务
-/
def check_1c2eccfbe339_29 : Branch := ⟨.dd, "志愿服务对象在接受志愿服务过程中对志愿者造成损害的", "志愿服务组织", "支持志愿者向有关志愿服务对象要求赔偿损失", "提供必要的帮助"⟩
theorem rule_1c2eccfbe339_29 (e) :
    evaluate check_1c2eccfbe339_29 e = .opposed ↔ Violated check_1c2eccfbe339_29 e :=
  conflict_iff _ _
example : tests check_1c2eccfbe339_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十四条（节选）　确需调整的，编制机关应当按照规定程序重新办理批准手续。
分句条件义务
-/
def check_a7be32fafc73_14 : Branch := ⟨.d, "确需调整的", "编制机关", "按照规定程序重新办理批准手续", ""⟩
theorem rule_a7be32fafc73_14 (e) :
    evaluate check_a7be32fafc73_14 e = .opposed ↔ Violated check_a7be32fafc73_14 e :=
  conflict_iff _ _
example : tests check_a7be32fafc73_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第二十一条（节选）　户外广告设施设置权实行有偿出让的，应当在户外广告设施设置规划的期限内确定有偿使用期限；
分句条件义务
-/
def check_a7be32fafc73_21 : Branch := ⟨.d, "户外广告设施设置权实行有偿出让的", "", "在户外广告设施设置规划的期限内确定有偿使用期限", ""⟩
theorem rule_a7be32fafc73_21 (e) :
    evaluate check_a7be32fafc73_21 e = .opposed ↔ Violated check_a7be32fafc73_21 e :=
  conflict_iff _ _
example : tests check_a7be32fafc73_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第二十二条（节选）　设置新型户外广告设施的，设施所有人应当经区城市管理部门提请市城市管理部门组织论证；
分句条件义务
-/
def check_a7be32fafc73_22 : Branch := ⟨.d, "设置新型户外广告设施的", "设施所有人", "经区城市管理部门提请市城市管理部门组织论证", ""⟩
theorem rule_a7be32fafc73_22 (e) :
    evaluate check_a7be32fafc73_22 e = .opposed ↔ Violated check_a7be32fafc73_22 e :=
  conflict_iff _ _
example : tests check_a7be32fafc73_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十一条（节选）　未及时拆除的，牌匾标识载体所有人或者管理人应当拆除，并做好场地的清洗、修复等工作。
条件下的两项义务
-/
def check_a7be32fafc73_31 : Branch := ⟨.dd, "未及时拆除的", "牌匾标识载体所有人或者管理人", "拆除", "做好场地的清洗、修复等工作"⟩
theorem rule_a7be32fafc73_31 (e) :
    evaluate check_a7be32fafc73_31 e = .opposed ↔ Violated check_a7be32fafc73_31 e :=
  conflict_iff _ _
example : tests check_a7be32fafc73_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十二条（节选）　新设置的，不得影响本体安全和风貌以及周边景观。
分句条件禁止
-/
def check_a7be32fafc73_32 : Branch := ⟨.b, "新设置的", "", "影响本体安全和风貌以及周边景观", ""⟩
theorem rule_a7be32fafc73_32 (e) :
    evaluate check_a7be32fafc73_32 e = .opposed ↔ Violated check_a7be32fafc73_32 e :=
  conflict_iff _ _
example : tests check_a7be32fafc73_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十七条（节选）　确需规划和自然资源、公安等有关部门和乡镇人民政府、街道办事处协助的，相关单位应当按照职责予以协助。
分句条件义务
-/
def check_0358d2cfdd3e_27 : Branch := ⟨.d, "确需规划和自然资源、公安等有关部门和乡镇人民政府、街道办事处协助的", "相关单位", "按照职责予以协助", ""⟩
theorem rule_0358d2cfdd3e_27 (e) :
    evaluate check_0358d2cfdd3e_27 e = .opposed ↔ Violated check_0358d2cfdd3e_27 e :=
  conflict_iff _ _
example : tests check_0358d2cfdd3e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
