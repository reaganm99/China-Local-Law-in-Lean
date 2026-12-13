import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第二十一条（节选）　有下列行为之一的，由市教育行政主管部门会同监察部门对有关单位进行处理，责令限期改正。
按条内指引核对完整前件与指定办理分支
-/
def check_c2c3829f3f39_21 : Rule :=
  ⟨"有下列行为之一的", "由市教育行政主管部门会同监察部门对有关单位进行处理，责令限期改正", .assignment⟩
theorem rule_c2c3829f3f39_21 (e : Evidence) :
    applyRule check_c2c3829f3f39_21 e = result check_c2c3829f3f39_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2c3829f3f39_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2c3829f3f39_21.response = .yes :=
  triggered_iff check_c2c3829f3f39_21 e
example : tests check_c2c3829f3f39_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三十六条（节选）　违反本条例，有下列行为之一的，由旗县级人民政府建设行政主管部门责令停止施工，限期改正，没收非法所得。
按条内指引核对完整前件与指定办理分支
-/
def check_5da3b8f500b4_36 : Rule :=
  ⟨"违反本条例，有下列行为之一的", "由旗县级人民政府建设行政主管部门责令停止施工，限期改正，没收非法所得", .assignment⟩
theorem rule_5da3b8f500b4_36 (e : Evidence) :
    applyRule check_5da3b8f500b4_36 e = result check_5da3b8f500b4_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5da3b8f500b4_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5da3b8f500b4_36.response = .yes :=
  triggered_iff check_5da3b8f500b4_36 e
example : tests check_5da3b8f500b4_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第四十六条（节选）　爱国卫生工作人员滥用职权、徇私舞弊、玩忽职守的，由其所在单位或者有关机关依法给予行政处分，构成犯罪的依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_0efe65f382f1_46 : Rule :=
  ⟨"爱国卫生工作人员滥用职权、徇私舞弊、玩忽职守的", "由其所在单位或者有关机关依法给予行政处分，构成犯罪的依法追究刑事责任", .assignment⟩
theorem rule_0efe65f382f1_46 (e : Evidence) :
    applyRule check_0efe65f382f1_46 e = result check_0efe65f382f1_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0efe65f382f1_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0efe65f382f1_46.response = .yes :=
  triggered_iff check_0efe65f382f1_46 e
example : tests check_0efe65f382f1_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
