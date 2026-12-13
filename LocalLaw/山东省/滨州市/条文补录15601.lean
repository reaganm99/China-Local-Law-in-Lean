import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第八条（节选）　建立全民参与网格管理工作机制，鼓励村民、居民利用信息化技术手段，参与网格化服务管理工作，弘扬社会主义核心价值观，促进互帮互助、邻里和谐、社会稳定。
地方行动与政策成效分开记录
-/
def check_bdce0a67b747_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "全民参与网格管理工作机制，鼓励村民、居民利用信息化技术手段，参与网格化服务管理工作，弘扬社会主义核心价值观，促进互帮互助、邻里和谐、社会稳定"⟩
theorem rule_bdce0a67b747_8 (e : Evidence) (f : String → Fact) :
    ((review check_bdce0a67b747_8 e).1 = .recorded ↔
      check_bdce0a67b747_8.verbs ≠ [] ∧ e.scope check_bdce0a67b747_8.context = .yes ∧
      e.sameSubject check_bdce0a67b747_8.subject = .yes ∧
      ∀ v ∈ check_bdce0a67b747_8.verbs, e.measure v check_bdce0a67b747_8.subject = .yes) ∧
    review check_bdce0a67b747_8 {e with outcome := f} = ((review check_bdce0a67b747_8 e).1, f check_bdce0a67b747_8.subject) :=
  ⟨recorded_iff check_bdce0a67b747_8 e, outcome_independent check_bdce0a67b747_8 e f⟩
example : tests check_bdce0a67b747_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
