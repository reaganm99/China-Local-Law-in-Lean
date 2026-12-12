import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十三条（节选）　市人民代表大会常务委员会主任会议可以根据代表建议、批评和意见办理工作情况，
可选组织及规划
-/
def check_4dde4c1cf394_33 : Rule := ⟨"市人民代表大会常务委员会主任会议", none, some "根据代表建议、批评和意见", .organization, "办理", "工作情况"⟩
theorem rule_4dde4c1cf394_33 (e : Evidence) (c : Claim) :
    review check_4dde4c1cf394_33 e c = .supported ↔ supported check_4dde4c1cf394_33 e c :=
  supported_iff check_4dde4c1cf394_33 e c
example : tests check_4dde4c1cf394_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十二条（节选）　对于暂时不能列入会议议程的，可以建议列入市人大常委会的立法规划、相关工作计划，
可选申请及提议
-/
def check_60e5784da9e6_22 : Rule := ⟨"对于暂时不能列入会议议程的，", none, none, .request, "建议", "列入市人大常委会的立法规划、相关工作计划"⟩
theorem rule_60e5784da9e6_22 (e : Evidence) (c : Claim) :
    review check_60e5784da9e6_22 e c = .supported ↔ supported check_60e5784da9e6_22 e c :=
  supported_iff check_60e5784da9e6_22 e c
example : tests check_60e5784da9e6_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第八条（节选）　有特殊需要的时候，可以临时召集会议。
可选议事与提交程序
-/
def check_e4757f3902c2_8 : Rule := ⟨"有特殊需要的时候，", none, some "临时", .convene, "召集", "会议"⟩
theorem rule_e4757f3902c2_8 (e : Evidence) (c : Claim) :
    review check_e4757f3902c2_8 e c = .supported ↔ supported check_e4757f3902c2_8 e c :=
  supported_iff check_e4757f3902c2_8 e c
example : tests check_e4757f3902c2_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十六条（节选）　常委会会议以全体会议、分组会议形式进行，根据需要，可以举行联组会议。
可选议事与提交程序
-/
def check_e4757f3902c2_16 : Rule := ⟨"常委会会议以全体会议、分组会议形式进行，根据需要，", some "根据需要", none, .convene, "举行", "联组会议"⟩
theorem rule_e4757f3902c2_16 (e : Evidence) (c : Claim) :
    review check_e4757f3902c2_16 e c = .supported ↔ supported check_e4757f3902c2_16 e c :=
  supported_iff check_e4757f3902c2_16 e c
example : tests check_e4757f3902c2_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十八条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_e4757f3902c2_18 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_e4757f3902c2_18 (e : Evidence) (c : Claim) :
    review check_e4757f3902c2_18 e c = .supported ↔ supported check_e4757f3902c2_18 e c :=
  supported_iff check_e4757f3902c2_18 e c
example : tests check_e4757f3902c2_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十六条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_e4757f3902c2_26 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_e4757f3902c2_26 (e : Evidence) (c : Claim) :
    review check_e4757f3902c2_26 e c = .supported ↔ supported check_e4757f3902c2_26 e c :=
  supported_iff check_e4757f3902c2_26 e c
example : tests check_e4757f3902c2_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六条（节选）　市人民代表大会举行会议期间，依法召开全体会议、主席团会议、代表团会议、分组会议和专门委员会会议，必要时，可以召开专题会议。
可选议事与提交程序
-/
def check_d51fe30272d4_6 : Rule := ⟨"市人民代表大会举行会议期间，依法召开全体会议、主席团会议、代表团会议、分组会议和专门委员会会议，必要时，", some "必要时", none, .convene, "召开", "专题会议"⟩
theorem rule_d51fe30272d4_6 (e : Evidence) (c : Claim) :
    review check_d51fe30272d4_6 e c = .supported ↔ supported check_d51fe30272d4_6 e c :=
  supported_iff check_d51fe30272d4_6 e c
example : tests check_d51fe30272d4_6 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十一条（节选）　大会秘书处可以设立若干工作机构。
可选组织及规划
-/
def check_d51fe30272d4_21 : Rule := ⟨"大会秘书处", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_d51fe30272d4_21 (e : Evidence) (c : Claim) :
    review check_d51fe30272d4_21 e c = .supported ↔ supported check_d51fe30272d4_21 e c :=
  supported_iff check_d51fe30272d4_21 e c
