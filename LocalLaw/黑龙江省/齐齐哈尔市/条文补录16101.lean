import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十八条（节选）　对采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_5234542de907_18 : Rule :=
  ⟨"对采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人的", "由公安机关依法处理", .assignment⟩
theorem rule_5234542de907_18 (e : Evidence) :
    applyRule check_5234542de907_18 e = result check_5234542de907_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5234542de907_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5234542de907_18.response = .yes :=
  triggered_iff check_5234542de907_18 e
example : tests check_5234542de907_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第十九条（节选）　犬主对犬在户外排泄的粪便未及时清除的，由环卫部门对犬主处以50元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_4db21f02bdcc_19 : Rule :=
  ⟨"犬主对犬在户外排泄的粪便未及时清除的", "由环卫部门对犬主处以50元罚款", .assignment⟩
theorem rule_4db21f02bdcc_19 (e : Evidence) :
    applyRule check_4db21f02bdcc_19 e = result check_4db21f02bdcc_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4db21f02bdcc_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4db21f02bdcc_19.response = .yes :=
  triggered_iff check_4db21f02bdcc_19 e
example : tests check_4db21f02bdcc_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
