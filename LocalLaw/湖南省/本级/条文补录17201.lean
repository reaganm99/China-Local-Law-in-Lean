import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第十二条（节选）　国家、省级重大科技攻关项目，需要适当扩大试验面积的，应当事先报省人民政府农业农村、林业主管部门备案。
明确要求的前件与履行记录
-/
def check_9e61bd5e16bb_12 : Rule :=
  ⟨"国家、省级重大科技攻关项目，需要适当扩大试验面积的，", .condition, "应当事先报省人民政府农业农村、林业主管部门备案"⟩
theorem rule_9e61bd5e16bb_12 (e : Evidence) :
    review check_9e61bd5e16bb_12 e = .supports ↔ e.scope check_9e61bd5e16bb_12.lead = .yes ∧
      e.subject check_9e61bd5e16bb_12.lead = .yes ∧ frameMatches check_9e61bd5e16bb_12 e = .yes ∧ e.excepted = .no ∧
      found check_9e61bd5e16bb_12 e true = true ∧ found check_9e61bd5e16bb_12 e false = false :=
  support_iff check_9e61bd5e16bb_12 e
example : tests check_9e61bd5e16bb_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十九条（节选）　从本省行政区域外引进用于饲养、销售的非种用、非乳用动物，货主或者承运人应当在动物到达输入地前一日向输入地动物卫生监督机构报告；
明确要求的主语或事项与履行记录
-/
def check_44f9854dd5e5_19 : Rule :=
  ⟨"从本省行政区域外引进用于饲养、销售的非种用、非乳用动物，货主或者承运人", .subject, "应当在动物到达输入地前一日向输入地动物卫生监督机构报告"⟩
theorem rule_44f9854dd5e5_19 (e : Evidence) :
    review check_44f9854dd5e5_19 e = .supports ↔ e.scope check_44f9854dd5e5_19.lead = .yes ∧
      e.subject check_44f9854dd5e5_19.lead = .yes ∧ frameMatches check_44f9854dd5e5_19 e = .yes ∧ e.excepted = .no ∧
      found check_44f9854dd5e5_19 e true = true ∧ found check_44f9854dd5e5_19 e false = false :=
  support_iff check_44f9854dd5e5_19 e
example : tests check_44f9854dd5e5_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第十九条（节选）　从事石油贮存（含输油管、储油罐、加油站等）、洗染以及车船修理、保养、清洗等活动的单位和个人，应当使用合格产品，并对油品、溶剂等化学品贮存和运输设施进行定期维护和检测，防止油品、溶剂等化学品泄漏、挥发造成土壤和地下水污染。
明确要求的主语或事项与履行记录
-/
def check_08778ddacb4f_19 : Rule :=
  ⟨"从事石油贮存（含输油管、储油罐、加油站等）、洗染以及车船修理、保养、清洗等活动的单位和个人，", .subject, "应当使用合格产品，并对油品、溶剂等化学品贮存和运输设施进行定期维护和检测，防止油品、溶剂等化学品泄漏、挥发造成土壤和地下水污染"⟩
theorem rule_08778ddacb4f_19 (e : Evidence) :
    review check_08778ddacb4f_19 e = .supports ↔ e.scope check_08778ddacb4f_19.lead = .yes ∧
      e.subject check_08778ddacb4f_19.lead = .yes ∧ frameMatches check_08778ddacb4f_19 e = .yes ∧ e.excepted = .no ∧
      found check_08778ddacb4f_19 e true = true ∧ found check_08778ddacb4f_19 e false = false :=
  support_iff check_08778ddacb4f_19 e
example : tests check_08778ddacb4f_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第五条（节选）　家庭、学校、社会、政府应当对未成年人进行食品、交通、消防、禁毒和防溺水等方面的安全知识教育，及时排除伤害未成年人的安全隐患，共同做好未成年人安全事故预防。
明确要求的主语或事项与履行记录
-/
def check_b35fcc6b4aaa_5 : Rule :=
  ⟨"家庭、学校、社会、政府", .subject, "应当对未成年人进行食品、交通、消防、禁毒和防溺水等方面的安全知识教育，及时排除伤害未成年人的安全隐患，共同做好未成年人安全事故预防"⟩
theorem rule_b35fcc6b4aaa_5 (e : Evidence) :
    review check_b35fcc6b4aaa_5 e = .supports ↔ e.scope check_b35fcc6b4aaa_5.lead = .yes ∧
      e.subject check_b35fcc6b4aaa_5.lead = .yes ∧ frameMatches check_b35fcc6b4aaa_5 e = .yes ∧ e.excepted = .no ∧
      found check_b35fcc6b4aaa_5 e true = true ∧ found check_b35fcc6b4aaa_5 e false = false :=
  support_iff check_b35fcc6b4aaa_5 e
