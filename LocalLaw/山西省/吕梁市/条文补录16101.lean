import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十五条（节选）　电动自行车所有人以不正当手段取得电动自行车登记的，由公安机关交通管理部门收缴车辆号牌和行驶证，撤销登记，并处五十元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_a5576143d476_35 : Rule :=
  ⟨"电动自行车所有人以不正当手段取得电动自行车登记的", "由公安机关交通管理部门收缴车辆号牌和行驶证，撤销登记，并处五十元罚款", .assignment⟩
theorem rule_a5576143d476_35 (e : Evidence) :
    applyRule check_a5576143d476_35 e = result check_a5576143d476_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5576143d476_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5576143d476_35.response = .yes :=
  triggered_iff check_a5576143d476_35 e
example : tests check_a5576143d476_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第四十四条（节选）　违反本条例规定，电动自行车驾驶人当场拒绝接受罚款处罚的，公安机关交通管理部门可以依法扣留车辆，当场出具凭证，并告知当事人在规定期限内接受处理。
分句明示条件·完整前件与可选分支
-/
def check_a5576143d476_44 : Rule :=
  ⟨"违反本条例规定，电动自行车驾驶人当场拒绝接受罚款处罚的", "公安机关交通管理部门可以依法扣留车辆，当场出具凭证，并告知当事人在规定期限内接受处理", .option⟩
theorem rule_a5576143d476_44 (e : Evidence) :
    applyRule check_a5576143d476_44 e = result check_a5576143d476_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5576143d476_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5576143d476_44.response = .yes :=
  triggered_iff check_a5576143d476_44 e
example : tests check_a5576143d476_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
