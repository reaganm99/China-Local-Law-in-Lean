import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十八条（节选）　市、县（市）区人民政府应当将消防基础设施建设纳入智慧城市和城市生命线安全工程，建设消防大数据应用平台，为火灾防控、区域火灾风险评估、火灾扑救和应急救援提供支持。
明确要求的主语或事项与履行记录
-/
def check_d236f17a97c9_38 : Rule :=
  ⟨"市、县（市）区人民政府", .subject, "应当将消防基础设施建设纳入智慧城市和城市生命线安全工程，建设消防大数据应用平台，为火灾防控、区域火灾风险评估、火灾扑救和应急救援提供支持"⟩
theorem rule_d236f17a97c9_38 (e : Evidence) :
    review check_d236f17a97c9_38 e = .supports ↔ e.scope check_d236f17a97c9_38.lead = .yes ∧
      e.subject check_d236f17a97c9_38.lead = .yes ∧ frameMatches check_d236f17a97c9_38 e = .yes ∧ e.excepted = .no ∧
      found check_d236f17a97c9_38 e true = true ∧ found check_d236f17a97c9_38 e false = false :=
  support_iff check_d236f17a97c9_38 e
example : tests check_d236f17a97c9_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十四条（节选）　专职消防队、志愿消防队等消防组织的消防车辆，应当按照特种车辆登记和管理，安装、使用警报器、标识灯具和消防专用标识；
明确要求的主语或事项与履行记录
-/
def check_d236f17a97c9_44 : Rule :=
  ⟨"专职消防队、志愿消防队等消防组织的消防车辆，", .subject, "应当按照特种车辆登记和管理，安装、使用警报器、标识灯具和消防专用标识"⟩
theorem rule_d236f17a97c9_44 (e : Evidence) :
    review check_d236f17a97c9_44 e = .supports ↔ e.scope check_d236f17a97c9_44.lead = .yes ∧
      e.subject check_d236f17a97c9_44.lead = .yes ∧ frameMatches check_d236f17a97c9_44 e = .yes ∧ e.excepted = .no ∧
      found check_d236f17a97c9_44 e true = true ∧ found check_d236f17a97c9_44 e false = false :=
  support_iff check_d236f17a97c9_44 e
example : tests check_d236f17a97c9_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十七条（节选）　国家综合性消防救援队、专职消防队、志愿消防队等消防组织应当按照消防技术标准和灭火、应急救援等工作需要，配备器材装备。
明确要求的主语或事项与履行记录
-/
def check_d236f17a97c9_47 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队、志愿消防队等消防组织", .subject, "应当按照消防技术标准和灭火、应急救援等工作需要，配备器材装备"⟩
theorem rule_d236f17a97c9_47 (e : Evidence) :
    review check_d236f17a97c9_47 e = .supports ↔ e.scope check_d236f17a97c9_47.lead = .yes ∧
      e.subject check_d236f17a97c9_47.lead = .yes ∧ frameMatches check_d236f17a97c9_47 e = .yes ∧ e.excepted = .no ∧
      found check_d236f17a97c9_47 e true = true ∧ found check_d236f17a97c9_47 e false = false :=
  support_iff check_d236f17a97c9_47 e
example : tests check_d236f17a97c9_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