example : tests check_b35fcc6b4aaa_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第六条（节选）　对在火灾预防、火灾扑救、应急救援或者消防科技研究等工作中做出突出贡献的单位或者个人，人民政府或者有关部门应当给予表彰、奖励。
明确要求的主语或事项与履行记录
-/
def check_043552042f00_6 : Rule :=
  ⟨"对在火灾预防、火灾扑救、应急救援或者消防科技研究等工作中做出突出贡献的单位或者个人，人民政府或者有关部门", .subject, "应当给予表彰、奖励"⟩
theorem rule_043552042f00_6 (e : Evidence) :
    review check_043552042f00_6 e = .supports ↔ e.scope check_043552042f00_6.lead = .yes ∧
      e.subject check_043552042f00_6.lead = .yes ∧ frameMatches check_043552042f00_6 e = .yes ∧ e.excepted = .no ∧
      found check_043552042f00_6 e true = true ∧ found check_043552042f00_6 e false = false :=
  support_iff check_043552042f00_6 e
example : tests check_043552042f00_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第十一条（节选）　工会、共青团、妇联应当会同村（居）民委员会等基层组织结合当地实际开展家庭禁毒宣传教育，增强家庭和青少年的禁毒意识。
明确要求的主语或事项与履行记录
-/
def check_796b1feae33f_11 : Rule :=
  ⟨"工会、共青团、妇联", .subject, "应当会同村（居）民委员会等基层组织结合当地实际开展家庭禁毒宣传教育，增强家庭和青少年的禁毒意识"⟩
theorem rule_796b1feae33f_11 (e : Evidence) :
    review check_796b1feae33f_11 e = .supports ↔ e.scope check_796b1feae33f_11.lead = .yes ∧
      e.subject check_796b1feae33f_11.lead = .yes ∧ frameMatches check_796b1feae33f_11 e = .yes ∧ e.excepted = .no ∧
      found check_796b1feae33f_11 e true = true ∧ found check_796b1feae33f_11 e false = false :=
  support_iff check_796b1feae33f_11 e
example : tests check_796b1feae33f_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门、有关单位应当为专业应急救援人员购买人身意外伤害保险，减少应急救援人员的人身风险。
明确要求的主语或事项与履行记录
-/
def check_29affa43c86a_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门、有关单位", .subject, "应当为专业应急救援人员购买人身意外伤害保险，减少应急救援人员的人身风险"⟩
theorem rule_29affa43c86a_27 (e : Evidence) :
    review check_29affa43c86a_27 e = .supports ↔ e.scope check_29affa43c86a_27.lead = .yes ∧
      e.subject check_29affa43c86a_27.lead = .yes ∧ frameMatches check_29affa43c86a_27 e = .yes ∧ e.excepted = .no ∧
      found check_29affa43c86a_27 e true = true ∧ found check_29affa43c86a_27 e false = false :=
  support_iff check_29affa43c86a_27 e
example : tests check_29affa43c86a_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第四十条（节选）　发生交通事故后，警告标志应当设置在事故车辆来车方向一百五十米以外。
明确要求的办理场合与履行记录
-/
def check_bd2f37a387fe_40 : Rule :=
  ⟨"发生交通事故后，警告标志", .event, "应当设置在事故车辆来车方向一百五十米以外"⟩
theorem rule_bd2f37a387fe_40 (e : Evidence) :
    review check_bd2f37a387fe_40 e = .supports ↔ e.scope check_bd2f37a387fe_40.lead = .yes ∧
      e.subject check_bd2f37a387fe_40.lead = .yes ∧ frameMatches check_bd2f37a387fe_40 e = .yes ∧ e.excepted = .no ∧
      found check_bd2f37a387fe_40 e true = true ∧ found check_bd2f37a387fe_40 e false = false :=
  support_iff check_bd2f37a387fe_40 e
example : tests check_bd2f37a387fe_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三十一条（节选）　承担建筑施工意外伤害保险的单位，应当直接或者通过建筑施工安全生产中介服务机构、建筑行业协会，为施工单位提供安全生产风险管理、人员培训和安全技术咨询等服务。
明确要求的主语或事项与履行记录
-/
def check_c7d028f60503_31 : Rule :=
  ⟨"承担建筑施工意外伤害保险的单位，", .subject, "应当直接或者通过建筑施工安全生产中介服务机构、建筑行业协会，为施工单位提供安全生产风险管理、人员培训和安全技术咨询等服务"⟩
