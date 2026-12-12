import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《山西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
原文节选
第二十条（节选）　农村集体经济组织可以探索通过资源发包、物业出租、居间服务、经营性财产参股等多样化途径发展新型农村集体经济。
主体许可行为
-/
def check_49e682f66b74_20 : Rule := ⟨.may, none, some "农村集体经济组织", "探索通过资源发包、物业出租、居间服务、经营性财产参股等多样化途径发展新型农村集体经济"⟩
theorem rule_49e682f66b74_20 (x : Request) :
    basis check_49e682f66b74_20 x = .allowed ↔ established check_49e682f66b74_20 x :=
  basis_iff check_49e682f66b74_20 x
example : tests check_49e682f66b74_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十一条（节选）　乡镇人民代表大会举行会议时，可以邀请本行政区域的选区选出或者在本行政区域居住、工作的上级人民代表大会代表列席。
条件许可行为
-/
def check_adb3eff7335a_11 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, "邀请本行政区域的选区选出或者在本行政区域居住、工作的上级人民代表大会代表列席"⟩
theorem rule_adb3eff7335a_11 (x : Request) :
    basis check_adb3eff7335a_11 x = .allowed ↔ established check_adb3eff7335a_11 x :=
  basis_iff check_adb3eff7335a_11 x
example : tests check_adb3eff7335a_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十七条（节选）　代表不足三人的，可以联合编组。
条件许可行为
-/
def check_adb3eff7335a_47 : Rule := ⟨.may, some "代表不足三人的", none, "联合编组"⟩
theorem rule_adb3eff7335a_47 (x : Request) :
    basis check_adb3eff7335a_47 x = .allowed ↔ established check_adb3eff7335a_47 x :=
  basis_iff check_adb3eff7335a_47 x
example : tests check_adb3eff7335a_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第四十九条（节选）　代表在乡镇人民代表大会闭会期间，有权向乡镇人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_adb3eff7335a_49 : Rule := ⟨.right, some "代表在乡镇人民代表大会闭会期间", none, "向乡镇人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_adb3eff7335a_49 (x : Request) :
    basis check_adb3eff7335a_49 x = .entitled ↔ established check_adb3eff7335a_49 x :=
  basis_iff check_adb3eff7335a_49 x
example : tests check_adb3eff7335a_49 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第八条（节选）　任何单位和个人有权劝阻、举报破坏五台山文化景观的行为。
主体权利行使
-/
def check_92055c2e7f47_8 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、举报破坏五台山文化景观的行为"⟩
theorem rule_92055c2e7f47_8 (x : Request) :
    basis check_92055c2e7f47_8 x = .entitled ↔ established check_92055c2e7f47_8 x :=
  basis_iff check_92055c2e7f47_8 x
example : tests check_92055c2e7f47_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第二十二条（节选）　用人单位可以通过参加招聘会、委托人力资源服务机构、在公共媒体上发布招聘信息或者其他合法方式招聘劳动者。
主体许可行为
-/
def check_39fb2ca919f5_22 : Rule := ⟨.may, none, some "用人单位", "通过参加招聘会、委托人力资源服务机构、在公共媒体上发布招聘信息或者其他合法方式招聘劳动者"⟩
theorem rule_39fb2ca919f5_22 (x : Request) :
    basis check_39fb2ca919f5_22 x = .allowed ↔ established check_39fb2ca919f5_22 x :=
  basis_iff check_39fb2ca919f5_22 x
example : tests check_39fb2ca919f5_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第二十三条（节选）　跨行政区域实施人工影响天气作业时，省气象主管机构可以根据需要集中调配人工影响天气作业设备。
条件许可行为
-/
def check_996a88de39fe_23 : Rule := ⟨.may, some "跨行政区域实施人工影响天气作业时", some "省气象主管机构", "根据需要集中调配人工影响天气作业设备"⟩
theorem rule_996a88de39fe_23 (x : Request) :
    basis check_996a88de39fe_23 x = .allowed ↔ established check_996a88de39fe_23 x :=
  basis_iff check_996a88de39fe_23 x
example : tests check_996a88de39fe_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十二条（节选）　用人单位可以通过委托人才中介服务机构、参加人才交流会、在互联网等公共媒体发布招聘信息等合法方式招聘人才。
主体许可行为
-/
def check_e0cc60f4ad96_22 : Rule := ⟨.may, none, some "用人单位", "通过委托人才中介服务机构、参加人才交流会、在互联网等公共媒体发布招聘信息等合法方式招聘人才"⟩
theorem rule_e0cc60f4ad96_22 (x : Request) :
    basis check_e0cc60f4ad96_22 x = .allowed ↔ established check_e0cc60f4ad96_22 x :=
  basis_iff check_e0cc60f4ad96_22 x
example : tests check_e0cc60f4ad96_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第三十六条（节选）　应聘人员提供虚假证件及相关材料被用人单位聘用的，用人单位有权解除聘用合同。
条件权利行使
-/
def check_e0cc60f4ad96_36 : Rule := ⟨.right, some "应聘人员提供虚假证件及相关材料被用人单位聘用的", some "用人单位", "解除聘用合同"⟩
theorem rule_e0cc60f4ad96_36 (x : Request) :
    basis check_e0cc60f4ad96_36 x = .entitled ↔ established check_e0cc60f4ad96_36 x :=
  basis_iff check_e0cc60f4ad96_36 x
example : tests check_e0cc60f4ad96_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第十六条（节选）　主任委员因故不能召集会议的，可以委托副主任委员召集会议。
条件许可行为
-/
def check_fdab52b8d9b8_16 : Rule := ⟨.may, some "主任委员因故不能召集会议的", none, "委托副主任委员召集会议"⟩
theorem rule_fdab52b8d9b8_16 (x : Request) :
    basis check_fdab52b8d9b8_16 x = .allowed ↔ established check_fdab52b8d9b8_16 x :=
  basis_iff check_fdab52b8d9b8_16 x
example : tests check_fdab52b8d9b8_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第二十五条（节选）　有关机关、组织研究代表议案时，可以听取提议案代表的意见。
条件许可行为
-/
def check_fdab52b8d9b8_25 : Rule := ⟨.may, some "有关机关、组织研究代表议案时", none, "听取提议案代表的意见"⟩
theorem rule_fdab52b8d9b8_25 (x : Request) :
    basis check_fdab52b8d9b8_25 x = .allowed ↔ established check_fdab52b8d9b8_25 x :=
  basis_iff check_fdab52b8d9b8_25 x
example : tests check_fdab52b8d9b8_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十七条（节选）　常务委员会可以接受由其决定任命、任命的地方国家机关工作人员的辞职。
主体许可行为
-/
def check_8e9e37f1adf5_27 : Rule := ⟨.may, none, some "常务委员会", "接受由其决定任命、任命的地方国家机关工作人员的辞职"⟩
theorem rule_8e9e37f1adf5_27 (x : Request) :
    basis check_8e9e37f1adf5_27 x = .allowed ↔ established check_8e9e37f1adf5_27 x :=
  basis_iff check_8e9e37f1adf5_27 x