example : tests check_d51fe30272d4_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的议案或者准备交付大会表决的决议草案，代表十人以上联名可以提出书面修正案。
可选申请及提议
-/
def check_d51fe30272d4_35 : Rule := ⟨"列入市人民代表大会会议议程的议案或者准备交付大会表决的决议草案，代表十人以上联名", none, none, .request, "提出", "书面修正案"⟩
theorem rule_d51fe30272d4_35 (e : Evidence) (c : Claim) :
    review check_d51fe30272d4_35 e c = .supported ↔ supported check_d51fe30272d4_35 e c :=
  supported_iff check_d51fe30272d4_35 e c
example : tests check_d51fe30272d4_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十六条（节选）　市人民代表大会有关专门委员会、议案审查委员会审议议案时，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_d51fe30272d4_36 : Rule := ⟨"市人民代表大会有关专门委员会、议案审查委员会审议议案时，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_d51fe30272d4_36 (e : Evidence) (c : Claim) :
    review check_d51fe30272d4_36 e c = .supported ↔ supported check_d51fe30272d4_36 e c :=
  supported_iff check_d51fe30272d4_36 e c
example : tests check_d51fe30272d4_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十二条（节选）　市人大常委会根据答复的情况和代表意见，必要时可以作出决定。
可选决策程序
-/
def check_d51fe30272d4_62 : Rule := ⟨"市人大常委会根据答复的情况和代表意见，必要时", some "必要时", none, .decision, "作出", "决定"⟩
theorem rule_d51fe30272d4_62 (e : Evidence) (c : Claim) :
    review check_d51fe30272d4_62 e c = .supported ↔ supported check_d51fe30272d4_62 e c :=
  supported_iff check_d51fe30272d4_62 e c
example : tests check_d51fe30272d4_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十八条（节选）　国家机关处理信访事项，可以依法进行调解。
可选办理方式
-/
def check_1c2cf33144fc_48 : Rule := ⟨"国家机关处理信访事项，", none, some "依法", .method, "进行", "调解"⟩
theorem rule_1c2cf33144fc_48 (e : Evidence) (c : Claim) :
    review check_1c2cf33144fc_48 e c = .supported ↔ supported check_1c2cf33144fc_48 e c :=
  supported_iff check_1c2cf33144fc_48 e c
example : tests check_1c2cf33144fc_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第十六条（节选）　在停车供需矛盾突出区域，可以依法利用已供未建用地、政府储备用地、零星用地、桥下空间等设置临时停车场。
可选办理方式
-/
def check_6771ebc2688f_16 : Rule := ⟨"在停车供需矛盾突出区域，", none, some "依法", .method, "利用", "已供未建用地、政府储备用地、零星用地、桥下空间等设置临时停车场"⟩
theorem rule_6771ebc2688f_16 (e : Evidence) (c : Claim) :
    review check_6771ebc2688f_16 e c = .supported ↔ supported check_6771ebc2688f_16 e c :=
  supported_iff check_6771ebc2688f_16 e c
example : tests check_6771ebc2688f_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十四条（节选）　市农业农村主管部门根据农业机械使用者的投诉情况或者农业生产的实际需要，可以组织市农业机械试验鉴定机构对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查，
可选组织及规划
-/
def check_546193f402a3_24 : Rule := ⟨"市农业农村主管部门根据农业机械使用者的投诉情况或者农业生产的实际需要，", none, none, .organization, "组织", "市农业机械试验鉴定机构对在用的特定种类农业机械产品的适用性、安全性、可靠性和售后服务状况进行调查"⟩
theorem rule_546193f402a3_24 (e : Evidence) (c : Claim) :
    review check_546193f402a3_24 e c = .supported ↔ supported check_546193f402a3_24 e c :=
  supported_iff check_546193f402a3_24 e c
example : tests check_546193f402a3_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第十五条（节选）　必要时，监事会或者监事可以组织对本农村集体经济组织的财务进行内部审计，
可选组织及规划
-/
def check_10fd189dace9_15 : Rule := ⟨"必要时，监事会或者监事", some "必要时", none, .organization, "组织", "对本农村集体经济组织的财务进行内部审计"⟩
theorem rule_10fd189dace9_15 (e : Evidence) (c : Claim) :
    review check_10fd189dace9_15 e c = .supported ↔ supported check_10fd189dace9_15 e c :=
  supported_iff check_10fd189dace9_15 e c
