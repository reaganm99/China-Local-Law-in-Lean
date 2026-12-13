import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第三条（节选）　乡村清洁工作坚持政府主导、基层自治、全民参与、多元投入、因地制宜、统筹推进、循序渐进的原则。
制度和政策行动的记录与成效分核
-/
def check_7444f6a4f3d9_3 : Rule :=
  ⟨"乡村清洁工作", ["坚持"], "政府主导、基层自治、全民参与、多元投入、因地制宜、统筹推进、循序渐进的原则"⟩
theorem rule_7444f6a4f3d9_3 (e : Evidence) (f : String → Fact) :
    ((review check_7444f6a4f3d9_3 e).1 = .recorded ↔
      check_7444f6a4f3d9_3.verbs ≠ [] ∧ e.scope check_7444f6a4f3d9_3.context = .yes ∧
      e.sameSubject check_7444f6a4f3d9_3.subject = .yes ∧
      ∀ v ∈ check_7444f6a4f3d9_3.verbs, e.measure v check_7444f6a4f3d9_3.subject = .yes) ∧
    review check_7444f6a4f3d9_3 {e with outcome := f} = ((review check_7444f6a4f3d9_3 e).1, f check_7444f6a4f3d9_3.subject) :=
  ⟨recorded_iff check_7444f6a4f3d9_3 e, outcome_independent check_7444f6a4f3d9_3 e f⟩
example : tests check_7444f6a4f3d9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第十六条（节选）　乡村畜禽养殖实行圈养，做到人畜分离，鼓励采取粪肥还田、种养结合等方式消纳利用畜禽养殖废弃物，促进畜禽粪便、污水等废弃物就地就近利用。
制度和政策行动的记录与成效分核
-/
def check_7444f6a4f3d9_16 : Rule :=
  ⟨"乡村畜禽养殖", ["实行"], "圈养，做到人畜分离，鼓励采取粪肥还田、种养结合等方式消纳利用畜禽养殖废弃物，促进畜禽粪便、污水等废弃物就地就近利用"⟩
theorem rule_7444f6a4f3d9_16 (e : Evidence) (f : String → Fact) :
    ((review check_7444f6a4f3d9_16 e).1 = .recorded ↔
      check_7444f6a4f3d9_16.verbs ≠ [] ∧ e.scope check_7444f6a4f3d9_16.context = .yes ∧
      e.sameSubject check_7444f6a4f3d9_16.subject = .yes ∧
      ∀ v ∈ check_7444f6a4f3d9_16.verbs, e.measure v check_7444f6a4f3d9_16.subject = .yes) ∧
    review check_7444f6a4f3d9_16 {e with outcome := f} = ((review check_7444f6a4f3d9_16 e).1, f check_7444f6a4f3d9_16.subject) :=
  ⟨recorded_iff check_7444f6a4f3d9_16 e, outcome_independent check_7444f6a4f3d9_16 e f⟩
example : tests check_7444f6a4f3d9_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第十六条（节选）　鼓励病媒生物预防控制服务机构为单位和个人提供质量安全、收费合理的病媒生物预防控制市场化服务。
制度和政策行动的记录与成效分核
-/
def check_060b251a21fb_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "病媒生物预防控制服务机构为单位和个人提供质量安全、收费合理的病媒生物预防控制市场化服务"⟩
theorem rule_060b251a21fb_16 (e : Evidence) (f : String → Fact) :
    ((review check_060b251a21fb_16 e).1 = .recorded ↔
      check_060b251a21fb_16.verbs ≠ [] ∧ e.scope check_060b251a21fb_16.context = .yes ∧
      e.sameSubject check_060b251a21fb_16.subject = .yes ∧
      ∀ v ∈ check_060b251a21fb_16.verbs, e.measure v check_060b251a21fb_16.subject = .yes) ∧
    review check_060b251a21fb_16 {e with outcome := f} = ((review check_060b251a21fb_16 e).1, f check_060b251a21fb_16.subject) :=
  ⟨recorded_iff check_060b251a21fb_16 e, outcome_independent check_060b251a21fb_16 e f⟩
example : tests check_060b251a21fb_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