theorem rule_c7d028f60503_31 (e : Evidence) :
    review check_c7d028f60503_31 e = .supports ↔ e.scope check_c7d028f60503_31.lead = .yes ∧
      e.subject check_c7d028f60503_31.lead = .yes ∧ frameMatches check_c7d028f60503_31 e = .yes ∧ e.excepted = .no ∧
      found check_c7d028f60503_31 e true = true ∧ found check_c7d028f60503_31 e false = false :=
  support_iff check_c7d028f60503_31 e
example : tests check_c7d028f60503_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十三条（节选）　县级以上人民政府林业主管部门应当制定林业生物灾害应急预案，经本级人民政府批准后发布。
明确要求的主语或事项与履行记录
-/
def check_0dada6e1046a_23 : Rule :=
  ⟨"县级以上人民政府林业主管部门", .subject, "应当制定林业生物灾害应急预案，经本级人民政府批准后发布"⟩
theorem rule_0dada6e1046a_23 (e : Evidence) :
    review check_0dada6e1046a_23 e = .supports ↔ e.scope check_0dada6e1046a_23.lead = .yes ∧
      e.subject check_0dada6e1046a_23.lead = .yes ∧ frameMatches check_0dada6e1046a_23 e = .yes ∧ e.excepted = .no ∧
      found check_0dada6e1046a_23 e true = true ∧ found check_0dada6e1046a_23 e false = false :=
  support_iff check_0dada6e1046a_23 e
example : tests check_0dada6e1046a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第十六条（节选）　杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的药品、工具应当按照国家有关规定严格管理。
明确要求的主语或事项与履行记录
-/
def check_e37cac71110d_16 : Rule :=
  ⟨"杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的药品、工具", .subject, "应当按照国家有关规定严格管理"⟩
theorem rule_e37cac71110d_16 (e : Evidence) :
    review check_e37cac71110d_16 e = .supports ↔ e.scope check_e37cac71110d_16.lead = .yes ∧
      e.subject check_e37cac71110d_16.lead = .yes ∧ frameMatches check_e37cac71110d_16 e = .yes ∧ e.excepted = .no ∧
      found check_e37cac71110d_16 e true = true ∧ found check_e37cac71110d_16 e false = false :=
  support_iff check_e37cac71110d_16 e
example : tests check_e37cac71110d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第三十九条（节选）　电梯、压力容器等特种设备和消防器材、设施应当委托具备专业资质的检测机构进行定期检验检测，委托具备专业资质的维护保养机构负责日常维护、保养。
明确要求的主语或事项与履行记录
-/
def check_f6cb45b649f8_39 : Rule :=
  ⟨"电梯、压力容器等特种设备和消防器材、设施", .subject, "应当委托具备专业资质的检测机构进行定期检验检测，委托具备专业资质的维护保养机构负责日常维护、保养"⟩
theorem rule_f6cb45b649f8_39 (e : Evidence) :
    review check_f6cb45b649f8_39 e = .supports ↔ e.scope check_f6cb45b649f8_39.lead = .yes ∧
      e.subject check_f6cb45b649f8_39.lead = .yes ∧ frameMatches check_f6cb45b649f8_39 e = .yes ∧ e.excepted = .no ∧
      found check_f6cb45b649f8_39 e true = true ∧ found check_f6cb45b649f8_39 e false = false :=
  support_iff check_f6cb45b649f8_39 e
example : tests check_f6cb45b649f8_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三十一条（节选）　省级风景名胜区内修建缆车、索道等重大建设工程的选址方案，应当报省人民政府林业主管部门核准，其初步设计报省人民政府住房和城乡建设主管部门审批。
明确要求的主语或事项与履行记录
-/
def check_5c502569772d_31 : Rule :=
  ⟨"省级风景名胜区内修建缆车、索道等重大建设工程的选址方案，", .subject, "应当报省人民政府林业主管部门核准，其初步设计报省人民政府住房和城乡建设主管部门审批"⟩
theorem rule_5c502569772d_31 (e : Evidence) :
    review check_5c502569772d_31 e = .supports ↔ e.scope check_5c502569772d_31.lead = .yes ∧
      e.subject check_5c502569772d_31.lead = .yes ∧ frameMatches check_5c502569772d_31 e = .yes ∧ e.excepted = .no ∧
      found check_5c502569772d_31 e true = true ∧ found check_5c502569772d_31 e false = false :=
  support_iff check_5c502569772d_31 e
example : tests check_5c502569772d_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