example : tests check_10fd189dace9_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十八条（节选）　区县（自治县）人力资源社会保障主管部门认为需要市人力资源社会保障主管部门办理的案件，可以提请市人力资源社会保障主管部门办理。
可选议事与提交程序
-/
def check_4a656ddb1a62_18 : Rule := ⟨"区县（自治县）人力资源社会保障主管部门认为需要市人力资源社会保障主管部门办理的案件，", none, none, .convene, "提请", "市人力资源社会保障主管部门办理"⟩
theorem rule_4a656ddb1a62_18 (e : Evidence) (c : Claim) :
    review check_4a656ddb1a62_18 e c = .supported ↔ supported check_4a656ddb1a62_18 e c :=
  supported_iff check_4a656ddb1a62_18 e c
example : tests check_4a656ddb1a62_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第三十五条（节选）　对支付劳动报酬、经济补偿、赔偿金或者返还财物等涉及劳动者财产性权益的监察案件，人力资源社会保障主管部门依一方当事人申请并经对方当事人同意，可以组织调解。
可选组织及规划
-/
def check_4a656ddb1a62_35 : Rule := ⟨"对支付劳动报酬、经济补偿、赔偿金或者返还财物等涉及劳动者财产性权益的监察案件，人力资源社会保障主管部门依一方当事人申请并经对方当事人同意，", none, none, .organization, "组织", "调解"⟩
theorem rule_4a656ddb1a62_35 (e : Evidence) (c : Claim) :
    review check_4a656ddb1a62_35 e c = .supported ↔ supported check_4a656ddb1a62_35 e c :=
  supported_iff check_4a656ddb1a62_35 e c
example : tests check_4a656ddb1a62_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十四条（节选）　在本市的台湾同胞职工，可以依法参加工会。
可选议事与提交程序
-/
def check_da46986c004a_24 : Rule := ⟨"在本市的台湾同胞职工，", none, some "依法", .convene, "参加", "工会"⟩
theorem rule_da46986c004a_24 (e : Evidence) (c : Claim) :
    review check_da46986c004a_24 e c = .supported ↔ supported check_da46986c004a_24 e c :=
  supported_iff check_da46986c004a_24 e c
example : tests check_da46986c004a_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十六条（节选）　持有台湾居民居住证的台湾同胞可以根据有关规定参加社会保险和缴存、提取、使用住房公积金，
可选议事与提交程序
-/
def check_da46986c004a_26 : Rule := ⟨"持有台湾居民居住证的台湾同胞", none, some "根据有关规定", .convene, "参加", "社会保险和缴存、提取、使用住房公积金"⟩
theorem rule_da46986c004a_26 (e : Evidence) (c : Claim) :
    review check_da46986c004a_26 e c = .supported ↔ supported check_da46986c004a_26 e c :=
  supported_iff check_da46986c004a_26 e c
example : tests check_da46986c004a_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第三十六条（节选）　对初次鉴定有争议的疑难鉴定事项，或者两次鉴定后仍有争议的鉴定事项，办案机关可以委托市司法鉴定专家委员会出具专家咨询意见。
可选委托、授权及邀请
-/
def check_7ec003e486ca_36 : Rule := ⟨"对初次鉴定有争议的疑难鉴定事项，或者两次鉴定后仍有争议的鉴定事项，办案机关", none, none, .entrust, "委托", "市司法鉴定专家委员会出具专家咨询意见"⟩
theorem rule_7ec003e486ca_36 (e : Evidence) (c : Claim) :
    review check_7ec003e486ca_36 e c = .supported ↔ supported check_7ec003e486ca_36 e c :=
  supported_iff check_7ec003e486ca_36 e c
example : tests check_7ec003e486ca_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三十七条（节选）　经沟通不能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，
可选申请及提议
-/
def check_db50c4654fe3_37 : Rule := ⟨"经沟通不能取得一致意见的，备案审查工作机构", none, none, .request, "提出", "建议修改或者废止规范性文件的书面审查意见"⟩
theorem rule_db50c4654fe3_37 (e : Evidence) (c : Claim) :
    review check_db50c4654fe3_37 e c = .supported ↔ supported check_db50c4654fe3_37 e c :=
  supported_iff check_db50c4654fe3_37 e c
example : tests check_db50c4654fe3_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十四条（节选）　鼓励社会资本参与国土空间生态保护修复，可以按照“谁修复、谁受益”的原则，通过依法赋予自然资源资产使用权等方式予以激励。
可选办理方式
-/
def check_22e4e7aa1373_54 : Rule := ⟨"鼓励社会资本参与国土空间生态保护修复，", none, some "按照“谁修复、谁受益”的原则", .method, "通过", "依法赋予自然资源资产使用权等方式予以激励"⟩
theorem rule_22e4e7aa1373_54 (e : Evidence) (c : Claim) :
    review check_22e4e7aa1373_54 e c = .supported ↔ supported check_22e4e7aa1373_54 e c :=
  supported_iff check_22e4e7aa1373_54 e c
