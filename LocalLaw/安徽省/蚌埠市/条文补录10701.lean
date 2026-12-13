import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第七条（节选）　市、县（区）人民政府应当围绕重点发展的新兴主导产业和产业集群，制定相关规划和引导政策，加强产业链群整体培育，支持产业延链、补链、强链，建设现代化产业体系。
主语或事项与履行记录
-/
def check_5888c4d61225_7 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当围绕重点发展的新兴主导产业和产业集群，制定相关规划和引导政策，加强产业链群整体培育，支持产业延链、补链、强链，建设现代化产业体系"⟩
theorem rule_5888c4d61225_7 (e : Evidence) :
    review check_5888c4d61225_7 e = .supports ↔ e.scope check_5888c4d61225_7.lead = .yes ∧
      e.subject check_5888c4d61225_7.lead = .yes ∧ frameMatches check_5888c4d61225_7 e = .yes ∧ e.excepted = .no ∧
      found check_5888c4d61225_7 e true = true ∧ found check_5888c4d61225_7 e false = false :=
  support_iff check_5888c4d61225_7 e
example : tests check_5888c4d61225_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十八条（节选）　部门单设的政务服务窗口应当整合并入本级政务服务大厅。
主语或事项与履行记录
-/
def check_5888c4d61225_18 : Rule :=
  ⟨"部门单设的政务服务窗口", .subject, "应当整合并入本级政务服务大厅"⟩
theorem rule_5888c4d61225_18 (e : Evidence) :
    review check_5888c4d61225_18 e = .supports ↔ e.scope check_5888c4d61225_18.lead = .yes ∧
      e.subject check_5888c4d61225_18.lead = .yes ∧ frameMatches check_5888c4d61225_18 e = .yes ∧ e.excepted = .no ∧
      found check_5888c4d61225_18 e true = true ∧ found check_5888c4d61225_18 e false = false :=
  support_iff check_5888c4d61225_18 e
example : tests check_5888c4d61225_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第九条（节选）　干燥少雨天气应当增加洒水频次，防止和减少扬尘。
主语或事项与履行记录
-/
def check_06a49b6dc57f_9 : Rule :=
  ⟨"干燥少雨天气", .subject, "应当增加洒水频次，防止和减少扬尘"⟩
theorem rule_06a49b6dc57f_9 (e : Evidence) :
    review check_06a49b6dc57f_9 e = .supports ↔ e.scope check_06a49b6dc57f_9.lead = .yes ∧
      e.subject check_06a49b6dc57f_9.lead = .yes ∧ frameMatches check_06a49b6dc57f_9 e = .yes ∧ e.excepted = .no ∧
      found check_06a49b6dc57f_9 e true = true ∧ found check_06a49b6dc57f_9 e false = false :=
  support_iff check_06a49b6dc57f_9 e
example : tests check_06a49b6dc57f_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第二十六条（节选）　路名牌、交通指示牌、公交站名牌、园林指示牌、公厕导视牌、残疾人服务标识等公共引导标识，应当规范设置。
主语或事项与履行记录
-/
def check_06a49b6dc57f_26 : Rule :=
  ⟨"路名牌、交通指示牌、公交站名牌、园林指示牌、公厕导视牌、残疾人服务标识等公共引导标识，", .subject, "应当规范设置"⟩
theorem rule_06a49b6dc57f_26 (e : Evidence) :
    review check_06a49b6dc57f_26 e = .supports ↔ e.scope check_06a49b6dc57f_26.lead = .yes ∧
      e.subject check_06a49b6dc57f_26.lead = .yes ∧ frameMatches check_06a49b6dc57f_26 e = .yes ∧ e.excepted = .no ∧
      found check_06a49b6dc57f_26 e true = true ∧ found check_06a49b6dc57f_26 e false = false :=
  support_iff check_06a49b6dc57f_26 e
example : tests check_06a49b6dc57f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第七条（节选）　工会、共青团、妇联、残联、工商联和养老服务协会、老年人组织、慈善组织、志愿服务组织等，应当根据职责或者章程，协助做好居家养老服务相关工作。
主语或事项与履行记录
-/
def check_6bc60f43a4a2_7 : Rule :=
  ⟨"工会、共青团、妇联、残联、工商联和养老服务协会、老年人组织、慈善组织、志愿服务组织等，", .subject, "应当根据职责或者章程，协助做好居家养老服务相关工作"⟩
theorem rule_6bc60f43a4a2_7 (e : Evidence) :
    review check_6bc60f43a4a2_7 e = .supports ↔ e.scope check_6bc60f43a4a2_7.lead = .yes ∧
      e.subject check_6bc60f43a4a2_7.lead = .yes ∧ frameMatches check_6bc60f43a4a2_7 e = .yes ∧ e.excepted = .no ∧
      found check_6bc60f43a4a2_7 e true = true ∧ found check_6bc60f43a4a2_7 e false = false :=
  support_iff check_6bc60f43a4a2_7 e
example : tests check_6bc60f43a4a2_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
