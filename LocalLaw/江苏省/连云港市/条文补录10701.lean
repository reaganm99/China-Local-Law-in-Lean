import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十二条（节选）　对招商引资的重点项目、企业，市、县（区）人民政府应当在人才、住房、员工落户、家属随迁、子女入学等方面提供便利和服务。
主语或事项与履行记录
-/
def check_ee3cb8939a94_12 : Rule :=
  ⟨"对招商引资的重点项目、企业，市、县（区）人民政府", .subject, "应当在人才、住房、员工落户、家属随迁、子女入学等方面提供便利和服务"⟩
theorem rule_ee3cb8939a94_12 (e : Evidence) :
    review check_ee3cb8939a94_12 e = .supports ↔ e.scope check_ee3cb8939a94_12.lead = .yes ∧
      e.subject check_ee3cb8939a94_12.lead = .yes ∧ frameMatches check_ee3cb8939a94_12 e = .yes ∧ e.excepted = .no ∧
      found check_ee3cb8939a94_12 e true = true ∧ found check_ee3cb8939a94_12 e false = false :=
  support_iff check_ee3cb8939a94_12 e
example : tests check_ee3cb8939a94_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十九条（节选）　历史文化街区、名镇、名村核心保护范围内的改造利用，市、县（区）人民政府应当按照管理权限组织编制防火安全保障方案。
主语或事项与履行记录
-/
def check_e341f0e8bb79_29 : Rule :=
  ⟨"历史文化街区、名镇、名村核心保护范围内的改造利用，市、县（区）人民政府", .subject, "应当按照管理权限组织编制防火安全保障方案"⟩
theorem rule_e341f0e8bb79_29 (e : Evidence) :
    review check_e341f0e8bb79_29 e = .supports ↔ e.scope check_e341f0e8bb79_29.lead = .yes ∧
      e.subject check_e341f0e8bb79_29.lead = .yes ∧ frameMatches check_e341f0e8bb79_29 e = .yes ∧ e.excepted = .no ∧
      found check_e341f0e8bb79_29 e true = true ∧ found check_e341f0e8bb79_29 e false = false :=
  support_iff check_e341f0e8bb79_29 e
example : tests check_e341f0e8bb79_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第十二条（节选）　市、县（区）文物行政主管部门应当提升石刻保护的科技水平，推动石刻数字化平台建设，采集、整理、保存石刻数字信息，建设网上石刻博物馆等数字化展示平台，建立石刻数据信息库，并纳入同级历史文化遗产资源数据平台。
主语或事项与履行记录
-/
def check_8d82ef973d90_12 : Rule :=
  ⟨"市、县（区）文物行政主管部门", .subject, "应当提升石刻保护的科技水平，推动石刻数字化平台建设，采集、整理、保存石刻数字信息，建设网上石刻博物馆等数字化展示平台，建立石刻数据信息库，并纳入同级历史文化遗产资源数据平台"⟩
theorem rule_8d82ef973d90_12 (e : Evidence) :
    review check_8d82ef973d90_12 e = .supports ↔ e.scope check_8d82ef973d90_12.lead = .yes ∧
      e.subject check_8d82ef973d90_12.lead = .yes ∧ frameMatches check_8d82ef973d90_12 e = .yes ∧ e.excepted = .no ∧
      found check_8d82ef973d90_12 e true = true ∧ found check_8d82ef973d90_12 e false = false :=
  support_iff check_8d82ef973d90_12 e
example : tests check_8d82ef973d90_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