example : tests check_8e9e37f1adf5_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十一条（节选）　在省人民代表大会闭会期间，常务委员会可以补选本省出席全国人民代表大会出缺的代表和罢免个别代表。
条件许可行为
-/
def check_091aa65d4696_11 : Rule := ⟨.may, some "在省人民代表大会闭会期间", some "常务委员会", "补选本省出席全国人民代表大会出缺的代表和罢免个别代表"⟩
theorem rule_091aa65d4696_11 (x : Request) :
    basis check_091aa65d4696_11 x = .allowed ↔ established check_091aa65d4696_11 x :=
  basis_iff check_091aa65d4696_11 x
example : tests check_091aa65d4696_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十五条（节选）　常务委员会可以接受主任会议、专门委员会、省人民政府、省高级人民法院、省人民检察院、常务委员会组成人员5人以上联名提出的属于常务委员会职权范围内的地方性法规案和其他议案。
主体许可行为
-/
def check_091aa65d4696_15 : Rule := ⟨.may, none, some "常务委员会", "接受主任会议、专门委员会、省人民政府、省高级人民法院、省人民检察院、常务委员会组成人员5人以上联名提出的属于常务委员会职权范围内的地方性法规案和其他议案"⟩
theorem rule_091aa65d4696_15 (x : Request) :
    basis check_091aa65d4696_15 x = .allowed ↔ established check_091aa65d4696_15 x :=
  basis_iff check_091aa65d4696_15 x
example : tests check_091aa65d4696_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十六条（节选）　常务委员会可以听取省人民政府关于厅、局、委员会等工作部门设立、撤销、合并以及本省行政区域划分和变动情况的报告。
主体许可行为
-/
def check_091aa65d4696_16 : Rule := ⟨.may, none, some "常务委员会", "听取省人民政府关于厅、局、委员会等工作部门设立、撤销、合并以及本省行政区域划分和变动情况的报告"⟩
theorem rule_091aa65d4696_16 (x : Request) :
    basis check_091aa65d4696_16 x = .allowed ↔ established check_091aa65d4696_16 x :=
  basis_iff check_091aa65d4696_16 x
example : tests check_091aa65d4696_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十七条（节选）　常务委员会举行会议时，可以邀请部分市、县、区人民代表大会常务委员会负责人列席会议。
条件许可行为
-/
def check_091aa65d4696_27 : Rule := ⟨.may, some "常务委员会举行会议时", none, "邀请部分市、县、区人民代表大会常务委员会负责人列席会议"⟩
theorem rule_091aa65d4696_27 (x : Request) :
    basis check_091aa65d4696_27 x = .allowed ↔ established check_091aa65d4696_27 x :=
  basis_iff check_091aa65d4696_27 x
example : tests check_091aa65d4696_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十三条（节选）　常务委员会组成人员可以持代表证在本省行政区域内进行视察、调查。
主体许可行为
-/
def check_091aa65d4696_33 : Rule := ⟨.may, none, some "常务委员会组成人员", "持代表证在本省行政区域内进行视察、调查"⟩
theorem rule_091aa65d4696_33 (x : Request) :
    basis check_091aa65d4696_33 x = .allowed ↔ established check_091aa65d4696_33 x :=
  basis_iff check_091aa65d4696_33 x
example : tests check_091aa65d4696_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第六条（节选）　遇有特殊需要时，可以临时召集会议。
条件许可行为
-/
def check_b7c33371cae0_6 : Rule := ⟨.may, some "遇有特殊需要时", none, "临时召集会议"⟩
theorem rule_b7c33371cae0_6 (x : Request) :
    basis check_b7c33371cae0_6 x = .allowed ↔ established check_b7c33371cae0_6 x :=
  basis_iff check_b7c33371cae0_6 x
example : tests check_b7c33371cae0_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十七条（节选）　有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时，可以邀请提案人、有关方面的代表列席会议并发表意见。
条件许可行为
-/
def check_0e2a86c0d302_27 : Rule := ⟨.may, some "有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时", none, "邀请提案人、有关方面的代表列席会议并发表意见"⟩
theorem rule_0e2a86c0d302_27 (x : Request) :
    basis check_0e2a86c0d302_27 x = .allowed ↔ established check_0e2a86c0d302_27 x :=
  basis_iff check_0e2a86c0d302_27 x
example : tests check_0e2a86c0d302_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十三条（节选）　各代表团审议议案和有关报告时，代表可以向有关国家机关提出询问；
条件许可行为
-/
def check_0e2a86c0d302_53 : Rule := ⟨.may, some "各代表团审议议案和有关报告时", some "代表", "向有关国家机关提出询问"⟩
theorem rule_0e2a86c0d302_53 (x : Request) :
    basis check_0e2a86c0d302_53 x = .allowed ↔ established check_0e2a86c0d302_53 x :=
  basis_iff check_0e2a86c0d302_53 x
example : tests check_0e2a86c0d302_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第九条（节选）　企业有权拒绝行政机关没有明确法律、法规、规章依据的检查。
主体权利行使
-/
def check_375bd5577111_9 : Rule := ⟨.right, none, some "企业", "拒绝行政机关没有明确法律、法规、规章依据的检查"⟩
theorem rule_375bd5577111_9 (x : Request) :
    basis check_375bd5577111_9 x = .entitled ↔ established check_375bd5577111_9 x :=
  basis_iff check_375bd5577111_9 x
example : tests check_375bd5577111_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十条（节选）　出口产品受到国外反倾销、反补贴或者保障措施调查并被提起诉讼的，企业有权请求相关行政机关和行业协会组织协调应诉工作。
条件权利行使
-/
def check_375bd5577111_10 : Rule := ⟨.right, some "出口产品受到国外反倾销、反补贴或者保障措施调查并被提起诉讼的", some "企业", "请求相关行政机关和行业协会组织协调应诉工作"⟩
theorem rule_375bd5577111_10 (x : Request) :
    basis check_375bd5577111_10 x = .entitled ↔ established check_375bd5577111_10 x :=
  basis_iff check_375bd5577111_10 x
example : tests check_375bd5577111_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十八条（节选）　任何组织和个人有权举报、投诉侵害企业合法权益的行为。
主体权利行使
-/
def check_375bd5577111_18 : Rule := ⟨.right, none, some "任何组织和个人", "举报、投诉侵害企业合法权益的行为"⟩
theorem rule_375bd5577111_18 (x : Request) :
    basis check_375bd5577111_18 x = .entitled ↔ established check_375bd5577111_18 x :=
  basis_iff check_375bd5577111_18 x
example : tests check_375bd5577111_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十七条（节选）　企业可以决定并通过本企业工会给予职工代表适当的津贴。
主体许可行为
-/
def check_eae9ad3893a9_17 : Rule := ⟨.may, none, some "企业", "决定并通过本企业工会给予职工代表适当的津贴"⟩
theorem rule_eae9ad3893a9_17 (x : Request) :
    basis check_eae9ad3893a9_17 x = .allowed ↔ established check_eae9ad3893a9_17 x :=
  basis_iff check_eae9ad3893a9_17 x
example : tests check_eae9ad3893a9_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第二十三条（节选）　企业可以以金融机构保函、工程担保公司保函和工程保证保险替代现金缴纳涉企保证金。
主体许可行为
-/
def check_1d01b2bea735_23 : Rule := ⟨.may, none, some "企业", "以金融机构保函、工程担保公司保函和工程保证保险替代现金缴纳涉企保证金"⟩
theorem rule_1d01b2bea735_23 (x : Request) :
    basis check_1d01b2bea735_23 x = .allowed ↔ established check_1d01b2bea735_23 x :=
  basis_iff check_1d01b2bea735_23 x
