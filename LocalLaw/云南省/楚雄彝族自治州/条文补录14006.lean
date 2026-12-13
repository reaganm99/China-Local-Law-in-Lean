import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十九条（节选）　土林保护区同时为其他保护区的，还应当遵守相关的法律法规规定。
完整前件与应办分支
-/
def check_bbf0491bf909_19 : Rule :=
  ⟨"土林保护区同时为其他保护区的", "还应当遵守相关的法律法规规定", .duty⟩
theorem rule_bbf0491bf909_19 (e : Evidence) :
    applyRule check_bbf0491bf909_19 e = result check_bbf0491bf909_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bbf0491bf909_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bbf0491bf909_19.response = .yes :=
  triggered_iff check_bbf0491bf909_19 e
example : tests check_bbf0491bf909_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十一条（节选）　未经评审或者评审未通过的，不得批准。
完整前件与禁止分支
-/
def check_0425870c453e_11 : Rule :=
  ⟨"未经评审或者评审未通过的", "不得批准", .ban⟩
theorem rule_0425870c453e_11 (e : Evidence) :
    applyRule check_0425870c453e_11 e = result check_0425870c453e_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0425870c453e_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0425870c453e_11.response = .yes :=
  triggered_iff check_0425870c453e_11 e
example : tests check_0425870c453e_11 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十二条（节选）　因规划修改给利害关系人造成损失的，应当依法给予补偿。
完整前件与应办分支
-/
def check_0425870c453e_12 : Rule :=
  ⟨"因规划修改给利害关系人造成损失的", "应当依法给予补偿", .duty⟩
theorem rule_0425870c453e_12 (e : Evidence) :
    applyRule check_0425870c453e_12 e = result check_0425870c453e_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0425870c453e_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0425870c453e_12.response = .yes :=
  triggered_iff check_0425870c453e_12 e
example : tests check_0425870c453e_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
