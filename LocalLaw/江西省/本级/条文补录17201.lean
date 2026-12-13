import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十八条（节选）　逾期仍不报送的，备案审查工作机构应当提出处理意见，经常务委员会主任会议决定，责成制定机关作出说明并限期改正、对相关责任人员给予批评教育；
明确要求的前件与履行记录
-/
def check_19dd859fe38f_18 : Rule :=
  ⟨"逾期仍不报送的，备案审查工作机构", .condition, "应当提出处理意见，经常务委员会主任会议决定，责成制定机关作出说明并限期改正、对相关责任人员给予批评教育"⟩
theorem rule_19dd859fe38f_18 (e : Evidence) :
    review check_19dd859fe38f_18 e = .supports ↔ e.scope check_19dd859fe38f_18.lead = .yes ∧
      e.subject check_19dd859fe38f_18.lead = .yes ∧ frameMatches check_19dd859fe38f_18 e = .yes ∧ e.excepted = .no ∧
      found check_19dd859fe38f_18 e true = true ∧ found check_19dd859fe38f_18 e false = false :=
  support_iff check_19dd859fe38f_18 e
example : tests check_19dd859fe38f_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十九条（节选）　处理学生人身伤害事故，应当保护当事人的个人隐私。
明确要求的主语或事项与履行记录
-/
def check_16bc05201aec_29 : Rule :=
  ⟨"处理学生人身伤害事故，", .subject, "应当保护当事人的个人隐私"⟩
theorem rule_16bc05201aec_29 (e : Evidence) :
    review check_16bc05201aec_29 e = .supports ↔ e.scope check_16bc05201aec_29.lead = .yes ∧
      e.subject check_16bc05201aec_29.lead = .yes ∧ frameMatches check_16bc05201aec_29 e = .yes ∧ e.excepted = .no ∧
      found check_16bc05201aec_29 e true = true ∧ found check_16bc05201aec_29 e false = false :=
  support_iff check_16bc05201aec_29 e
example : tests check_16bc05201aec_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十七条（节选）　属于永久性建设用地的，建设单位应当在不晚于应急处置工作结束后六个月内补办建设用地审批手续。
明确要求的前件与履行记录
-/
def check_a99591739121_37 : Rule :=
  ⟨"属于永久性建设用地的，建设单位", .condition, "应当在不晚于应急处置工作结束后六个月内补办建设用地审批手续"⟩
theorem rule_a99591739121_37 (e : Evidence) :
    review check_a99591739121_37 e = .supports ↔ e.scope check_a99591739121_37.lead = .yes ∧
      e.subject check_a99591739121_37.lead = .yes ∧ frameMatches check_a99591739121_37 e = .yes ∧ e.excepted = .no ∧
      found check_a99591739121_37 e true = true ∧ found check_a99591739121_37 e false = false :=
  support_iff check_a99591739121_37 e
example : tests check_a99591739121_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第十七条（节选）　矿长和主管安全、生产、技术工作的副矿长必须经过考核，具备安全专业知识，具有领导安全生产和处理矿山事故的能力，持有矿山安全监管部门颁发的《矿长安全技术业务资格证书》。
明确要求的主语或事项与履行记录
-/
def check_ff68e9000a86_17 : Rule :=
  ⟨"矿长和主管安全、生产、技术工作的副矿长", .subject, "必须经过考核，具备安全专业知识，具有领导安全生产和处理矿山事故的能力，持有矿山安全监管部门颁发的《矿长安全技术业务资格证书》"⟩
theorem rule_ff68e9000a86_17 (e : Evidence) :
    review check_ff68e9000a86_17 e = .supports ↔ e.scope check_ff68e9000a86_17.lead = .yes ∧
      e.subject check_ff68e9000a86_17.lead = .yes ∧ frameMatches check_ff68e9000a86_17 e = .yes ∧ e.excepted = .no ∧
      found check_ff68e9000a86_17 e true = true ∧ found check_ff68e9000a86_17 e false = false :=
  support_iff check_ff68e9000a86_17 e
example : tests check_ff68e9000a86_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十条（节选）　红十字会应当做好救灾的准备工作，根据每年灾情的预测和实际情况，筹措救灾物资，组织群众参加卫生救护培训，学习疾病防治知识，进行抗灾救护训练，提高抗灾能力。
明确要求的主语或事项与履行记录
-/
def check_161d08e058a3_10 : Rule :=
  ⟨"红十字会", .subject, "应当做好救灾的准备工作，根据每年灾情的预测和实际情况，筹措救灾物资，组织群众参加卫生救护培训，学习疾病防治知识，进行抗灾救护训练，提高抗灾能力"⟩
