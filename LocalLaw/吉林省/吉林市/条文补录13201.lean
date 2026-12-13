import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十四条（节选）　列入人防工程建设计划，用人防经费建设人防工程设施的，按有关规定享受优惠政策。
完整前件与适用依据分支
-/
def check_905357760079_14 : Rule :=
  ⟨"列入人防工程建设计划，用人防经费建设人防工程设施的", "按有关规定享受优惠政策", .referral⟩
theorem rule_905357760079_14 (e : Evidence) :
    applyRule check_905357760079_14 e = result check_905357760079_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_905357760079_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_905357760079_14.response = .yes :=
  triggered_iff check_905357760079_14 e
example : tests check_905357760079_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第二十八条（节选）　被征收人选择货币补偿的，补偿额度不得低于房屋征收决定公告之日被征收房屋类似房地产的市场价格。
完整前件与禁止分支
-/
def check_8504fb5c92d5_28 : Rule :=
  ⟨"被征收人选择货币补偿的", "补偿额度不得低于房屋征收决定公告之日被征收房屋类似房地产的市场价格", .ban⟩
theorem rule_8504fb5c92d5_28 (e : Evidence) :
    applyRule check_8504fb5c92d5_28 e = result check_8504fb5c92d5_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8504fb5c92d5_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8504fb5c92d5_28.response = .yes :=
  triggered_iff check_8504fb5c92d5_28 e
example : tests check_8504fb5c92d5_28 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十条（节选）　征收租赁房屋的，由房屋征收部门对被征收房屋所有权人补偿，被征收房屋所有权人负责将租赁房屋腾空。
完整前件与指定办理分支
-/
def check_8504fb5c92d5_40 : Rule :=
  ⟨"征收租赁房屋的", "由房屋征收部门对被征收房屋所有权人补偿，被征收房屋所有权人负责将租赁房屋腾空", .assignment⟩
theorem rule_8504fb5c92d5_40 (e : Evidence) :
    applyRule check_8504fb5c92d5_40 e = result check_8504fb5c92d5_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8504fb5c92d5_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8504fb5c92d5_40.response = .yes :=
  triggered_iff check_8504fb5c92d5_40 e
example : tests check_8504fb5c92d5_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第二十条（节选）　对未按期恢复原状的，由城市园林绿化管理部门恢复，所需费用由违法行为的单位或者个人承担。
完整前件与指定办理分支
-/
def check_64316005f936_20 : Rule :=
  ⟨"对未按期恢复原状的", "由城市园林绿化管理部门恢复，所需费用由违法行为的单位或者个人承担", .assignment⟩
theorem rule_64316005f936_20 (e : Evidence) :
    applyRule check_64316005f936_20 e = result check_64316005f936_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64316005f936_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64316005f936_20.response = .yes :=
  triggered_iff check_64316005f936_20 e
example : tests check_64316005f936_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十六条（节选）　土地使用权转让后，需要改变土地使用权出让或者租赁合同约定的土地用途的，依照本条例重新办理土地使用权出让或者租赁手续，相应调整土地使用权出让金或者租金。
完整前件与适用依据分支
-/
def check_a7efacf4f037_36 : Rule :=
  ⟨"土地使用权转让后，需要改变土地使用权出让或者租赁合同约定的土地用途的", "依照本条例重新办理土地使用权出让或者租赁手续，相应调整土地使用权出让金或者租金", .referral⟩
theorem rule_a7efacf4f037_36 (e : Evidence) :
    applyRule check_a7efacf4f037_36 e = result check_a7efacf4f037_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7efacf4f037_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7efacf4f037_36.response = .yes :=
  triggered_iff check_a7efacf4f037_36 e
example : tests check_a7efacf4f037_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第三十二条（节选）　（二）违反本条例第十五条规定，未在规定时间内完成绿化的，由城市绿化主管部门组织绿化，所需费用由工程建设单位承担。
完整前件与指定办理分支
-/
def check_97a3e3e7b107_32 : Rule :=
  ⟨"（二）违反本条例第十五条规定，未在规定时间内完成绿化的", "由城市绿化主管部门组织绿化，所需费用由工程建设单位承担", .assignment⟩
theorem rule_97a3e3e7b107_32 (e : Evidence) :
    applyRule check_97a3e3e7b107_32 e = result check_97a3e3e7b107_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97a3e3e7b107_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97a3e3e7b107_32.response = .yes :=
  triggered_iff check_97a3e3e7b107_32 e
example : tests check_97a3e3e7b107_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