example : tests check_22e4e7aa1373_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十八条（节选）　开展立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_6e1533977beb_28 : Rule := ⟨"开展立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_6e1533977beb_28 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_28 e c = .supported ↔ supported check_6e1533977beb_28 e c :=
  supported_iff check_6e1533977beb_28 e c
example : tests check_6e1533977beb_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十九条（节选）　法制委员会根据代表的意见可以进行修改。
可选办理方式
-/
def check_6e1533977beb_29 : Rule := ⟨"法制委员会根据代表的意见", none, none, .method, "进行", "修改"⟩
theorem rule_6e1533977beb_29 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_29 e c = .supported ↔ supported check_6e1533977beb_29 e c :=
  supported_iff check_6e1533977beb_29 e c
example : tests check_6e1533977beb_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_6e1533977beb_32 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_6e1533977beb_32 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_32 e c = .supported ↔ supported check_6e1533977beb_32 e c :=
  supported_iff check_6e1533977beb_32 e c
example : tests check_6e1533977beb_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6e1533977beb_34 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_6e1533977beb_34 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_34 e c = .supported ↔ supported check_6e1533977beb_34 e c :=
  supported_iff check_6e1533977beb_34 e c
example : tests check_6e1533977beb_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十条（节选）　列入市人民代表大会常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入市人民代表大会常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_6e1533977beb_50 : Rule := ⟨"列入市人民代表大会常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入市人民代表大会常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_6e1533977beb_50 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_50 e c = .supported ↔ supported check_6e1533977beb_50 e c :=
  supported_iff check_6e1533977beb_50 e c
example : tests check_6e1533977beb_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第五十三条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_6e1533977beb_53 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_6e1533977beb_53 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_53 e c = .supported ↔ supported check_6e1533977beb_53 e c :=
  supported_iff check_6e1533977beb_53 e c
example : tests check_6e1533977beb_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十七条（节选）　对受地质灾害威胁的居民，可以实施避险移民搬迁。
可选办理方式
-/
def check_f7dc296989df_47 : Rule := ⟨"对受地质灾害威胁的居民，", none, none, .method, "实施", "避险移民搬迁"⟩
theorem rule_f7dc296989df_47 (e : Evidence) (c : Claim) :
    review check_f7dc296989df_47 e c = .supported ↔ supported check_f7dc296989df_47 e c :=
  supported_iff check_f7dc296989df_47 e c
example : tests check_f7dc296989df_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二十三条（节选）　最低生活保障对象持有效的证明文件，可以按照国家和本市有关规定享受医疗、住房、教育、就业等政策扶持。
可选办理方式
-/
def check_5d91112b9b8a_23 : Rule := ⟨"最低生活保障对象持有效的证明文件，", none, some "按照国家和本市有关规定", .method, "享受", "医疗、住房、教育、就业等政策扶持"⟩
theorem rule_5d91112b9b8a_23 (e : Evidence) (c : Claim) :
    review check_5d91112b9b8a_23 e c = .supported ↔ supported check_5d91112b9b8a_23 e c :=
  supported_iff check_5d91112b9b8a_23 e c
example : tests check_5d91112b9b8a_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十九条（节选）　受委托的基层法律服务工作者根据案情的需要，可以申请人民法院收集、调取证据或者申请人民法院通知证人出庭作证。
可选申请及提议
-/
def check_6ddbca4bca15_19 : Rule := ⟨"受委托的基层法律服务工作者根据案情的需要，", none, none, .request, "申请", "人民法院收集、调取证据或者申请人民法院通知证人出庭作证"⟩
theorem rule_6ddbca4bca15_19 (e : Evidence) (c : Claim) :
    review check_6ddbca4bca15_19 e c = .supported ↔ supported check_6ddbca4bca15_19 e c :=
  supported_iff check_6ddbca4bca15_19 e c
example : tests check_6ddbca4bca15_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第三十条（节选）　因农村土地承包经营发生纠纷的，双方当事人可以协商解决，
可选办理方式
-/
def check_209bd84f4ce5_30 : Rule := ⟨"因农村土地承包经营发生纠纷的，双方当事人", none, none, .method, "协商", "解决"⟩
theorem rule_209bd84f4ce5_30 (e : Evidence) (c : Claim) :
    review check_209bd84f4ce5_30 e c = .supported ↔ supported check_209bd84f4ce5_30 e c :=
  supported_iff check_209bd84f4ce5_30 e c
