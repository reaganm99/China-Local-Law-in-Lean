import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第四十五条（节选）　违反第一款规定的，按照国家有关法律、法规处理。
分句明示条件·完整前件与适用依据分支
-/
def check_8483990dde02_45 : Rule :=
  ⟨"违反第一款规定的", "按照国家有关法律、法规处理", .referral⟩
theorem rule_8483990dde02_45 (e : Evidence) :
    applyRule check_8483990dde02_45 e = result check_8483990dde02_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8483990dde02_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8483990dde02_45.response = .yes :=
  triggered_iff check_8483990dde02_45 e
example : tests check_8483990dde02_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第五十九条（节选）　侮辱、殴打城市管理执法人员或阻挠其履行职务的，由公安部门依照《中华人民共和国治安管理处罚法》予以处罚；
分句明示条件·完整前件与指定办理分支
-/
def check_8483990dde02_59 : Rule :=
  ⟨"侮辱、殴打城市管理执法人员或阻挠其履行职务的", "由公安部门依照《中华人民共和国治安管理处罚法》予以处罚", .assignment⟩
theorem rule_8483990dde02_59 (e : Evidence) :
    applyRule check_8483990dde02_59 e = result check_8483990dde02_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8483990dde02_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8483990dde02_59.response = .yes :=
  triggered_iff check_8483990dde02_59 e
example : tests check_8483990dde02_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十一条（节选）　城市管理综合行政执法部门依法集中行使本条例所规定行政处罚权的，可以实施法律、法规规定的与行政处罚权有关的行政强制措施。
分句明示条件·完整前件与可选分支
-/
def check_9a37abb5fb9a_11 : Rule :=
  ⟨"城市管理综合行政执法部门依法集中行使本条例所规定行政处罚权的", "可以实施法律、法规规定的与行政处罚权有关的行政强制措施", .option⟩
theorem rule_9a37abb5fb9a_11 (e : Evidence) :
    applyRule check_9a37abb5fb9a_11 e = result check_9a37abb5fb9a_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a37abb5fb9a_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a37abb5fb9a_11.response = .yes :=
  triggered_iff check_9a37abb5fb9a_11 e
example : tests check_9a37abb5fb9a_11 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第三十四条（节选）　殡葬管理和服务人员弄虚作假、刁难丧主的，由所在单位或者上级主管部门视情节轻重，给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_dca72305f2b7_34 : Rule :=
  ⟨"殡葬管理和服务人员弄虚作假、刁难丧主的", "由所在单位或者上级主管部门视情节轻重，给予行政处分", .assignment⟩
theorem rule_dca72305f2b7_34 (e : Evidence) :
    applyRule check_dca72305f2b7_34 e = result check_dca72305f2b7_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dca72305f2b7_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dca72305f2b7_34.response = .yes :=
  triggered_iff check_dca72305f2b7_34 e
example : tests check_dca72305f2b7_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
