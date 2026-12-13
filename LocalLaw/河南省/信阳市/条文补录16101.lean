import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三十一条（节选）　确因传统村落保护需要，无法按照标准和规范设置的，由县级公安机关消防机构会同同级住房城乡建设、城乡规划部门制定相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_ef7065c37e97_31 : Rule :=
  ⟨"确因传统村落保护需要，无法按照标准和规范设置的", "由县级公安机关消防机构会同同级住房城乡建设、城乡规划部门制定相应的防火安全保障方案", .assignment⟩
theorem rule_ef7065c37e97_31 (e : Evidence) :
    applyRule check_ef7065c37e97_31 e = result check_ef7065c37e97_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef7065c37e97_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef7065c37e97_31.response = .yes :=
  triggered_iff check_ef7065c37e97_31 e
example : tests check_ef7065c37e97_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二十五条（节选）　申请人存在不良信用记录或者曾作出虚假承诺等情形的，在信用修复前不适用告知承诺制。
分句明示条件·完整前件与排除分支
-/
def check_1b4553b9c3f5_25 : Rule :=
  ⟨"申请人存在不良信用记录或者曾作出虚假承诺等情形的", "在信用修复前不适用告知承诺制", .exclusion⟩
theorem rule_1b4553b9c3f5_25 (e : Evidence) :
    applyRule check_1b4553b9c3f5_25 e = result check_1b4553b9c3f5_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b4553b9c3f5_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b4553b9c3f5_25.response = .yes :=
  triggered_iff check_1b4553b9c3f5_25 e
example : tests check_1b4553b9c3f5_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
