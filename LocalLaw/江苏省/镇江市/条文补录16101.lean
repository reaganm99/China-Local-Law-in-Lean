import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第八十三条（节选）　其他管理人接受委托，为业主提供建筑物及其附属设施的维修养护、环境卫生和有关秩序的管理维护等物业服务的，适用本条例有关物业服务企业的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_d7f796a17a9e_83 : Rule :=
  ⟨"其他管理人接受委托，为业主提供建筑物及其附属设施的维修养护、环境卫生和有关秩序的管理维护等物业服务的", "适用本条例有关物业服务企业的规定", .referral⟩
theorem rule_d7f796a17a9e_83 (e : Evidence) :
    applyRule check_d7f796a17a9e_83 e = result check_d7f796a17a9e_83.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7f796a17a9e_83.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7f796a17a9e_83.response = .yes :=
  triggered_iff check_d7f796a17a9e_83 e
example : tests check_d7f796a17a9e_83 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第三十三条（节选）　依照法律、法规规定实行综合行政执法的，由综合行政执法部门做好农贸市场及周边的执法工作，市场监督管理、城市管理等部门做好业务指导。
分句明示条件·完整前件与指定办理分支
-/
def check_2b7ce37ec522_33 : Rule :=
  ⟨"依照法律、法规规定实行综合行政执法的", "由综合行政执法部门做好农贸市场及周边的执法工作，市场监督管理、城市管理等部门做好业务指导", .assignment⟩
theorem rule_2b7ce37ec522_33 (e : Evidence) :
    applyRule check_2b7ce37ec522_33 e = result check_2b7ce37ec522_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b7ce37ec522_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b7ce37ec522_33.response = .yes :=
  triggered_iff check_2b7ce37ec522_33 e
example : tests check_2b7ce37ec522_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