example : tests check_1d01b2bea735_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
原文节选
第十一条（节选）　县级以上人民政府可以根据实际情况安排中小企业信贷风险补偿资金和纾困资金。
主体许可行为
-/
def check_a42e4ce8b814_11 : Rule := ⟨.may, none, some "县级以上人民政府", "根据实际情况安排中小企业信贷风险补偿资金和纾困资金"⟩
theorem rule_a42e4ce8b814_11 (x : Request) :
    basis check_a42e4ce8b814_11 x = .allowed ↔ established check_a42e4ce8b814_11 x :=
  basis_iff check_a42e4ce8b814_11 x
example : tests check_a42e4ce8b814_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十一条（节选）　研究开发机构、高等院校的科技成果通过科技中介服务机构转移给企业的，县级以上人民政府可以按照交易额的一定比例奖励科技中介服务机构。
条件许可行为
-/
def check_fdba6997c789_21 : Rule := ⟨.may, some "研究开发机构、高等院校的科技成果通过科技中介服务机构转移给企业的", some "县级以上人民政府", "按照交易额的一定比例奖励科技中介服务机构"⟩
theorem rule_fdba6997c789_21 (x : Request) :
    basis check_fdba6997c789_21 x = .allowed ↔ established check_fdba6997c789_21 x :=
  basis_iff check_fdba6997c789_21 x
example : tests check_fdba6997c789_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第三十一条（节选）　科技成果研发单位可以自主规定或者与研发团队、科技人员约定科技成果转化奖励和报酬的方式、数额和时限。
主体许可行为
-/
def check_fdba6997c789_31 : Rule := ⟨.may, none, some "科技成果研发单位", "自主规定或者与研发团队、科技人员约定科技成果转化奖励和报酬的方式、数额和时限"⟩
theorem rule_fdba6997c789_31 (x : Request) :
    basis check_fdba6997c789_31 x = .allowed ↔ established check_fdba6997c789_31 x :=
  basis_iff check_fdba6997c789_31 x
example : tests check_fdba6997c789_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十六条（节选）　禁牧区内的畜牧从业人员可以优先聘用为森林、草原管护人员。
主体许可行为
-/
def check_a060a236c9e1_36 : Rule := ⟨.may, none, some "禁牧区内的畜牧从业人员", "优先聘用为森林、草原管护人员"⟩
theorem rule_a060a236c9e1_36 (x : Request) :
    basis check_a060a236c9e1_36 x = .allowed ↔ established check_a060a236c9e1_36 x :=
  basis_iff check_a060a236c9e1_36 x
example : tests check_a060a236c9e1_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第二十条（节选）　公民、法人和其他组织有权要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息。
主体权利行使
-/
def check_5116096802ad_20 : Rule := ⟨.right, none, some "公民、法人和其他组织", "要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息"⟩
theorem rule_5116096802ad_20 (x : Request) :
    basis check_5116096802ad_20 x = .entitled ↔ established check_5116096802ad_20 x :=
  basis_iff check_5116096802ad_20 x
example : tests check_5116096802ad_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十七条（节选）　县级以上人民政府有关部门可以通过购买服务等方式引入社会力量参与公共图书馆（室）运营、服务等活动。
主体许可行为
-/
def check_64d1420e8d2b_27 : Rule := ⟨.may, none, some "县级以上人民政府有关部门", "通过购买服务等方式引入社会力量参与公共图书馆（室）运营、服务等活动"⟩
theorem rule_64d1420e8d2b_27 (x : Request) :
    basis check_64d1420e8d2b_27 x = .allowed ↔ established check_64d1420e8d2b_27 x :=
  basis_iff check_64d1420e8d2b_27 x
example : tests check_64d1420e8d2b_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门可以采取政府购买服务、项目补贴、奖励等方式给予支持。
主体许可行为
-/
def check_e37694a748cb_29 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", "采取政府购买服务、项目补贴、奖励等方式给予支持"⟩
theorem rule_e37694a748cb_29 (x : Request) :
    basis check_e37694a748cb_29 x = .allowed ↔ established check_e37694a748cb_29 x :=
  basis_iff check_e37694a748cb_29 x
example : tests check_e37694a748cb_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第五十三条（节选）　乡（镇）人民政府可以聘请技术人员和村民代表参与村道建设质量的监督。
主体许可行为
-/
def check_42190a381f1e_53 : Rule := ⟨.may, none, some "乡（镇）人民政府", "聘请技术人员和村民代表参与村道建设质量的监督"⟩
theorem rule_42190a381f1e_53 (x : Request) :
    basis check_42190a381f1e_53 x = .allowed ↔ established check_42190a381f1e_53 x :=
  basis_iff check_42190a381f1e_53 x
example : tests check_42190a381f1e_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第六条（节选）　农民工认为其合法权益受到侵害时，有权向政府有关部门投诉或者依法向人民法院起诉。
条件权利行使
-/
def check_18d161dd8ce5_6 : Rule := ⟨.right, some "农民工认为其合法权益受到侵害时", none, "向政府有关部门投诉或者依法向人民法院起诉"⟩
theorem rule_18d161dd8ce5_6 (x : Request) :
    basis check_18d161dd8ce5_6 x = .entitled ↔ established check_18d161dd8ce5_6 x :=
  basis_iff check_18d161dd8ce5_6 x
example : tests check_18d161dd8ce5_6 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第十四条（节选）　科研项目承担单位可以按照国家和省的规定自主决定科研项目经费的管理与使用。
主体许可行为
-/
def check_2a89dd8dc4c4_14 : Rule := ⟨.may, none, some "科研项目承担单位", "按照国家和省的规定自主决定科研项目经费的管理与使用"⟩
theorem rule_2a89dd8dc4c4_14 (x : Request) :
    basis check_2a89dd8dc4c4_14 x = .allowed ↔ established check_2a89dd8dc4c4_14 x :=
  basis_iff check_2a89dd8dc4c4_14 x
example : tests check_2a89dd8dc4c4_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第三十六条（节选）　县级以上人民政府可以在引进人才聚集的地区建设人才公寓、人才周转房。
主体许可行为
-/
def check_2a89dd8dc4c4_36 : Rule := ⟨.may, none, some "县级以上人民政府", "在引进人才聚集的地区建设人才公寓、人才周转房"⟩
theorem rule_2a89dd8dc4c4_36 (x : Request) :
    basis check_2a89dd8dc4c4_36 x = .allowed ↔ established check_2a89dd8dc4c4_36 x :=
  basis_iff check_2a89dd8dc4c4_36 x
example : tests check_2a89dd8dc4c4_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第四十三条（节选）　保险机构可以根据科技成果转化与产业化需要开发科技保险、专利保险等保险品种。
主体许可行为
-/
def check_2a89dd8dc4c4_43 : Rule := ⟨.may, none, some "保险机构", "根据科技成果转化与产业化需要开发科技保险、专利保险等保险品种"⟩
theorem rule_2a89dd8dc4c4_43 (x : Request) :
    basis check_2a89dd8dc4c4_43 x = .allowed ↔ established check_2a89dd8dc4c4_43 x :=
  basis_iff check_2a89dd8dc4c4_43 x
