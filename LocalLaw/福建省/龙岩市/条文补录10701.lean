import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第六条（节选）　城市绿化应当四季常绿、四季有花，保护和利用原有山体、湿地和历史文化遗址等自然、人文资源，形成有当地历史文化和地域特色的生态园林，提高城市绿化的文化品位和内涵。
主语或事项与履行记录
-/
def check_27b322dc3cb1_6 : Rule :=
  ⟨"城市绿化", .subject, "应当四季常绿、四季有花，保护和利用原有山体、湿地和历史文化遗址等自然、人文资源，形成有当地历史文化和地域特色的生态园林，提高城市绿化的文化品位和内涵"⟩
theorem rule_27b322dc3cb1_6 (e : Evidence) :
    review check_27b322dc3cb1_6 e = .supports ↔ e.scope check_27b322dc3cb1_6.lead = .yes ∧
      e.subject check_27b322dc3cb1_6.lead = .yes ∧ frameMatches check_27b322dc3cb1_6 e = .yes ∧ e.excepted = .no ∧
      found check_27b322dc3cb1_6 e true = true ∧ found check_27b322dc3cb1_6 e false = false :=
  support_iff check_27b322dc3cb1_6 e
example : tests check_27b322dc3cb1_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第十八条（节选）　奇和洞遗址的旅游开发，应当在符合奇和洞遗址保护规划的前提下，挖掘遗址文化内涵，突出特色，促进遗址保护和文化旅游融合发展。
主语或事项与履行记录
-/
def check_dc40a8f26159_18 : Rule :=
  ⟨"奇和洞遗址的旅游开发，", .subject, "应当在符合奇和洞遗址保护规划的前提下，挖掘遗址文化内涵，突出特色，促进遗址保护和文化旅游融合发展"⟩
theorem rule_dc40a8f26159_18 (e : Evidence) :
    review check_dc40a8f26159_18 e = .supports ↔ e.scope check_dc40a8f26159_18.lead = .yes ∧
      e.subject check_dc40a8f26159_18.lead = .yes ∧ frameMatches check_dc40a8f26159_18 e = .yes ∧ e.excepted = .no ∧
      found check_dc40a8f26159_18 e true = true ∧ found check_dc40a8f26159_18 e false = false :=
  support_iff check_dc40a8f26159_18 e
example : tests check_dc40a8f26159_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第四条（节选）　实施河长制，应当坚持党政领导、统筹协调、公众参与、属地管理、强化监督、严格考核的原则，促进河湖水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复，维护河湖健康生命，实现河湖功能的永续利用。
主语或事项与履行记录
-/
def check_7a4ff55686e5_4 : Rule :=
  ⟨"实施河长制，", .subject, "应当坚持党政领导、统筹协调、公众参与、属地管理、强化监督、严格考核的原则，促进河湖水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复，维护河湖健康生命，实现河湖功能的永续利用"⟩
theorem rule_7a4ff55686e5_4 (e : Evidence) :
    review check_7a4ff55686e5_4 e = .supports ↔ e.scope check_7a4ff55686e5_4.lead = .yes ∧
      e.subject check_7a4ff55686e5_4.lead = .yes ∧ frameMatches check_7a4ff55686e5_4 e = .yes ∧ e.excepted = .no ∧
      found check_7a4ff55686e5_4 e true = true ∧ found check_7a4ff55686e5_4 e false = false :=
  support_iff check_7a4ff55686e5_4 e
example : tests check_7a4ff55686e5_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第三条（节选）　汀江流域生态保护和高质量发展，应当坚持政府主导、社会参与，生态优先、绿色发展，因地制宜、分类施策，统筹谋划、协同推进的原则。
主语或事项与履行记录
-/
def check_e2176cbef33e_3 : Rule :=
  ⟨"汀江流域生态保护和高质量发展，", .subject, "应当坚持政府主导、社会参与，生态优先、绿色发展，因地制宜、分类施策，统筹谋划、协同推进的原则"⟩
theorem rule_e2176cbef33e_3 (e : Evidence) :
    review check_e2176cbef33e_3 e = .supports ↔ e.scope check_e2176cbef33e_3.lead = .yes ∧
      e.subject check_e2176cbef33e_3.lead = .yes ∧ frameMatches check_e2176cbef33e_3 e = .yes ∧ e.excepted = .no ∧
      found check_e2176cbef33e_3 e true = true ∧ found check_e2176cbef33e_3 e false = false :=
  support_iff check_e2176cbef33e_3 e
example : tests check_e2176cbef33e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第十六条（节选）　城市老城区的海绵城市建设，应当结合城镇棚户区和城乡危房改造、老旧小区有机更新、黑臭水体以及易积易涝点治理、管线入地、绿化硬化综合整治等工程建设，按照海绵城市专项规划和建设技术导则标准要求，分期分批进行改造，重点解决城市内涝、黑臭水体、合流排水系统溢流污染、再生水及雨水资源化利用率低、水资源丰枯矛盾等问题。
主语或事项与履行记录
-/
def check_3b8c7ecd69cf_16 : Rule :=
  ⟨"城市老城区的海绵城市建设，", .subject, "应当结合城镇棚户区和城乡危房改造、老旧小区有机更新、黑臭水体以及易积易涝点治理、管线入地、绿化硬化综合整治等工程建设，按照海绵城市专项规划和建设技术导则标准要求，分期分批进行改造，重点解决城市内涝、黑臭水体、合流排水系统溢流污染、再生水及雨水资源化利用率低、水资源丰枯矛盾等问题"⟩
theorem rule_3b8c7ecd69cf_16 (e : Evidence) :
    review check_3b8c7ecd69cf_16 e = .supports ↔ e.scope check_3b8c7ecd69cf_16.lead = .yes ∧
      e.subject check_3b8c7ecd69cf_16.lead = .yes ∧ frameMatches check_3b8c7ecd69cf_16 e = .yes ∧ e.excepted = .no ∧
      found check_3b8c7ecd69cf_16 e true = true ∧ found check_3b8c7ecd69cf_16 e false = false :=
  support_iff check_3b8c7ecd69cf_16 e
set_option maxRecDepth 4096 in
example : tests check_3b8c7ecd69cf_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十九条（节选）　县、乡（镇）人民政府应当聘请人大代表、政协委员、有关专家和社会组织成员、志愿者代表等热心公益人士担任水土流失区生态文明建设监督员，对水土流失生态文明建设进行监督。
主语或事项与履行记录
-/
def check_02ca895d971c_39 : Rule :=
  ⟨"县、乡（镇）人民政府", .subject, "应当聘请人大代表、政协委员、有关专家和社会组织成员、志愿者代表等热心公益人士担任水土流失区生态文明建设监督员，对水土流失生态文明建设进行监督"⟩
theorem rule_02ca895d971c_39 (e : Evidence) :
    review check_02ca895d971c_39 e = .supports ↔ e.scope check_02ca895d971c_39.lead = .yes ∧
      e.subject check_02ca895d971c_39.lead = .yes ∧ frameMatches check_02ca895d971c_39 e = .yes ∧ e.excepted = .no ∧
      found check_02ca895d971c_39 e true = true ∧ found check_02ca895d971c_39 e false = false :=
  support_iff check_02ca895d971c_39 e
example : tests check_02ca895d971c_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
