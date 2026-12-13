import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第六条（节选）　经开区应当坚持发展经济的职能定位，社会事务管理职能由所在地人民政府承担。
主语或事项与履行记录
-/
def check_97bf0be8645e_6 : Rule :=
  ⟨"经开区", .subject, "应当坚持发展经济的职能定位，社会事务管理职能由所在地人民政府承担"⟩
theorem rule_97bf0be8645e_6 (e : Evidence) :
    review check_97bf0be8645e_6 e = .supports ↔ e.scope check_97bf0be8645e_6.lead = .yes ∧
      e.subject check_97bf0be8645e_6.lead = .yes ∧ frameMatches check_97bf0be8645e_6 e = .yes ∧ e.excepted = .no ∧
      found check_97bf0be8645e_6 e true = true ∧ found check_97bf0be8645e_6 e false = false :=
  support_iff check_97bf0be8645e_6 e
example : tests check_97bf0be8645e_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第七条（节选）　经开区应当积极创新规划、管理、建设、运营机制，有序推进政企分离、管运分开，探索有利于经开区发展的运营新模式。
主语或事项与履行记录
-/
def check_97bf0be8645e_7 : Rule :=
  ⟨"经开区", .subject, "应当积极创新规划、管理、建设、运营机制，有序推进政企分离、管运分开，探索有利于经开区发展的运营新模式"⟩
theorem rule_97bf0be8645e_7 (e : Evidence) :
    review check_97bf0be8645e_7 e = .supports ↔ e.scope check_97bf0be8645e_7.lead = .yes ∧
      e.subject check_97bf0be8645e_7.lead = .yes ∧ frameMatches check_97bf0be8645e_7 e = .yes ∧ e.excepted = .no ∧
      found check_97bf0be8645e_7 e true = true ∧ found check_97bf0be8645e_7 e false = false :=
  support_iff check_97bf0be8645e_7 e
example : tests check_97bf0be8645e_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十条（节选）　乡、民族乡、镇人民代表大会主席团，应当为本级人民代表大会代表执行代表职务提供必要的条件和服务。
主语或事项与履行记录
-/
def check_6407868738d0_40 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团，", .subject, "应当为本级人民代表大会代表执行代表职务提供必要的条件和服务"⟩
theorem rule_6407868738d0_40 (e : Evidence) :
    review check_6407868738d0_40 e = .supports ↔ e.scope check_6407868738d0_40.lead = .yes ∧
      e.subject check_6407868738d0_40.lead = .yes ∧ frameMatches check_6407868738d0_40 e = .yes ∧ e.excepted = .no ∧
      found check_6407868738d0_40 e true = true ∧ found check_6407868738d0_40 e false = false :=
  support_iff check_6407868738d0_40 e
example : tests check_6407868738d0_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第八条（节选）　监督检查应当随机抽取检查对象，随机匹配检查人员。
主语或事项与履行记录
-/
def check_8cdc854803cc_8 : Rule :=
  ⟨"监督检查", .subject, "应当随机抽取检查对象，随机匹配检查人员"⟩
theorem rule_8cdc854803cc_8 (e : Evidence) :
    review check_8cdc854803cc_8 e = .supports ↔ e.scope check_8cdc854803cc_8.lead = .yes ∧
      e.subject check_8cdc854803cc_8.lead = .yes ∧ frameMatches check_8cdc854803cc_8 e = .yes ∧ e.excepted = .no ∧
      found check_8cdc854803cc_8 e true = true ∧ found check_8cdc854803cc_8 e false = false :=
  support_iff check_8cdc854803cc_8 e
example : tests check_8cdc854803cc_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十条（节选）　代表应当通过视察、专题调研、联系原选举单位和人民群众等多种形式，围绕自治区经济社会发展重大问题和人民群众普遍关心的问题，深入实际，分析研究，广泛听取意见，在认真酝酿并充分准备的基础上提出议案。
主语或事项与履行记录
-/
def check_3f47d77c3759_10 : Rule :=
  ⟨"代表", .subject, "应当通过视察、专题调研、联系原选举单位和人民群众等多种形式，围绕自治区经济社会发展重大问题和人民群众普遍关心的问题，深入实际，分析研究，广泛听取意见，在认真酝酿并充分准备的基础上提出议案"⟩
theorem rule_3f47d77c3759_10 (e : Evidence) :
    review check_3f47d77c3759_10 e = .supports ↔ e.scope check_3f47d77c3759_10.lead = .yes ∧
      e.subject check_3f47d77c3759_10.lead = .yes ∧ frameMatches check_3f47d77c3759_10 e = .yes ∧ e.excepted = .no ∧
      found check_3f47d77c3759_10 e true = true ∧ found check_3f47d77c3759_10 e false = false :=
  support_iff check_3f47d77c3759_10 e
example : tests check_3f47d77c3759_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十二条（节选）　代表资格审查委员会的组成人员，应当从常委会组成人员中提名。
主语或事项与履行记录
-/
def check_0a61a79d654c_12 : Rule :=
  ⟨"代表资格审查委员会的组成人员，", .subject, "应当从常委会组成人员中提名"⟩
theorem rule_0a61a79d654c_12 (e : Evidence) :
    review check_0a61a79d654c_12 e = .supports ↔ e.scope check_0a61a79d654c_12.lead = .yes ∧
      e.subject check_0a61a79d654c_12.lead = .yes ∧ frameMatches check_0a61a79d654c_12 e = .yes ∧ e.excepted = .no ∧
      found check_0a61a79d654c_12 e true = true ∧ found check_0a61a79d654c_12 e false = false :=
  support_iff check_0a61a79d654c_12 e
example : tests check_0a61a79d654c_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第七条（节选）　自治区人民政府对事关自治区经济社会发展全局、涉及人民群众切身利益的重大决策，应当依法在出台前向常务委员会报告。
主语或事项与履行记录
-/
def check_0985764f5aa9_7 : Rule :=
  ⟨"自治区人民政府对事关自治区经济社会发展全局、涉及人民群众切身利益的重大决策，", .subject, "应当依法在出台前向常务委员会报告"⟩
theorem rule_0985764f5aa9_7 (e : Evidence) :
    review check_0985764f5aa9_7 e = .supports ↔ e.scope check_0985764f5aa9_7.lead = .yes ∧
      e.subject check_0985764f5aa9_7.lead = .yes ∧ frameMatches check_0985764f5aa9_7 e = .yes ∧ e.excepted = .no ∧
      found check_0985764f5aa9_7 e true = true ∧ found check_0985764f5aa9_7 e false = false :=
  support_iff check_0985764f5aa9_7 e
example : tests check_0985764f5aa9_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，提高议事质量和效率。
主语或事项与履行记录
-/
def check_f9fdba8a2601_5 : Rule :=
  ⟨"常务委员会举行会议，", .subject, "应当合理安排会期、议程和日程，提高议事质量和效率"⟩
theorem rule_f9fdba8a2601_5 (e : Evidence) :
    review check_f9fdba8a2601_5 e = .supports ↔ e.scope check_f9fdba8a2601_5.lead = .yes ∧
      e.subject check_f9fdba8a2601_5.lead = .yes ∧ frameMatches check_f9fdba8a2601_5 e = .yes ∧ e.excepted = .no ∧
      found check_f9fdba8a2601_5 e true = true ∧ found check_f9fdba8a2601_5 e false = false :=
  support_iff check_f9fdba8a2601_5 e
