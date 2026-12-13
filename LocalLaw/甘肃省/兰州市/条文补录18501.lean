import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或提起诉讼，逾期不申请复议也不起诉，又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_ea376b4fdee0_26 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可以依法申请复议或提起诉讼，逾期不申请复议也不起诉，又不履行处罚决定的", "由作出处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_ea376b4fdee0_26 (e : Evidence) :
    applyRule check_ea376b4fdee0_26 e = result check_ea376b4fdee0_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea376b4fdee0_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea376b4fdee0_26.response = .yes :=
  triggered_iff check_ea376b4fdee0_26 e
example : tests check_ea376b4fdee0_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼，逾期不申请复议也不起诉，又不履行处罚决定的，由有权行政机关或者人民法院强制执行。
按条内指引核对完整前件与行权分支
-/
def check_1fa8fa7fea79_42 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼，逾期不申请复议也不起诉，又不履行处罚决定的", "由有权行政机关或者人民法院强制执行", .right⟩
theorem rule_1fa8fa7fea79_42 (e : Evidence) :
    applyRule check_1fa8fa7fea79_42 e = result check_1fa8fa7fea79_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1fa8fa7fea79_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1fa8fa7fea79_42.response = .yes :=
  triggered_iff check_1fa8fa7fea79_42 e
example : tests check_1fa8fa7fea79_42 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第三十九条（节选）　经确定的人工影响天气作业地点不得擅自变动，确需变动的，应当按照前款规定重新确定。
按条内指引核对完整前件与应办分支
-/
def check_dd3e8bf2a08b_39 : Rule :=
  ⟨"经确定的人工影响天气作业地点不得擅自变动，确需变动的", "应当按照前款规定重新确定", .duty⟩
theorem rule_dd3e8bf2a08b_39 (e : Evidence) :
    applyRule check_dd3e8bf2a08b_39 e = result check_dd3e8bf2a08b_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd3e8bf2a08b_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd3e8bf2a08b_39.response = .yes :=
  triggered_iff check_dd3e8bf2a08b_39 e
example : tests check_dd3e8bf2a08b_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第九条（节选）　采取前款规定的限制、禁止通行措施，对经济社会发展有重大影响、涉及重大公共利益或者社会公众切身利益的，应当按照重大行政决策程序作出相应决定。
按条内指引核对完整前件与应办分支
-/
def check_8e6dd975685d_9 : Rule :=
  ⟨"采取前款规定的限制、禁止通行措施，对经济社会发展有重大影响、涉及重大公共利益或者社会公众切身利益的", "应当按照重大行政决策程序作出相应决定", .duty⟩
theorem rule_8e6dd975685d_9 (e : Evidence) :
    applyRule check_8e6dd975685d_9 e = result check_8e6dd975685d_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e6dd975685d_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e6dd975685d_9.response = .yes :=
  triggered_iff check_8e6dd975685d_9 e
example : tests check_8e6dd975685d_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
