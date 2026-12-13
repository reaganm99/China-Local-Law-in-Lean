import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十一条（节选）　鼓励通过政府购买服务、合作共建等方式，支持社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供社区助餐服务。
地方行动与政策成效分开记录
-/
def check_c46b76b7736f_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "通过政府购买服务、合作共建等方式，支持社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供社区助餐服务"⟩
theorem rule_c46b76b7736f_21 (e : Evidence) (f : String → Fact) :
    ((review check_c46b76b7736f_21 e).1 = .recorded ↔
      check_c46b76b7736f_21.verbs ≠ [] ∧ e.scope check_c46b76b7736f_21.context = .yes ∧
      e.sameSubject check_c46b76b7736f_21.subject = .yes ∧
      ∀ v ∈ check_c46b76b7736f_21.verbs, e.measure v check_c46b76b7736f_21.subject = .yes) ∧
    review check_c46b76b7736f_21 {e with outcome := f} = ((review check_c46b76b7736f_21 e).1, f check_c46b76b7736f_21.subject) :=
  ⟨recorded_iff check_c46b76b7736f_21 e, outcome_independent check_c46b76b7736f_21 e f⟩
example : tests check_c46b76b7736f_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十条（节选）　实施科技型中小企业升级高新技术企业培育计划，引导科技型中小企业围绕国家重大科技工程、农高区重点产业和行业龙头企业集聚创新发展，提升农高区重点产业和产业链配套能力。
地方行动与政策成效分开记录
-/
def check_35dabc10bc83_30 : Rule :=
  ⟨"实施科技型中小企业升级高新技术企业", ["培育"], "计划，引导科技型中小企业围绕国家重大科技工程、农高区重点产业和行业龙头企业集聚创新发展，提升农高区重点产业和产业链配套能力"⟩
theorem rule_35dabc10bc83_30 (e : Evidence) (f : String → Fact) :
    ((review check_35dabc10bc83_30 e).1 = .recorded ↔
      check_35dabc10bc83_30.verbs ≠ [] ∧ e.scope check_35dabc10bc83_30.context = .yes ∧
      e.sameSubject check_35dabc10bc83_30.subject = .yes ∧
      ∀ v ∈ check_35dabc10bc83_30.verbs, e.measure v check_35dabc10bc83_30.subject = .yes) ∧
    review check_35dabc10bc83_30 {e with outcome := f} = ((review check_35dabc10bc83_30 e).1, f check_35dabc10bc83_30.subject) :=
  ⟨recorded_iff check_35dabc10bc83_30 e, outcome_independent check_35dabc10bc83_30 e f⟩
example : tests check_35dabc10bc83_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