example : tests check_2a89dd8dc4c4_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第十六条（节选）　单位和个人可以向建筑物、构筑物所在地城乡建设规划主管部门提出确定历史建筑的建议。
主体许可行为
-/
def check_19d203796cb7_16 : Rule := ⟨.may, none, some "单位和个人", "向建筑物、构筑物所在地城乡建设规划主管部门提出确定历史建筑的建议"⟩
theorem rule_19d203796cb7_16 (x : Request) :
    basis check_19d203796cb7_16 x = .allowed ↔ established check_19d203796cb7_16 x :=
  basis_iff check_19d203796cb7_16 x
example : tests check_19d203796cb7_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第四十九条（节选）　任何单位和个人有权向各级人民政府和有关部门举报破坏历史文化名城、名镇、名村、街区和历史建筑的行为。
主体权利行使
-/
def check_19d203796cb7_49 : Rule := ⟨.right, none, some "任何单位和个人", "向各级人民政府和有关部门举报破坏历史文化名城、名镇、名村、街区和历史建筑的行为"⟩
theorem rule_19d203796cb7_49 (x : Request) :
    basis check_19d203796cb7_49 x = .entitled ↔ established check_19d203796cb7_49 x :=
  basis_iff check_19d203796cb7_49 x
example : tests check_19d203796cb7_49 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第十二条（节选）　企业可以利用职工培训等形式开展哲学社会科学普及活动。
主体许可行为
-/
def check_2ea40d7bdc68_12 : Rule := ⟨.may, none, some "企业", "利用职工培训等形式开展哲学社会科学普及活动"⟩
theorem rule_2ea40d7bdc68_12 (x : Request) :
    basis check_2ea40d7bdc68_12 x = .allowed ↔ established check_2ea40d7bdc68_12 x :=
  basis_iff check_2ea40d7bdc68_12 x
example : tests check_2ea40d7bdc68_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第二十八条（节选）　协商不成的，可以委托具有相应资质的评估机构通过评估确定。
条件许可行为
-/
def check_26b4a3b2de48_28 : Rule := ⟨.may, some "协商不成的", none, "委托具有相应资质的评估机构通过评估确定"⟩
theorem rule_26b4a3b2de48_28 (x : Request) :
    basis check_26b4a3b2de48_28 x = .allowed ↔ established check_26b4a3b2de48_28 x :=
  basis_iff check_26b4a3b2de48_28 x
example : tests check_26b4a3b2de48_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十三条（节选）　设区的市、县（市、区）人民政府可以根据当地实际规定对被征收人的奖励办法。
主体许可行为
-/
def check_26b4a3b2de48_33 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", "根据当地实际规定对被征收人的奖励办法"⟩
theorem rule_26b4a3b2de48_33 (x : Request) :
    basis check_26b4a3b2de48_33 x = .allowed ↔ established check_26b4a3b2de48_33 x :=
  basis_iff check_26b4a3b2de48_33 x
example : tests check_26b4a3b2de48_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十六条（节选）　代表可以对法规草案的有关问题进行调查研究。
主体许可行为
-/
def check_5801dd930fe3_26 : Rule := ⟨.may, none, some "代表", "对法规草案的有关问题进行调查研究"⟩
theorem rule_5801dd930fe3_26 (x : Request) :
    basis check_5801dd930fe3_26 x = .allowed ↔ established check_5801dd930fe3_26 x :=
  basis_iff check_5801dd930fe3_26 x
example : tests check_5801dd930fe3_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十六条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改后再向常务委员会提出。
条件许可行为
-/
def check_5801dd930fe3_36 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向常务委员会提出"⟩
theorem rule_5801dd930fe3_36 (x : Request) :
    basis check_5801dd930fe3_36 x = .allowed ↔ established check_5801dd930fe3_36 x :=
  basis_iff check_5801dd930fe3_36 x
example : tests check_5801dd930fe3_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十一条（节选）　省人民代表大会有关的专门委员会、常务委员会工作机构可以适时组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_5801dd930fe3_61 : Rule := ⟨.may, none, some "省人民代表大会有关的专门委员会、常务委员会工作机构", "适时组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_5801dd930fe3_61 (x : Request) :
    basis check_5801dd930fe3_61 x = .allowed ↔ established check_5801dd930fe3_61 x :=
  basis_iff check_5801dd930fe3_61 x
example : tests check_5801dd930fe3_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第十九条（节选）　情况紧急时，可以强行组织避灾疏散。
条件许可行为
-/
def check_97375abc40cf_19 : Rule := ⟨.may, some "情况紧急时", none, "强行组织避灾疏散"⟩
theorem rule_97375abc40cf_19 (x : Request) :
    basis check_97375abc40cf_19 x = .allowed ↔ established check_97375abc40cf_19 x :=
  basis_iff check_97375abc40cf_19 x
example : tests check_97375abc40cf_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第五十条（节选）　需要对城乡垃圾处理数量、质量和环境影响情况进行检测、监测的，可以依法委托有能力的机构进行。
条件许可行为
-/
def check_87fdbc05e6f0_50 : Rule := ⟨.may, some "需要对城乡垃圾处理数量、质量和环境影响情况进行检测、监测的", none, "依法委托有能力的机构进行"⟩
theorem rule_87fdbc05e6f0_50 (x : Request) :
    basis check_87fdbc05e6f0_50 x = .allowed ↔ established check_87fdbc05e6f0_50 x :=
  basis_iff check_87fdbc05e6f0_50 x
example : tests check_87fdbc05e6f0_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十五条（节选）　参保人已达到规定领取待遇年龄的，可以按月领取补充养老保险政府补贴待遇。
条件许可行为
-/
def check_215eb8c8f34a_15 : Rule := ⟨.may, some "参保人已达到规定领取待遇年龄的", none, "按月领取补充养老保险政府补贴待遇"⟩
theorem rule_215eb8c8f34a_15 (x : Request) :
    basis check_215eb8c8f34a_15 x = .allowed ↔ established check_215eb8c8f34a_15 x :=
  basis_iff check_215eb8c8f34a_15 x
example : tests check_215eb8c8f34a_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第二十五条（节选）　城乡环境综合治理主管部门可以委托相关单位代收生活垃圾处理费。
主体许可行为
-/
def check_6a364033d690_25 : Rule := ⟨.may, none, some "城乡环境综合治理主管部门", "委托相关单位代收生活垃圾处理费"⟩
theorem rule_6a364033d690_25 (x : Request) :
    basis check_6a364033d690_25 x = .allowed ↔ established check_6a364033d690_25 x :=
  basis_iff check_6a364033d690_25 x
example : tests check_6a364033d690_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第二十三条（节选）　外来投资者认为国家机关及其工作人员实施的行政行为损害其合法权益的，可以通过投诉、举报受理机制协调解决。
条件许可行为
-/
def check_830139da6ce9_23 : Rule := ⟨.may, some "外来投资者认为国家机关及其工作人员实施的行政行为损害其合法权益的", none, "通过投诉、举报受理机制协调解决"⟩
theorem rule_830139da6ce9_23 (x : Request) :
    basis check_830139da6ce9_23 x = .allowed ↔ established check_830139da6ce9_23 x :=
  basis_iff check_830139da6ce9_23 x
