import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第四条（节选）　扬尘污染防治坚持源头控制、综合防治、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_b054d8ec9ad5_4 : Rule :=
  ⟨"扬尘污染防治", ["坚持"], "源头控制、综合防治、公众参与、损害担责的原则"⟩
theorem rule_b054d8ec9ad5_4 (e : Evidence) (f : String → Fact) :
    ((review check_b054d8ec9ad5_4 e).1 = .recorded ↔
      check_b054d8ec9ad5_4.verbs ≠ [] ∧ e.scope check_b054d8ec9ad5_4.context = .yes ∧
      e.sameSubject check_b054d8ec9ad5_4.subject = .yes ∧
      ∀ v ∈ check_b054d8ec9ad5_4.verbs, e.measure v check_b054d8ec9ad5_4.subject = .yes) ∧
    review check_b054d8ec9ad5_4 {e with outcome := f} = ((review check_b054d8ec9ad5_4 e).1, f check_b054d8ec9ad5_4.subject) :=
  ⟨recorded_iff check_b054d8ec9ad5_4 e, outcome_independent check_b054d8ec9ad5_4 e f⟩
example : tests check_b054d8ec9ad5_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第十四条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_5c7e6830570b_14 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员提供便利和服务"⟩
theorem rule_5c7e6830570b_14 (e : Evidence) (f : String → Fact) :
    ((review check_5c7e6830570b_14 e).1 = .recorded ↔
      check_5c7e6830570b_14.verbs ≠ [] ∧ e.scope check_5c7e6830570b_14.context = .yes ∧
      e.sameSubject check_5c7e6830570b_14.subject = .yes ∧
      ∀ v ∈ check_5c7e6830570b_14.verbs, e.measure v check_5c7e6830570b_14.subject = .yes) ∧
    review check_5c7e6830570b_14 {e with outcome := f} = ((review check_5c7e6830570b_14 e).1, f check_5c7e6830570b_14.subject) :=
  ⟨recorded_iff check_5c7e6830570b_14 e, outcome_independent check_5c7e6830570b_14 e f⟩
example : tests check_5c7e6830570b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