example : tests check_f9fdba8a2601_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十一条（节选）　向常务委员会提出的议案，应当在常务委员会会议举行的二十日前送交常务委员会办事机构。
主语或事项与履行记录
-/
def check_f9fdba8a2601_21 : Rule :=
  ⟨"向常务委员会提出的议案，", .subject, "应当在常务委员会会议举行的二十日前送交常务委员会办事机构"⟩
theorem rule_f9fdba8a2601_21 (e : Evidence) :
    review check_f9fdba8a2601_21 e = .supports ↔ e.scope check_f9fdba8a2601_21.lead = .yes ∧
      e.subject check_f9fdba8a2601_21.lead = .yes ∧ frameMatches check_f9fdba8a2601_21 e = .yes ∧ e.excepted = .no ∧
      found check_f9fdba8a2601_21 e true = true ∧ found check_f9fdba8a2601_21 e false = false :=
  support_iff check_f9fdba8a2601_21 e
example : tests check_f9fdba8a2601_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十条（节选）　县级以上人民政府及有关部门应当健全行政裁量权基准制度，建立行政裁量权基准动态调整机制。
主语或事项与履行记录
-/
def check_a23cba3fdac8_50 : Rule :=
  ⟨"县级以上人民政府及有关部门", .subject, "应当健全行政裁量权基准制度，建立行政裁量权基准动态调整机制"⟩
theorem rule_a23cba3fdac8_50 (e : Evidence) :
    review check_a23cba3fdac8_50 e = .supports ↔ e.scope check_a23cba3fdac8_50.lead = .yes ∧
      e.subject check_a23cba3fdac8_50.lead = .yes ∧ frameMatches check_a23cba3fdac8_50 e = .yes ∧ e.excepted = .no ∧
      found check_a23cba3fdac8_50 e true = true ∧ found check_a23cba3fdac8_50 e false = false :=
  support_iff check_a23cba3fdac8_50 e
example : tests check_a23cba3fdac8_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第四条（节选）　在乡村应当创造条件，推行使用新型墙体材料。
主语或事项与履行记录
-/
def check_81bfcdd69b4b_4 : Rule :=
  ⟨"在乡村", .subject, "应当创造条件，推行使用新型墙体材料"⟩
theorem rule_81bfcdd69b4b_4 (e : Evidence) :
    review check_81bfcdd69b4b_4 e = .supports ↔ e.scope check_81bfcdd69b4b_4.lead = .yes ∧
      e.subject check_81bfcdd69b4b_4.lead = .yes ∧ frameMatches check_81bfcdd69b4b_4 e = .yes ∧ e.excepted = .no ∧
      found check_81bfcdd69b4b_4 e true = true ∧ found check_81bfcdd69b4b_4 e false = false :=
  support_iff check_81bfcdd69b4b_4 e
example : tests check_81bfcdd69b4b_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十一条（节选）　县级以上人民政府及其部门的信息与网络系统运行、维护业务，应当逐步交由符合法定条件的专业技术组织实施，实现行政机关信息与网络运行、维护服务的专业化、社会化。
主语或事项与履行记录
-/
def check_1ac8ba9c4060_31 : Rule :=
  ⟨"县级以上人民政府及其部门的信息与网络系统运行、维护业务，", .subject, "应当逐步交由符合法定条件的专业技术组织实施，实现行政机关信息与网络运行、维护服务的专业化、社会化"⟩
theorem rule_1ac8ba9c4060_31 (e : Evidence) :
    review check_1ac8ba9c4060_31 e = .supports ↔ e.scope check_1ac8ba9c4060_31.lead = .yes ∧
      e.subject check_1ac8ba9c4060_31.lead = .yes ∧ frameMatches check_1ac8ba9c4060_31 e = .yes ∧ e.excepted = .no ∧
      found check_1ac8ba9c4060_31 e true = true ∧ found check_1ac8ba9c4060_31 e false = false :=
  support_iff check_1ac8ba9c4060_31 e
example : tests check_1ac8ba9c4060_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十八条（节选）　适龄学生的父母或者其他法定监护人，应当保障适龄学生入学并完成高中阶段教育。
主语或事项与履行记录
-/
def check_b0c8c12349de_18 : Rule :=
  ⟨"适龄学生的父母或者其他法定监护人，", .subject, "应当保障适龄学生入学并完成高中阶段教育"⟩
theorem rule_b0c8c12349de_18 (e : Evidence) :
    review check_b0c8c12349de_18 e = .supports ↔ e.scope check_b0c8c12349de_18.lead = .yes ∧
      e.subject check_b0c8c12349de_18.lead = .yes ∧ frameMatches check_b0c8c12349de_18 e = .yes ∧ e.excepted = .no ∧
      found check_b0c8c12349de_18 e true = true ∧ found check_b0c8c12349de_18 e false = false :=
  support_iff check_b0c8c12349de_18 e
example : tests check_b0c8c12349de_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二十二条（节选）　牧区选举工作的步骤、投票方式和其他各项选举工作，应当适应牧区的特点。
主语或事项与履行记录
-/
def check_2661f2031802_22 : Rule :=
  ⟨"牧区选举工作的步骤、投票方式和其他各项选举工作，", .subject, "应当适应牧区的特点"⟩
theorem rule_2661f2031802_22 (e : Evidence) :
    review check_2661f2031802_22 e = .supports ↔ e.scope check_2661f2031802_22.lead = .yes ∧
      e.subject check_2661f2031802_22.lead = .yes ∧ frameMatches check_2661f2031802_22 e = .yes ∧ e.excepted = .no ∧
      found check_2661f2031802_22 e true = true ∧ found check_2661f2031802_22 e false = false :=
  support_iff check_2661f2031802_22 e
example : tests check_2661f2031802_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第六条（节选）　依法批准的发展规划，是各级人民政府履行经济调节、市场监管、社会管理和公共服务职责的依据，应当遵守和执行。
主语或事项与履行记录
-/
def check_5d7268523e8a_6 : Rule :=
  ⟨"依法批准的发展规划，是各级人民政府履行经济调节、市场监管、社会管理和公共服务职责的依据，", .subject, "应当遵守和执行"⟩
theorem rule_5d7268523e8a_6 (e : Evidence) :
    review check_5d7268523e8a_6 e = .supports ↔ e.scope check_5d7268523e8a_6.lead = .yes ∧
      e.subject check_5d7268523e8a_6.lead = .yes ∧ frameMatches check_5d7268523e8a_6 e = .yes ∧ e.excepted = .no ∧
      found check_5d7268523e8a_6 e true = true ∧ found check_5d7268523e8a_6 e false = false :=
  support_iff check_5d7268523e8a_6 e
example : tests check_5d7268523e8a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十九条（节选）　对商品交易市场实施监督、检查、管理的行政管理部门及其工作人员应当文明管理、秉公执法。
主语或事项与履行记录
-/
def check_d1a373923578_39 : Rule :=
  ⟨"对商品交易市场实施监督、检查、管理的行政管理部门及其工作人员", .subject, "应当文明管理、秉公执法"⟩
theorem rule_d1a373923578_39 (e : Evidence) :
    review check_d1a373923578_39 e = .supports ↔ e.scope check_d1a373923578_39.lead = .yes ∧
      e.subject check_d1a373923578_39.lead = .yes ∧ frameMatches check_d1a373923578_39 e = .yes ∧ e.excepted = .no ∧
      found check_d1a373923578_39 e true = true ∧ found check_d1a373923578_39 e false = false :=
  support_iff check_d1a373923578_39 e
