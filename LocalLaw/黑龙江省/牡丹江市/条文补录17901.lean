import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十七条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议的人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_10f051256158_17 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议的人员履职提供便利和服务"⟩
theorem rule_10f051256158_17 (e : Evidence) (f : String → Fact) :
    ((review check_10f051256158_17 e).1 = .recorded ↔
      check_10f051256158_17.verbs ≠ [] ∧ e.scope check_10f051256158_17.context = .yes ∧
      e.sameSubject check_10f051256158_17.subject = .yes ∧
      ∀ v ∈ check_10f051256158_17.verbs, e.measure v check_10f051256158_17.subject = .yes) ∧
    review check_10f051256158_17 {e with outcome := f} = ((review check_10f051256158_17 e).1, f check_10f051256158_17.subject) :=
  ⟨recorded_iff check_10f051256158_17 e, outcome_independent check_10f051256158_17 e f⟩
example : tests check_10f051256158_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十六条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_4644d65bf309_26 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_4644d65bf309_26 (e : Evidence) (f : String → Fact) :
    ((review check_4644d65bf309_26 e).1 = .recorded ↔
      check_4644d65bf309_26.verbs ≠ [] ∧ e.scope check_4644d65bf309_26.context = .yes ∧
      e.sameSubject check_4644d65bf309_26.subject = .yes ∧
      ∀ v ∈ check_4644d65bf309_26.verbs, e.measure v check_4644d65bf309_26.subject = .yes) ∧
    review check_4644d65bf309_26 {e with outcome := f} = ((review check_4644d65bf309_26 e).1, f check_4644d65bf309_26.subject) :=
  ⟨recorded_iff check_4644d65bf309_26 e, outcome_independent check_4644d65bf309_26 e f⟩
example : tests check_4644d65bf309_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第八条（节选）　餐厨废弃物的收运、处置实行特许经营。
制度和政策行动的记录与成效分核
-/
def check_124fd57301a6_8 : Rule :=
  ⟨"餐厨废弃物的收运、处置", ["实行"], "特许经营"⟩
theorem rule_124fd57301a6_8 (e : Evidence) (f : String → Fact) :
    ((review check_124fd57301a6_8 e).1 = .recorded ↔
      check_124fd57301a6_8.verbs ≠ [] ∧ e.scope check_124fd57301a6_8.context = .yes ∧
      e.sameSubject check_124fd57301a6_8.subject = .yes ∧
      ∀ v ∈ check_124fd57301a6_8.verbs, e.measure v check_124fd57301a6_8.subject = .yes) ∧
    review check_124fd57301a6_8 {e with outcome := f} = ((review check_124fd57301a6_8 e).1, f check_124fd57301a6_8.subject) :=
  ⟨recorded_iff check_124fd57301a6_8 e, outcome_independent check_124fd57301a6_8 e f⟩
example : tests check_124fd57301a6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
