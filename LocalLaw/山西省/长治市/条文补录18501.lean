import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六十条（节选）　公民违反本条例规定，在禁止吸烟场所（区域）吸烟的，禁止吸烟场所的经营者、管理者对违法吸烟行为不予劝阻、制止的，由卫生健康主管部门责令改正，并依照有关法律、法规予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_44829883b391_60 : Rule :=
  ⟨"公民违反本条例规定，在禁止吸烟场所（区域）吸烟的，禁止吸烟场所的经营者、管理者对违法吸烟行为不予劝阻、制止的", "由卫生健康主管部门责令改正，并依照有关法律、法规予以处罚", .assignment⟩
theorem rule_44829883b391_60 (e : Evidence) :
    applyRule check_44829883b391_60 e = result check_44829883b391_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44829883b391_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44829883b391_60.response = .yes :=
  triggered_iff check_44829883b391_60 e
example : tests check_44829883b391_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第二十一条（节选）　已登记的电动车所有权发生转移的，当事人应当向公安机关交通管理部门申请办理转移登记。
按条内指引核对完整前件与应办分支
-/
def check_f3ddab4cf500_21 : Rule :=
  ⟨"已登记的电动车所有权发生转移的", "当事人应当向公安机关交通管理部门申请办理转移登记", .duty⟩
theorem rule_f3ddab4cf500_21 (e : Evidence) :
    applyRule check_f3ddab4cf500_21 e = result check_f3ddab4cf500_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3ddab4cf500_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3ddab4cf500_21.response = .yes :=
  triggered_iff check_f3ddab4cf500_21 e
example : tests check_f3ddab4cf500_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
