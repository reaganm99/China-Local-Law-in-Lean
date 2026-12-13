import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
原文节选
第十一条（节选）　因故不能参加活动时，应向组织单位履行请假手续。
单字义务词与办理场合与履行记录
-/
def check_342ec474b78a_11 : Rule :=
  ⟨"因故不能参加活动时，", .event, "应向组织单位履行请假手续"⟩
theorem rule_342ec474b78a_11 (e : Evidence) :
    review check_342ec474b78a_11 e = .supports ↔ e.scope check_342ec474b78a_11.lead = .yes ∧
      e.subject check_342ec474b78a_11.lead = .yes ∧ frameMatches check_342ec474b78a_11 e = .yes ∧ e.excepted = .no ∧
      found check_342ec474b78a_11 e true = true ∧ found check_342ec474b78a_11 e false = false :=
  support_iff check_342ec474b78a_11 e
example : tests check_342ec474b78a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第三条（节选）　签订集体合同应遵循合法、平等、协商一致和维护国家、企业、职工利益的原则。
单字义务词与主语或事项与履行记录
-/
def check_2c095083ca06_3 : Rule :=
  ⟨"签订集体合同", .subject, "应遵循合法、平等、协商一致和维护国家、企业、职工利益的原则"⟩
theorem rule_2c095083ca06_3 (e : Evidence) :
    review check_2c095083ca06_3 e = .supports ↔ e.scope check_2c095083ca06_3.lead = .yes ∧
      e.subject check_2c095083ca06_3.lead = .yes ∧ frameMatches check_2c095083ca06_3 e = .yes ∧ e.excepted = .no ∧
      found check_2c095083ca06_3 e true = true ∧ found check_2c095083ca06_3 e false = false :=
  support_iff check_2c095083ca06_3 e
example : tests check_2c095083ca06_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第六十一条（节选）　市人民代表大会法制委员会应在收到审查要求的三个月内，提出书面审查意见。
单字义务词与主语或事项与履行记录
-/
def check_96651660d287_61 : Rule :=
  ⟨"市人民代表大会法制委员会", .subject, "应在收到审查要求的三个月内，提出书面审查意见"⟩
theorem rule_96651660d287_61 (e : Evidence) :
    review check_96651660d287_61 e = .supports ↔ e.scope check_96651660d287_61.lead = .yes ∧
      e.subject check_96651660d287_61.lead = .yes ∧ frameMatches check_96651660d287_61 e = .yes ∧ e.excepted = .no ∧
      found check_96651660d287_61 e true = true ∧ found check_96651660d287_61 e false = false :=
  support_iff check_96651660d287_61 e
example : tests check_96651660d287_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第十八条（节选）　建筑施工企业应制定安全技术措施计划，有计划、有步骤地改善作业人员的作业环境和条件，按规定为作业人员提供符合安全标准、规范和卫生要求的安全设施以及劳动保护用品，并监督、教育作业人员按照使用规则佩戴、使用。
单字义务词与主语或事项与履行记录
-/
def check_163982b22200_18 : Rule :=
  ⟨"建筑施工企业", .subject, "应制定安全技术措施计划，有计划、有步骤地改善作业人员的作业环境和条件，按规定为作业人员提供符合安全标准、规范和卫生要求的安全设施以及劳动保护用品，并监督、教育作业人员按照使用规则佩戴、使用"⟩
theorem rule_163982b22200_18 (e : Evidence) :
    review check_163982b22200_18 e = .supports ↔ e.scope check_163982b22200_18.lead = .yes ∧
      e.subject check_163982b22200_18.lead = .yes ∧ frameMatches check_163982b22200_18 e = .yes ∧ e.excepted = .no ∧
      found check_163982b22200_18 e true = true ∧ found check_163982b22200_18 e false = false :=
  support_iff check_163982b22200_18 e
example : tests check_163982b22200_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