example : tests check_830139da6ce9_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第十条（节选）　省人民政府可以制定严于国家标准的地方大气环境质量标准和大气污染物排放标准；
主体许可行为
-/
def check_224eedd27f0b_10 : Rule := ⟨.may, none, some "省人民政府", "制定严于国家标准的地方大气环境质量标准和大气污染物排放标准"⟩
theorem rule_224eedd27f0b_10 (x : Request) :
    basis check_224eedd27f0b_10 x = .allowed ↔ established check_224eedd27f0b_10 x :=
  basis_iff check_224eedd27f0b_10 x
example : tests check_224eedd27f0b_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第九条（节选）　不同选区或者选举单位选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_7c3410b654ad_9 : Rule := ⟨.may, none, some "不同选区或者选举单位选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_7c3410b654ad_9 (x : Request) :
    basis check_7c3410b654ad_9 x = .allowed ↔ established check_7c3410b654ad_9 x :=
  basis_iff check_7c3410b654ad_9 x
example : tests check_7c3410b654ad_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十七条（节选）　本省各级人民代表大会会议期间，代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_7c3410b654ad_17 : Rule := ⟨.right, some "本省各级人民代表大会会议期间", some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_7c3410b654ad_17 (x : Request) :
    basis check_7c3410b654ad_17 x = .entitled ↔ established check_7c3410b654ad_17 x :=
  basis_iff check_7c3410b654ad_17 x
example : tests check_7c3410b654ad_17 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十八条（节选）　本省各级人民代表大会闭会期间，代表有权向本级人民代表大会常务委员会或者乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_7c3410b654ad_18 : Rule := ⟨.right, some "本省各级人民代表大会闭会期间", some "代表", "向本级人民代表大会常务委员会或者乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_7c3410b654ad_18 (x : Request) :
    basis check_7c3410b654ad_18 x = .entitled ↔ established check_7c3410b654ad_18 x :=
  basis_iff check_7c3410b654ad_18 x
example : tests check_7c3410b654ad_18 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十二条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_7c3410b654ad_22 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_7c3410b654ad_22 (x : Request) :
    basis check_7c3410b654ad_22 x = .allowed ↔ established check_7c3410b654ad_22 x :=
  basis_iff check_7c3410b654ad_22 x
example : tests check_7c3410b654ad_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十六条（节选）　县级以上的各级人民代表大会常务委员会可以组织代表跨原选举单位的行政区域进行视察、专题调研等活动。
主体许可行为
-/
def check_7c3410b654ad_26 : Rule := ⟨.may, none, some "县级以上的各级人民代表大会常务委员会", "组织代表跨原选举单位的行政区域进行视察、专题调研等活动"⟩
theorem rule_7c3410b654ad_26 (x : Request) :
    basis check_7c3410b654ad_26 x = .allowed ↔ established check_7c3410b654ad_26 x :=
  basis_iff check_7c3410b654ad_26 x
example : tests check_7c3410b654ad_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第十五条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议；
主体权利行使
-/
def check_fac3b17b4d69_15 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_fac3b17b4d69_15 (x : Request) :
    basis check_fac3b17b4d69_15 x = .entitled ↔ established check_fac3b17b4d69_15 x :=
  basis_iff check_fac3b17b4d69_15 x
example : tests check_fac3b17b4d69_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第三十七条（节选）　女职工在孕期、哺乳期不适应原工作岗位的，可以与用人单位协商调整工作岗位或者改善相应工作条件、减轻工作量。
条件许可行为
-/
def check_fac3b17b4d69_37 : Rule := ⟨.may, some "女职工在孕期、哺乳期不适应原工作岗位的", none, "与用人单位协商调整工作岗位或者改善相应工作条件、减轻工作量"⟩
theorem rule_fac3b17b4d69_37 (x : Request) :
    basis check_fac3b17b4d69_37 x = .allowed ↔ established check_fac3b17b4d69_37 x :=
  basis_iff check_fac3b17b4d69_37 x
example : tests check_fac3b17b4d69_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_06e6f8ea9e51_45 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_06e6f8ea9e51_45 (x : Request) :
    basis check_06e6f8ea9e51_45 x = .allowed ↔ established check_06e6f8ea9e51_45 x :=
  basis_iff check_06e6f8ea9e51_45 x
example : tests check_06e6f8ea9e51_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第八条（节选）　举办民办学校可以采取独资、合资、合作等形式。
主体许可行为
-/
def check_047247a013ef_8 : Rule := ⟨.may, none, some "举办民办学校", "采取独资、合资、合作等形式"⟩
theorem rule_047247a013ef_8 (x : Request) :
    basis check_047247a013ef_8 x = .allowed ↔ established check_047247a013ef_8 x :=
  basis_iff check_047247a013ef_8 x
example : tests check_047247a013ef_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十八条（节选）　县级以上人民政府可以依法将公办学校闲置的教育教学设施设备等国有资产优先出租、转让给民办学校。
主体许可行为
-/
def check_047247a013ef_28 : Rule := ⟨.may, none, some "县级以上人民政府", "依法将公办学校闲置的教育教学设施设备等国有资产优先出租、转让给民办学校"⟩
theorem rule_047247a013ef_28 (x : Request) :
    basis check_047247a013ef_28 x = .allowed ↔ established check_047247a013ef_28 x :=
  basis_iff check_047247a013ef_28 x
example : tests check_047247a013ef_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十八条（节选）　利用新开发的荒水、低洼地、盐碱地、荒滩地从事养殖业的，渔业行政主管部门可以减免征收渔业资源增殖保护费。
条件许可行为
-/
def check_5926530a6f55_18 : Rule := ⟨.may, some "利用新开发的荒水、低洼地、盐碱地、荒滩地从事养殖业的", some "渔业行政主管部门", "减免征收渔业资源增殖保护费"⟩
theorem rule_5926530a6f55_18 (x : Request) :
    basis check_5926530a6f55_18 x = .allowed ↔ established check_5926530a6f55_18 x :=
  basis_iff check_5926530a6f55_18 x
example : tests check_5926530a6f55_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十八条（节选）　调解不成的，当事人可以向人民法院起诉。
条件许可行为
-/
def check_5926530a6f55_28 : Rule := ⟨.may, some "调解不成的", some "当事人", "向人民法院起诉"⟩
theorem rule_5926530a6f55_28 (x : Request) :
    basis check_5926530a6f55_28 x = .allowed ↔ established check_5926530a6f55_28 x :=
  basis_iff check_5926530a6f55_28 x
example : tests check_5926530a6f55_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二十二条（节选）　捐赠财产用于科普事业或者投资建设公益性科普场馆、设施的，可以依法享受土地、建设或者税收等方面的优惠。
条件许可行为
-/
def check_af2c12cd3728_22 : Rule := ⟨.may, some "捐赠财产用于科普事业或者投资建设公益性科普场馆、设施的", none, "依法享受土地、建设或者税收等方面的优惠"⟩
theorem rule_af2c12cd3728_22 (x : Request) :
    basis check_af2c12cd3728_22 x = .allowed ↔ established check_af2c12cd3728_22 x :=
  basis_iff check_af2c12cd3728_22 x
