import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第十七条（节选）　农业机械在《中华人民共和国道路交通安全法》规定的道路上发生的违法违章行为和交通事故的处理，由公安交通管理部门负责。
事项与原文指定办理方
-/
def check_e964c7842c5b_17 : Rule :=
  ⟨"农业机械在《中华人民共和国道路交通安全法》规定的道路上发生的违法违章行为和交通事故的处理，", "由公安交通管理部门负责", .assignment⟩
theorem rule_e964c7842c5b_17 (e : Evidence) :
    applyRule check_e964c7842c5b_17 e = result check_e964c7842c5b_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e964c7842c5b_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e964c7842c5b_17.response = .yes :=
  triggered_iff check_e964c7842c5b_17 e
example : tests check_e964c7842c5b_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第十六条（节选）　本条例实施前已经批准且未确定运营期限的线路，由市城市公共客运交通管理机构根据有关规定对经营者予以考核；
事项与原文指定办理方
-/
def check_1af9c50b099a_16 : Rule :=
  ⟨"本条例实施前已经批准且未确定运营期限的线路，", "由市城市公共客运交通管理机构根据有关规定对经营者予以考核", .assignment⟩
theorem rule_1af9c50b099a_16 (e : Evidence) :
    applyRule check_1af9c50b099a_16 e = result check_1af9c50b099a_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1af9c50b099a_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1af9c50b099a_16.response = .yes :=
  triggered_iff check_1af9c50b099a_16 e
example : tests check_1af9c50b099a_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第五十六条（节选）　对违反道路交通安全法律、法规和本办法的行为，由公安交管部门依照《中华人民共和国道路交通安全法》等法律、法规和本办法的规定处理。
事项与原文指定办理方
-/
def check_d0d85bf6baa2_56 : Rule :=
  ⟨"对违反道路交通安全法律、法规和本办法的行为，", "由公安交管部门依照《中华人民共和国道路交通安全法》等法律、法规和本办法的规定处理", .assignment⟩
theorem rule_d0d85bf6baa2_56 (e : Evidence) :
    applyRule check_d0d85bf6baa2_56 e = result check_d0d85bf6baa2_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d0d85bf6baa2_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d0d85bf6baa2_56.response = .yes :=
  triggered_iff check_d0d85bf6baa2_56 e
example : tests check_d0d85bf6baa2_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
