import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二条（节选）　市人民政府制定规章，适用本条例第五章第三节。
工作措施与目标分列核对
-/
def check_578ea3df8164_2 : Rule :=
  ⟨"市人民政府", ["制定"], "规章，适用本条例第五章第三节"⟩
theorem rule_578ea3df8164_2 (e : Evidence) (f : String → Fact) :
    ((review check_578ea3df8164_2 e).1 = .recorded ↔
      check_578ea3df8164_2.verbs ≠ [] ∧ e.scope check_578ea3df8164_2.context = .yes ∧
      e.sameSubject check_578ea3df8164_2.subject = .yes ∧
      ∀ v ∈ check_578ea3df8164_2.verbs, e.measure v check_578ea3df8164_2.subject = .yes) ∧
    review check_578ea3df8164_2 {e with outcome := f} = ((review check_578ea3df8164_2 e).1, f check_578ea3df8164_2.subject) :=
  ⟨recorded_iff check_578ea3df8164_2 e, outcome_independent check_578ea3df8164_2 e f⟩
example : tests check_578ea3df8164_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十一条（节选）　鼓励有条件的单位和个人在确保水质优良的前提下，开展地下水回灌工作。
工作措施与目标分列核对
-/
def check_f0d16e0372f3_31 : Rule :=
  ⟨"", ["鼓励"], "有条件的单位和个人在确保水质优良的前提下，开展地下水回灌工作"⟩
theorem rule_f0d16e0372f3_31 (e : Evidence) (f : String → Fact) :
    ((review check_f0d16e0372f3_31 e).1 = .recorded ↔
      check_f0d16e0372f3_31.verbs ≠ [] ∧ e.scope check_f0d16e0372f3_31.context = .yes ∧
      e.sameSubject check_f0d16e0372f3_31.subject = .yes ∧
      ∀ v ∈ check_f0d16e0372f3_31.verbs, e.measure v check_f0d16e0372f3_31.subject = .yes) ∧
    review check_f0d16e0372f3_31 {e with outcome := f} = ((review check_f0d16e0372f3_31 e).1, f check_f0d16e0372f3_31.subject) :=
  ⟨recorded_iff check_f0d16e0372f3_31 e, outcome_independent check_f0d16e0372f3_31 e f⟩
example : tests check_f0d16e0372f3_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第十八条（节选）　鼓励国家机关、社会团体、企事业单位和其他组织对本系统、本单位见义勇为人员予以奖励。
工作措施与目标分列核对
-/
def check_4c1e339b97ca_18 : Rule :=
  ⟨"", ["鼓励"], "国家机关、社会团体、企事业单位和其他组织对本系统、本单位见义勇为人员予以奖励"⟩
theorem rule_4c1e339b97ca_18 (e : Evidence) (f : String → Fact) :
    ((review check_4c1e339b97ca_18 e).1 = .recorded ↔
      check_4c1e339b97ca_18.verbs ≠ [] ∧ e.scope check_4c1e339b97ca_18.context = .yes ∧
      e.sameSubject check_4c1e339b97ca_18.subject = .yes ∧
      ∀ v ∈ check_4c1e339b97ca_18.verbs, e.measure v check_4c1e339b97ca_18.subject = .yes) ∧
    review check_4c1e339b97ca_18 {e with outcome := f} = ((review check_4c1e339b97ca_18 e).1, f check_4c1e339b97ca_18.subject) :=
  ⟨recorded_iff check_4c1e339b97ca_18 e, outcome_independent check_4c1e339b97ca_18 e f⟩
example : tests check_4c1e339b97ca_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
