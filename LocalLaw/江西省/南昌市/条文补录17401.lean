import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五十四条（节选）　公安机关、国家安全机关在实施司法行为时，适用本章规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_f9422a839238_54 : Rule :=
  ⟨"公安机关、国家安全机关在实施司法行为时", "适用本章规定", .referral⟩
theorem rule_f9422a839238_54 (e : Evidence) :
    applyRule check_f9422a839238_54 e = result check_f9422a839238_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9422a839238_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9422a839238_54.response = .yes :=
  triggered_iff check_f9422a839238_54 e
example : tests check_f9422a839238_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第四十四条（节选）　有关法律、行政法规对行政处罚的决定机关另有规定的，适用其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_4731334622b0_44 : Rule :=
  ⟨"有关法律、行政法规对行政处罚的决定机关另有规定的", "适用其规定", .referral⟩
theorem rule_4731334622b0_44 (e : Evidence) :
    applyRule check_4731334622b0_44 e = result check_4731334622b0_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4731334622b0_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4731334622b0_44.response = .yes :=
  triggered_iff check_4731334622b0_44 e
example : tests check_4731334622b0_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十条（节选）　向排水管渠内排入渣土以及建设施工中的灰浆、泥浆，或者向排水管渠排放废气以及倾倒有毒有害、易燃易爆危害物品的，由市政行政管理部门责令清除，并处2000元以上5000元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_626236e74fa5_40 : Rule :=
  ⟨"向排水管渠内排入渣土以及建设施工中的灰浆、泥浆，或者向排水管渠排放废气以及倾倒有毒有害、易燃易爆危害物品的", "由市政行政管理部门责令清除，并处2000元以上5000元以下罚款", .assignment⟩
theorem rule_626236e74fa5_40 (e : Evidence) :
    applyRule check_626236e74fa5_40 e = result check_626236e74fa5_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_626236e74fa5_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_626236e74fa5_40.response = .yes :=
  triggered_iff check_626236e74fa5_40 e
example : tests check_626236e74fa5_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第四十一条（节选）　公安消防队人员不足或者建立政府专职消防队的，各级人民政府可以根据国家和省有关规定招用符合条件的合同制消防员，承担防火、灭火和应急救援等工作任务；
条件或办理时点对应的完整前件与可选分支
-/
def check_41fd782ea5b0_41 : Rule :=
  ⟨"公安消防队人员不足或者建立政府专职消防队的", "各级人民政府可以根据国家和省有关规定招用符合条件的合同制消防员，承担防火、灭火和应急救援等工作任务", .option⟩
theorem rule_41fd782ea5b0_41 (e : Evidence) :
    applyRule check_41fd782ea5b0_41 e = result check_41fd782ea5b0_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41fd782ea5b0_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41fd782ea5b0_41.response = .yes :=
  triggered_iff check_41fd782ea5b0_41 e
example : tests check_41fd782ea5b0_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十一条（节选）　情况紧急的，由医疗机构垫付。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9d688e19a9fb_21 : Rule :=
  ⟨"情况紧急的", "由医疗机构垫付", .assignment⟩
theorem rule_9d688e19a9fb_21 (e : Evidence) :
    applyRule check_9d688e19a9fb_21 e = result check_9d688e19a9fb_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d688e19a9fb_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d688e19a9fb_21.response = .yes :=
  triggered_iff check_9d688e19a9fb_21 e
example : tests check_9d688e19a9fb_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十五条（节选）　情节严重的，由上级机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予行政处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_047e107cf487_55 : Rule :=
  ⟨"情节严重的", "由上级机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予行政处分", .assignment⟩
theorem rule_047e107cf487_55 (e : Evidence) :
    applyRule check_047e107cf487_55 e = result check_047e107cf487_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_047e107cf487_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_047e107cf487_55.response = .yes :=
  triggered_iff check_047e107cf487_55 e
example : tests check_047e107cf487_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
