import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第二十条（节选）　产权或者管理单位、个人无法确定的，由当地人民政府组织封闭。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c2dd07cbd482_20 : Rule :=
  ⟨"产权或者管理单位、个人无法确定的", "由当地人民政府组织封闭", .assignment⟩
theorem rule_c2dd07cbd482_20 (e : Evidence) :
    applyRule check_c2dd07cbd482_20 e = result check_c2dd07cbd482_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2dd07cbd482_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2dd07cbd482_20.response = .yes :=
  triggered_iff check_c2dd07cbd482_20 e
example : tests check_c2dd07cbd482_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第二十条（节选）　业主大会对业主投票权的计算有约定的，从其约定；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_6a0924ef5b6d_20 : Rule :=
  ⟨"业主大会对业主投票权的计算有约定的", "从其约定", .referral⟩
theorem rule_6a0924ef5b6d_20 (e : Evidence) :
    applyRule check_6a0924ef5b6d_20 e = result check_6a0924ef5b6d_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a0924ef5b6d_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a0924ef5b6d_20.response = .yes :=
  triggered_iff check_6a0924ef5b6d_20 e
example : tests check_6a0924ef5b6d_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十七条（节选）　侵害人或者其监护人无力承担的，由公民所在单位按工伤处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fae13ab59e26_27 : Rule :=
  ⟨"侵害人或者其监护人无力承担的", "由公民所在单位按工伤处理", .assignment⟩
theorem rule_fae13ab59e26_27 (e : Evidence) :
    applyRule check_fae13ab59e26_27 e = result check_fae13ab59e26_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fae13ab59e26_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fae13ab59e26_27.response = .yes :=
  triggered_iff check_fae13ab59e26_27 e
example : tests check_fae13ab59e26_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第二十五条（节选）　鉴定对象有违纪行为的，由考评人员视情节轻重，分别给予劝告、警告、中止考核、宣布成绩无效的处理，并将处理结果填写在考场记录上。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_55e8a2cee520_25 : Rule :=
  ⟨"鉴定对象有违纪行为的", "由考评人员视情节轻重，分别给予劝告、警告、中止考核、宣布成绩无效的处理，并将处理结果填写在考场记录上", .assignment⟩
theorem rule_55e8a2cee520_25 (e : Evidence) :
    applyRule check_55e8a2cee520_25 e = result check_55e8a2cee520_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_55e8a2cee520_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_55e8a2cee520_25.response = .yes :=
  triggered_iff check_55e8a2cee520_25 e
example : tests check_55e8a2cee520_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
