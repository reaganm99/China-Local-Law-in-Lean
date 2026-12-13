import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第五十四条（节选）　交通、水利等专业工程、抢险救灾及其他临时性建设工程、农民自建低层住宅安全生产的监督管理，法律、法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ba9e1a2068c9_54 : Rule :=
  ⟨"交通、水利等专业工程、抢险救灾及其他临时性建设工程、农民自建低层住宅安全生产的监督管理，法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_ba9e1a2068c9_54 (e : Evidence) :
    applyRule check_ba9e1a2068c9_54 e = result check_ba9e1a2068c9_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba9e1a2068c9_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba9e1a2068c9_54.response = .yes :=
  triggered_iff check_ba9e1a2068c9_54 e
example : tests check_ba9e1a2068c9_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五十九条（节选）　发现有违反建设工程质量管理规定行为的，应当责令建设单位进行整改，重新组织竣工验收。
条件或办理时点对应的完整前件与应办分支
-/
def check_baea46f1855e_59 : Rule :=
  ⟨"发现有违反建设工程质量管理规定行为的", "应当责令建设单位进行整改，重新组织竣工验收", .duty⟩
theorem rule_baea46f1855e_59 (e : Evidence) :
    applyRule check_baea46f1855e_59 e = result check_baea46f1855e_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_baea46f1855e_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_baea46f1855e_59.response = .yes :=
  triggered_iff check_baea46f1855e_59 e
example : tests check_baea46f1855e_59 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十一条（节选）　因应急处置损坏相邻建筑物和有关设施的，由房屋所在地的县级市、区人民政府负责组织修复或者补偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f073d67d341c_31 : Rule :=
  ⟨"因应急处置损坏相邻建筑物和有关设施的", "由房屋所在地的县级市、区人民政府负责组织修复或者补偿", .assignment⟩
theorem rule_f073d67d341c_31 (e : Evidence) :
    applyRule check_f073d67d341c_31 e = result check_f073d67d341c_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f073d67d341c_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f073d67d341c_31.response = .yes :=
  triggered_iff check_f073d67d341c_31 e
example : tests check_f073d67d341c_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十九条（节选）　违反本条例第十八条第二项规定，拦截、追逐旅游者推销旅游服务，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_59f5b49100cd_39 : Rule :=
  ⟨"违反本条例第十八条第二项规定，拦截、追逐旅游者推销旅游服务，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_59f5b49100cd_39 (e : Evidence) :
    applyRule check_59f5b49100cd_39 e = result check_59f5b49100cd_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59f5b49100cd_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59f5b49100cd_39.response = .yes :=
  triggered_iff check_59f5b49100cd_39 e
example : tests check_59f5b49100cd_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第二十二条（节选）　监护人不办理住院手续的，由患者所在单位、住所地村（居）民委员会办理住院手续。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e19c0cc1029a_22 : Rule :=
  ⟨"监护人不办理住院手续的", "由患者所在单位、住所地村（居）民委员会办理住院手续", .assignment⟩
theorem rule_e19c0cc1029a_22 (e : Evidence) :
    applyRule check_e19c0cc1029a_22 e = result check_e19c0cc1029a_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e19c0cc1029a_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e19c0cc1029a_22.response = .yes :=
  triggered_iff check_e19c0cc1029a_22 e
example : tests check_e19c0cc1029a_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