example : tests check_af2c12cd3728_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第十条（节选）　不许可的，有权命令解散。
条件权利行使
-/
def check_0e4272cdcfeb_10 : Rule := ⟨.right, some "不许可的", none, "命令解散"⟩
theorem rule_0e4272cdcfeb_10 (x : Request) :
    basis check_0e4272cdcfeb_10 x = .entitled ↔ established check_0e4272cdcfeb_10 x :=
  basis_iff check_0e4272cdcfeb_10 x
example : tests check_0e4272cdcfeb_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十二条（节选）　县级以上人民政府及其有关部门可以向符合条件的企业事业单位、社会组织购买家庭教育公共服务。
主体许可行为
-/
def check_0ca0daf1bf8e_22 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", "向符合条件的企业事业单位、社会组织购买家庭教育公共服务"⟩
theorem rule_0ca0daf1bf8e_22 (x : Request) :
    basis check_0ca0daf1bf8e_22 x = .allowed ↔ established check_0ca0daf1bf8e_22 x :=
  basis_iff check_0ca0daf1bf8e_22 x
example : tests check_0ca0daf1bf8e_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第十一条（节选）　监护人实施家庭暴力严重侵害被监护人合法权益的,有关个人或者组织可以依法向人民法院申请撤销监护人资格。
主体许可行为
-/
def check_81c2dab4fc19_11 : Rule := ⟨.may, none, some "监护人实施家庭暴力严重侵害被监护人合法权益的,有关个人或者组织", "依法向人民法院申请撤销监护人资格"⟩
theorem rule_81c2dab4fc19_11 (x : Request) :
    basis check_81c2dab4fc19_11 x = .allowed ↔ established check_81c2dab4fc19_11 x :=
  basis_iff check_81c2dab4fc19_11 x
example : tests check_81c2dab4fc19_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第十六条（节选）　省人民政府可以根据就业状况适时调整就业困难人员范围。
主体许可行为
-/
def check_6a0607183667_16 : Rule := ⟨.may, none, some "省人民政府", "根据就业状况适时调整就业困难人员范围"⟩
theorem rule_6a0607183667_16 (x : Request) :
    basis check_6a0607183667_16 x = .allowed ↔ established check_6a0607183667_16 x :=
  basis_iff check_6a0607183667_16 x
example : tests check_6a0607183667_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第二十三条（节选）　职业中介机构为劳动者提供公益性就业服务的，可以按照有关规定享受职业介绍补贴。
条件许可行为
-/
def check_6a0607183667_23 : Rule := ⟨.may, some "职业中介机构为劳动者提供公益性就业服务的", none, "按照有关规定享受职业介绍补贴"⟩
theorem rule_6a0607183667_23 (x : Request) :
    basis check_6a0607183667_23 x = .allowed ↔ established check_6a0607183667_23 x :=
  basis_iff check_6a0607183667_23 x
example : tests check_6a0607183667_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十八条（节选）　省人民政府可以委托省发展和改革行政主管部门会同有关部门组建全省综合性评标专家库。
主体许可行为
-/
def check_18b91f7b3923_18 : Rule := ⟨.may, none, some "省人民政府", "委托省发展和改革行政主管部门会同有关部门组建全省综合性评标专家库"⟩
theorem rule_18b91f7b3923_18 (x : Request) :
    basis check_18b91f7b3923_18 x = .allowed ↔ established check_18b91f7b3923_18 x :=
  basis_iff check_18b91f7b3923_18 x
example : tests check_18b91f7b3923_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第九条（节选）　对符合国土空间规划、风景名胜区规划等相关规划的，农村集体经济组织可以依法使用建设用地自办或者以建设用地使用权入股、联营等方式发展康养产业。
条件许可行为
-/
def check_d7c93ab30446_9 : Rule := ⟨.may, some "对符合国土空间规划、风景名胜区规划等相关规划的", some "农村集体经济组织", "依法使用建设用地自办或者以建设用地使用权入股、联营等方式发展康养产业"⟩
theorem rule_d7c93ab30446_9 (x : Request) :
    basis check_d7c93ab30446_9 x = .allowed ↔ established check_d7c93ab30446_9 x :=
  basis_iff check_d7c93ab30446_9 x
example : tests check_d7c93ab30446_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十二条（节选）　应征公民为普通高等学校的全日制在校生、应届毕业生的，可以在入学前户籍所在地或者学校所在地应征。
条件许可行为
-/
def check_a825328a09d5_12 : Rule := ⟨.may, some "应征公民为普通高等学校的全日制在校生、应届毕业生的", none, "在入学前户籍所在地或者学校所在地应征"⟩
theorem rule_a825328a09d5_12 (x : Request) :
    basis check_a825328a09d5_12 x = .allowed ↔ established check_a825328a09d5_12 x :=
  basis_iff check_a825328a09d5_12 x
example : tests check_a825328a09d5_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十九条（节选）　普通高等学校、技师学院、高级技工学校可以制定优待措施鼓励学生应征入伍。
主体许可行为
-/
def check_a825328a09d5_29 : Rule := ⟨.may, none, some "普通高等学校、技师学院、高级技工学校", "制定优待措施鼓励学生应征入伍"⟩
theorem rule_a825328a09d5_29 (x : Request) :
    basis check_a825328a09d5_29 x = .allowed ↔ established check_a825328a09d5_29 x :=
  basis_iff check_a825328a09d5_29 x
example : tests check_a825328a09d5_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二十九条（节选）　律师对司法行政部门给予的行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_772230c88c82_29 : Rule := ⟨.may, some "律师对司法行政部门给予的行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_772230c88c82_29 (x : Request) :
    basis check_772230c88c82_29 x = .allowed ↔ established check_772230c88c82_29 x :=
  basis_iff check_772230c88c82_29 x
example : tests check_772230c88c82_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第三十条（节选）　律师事务所赔偿后，可以向有故意或者重大过失行为的律师追偿。
条件许可行为
-/
def check_772230c88c82_30 : Rule := ⟨.may, some "律师事务所赔偿后", none, "向有故意或者重大过失行为的律师追偿"⟩
theorem rule_772230c88c82_30 (x : Request) :
    basis check_772230c88c82_30 x = .allowed ↔ established check_772230c88c82_30 x :=
  basis_iff check_772230c88c82_30 x
example : tests check_772230c88c82_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第十三条（节选）　精神文明建设指导机构、县级以上人民政府民政部门可以指导志愿服务组织依法成立行业组织。
主体许可行为
-/
def check_ff656b7e3f30_13 : Rule := ⟨.may, none, some "精神文明建设指导机构、县级以上人民政府民政部门", "指导志愿服务组织依法成立行业组织"⟩
theorem rule_ff656b7e3f30_13 (x : Request) :
    basis check_ff656b7e3f30_13 x = .allowed ↔ established check_ff656b7e3f30_13 x :=
  basis_iff check_ff656b7e3f30_13 x