example : tests check_d1a373923578_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十一条（节选）　喀什古城保护范围内的建筑物、构筑物的修缮，应当遵循修旧如旧的原则，保持原有建筑风格、体量、色调和高度。
主语或事项与履行记录
-/
def check_57cd084872b5_11 : Rule :=
  ⟨"喀什古城保护范围内的建筑物、构筑物的修缮，", .subject, "应当遵循修旧如旧的原则，保持原有建筑风格、体量、色调和高度"⟩
theorem rule_57cd084872b5_11 (e : Evidence) :
    review check_57cd084872b5_11 e = .supports ↔ e.scope check_57cd084872b5_11.lead = .yes ∧
      e.subject check_57cd084872b5_11.lead = .yes ∧ frameMatches check_57cd084872b5_11 e = .yes ∧ e.excepted = .no ∧
      found check_57cd084872b5_11 e true = true ∧ found check_57cd084872b5_11 e false = false :=
  support_iff check_57cd084872b5_11 e
example : tests check_57cd084872b5_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第三条（节选）　国家建设项目以及与国家建设项目直接有关的建设、勘察、设计、施工、监理、采购、供货等单位相关的财务收支，应当依法接受审计监督。
主语或事项与履行记录
-/
def check_4d7b8990ed61_3 : Rule :=
  ⟨"国家建设项目以及与国家建设项目直接有关的建设、勘察、设计、施工、监理、采购、供货等单位相关的财务收支，", .subject, "应当依法接受审计监督"⟩
theorem rule_4d7b8990ed61_3 (e : Evidence) :
    review check_4d7b8990ed61_3 e = .supports ↔ e.scope check_4d7b8990ed61_3.lead = .yes ∧
      e.subject check_4d7b8990ed61_3.lead = .yes ∧ frameMatches check_4d7b8990ed61_3 e = .yes ∧ e.excepted = .no ∧
      found check_4d7b8990ed61_3 e true = true ∧ found check_4d7b8990ed61_3 e false = false :=
  support_iff check_4d7b8990ed61_3 e
example : tests check_4d7b8990ed61_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第九条（节选）　委托具有法定资质的社会中介机构对国家建设项目进行审计，应当采取招标投标的形式。
主语或事项与履行记录
-/
def check_4d7b8990ed61_9 : Rule :=
  ⟨"委托具有法定资质的社会中介机构对国家建设项目进行审计，", .subject, "应当采取招标投标的形式"⟩
theorem rule_4d7b8990ed61_9 (e : Evidence) :
    review check_4d7b8990ed61_9 e = .supports ↔ e.scope check_4d7b8990ed61_9.lead = .yes ∧
      e.subject check_4d7b8990ed61_9.lead = .yes ∧ frameMatches check_4d7b8990ed61_9 e = .yes ∧ e.excepted = .no ∧
      found check_4d7b8990ed61_9 e true = true ∧ found check_4d7b8990ed61_9 e false = false :=
  support_iff check_4d7b8990ed61_9 e
example : tests check_4d7b8990ed61_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第三条（节选）　在自治区行政区域内从事地下水资源保护、管理和利用的单位和个人应当遵守本条例。
主语或事项与履行记录
-/
def check_3eeed51b503f_3 : Rule :=
  ⟨"在自治区行政区域内从事地下水资源保护、管理和利用的单位和个人", .subject, "应当遵守本条例"⟩
theorem rule_3eeed51b503f_3 (e : Evidence) :
    review check_3eeed51b503f_3 e = .supports ↔ e.scope check_3eeed51b503f_3.lead = .yes ∧
      e.subject check_3eeed51b503f_3.lead = .yes ∧ frameMatches check_3eeed51b503f_3 e = .yes ∧ e.excepted = .no ∧
      found check_3eeed51b503f_3 e true = true ∧ found check_3eeed51b503f_3 e false = false :=
  support_iff check_3eeed51b503f_3 e
example : tests check_3eeed51b503f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十二条（节选）　区域经济社会发展规划以及国土空间规划等相关规划的编制、重大建设项目的布局，应当与地下水资源条件和地下水保护要求相适应，并进行科学论证。
主语或事项与履行记录
-/
def check_3eeed51b503f_12 : Rule :=
  ⟨"区域经济社会发展规划以及国土空间规划等相关规划的编制、重大建设项目的布局，", .subject, "应当与地下水资源条件和地下水保护要求相适应，并进行科学论证"⟩
theorem rule_3eeed51b503f_12 (e : Evidence) :
    review check_3eeed51b503f_12 e = .supports ↔ e.scope check_3eeed51b503f_12.lead = .yes ∧
      e.subject check_3eeed51b503f_12.lead = .yes ∧ frameMatches check_3eeed51b503f_12 e = .yes ∧ e.excepted = .no ∧
      found check_3eeed51b503f_12 e true = true ∧ found check_3eeed51b503f_12 e false = false :=
  support_iff check_3eeed51b503f_12 e
example : tests check_3eeed51b503f_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十九条（节选）　流域内取用地下水资源，应当经过充分论证，实行地下水开采总量和地下水位双控制。
主语或事项与履行记录
-/
def check_8786994bacf9_19 : Rule :=
  ⟨"流域内取用地下水资源，", .subject, "应当经过充分论证，实行地下水开采总量和地下水位双控制"⟩
theorem rule_8786994bacf9_19 (e : Evidence) :
    review check_8786994bacf9_19 e = .supports ↔ e.scope check_8786994bacf9_19.lead = .yes ∧
      e.subject check_8786994bacf9_19.lead = .yes ∧ frameMatches check_8786994bacf9_19 e = .yes ∧ e.excepted = .no ∧
      found check_8786994bacf9_19 e true = true ∧ found check_8786994bacf9_19 e false = false :=
  support_iff check_8786994bacf9_19 e
example : tests check_8786994bacf9_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十八条（节选）　拆除建（构）筑物，应当配备防风抑尘设备，进行湿法作业。
主语或事项与履行记录
-/
def check_651d17aa03ad_38 : Rule :=
  ⟨"拆除建（构）筑物，", .subject, "应当配备防风抑尘设备，进行湿法作业"⟩
theorem rule_651d17aa03ad_38 (e : Evidence) :
    review check_651d17aa03ad_38 e = .supports ↔ e.scope check_651d17aa03ad_38.lead = .yes ∧
      e.subject check_651d17aa03ad_38.lead = .yes ∧ frameMatches check_651d17aa03ad_38 e = .yes ∧ e.excepted = .no ∧
      found check_651d17aa03ad_38 e true = true ∧ found check_651d17aa03ad_38 e false = false :=
  support_iff check_651d17aa03ad_38 e
example : tests check_651d17aa03ad_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第八条（节选）　天山自然遗产地县级以上人民政府、天山自然遗产管理机构，应当加强天山自然遗产地科学知识普及和宣传教育，提高公众对自然遗产价值的认识，增强自觉保护天山自然遗产的意识。
主语或事项与履行记录
-/
def check_9ad033b7f82c_8 : Rule :=
  ⟨"天山自然遗产地县级以上人民政府、天山自然遗产管理机构，", .subject, "应当加强天山自然遗产地科学知识普及和宣传教育，提高公众对自然遗产价值的认识，增强自觉保护天山自然遗产的意识"⟩
theorem rule_9ad033b7f82c_8 (e : Evidence) :
    review check_9ad033b7f82c_8 e = .supports ↔ e.scope check_9ad033b7f82c_8.lead = .yes ∧
      e.subject check_9ad033b7f82c_8.lead = .yes ∧ frameMatches check_9ad033b7f82c_8 e = .yes ∧ e.excepted = .no ∧
      found check_9ad033b7f82c_8 e true = true ∧ found check_9ad033b7f82c_8 e false = false :=
  support_iff check_9ad033b7f82c_8 e
