import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第七条（节选）　在禁采期和临时禁采期，禁采区和临时禁采区区域内，应当停止河道采砂活动，并将采砂作业设备撤出河道管理范围。
主语或事项与履行记录
-/
def check_6a4b5f84a57c_7 : Rule :=
  ⟨"在禁采期和临时禁采期，禁采区和临时禁采区区域内，", .subject, "应当停止河道采砂活动，并将采砂作业设备撤出河道管理范围"⟩
theorem rule_6a4b5f84a57c_7 (e : Evidence) :
    review check_6a4b5f84a57c_7 e = .supports ↔ e.scope check_6a4b5f84a57c_7.lead = .yes ∧
      e.subject check_6a4b5f84a57c_7.lead = .yes ∧ frameMatches check_6a4b5f84a57c_7 e = .yes ∧ e.excepted = .no ∧
      found check_6a4b5f84a57c_7 e true = true ∧ found check_6a4b5f84a57c_7 e false = false :=
  support_iff check_6a4b5f84a57c_7 e
example : tests check_6a4b5f84a57c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
