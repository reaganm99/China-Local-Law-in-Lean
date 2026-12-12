import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第六十四条（节选）　工业遗产等历史建筑在符合规划、正面清单以及结构、消防、环保等要求的前提下，实际使用用途与权属登记中土地用途不一致的，可以向规划和自然资源主管部门申请变更使用用途，
可选程序对象核对
-/
def check_dfbd274d6aa0_64 : Rule := ⟨"工业遗产等历史建筑在符合规划、正面清单以及结构、消防、环保等要求的前提下，实际使用用途与权属登记中土地用途不一致的，", .permission, none, "规划和自然资源主管部门", "申请", "变更使用用途"⟩
theorem rule_dfbd274d6aa0_64 (e : Evidence) (c : Claim) :
    review check_dfbd274d6aa0_64 e c = .matched ↔ matchesRule check_dfbd274d6aa0_64 e c :=
  matches_iff check_dfbd274d6aa0_64 e c
example : tests check_dfbd274d6aa0_64 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十一条（节选）　乡、民族乡、镇人民代表大会审议议案时，代表可以向本级人民政府提出询问，
可选程序对象核对
-/
def check_e99c62bae113_21 : Rule := ⟨"乡、民族乡、镇人民代表大会审议议案时，代表", .permission, none, "本级人民政府", "提出", "询问"⟩
theorem rule_e99c62bae113_21 (e : Evidence) (c : Claim) :
    review check_e99c62bae113_21 e c = .matched ↔ matchesRule check_e99c62bae113_21 e c :=
  matches_iff check_e99c62bae113_21 e c
example : tests check_e99c62bae113_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十六条（节选）　主任会议可以向常务委员会提出人事任免案、撤职案，
可选程序对象核对
-/
def check_69b9fa6a7fff_16 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "人事任免案、撤职案"⟩
theorem rule_69b9fa6a7fff_16 (e : Evidence) (c : Claim) :
    review check_69b9fa6a7fff_16 e c = .matched ↔ matchesRule check_69b9fa6a7fff_16 e c :=
  matches_iff check_69b9fa6a7fff_16 e c
example : tests check_69b9fa6a7fff_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十一条（节选）　大会秘书处应当向主席团报告代表出席会议情况和缺席原因。
义务接收对象核对
-/
def check_0c0e9e376f6f_21 : Rule := ⟨"大会秘书处", .obligation, none, "主席团", "报告", "代表出席会议情况和缺席原因"⟩
theorem rule_0c0e9e376f6f_21 (e : Evidence) (c : Claim) :
    review check_0c0e9e376f6f_21 e c = .matched ↔ matchesRule check_0c0e9e376f6f_21 e c :=
  matches_iff check_0c0e9e376f6f_21 e c
example : tests check_0c0e9e376f6f_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十九条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_0c0e9e376f6f_29 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_0c0e9e376f6f_29 (e : Evidence) (c : Claim) :
    review check_0c0e9e376f6f_29 e c = .matched ↔ matchesRule check_0c0e9e376f6f_29 e c :=
  matches_iff check_0c0e9e376f6f_29 e c
example : tests check_0c0e9e376f6f_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二十四条（节选）　因养犬干扰他人正常生活发生纠纷的，当事人可以向人民调解委员会申请调解，
可选程序对象核对
-/
def check_c6ae6edc5ea8_24 : Rule := ⟨"因养犬干扰他人正常生活发生纠纷的，当事人", .permission, none, "人民调解委员会", "申请", "调解"⟩
theorem rule_c6ae6edc5ea8_24 (e : Evidence) (c : Claim) :
    review check_c6ae6edc5ea8_24 e c = .matched ↔ matchesRule check_c6ae6edc5ea8_24 e c :=
  matches_iff check_c6ae6edc5ea8_24 e c
example : tests check_c6ae6edc5ea8_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十三条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_8d2ac0144783_23 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_8d2ac0144783_23 (e : Evidence) (c : Claim) :
    review check_8d2ac0144783_23 e c = .matched ↔ matchesRule check_8d2ac0144783_23 e c :=
  matches_iff check_8d2ac0144783_23 e c
example : tests check_8d2ac0144783_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第二十二条（节选）　特许经营期限届满一年前，特许经营者可以向实施机关申请延期，
可选程序对象核对
-/
def check_fa34ceb6e8d4_22 : Rule := ⟨"特许经营期限届满一年前，特许经营者", .permission, none, "实施机关", "申请", "延期"⟩
theorem rule_fa34ceb6e8d4_22 (e : Evidence) (c : Claim) :
    review check_fa34ceb6e8d4_22 e c = .matched ↔ matchesRule check_fa34ceb6e8d4_22 e c :=
  matches_iff check_fa34ceb6e8d4_22 e c
example : tests check_fa34ceb6e8d4_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第八条（节选）　使用全民所有的水域从事养殖生产的单位和个人，应当向所在区、县渔业行政主管部门提出申请，
义务接收对象核对
-/
def check_a9d6f84a4a88_8 : Rule := ⟨"使用全民所有的水域从事养殖生产的单位和个人，", .obligation, none, "所在区、县渔业行政主管部门", "提出", "申请"⟩
theorem rule_a9d6f84a4a88_8 (e : Evidence) (c : Claim) :
    review check_a9d6f84a4a88_8 e c = .matched ↔ matchesRule check_a9d6f84a4a88_8 e c :=
  matches_iff check_a9d6f84a4a88_8 e c
example : tests check_a9d6f84a4a88_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十二条（节选）　工程竣工验收后6个月内，建设单位应当向城市建设档案管理部门移交建设工程档案原件。
义务接收对象核对
-/
def check_635dcb8af2d1_52 : Rule := ⟨"工程竣工验收后6个月内，建设单位", .obligation, none, "城市建设档案管理部门", "移交", "建设工程档案原件"⟩
theorem rule_635dcb8af2d1_52 (e : Evidence) (c : Claim) :
    review check_635dcb8af2d1_52 e c = .matched ↔ matchesRule check_635dcb8af2d1_52 e c :=
  matches_iff check_635dcb8af2d1_52 e c
example : tests check_635dcb8af2d1_52 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第十一条（节选）　执法部门在作出扣押决定时，应当向当事人出具《扣押车辆知情书》，
义务接收对象核对
-/
def check_55e51e2ce587_11 : Rule := ⟨"执法部门在作出扣押决定时，", .obligation, none, "当事人", "出具", "《扣押车辆知情书》"⟩
theorem rule_55e51e2ce587_11 (e : Evidence) (c : Claim) :
    review check_55e51e2ce587_11 e c = .matched ↔ matchesRule check_55e51e2ce587_11 e c :=
  matches_iff check_55e51e2ce587_11 e c
example : tests check_55e51e2ce587_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四十五条（节选）　因履行集体合同发生的争议，当事人协商解决不成的，可以依法向劳动争议仲裁委员会申请仲裁。
可选程序对象核对
-/
def check_6c4a53bd9021_45 : Rule := ⟨"因履行集体合同发生的争议，当事人协商解决不成的，", .permission, some "依法", "劳动争议仲裁委员会", "申请", "仲裁"⟩
theorem rule_6c4a53bd9021_45 (e : Evidence) (c : Claim) :
    review check_6c4a53bd9021_45 e c = .matched ↔ matchesRule check_6c4a53bd9021_45 e c :=
  matches_iff check_6c4a53bd9021_45 e c
example : tests check_6c4a53bd9021_45 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
