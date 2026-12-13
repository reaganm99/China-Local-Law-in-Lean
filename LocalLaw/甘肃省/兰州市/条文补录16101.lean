import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十七条（节选）　重点工程建设单位违反国家和省、市有关规定，非法转包建设工程、故意拖延工期及不承担相关义务的，应当依照有关法律、法规、规章的规定予以纠正并处罚；
分句明示条件·完整前件与应办分支
-/
def check_c5bd880177c3_17 : Rule :=
  ⟨"重点工程建设单位违反国家和省、市有关规定，非法转包建设工程、故意拖延工期及不承担相关义务的", "应当依照有关法律、法规、规章的规定予以纠正并处罚", .duty⟩
theorem rule_c5bd880177c3_17 (e : Evidence) :
    applyRule check_c5bd880177c3_17 e = result check_c5bd880177c3_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c5bd880177c3_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c5bd880177c3_17.response = .yes :=
  triggered_iff check_c5bd880177c3_17 e
example : tests check_c5bd880177c3_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第七十四条（节选）　违法建设当事人在法定期限内对行政处罚决定不申请行政复议或者提起行政诉讼，又不履行的，执法机关可以依法申请人民法院强制执行。
分句明示条件·完整前件与可选分支
-/
def check_63e4f5ba690c_74 : Rule :=
  ⟨"违法建设当事人在法定期限内对行政处罚决定不申请行政复议或者提起行政诉讼，又不履行的", "执法机关可以依法申请人民法院强制执行", .option⟩
theorem rule_63e4f5ba690c_74 (e : Evidence) :
    applyRule check_63e4f5ba690c_74 e = result check_63e4f5ba690c_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63e4f5ba690c_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63e4f5ba690c_74.response = .yes :=
  triggered_iff check_63e4f5ba690c_74 e
example : tests check_63e4f5ba690c_74 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第十一条（节选）　当事人对处罚决定不服的，可依法向作出处罚决定的上一级行政机关申请复议或向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_b7995debe37b_11 : Rule :=
  ⟨"当事人对处罚决定不服的", "可依法向作出处罚决定的上一级行政机关申请复议或向人民法院提起诉讼", .option⟩
theorem rule_b7995debe37b_11 (e : Evidence) :
    applyRule check_b7995debe37b_11 e = result check_b7995debe37b_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7995debe37b_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7995debe37b_11.response = .yes :=
  triggered_iff check_b7995debe37b_11 e
example : tests check_b7995debe37b_11 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第六十一条（节选）　违反本条例第三十四条规定，乘客无乘车凭证、持无效乘车凭证乘车或有其他逃票行为的，轨道交通运营单位可以按照线网最高单程票价补收票款；
分句明示条件·完整前件与可选分支
-/
def check_2472ad7ec116_61 : Rule :=
  ⟨"违反本条例第三十四条规定，乘客无乘车凭证、持无效乘车凭证乘车或有其他逃票行为的", "轨道交通运营单位可以按照线网最高单程票价补收票款", .option⟩
theorem rule_2472ad7ec116_61 (e : Evidence) :
    applyRule check_2472ad7ec116_61 e = result check_2472ad7ec116_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2472ad7ec116_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2472ad7ec116_61.response = .yes :=
  triggered_iff check_2472ad7ec116_61 e
example : tests check_2472ad7ec116_61 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