example : tests check_209bd84f4ce5_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十六条（节选）　在农民专业合作社工作的农业科技人员、高等学校和职业学校毕业生可以按照本市规定，参加城镇职工社会保险。
可选议事与提交程序
-/
def check_e7d876fb22de_26 : Rule := ⟨"在农民专业合作社工作的农业科技人员、高等学校和职业学校毕业生", none, some "按照本市规定", .convene, "参加", "城镇职工社会保险"⟩
theorem rule_e7d876fb22de_26 (e : Evidence) (c : Claim) :
    review check_e7d876fb22de_26 e c = .supported ↔ supported check_e7d876fb22de_26 e c :=
  supported_iff check_e7d876fb22de_26 e c
example : tests check_e7d876fb22de_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十四条（节选）　年度监督工作计划根据实际需要，经主任会议同意，可以作出适当调整。
可选决策程序
-/
def check_5da8a2c44507_14 : Rule := ⟨"年度监督工作计划根据实际需要，经主任会议同意，", some "经主任会议同意", none, .decision, "作出", "适当调整"⟩
theorem rule_5da8a2c44507_14 (e : Evidence) (c : Claim) :
    review check_5da8a2c44507_14 e c = .supported ↔ supported check_5da8a2c44507_14 e c :=
  supported_iff check_5da8a2c44507_14 e c
example : tests check_5da8a2c44507_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十八条（节选）　人大常委会听取和审议专项工作报告前，主任会议可以组织本级人大常委会组成人员、本级人大代表，
可选组织及规划
-/
def check_5da8a2c44507_18 : Rule := ⟨"人大常委会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人大常委会组成人员、本级人大代表"⟩
theorem rule_5da8a2c44507_18 (e : Evidence) (c : Claim) :
    review check_5da8a2c44507_18 e c = .supported ↔ supported check_5da8a2c44507_18 e c :=
  supported_iff check_5da8a2c44507_18 e c
example : tests check_5da8a2c44507_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十五条（节选）　人大常委会开展财政经济工作监督，可以组织开展专题调研，
可选组织及规划
-/
def check_5da8a2c44507_25 : Rule := ⟨"人大常委会开展财政经济工作监督，", none, none, .organization, "组织开展", "专题调研"⟩
theorem rule_5da8a2c44507_25 (e : Evidence) (c : Claim) :
    review check_5da8a2c44507_25 e c = .supported ↔ supported check_5da8a2c44507_25 e c :=
  supported_iff check_5da8a2c44507_25 e c
example : tests check_5da8a2c44507_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十七条（节选）　主任会议提出的撤职案，可以委托人大常委会有关工作机构负责人在人大常委会会议上作关于撤职案的说明。
可选委托、授权及邀请
-/
def check_5da8a2c44507_67 : Rule := ⟨"主任会议提出的撤职案，", none, none, .entrust, "委托", "人大常委会有关工作机构负责人在人大常委会会议上作关于撤职案的说明"⟩
theorem rule_5da8a2c44507_67 (e : Evidence) (c : Claim) :
    review check_5da8a2c44507_67 e c = .supported ↔ supported check_5da8a2c44507_67 e c :=
  supported_iff check_5da8a2c44507_67 e c
example : tests check_5da8a2c44507_67 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十四条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请人大常委会审议。
可选决策程序
-/
def check_5da8a2c44507_74 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请人大常委会审议"⟩
theorem rule_5da8a2c44507_74 (e : Evidence) (c : Claim) :
    review check_5da8a2c44507_74 e c = .supported ↔ supported check_5da8a2c44507_74 e c :=
  supported_iff check_5da8a2c44507_74 e c
example : tests check_5da8a2c44507_74 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第十条（节选）　人数较多或者居住分散的村，经村民会议决定，可以设立村民代表会议。
可选组织及规划
-/
def check_ec5f7c1f0bbc_10 : Rule := ⟨"人数较多或者居住分散的村，经村民会议决定，", some "经村民会议决定", none, .organization, "设立", "村民代表会议"⟩
theorem rule_ec5f7c1f0bbc_10 (e : Evidence) (c : Claim) :
    review check_ec5f7c1f0bbc_10 e c = .supported ↔ supported check_ec5f7c1f0bbc_10 e c :=
  supported_iff check_ec5f7c1f0bbc_10 e c