example : tests check_ff656b7e3f30_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第十六条（节选）　慈善组织开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善活动需要慈善服务设施用地的，可以依法申请国有划拨土地或者农村集体建设用地。
条件许可行为
-/
def check_62dfd32adbe0_16 : Rule := ⟨.may, some "慈善组织开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善活动需要慈善服务设施用地的", none, "依法申请国有划拨土地或者农村集体建设用地"⟩
theorem rule_62dfd32adbe0_16 (x : Request) :
    basis check_62dfd32adbe0_16 x = .allowed ↔ established check_62dfd32adbe0_16 x :=
  basis_iff check_62dfd32adbe0_16 x
example : tests check_62dfd32adbe0_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二十九条（节选）　旅游经营者可以依法成立或者加入旅游行业协会。
主体许可行为
-/
def check_d1eefdaebe9d_29 : Rule := ⟨.may, none, some "旅游经营者", "依法成立或者加入旅游行业协会"⟩
theorem rule_d1eefdaebe9d_29 (x : Request) :
    basis check_d1eefdaebe9d_29 x = .allowed ↔ established check_d1eefdaebe9d_29 x :=
  basis_iff check_d1eefdaebe9d_29 x
example : tests check_d1eefdaebe9d_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第二十九条（节选）　公民、法人或者其他组织对检测结果有异议的，可以向环境保护主管部门投诉。
条件许可行为
-/
def check_86d81edf253f_29 : Rule := ⟨.may, some "公民、法人或者其他组织对检测结果有异议的", none, "向环境保护主管部门投诉"⟩
theorem rule_86d81edf253f_29 (x : Request) :
    basis check_86d81edf253f_29 x = .allowed ↔ established check_86d81edf253f_29 x :=
  basis_iff check_86d81edf253f_29 x
example : tests check_86d81edf253f_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十八条（节选）　采取不确定候选人的选举方式选举的，村民选举委员会可以组织选民竞选。
条件许可行为
-/
def check_f0dd1ae32a6b_28 : Rule := ⟨.may, some "采取不确定候选人的选举方式选举的", some "村民选举委员会", "组织选民竞选"⟩
theorem rule_f0dd1ae32a6b_28 (x : Request) :
    basis check_f0dd1ae32a6b_28 x = .allowed ↔ established check_f0dd1ae32a6b_28 x :=
  basis_iff check_f0dd1ae32a6b_28 x
example : tests check_f0dd1ae32a6b_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第十八条（节选）　林业和草原主管部门可以委托林木种子质量检验机构对林木种子质量进行检验。
主体许可行为
-/
def check_a376b6d26471_18 : Rule := ⟨.may, none, some "林业和草原主管部门", "委托林木种子质量检验机构对林木种子质量进行检验"⟩
theorem rule_a376b6d26471_18 (x : Request) :
    basis check_a376b6d26471_18 x = .allowed ↔ established check_a376b6d26471_18 x :=
  basis_iff check_a376b6d26471_18 x
example : tests check_a376b6d26471_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第十五条（节选）　行业协会等社会团体可以协调相关市场主体共同制定团体标准。
主体许可行为
-/
def check_53ed42c2849c_15 : Rule := ⟨.may, none, some "行业协会等社会团体", "协调相关市场主体共同制定团体标准"⟩
theorem rule_53ed42c2849c_15 (x : Request) :
    basis check_53ed42c2849c_15 x = .allowed ↔ established check_53ed42c2849c_15 x :=
  basis_iff check_53ed42c2849c_15 x
example : tests check_53ed42c2849c_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第三十三条（节选）　法律援助机构可以招募或者委托高等学校、科研机构等事业单位、社会组织招募符合条件的法律援助志愿者。
主体许可行为
-/
def check_5b0efa5aada2_33 : Rule := ⟨.may, none, some "法律援助机构", "招募或者委托高等学校、科研机构等事业单位、社会组织招募符合条件的法律援助志愿者"⟩
theorem rule_5b0efa5aada2_33 (x : Request) :
    basis check_5b0efa5aada2_33 x = .allowed ↔ established check_5b0efa5aada2_33 x :=
  basis_iff check_5b0efa5aada2_33 x
example : tests check_5b0efa5aada2_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第三十九条（节选）　未达成一致的，有关行政部门或者消费者协会可以委托或者指定具备资质的检测、鉴定机构。
条件许可行为
-/
def check_1e40c6ff9d63_39 : Rule := ⟨.may, some "未达成一致的", some "有关行政部门或者消费者协会", "委托或者指定具备资质的检测、鉴定机构"⟩
theorem rule_1e40c6ff9d63_39 (x : Request) :
    basis check_1e40c6ff9d63_39 x = .allowed ↔ established check_1e40c6ff9d63_39 x :=
  basis_iff check_1e40c6ff9d63_39 x
example : tests check_1e40c6ff9d63_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第十六条（节选）　申请事项涉及专业领域的，设区的市国家安全机关可以组织检测、鉴定和专家评审。
条件许可行为
-/
def check_7d93b769f2d4_16 : Rule := ⟨.may, some "申请事项涉及专业领域的", some "设区的市国家安全机关", "组织检测、鉴定和专家评审"⟩
theorem rule_7d93b769f2d4_16 (x : Request) :
    basis check_7d93b769f2d4_16 x = .allowed ↔ established check_7d93b769f2d4_16 x :=
  basis_iff check_7d93b769f2d4_16 x
example : tests check_7d93b769f2d4_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第八条（节选）　对在风景名胜区和人口流动量大的车站、机场等交通枢纽开设清真饭店的，县级以上人民政府可以优先给予扶持。
条件许可行为
-/
def check_81b35950058a_8 : Rule := ⟨.may, some "对在风景名胜区和人口流动量大的车站、机场等交通枢纽开设清真饭店的", some "县级以上人民政府", "优先给予扶持"⟩
theorem rule_81b35950058a_8 (x : Request) :
    basis check_81b35950058a_8 x = .allowed ↔ established check_81b35950058a_8 x :=
  basis_iff check_81b35950058a_8 x
example : tests check_81b35950058a_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第三十八条（节选）　物业服务企业可以按照有关规定享受相关优惠扶持政策。
主体许可行为
-/
def check_17b1f4937134_38 : Rule := ⟨.may, none, some "物业服务企业", "按照有关规定享受相关优惠扶持政策"⟩
theorem rule_17b1f4937134_38 (x : Request) :
    basis check_17b1f4937134_38 x = .allowed ↔ established check_17b1f4937134_38 x :=
  basis_iff check_17b1f4937134_38 x
example : tests check_17b1f4937134_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第四条（节选）　电力管理部门可以委托符合法定条件的组织实施监督管理。
主体许可行为
-/
def check_4992678c1e0e_4 : Rule := ⟨.may, none, some "电力管理部门", "委托符合法定条件的组织实施监督管理"⟩
theorem rule_4992678c1e0e_4 (x : Request) :
    basis check_4992678c1e0e_4 x = .allowed ↔ established check_4992678c1e0e_4 x :=
  basis_iff check_4992678c1e0e_4 x
example : tests check_4992678c1e0e_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第十二条（节选）　城市管理行政执法部门可以依法与居（村）民委员会、公共场所的经营单位或者管理单位签订共建共治协议。
主体许可行为
-/
def check_9e62fb888857_12 : Rule := ⟨.may, none, some "城市管理行政执法部门", "依法与居（村）民委员会、公共场所的经营单位或者管理单位签订共建共治协议"⟩
theorem rule_9e62fb888857_12 (x : Request) :
    basis check_9e62fb888857_12 x = .allowed ↔ established check_9e62fb888857_12 x :=
  basis_iff check_9e62fb888857_12 x