example : tests check_9ad033b7f82c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十八条（节选）　开展学习时间不满三个月的宗教教育培训，应当向县级以上人民政府宗教事务部门备案。
主语或事项与履行记录
-/
def check_bffa01816302_18 : Rule :=
  ⟨"开展学习时间不满三个月的宗教教育培训，", .subject, "应当向县级以上人民政府宗教事务部门备案"⟩
theorem rule_bffa01816302_18 (e : Evidence) :
    review check_bffa01816302_18 e = .supports ↔ e.scope check_bffa01816302_18.lead = .yes ∧
      e.subject check_bffa01816302_18.lead = .yes ∧ frameMatches check_bffa01816302_18 e = .yes ∧ e.excepted = .no ∧
      found check_bffa01816302_18 e true = true ∧ found check_bffa01816302_18 e false = false :=
  support_iff check_bffa01816302_18 e
example : tests check_bffa01816302_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十六条（节选）　新建或者改建、扩建、重建的宗教活动场所应当在建筑、雕塑、绘画、装饰等方面体现中国特色、中国风格。
主语或事项与履行记录
-/
def check_bffa01816302_26 : Rule :=
  ⟨"新建或者改建、扩建、重建的宗教活动场所", .subject, "应当在建筑、雕塑、绘画、装饰等方面体现中国特色、中国风格"⟩
theorem rule_bffa01816302_26 (e : Evidence) :
    review check_bffa01816302_26 e = .supports ↔ e.scope check_bffa01816302_26.lead = .yes ∧
      e.subject check_bffa01816302_26.lead = .yes ∧ frameMatches check_bffa01816302_26 e = .yes ∧ e.excepted = .no ∧
      found check_bffa01816302_26 e true = true ∧ found check_bffa01816302_26 e false = false :=
  support_iff check_bffa01816302_26 e
example : tests check_bffa01816302_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十六条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
主语或事项与履行记录
-/
def check_bffa01816302_36 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", .subject, "应当按照规定为宗教教职人员办理社会保险登记"⟩
theorem rule_bffa01816302_36 (e : Evidence) :
    review check_bffa01816302_36 e = .supports ↔ e.scope check_bffa01816302_36.lead = .yes ∧
      e.subject check_bffa01816302_36.lead = .yes ∧ frameMatches check_bffa01816302_36 e = .yes ∧ e.excepted = .no ∧
      found check_bffa01816302_36 e true = true ∧ found check_bffa01816302_36 e false = false :=
  support_iff check_bffa01816302_36 e
example : tests check_bffa01816302_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门用于技术进步的专项资金，应当对中小企业技术创新予以支持。
主语或事项与履行记录
-/
def check_161f631e2ab9_31 : Rule :=
  ⟨"县级以上人民政府及其有关部门用于技术进步的专项资金，", .subject, "应当对中小企业技术创新予以支持"⟩
theorem rule_161f631e2ab9_31 (e : Evidence) :
    review check_161f631e2ab9_31 e = .supports ↔ e.scope check_161f631e2ab9_31.lead = .yes ∧
      e.subject check_161f631e2ab9_31.lead = .yes ∧ frameMatches check_161f631e2ab9_31 e = .yes ∧ e.excepted = .no ∧
      found check_161f631e2ab9_31 e true = true ∧ found check_161f631e2ab9_31 e false = false :=
  support_iff check_161f631e2ab9_31 e
example : tests check_161f631e2ab9_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十七条（节选）　公路收费站应当根据交通量变化调整收费道口，确保车辆顺畅通行。
主语或事项与履行记录
-/
def check_abedd4760fa5_27 : Rule :=
  ⟨"公路收费站", .subject, "应当根据交通量变化调整收费道口，确保车辆顺畅通行"⟩
theorem rule_abedd4760fa5_27 (e : Evidence) :
    review check_abedd4760fa5_27 e = .supports ↔ e.scope check_abedd4760fa5_27.lead = .yes ∧
      e.subject check_abedd4760fa5_27.lead = .yes ∧ frameMatches check_abedd4760fa5_27 e = .yes ∧ e.excepted = .no ∧
      found check_abedd4760fa5_27 e true = true ∧ found check_abedd4760fa5_27 e false = false :=
  support_iff check_abedd4760fa5_27 e
example : tests check_abedd4760fa5_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三条（节选）　常务委员会行使监督职权，应当遵循监督法规定的原则，以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，尊重和保障人权，维护和促进社会公平正义。
主语或事项与履行记录
-/
def check_6b08f83b555a_3 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当遵循监督法规定的原则，以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，尊重和保障人权，维护和促进社会公平正义"⟩
theorem rule_6b08f83b555a_3 (e : Evidence) :
    review check_6b08f83b555a_3 e = .supports ↔ e.scope check_6b08f83b555a_3.lead = .yes ∧
      e.subject check_6b08f83b555a_3.lead = .yes ∧ frameMatches check_6b08f83b555a_3 e = .yes ∧ e.excepted = .no ∧
      found check_6b08f83b555a_3 e true = true ∧ found check_6b08f83b555a_3 e false = false :=
  support_iff check_6b08f83b555a_3 e
example : tests check_6b08f83b555a_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第八条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，通过当地主要新闻媒体、常务委员会公报、网站、期刊等形式向社会公开，接受监督。
主语或事项与履行记录
-/
def check_6b08f83b555a_8 : Rule :=
  ⟨"常务委员会行使监督职权的情况，", .subject, "应当向本级人民代表大会报告，通过当地主要新闻媒体、常务委员会公报、网站、期刊等形式向社会公开，接受监督"⟩
theorem rule_6b08f83b555a_8 (e : Evidence) :
    review check_6b08f83b555a_8 e = .supports ↔ e.scope check_6b08f83b555a_8.lead = .yes ∧
      e.subject check_6b08f83b555a_8.lead = .yes ∧ frameMatches check_6b08f83b555a_8 e = .yes ∧ e.excepted = .no ∧
      found check_6b08f83b555a_8 e true = true ∧ found check_6b08f83b555a_8 e false = false :=
  support_iff check_6b08f83b555a_8 e
example : tests check_6b08f83b555a_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十七条（节选）　自治区各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院制定的规范性文件，应当依法报送备案。
主语或事项与履行记录
-/
def check_6b08f83b555a_47 : Rule :=
  ⟨"自治区各级人民代表大会和县级以上人民代表大会常务委员会，人民政府、监察委员会、人民法院、人民检察院制定的规范性文件，", .subject, "应当依法报送备案"⟩
theorem rule_6b08f83b555a_47 (e : Evidence) :
    review check_6b08f83b555a_47 e = .supports ↔ e.scope check_6b08f83b555a_47.lead = .yes ∧
      e.subject check_6b08f83b555a_47.lead = .yes ∧ frameMatches check_6b08f83b555a_47 e = .yes ∧ e.excepted = .no ∧
      found check_6b08f83b555a_47 e true = true ∧ found check_6b08f83b555a_47 e false = false :=
  support_iff check_6b08f83b555a_47 e
example : tests check_6b08f83b555a_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十一条（节选）　征收土地预公告、征地补偿安置方案公告以及征收土地公告，应当至少在拟征收土地所在的集体经济组织的村务公开栏发布。
主语或事项与履行记录
-/
def check_07312b78c923_31 : Rule :=
  ⟨"征收土地预公告、征地补偿安置方案公告以及征收土地公告，", .subject, "应当至少在拟征收土地所在的集体经济组织的村务公开栏发布"⟩
