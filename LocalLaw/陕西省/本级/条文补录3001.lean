import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_3a51a5bc3d4f_20 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_3a51a5bc3d4f_20 (e : Evidence) :
    review check_3a51a5bc3d4f_20 e = .unmet ↔ deficient check_3a51a5bc3d4f_20 e :=
  gap_iff check_3a51a5bc3d4f_20 e
example : tests check_3a51a5bc3d4f_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十三条（节选）　提案人应当提供议案文本、说明及其他必要的资料。
文书及材料核对
-/
def check_52d9ef2a5f71_23 : Rule := ⟨"提案人", .submit, none, "提供", "议案文本、说明及其他必要的资料", []⟩
theorem rule_52d9ef2a5f71_23 (e : Evidence) :
    review check_52d9ef2a5f71_23 e = .unmet ↔ deficient check_52d9ef2a5f71_23 e :=
  gap_iff check_52d9ef2a5f71_23 e
example : tests check_52d9ef2a5f71_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十九条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_52d9ef2a5f71_39 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_52d9ef2a5f71_39 (e : Evidence) :
    review check_52d9ef2a5f71_39 e = .unmet ↔ deficient check_52d9ef2a5f71_39 e :=
  gap_iff check_52d9ef2a5f71_39 e
example : tests check_52d9ef2a5f71_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十条（节选）　罢免案应当以书面形式写明罢免理由，
明示记载内容核对
-/
def check_39dd36ea59f5_40 : Rule := ⟨"罢免案", .record, some "以书面形式", "写明", "罢免理由", []⟩
theorem rule_39dd36ea59f5_40 (e : Evidence) :
    review check_39dd36ea59f5_40 e = .unmet ↔ deficient check_39dd36ea59f5_40 e :=
  gap_iff check_39dd36ea59f5_40 e
example : tests check_39dd36ea59f5_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第二十四条（节选）　监督检查中发现问题，应当以书面形式提交双方首席代表，
文书及材料核对
-/
def check_2ad3164c83ee_24 : Rule := ⟨"监督检查中发现问题，", .submit, some "以书面形式", "提交", "双方首席代表", []⟩
theorem rule_2ad3164c83ee_24 (e : Evidence) :
    review check_2ad3164c83ee_24 e = .unmet ↔ deficient check_2ad3164c83ee_24 e :=
  gap_iff check_2ad3164c83ee_24 e
example : tests check_2ad3164c83ee_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第二十六条（节选）　技术交易应当依法订立书面合同。
签署事项核对
-/
def check_5ca6a00e416d_26 : Rule := ⟨"技术交易", .sign, some "依法", "订立", "书面合同", []⟩
theorem rule_5ca6a00e416d_26 (e : Evidence) :
    review check_5ca6a00e416d_26 e = .unmet ↔ deficient check_5ca6a00e416d_26 e :=
  gap_iff check_5ca6a00e416d_26 e
example : tests check_5ca6a00e416d_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十七条（节选）　企业查询本企业非公开的信用信息的，应当出具企业书面证明，
文书及材料核对
-/
def check_dc5012fa6e24_27 : Rule := ⟨"企业查询本企业非公开的信用信息的，", .submit, none, "出具", "企业书面证明", []⟩
theorem rule_dc5012fa6e24_27 (e : Evidence) :
    review check_dc5012fa6e24_27 e = .unmet ↔ deficient check_dc5012fa6e24_27 e :=
  gap_iff check_dc5012fa6e24_27 e
example : tests check_dc5012fa6e24_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十五条（节选）　出租汽车服务企业为经营出租汽车的个体工商户提供保险、理赔等代理服务的，应当订立服务合同，
签署事项核对
-/
def check_10a1aa0ae19d_25 : Rule := ⟨"出租汽车服务企业为经营出租汽车的个体工商户提供保险、理赔等代理服务的，", .sign, none, "订立", "服务合同", []⟩
theorem rule_10a1aa0ae19d_25 (e : Evidence) :
    review check_10a1aa0ae19d_25 e = .unmet ↔ deficient check_10a1aa0ae19d_25 e :=
  gap_iff check_10a1aa0ae19d_25 e