example : tests check_9e62fb888857_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第十九条（节选）　利用财政性资金设立的高等学校、科学技术研究开发机构可以建立职务科技成果资产单列管理制度。
主体许可行为
-/
def check_ffcac9ec235b_19 : Rule := ⟨.may, none, some "利用财政性资金设立的高等学校、科学技术研究开发机构", "建立职务科技成果资产单列管理制度"⟩
theorem rule_ffcac9ec235b_19 (x : Request) :
    basis check_ffcac9ec235b_19 x = .allowed ↔ established check_ffcac9ec235b_19 x :=
  basis_iff check_ffcac9ec235b_19 x
example : tests check_ffcac9ec235b_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十一条（节选）　高等学校、研究开发机构和企业可以对科技创新成果显著的人才直接评聘专业技术职务。
主体许可行为
-/
def check_e0be0ffad8fe_11 : Rule := ⟨.may, none, some "高等学校、研究开发机构和企业", "对科技创新成果显著的人才直接评聘专业技术职务"⟩
theorem rule_e0be0ffad8fe_11 (x : Request) :
    basis check_e0be0ffad8fe_11 x = .allowed ↔ established check_e0be0ffad8fe_11 x :=
  basis_iff check_e0be0ffad8fe_11 x
example : tests check_e0be0ffad8fe_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第十八条（节选）　国土绿化工程施工企业、大户、技术人员可以依照农民专业合作社法成立扶贫造林专业合作社。
主体许可行为
-/
def check_9ec36233b1da_18 : Rule := ⟨.may, none, some "国土绿化工程施工企业、大户、技术人员", "依照农民专业合作社法成立扶贫造林专业合作社"⟩
theorem rule_9ec36233b1da_18 (x : Request) :
    basis check_9ec36233b1da_18 x = .allowed ↔ established check_9ec36233b1da_18 x :=
  basis_iff check_9ec36233b1da_18 x
example : tests check_9ec36233b1da_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十三条（节选）　任何单位和个人可以依法向县级以上人民政府统计机构和有关部门申请获取主动公开以外的统计资料。
主体许可行为
-/
def check_53e5fc70fc1e_23 : Rule := ⟨.may, none, some "任何单位和个人", "依法向县级以上人民政府统计机构和有关部门申请获取主动公开以外的统计资料"⟩
theorem rule_53e5fc70fc1e_23 (x : Request) :
    basis check_53e5fc70fc1e_23 x = .allowed ↔ established check_53e5fc70fc1e_23 x :=
  basis_iff check_53e5fc70fc1e_23 x
example : tests check_53e5fc70fc1e_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第十九条（节选）　一星级以上等级的绿色建筑在竣工验收后，建设单位可以申请认定绿色建筑标识。
条件许可行为
-/
def check_604cbc00275b_19 : Rule := ⟨.may, some "一星级以上等级的绿色建筑在竣工验收后", some "建设单位", "申请认定绿色建筑标识"⟩
theorem rule_604cbc00275b_19 (x : Request) :
    basis check_604cbc00275b_19 x = .allowed ↔ established check_604cbc00275b_19 x :=
  basis_iff check_604cbc00275b_19 x
example : tests check_604cbc00275b_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第十五条（节选）　农业灌溉用水暂不具备计量条件的，可以采用以电折水等间接方式进行计量。
条件许可行为
-/
def check_5aade6f0fe33_15 : Rule := ⟨.may, some "农业灌溉用水暂不具备计量条件的", none, "采用以电折水等间接方式进行计量"⟩
theorem rule_5aade6f0fe33_15 (x : Request) :
    basis check_5aade6f0fe33_15 x = .allowed ↔ established check_5aade6f0fe33_15 x :=
  basis_iff check_5aade6f0fe33_15 x
example : tests check_5aade6f0fe33_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第九条（节选）　县级以上人民政府其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_44f8e6b58630_9 : Rule := ⟨.may, none, some "县级以上人民政府其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_44f8e6b58630_9 (x : Request) :
    basis check_44f8e6b58630_9 x = .allowed ↔ established check_44f8e6b58630_9 x :=
  basis_iff check_44f8e6b58630_9 x
example : tests check_44f8e6b58630_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第十三条（节选）　公民、法人和其他组织认为某项非物质文化遗产符合列入非物质文化遗产代表性项目名录条件的，可以向项目所在地人民政府文化和旅游主管部门提出建议。
条件许可行为
-/
def check_44f8e6b58630_13 : Rule := ⟨.may, some "公民、法人和其他组织认为某项非物质文化遗产符合列入非物质文化遗产代表性项目名录条件的", none, "向项目所在地人民政府文化和旅游主管部门提出建议"⟩
theorem rule_44f8e6b58630_13 (x : Request) :
    basis check_44f8e6b58630_13 x = .allowed ↔ established check_44f8e6b58630_13 x :=
  basis_iff check_44f8e6b58630_13 x
example : tests check_44f8e6b58630_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第十五条（节选）　省、设区的市人民代表大会有关专门委员会、县（市、区）人民代表大会常务委员会召开初步审查会议时，可以选取部门预算草案、重点支出和重大投资项目计划开展专题审议。
条件许可行为
-/
def check_b4b156ea0d40_15 : Rule := ⟨.may, some "省、设区的市人民代表大会有关专门委员会、县（市、区）人民代表大会常务委员会召开初步审查会议时", none, "选取部门预算草案、重点支出和重大投资项目计划开展专题审议"⟩
theorem rule_b4b156ea0d40_15 (x : Request) :
    basis check_b4b156ea0d40_15 x = .allowed ↔ established check_b4b156ea0d40_15 x :=
  basis_iff check_b4b156ea0d40_15 x
example : tests check_b4b156ea0d40_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第二十三条（节选）　未成年人的父母或者其他监护人发现未成年人有不良行为的，可以向国家机关、学校、人民团体、居民委员会、村民委员会或者有关社会组织等寻求帮助；
条件许可行为
-/
def check_e2e5ce352c7f_23 : Rule := ⟨.may, some "未成年人的父母或者其他监护人发现未成年人有不良行为的", none, "向国家机关、学校、人民团体、居民委员会、村民委员会或者有关社会组织等寻求帮助"⟩
theorem rule_e2e5ce352c7f_23 (x : Request) :
    basis check_e2e5ce352c7f_23 x = .allowed ↔ established check_e2e5ce352c7f_23 x :=
  basis_iff check_e2e5ce352c7f_23 x
example : tests check_e2e5ce352c7f_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第二十四条（节选）　高速公路经营者发现拒交、逃交、少交车辆通行费的，有权要求其补交；
条件权利行使
-/
def check_bc3d1024eb4a_24 : Rule := ⟨.right, some "高速公路经营者发现拒交、逃交、少交车辆通行费的", none, "要求其补交"⟩
theorem rule_bc3d1024eb4a_24 (x : Request) :
    basis check_bc3d1024eb4a_24 x = .entitled ↔ established check_bc3d1024eb4a_24 x :=
  basis_iff check_bc3d1024eb4a_24 x
example : tests check_bc3d1024eb4a_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
