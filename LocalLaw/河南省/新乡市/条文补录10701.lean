import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十四条（节选）　市、县（市、区）文物行政主管部门应当支持、指导社会力量参与不可移动文物保护。
主语或事项与履行记录
-/
def check_0b76e1a64b9a_24 : Rule :=
  ⟨"市、县（市、区）文物行政主管部门", .subject, "应当支持、指导社会力量参与不可移动文物保护"⟩
theorem rule_0b76e1a64b9a_24 (e : Evidence) :
    review check_0b76e1a64b9a_24 e = .supports ↔ e.scope check_0b76e1a64b9a_24.lead = .yes ∧
      e.subject check_0b76e1a64b9a_24.lead = .yes ∧ frameMatches check_0b76e1a64b9a_24 e = .yes ∧ e.excepted = .no ∧
      found check_0b76e1a64b9a_24 e true = true ∧ found check_0b76e1a64b9a_24 e false = false :=
  support_iff check_0b76e1a64b9a_24 e
example : tests check_0b76e1a64b9a_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第九条（节选）　县（市）、区住房城乡建设部门应当会同自然资源和规划、文化和旅游、农业农村、财政等部门，做好传统村落普查工作，登记村落基本信息、村域环境、传统村落选址与格局、传统建筑、历史环境要素、非物质文化遗产、文献资料、保护与发展基础资料等内容，按照一村一档、一户一档要求建立传统村落档案和传统建筑档案，并实行动态管理。
主语或事项与履行记录
-/
def check_1cb0576e86c9_9 : Rule :=
  ⟨"县（市）、区住房城乡建设部门", .subject, "应当会同自然资源和规划、文化和旅游、农业农村、财政等部门，做好传统村落普查工作，登记村落基本信息、村域环境、传统村落选址与格局、传统建筑、历史环境要素、非物质文化遗产、文献资料、保护与发展基础资料等内容，按照一村一档、一户一档要求建立传统村落档案和传统建筑档案，并实行动态管理"⟩
theorem rule_1cb0576e86c9_9 (e : Evidence) :
    review check_1cb0576e86c9_9 e = .supports ↔ e.scope check_1cb0576e86c9_9.lead = .yes ∧
      e.subject check_1cb0576e86c9_9.lead = .yes ∧ frameMatches check_1cb0576e86c9_9 e = .yes ∧ e.excepted = .no ∧
      found check_1cb0576e86c9_9 e true = true ∧ found check_1cb0576e86c9_9 e false = false :=
  support_iff check_1cb0576e86c9_9 e
set_option maxRecDepth 4096 in
example : tests check_1cb0576e86c9_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第六条（节选）　卫河流域各级河长应当分级分段负责卫河干流及其共产主义渠等支流的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。
主语或事项与履行记录
-/
def check_83843349cb10_6 : Rule :=
  ⟨"卫河流域各级河长", .subject, "应当分级分段负责卫河干流及其共产主义渠等支流的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作"⟩
theorem rule_83843349cb10_6 (e : Evidence) :
    review check_83843349cb10_6 e = .supports ↔ e.scope check_83843349cb10_6.lead = .yes ∧
      e.subject check_83843349cb10_6.lead = .yes ∧ frameMatches check_83843349cb10_6 e = .yes ∧ e.excepted = .no ∧
      found check_83843349cb10_6 e true = true ∧ found check_83843349cb10_6 e false = false :=
  support_iff check_83843349cb10_6 e
example : tests check_83843349cb10_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第三十六条（节选）　户外广告设置专项规划、户外广告设置导则，市、县（市）城市管理行政主管部门应当在本条例实施前编制完成。
主语或事项与履行记录
-/
def check_fc66f68e80e6_36 : Rule :=
  ⟨"户外广告设置专项规划、户外广告设置导则，市、县（市）城市管理行政主管部门", .subject, "应当在本条例实施前编制完成"⟩
theorem rule_fc66f68e80e6_36 (e : Evidence) :
    review check_fc66f68e80e6_36 e = .supports ↔ e.scope check_fc66f68e80e6_36.lead = .yes ∧
      e.subject check_fc66f68e80e6_36.lead = .yes ∧ frameMatches check_fc66f68e80e6_36 e = .yes ∧ e.excepted = .no ∧
      found check_fc66f68e80e6_36 e true = true ∧ found check_fc66f68e80e6_36 e false = false :=
  support_iff check_fc66f68e80e6_36 e
example : tests check_fc66f68e80e6_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
