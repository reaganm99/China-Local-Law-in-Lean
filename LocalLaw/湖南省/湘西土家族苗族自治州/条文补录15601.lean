import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十三条（节选）　鼓励献血管理机构、人体器官捐献管理机构建立献血者和捐献者数据库，依法实施信息共享，优化办事流程，为献血者和捐献者及其配偶、父母、子女提供便捷服务。
地方行动与政策成效分开记录
-/
def check_41ac4967feaa_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "献血管理机构、人体器官捐献管理机构建立献血者和捐献者数据库，依法实施信息共享，优化办事流程，为献血者和捐献者及其配偶、父母、子女提供便捷服务"⟩
theorem rule_41ac4967feaa_23 (e : Evidence) (f : String → Fact) :
    ((review check_41ac4967feaa_23 e).1 = .recorded ↔
      check_41ac4967feaa_23.verbs ≠ [] ∧ e.scope check_41ac4967feaa_23.context = .yes ∧
      e.sameSubject check_41ac4967feaa_23.subject = .yes ∧
      ∀ v ∈ check_41ac4967feaa_23.verbs, e.measure v check_41ac4967feaa_23.subject = .yes) ∧
    review check_41ac4967feaa_23 {e with outcome := f} = ((review check_41ac4967feaa_23 e).1, f check_41ac4967feaa_23.subject) :=
  ⟨recorded_iff check_41ac4967feaa_23 e, outcome_independent check_41ac4967feaa_23 e f⟩
example : tests check_41ac4967feaa_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十七条（节选）　鼓励志愿者、志愿者组织参与气象灾害防御科普宣传、应急演练和灾害救援等活动。
地方行动与政策成效分开记录
-/
def check_3245bf218c37_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "志愿者、志愿者组织参与气象灾害防御科普宣传、应急演练和灾害救援等活动"⟩
theorem rule_3245bf218c37_27 (e : Evidence) (f : String → Fact) :
    ((review check_3245bf218c37_27 e).1 = .recorded ↔
      check_3245bf218c37_27.verbs ≠ [] ∧ e.scope check_3245bf218c37_27.context = .yes ∧
      e.sameSubject check_3245bf218c37_27.subject = .yes ∧
      ∀ v ∈ check_3245bf218c37_27.verbs, e.measure v check_3245bf218c37_27.subject = .yes) ∧
    review check_3245bf218c37_27 {e with outcome := f} = ((review check_3245bf218c37_27 e).1, f check_3245bf218c37_27.subject) :=
  ⟨recorded_iff check_3245bf218c37_27 e, outcome_independent check_3245bf218c37_27 e f⟩
example : tests check_3245bf218c37_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