example : tests check_ec5f7c1f0bbc_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第三十三条（节选）　村务监督委员会成员可以列席村民委员会会议、村民代表会议、村民小组会议。
可选议事与提交程序
-/
def check_ec5f7c1f0bbc_33 : Rule := ⟨"村务监督委员会成员", none, none, .convene, "列席", "村民委员会会议、村民代表会议、村民小组会议"⟩
theorem rule_ec5f7c1f0bbc_33 (e : Evidence) (c : Claim) :
    review check_ec5f7c1f0bbc_33 e c = .supported ↔ supported check_ec5f7c1f0bbc_33 e c :=
  supported_iff check_ec5f7c1f0bbc_33 e c
example : tests check_ec5f7c1f0bbc_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第四条（节选）　理事会民主选举产生红十字会会长和副会长，可以聘请红十字会名誉会长和名誉副会长。
可选委托、授权及邀请
-/
def check_19c49ad7ff09_4 : Rule := ⟨"理事会民主选举产生红十字会会长和副会长，", none, none, .entrust, "聘请", "红十字会名誉会长和名誉副会长"⟩
theorem rule_19c49ad7ff09_4 (e : Evidence) (c : Claim) :
    review check_19c49ad7ff09_4 e c = .supported ↔ supported check_19c49ad7ff09_4 e c :=
  supported_iff check_19c49ad7ff09_4 e c
example : tests check_19c49ad7ff09_4 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十七条（节选）　市红十字会可以依法设立基金会。
可选组织及规划
-/
def check_19c49ad7ff09_17 : Rule := ⟨"市红十字会", none, some "依法", .organization, "设立", "基金会"⟩
theorem rule_19c49ad7ff09_17 (e : Evidence) (c : Claim) :
    review check_19c49ad7ff09_17 e c = .supported ↔ supported check_19c49ad7ff09_17 e c :=
  supported_iff check_19c49ad7ff09_17 e c
example : tests check_19c49ad7ff09_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第九条（节选）　限制民事行为能力的未成年人，经其监护人同意或者陪同，可以参加符合其年龄、身心特点的志愿服务活动。
可选议事与提交程序
-/
def check_b0e86174e2ee_9 : Rule := ⟨"限制民事行为能力的未成年人，经其监护人同意或者陪同，", none, none, .convene, "参加", "符合其年龄、身心特点的志愿服务活动"⟩
theorem rule_b0e86174e2ee_9 (e : Evidence) (c : Claim) :
    review check_b0e86174e2ee_9 e c = .supported ↔ supported check_b0e86174e2ee_9 e c :=
  supported_iff check_b0e86174e2ee_9 e c
example : tests check_b0e86174e2ee_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第十三条（节选）　村民选举委员会成员的分工可以通过内部协商或者投票决定，
可选办理方式
-/
def check_8932e57a0540_13 : Rule := ⟨"村民选举委员会成员的分工", none, none, .method, "通过", "内部协商或者投票决定"⟩
theorem rule_8932e57a0540_13 (e : Evidence) (c : Claim) :
    review check_8932e57a0540_13 e c = .supported ↔ supported check_8932e57a0540_13 e c :=
  supported_iff check_8932e57a0540_13 e c
example : tests check_8932e57a0540_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十五条（节选）　村镇供水工程可以采用征收、划拨或者集体土地内部调剂等方式提供建设用地。
可选办理方式
-/
def check_c4c5ea623b58_15 : Rule := ⟨"村镇供水工程", none, none, .method, "采用", "征收、划拨或者集体土地内部调剂等方式提供建设用地"⟩
theorem rule_c4c5ea623b58_15 (e : Evidence) (c : Claim) :
    review check_c4c5ea623b58_15 e c = .supported ↔ supported check_c4c5ea623b58_15 e c :=
  supported_iff check_c4c5ea623b58_15 e c
example : tests check_c4c5ea623b58_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第二十八条（节选）　经市人民政府批准，林业主管部门、国务院确定的重点国有林区的管理机构在森林防火期内，可以设立临时性的森林防火检查站，
可选组织及规划
-/
def check_d4537728a74d_28 : Rule := ⟨"经市人民政府批准，林业主管部门、国务院确定的重点国有林区的管理机构在森林防火期内，", some "经市人民政府批准", none, .organization, "设立", "临时性的森林防火检查站"⟩
theorem rule_d4537728a74d_28 (e : Evidence) (c : Claim) :
    review check_d4537728a74d_28 e c = .supported ↔ supported check_d4537728a74d_28 e c :=
  supported_iff check_d4537728a74d_28 e c
