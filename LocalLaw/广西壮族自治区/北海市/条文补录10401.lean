import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二十二条（节选）　鼓励、支持在景区周边、特色村镇、历史文化街区、旅游度假区等区域，建设自然环境优美、生态环境良好、人文特色鲜明的特色民宿集群，支持培育地方民宿品牌，促进民宿产业与旅游、文创等相关产业融合发展。
两项措施逐项核对
-/
def check_81b656b923e3_22 : Rule :=
  ⟨"", ["鼓励", "支持"], "在景区周边、特色村镇、历史文化街区、旅游度假区等区域，建设自然环境优美、生态环境良好、人文特色鲜明的特色民宿集群，支持培育地方民宿品牌，促进民宿产业与旅游、文创等相关产业融合发展"⟩
theorem rule_81b656b923e3_22 (e : Evidence) (f : String → Fact) :
    ((review check_81b656b923e3_22 e).1 = .recorded ↔
      check_81b656b923e3_22.verbs ≠ [] ∧ e.scope check_81b656b923e3_22.context = .yes ∧
      e.sameSubject check_81b656b923e3_22.subject = .yes ∧
      ∀ v ∈ check_81b656b923e3_22.verbs, e.measure v check_81b656b923e3_22.subject = .yes) ∧
    review check_81b656b923e3_22 {e with outcome := f} = ((review check_81b656b923e3_22 e).1, f check_81b656b923e3_22.subject) :=
  ⟨recorded_iff check_81b656b923e3_22 e, outcome_independent check_81b656b923e3_22 e f⟩
example : tests check_81b656b923e3_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