example : tests check_10a1aa0ae19d_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十一条（节选）　地下水保护与利用规划应当包含地下水资源及其开发利用现状、地下水保护利用目标及总体布局、主要任务，
明确事项核对
-/
def check_5cbe3c1717c0_11 : Rule := ⟨"地下水保护与利用规划", .specify, none, "包含", "地下水资源及其开发利用现状、地下水保护利用目标及总体布局、主要任务", []⟩
theorem rule_5cbe3c1717c0_11 (e : Evidence) :
    review check_5cbe3c1717c0_11 e = .unmet ↔ deficient check_5cbe3c1717c0_11 e :=
  gap_iff check_5cbe3c1717c0_11 e
example : tests check_5cbe3c1717c0_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十三条（节选）　省人民代表大会法制委员会对报请批准的设区的市地方性法规审查认为同宪法、法律、行政法规和省地方性法规不抵触的，应当提出审查意见的报告，
文书及材料核对
-/
def check_83bf6fcfef56_73 : Rule := ⟨"省人民代表大会法制委员会对报请批准的设区的市地方性法规审查认为同宪法、法律、行政法规和省地方性法规不抵触的，", .submit, none, "提出", "审查意见的报告", []⟩
theorem rule_83bf6fcfef56_73 (e : Evidence) :
    review check_83bf6fcfef56_73 e = .unmet ↔ deficient check_83bf6fcfef56_73 e :=
  gap_iff check_83bf6fcfef56_73 e
example : tests check_83bf6fcfef56_73 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十四条（节选）　省人民代表大会法制委员会经审查认为报请批准的设区的市地方性法规同省人民政府规章相抵触的，应当提出处理意见，
文书及材料核对
-/
def check_83bf6fcfef56_74 : Rule := ⟨"省人民代表大会法制委员会经审查认为报请批准的设区的市地方性法规同省人民政府规章相抵触的，", .submit, none, "提出", "处理意见", []⟩
theorem rule_83bf6fcfef56_74 (e : Evidence) :
    review check_83bf6fcfef56_74 e = .unmet ↔ deficient check_83bf6fcfef56_74 e :=
  gap_iff check_83bf6fcfef56_74 e
example : tests check_83bf6fcfef56_74 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第十三条（节选）　县级地质灾害防治规划应当附具地质灾害易发程度分区图、防治区划图、工作部署图及相关附表。
附件内容核对
-/
def check_370b732889c7_13 : Rule := ⟨"县级地质灾害防治规划", .attach, none, "附具", "地质灾害易发程度分区图、防治区划图、工作部署图及相关附表", []⟩
theorem rule_370b732889c7_13 (e : Evidence) :
    review check_370b732889c7_13 e = .unmet ↔ deficient check_370b732889c7_13 e :=
  gap_iff check_370b732889c7_13 e
example : tests check_370b732889c7_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十二条（节选）　天然林保护修复规划和实施方案应当包括天然林资源基本情况、保护修复范围和期限、目标任务、保护修复和培育措施、投资估算、效益分析、保障措施等内容。
明确事项核对
-/
def check_06f6b2a2872b_12 : Rule := ⟨"天然林保护修复规划和实施方案", .specify, none, "包括", "天然林资源基本情况、保护修复范围和期限、目标任务、保护修复和培育措施、投资估算、效益分析、保障措施等内容", []⟩
theorem rule_06f6b2a2872b_12 (e : Evidence) :
    review check_06f6b2a2872b_12 e = .unmet ↔ deficient check_06f6b2a2872b_12 e :=
  gap_iff check_06f6b2a2872b_12 e
example : tests check_06f6b2a2872b_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二十二条（节选）　国民经济和社会发展五年规划纲要执行第三年的下半年，县级以上人民政府应当提出规划纲要实施情况的中期评估报告，
文书及材料核对
-/
def check_221747cf4789_22 : Rule := ⟨"国民经济和社会发展五年规划纲要执行第三年的下半年，县级以上人民政府", .submit, none, "提出", "规划纲要实施情况的中期评估报告", []⟩
theorem rule_221747cf4789_22 (e : Evidence) :
    review check_221747cf4789_22 e = .unmet ↔ deficient check_221747cf4789_22 e :=
  gap_iff check_221747cf4789_22 e
example : tests check_221747cf4789_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五十一条（节选）　银行、机场、车站、码头、公园、旅游景区等公众服务的机构和场所应当提供语音和文字提示、手语、盲人手摸模型、盲文等信息交流服务。
文书及材料核对
-/
def check_bed25dc007e5_51 : Rule := ⟨"银行、机场、车站、码头、公园、旅游景区等公众服务的机构和场所", .submit, none, "提供", "语音和文字提示、手语、盲人手摸模型、盲文等信息交流服务", []⟩
theorem rule_bed25dc007e5_51 (e : Evidence) :
    review check_bed25dc007e5_51 e = .unmet ↔ deficient check_bed25dc007e5_51 e :=
  gap_iff check_bed25dc007e5_51 e
