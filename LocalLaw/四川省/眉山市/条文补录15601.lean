import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十八条（节选）　加强成德眉资区域协同，协调制定有利于区域大气环境质量改善的产业发展规划及政策，建立大气污染联合防治协调机制，落实大气污染防治目标责任，实现成德眉资区域大气污染防治工作基本同步，重点内容基本统一，确保大气污染防治工作有效进行。
地方行动与政策成效分开记录
-/
def check_5ab7482024a3_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "成德眉资区域协同，协调制定有利于区域大气环境质量改善的产业发展规划及政策，建立大气污染联合防治协调机制，落实大气污染防治目标责任，实现成德眉资区域大气污染防治工作基本同步，重点内容基本统一，确保大气污染防治工作有效进行"⟩
theorem rule_5ab7482024a3_38 (e : Evidence) (f : String → Fact) :
    ((review check_5ab7482024a3_38 e).1 = .recorded ↔
      check_5ab7482024a3_38.verbs ≠ [] ∧ e.scope check_5ab7482024a3_38.context = .yes ∧
      e.sameSubject check_5ab7482024a3_38.subject = .yes ∧
      ∀ v ∈ check_5ab7482024a3_38.verbs, e.measure v check_5ab7482024a3_38.subject = .yes) ∧
    review check_5ab7482024a3_38 {e with outcome := f} = ((review check_5ab7482024a3_38 e).1, f check_5ab7482024a3_38.subject) :=
  ⟨recorded_iff check_5ab7482024a3_38 e, outcome_independent check_5ab7482024a3_38 e f⟩
example : tests check_5ab7482024a3_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