example : tests check_d4537728a74d_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十九条（节选）　符合条件的高速公路服务区、医院、学校、体育场、城市核心商务区、一百米以上高层建筑、重点交通枢纽节点等，可以根据实际需要设立直升机起降点。
可选组织及规划
-/
def check_aeaff8dfa986_29 : Rule := ⟨"符合条件的高速公路服务区、医院、学校、体育场、城市核心商务区、一百米以上高层建筑、重点交通枢纽节点等，", none, some "根据实际需要", .organization, "设立", "直升机起降点"⟩
theorem rule_aeaff8dfa986_29 (e : Evidence) (c : Claim) :
    review check_aeaff8dfa986_29 e c = .supported ↔ supported check_aeaff8dfa986_29 e c :=
  supported_iff check_aeaff8dfa986_29 e c
example : tests check_aeaff8dfa986_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十一条（节选）　各级河长可以采取明查暗访、联合巡河、智能巡河等方式开展巡河工作，
可选办理方式
-/
def check_f39c581669da_21 : Rule := ⟨"各级河长", none, none, .method, "采取", "明查暗访、联合巡河、智能巡河等方式开展巡河工作"⟩
theorem rule_f39c581669da_21 (e : Evidence) (c : Claim) :
    review check_f39c581669da_21 e c = .supported ↔ supported check_f39c581669da_21 e c :=
  supported_iff check_f39c581669da_21 e c
example : tests check_f39c581669da_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第三十一条（节选）　市规划自然资源主管部门负责全市测绘地理信息成果汇交统一管理，可以委托区县（自治县）规划自然资源主管部门负责本行政区域测绘地理信息成果汇交。
可选委托、授权及邀请
-/
def check_df27ece25c7e_31 : Rule := ⟨"市规划自然资源主管部门负责全市测绘地理信息成果汇交统一管理，", none, none, .entrust, "委托", "区县（自治县）规划自然资源主管部门负责本行政区域测绘地理信息成果汇交"⟩
theorem rule_df27ece25c7e_31 (e : Evidence) (c : Claim) :
    review check_df27ece25c7e_31 e c = .supported ↔ supported check_df27ece25c7e_31 e c :=
  supported_iff check_df27ece25c7e_31 e c
example : tests check_df27ece25c7e_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十七条（节选）　价格认定人员可以要求提出机关在其工作职责范围内协助查阅与价格认定事项有关的账目、文件等材料。
可选申请及提议
-/
def check_8bf2674a0b5d_17 : Rule := ⟨"价格认定人员", none, none, .request, "要求", "提出机关在其工作职责范围内协助查阅与价格认定事项有关的账目、文件等材料"⟩
theorem rule_8bf2674a0b5d_17 (e : Evidence) (c : Claim) :
    review check_8bf2674a0b5d_17 e c = .supported ↔ supported check_8bf2674a0b5d_17 e c :=
  supported_iff check_8bf2674a0b5d_17 e c
example : tests check_8bf2674a0b5d_17 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第三十三条（节选）　人民法院、人民检察院、负有知识产权管理职责的部门处理涉及专利、计算机软件、集成电路布图设计、技术秘密、植物新品种等专业技术性较强的知识产权案件，可以选聘相关专业技术人员担任技术调查官，
可选委托、授权及邀请
-/
def check_cadb0a146849_33 : Rule := ⟨"人民法院、人民检察院、负有知识产权管理职责的部门处理涉及专利、计算机软件、集成电路布图设计、技术秘密、植物新品种等专业技术性较强的知识产权案件，", none, none, .entrust, "选聘", "相关专业技术人员担任技术调查官"⟩
theorem rule_cadb0a146849_33 (e : Evidence) (c : Claim) :
    review check_cadb0a146849_33 e c = .supported ↔ supported check_cadb0a146849_33 e c :=
  supported_iff check_cadb0a146849_33 e c
example : tests check_cadb0a146849_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第九条（节选）　持卡人凭社会保障卡可以办理就业创业、人才人事、劳动关系、社会保险等人力资源和社会保障业务。
可选组织及规划
-/
def check_c0ee4c4494de_9 : Rule := ⟨"持卡人凭社会保障卡", none, none, .organization, "办理", "就业创业、人才人事、劳动关系、社会保险等人力资源和社会保障业务"⟩
theorem rule_c0ee4c4494de_9 (e : Evidence) (c : Claim) :
    review check_c0ee4c4494de_9 e c = .supported ↔ supported check_c0ee4c4494de_9 e c :=
  supported_iff check_c0ee4c4494de_9 e c
