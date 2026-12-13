import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十九条（节选）　人民检察院依法履行法律监督职责，完善检调对接、刑事和解、公开听证、司法救助、律师参与化解和代理涉法涉诉信访案件等多元化解纠纷工作机制，引导当事人选择适宜的途径解决纠纷。
制度和政策行动的记录与成效分核
-/
def check_12f1d109c61f_29 : Rule :=
  ⟨"人民检察院依法履行法律监督职责，", ["完善"], "检调对接、刑事和解、公开听证、司法救助、律师参与化解和代理涉法涉诉信访案件等多元化解纠纷工作机制，引导当事人选择适宜的途径解决纠纷"⟩
theorem rule_12f1d109c61f_29 (e : Evidence) (f : String → Fact) :
    ((review check_12f1d109c61f_29 e).1 = .recorded ↔
      check_12f1d109c61f_29.verbs ≠ [] ∧ e.scope check_12f1d109c61f_29.context = .yes ∧
      e.sameSubject check_12f1d109c61f_29.subject = .yes ∧
      ∀ v ∈ check_12f1d109c61f_29.verbs, e.measure v check_12f1d109c61f_29.subject = .yes) ∧
    review check_12f1d109c61f_29 {e with outcome := f} = ((review check_12f1d109c61f_29 e).1, f check_12f1d109c61f_29.subject) :=
  ⟨recorded_iff check_12f1d109c61f_29 e, outcome_independent check_12f1d109c61f_29 e f⟩
example : tests check_12f1d109c61f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
