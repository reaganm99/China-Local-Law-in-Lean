import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的，适用特别规定；
分句明示条件·完整前件与适用依据分支
-/
def check_239aa8b2b51d_56 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的", "适用特别规定", .referral⟩
theorem rule_239aa8b2b51d_56 (e : Evidence) :
    applyRule check_239aa8b2b51d_56 e = result check_239aa8b2b51d_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_239aa8b2b51d_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_239aa8b2b51d_56.response = .yes :=
  triggered_iff check_239aa8b2b51d_56 e
example : tests check_239aa8b2b51d_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第三十二条（节选）　对劝阻、制止和举报、投诉不文明行为的人员采取威胁、侮辱、殴打等方式打击报复，违反治安管理规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_9c19719dea49_32 : Rule :=
  ⟨"对劝阻、制止和举报、投诉不文明行为的人员采取威胁、侮辱、殴打等方式打击报复，违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_9c19719dea49_32 (e : Evidence) :
    applyRule check_9c19719dea49_32 e = result check_9c19719dea49_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c19719dea49_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c19719dea49_32.response = .yes :=
  triggered_iff check_9c19719dea49_32 e
example : tests check_9c19719dea49_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
