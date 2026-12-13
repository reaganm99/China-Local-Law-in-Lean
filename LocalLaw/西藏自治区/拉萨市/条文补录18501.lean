import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十四条（节选）　常务委员会主任会议作出交受质询机关答复的决定后，提案人要求撤回的，由常务委员会主任会议决定是否允许撤回。
按条内指引核对完整前件与指定办理分支
-/
def check_53f650789672_34 : Rule :=
  ⟨"常务委员会主任会议作出交受质询机关答复的决定后，提案人要求撤回的", "由常务委员会主任会议决定是否允许撤回", .assignment⟩
theorem rule_53f650789672_34 (e : Evidence) :
    applyRule check_53f650789672_34 e = result check_53f650789672_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53f650789672_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53f650789672_34.response = .yes :=
  triggered_iff check_53f650789672_34 e
example : tests check_53f650789672_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十七条（节选）　市场主体未发生债权债务或者已将债权债务清偿完结，未发生或者已结清清偿费用、职工工资、社会保险费用、法定补偿金、应缴纳税款（滞纳金、罚款），并由全体投资人书面承诺对上述情况的真实性承担法律责任的，可以按照简易程序办理注销登记。
按条内指引核对完整前件与可选分支
-/
def check_d487ee24f5d7_17 : Rule :=
  ⟨"市场主体未发生债权债务或者已将债权债务清偿完结，未发生或者已结清清偿费用、职工工资、社会保险费用、法定补偿金、应缴纳税款（滞纳金、罚款），并由全体投资人书面承诺对上述情况的真实性承担法律责任的", "可以按照简易程序办理注销登记", .option⟩
theorem rule_d487ee24f5d7_17 (e : Evidence) :
    applyRule check_d487ee24f5d7_17 e = result check_d487ee24f5d7_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d487ee24f5d7_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d487ee24f5d7_17.response = .yes :=
  triggered_iff check_d487ee24f5d7_17 e
example : tests check_d487ee24f5d7_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第六十六条（节选）　自然资源行政主管部门在查处违反本条例规定的行为时，发现国家机关工作人员依法应当给予行政处分的，应当向其任免机关或者监察机关提出处分建议。
按条内指引核对完整前件与应办分支
-/
def check_e7117aa80d4e_66 : Rule :=
  ⟨"自然资源行政主管部门在查处违反本条例规定的行为时，发现国家机关工作人员依法应当给予行政处分的", "应当向其任免机关或者监察机关提出处分建议", .duty⟩
theorem rule_e7117aa80d4e_66 (e : Evidence) :
    applyRule check_e7117aa80d4e_66 e = result check_e7117aa80d4e_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7117aa80d4e_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7117aa80d4e_66.response = .yes :=
  triggered_iff check_e7117aa80d4e_66 e
example : tests check_e7117aa80d4e_66 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第三十六条（节选）　违反本条例第二十三条规定，情节轻微的，由老城区保护机构给予警告，情节严重的，由有关部门依法予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_f03be32c6508_36 : Rule :=
  ⟨"违反本条例第二十三条规定，情节轻微的，由老城区保护机构给予警告，情节严重的", "由有关部门依法予以处罚", .assignment⟩
theorem rule_f03be32c6508_36 (e : Evidence) :
    applyRule check_f03be32c6508_36 e = result check_f03be32c6508_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f03be32c6508_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f03be32c6508_36.response = .yes :=
  triggered_iff check_f03be32c6508_36 e
example : tests check_f03be32c6508_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