theorem rule_07312b78c923_31 (e : Evidence) :
    review check_07312b78c923_31 e = .supports ↔ e.scope check_07312b78c923_31.lead = .yes ∧
      e.subject check_07312b78c923_31.lead = .yes ∧ frameMatches check_07312b78c923_31 e = .yes ∧ e.excepted = .no ∧
      found check_07312b78c923_31 e true = true ∧ found check_07312b78c923_31 e false = false :=
  support_iff check_07312b78c923_31 e
example : tests check_07312b78c923_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十五条（节选）　自治区城镇体系规划、区域性城镇体系规划、跨区域专项规划和城市总体规划、县人民政府所在地的镇的总体规划，在报审批机关审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
主语或事项与履行记录
-/
def check_751548831eca_15 : Rule :=
  ⟨"自治区城镇体系规划、区域性城镇体系规划、跨区域专项规划和城市总体规划、县人民政府所在地的镇的总体规划，在报审批机关审批前，", .subject, "应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_751548831eca_15 (e : Evidence) :
    review check_751548831eca_15 e = .supports ↔ e.scope check_751548831eca_15.lead = .yes ∧
      e.subject check_751548831eca_15.lead = .yes ∧ frameMatches check_751548831eca_15 e = .yes ∧ e.excepted = .no ∧
      found check_751548831eca_15 e true = true ∧ found check_751548831eca_15 e false = false :=
  support_iff check_751548831eca_15 e
example : tests check_751548831eca_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十五条（节选）　图书馆、博物馆、科技馆、纪念馆等公共文化设施，应当对教师减免收费。
主语或事项与履行记录
-/
def check_9ed8dc006024_25 : Rule :=
  ⟨"图书馆、博物馆、科技馆、纪念馆等公共文化设施，", .subject, "应当对教师减免收费"⟩
theorem rule_9ed8dc006024_25 (e : Evidence) :
    review check_9ed8dc006024_25 e = .supports ↔ e.scope check_9ed8dc006024_25.lead = .yes ∧
      e.subject check_9ed8dc006024_25.lead = .yes ∧ frameMatches check_9ed8dc006024_25 e = .yes ∧ e.excepted = .no ∧
      found check_9ed8dc006024_25 e true = true ∧ found check_9ed8dc006024_25 e false = false :=
  support_iff check_9ed8dc006024_25 e
example : tests check_9ed8dc006024_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十一条（节选）　文物保护工程勘察设计、施工和监理以及重要设备、材料的采购，应当依法进行招标投标。
主语或事项与履行记录
-/
def check_65f87b0c8753_21 : Rule :=
  ⟨"文物保护工程勘察设计、施工和监理以及重要设备、材料的采购，", .subject, "应当依法进行招标投标"⟩
theorem rule_65f87b0c8753_21 (e : Evidence) :
    review check_65f87b0c8753_21 e = .supports ↔ e.scope check_65f87b0c8753_21.lead = .yes ∧
      e.subject check_65f87b0c8753_21.lead = .yes ∧ frameMatches check_65f87b0c8753_21 e = .yes ∧ e.excepted = .no ∧
      found check_65f87b0c8753_21 e true = true ∧ found check_65f87b0c8753_21 e false = false :=
  support_iff check_65f87b0c8753_21 e
example : tests check_65f87b0c8753_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十条（节选）　村民代表应当遵纪守法，办事公道，有议事能力，正确表达村民诉求，维护村民利益，接受村民监督。
主语或事项与履行记录
-/
def check_e86281f5d44d_10 : Rule :=
  ⟨"村民代表", .subject, "应当遵纪守法，办事公道，有议事能力，正确表达村民诉求，维护村民利益，接受村民监督"⟩
theorem rule_e86281f5d44d_10 (e : Evidence) :
    review check_e86281f5d44d_10 e = .supports ↔ e.scope check_e86281f5d44d_10.lead = .yes ∧
      e.subject check_e86281f5d44d_10.lead = .yes ∧ frameMatches check_e86281f5d44d_10 e = .yes ∧ e.excepted = .no ∧
      found check_e86281f5d44d_10 e true = true ∧ found check_e86281f5d44d_10 e false = false :=
  support_iff check_e86281f5d44d_10 e
example : tests check_e86281f5d44d_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十一条（节选）　村民会议作出的决定，应当经参加会议人员过半数通过。
主语或事项与履行记录
-/
def check_e86281f5d44d_11 : Rule :=
  ⟨"村民会议作出的决定，", .subject, "应当经参加会议人员过半数通过"⟩
theorem rule_e86281f5d44d_11 (e : Evidence) :
    review check_e86281f5d44d_11 e = .supports ↔ e.scope check_e86281f5d44d_11.lead = .yes ∧
      e.subject check_e86281f5d44d_11.lead = .yes ∧ frameMatches check_e86281f5d44d_11 e = .yes ∧ e.excepted = .no ∧
      found check_e86281f5d44d_11 e true = true ∧ found check_e86281f5d44d_11 e false = false :=
  support_iff check_e86281f5d44d_11 e
example : tests check_e86281f5d44d_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十五条（节选）　直接从河流、湖泊或者地下取用水资源的（含水力、火力发电取用水），应当依法向县级以上人民政府水行政主管部门或者流域管理机构申请取水许可，并缴纳水资源费。
主语或事项与履行记录
-/
def check_c4b4ccb13a8e_25 : Rule :=
  ⟨"直接从河流、湖泊或者地下取用水资源的（含水力、火力发电取用水），", .subject, "应当依法向县级以上人民政府水行政主管部门或者流域管理机构申请取水许可，并缴纳水资源费"⟩
theorem rule_c4b4ccb13a8e_25 (e : Evidence) :
    review check_c4b4ccb13a8e_25 e = .supports ↔ e.scope check_c4b4ccb13a8e_25.lead = .yes ∧
      e.subject check_c4b4ccb13a8e_25.lead = .yes ∧ frameMatches check_c4b4ccb13a8e_25 e = .yes ∧ e.excepted = .no ∧
      found check_c4b4ccb13a8e_25 e true = true ∧ found check_c4b4ccb13a8e_25 e false = false :=
  support_iff check_c4b4ccb13a8e_25 e
example : tests check_c4b4ccb13a8e_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十二条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统，执行国家和自治区规定的测绘技术规范和标准。
主语或事项与履行记录
-/
def check_4b95d4548d2d_12 : Rule :=
  ⟨"从事测绘活动，", .subject, "应当使用国家规定的测绘基准和测绘系统，执行国家和自治区规定的测绘技术规范和标准"⟩
theorem rule_4b95d4548d2d_12 (e : Evidence) :
    review check_4b95d4548d2d_12 e = .supports ↔ e.scope check_4b95d4548d2d_12.lead = .yes ∧
      e.subject check_4b95d4548d2d_12.lead = .yes ∧ frameMatches check_4b95d4548d2d_12 e = .yes ∧ e.excepted = .no ∧
      found check_4b95d4548d2d_12 e true = true ∧ found check_4b95d4548d2d_12 e false = false :=
  support_iff check_4b95d4548d2d_12 e
example : tests check_4b95d4548d2d_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第五条（节选）　开发利用煤炭资源，应当遵守环境和资源保护的法律、法规，防治污染和其他公害，保护生态环境。
主语或事项与履行记录
-/
def check_c204dc3959b8_5 : Rule :=
  ⟨"开发利用煤炭资源，", .subject, "应当遵守环境和资源保护的法律、法规，防治污染和其他公害，保护生态环境"⟩
