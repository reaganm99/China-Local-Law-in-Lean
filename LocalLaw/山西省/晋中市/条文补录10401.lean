import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第四条（节选）　市、县（市、区）人民政府组织领导中小学校、幼儿园的规划和建设工作，将中小学校、幼儿园规划和建设纳入国民经济和社会发展规划、国土空间规划，建立联席会议制度，协调解决中小学校、幼儿园规划和建设的重大问题。
工作措施与目标分列核对
-/
def check_0515e26b9ec8_4 : Rule :=
  ⟨"市、县（市、区）人民政府", ["组织"], "领导中小学校、幼儿园的规划和建设工作，将中小学校、幼儿园规划和建设纳入国民经济和社会发展规划、国土空间规划，建立联席会议制度，协调解决中小学校、幼儿园规划和建设的重大问题"⟩
theorem rule_0515e26b9ec8_4 (e : Evidence) (f : String → Fact) :
    ((review check_0515e26b9ec8_4 e).1 = .recorded ↔
      check_0515e26b9ec8_4.verbs ≠ [] ∧ e.scope check_0515e26b9ec8_4.context = .yes ∧
      e.sameSubject check_0515e26b9ec8_4.subject = .yes ∧
      ∀ v ∈ check_0515e26b9ec8_4.verbs, e.measure v check_0515e26b9ec8_4.subject = .yes) ∧
    review check_0515e26b9ec8_4 {e with outcome := f} = ((review check_0515e26b9ec8_4 e).1, f check_0515e26b9ec8_4.subject) :=
  ⟨recorded_iff check_0515e26b9ec8_4 e, outcome_independent check_0515e26b9ec8_4 e f⟩
example : tests check_0515e26b9ec8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
