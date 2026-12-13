import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四条（节选）　常务委员会审议议案、决定事项，应当充分发扬民主，实行民主集中制原则，严格依法办事，集体行使宪法、法律赋予的职权。
主语或事项与履行记录
-/
def check_31051b4ec6b7_4 : Rule :=
  ⟨"常务委员会审议议案、决定事项，", .subject, "应当充分发扬民主，实行民主集中制原则，严格依法办事，集体行使宪法、法律赋予的职权"⟩
theorem rule_31051b4ec6b7_4 (e : Evidence) :
    review check_31051b4ec6b7_4 e = .supports ↔ e.scope check_31051b4ec6b7_4.lead = .yes ∧
      e.subject check_31051b4ec6b7_4.lead = .yes ∧ frameMatches check_31051b4ec6b7_4 e = .yes ∧ e.excepted = .no ∧
      found check_31051b4ec6b7_4 e true = true ∧ found check_31051b4ec6b7_4 e false = false :=
  support_iff check_31051b4ec6b7_4 e
example : tests check_31051b4ec6b7_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十条（节选）　议案应当在截止日期之前提出。
主语或事项与履行记录
-/
def check_bbf407120c28_30 : Rule :=
  ⟨"议案", .subject, "应当在截止日期之前提出"⟩
theorem rule_bbf407120c28_30 (e : Evidence) :
    review check_bbf407120c28_30 e = .supports ↔ e.scope check_bbf407120c28_30.lead = .yes ∧
      e.subject check_bbf407120c28_30.lead = .yes ∧ frameMatches check_bbf407120c28_30 e = .yes ∧ e.excepted = .no ∧
      found check_bbf407120c28_30 e true = true ∧ found check_bbf407120c28_30 e false = false :=
  support_iff check_bbf407120c28_30 e
example : tests check_bbf407120c28_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第十四条（节选）　从事住房租赁经营的企业，以及转租住房十套（间）以上的个人，应当依法办理经营主体登记，建立相应的管理制度，配备管理人员，落实安全管理责任，建立信息登记簿或者登记系统。
主语或事项与履行记录
-/
def check_f4fe4f2bf951_14 : Rule :=
  ⟨"从事住房租赁经营的企业，以及转租住房十套（间）以上的个人，", .subject, "应当依法办理经营主体登记，建立相应的管理制度，配备管理人员，落实安全管理责任，建立信息登记簿或者登记系统"⟩
theorem rule_f4fe4f2bf951_14 (e : Evidence) :
    review check_f4fe4f2bf951_14 e = .supports ↔ e.scope check_f4fe4f2bf951_14.lead = .yes ∧
      e.subject check_f4fe4f2bf951_14.lead = .yes ∧ frameMatches check_f4fe4f2bf951_14 e = .yes ∧ e.excepted = .no ∧
      found check_f4fe4f2bf951_14 e true = true ∧ found check_f4fe4f2bf951_14 e false = false :=
  support_iff check_f4fe4f2bf951_14 e
example : tests check_f4fe4f2bf951_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十三条（节选）　提出立法计划的调研类项目，应当在申请立项报告中对立法必要性、需要规范的主要问题、法律法规政策依据和立法调研起草进度安排等作出说明。
主语或事项与履行记录
-/
def check_50e926db5f3d_13 : Rule :=
  ⟨"提出立法计划的调研类项目，", .subject, "应当在申请立项报告中对立法必要性、需要规范的主要问题、法律法规政策依据和立法调研起草进度安排等作出说明"⟩
theorem rule_50e926db5f3d_13 (e : Evidence) :
    review check_50e926db5f3d_13 e = .supports ↔ e.scope check_50e926db5f3d_13.lead = .yes ∧
      e.subject check_50e926db5f3d_13.lead = .yes ∧ frameMatches check_50e926db5f3d_13 e = .yes ∧ e.excepted = .no ∧
      found check_50e926db5f3d_13 e true = true ∧ found check_50e926db5f3d_13 e false = false :=
  support_iff check_50e926db5f3d_13 e
example : tests check_50e926db5f3d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十条（节选）　市、雅鲁藏布江流域县（区）人民政府应当支持、引导绿色低碳技术研发推广，鼓励企业采用新材料、新工艺、新技术，支持传统产业转型升级，促进产业绿色改造，减少资源消耗和污染物排放，开展废弃物科学处理与资源循环利用。
主语或事项与履行记录
-/
def check_bca12989c8dc_40 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府", .subject, "应当支持、引导绿色低碳技术研发推广，鼓励企业采用新材料、新工艺、新技术，支持传统产业转型升级，促进产业绿色改造，减少资源消耗和污染物排放，开展废弃物科学处理与资源循环利用"⟩
theorem rule_bca12989c8dc_40 (e : Evidence) :
    review check_bca12989c8dc_40 e = .supports ↔ e.scope check_bca12989c8dc_40.lead = .yes ∧
      e.subject check_bca12989c8dc_40.lead = .yes ∧ frameMatches check_bca12989c8dc_40 e = .yes ∧ e.excepted = .no ∧
      found check_bca12989c8dc_40 e true = true ∧ found check_bca12989c8dc_40 e false = false :=
  support_iff check_bca12989c8dc_40 e
example : tests check_bca12989c8dc_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
