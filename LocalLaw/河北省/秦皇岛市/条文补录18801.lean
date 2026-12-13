import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第十三条（节选）　立法规划和年度立法计划由常务委员会法制工作机构按照常务委员会的要求督促落实，有关的专门委员会、常务委员会工作机构和市人民政府法制机构在各自职责范围内组织实施。
事项与原文指定办理方
-/
def check_cc8a510eee99_13 : Rule :=
  ⟨"立法规划和年度立法计划", "由常务委员会法制工作机构按照常务委员会的要求督促落实，有关的专门委员会、常务委员会工作机构和市人民政府法制机构在各自职责范围内组织实施", .assignment⟩
theorem rule_cc8a510eee99_13 (e : Evidence) :
    applyRule check_cc8a510eee99_13 e = result check_cc8a510eee99_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc8a510eee99_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc8a510eee99_13.response = .yes :=
  triggered_iff check_cc8a510eee99_13 e
example : tests check_cc8a510eee99_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第九条（节选）　市、县（区）爱卫会由同级人民政府的卫生健康、城市管理综合执法、农业农村、旅游和文化广电、住房和城乡建设、生态环境、市场监督管理、交通运输、体育、教育、公安等有关部门和单位组成，工作实行成员单位分工负责制。
事项与原文指定办理方
-/
def check_56ab34e53f30_9 : Rule :=
  ⟨"市、县（区）爱卫会", "由同级人民政府的卫生健康、城市管理综合执法、农业农村、旅游和文化广电、住房和城乡建设、生态环境、市场监督管理、交通运输、体育、教育、公安等有关部门和单位组成，工作实行成员单位分工负责制", .assignment⟩
theorem rule_56ab34e53f30_9 (e : Evidence) :
    applyRule check_56ab34e53f30_9 e = result check_56ab34e53f30_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56ab34e53f30_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56ab34e53f30_9.response = .yes :=
  triggered_iff check_56ab34e53f30_9 e
example : tests check_56ab34e53f30_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第八十条（节选）　根据国家、省法律法规规定和有关决定相对集中行使行政处罚权的，行政处罚权由相关政府部门或者街道办事处、乡镇人民政府行使。
事项与原文指定办理方
-/
def check_a896823fe225_80 : Rule :=
  ⟨"根据国家、省法律法规规定和有关决定相对集中行使行政处罚权的，行政处罚权", "由相关政府部门或者街道办事处、乡镇人民政府行使", .assignment⟩
theorem rule_a896823fe225_80 (e : Evidence) :
    applyRule check_a896823fe225_80 e = result check_a896823fe225_80.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a896823fe225_80.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a896823fe225_80.response = .yes :=
  triggered_iff check_a896823fe225_80 e
example : tests check_a896823fe225_80 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
