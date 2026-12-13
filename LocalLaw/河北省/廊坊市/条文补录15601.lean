import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第七条（节选）　积极推动京津冀养老服务协同发展，健全与京津在养老政策、标准、医养等领域的对接机制，承接京津老年人异地养老、康养服务。
地方行动与政策成效分开记录
-/
def check_33cafc872240_7 : Rule :=
  ⟨"积极", ["推动"], "京津冀养老服务协同发展，健全与京津在养老政策、标准、医养等领域的对接机制，承接京津老年人异地养老、康养服务"⟩
theorem rule_33cafc872240_7 (e : Evidence) (f : String → Fact) :
    ((review check_33cafc872240_7 e).1 = .recorded ↔
      check_33cafc872240_7.verbs ≠ [] ∧ e.scope check_33cafc872240_7.context = .yes ∧
      e.sameSubject check_33cafc872240_7.subject = .yes ∧
      ∀ v ∈ check_33cafc872240_7.verbs, e.measure v check_33cafc872240_7.subject = .yes) ∧
    review check_33cafc872240_7 {e with outcome := f} = ((review check_33cafc872240_7 e).1, f check_33cafc872240_7.subject) :=
  ⟨recorded_iff check_33cafc872240_7 e, outcome_independent check_33cafc872240_7 e f⟩
example : tests check_33cafc872240_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
