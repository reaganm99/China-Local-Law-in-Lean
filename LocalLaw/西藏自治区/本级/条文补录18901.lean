import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十条（节选）　村民委员会、居民委员会协助做好相关工作。
专门事项的工作原则与地方行动
-/
def check_9996afb87eda_10 : Rule :=
  ⟨"村民委员会、居民委员会", ["协助"], "做好相关工作"⟩
theorem rule_9996afb87eda_10 (e : Evidence) (f : String → Fact) :
    ((review check_9996afb87eda_10 e).1 = .recorded ↔
      check_9996afb87eda_10.verbs ≠ [] ∧ e.scope check_9996afb87eda_10.context = .yes ∧
      e.sameSubject check_9996afb87eda_10.subject = .yes ∧
      ∀ v ∈ check_9996afb87eda_10.verbs, e.measure v check_9996afb87eda_10.subject = .yes) ∧
    review check_9996afb87eda_10 {e with outcome := f} = ((review check_9996afb87eda_10 e).1, f check_9996afb87eda_10.subject) :=
  ⟨recorded_iff check_9996afb87eda_10 e, outcome_independent check_9996afb87eda_10 e f⟩
example : tests check_9996afb87eda_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第三十二条（节选）　外国人在自治区行政区域内开展登山活动，适用国家有关规定。
专门事项的工作原则与地方行动
-/
def check_f134837770a5_32 : Rule :=
  ⟨"外国人在自治区行政区域内", ["开展"], "登山活动，适用国家有关规定"⟩
theorem rule_f134837770a5_32 (e : Evidence) (f : String → Fact) :
    ((review check_f134837770a5_32 e).1 = .recorded ↔
      check_f134837770a5_32.verbs ≠ [] ∧ e.scope check_f134837770a5_32.context = .yes ∧
      e.sameSubject check_f134837770a5_32.subject = .yes ∧
      ∀ v ∈ check_f134837770a5_32.verbs, e.measure v check_f134837770a5_32.subject = .yes) ∧
    review check_f134837770a5_32 {e with outcome := f} = ((review check_f134837770a5_32 e).1, f check_f134837770a5_32.subject) :=
  ⟨recorded_iff check_f134837770a5_32 e, outcome_independent check_f134837770a5_32 e f⟩
example : tests check_f134837770a5_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
