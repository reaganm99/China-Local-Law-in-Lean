import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第三条（节选）　人才科技融合发展坚持科教兴国战略、人才强国战略、创新驱动发展战略，发挥科技第一生产力、人才第一资源、创新第一动力作用，遵循党委领导、企业主体、市场导向、政府推动、社会参与、产学研相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_c473d4a755b9_3 : Rule :=
  ⟨"人才科技融合发展", ["坚持"], "科教兴国战略、人才强国战略、创新驱动发展战略，发挥科技第一生产力、人才第一资源、创新第一动力作用，遵循党委领导、企业主体、市场导向、政府推动、社会参与、产学研相结合的原则"⟩
theorem rule_c473d4a755b9_3 (e : Evidence) (f : String → Fact) :
    ((review check_c473d4a755b9_3 e).1 = .recorded ↔
      check_c473d4a755b9_3.verbs ≠ [] ∧ e.scope check_c473d4a755b9_3.context = .yes ∧
      e.sameSubject check_c473d4a755b9_3.subject = .yes ∧
      ∀ v ∈ check_c473d4a755b9_3.verbs, e.measure v check_c473d4a755b9_3.subject = .yes) ∧
    review check_c473d4a755b9_3 {e with outcome := f} = ((review check_c473d4a755b9_3 e).1, f check_c473d4a755b9_3.subject) :=
  ⟨recorded_iff check_c473d4a755b9_3 e, outcome_independent check_c473d4a755b9_3 e f⟩
example : tests check_c473d4a755b9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三条（节选）　居家养老服务遵循家庭尽责、政府主导、市场运作、社会参与，保障基本、适度普惠、自愿选择、就近便利的原则。
制度和政策行动的记录与成效分核
-/
def check_30d928cca349_3 : Rule :=
  ⟨"居家养老服务", ["遵循"], "家庭尽责、政府主导、市场运作、社会参与，保障基本、适度普惠、自愿选择、就近便利的原则"⟩
theorem rule_30d928cca349_3 (e : Evidence) (f : String → Fact) :
    ((review check_30d928cca349_3 e).1 = .recorded ↔
      check_30d928cca349_3.verbs ≠ [] ∧ e.scope check_30d928cca349_3.context = .yes ∧
      e.sameSubject check_30d928cca349_3.subject = .yes ∧
      ∀ v ∈ check_30d928cca349_3.verbs, e.measure v check_30d928cca349_3.subject = .yes) ∧
    review check_30d928cca349_3 {e with outcome := f} = ((review check_30d928cca349_3 e).1, f check_30d928cca349_3.subject) :=
  ⟨recorded_iff check_30d928cca349_3 e, outcome_independent check_30d928cca349_3 e f⟩
example : tests check_30d928cca349_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