theorem rule_c204dc3959b8_5 (e : Evidence) :
    review check_c204dc3959b8_5 e = .supports ↔ e.scope check_c204dc3959b8_5.lead = .yes ∧
      e.subject check_c204dc3959b8_5.lead = .yes ∧ frameMatches check_c204dc3959b8_5 e = .yes ∧ e.excepted = .no ∧
      found check_c204dc3959b8_5 e true = true ∧ found check_c204dc3959b8_5 e false = false :=
  support_iff check_c204dc3959b8_5 e
example : tests check_c204dc3959b8_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十四条（节选）　煤矿企业、煤炭经营企业从事煤炭经营，应当遵守有关法律、法规的规定，保证煤炭质量，提高服务水平。
主语或事项与履行记录
-/
def check_c204dc3959b8_24 : Rule :=
  ⟨"煤矿企业、煤炭经营企业从事煤炭经营，", .subject, "应当遵守有关法律、法规的规定，保证煤炭质量，提高服务水平"⟩
theorem rule_c204dc3959b8_24 (e : Evidence) :
    review check_c204dc3959b8_24 e = .supports ↔ e.scope check_c204dc3959b8_24.lead = .yes ∧
      e.subject check_c204dc3959b8_24.lead = .yes ∧ frameMatches check_c204dc3959b8_24 e = .yes ∧ e.excepted = .no ∧
      found check_c204dc3959b8_24 e true = true ∧ found check_c204dc3959b8_24 e false = false :=
  support_iff check_c204dc3959b8_24 e
example : tests check_c204dc3959b8_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十三条（节选）　各级国家机关在受理来信、来访和网上投诉中，发现可能影响社会稳定的事项和信息，有关国家机关应当在职责范围内依法及时妥善处理，防止和消除不良影响，有效化解社会矛盾纠纷。
主语或事项与履行记录
-/
def check_3daff42bd4b6_33 : Rule :=
  ⟨"各级国家机关在受理来信、来访和网上投诉中，发现可能影响社会稳定的事项和信息，有关国家机关", .subject, "应当在职责范围内依法及时妥善处理，防止和消除不良影响，有效化解社会矛盾纠纷"⟩
theorem rule_3daff42bd4b6_33 (e : Evidence) :
    review check_3daff42bd4b6_33 e = .supports ↔ e.scope check_3daff42bd4b6_33.lead = .yes ∧
      e.subject check_3daff42bd4b6_33.lead = .yes ∧ frameMatches check_3daff42bd4b6_33 e = .yes ∧ e.excepted = .no ∧
      found check_3daff42bd4b6_33 e true = true ∧ found check_3daff42bd4b6_33 e false = false :=
  support_iff check_3daff42bd4b6_33 e
example : tests check_3daff42bd4b6_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四条（节选）　促进旅游业发展应当坚持创新、协调、绿色、开放、共享的发展理念，有效保护和合理利用旅游资源，发挥资源优势，实行政府推动、社会参与、市场运作、行业自律，实现生态效益、社会效益和经济效益相统一。
主语或事项与履行记录
-/
def check_75d03c0d81c4_4 : Rule :=
  ⟨"促进旅游业发展", .subject, "应当坚持创新、协调、绿色、开放、共享的发展理念，有效保护和合理利用旅游资源，发挥资源优势，实行政府推动、社会参与、市场运作、行业自律，实现生态效益、社会效益和经济效益相统一"⟩
theorem rule_75d03c0d81c4_4 (e : Evidence) :
    review check_75d03c0d81c4_4 e = .supports ↔ e.scope check_75d03c0d81c4_4.lead = .yes ∧
      e.subject check_75d03c0d81c4_4.lead = .yes ∧ frameMatches check_75d03c0d81c4_4 e = .yes ∧ e.excepted = .no ∧
      found check_75d03c0d81c4_4 e true = true ∧ found check_75d03c0d81c4_4 e false = false :=
  support_iff check_75d03c0d81c4_4 e
example : tests check_75d03c0d81c4_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十条（节选）　村民委员会选举工作中登记参加选举的村民名单、参选证、候选人名单、选票等，应当同时使用国家通用语言文字和当地通用的少数民族语言文字。
主语或事项与履行记录
-/
def check_dbf913d3f972_10 : Rule :=
  ⟨"村民委员会选举工作中登记参加选举的村民名单、参选证、候选人名单、选票等，", .subject, "应当同时使用国家通用语言文字和当地通用的少数民族语言文字"⟩
theorem rule_dbf913d3f972_10 (e : Evidence) :
    review check_dbf913d3f972_10 e = .supports ↔ e.scope check_dbf913d3f972_10.lead = .yes ∧
      e.subject check_dbf913d3f972_10.lead = .yes ∧ frameMatches check_dbf913d3f972_10 e = .yes ∧ e.excepted = .no ∧
      found check_dbf913d3f972_10 e true = true ∧ found check_dbf913d3f972_10 e false = false :=
  support_iff check_dbf913d3f972_10 e
example : tests check_dbf913d3f972_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第九条（节选）　回潮率超过国家标准的棉花，应当进行晾晒、烘干等技术处理。
主语或事项与履行记录
-/
def check_f236b964ad48_9 : Rule :=
  ⟨"回潮率超过国家标准的棉花，", .subject, "应当进行晾晒、烘干等技术处理"⟩
theorem rule_f236b964ad48_9 (e : Evidence) :
    review check_f236b964ad48_9 e = .supports ↔ e.scope check_f236b964ad48_9.lead = .yes ∧
      e.subject check_f236b964ad48_9.lead = .yes ∧ frameMatches check_f236b964ad48_9 e = .yes ∧ e.excepted = .no ∧
      found check_f236b964ad48_9 e true = true ∧ found check_f236b964ad48_9 e false = false :=
  support_iff check_f236b964ad48_9 e
example : tests check_f236b964ad48_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十条（节选）　棉花加工后应当进行包装，标注标识、规范缝贴条码。
主语或事项与履行记录
-/
def check_f236b964ad48_10 : Rule :=
  ⟨"棉花加工后", .subject, "应当进行包装，标注标识、规范缝贴条码"⟩
theorem rule_f236b964ad48_10 (e : Evidence) :
    review check_f236b964ad48_10 e = .supports ↔ e.scope check_f236b964ad48_10.lead = .yes ∧
      e.subject check_f236b964ad48_10.lead = .yes ∧ frameMatches check_f236b964ad48_10 e = .yes ∧ e.excepted = .no ∧
      found check_f236b964ad48_10 e true = true ∧ found check_f236b964ad48_10 e false = false :=
  support_iff check_f236b964ad48_10 e
example : tests check_f236b964ad48_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五条（节选）　民族团结进步事业，应当坚持中国共产党的领导，坚持中国特色社会主义道路，坚持维护国家统一，坚持各民族一律平等，坚持和完善民族区域自治制度，坚持依法治疆、团结稳疆、长期建疆。
主语或事项与履行记录
-/
def check_8a20a2d4bd7c_5 : Rule :=
  ⟨"民族团结进步事业，", .subject, "应当坚持中国共产党的领导，坚持中国特色社会主义道路，坚持维护国家统一，坚持各民族一律平等，坚持和完善民族区域自治制度，坚持依法治疆、团结稳疆、长期建疆"⟩
theorem rule_8a20a2d4bd7c_5 (e : Evidence) :
    review check_8a20a2d4bd7c_5 e = .supports ↔ e.scope check_8a20a2d4bd7c_5.lead = .yes ∧
      e.subject check_8a20a2d4bd7c_5.lead = .yes ∧ frameMatches check_8a20a2d4bd7c_5 e = .yes ∧ e.excepted = .no ∧
      found check_8a20a2d4bd7c_5 e true = true ∧ found check_8a20a2d4bd7c_5 e false = false :=
  support_iff check_8a20a2d4bd7c_5 e
