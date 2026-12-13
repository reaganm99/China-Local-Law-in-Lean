import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十六条（节选）　鼓励见义勇为。
地方行动与政策成效分开记录
-/
def check_67eb48eeb82e_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "见义勇为"⟩
theorem rule_67eb48eeb82e_16 (e : Evidence) (f : String → Fact) :
    ((review check_67eb48eeb82e_16 e).1 = .recorded ↔
      check_67eb48eeb82e_16.verbs ≠ [] ∧ e.scope check_67eb48eeb82e_16.context = .yes ∧
      e.sameSubject check_67eb48eeb82e_16.subject = .yes ∧
      ∀ v ∈ check_67eb48eeb82e_16.verbs, e.measure v check_67eb48eeb82e_16.subject = .yes) ∧
    review check_67eb48eeb82e_16 {e with outcome := f} = ((review check_67eb48eeb82e_16 e).1, f check_67eb48eeb82e_16.subject) :=
  ⟨recorded_iff check_67eb48eeb82e_16 e, outcome_independent check_67eb48eeb82e_16 e f⟩
example : tests check_67eb48eeb82e_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十九条（节选）　鼓励志愿服务，支持依法建立各类志愿服务组织，拓宽志愿服务领域，创新志愿服务方式，建立志愿服务保障和激励机制，推动全社会广泛参与志愿服务活动。
地方行动与政策成效分开记录
-/
def check_67eb48eeb82e_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "志愿服务，支持依法建立各类志愿服务组织，拓宽志愿服务领域，创新志愿服务方式，建立志愿服务保障和激励机制，推动全社会广泛参与志愿服务活动"⟩
theorem rule_67eb48eeb82e_19 (e : Evidence) (f : String → Fact) :
    ((review check_67eb48eeb82e_19 e).1 = .recorded ↔
      check_67eb48eeb82e_19.verbs ≠ [] ∧ e.scope check_67eb48eeb82e_19.context = .yes ∧
      e.sameSubject check_67eb48eeb82e_19.subject = .yes ∧
      ∀ v ∈ check_67eb48eeb82e_19.verbs, e.measure v check_67eb48eeb82e_19.subject = .yes) ∧
    review check_67eb48eeb82e_19 {e with outcome := f} = ((review check_67eb48eeb82e_19 e).1, f check_67eb48eeb82e_19.subject) :=
  ⟨recorded_iff check_67eb48eeb82e_19 e, outcome_independent check_67eb48eeb82e_19 e f⟩
example : tests check_67eb48eeb82e_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十五条（节选）　弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，参与文明家庭创建活动，促进家庭和睦、家教良好、家风端正。
地方行动与政策成效分开记录
-/
def check_67eb48eeb82e_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，参与文明家庭创建活动，促进家庭和睦、家教良好、家风端正"⟩
theorem rule_67eb48eeb82e_25 (e : Evidence) (f : String → Fact) :
    ((review check_67eb48eeb82e_25 e).1 = .recorded ↔
      check_67eb48eeb82e_25.verbs ≠ [] ∧ e.scope check_67eb48eeb82e_25.context = .yes ∧
      e.sameSubject check_67eb48eeb82e_25.subject = .yes ∧
      ∀ v ∈ check_67eb48eeb82e_25.verbs, e.measure v check_67eb48eeb82e_25.subject = .yes) ∧
    review check_67eb48eeb82e_25 {e with outcome := f} = ((review check_67eb48eeb82e_25 e).1, f check_67eb48eeb82e_25.subject) :=
  ⟨recorded_iff check_67eb48eeb82e_25 e, outcome_independent check_67eb48eeb82e_25 e f⟩
example : tests check_67eb48eeb82e_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三十条（节选）　推进社会诚信体系建设，建立文明行为信用积分制度，对公民文明行为给予激励，提高全社会文明诚信意识。
地方行动与政策成效分开记录
-/
def check_67eb48eeb82e_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "社会诚信体系建设，建立文明行为信用积分制度，对公民文明行为给予激励，提高全社会文明诚信意识"⟩
theorem rule_67eb48eeb82e_30 (e : Evidence) (f : String → Fact) :
    ((review check_67eb48eeb82e_30 e).1 = .recorded ↔
      check_67eb48eeb82e_30.verbs ≠ [] ∧ e.scope check_67eb48eeb82e_30.context = .yes ∧
      e.sameSubject check_67eb48eeb82e_30.subject = .yes ∧
      ∀ v ∈ check_67eb48eeb82e_30.verbs, e.measure v check_67eb48eeb82e_30.subject = .yes) ∧
    review check_67eb48eeb82e_30 {e with outcome := f} = ((review check_67eb48eeb82e_30 e).1, f check_67eb48eeb82e_30.subject) :=
  ⟨recorded_iff check_67eb48eeb82e_30 e, outcome_independent check_67eb48eeb82e_30 e f⟩
example : tests check_67eb48eeb82e_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
