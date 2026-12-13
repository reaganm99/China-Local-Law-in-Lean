import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第三十四条（节选）　人民调解员在任职期间有违反工作原则、纪律和失职行为，情节轻微的，由所在的人民调解委员会给予批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_059b6c9e0ed7_34 : Rule :=
  ⟨"人民调解员在任职期间有违反工作原则、纪律和失职行为，情节轻微的", "由所在的人民调解委员会给予批评教育", .assignment⟩
theorem rule_059b6c9e0ed7_34 (e : Evidence) :
    applyRule check_059b6c9e0ed7_34 e = result check_059b6c9e0ed7_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_059b6c9e0ed7_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_059b6c9e0ed7_34.response = .yes :=
  triggered_iff check_059b6c9e0ed7_34 e
example : tests check_059b6c9e0ed7_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第四十三条（节选）　保险机构协商理赔部门工作人员和医疗纠纷人民调解员在医疗纠纷协商、调解过程中违反法律、法规和医疗纠纷处置工作规则的，由有权机关和组织或者所在单位依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_50d1ce11ad48_43 : Rule :=
  ⟨"保险机构协商理赔部门工作人员和医疗纠纷人民调解员在医疗纠纷协商、调解过程中违反法律、法规和医疗纠纷处置工作规则的", "由有权机关和组织或者所在单位依法处理", .assignment⟩
theorem rule_50d1ce11ad48_43 (e : Evidence) :
    applyRule check_50d1ce11ad48_43 e = result check_50d1ce11ad48_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50d1ce11ad48_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50d1ce11ad48_43.response = .yes :=
  triggered_iff check_50d1ce11ad48_43 e
example : tests check_50d1ce11ad48_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第十九条（节选）　被补偿人在征地补偿安置决定、要求履行协议书面决定规定的期限内不腾退土地和房屋，且未在法定期限内申请行政复议或者提起行政诉讼的，分别由作出征地补偿安置决定的市、区（县、市）人民政府，作出要求履行协议书面决定的行政机关，依法申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_1c9aab94460e_19 : Rule :=
  ⟨"被补偿人在征地补偿安置决定、要求履行协议书面决定规定的期限内不腾退土地和房屋，且未在法定期限内申请行政复议或者提起行政诉讼的", "分别由作出征地补偿安置决定的市、区（县、市）人民政府，作出要求履行协议书面决定的行政机关，依法申请人民法院强制执行", .assignment⟩
theorem rule_1c9aab94460e_19 (e : Evidence) :
    applyRule check_1c9aab94460e_19 e = result check_1c9aab94460e_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c9aab94460e_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c9aab94460e_19.response = .yes :=
  triggered_iff check_1c9aab94460e_19 e
example : tests check_1c9aab94460e_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十一条（节选）　确因古县城保护需要，在核心保护区内无法按照标准和规范设置的，由公安机关消防机构会同规划主管部门制订相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_8d7238f19493_21 : Rule :=
  ⟨"确因古县城保护需要，在核心保护区内无法按照标准和规范设置的", "由公安机关消防机构会同规划主管部门制订相应的防火安全保障方案", .assignment⟩
theorem rule_8d7238f19493_21 (e : Evidence) :
    applyRule check_8d7238f19493_21 e = result check_8d7238f19493_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d7238f19493_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d7238f19493_21.response = .yes :=
  triggered_iff check_8d7238f19493_21 e
example : tests check_8d7238f19493_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第三十条（节选）　殡葬服务单位工作人员利用工作之便索要、收受财物的，由民政部门责令退还，并根据情节给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_75aea8d96bfc_30 : Rule :=
  ⟨"殡葬服务单位工作人员利用工作之便索要、收受财物的", "由民政部门责令退还，并根据情节给予行政处分", .assignment⟩
theorem rule_75aea8d96bfc_30 (e : Evidence) :
    applyRule check_75aea8d96bfc_30 e = result check_75aea8d96bfc_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75aea8d96bfc_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75aea8d96bfc_30.response = .yes :=
  triggered_iff check_75aea8d96bfc_30 e
example : tests check_75aea8d96bfc_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