example : tests check_bed25dc007e5_51 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第十七条（节选）　母婴保健服务机构应当出具诊断证明。
文书及材料核对
-/
def check_9bcc500c60e1_17 : Rule := ⟨"母婴保健服务机构", .submit, none, "出具", "诊断证明", []⟩
theorem rule_9bcc500c60e1_17 (e : Evidence) :
    review check_9bcc500c60e1_17 e = .unmet ↔ deficient check_9bcc500c60e1_17 e :=
  gap_iff check_9bcc500c60e1_17 e
example : tests check_9bcc500c60e1_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十九条（节选）　农业农村、林业行政主管部门依法检查时应当提供相关信息。
文书及材料核对
-/
def check_ca61f025824a_29 : Rule := ⟨"农业农村、林业行政主管部门依法检查时", .submit, none, "提供", "相关信息", []⟩
theorem rule_ca61f025824a_29 (e : Evidence) :
    review check_ca61f025824a_29 e = .unmet ↔ deficient check_ca61f025824a_29 e :=
  gap_iff check_ca61f025824a_29 e
example : tests check_ca61f025824a_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十七条（节选）　延安革命旧址应当明确保护管理责任人，
明确事项核对
-/
def check_d3a5f625d69f_17 : Rule := ⟨"延安革命旧址", .specify, none, "明确", "保护管理责任人", []⟩
theorem rule_d3a5f625d69f_17 (e : Evidence) :
    review check_d3a5f625d69f_17 e = .unmet ↔ deficient check_d3a5f625d69f_17 e :=
  gap_iff check_d3a5f625d69f_17 e
example : tests check_d3a5f625d69f_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十条（节选）　综合档案馆应当提供公开的政务信息查阅服务，
文书及材料核对
-/
def check_39788490fa08_30 : Rule := ⟨"综合档案馆", .submit, none, "提供", "公开的政务信息查阅服务", []⟩
theorem rule_39788490fa08_30 (e : Evidence) :
    review check_39788490fa08_30 e = .unmet ↔ deficient check_39788490fa08_30 e :=
  gap_iff check_39788490fa08_30 e
example : tests check_39788490fa08_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第二十七条（节选）　承包造林应当订立书面合同，
签署事项核对
-/
def check_d5a3e04a9e1a_27 : Rule := ⟨"承包造林", .sign, none, "订立", "书面合同", []⟩
theorem rule_d5a3e04a9e1a_27 (e : Evidence) :
    review check_d5a3e04a9e1a_27 e = .unmet ↔ deficient check_d5a3e04a9e1a_27 e :=
  gap_iff check_d5a3e04a9e1a_27 e
example : tests check_d5a3e04a9e1a_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十六条（节选）　票决办法应当明确民生实事项目应选数量、候选项目差额数、表决方式、项目确定和公布方式等内容。
明确事项核对
-/
def check_5eb254539494_16 : Rule := ⟨"票决办法", .specify, none, "明确", "民生实事项目应选数量、候选项目差额数、表决方式、项目确定和公布方式等内容", []⟩
theorem rule_5eb254539494_16 (e : Evidence) :
    review check_5eb254539494_16 e = .unmet ↔ deficient check_5eb254539494_16 e :=
  gap_iff check_5eb254539494_16 e
example : tests check_5eb254539494_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第十二条（节选）　气象灾害防御规划应当包括气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容。
明确事项核对
-/
def check_12e4d23439a2_12 : Rule := ⟨"气象灾害防御规划", .specify, none, "包括", "气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容", []⟩
theorem rule_12e4d23439a2_12 (e : Evidence) :
    review check_12e4d23439a2_12 e = .unmet ↔ deficient check_12e4d23439a2_12 e :=
  gap_iff check_12e4d23439a2_12 e
example : tests check_12e4d23439a2_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第十四条（节选）　气象灾害应急预案应当包括应急组织指挥体系与职责、应急准备、预防与预警机制、应急处置措施、保障措施和恢复重建措施等内容。
明确事项核对
-/
def check_12e4d23439a2_14 : Rule := ⟨"气象灾害应急预案", .specify, none, "包括", "应急组织指挥体系与职责、应急准备、预防与预警机制、应急处置措施、保障措施和恢复重建措施等内容", []⟩
theorem rule_12e4d23439a2_14 (e : Evidence) :
    review check_12e4d23439a2_14 e = .unmet ↔ deficient check_12e4d23439a2_14 e :=
  gap_iff check_12e4d23439a2_14 e
