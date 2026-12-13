import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第五十一条（节选）　业主专有部分的设施设备改造支出，由业主承担。
事项与原文指定办理方
-/
def check_2af68e9d832a_51 : Rule :=
  ⟨"业主专有部分的设施设备改造支出，", "由业主承担", .assignment⟩
theorem rule_2af68e9d832a_51 (e : Evidence) :
    applyRule check_2af68e9d832a_51 e = result check_2af68e9d832a_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2af68e9d832a_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2af68e9d832a_51.response = .yes :=
  triggered_iff check_2af68e9d832a_51 e
example : tests check_2af68e9d832a_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第四十四条（节选）　在风景区倾倒建筑垃圾、建筑渣土等行为，分别由生态环境、城市管理行政主管部门以及相关街道办事处按照有关法律、法规的规定予以处理。
事项与原文指定办理方
-/
def check_a3db6795d574_44 : Rule :=
  ⟨"在风景区倾倒建筑垃圾、建筑渣土等行为，分别", "由生态环境、城市管理行政主管部门以及相关街道办事处按照有关法律、法规的规定予以处理", .assignment⟩
theorem rule_a3db6795d574_44 (e : Evidence) :
    applyRule check_a3db6795d574_44 e = result check_a3db6795d574_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3db6795d574_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3db6795d574_44.response = .yes :=
  triggered_iff check_a3db6795d574_44 e
example : tests check_a3db6795d574_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第四十五条（节选）　风景区内其他影响市容环境卫生、社会治安管理和市场秩序等违法行为，由城市管理、公安、市场监督管理等行政主管部门以及相关街道办事处按照有关法律、法规的规定予以处理。
事项与原文指定办理方
-/
def check_a3db6795d574_45 : Rule :=
  ⟨"风景区内其他影响市容环境卫生、社会治安管理和市场秩序等违法行为，", "由城市管理、公安、市场监督管理等行政主管部门以及相关街道办事处按照有关法律、法规的规定予以处理", .assignment⟩
theorem rule_a3db6795d574_45 (e : Evidence) :
    applyRule check_a3db6795d574_45 e = result check_a3db6795d574_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3db6795d574_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3db6795d574_45.response = .yes :=
  triggered_iff check_a3db6795d574_45 e
example : tests check_a3db6795d574_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文节选
第五条（节选）　前款规定的地点，由公安部门设置明显的警示标志。
事项与原文指定办理方
-/
def check_c4bf616964bd_5 : Rule :=
  ⟨"前款规定的地点，", "由公安部门设置明显的警示标志", .assignment⟩
theorem rule_c4bf616964bd_5 (e : Evidence) :
    applyRule check_c4bf616964bd_5 e = result check_c4bf616964bd_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4bf616964bd_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4bf616964bd_5.response = .yes :=
  triggered_iff check_c4bf616964bd_5 e
example : tests check_c4bf616964bd_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
