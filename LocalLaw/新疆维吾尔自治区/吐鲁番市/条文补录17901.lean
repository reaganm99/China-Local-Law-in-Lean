import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十四条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_e0cec71978f7_24 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_e0cec71978f7_24 (e : Evidence) (f : String → Fact) :
    ((review check_e0cec71978f7_24 e).1 = .recorded ↔
      check_e0cec71978f7_24.verbs ≠ [] ∧ e.scope check_e0cec71978f7_24.context = .yes ∧
      e.sameSubject check_e0cec71978f7_24.subject = .yes ∧
      ∀ v ∈ check_e0cec71978f7_24.verbs, e.measure v check_e0cec71978f7_24.subject = .yes) ∧
    review check_e0cec71978f7_24 {e with outcome := f} = ((review check_e0cec71978f7_24 e).1, f check_e0cec71978f7_24.subject) :=
  ⟨recorded_iff check_e0cec71978f7_24 e, outcome_independent check_e0cec71978f7_24 e f⟩
example : tests check_e0cec71978f7_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