example : tests check_12e4d23439a2_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第七条（节选）　省水文事业发展规划应当包括目标任务、站网布局、基础设施、测报能力、服务体系建设，
明确事项核对
-/
def check_8b6c80f213af_7 : Rule := ⟨"省水文事业发展规划", .specify, none, "包括", "目标任务、站网布局、基础设施、测报能力、服务体系建设", []⟩
theorem rule_8b6c80f213af_7 (e : Evidence) :
    review check_8b6c80f213af_7 e = .unmet ↔ deficient check_8b6c80f213af_7 e :=
  gap_iff check_8b6c80f213af_7 e
example : tests check_8b6c80f213af_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十七条（节选）　乡、镇人民政府与村民委员会、村民委员会与船主应当分别签订安全管理责任书。
签署事项核对
-/
def check_6a6d80b280cc_37 : Rule := ⟨"乡、镇人民政府与村民委员会、村民委员会与船主", .sign, some "分别", "签订", "安全管理责任书", []⟩
theorem rule_6a6d80b280cc_37 (e : Evidence) :
    review check_6a6d80b280cc_37 e = .unmet ↔ deficient check_6a6d80b280cc_37 e :=
  gap_iff check_6a6d80b280cc_37 e
example : tests check_6a6d80b280cc_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十一条（节选）　通过加盟等形式从事商业特许经营的经营者，应当标明特许人和被特许人的真实名称和标记。
明示记载内容核对
-/
def check_79513a30ca8f_21 : Rule := ⟨"通过加盟等形式从事商业特许经营的经营者，", .record, none, "标明", "特许人和被特许人的真实名称和标记", []⟩
theorem rule_79513a30ca8f_21 (e : Evidence) :
    review check_79513a30ca8f_21 e = .unmet ↔ deficient check_79513a30ca8f_21 e :=
  gap_iff check_79513a30ca8f_21 e
example : tests check_79513a30ca8f_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第七条（节选）　畜禽屠宰行业发展规划应当包括发展目标、屠宰厂（场）设置、政策措施等内容。
明确事项核对
-/
def check_68a00af2e0b4_7 : Rule := ⟨"畜禽屠宰行业发展规划", .specify, none, "包括", "发展目标、屠宰厂（场）设置、政策措施等内容", []⟩
theorem rule_68a00af2e0b4_7 (e : Evidence) :
    review check_68a00af2e0b4_7 e = .unmet ↔ deficient check_68a00af2e0b4_7 e :=
  gap_iff check_68a00af2e0b4_7 e
example : tests check_68a00af2e0b4_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十条（节选）　申请设立行政事业性收费的单位，应当提出书面申请。
文书及材料核对
-/
def check_3a6329e2eed0_10 : Rule := ⟨"申请设立行政事业性收费的单位，", .submit, none, "提出", "书面申请", []⟩
theorem rule_3a6329e2eed0_10 (e : Evidence) :
    review check_3a6329e2eed0_10 e = .unmet ↔ deficient check_3a6329e2eed0_10 e :=
  gap_iff check_3a6329e2eed0_10 e
example : tests check_3a6329e2eed0_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第十四条（节选）　审计部门在审计中发现与法律、法规、规章相抵触的管理制度及其他重大问题，应当提出处理建议，
文书及材料核对
-/
def check_e77297139ef6_14 : Rule := ⟨"审计部门在审计中发现与法律、法规、规章相抵触的管理制度及其他重大问题，", .submit, none, "提出", "处理建议", []⟩
theorem rule_e77297139ef6_14 (e : Evidence) :
    review check_e77297139ef6_14 e = .unmet ↔ deficient check_e77297139ef6_14 e :=
  gap_iff check_e77297139ef6_14 e
example : tests check_e77297139ef6_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十三条（节选）　防震减灾规划应当明确重点项目。
明确事项核对
-/
def check_0e4ea36d8450_13 : Rule := ⟨"防震减灾规划", .specify, none, "明确", "重点项目", []⟩
theorem rule_0e4ea36d8450_13 (e : Evidence) :
    review check_0e4ea36d8450_13 e = .unmet ↔ deficient check_0e4ea36d8450_13 e :=
  gap_iff check_0e4ea36d8450_13 e
example : tests check_0e4ea36d8450_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