theorem rule_161d08e058a3_10 (e : Evidence) :
    review check_161d08e058a3_10 e = .supports ↔ e.scope check_161d08e058a3_10.lead = .yes ∧
      e.subject check_161d08e058a3_10.lead = .yes ∧ frameMatches check_161d08e058a3_10 e = .yes ∧ e.excepted = .no ∧
      found check_161d08e058a3_10 e true = true ∧ found check_161d08e058a3_10 e false = false :=
  support_iff check_161d08e058a3_10 e
example : tests check_161d08e058a3_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第三十九条（节选）　县级以上人民政府农业农村、市场监督管理等部门发现家畜屠宰、家畜产品经营和使用等涉嫌犯罪的，应当按照有关规定及时将案件移送同级公安机关。
明确要求的前件与履行记录
-/
def check_8049c53ef6ec_39 : Rule :=
  ⟨"县级以上人民政府农业农村、市场监督管理等部门发现家畜屠宰、家畜产品经营和使用等涉嫌犯罪的，", .condition, "应当按照有关规定及时将案件移送同级公安机关"⟩
theorem rule_8049c53ef6ec_39 (e : Evidence) :
    review check_8049c53ef6ec_39 e = .supports ↔ e.scope check_8049c53ef6ec_39.lead = .yes ∧
      e.subject check_8049c53ef6ec_39.lead = .yes ∧ frameMatches check_8049c53ef6ec_39 e = .yes ∧ e.excepted = .no ∧
      found check_8049c53ef6ec_39 e true = true ∧ found check_8049c53ef6ec_39 e false = false :=
  support_iff check_8049c53ef6ec_39 e
example : tests check_8049c53ef6ec_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第二十八条（节选）　县级以上气象主管机构及其所属气象台站应当完善灾害性天气预报系统，提高灾害性天气预报、警报的准确率和时效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势预测。
明确要求的主语或事项与履行记录
-/
def check_161f3c56700e_28 : Rule :=
  ⟨"县级以上气象主管机构及其所属气象台站", .subject, "应当完善灾害性天气预报系统，提高灾害性天气预报、警报的准确率和时效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势预测"⟩
theorem rule_161f3c56700e_28 (e : Evidence) :
    review check_161f3c56700e_28 e = .supports ↔ e.scope check_161f3c56700e_28.lead = .yes ∧
      e.subject check_161f3c56700e_28.lead = .yes ∧ frameMatches check_161f3c56700e_28 e = .yes ∧ e.excepted = .no ∧
      found check_161f3c56700e_28 e true = true ∧ found check_161f3c56700e_28 e false = false :=
  support_iff check_161f3c56700e_28 e
example : tests check_161f3c56700e_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第四条（节选）　河道采砂应当科学规划、总量控制，有序开采、保护生态，严格监管、确保安全。
明确要求的主语或事项与履行记录
-/
def check_7414f8ad09ff_4 : Rule :=
  ⟨"河道采砂", .subject, "应当科学规划、总量控制，有序开采、保护生态，严格监管、确保安全"⟩
theorem rule_7414f8ad09ff_4 (e : Evidence) :
    review check_7414f8ad09ff_4 e = .supports ↔ e.scope check_7414f8ad09ff_4.lead = .yes ∧
      e.subject check_7414f8ad09ff_4.lead = .yes ∧ frameMatches check_7414f8ad09ff_4 e = .yes ∧ e.excepted = .no ∧
      found check_7414f8ad09ff_4 e true = true ∧ found check_7414f8ad09ff_4 e false = false :=
  support_iff check_7414f8ad09ff_4 e
example : tests check_7414f8ad09ff_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第二十一条（节选）　国家机关录用工作人员，应当把法律知识列为录用考试的内容之一。
明确要求的主语或事项与履行记录
-/
def check_cfff438c4e64_21 : Rule :=
  ⟨"国家机关录用工作人员，", .subject, "应当把法律知识列为录用考试的内容之一"⟩
theorem rule_cfff438c4e64_21 (e : Evidence) :
    review check_cfff438c4e64_21 e = .supports ↔ e.scope check_cfff438c4e64_21.lead = .yes ∧
      e.subject check_cfff438c4e64_21.lead = .yes ∧ frameMatches check_cfff438c4e64_21 e = .yes ∧ e.excepted = .no ∧
      found check_cfff438c4e64_21 e true = true ∧ found check_cfff438c4e64_21 e false = false :=
  support_iff check_cfff438c4e64_21 e