example : tests check_8a20a2d4bd7c_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第六条（节选）　民族团结是各族人民的生命线，应当牢固树立汉族离不开少数民族、少数民族离不开汉族、各少数民族之间也相互离不开的思想和国家意识、公民意识、中华民族共同体意识，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同。
主语或事项与履行记录
-/
def check_8a20a2d4bd7c_6 : Rule :=
  ⟨"民族团结是各族人民的生命线，", .subject, "应当牢固树立汉族离不开少数民族、少数民族离不开汉族、各少数民族之间也相互离不开的思想和国家意识、公民意识、中华民族共同体意识，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同"⟩
theorem rule_8a20a2d4bd7c_6 (e : Evidence) :
    review check_8a20a2d4bd7c_6 e = .supports ↔ e.scope check_8a20a2d4bd7c_6.lead = .yes ∧
      e.subject check_8a20a2d4bd7c_6.lead = .yes ∧ frameMatches check_8a20a2d4bd7c_6 e = .yes ∧ e.excepted = .no ∧
      found check_8a20a2d4bd7c_6 e true = true ∧ found check_8a20a2d4bd7c_6 e false = false :=
  support_iff check_8a20a2d4bd7c_6 e
example : tests check_8a20a2d4bd7c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三条（节选）　开发利用河流湖泊水资源和防治水害，应当全面规划、统筹兼顾、综合利用、讲求效益，服从防洪的总体安排，促进各项事业的发展。
主语或事项与履行记录
-/
def check_4345d7e6c99b_3 : Rule :=
  ⟨"开发利用河流湖泊水资源和防治水害，", .subject, "应当全面规划、统筹兼顾、综合利用、讲求效益，服从防洪的总体安排，促进各项事业的发展"⟩
theorem rule_4345d7e6c99b_3 (e : Evidence) :
    review check_4345d7e6c99b_3 e = .supports ↔ e.scope check_4345d7e6c99b_3.lead = .yes ∧
      e.subject check_4345d7e6c99b_3.lead = .yes ∧ frameMatches check_4345d7e6c99b_3 e = .yes ∧ e.excepted = .no ∧
      found check_4345d7e6c99b_3 e true = true ∧ found check_4345d7e6c99b_3 e false = false :=
  support_iff check_4345d7e6c99b_3 e
example : tests check_4345d7e6c99b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十六条（节选）　清障后的河道，应当立标定界，加强管理，保持行洪、输水畅通。
主语或事项与履行记录
-/
def check_4345d7e6c99b_26 : Rule :=
  ⟨"清障后的河道，", .subject, "应当立标定界，加强管理，保持行洪、输水畅通"⟩
theorem rule_4345d7e6c99b_26 (e : Evidence) :
    review check_4345d7e6c99b_26 e = .supports ↔ e.scope check_4345d7e6c99b_26.lead = .yes ∧
      e.subject check_4345d7e6c99b_26.lead = .yes ∧ frameMatches check_4345d7e6c99b_26 e = .yes ∧ e.excepted = .no ∧
      found check_4345d7e6c99b_26 e true = true ∧ found check_4345d7e6c99b_26 e false = false :=
  support_iff check_4345d7e6c99b_26 e
example : tests check_4345d7e6c99b_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十条（节选）　国家机关、公共服务机构以及公共场所和其他人员密集场所，应当在其管理或者经营区域内建设法治宣传教育设施，运用户外广告牌、电子显示屏、移动电视屏、公示宣传栏等设备设施，开展公益法治宣传教育。
主语或事项与履行记录
-/
def check_ac328a986f09_30 : Rule :=
  ⟨"国家机关、公共服务机构以及公共场所和其他人员密集场所，", .subject, "应当在其管理或者经营区域内建设法治宣传教育设施，运用户外广告牌、电子显示屏、移动电视屏、公示宣传栏等设备设施，开展公益法治宣传教育"⟩
theorem rule_ac328a986f09_30 (e : Evidence) :
    review check_ac328a986f09_30 e = .supports ↔ e.scope check_ac328a986f09_30.lead = .yes ∧
      e.subject check_ac328a986f09_30.lead = .yes ∧ frameMatches check_ac328a986f09_30 e = .yes ∧ e.excepted = .no ∧
      found check_ac328a986f09_30 e true = true ∧ found check_ac328a986f09_30 e false = false :=
  support_iff check_ac328a986f09_30 e
example : tests check_ac328a986f09_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十五条（节选）　开采矿产资源，必须遵守国家、自治区土地、草原、森林、环保、文物保护、水法等法律、法规。
主语或事项与履行记录
-/
def check_262cd64c1084_35 : Rule :=
  ⟨"开采矿产资源，", .subject, "必须遵守国家、自治区土地、草原、森林、环保、文物保护、水法等法律、法规"⟩
theorem rule_262cd64c1084_35 (e : Evidence) :
    review check_262cd64c1084_35 e = .supports ↔ e.scope check_262cd64c1084_35.lead = .yes ∧
      e.subject check_262cd64c1084_35.lead = .yes ∧ frameMatches check_262cd64c1084_35 e = .yes ∧ e.excepted = .no ∧
      found check_262cd64c1084_35 e true = true ∧ found check_262cd64c1084_35 e false = false :=
  support_iff check_262cd64c1084_35 e
example : tests check_262cd64c1084_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第四条（节选）　科协应当贯彻习近平新时代中国特色社会主义思想，铸牢中华民族共同体意识，践行社会主义核心价值观，开展爱国主义、民族团结、反分裂教育和马克思主义无神论教育，倡导尊重劳动、尊重知识、尊重人才、尊重创造的社会风尚，提高公民科学认知能力，在全社会营造崇尚科学、抵御极端的浓厚氛围。
主语或事项与履行记录
-/
def check_ea2f880d44ee_4 : Rule :=
  ⟨"科协", .subject, "应当贯彻习近平新时代中国特色社会主义思想，铸牢中华民族共同体意识，践行社会主义核心价值观，开展爱国主义、民族团结、反分裂教育和马克思主义无神论教育，倡导尊重劳动、尊重知识、尊重人才、尊重创造的社会风尚，提高公民科学认知能力，在全社会营造崇尚科学、抵御极端的浓厚氛围"⟩
theorem rule_ea2f880d44ee_4 (e : Evidence) :
    review check_ea2f880d44ee_4 e = .supports ↔ e.scope check_ea2f880d44ee_4.lead = .yes ∧
      e.subject check_ea2f880d44ee_4.lead = .yes ∧ frameMatches check_ea2f880d44ee_4 e = .yes ∧ e.excepted = .no ∧
      found check_ea2f880d44ee_4 e true = true ∧ found check_ea2f880d44ee_4 e false = false :=
  support_iff check_ea2f880d44ee_4 e
set_option maxRecDepth 4096 in
example : tests check_ea2f880d44ee_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二条（节选）　在自治区边境地区居住、通行、生产以及从事其他活动的组织和个人应当遵守本条例。
主语或事项与履行记录
-/
def check_a83d2f297a4a_2 : Rule :=
  ⟨"在自治区边境地区居住、通行、生产以及从事其他活动的组织和个人", .subject, "应当遵守本条例"⟩
theorem rule_a83d2f297a4a_2 (e : Evidence) :
    review check_a83d2f297a4a_2 e = .supports ↔ e.scope check_a83d2f297a4a_2.lead = .yes ∧
      e.subject check_a83d2f297a4a_2.lead = .yes ∧ frameMatches check_a83d2f297a4a_2 e = .yes ∧ e.excepted = .no ∧
      found check_a83d2f297a4a_2 e true = true ∧ found check_a83d2f297a4a_2 e false = false :=
  support_iff check_a83d2f297a4a_2 e
