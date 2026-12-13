import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第二十八条（节选）　鼓励新能源在城市公交、建设工程和环卫特种车辆等方面的应用和推广。
工作措施与目标分列核对
-/
def check_1787aa1f89ec_28 : Rule :=
  ⟨"", ["鼓励"], "新能源在城市公交、建设工程和环卫特种车辆等方面的应用和推广"⟩
theorem rule_1787aa1f89ec_28 (e : Evidence) (f : String → Fact) :
    ((review check_1787aa1f89ec_28 e).1 = .recorded ↔
      check_1787aa1f89ec_28.verbs ≠ [] ∧ e.scope check_1787aa1f89ec_28.context = .yes ∧
      e.sameSubject check_1787aa1f89ec_28.subject = .yes ∧
      ∀ v ∈ check_1787aa1f89ec_28.verbs, e.measure v check_1787aa1f89ec_28.subject = .yes) ∧
    review check_1787aa1f89ec_28 {e with outcome := f} = ((review check_1787aa1f89ec_28 e).1, f check_1787aa1f89ec_28.subject) :=
  ⟨recorded_iff check_1787aa1f89ec_28 e, outcome_independent check_1787aa1f89ec_28 e f⟩
example : tests check_1787aa1f89ec_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
