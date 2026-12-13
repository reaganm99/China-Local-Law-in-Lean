import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十一条（节选）　犬只伤人的，由区主管部门对伤人犬只实施暂扣，连续进行医学观察七日，以确认是否患有狂犬病。
按条内指引核对完整前件与指定办理分支
-/
def check_34e6d804f432_21 : Rule :=
  ⟨"犬只伤人的", "由区主管部门对伤人犬只实施暂扣，连续进行医学观察七日，以确认是否患有狂犬病", .assignment⟩
theorem rule_34e6d804f432_21 (e : Evidence) :
    applyRule check_34e6d804f432_21 e = result check_34e6d804f432_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34e6d804f432_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34e6d804f432_21.response = .yes :=
  triggered_iff check_34e6d804f432_21 e
example : tests check_34e6d804f432_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二十七条（节选）　应当申请领取施工许可证的建筑工程未取得施工许可证的，不得开工。
按条内指引核对完整前件与禁止分支
-/
def check_0fff5969e256_27 : Rule :=
  ⟨"应当申请领取施工许可证的建筑工程未取得施工许可证的", "不得开工", .ban⟩
theorem rule_0fff5969e256_27 (e : Evidence) :
    applyRule check_0fff5969e256_27 e = result check_0fff5969e256_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fff5969e256_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fff5969e256_27.response = .yes :=
  triggered_iff check_0fff5969e256_27 e
example : tests check_0fff5969e256_27 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第四十三条（节选）　根据本条例的规定，单位用户应当利用污水、中水或者海水而不利用的，水务主管部门可以按照可利用数量相应核减其用水计划。
按条内指引核对完整前件与可选分支
-/
def check_cbe905faf8ac_43 : Rule :=
  ⟨"根据本条例的规定，单位用户应当利用污水、中水或者海水而不利用的", "水务主管部门可以按照可利用数量相应核减其用水计划", .option⟩
theorem rule_cbe905faf8ac_43 (e : Evidence) :
    applyRule check_cbe905faf8ac_43 e = result check_cbe905faf8ac_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cbe905faf8ac_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cbe905faf8ac_43.response = .yes :=
  triggered_iff check_cbe905faf8ac_43 e
example : tests check_cbe905faf8ac_43 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