example : tests check_a83d2f297a4a_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第九条（节选）　新建、改建、扩建城市社区、独立工矿区、开发区、高等院校、大型集贸市场，应当规划和建设配套的提供邮政普遍服务的邮政设施。
主语或事项与履行记录
-/
def check_2a37d639f7de_9 : Rule :=
  ⟨"新建、改建、扩建城市社区、独立工矿区、开发区、高等院校、大型集贸市场，", .subject, "应当规划和建设配套的提供邮政普遍服务的邮政设施"⟩
theorem rule_2a37d639f7de_9 (e : Evidence) :
    review check_2a37d639f7de_9 e = .supports ↔ e.scope check_2a37d639f7de_9.lead = .yes ∧
      e.subject check_2a37d639f7de_9.lead = .yes ∧ frameMatches check_2a37d639f7de_9 e = .yes ∧ e.excepted = .no ∧
      found check_2a37d639f7de_9 e true = true ∧ found check_2a37d639f7de_9 e false = false :=
  support_iff check_2a37d639f7de_9 e
example : tests check_2a37d639f7de_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十八条（节选）　邮政企业向用户提供邮政普遍服务，应当执行国家规定的标准。
主语或事项与履行记录
-/
def check_2a37d639f7de_18 : Rule :=
  ⟨"邮政企业向用户提供邮政普遍服务，", .subject, "应当执行国家规定的标准"⟩
theorem rule_2a37d639f7de_18 (e : Evidence) :
    review check_2a37d639f7de_18 e = .supports ↔ e.scope check_2a37d639f7de_18.lead = .yes ∧
      e.subject check_2a37d639f7de_18.lead = .yes ∧ frameMatches check_2a37d639f7de_18 e = .yes ∧ e.excepted = .no ∧
      found check_2a37d639f7de_18 e true = true ∧ found check_2a37d639f7de_18 e false = false :=
  support_iff check_2a37d639f7de_18 e
example : tests check_2a37d639f7de_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十四条（节选）　快递企业办理快递业务，应当使用符合国家标准的快递封套、包装袋、包装箱等快递封装用品。
主语或事项与履行记录
-/
def check_2a37d639f7de_34 : Rule :=
  ⟨"快递企业办理快递业务，", .subject, "应当使用符合国家标准的快递封套、包装袋、包装箱等快递封装用品"⟩
theorem rule_2a37d639f7de_34 (e : Evidence) :
    review check_2a37d639f7de_34 e = .supports ↔ e.scope check_2a37d639f7de_34.lead = .yes ∧
      e.subject check_2a37d639f7de_34.lead = .yes ∧ frameMatches check_2a37d639f7de_34 e = .yes ∧ e.excepted = .no ∧
      found check_2a37d639f7de_34 e true = true ∧ found check_2a37d639f7de_34 e false = false :=
  support_iff check_2a37d639f7de_34 e
example : tests check_2a37d639f7de_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十六条（节选）　采集自治区重点保护野生植物的单位或者个人，应当取得采集证。
主语或事项与履行记录
-/
def check_e2f21b789202_16 : Rule :=
  ⟨"采集自治区重点保护野生植物的单位或者个人，", .subject, "应当取得采集证"⟩
theorem rule_e2f21b789202_16 (e : Evidence) :
    review check_e2f21b789202_16 e = .supports ↔ e.scope check_e2f21b789202_16.lead = .yes ∧
      e.subject check_e2f21b789202_16.lead = .yes ∧ frameMatches check_e2f21b789202_16 e = .yes ∧ e.excepted = .no ∧
      found check_e2f21b789202_16 e true = true ∧ found check_e2f21b789202_16 e false = false :=
  support_iff check_e2f21b789202_16 e
example : tests check_e2f21b789202_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第五条（节选）　推进集体协商工作，应当建立健全党委领导、政府负责、社会协同、职工和用人单位共同参与的工作机制。
主语或事项与履行记录
-/
def check_505ecf508649_5 : Rule :=
  ⟨"推进集体协商工作，", .subject, "应当建立健全党委领导、政府负责、社会协同、职工和用人单位共同参与的工作机制"⟩
theorem rule_505ecf508649_5 (e : Evidence) :
    review check_505ecf508649_5 e = .supports ↔ e.scope check_505ecf508649_5.lead = .yes ∧
      e.subject check_505ecf508649_5.lead = .yes ∧ frameMatches check_505ecf508649_5 e = .yes ∧ e.excepted = .no ∧
      found check_505ecf508649_5 e true = true ∧ found check_505ecf508649_5 e false = false :=
  support_iff check_505ecf508649_5 e
example : tests check_505ecf508649_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十八条（节选）　企业设立的劳动争议调解委员会，应当由劳动者代表、工会代表和企业行政代表组成。
主语或事项与履行记录
-/
def check_f13fb516ab1d_18 : Rule :=
  ⟨"企业设立的劳动争议调解委员会，", .subject, "应当由劳动者代表、工会代表和企业行政代表组成"⟩
theorem rule_f13fb516ab1d_18 (e : Evidence) :
    review check_f13fb516ab1d_18 e = .supports ↔ e.scope check_f13fb516ab1d_18.lead = .yes ∧
      e.subject check_f13fb516ab1d_18.lead = .yes ∧ frameMatches check_f13fb516ab1d_18 e = .yes ∧ e.excepted = .no ∧
      found check_f13fb516ab1d_18 e true = true ∧ found check_f13fb516ab1d_18 e false = false :=
  support_iff check_f13fb516ab1d_18 e
example : tests check_f13fb516ab1d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩应当诚信自律，守法经营，对社会和公众负责。
主语或事项与履行记录
-/
def check_60dd0b435128_10 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩", .subject, "应当诚信自律，守法经营，对社会和公众负责"⟩
theorem rule_60dd0b435128_10 (e : Evidence) :
    review check_60dd0b435128_10 e = .supports ↔ e.scope check_60dd0b435128_10.lead = .yes ∧
      e.subject check_60dd0b435128_10.lead = .yes ∧ frameMatches check_60dd0b435128_10 e = .yes ∧ e.excepted = .no ∧
      found check_60dd0b435128_10 e true = true ∧ found check_60dd0b435128_10 e false = false :=
  support_iff check_60dd0b435128_10 e
example : tests check_60dd0b435128_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十二条（节选）　管委会应当建立政务服务中心，集中办理政务服务事项，优化行政许可和服务流程，推行一个窗口受理、集中办理、限时办结，为投资者提供优质、便捷服务。
主语或事项与履行记录
-/
def check_5e04ada246c0_12 : Rule :=
  ⟨"管委会", .subject, "应当建立政务服务中心，集中办理政务服务事项，优化行政许可和服务流程，推行一个窗口受理、集中办理、限时办结，为投资者提供优质、便捷服务"⟩
theorem rule_5e04ada246c0_12 (e : Evidence) :
    review check_5e04ada246c0_12 e = .supports ↔ e.scope check_5e04ada246c0_12.lead = .yes ∧
      e.subject check_5e04ada246c0_12.lead = .yes ∧ frameMatches check_5e04ada246c0_12 e = .yes ∧ e.excepted = .no ∧
      found check_5e04ada246c0_12 e true = true ∧ found check_5e04ada246c0_12 e false = false :=
  support_iff check_5e04ada246c0_12 e
example : tests check_5e04ada246c0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
