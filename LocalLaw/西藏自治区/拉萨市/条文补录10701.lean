import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三条（节选）　常务委员会审议议案、决定重大事项，应当坚持民主集中制原则，充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_53f650789672_3 : Rule :=
  ⟨"常务委员会审议议案、决定重大事项，", .subject, "应当坚持民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_53f650789672_3 (e : Evidence) :
    review check_53f650789672_3 e = .supports ↔ e.scope check_53f650789672_3.lead = .yes ∧
      e.subject check_53f650789672_3.lead = .yes ∧ frameMatches check_53f650789672_3 e = .yes ∧ e.excepted = .no ∧
      found check_53f650789672_3 e true = true ∧ found check_53f650789672_3 e false = false :=
  support_iff check_53f650789672_3 e
example : tests check_53f650789672_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三条（节选）　市人民代表大会会议审议议案，决定事项，进行选举、罢免、任命，应当充分发扬民主，实行民主集中制的原则。
主语或事项与履行记录
-/
def check_ebd26707a46a_3 : Rule :=
  ⟨"市人民代表大会会议审议议案，决定事项，进行选举、罢免、任命，", .subject, "应当充分发扬民主，实行民主集中制的原则"⟩
theorem rule_ebd26707a46a_3 (e : Evidence) :
    review check_ebd26707a46a_3 e = .supports ↔ e.scope check_ebd26707a46a_3.lead = .yes ∧
      e.subject check_ebd26707a46a_3.lead = .yes ∧ frameMatches check_ebd26707a46a_3 e = .yes ∧ e.excepted = .no ∧
      found check_ebd26707a46a_3 e true = true ∧ found check_ebd26707a46a_3 e false = false :=
  support_iff check_ebd26707a46a_3 e
example : tests check_ebd26707a46a_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第五十二条（节选）　代表在市人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_ebd26707a46a_52 : Rule :=
  ⟨"代表在市人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_ebd26707a46a_52 (e : Evidence) :
    review check_ebd26707a46a_52 e = .supports ↔ e.scope check_ebd26707a46a_52.lead = .yes ∧
      e.subject check_ebd26707a46a_52.lead = .yes ∧ frameMatches check_ebd26707a46a_52 e = .yes ∧ e.excepted = .no ∧
      found check_ebd26707a46a_52 e true = true ∧ found check_ebd26707a46a_52 e false = false :=
  support_iff check_ebd26707a46a_52 e
example : tests check_ebd26707a46a_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四十八条（节选）　各类文化和旅游行业协会、组织应当在文化和旅游主管部门指导下发挥宣传、引导、服务和协调作用，制定行业经营规范和服务标准，强化行业自律，规范市场竞争，调解旅游纠纷，促进行业诚信体系建设。
主语或事项与履行记录
-/
def check_f15b0f499e32_48 : Rule :=
  ⟨"各类文化和旅游行业协会、组织", .subject, "应当在文化和旅游主管部门指导下发挥宣传、引导、服务和协调作用，制定行业经营规范和服务标准，强化行业自律，规范市场竞争，调解旅游纠纷，促进行业诚信体系建设"⟩
theorem rule_f15b0f499e32_48 (e : Evidence) :
    review check_f15b0f499e32_48 e = .supports ↔ e.scope check_f15b0f499e32_48.lead = .yes ∧
      e.subject check_f15b0f499e32_48.lead = .yes ∧ frameMatches check_f15b0f499e32_48 e = .yes ∧ e.excepted = .no ∧
      found check_f15b0f499e32_48 e true = true ∧ found check_f15b0f499e32_48 e false = false :=
  support_iff check_f15b0f499e32_48 e
example : tests check_f15b0f499e32_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十二条（节选）　村庄建设应当因地制宜、集约节约用地，尊重农牧民意愿，优先使用原有住宅用地、空闲地、荒地，科学合理布局，方便农牧民生产生活。
主语或事项与履行记录
-/
def check_b75d8a82e50c_12 : Rule :=
  ⟨"村庄建设", .subject, "应当因地制宜、集约节约用地，尊重农牧民意愿，优先使用原有住宅用地、空闲地、荒地，科学合理布局，方便农牧民生产生活"⟩
