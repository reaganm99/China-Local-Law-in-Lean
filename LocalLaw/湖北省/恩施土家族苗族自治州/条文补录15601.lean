import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第八条（节选）　鼓励茶叶加工企业进行技术改造、设备更新和工艺提升，推行清洁化、标准化、智能化生产，提升加工技术水平。
地方行动与政策成效分开记录
-/
def check_da81aaf6bfe0_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "茶叶加工企业进行技术改造、设备更新和工艺提升，推行清洁化、标准化、智能化生产，提升加工技术水平"⟩
theorem rule_da81aaf6bfe0_8 (e : Evidence) (f : String → Fact) :
    ((review check_da81aaf6bfe0_8 e).1 = .recorded ↔
      check_da81aaf6bfe0_8.verbs ≠ [] ∧ e.scope check_da81aaf6bfe0_8.context = .yes ∧
      e.sameSubject check_da81aaf6bfe0_8.subject = .yes ∧
      ∀ v ∈ check_da81aaf6bfe0_8.verbs, e.measure v check_da81aaf6bfe0_8.subject = .yes) ∧
    review check_da81aaf6bfe0_8 {e with outcome := f} = ((review check_da81aaf6bfe0_8 e).1, f check_da81aaf6bfe0_8.subject) :=
  ⟨recorded_iff check_da81aaf6bfe0_8 e, outcome_independent check_da81aaf6bfe0_8 e f⟩
example : tests check_da81aaf6bfe0_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十五条（节选）　鼓励茶叶生产经营主体适度规模化经营，采取基地全程托管、订单生产、股权合作等措施，推进统防统管。
地方行动与政策成效分开记录
-/
def check_da81aaf6bfe0_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "茶叶生产经营主体适度规模化经营，采取基地全程托管、订单生产、股权合作等措施，推进统防统管"⟩
theorem rule_da81aaf6bfe0_15 (e : Evidence) (f : String → Fact) :
    ((review check_da81aaf6bfe0_15 e).1 = .recorded ↔
      check_da81aaf6bfe0_15.verbs ≠ [] ∧ e.scope check_da81aaf6bfe0_15.context = .yes ∧
      e.sameSubject check_da81aaf6bfe0_15.subject = .yes ∧
      ∀ v ∈ check_da81aaf6bfe0_15.verbs, e.measure v check_da81aaf6bfe0_15.subject = .yes) ∧
    review check_da81aaf6bfe0_15 {e with outcome := f} = ((review check_da81aaf6bfe0_15 e).1, f check_da81aaf6bfe0_15.subject) :=
  ⟨recorded_iff check_da81aaf6bfe0_15 e, outcome_independent check_da81aaf6bfe0_15 e f⟩
example : tests check_da81aaf6bfe0_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
