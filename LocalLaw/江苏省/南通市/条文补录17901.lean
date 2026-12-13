import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十九条（节选）　发挥行政机关、市场、专业组织、用人单位等多元评价主体作用，推进人才分类评价，建立科学化、社会化、市场化的人才评价机制。
制度和政策行动的记录与成效分核
-/
def check_dc288d5eb02b_19 : Rule :=
  ⟨"发挥行政机关、市场、专业组织、用人单位等多元评价主体作用，", ["推进"], "人才分类评价，建立科学化、社会化、市场化的人才评价机制"⟩
theorem rule_dc288d5eb02b_19 (e : Evidence) (f : String → Fact) :
    ((review check_dc288d5eb02b_19 e).1 = .recorded ↔
      check_dc288d5eb02b_19.verbs ≠ [] ∧ e.scope check_dc288d5eb02b_19.context = .yes ∧
      e.sameSubject check_dc288d5eb02b_19.subject = .yes ∧
      ∀ v ∈ check_dc288d5eb02b_19.verbs, e.measure v check_dc288d5eb02b_19.subject = .yes) ∧
    review check_dc288d5eb02b_19 {e with outcome := f} = ((review check_dc288d5eb02b_19 e).1, f check_dc288d5eb02b_19.subject) :=
  ⟨recorded_iff check_dc288d5eb02b_19 e, outcome_independent check_dc288d5eb02b_19 e f⟩
example : tests check_dc288d5eb02b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第三十九条（节选）　发展跨境电子商务，加强中国（南通）跨境电子商务综合试验区建设。
制度和政策行动的记录与成效分核
-/
def check_2def7840c361_39 : Rule :=
  ⟨"发展跨境电子商务，", ["加强"], "中国（南通）跨境电子商务综合试验区建设"⟩
theorem rule_2def7840c361_39 (e : Evidence) (f : String → Fact) :
    ((review check_2def7840c361_39 e).1 = .recorded ↔
      check_2def7840c361_39.verbs ≠ [] ∧ e.scope check_2def7840c361_39.context = .yes ∧
      e.sameSubject check_2def7840c361_39.subject = .yes ∧
      ∀ v ∈ check_2def7840c361_39.verbs, e.measure v check_2def7840c361_39.subject = .yes) ∧
    review check_2def7840c361_39 {e with outcome := f} = ((review check_2def7840c361_39 e).1, f check_2def7840c361_39.subject) :=
  ⟨recorded_iff check_2def7840c361_39 e, outcome_independent check_2def7840c361_39 e f⟩
example : tests check_2def7840c361_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三条（节选）　养老服务坚持以人民为中心的发展思想，坚持党委领导、政府主导、社会协同、市场参与、覆盖城乡、保障基本、普惠多样的原则，坚持与本市经济社会发展水平相适应。
制度和政策行动的记录与成效分核
-/
def check_0b0128ef2a8e_3 : Rule :=
  ⟨"养老服务", ["坚持"], "以人民为中心的发展思想，坚持党委领导、政府主导、社会协同、市场参与、覆盖城乡、保障基本、普惠多样的原则，坚持与本市经济社会发展水平相适应"⟩
theorem rule_0b0128ef2a8e_3 (e : Evidence) (f : String → Fact) :
    ((review check_0b0128ef2a8e_3 e).1 = .recorded ↔
      check_0b0128ef2a8e_3.verbs ≠ [] ∧ e.scope check_0b0128ef2a8e_3.context = .yes ∧
      e.sameSubject check_0b0128ef2a8e_3.subject = .yes ∧
      ∀ v ∈ check_0b0128ef2a8e_3.verbs, e.measure v check_0b0128ef2a8e_3.subject = .yes) ∧
    review check_0b0128ef2a8e_3 {e with outcome := f} = ((review check_0b0128ef2a8e_3 e).1, f check_0b0128ef2a8e_3.subject) :=
  ⟨recorded_iff check_0b0128ef2a8e_3 e, outcome_independent check_0b0128ef2a8e_3 e f⟩
example : tests check_0b0128ef2a8e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十九条（节选）　支持在通高等学校与境内外一流高等学校或者科研机构共建高层次研发机构。
制度和政策行动的记录与成效分核
-/
def check_84f95c50e780_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "在通高等学校与境内外一流高等学校或者科研机构共建高层次研发机构"⟩
theorem rule_84f95c50e780_29 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_29 e).1 = .recorded ↔
      check_84f95c50e780_29.verbs ≠ [] ∧ e.scope check_84f95c50e780_29.context = .yes ∧
      e.sameSubject check_84f95c50e780_29.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_29.verbs, e.measure v check_84f95c50e780_29.subject = .yes) ∧
    review check_84f95c50e780_29 {e with outcome := f} = ((review check_84f95c50e780_29 e).1, f check_84f95c50e780_29.subject) :=
  ⟨recorded_iff check_84f95c50e780_29 e, outcome_independent check_84f95c50e780_29 e f⟩
example : tests check_84f95c50e780_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十七条（节选）　积极参与长三角科技创新共同体建设，促进人才、技术、资金等要素自由流动，提高科技成果区域转化效率，推动政策衔接联动、科技创新平台共建、科学技术资源开放共享、科技成果普惠共享。
制度和政策行动的记录与成效分核
-/
def check_84f95c50e780_37 : Rule :=
  ⟨"积极参与长三角科技创新共同体建设，促进人才、技术、资金等要素自由流动，提高科技成果区域转化效率，", ["推动"], "政策衔接联动、科技创新平台共建、科学技术资源开放共享、科技成果普惠共享"⟩
theorem rule_84f95c50e780_37 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_37 e).1 = .recorded ↔
      check_84f95c50e780_37.verbs ≠ [] ∧ e.scope check_84f95c50e780_37.context = .yes ∧
      e.sameSubject check_84f95c50e780_37.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_37.verbs, e.measure v check_84f95c50e780_37.subject = .yes) ∧
    review check_84f95c50e780_37 {e with outcome := f} = ((review check_84f95c50e780_37 e).1, f check_84f95c50e780_37.subject) :=
  ⟨recorded_iff check_84f95c50e780_37 e, outcome_independent check_84f95c50e780_37 e f⟩
example : tests check_84f95c50e780_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