example : tests check_cfff438c4e64_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十五条（节选）　公共交通工具应当配备必要的消防器材，保持完好、有效，并设置明显标识和使用说明。
明确要求的主语或事项与履行记录
-/
def check_af7a4912421b_45 : Rule :=
  ⟨"公共交通工具", .subject, "应当配备必要的消防器材，保持完好、有效，并设置明显标识和使用说明"⟩
theorem rule_af7a4912421b_45 (e : Evidence) :
    review check_af7a4912421b_45 e = .supports ↔ e.scope check_af7a4912421b_45.lead = .yes ∧
      e.subject check_af7a4912421b_45.lead = .yes ∧ frameMatches check_af7a4912421b_45 e = .yes ∧ e.excepted = .no ∧
      found check_af7a4912421b_45 e true = true ∧ found check_af7a4912421b_45 e false = false :=
  support_iff check_af7a4912421b_45 e
example : tests check_af7a4912421b_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四十一条（节选）　县级以上人民政府渔业主管部门，应当组织对渔用药品、饲料和饲料添加剂的监督检查。
明确要求的主语或事项与履行记录
-/
def check_1aa3b7c3a431_41 : Rule :=
  ⟨"县级以上人民政府渔业主管部门，", .subject, "应当组织对渔用药品、饲料和饲料添加剂的监督检查"⟩
theorem rule_1aa3b7c3a431_41 (e : Evidence) :
    review check_1aa3b7c3a431_41 e = .supports ↔ e.scope check_1aa3b7c3a431_41.lead = .yes ∧
      e.subject check_1aa3b7c3a431_41.lead = .yes ∧ frameMatches check_1aa3b7c3a431_41 e = .yes ∧ e.excepted = .no ∧
      found check_1aa3b7c3a431_41 e true = true ∧ found check_1aa3b7c3a431_41 e false = false :=
  support_iff check_1aa3b7c3a431_41 e
example : tests check_1aa3b7c3a431_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第十二条（节选）　工会应当依托各类工会宣传文化活动载体开展职工禁毒宣传教育。
明确要求的主语或事项与履行记录
-/
def check_e7b1b9dea823_12 : Rule :=
  ⟨"工会", .subject, "应当依托各类工会宣传文化活动载体开展职工禁毒宣传教育"⟩
theorem rule_e7b1b9dea823_12 (e : Evidence) :
    review check_e7b1b9dea823_12 e = .supports ↔ e.scope check_e7b1b9dea823_12.lead = .yes ∧
      e.subject check_e7b1b9dea823_12.lead = .yes ∧ frameMatches check_e7b1b9dea823_12 e = .yes ∧ e.excepted = .no ∧
      found check_e7b1b9dea823_12 e true = true ∧ found check_e7b1b9dea823_12 e false = false :=
  support_iff check_e7b1b9dea823_12 e
example : tests check_e7b1b9dea823_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第五十六条（节选）　强制隔离戒毒场所的建设,应当符合国家有关建设规范,具备戒毒治疗、心理治疗、身体康复训练等功能。
明确要求的主语或事项与履行记录
-/
def check_e7b1b9dea823_56 : Rule :=
  ⟨"强制隔离戒毒场所的建设,", .subject, "应当符合国家有关建设规范,具备戒毒治疗、心理治疗、身体康复训练等功能"⟩
theorem rule_e7b1b9dea823_56 (e : Evidence) :
    review check_e7b1b9dea823_56 e = .supports ↔ e.scope check_e7b1b9dea823_56.lead = .yes ∧
      e.subject check_e7b1b9dea823_56.lead = .yes ∧ frameMatches check_e7b1b9dea823_56 e = .yes ∧ e.excepted = .no ∧
      found check_e7b1b9dea823_56 e true = true ∧ found check_e7b1b9dea823_56 e false = false :=
  support_iff check_e7b1b9dea823_56 e
example : tests check_e7b1b9dea823_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第三十条（节选）　县级以上人民政府及其有关部门对获取的相关信息，应当依法运用、严格保密，并在突发事件应急处置工作结束后依法处置。
明确要求的主语或事项与履行记录
-/
def check_1732def05704_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门对获取的相关信息，", .subject, "应当依法运用、严格保密，并在突发事件应急处置工作结束后依法处置"⟩
theorem rule_1732def05704_30 (e : Evidence) :
    review check_1732def05704_30 e = .supports ↔ e.scope check_1732def05704_30.lead = .yes ∧
      e.subject check_1732def05704_30.lead = .yes ∧ frameMatches check_1732def05704_30 e = .yes ∧ e.excepted = .no ∧
      found check_1732def05704_30 e true = true ∧ found check_1732def05704_30 e false = false :=
  support_iff check_1732def05704_30 e
example : tests check_1732def05704_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
