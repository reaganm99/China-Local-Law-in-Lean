import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第四十六条（节选）　违反本条例第二十八条规定，无证（照）或者证照不齐建设经营加油站（点）的，由商务主管部门会同公安、城市管理综合执法等部门取缔并拆除；
分句明示条件·完整前件与指定办理分支
-/
def check_2a5cc839d0b2_46 : Rule :=
  ⟨"违反本条例第二十八条规定，无证（照）或者证照不齐建设经营加油站（点）的", "由商务主管部门会同公安、城市管理综合执法等部门取缔并拆除", .assignment⟩
theorem rule_2a5cc839d0b2_46 (e : Evidence) :
    applyRule check_2a5cc839d0b2_46 e = result check_2a5cc839d0b2_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a5cc839d0b2_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a5cc839d0b2_46.response = .yes :=
  triggered_iff check_2a5cc839d0b2_46 e
example : tests check_2a5cc839d0b2_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第三十条（节选）　违反本条例规定，以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_1c24497c05ff_30 : Rule :=
  ⟨"违反本条例规定，以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人的", "由公安机关依法处理", .assignment⟩
theorem rule_1c24497c05ff_30 (e : Evidence) :
    applyRule check_1c24497c05ff_30 e = result check_1c24497c05ff_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c24497c05ff_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c24497c05ff_30.response = .yes :=
  triggered_iff check_1c24497c05ff_30 e
example : tests check_1c24497c05ff_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
