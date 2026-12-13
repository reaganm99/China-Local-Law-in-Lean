import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十六条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_62d3c5eccecc_26 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_62d3c5eccecc_26 (e : Evidence) (f : String → Fact) :
    ((review check_62d3c5eccecc_26 e).1 = .recorded ↔
      check_62d3c5eccecc_26.verbs ≠ [] ∧ e.scope check_62d3c5eccecc_26.context = .yes ∧
      e.sameSubject check_62d3c5eccecc_26.subject = .yes ∧
      ∀ v ∈ check_62d3c5eccecc_26.verbs, e.measure v check_62d3c5eccecc_26.subject = .yes) ∧
    review check_62d3c5eccecc_26 {e with outcome := f} = ((review check_62d3c5eccecc_26 e).1, f check_62d3c5eccecc_26.subject) :=
  ⟨recorded_iff check_62d3c5eccecc_26 e, outcome_independent check_62d3c5eccecc_26 e f⟩
example : tests check_62d3c5eccecc_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第三条（节选）　农村垃圾管理遵循政府主导、统筹推进、属地管理、公众参与、源头治理、分类处理、注重时效、社会监督和有偿处置的原则，实行减量化、资源化、无害化控制和管理。
制度和政策行动的记录与成效分核
-/
def check_78f27b9850b9_3 : Rule :=
  ⟨"农村垃圾管理", ["遵循"], "政府主导、统筹推进、属地管理、公众参与、源头治理、分类处理、注重时效、社会监督和有偿处置的原则，实行减量化、资源化、无害化控制和管理"⟩
theorem rule_78f27b9850b9_3 (e : Evidence) (f : String → Fact) :
    ((review check_78f27b9850b9_3 e).1 = .recorded ↔
      check_78f27b9850b9_3.verbs ≠ [] ∧ e.scope check_78f27b9850b9_3.context = .yes ∧
      e.sameSubject check_78f27b9850b9_3.subject = .yes ∧
      ∀ v ∈ check_78f27b9850b9_3.verbs, e.measure v check_78f27b9850b9_3.subject = .yes) ∧
    review check_78f27b9850b9_3 {e with outcome := f} = ((review check_78f27b9850b9_3 e).1, f check_78f27b9850b9_3.subject) :=
  ⟨recorded_iff check_78f27b9850b9_3 e, outcome_independent check_78f27b9850b9_3 e f⟩
example : tests check_78f27b9850b9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第七条（节选）　本市停车设施实行分类定位、差别供给，盘活既有停车资源，提高利用效率，逐步建成建筑物配建停车设施为主、路外公共停车设施为辅、临时停车场和道路停车泊位为补充的停车系统。
制度和政策行动的记录与成效分核
-/
def check_29cafb5215a4_7 : Rule :=
  ⟨"本市停车设施", ["实行"], "分类定位、差别供给，盘活既有停车资源，提高利用效率，逐步建成建筑物配建停车设施为主、路外公共停车设施为辅、临时停车场和道路停车泊位为补充的停车系统"⟩
theorem rule_29cafb5215a4_7 (e : Evidence) (f : String → Fact) :
    ((review check_29cafb5215a4_7 e).1 = .recorded ↔
      check_29cafb5215a4_7.verbs ≠ [] ∧ e.scope check_29cafb5215a4_7.context = .yes ∧
      e.sameSubject check_29cafb5215a4_7.subject = .yes ∧
      ∀ v ∈ check_29cafb5215a4_7.verbs, e.measure v check_29cafb5215a4_7.subject = .yes) ∧
    review check_29cafb5215a4_7 {e with outcome := f} = ((review check_29cafb5215a4_7 e).1, f check_29cafb5215a4_7.subject) :=
  ⟨recorded_iff check_29cafb5215a4_7 e, outcome_independent check_29cafb5215a4_7 e f⟩
example : tests check_29cafb5215a4_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
