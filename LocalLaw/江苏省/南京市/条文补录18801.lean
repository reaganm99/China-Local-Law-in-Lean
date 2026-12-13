import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十三条（节选）　常务委员会会议审议前款所列法规案，在全体会议上听取提案人的说明和有关专门委员会、常务委员会有关工作机构的审议或者审查意见，由分组会议进行审议；
事项与原文指定办理方
-/
def check_6e31a4b6b7a9_43 : Rule :=
  ⟨"常务委员会会议审议前款所列法规案，在全体会议上听取提案人的说明和有关专门委员会、常务委员会有关工作机构的审议或者审查意见，", "由分组会议进行审议", .assignment⟩
theorem rule_6e31a4b6b7a9_43 (e : Evidence) :
    applyRule check_6e31a4b6b7a9_43 e = result check_6e31a4b6b7a9_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6e31a4b6b7a9_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6e31a4b6b7a9_43.response = .yes :=
  triggered_iff check_6e31a4b6b7a9_43 e
example : tests check_6e31a4b6b7a9_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第十九条（节选）　本条例实施前已由市、县地名委员会编入地名工具书、仍在使用的地名，视为标准地名。
事项与原文指定办理方
-/
def check_607306b04582_19 : Rule :=
  ⟨"本条例实施前已", "由市、县地名委员会编入地名工具书、仍在使用的地名，视为标准地名", .assignment⟩
theorem rule_607306b04582_19 (e : Evidence) :
    applyRule check_607306b04582_19 e = result check_607306b04582_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_607306b04582_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_607306b04582_19.response = .yes :=
  triggered_iff check_607306b04582_19 e
example : tests check_607306b04582_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第九条（节选）　对在院前医疗急救工作中做出显著成绩的单位和个人，由卫生健康行政主管部门按照相关规定予以表彰和奖励。
事项与原文指定办理方
-/
def check_fffddb5d76b9_9 : Rule :=
  ⟨"对在院前医疗急救工作中做出显著成绩的单位和个人，", "由卫生健康行政主管部门按照相关规定予以表彰和奖励", .assignment⟩
theorem rule_fffddb5d76b9_9 (e : Evidence) :
    applyRule check_fffddb5d76b9_9 e = result check_fffddb5d76b9_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fffddb5d76b9_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fffddb5d76b9_9.response = .yes :=
  triggered_iff check_fffddb5d76b9_9 e
example : tests check_fffddb5d76b9_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
