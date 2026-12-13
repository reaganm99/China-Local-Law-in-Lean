import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第四十条（节选）　因违反本条例规定，养犬人三年内被行政管理部门行政处罚累计达三次以上，或者被没收犬只、吊销养犬登记证的，自最后一次行政处罚作出之日起五年内不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_4695495632b4_40 : Rule :=
  ⟨"因违反本条例规定，养犬人三年内被行政管理部门行政处罚累计达三次以上，或者被没收犬只、吊销养犬登记证的", "自最后一次行政处罚作出之日起五年内不予办理养犬登记", .exclusion⟩
theorem rule_4695495632b4_40 (e : Evidence) :
    applyRule check_4695495632b4_40 e = result check_4695495632b4_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4695495632b4_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4695495632b4_40.response = .yes :=
  triggered_iff check_4695495632b4_40 e
example : tests check_4695495632b4_40 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第四十条（节选）　当事人对城市供水行政主管部门的行政处罚不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_fa176c358cbc_40 : Rule :=
  ⟨"当事人对城市供水行政主管部门的行政处罚不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_fa176c358cbc_40 (e : Evidence) :
    applyRule check_fa176c358cbc_40 e = result check_fa176c358cbc_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa176c358cbc_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa176c358cbc_40.response = .yes :=
  triggered_iff check_fa176c358cbc_40 e
example : tests check_fa176c358cbc_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十九条（节选）　违反规定的，按照国家有关法律、法规处理。
分句明示条件·完整前件与适用依据分支
-/
def check_2b7615f24642_59 : Rule :=
  ⟨"违反规定的", "按照国家有关法律、法规处理", .referral⟩
theorem rule_2b7615f24642_59 (e : Evidence) :
    applyRule check_2b7615f24642_59 e = result check_2b7615f24642_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b7615f24642_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b7615f24642_59.response = .yes :=
  triggered_iff check_2b7615f24642_59 e
example : tests check_2b7615f24642_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第三十七条（节选）　移动位置、扩大面积、延长时间、改变用途的，应当办理变更许可手续后方可施工；
分句明示条件·完整前件与应办分支
-/
def check_5357dddde63f_37 : Rule :=
  ⟨"移动位置、扩大面积、延长时间、改变用途的", "应当办理变更许可手续后方可施工", .duty⟩
theorem rule_5357dddde63f_37 (e : Evidence) :
    applyRule check_5357dddde63f_37 e = result check_5357dddde63f_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5357dddde63f_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5357dddde63f_37.response = .yes :=
  triggered_iff check_5357dddde63f_37 e
example : tests check_5357dddde63f_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第二十二条（节选）　利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义进行非法、营利、违背社会公德等活动的，由民政、市场监督管理、公安等部门依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_b4b6f1ff7d0c_22 : Rule :=
  ⟨"利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义进行非法、营利、违背社会公德等活动的", "由民政、市场监督管理、公安等部门依法查处", .assignment⟩
theorem rule_b4b6f1ff7d0c_22 (e : Evidence) :
    applyRule check_b4b6f1ff7d0c_22 e = result check_b4b6f1ff7d0c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4b6f1ff7d0c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4b6f1ff7d0c_22.response = .yes :=
  triggered_iff check_b4b6f1ff7d0c_22 e
example : tests check_b4b6f1ff7d0c_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第二十条（节选）　烈士纪念设施保护单位对烈士纪念设施保护不力、管理不善、作用发挥不充分的，由所在市、县级人民政府或者退役军人事务主管部门给予通报批评，限期改正。
分句明示条件·完整前件与指定办理分支
-/
def check_25cd46befd3f_20 : Rule :=
  ⟨"烈士纪念设施保护单位对烈士纪念设施保护不力、管理不善、作用发挥不充分的", "由所在市、县级人民政府或者退役军人事务主管部门给予通报批评，限期改正", .assignment⟩
theorem rule_25cd46befd3f_20 (e : Evidence) :
    applyRule check_25cd46befd3f_20 e = result check_25cd46befd3f_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25cd46befd3f_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25cd46befd3f_20.response = .yes :=
  triggered_iff check_25cd46befd3f_20 e
example : tests check_25cd46befd3f_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第十条（节选）　逾期不清除的，由县防汛指挥部组织强行清除，并由设障者负担全部清障费用。
分句明示条件·完整前件与指定办理分支
-/
def check_caa4d2abf55d_10 : Rule :=
  ⟨"逾期不清除的", "由县防汛指挥部组织强行清除，并由设障者负担全部清障费用", .assignment⟩
theorem rule_caa4d2abf55d_10 (e : Evidence) :
    applyRule check_caa4d2abf55d_10 e = result check_caa4d2abf55d_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_caa4d2abf55d_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_caa4d2abf55d_10.response = .yes :=
  triggered_iff check_caa4d2abf55d_10 e
example : tests check_caa4d2abf55d_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