example : tests check_c0ee4c4494de_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十条（节选）　持卡人持社会保障卡可以按照规定办理挂号、就医、购药、医保费用结算等医疗健康与医疗保障业务。
可选组织及规划
-/
def check_c0ee4c4494de_10 : Rule := ⟨"持卡人持社会保障卡", none, some "按照规定", .organization, "办理", "挂号、就医、购药、医保费用结算等医疗健康与医疗保障业务"⟩
theorem rule_c0ee4c4494de_10 (e : Evidence) (c : Claim) :
    review check_c0ee4c4494de_10 e c = .supported ↔ supported check_c0ee4c4494de_10 e c :=
  supported_iff check_c0ee4c4494de_10 e c
example : tests check_c0ee4c4494de_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十一条（节选）　对在统计工作中做出突出成绩的单位和个人，各级人民政府和政府统计机构以及有关部门可以依照有关规定给予表彰或者奖励。
可选办理方式
-/
def check_842985b7e795_11 : Rule := ⟨"对在统计工作中做出突出成绩的单位和个人，各级人民政府和政府统计机构以及有关部门", none, some "依照有关规定", .method, "给予", "表彰或者奖励"⟩
theorem rule_842985b7e795_11 (e : Evidence) (c : Claim) :
    review check_842985b7e795_11 e c = .supported ↔ supported check_842985b7e795_11 e c :=
  supported_iff check_842985b7e795_11 e c
example : tests check_842985b7e795_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十二条（节选）　经劝导后仍不转移且情况特别紧急时，乡镇人民政府、街道办事处可以依法采取果断保护性措施，
可选办理方式
-/
def check_7204e72cd1df_22 : Rule := ⟨"经劝导后仍不转移且情况特别紧急时，乡镇人民政府、街道办事处", none, some "依法", .method, "采取", "果断保护性措施"⟩
theorem rule_7204e72cd1df_22 (e : Evidence) (c : Claim) :
    review check_7204e72cd1df_22 e c = .supported ↔ supported check_7204e72cd1df_22 e c :=
  supported_iff check_7204e72cd1df_22 e c
example : tests check_7204e72cd1df_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十六条（节选）　只设定了收费项目未制定收费标准的，市人民政府可以授权市价格主管部门会同市财政部门制定收费标准，
可选委托、授权及邀请
-/
def check_c7cd60342733_16 : Rule := ⟨"只设定了收费项目未制定收费标准的，市人民政府", none, none, .entrust, "授权", "市价格主管部门会同市财政部门制定收费标准"⟩
theorem rule_c7cd60342733_16 (e : Evidence) (c : Claim) :
    review check_c7cd60342733_16 e c = .supported ↔ supported check_c7cd60342733_16 e c :=
  supported_iff check_c7cd60342733_16 e c
example : tests check_c7cd60342733_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第五十七条（节选）　道路运输价格原则上实行市场调节价，不具备条件的，可以依法实行政府定价或者政府指导价。
可选办理方式
-/
def check_054a00526d21_57 : Rule := ⟨"道路运输价格原则上实行市场调节价，不具备条件的，", none, some "依法", .method, "实行", "政府定价或者政府指导价"⟩
theorem rule_054a00526d21_57 (e : Evidence) (c : Claim) :
    review check_054a00526d21_57 e c = .supported ↔ supported check_054a00526d21_57 e c :=
  supported_iff check_054a00526d21_57 e c
example : tests check_054a00526d21_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第三十二条（节选）　根据森林培育的需要或者遭受自然灾害特别严重的防护林，可以实行抚育或更新性质的采伐。
可选办理方式
-/
def check_57f5748c07d4_32 : Rule := ⟨"根据森林培育的需要或者遭受自然灾害特别严重的防护林，", none, none, .method, "实行", "抚育或更新性质的采伐"⟩
theorem rule_57f5748c07d4_32 (e : Evidence) (c : Claim) :
    review check_57f5748c07d4_32 e c = .supported ↔ supported check_57f5748c07d4_32 e c :=
  supported_iff check_57f5748c07d4_32 e c
example : tests check_57f5748c07d4_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第三十七条（节选）　职工方和用人单位均可以提出工资增长、维持或者降低的协商要求，
可选申请及提议
-/
def check_eb6d09f35f2d_37 : Rule := ⟨"职工方和用人单位均", none, none, .request, "提出", "工资增长、维持或者降低的协商要求"⟩
theorem rule_eb6d09f35f2d_37 (e : Evidence) (c : Claim) :
    review check_eb6d09f35f2d_37 e c = .supported ↔ supported check_eb6d09f35f2d_37 e c :=
  supported_iff check_eb6d09f35f2d_37 e c
example : tests check_eb6d09f35f2d_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
