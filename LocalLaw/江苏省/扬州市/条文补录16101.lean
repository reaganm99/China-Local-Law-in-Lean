import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十五条（节选）　确因扬州古城保护需要，无法按照标准和规范设置的，由市公安机关消防机构会同规划主管部门、相关区人民政府制定防火安全保障方案，并指导相关单位采取补救措施。
分句明示条件·完整前件与指定办理分支
-/
def check_234192e19514_35 : Rule :=
  ⟨"确因扬州古城保护需要，无法按照标准和规范设置的", "由市公安机关消防机构会同规划主管部门、相关区人民政府制定防火安全保障方案，并指导相关单位采取补救措施", .assignment⟩
theorem rule_234192e19514_35 (e : Evidence) :
    applyRule check_234192e19514_35 e = result check_234192e19514_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_234192e19514_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_234192e19514_35.response = .yes :=
  triggered_iff check_234192e19514_35 e
example : tests check_234192e19514_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十八条（节选）　建设工程施工单位暂时不能开工建设的，应当参照本条例第十四条采取有效的扬尘污染防治措施。
分句明示条件·完整前件与应办分支
-/
def check_6a78c034ec17_18 : Rule :=
  ⟨"建设工程施工单位暂时不能开工建设的", "应当参照本条例第十四条采取有效的扬尘污染防治措施", .duty⟩
theorem rule_6a78c034ec17_18 (e : Evidence) :
    applyRule check_6a78c034ec17_18 e = result check_6a78c034ec17_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a78c034ec17_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a78c034ec17_18.response = .yes :=
  triggered_iff check_6a78c034ec17_18 e
example : tests check_6a78c034ec17_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第四十条（节选）　对劝阻不文明行为的人进行侮辱、殴打，违反治安管理规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_8833c3937c2f_40 : Rule :=
  ⟨"对劝阻不文明行为的人进行侮辱、殴打，违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_8833c3937c2f_40 (e : Evidence) :
    applyRule check_8833c3937c2f_40 e = result check_8833c3937c2f_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8833c3937c2f_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8833c3937c2f_40.response = .yes :=
  triggered_iff check_8833c3937c2f_40 e
example : tests check_8833c3937c2f_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十三条（节选）　畜禽养殖禁止区域划定后，确需调整的，应当根据法律、法规和有关技术规范的规定进行。
分句明示条件·完整前件与应办分支
-/
def check_71acaa7a4db3_13 : Rule :=
  ⟨"畜禽养殖禁止区域划定后，确需调整的", "应当根据法律、法规和有关技术规范的规定进行", .duty⟩
theorem rule_71acaa7a4db3_13 (e : Evidence) :
    applyRule check_71acaa7a4db3_13 e = result check_71acaa7a4db3_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_71acaa7a4db3_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_71acaa7a4db3_13.response = .yes :=
  triggered_iff check_71acaa7a4db3_13 e
example : tests check_71acaa7a4db3_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