theorem rule_b75d8a82e50c_12 (e : Evidence) :
    review check_b75d8a82e50c_12 e = .supports ↔ e.scope check_b75d8a82e50c_12.lead = .yes ∧
      e.subject check_b75d8a82e50c_12.lead = .yes ∧ frameMatches check_b75d8a82e50c_12 e = .yes ∧ e.excepted = .no ∧
      found check_b75d8a82e50c_12 e true = true ∧ found check_b75d8a82e50c_12 e false = false :=
  support_iff check_b75d8a82e50c_12 e
example : tests check_b75d8a82e50c_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第三条（节选）　推进民族团结进步事业，应当以习近平新时代中国特色社会主义思想特别是习近平总书记关于加强和改进民族工作的重要思想为指导，以铸牢中华民族共同体意识为主线，以社会主义核心价值观为引领，以加强各民族交往交流交融为途径，增强各族群众对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族共同团结奋斗、共同繁荣发展。
主语或事项与履行记录
-/
def check_aab9b8466081_3 : Rule :=
  ⟨"推进民族团结进步事业，", .subject, "应当以习近平新时代中国特色社会主义思想特别是习近平总书记关于加强和改进民族工作的重要思想为指导，以铸牢中华民族共同体意识为主线，以社会主义核心价值观为引领，以加强各民族交往交流交融为途径，增强各族群众对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族共同团结奋斗、共同繁荣发展"⟩
theorem rule_aab9b8466081_3 (e : Evidence) :
    review check_aab9b8466081_3 e = .supports ↔ e.scope check_aab9b8466081_3.lead = .yes ∧
      e.subject check_aab9b8466081_3.lead = .yes ∧ frameMatches check_aab9b8466081_3 e = .yes ∧ e.excepted = .no ∧
      found check_aab9b8466081_3 e true = true ∧ found check_aab9b8466081_3 e false = false :=
  support_iff check_aab9b8466081_3 e
set_option maxRecDepth 4096 in
example : tests check_aab9b8466081_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第二十三条（节选）　凡申请取水的单位和个人，应当将取水用途、数量、取水方式、节水措施、计量设备等有关技术资料和实施方案，按分级管理权限报市、县（区）水主管部门审批。
主语或事项与履行记录
-/
def check_d3f1b09438f5_23 : Rule :=
  ⟨"凡申请取水的单位和个人，", .subject, "应当将取水用途、数量、取水方式、节水措施、计量设备等有关技术资料和实施方案，按分级管理权限报市、县（区）水主管部门审批"⟩
theorem rule_d3f1b09438f5_23 (e : Evidence) :
    review check_d3f1b09438f5_23 e = .supports ↔ e.scope check_d3f1b09438f5_23.lead = .yes ∧
      e.subject check_d3f1b09438f5_23.lead = .yes ∧ frameMatches check_d3f1b09438f5_23 e = .yes ∧ e.excepted = .no ∧
      found check_d3f1b09438f5_23 e true = true ∧ found check_d3f1b09438f5_23 e false = false :=
  support_iff check_d3f1b09438f5_23 e
example : tests check_d3f1b09438f5_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十三条（节选）　建设项目单位在编制建设项目可行性研究报告或者项目申请报告时应当包含海绵设施建设内容。
办理场合与履行记录
-/
def check_f4b7430b8971_13 : Rule :=
  ⟨"建设项目单位在编制建设项目可行性研究报告或者项目申请报告时", .event, "应当包含海绵设施建设内容"⟩
theorem rule_f4b7430b8971_13 (e : Evidence) :
    review check_f4b7430b8971_13 e = .supports ↔ e.scope check_f4b7430b8971_13.lead = .yes ∧
      e.subject check_f4b7430b8971_13.lead = .yes ∧ frameMatches check_f4b7430b8971_13 e = .yes ∧ e.excepted = .no ∧
      found check_f4b7430b8971_13 e true = true ∧ found check_f4b7430b8971_13 e false = false :=
  support_iff check_f4b7430b8971_13 e
example : tests check_f4b7430b8971_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
