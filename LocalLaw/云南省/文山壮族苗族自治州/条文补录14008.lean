import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第十三条（节选）　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起15日内向原登记机关申请补发。
完整前件与应办分支
-/
def check_448475a3e855_13 : Rule :=
  ⟨"养犬登记证或者犬牌遗失的", "养犬人应当自遗失之日起15日内向原登记机关申请补发", .duty⟩
theorem rule_448475a3e855_13 (e : Evidence) :
    applyRule check_448475a3e855_13 e = result check_448475a3e855_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_448475a3e855_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_448475a3e855_13.response = .yes :=
  triggered_iff check_448475a3e855_13 e
example : tests check_448475a3e855_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十九条（节选）　单位或者个人从事生产经营活动和开发建设项目，需要在河道上新建、改建、扩建排污口的，应当依法向生态环境主管部门申请办理设置入河（湖）排污口的行政许可。
完整前件与应办分支
-/
def check_9f296c1890c0_19 : Rule :=
  ⟨"单位或者个人从事生产经营活动和开发建设项目，需要在河道上新建、改建、扩建排污口的", "应当依法向生态环境主管部门申请办理设置入河（湖）排污口的行政许可", .duty⟩
theorem rule_9f296c1890c0_19 (e : Evidence) :
    applyRule check_9f296c1890c0_19 e = result check_9f296c1890c0_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f296c1890c0_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f296c1890c0_19.response = .yes :=
  triggered_iff check_9f296c1890c0_19 e
example : tests check_9f296c1890c0_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十四条（节选）　水行政主管部门根据河道和岸线规划制定年度计划，涉及航运、渔业、旅游、市政建设等规划的，应当征求有关部门的意见。
完整前件与应办分支
-/
def check_9f296c1890c0_24 : Rule :=
  ⟨"水行政主管部门根据河道和岸线规划制定年度计划，涉及航运、渔业、旅游、市政建设等规划的", "应当征求有关部门的意见", .duty⟩
theorem rule_9f296c1890c0_24 (e : Evidence) :
    applyRule check_9f296c1890c0_24 e = result check_9f296c1890c0_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f296c1890c0_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f296c1890c0_24.response = .yes :=
  triggered_iff check_9f296c1890c0_24 e
example : tests check_9f296c1890c0_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
