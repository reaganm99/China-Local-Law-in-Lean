import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第六条（节选）　鼓励和加强城市绿化科学技术研究，推广先进技术和设备，培育、引进适应本地的优良植物品种，促进城市绿化科技成果转化。
两项措施逐项核对
-/
def check_89070957948b_6 : Rule :=
  ⟨"", ["鼓励", "加强"], "城市绿化科学技术研究，推广先进技术和设备，培育、引进适应本地的优良植物品种，促进城市绿化科技成果转化"⟩
theorem rule_89070957948b_6 (e : Evidence) (f : String → Fact) :
    ((review check_89070957948b_6 e).1 = .recorded ↔
      check_89070957948b_6.verbs ≠ [] ∧ e.scope check_89070957948b_6.context = .yes ∧
      e.sameSubject check_89070957948b_6.subject = .yes ∧
      ∀ v ∈ check_89070957948b_6.verbs, e.measure v check_89070957948b_6.subject = .yes) ∧
    review check_89070957948b_6 {e with outcome := f} = ((review check_89070957948b_6 e).1, f check_89070957948b_6.subject) :=
  ⟨recorded_iff check_89070957948b_6 e, outcome_independent check_89070957948b_6 e f⟩
example : tests check_89070957948b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第二十一条（节选）　鼓励政策性融资担保机构扩大融资担保规模，提高对民营企业的担保能力。
工作措施与目标分列核对
-/
def check_afde33c0db01_21 : Rule :=
  ⟨"", ["鼓励"], "政策性融资担保机构扩大融资担保规模，提高对民营企业的担保能力"⟩
theorem rule_afde33c0db01_21 (e : Evidence) (f : String → Fact) :
    ((review check_afde33c0db01_21 e).1 = .recorded ↔
      check_afde33c0db01_21.verbs ≠ [] ∧ e.scope check_afde33c0db01_21.context = .yes ∧
      e.sameSubject check_afde33c0db01_21.subject = .yes ∧
      ∀ v ∈ check_afde33c0db01_21.verbs, e.measure v check_afde33c0db01_21.subject = .yes) ∧
    review check_afde33c0db01_21 {e with outcome := f} = ((review check_afde33c0db01_21 e).1, f check_afde33c0db01_21.subject) :=
  ⟨recorded_iff check_afde33c0db01_21 e, outcome_independent check_afde33c0db01_21 e f⟩
example : tests check_afde33c0db01_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第二十三条（节选）　支持民营企业开展规范化股份制改制和上市、并购重组，支持民营企业在全国中小企业股份转让系统、区域性股权市场挂牌，引导民营企业依法通过增资扩股、债券发行等方式融资，改善融资结构。
工作措施与目标分列核对
-/
def check_afde33c0db01_23 : Rule :=
  ⟨"", ["支持"], "民营企业开展规范化股份制改制和上市、并购重组，支持民营企业在全国中小企业股份转让系统、区域性股权市场挂牌，引导民营企业依法通过增资扩股、债券发行等方式融资，改善融资结构"⟩
theorem rule_afde33c0db01_23 (e : Evidence) (f : String → Fact) :
    ((review check_afde33c0db01_23 e).1 = .recorded ↔
      check_afde33c0db01_23.verbs ≠ [] ∧ e.scope check_afde33c0db01_23.context = .yes ∧
      e.sameSubject check_afde33c0db01_23.subject = .yes ∧
      ∀ v ∈ check_afde33c0db01_23.verbs, e.measure v check_afde33c0db01_23.subject = .yes) ∧
    review check_afde33c0db01_23 {e with outcome := f} = ((review check_afde33c0db01_23 e).1, f check_afde33c0db01_23.subject) :=
  ⟨recorded_iff check_afde33c0db01_23 e, outcome_independent check_afde33c0db01_23 e f⟩
example : tests check_afde33c0db01_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
