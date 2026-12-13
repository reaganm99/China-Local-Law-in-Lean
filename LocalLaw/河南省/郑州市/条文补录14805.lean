import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十六条（节选）　使用城市公共供水的二次供水设施建设工程，建设单位组织竣工验收时应当通知城市公共供水企业参加。
办理场合与履行记录
-/
def check_9ce0e58db64b_46 : Rule :=
  ⟨"使用城市公共供水的二次供水设施建设工程，建设单位组织竣工验收时", .event, "应当通知城市公共供水企业参加"⟩
theorem rule_9ce0e58db64b_46 (e : Evidence) :
    review check_9ce0e58db64b_46 e = .supports ↔ e.scope check_9ce0e58db64b_46.lead = .yes ∧
      e.subject check_9ce0e58db64b_46.lead = .yes ∧ frameMatches check_9ce0e58db64b_46 e = .yes ∧ e.excepted = .no ∧
      found check_9ce0e58db64b_46 e true = true ∧ found check_9ce0e58db64b_46 e false = false :=
  support_iff check_9ce0e58db64b_46 e
example : tests check_9ce0e58db64b_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十五条（节选）　列入计划的政府投资项目的总投资，应当以市投资主管部门核定的项目总概算为依据。
主语或事项与履行记录
-/
def check_e6eb2030c465_15 : Rule :=
  ⟨"列入计划的政府投资项目的总投资，", .subject, "应当以市投资主管部门核定的项目总概算为依据"⟩
theorem rule_e6eb2030c465_15 (e : Evidence) :
    review check_e6eb2030c465_15 e = .supports ↔ e.scope check_e6eb2030c465_15.lead = .yes ∧
      e.subject check_e6eb2030c465_15.lead = .yes ∧ frameMatches check_e6eb2030c465_15 e = .yes ∧ e.excepted = .no ∧
      found check_e6eb2030c465_15 e true = true ∧ found check_e6eb2030c465_15 e false = false :=
  support_iff check_e6eb2030c465_15 e
example : tests check_e6eb2030c465_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十六条（节选）　公共场所应当依照规定的标准配套建设公共厕所并保持开放。
主语或事项与履行记录
-/
def check_e743afd45c70_26 : Rule :=
  ⟨"公共场所", .subject, "应当依照规定的标准配套建设公共厕所并保持开放"⟩
theorem rule_e743afd45c70_26 (e : Evidence) :
    review check_e743afd45c70_26 e = .supports ↔ e.scope check_e743afd45c70_26.lead = .yes ∧
      e.subject check_e743afd45c70_26.lead = .yes ∧ frameMatches check_e743afd45c70_26 e = .yes ∧ e.excepted = .no ∧
      found check_e743afd45c70_26 e true = true ∧ found check_e743afd45c70_26 e false = false :=
  support_iff check_e743afd45c70_26 e
example : tests check_e743afd45c70_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
