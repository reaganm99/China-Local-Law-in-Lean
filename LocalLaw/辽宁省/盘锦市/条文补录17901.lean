import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第四十九条（节选）　乡村内经营性、规模化饲养家畜家禽的，逐步实行饲养区与居住区分离。
制度和政策行动的记录与成效分核
-/
def check_7431e7d7edf4_49 : Rule :=
  ⟨"乡村内经营性、规模化饲养家畜家禽的，", ["逐步实行"], "饲养区与居住区分离"⟩
theorem rule_7431e7d7edf4_49 (e : Evidence) (f : String → Fact) :
    ((review check_7431e7d7edf4_49 e).1 = .recorded ↔
      check_7431e7d7edf4_49.verbs ≠ [] ∧ e.scope check_7431e7d7edf4_49.context = .yes ∧
      e.sameSubject check_7431e7d7edf4_49.subject = .yes ∧
      ∀ v ∈ check_7431e7d7edf4_49.verbs, e.measure v check_7431e7d7edf4_49.subject = .yes) ∧
    review check_7431e7d7edf4_49 {e with outcome := f} = ((review check_7431e7d7edf4_49 e).1, f check_7431e7d7edf4_49.subject) :=
  ⟨recorded_iff check_7431e7d7edf4_49 e, outcome_independent check_7431e7d7edf4_49 e f⟩
example : tests check_7431e7d7edf4_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第七条（节选）　居民用水户实行阶梯水价。
制度和政策行动的记录与成效分核
-/
def check_53638b5fc022_7 : Rule :=
  ⟨"居民用水户", ["实行"], "阶梯水价"⟩
theorem rule_53638b5fc022_7 (e : Evidence) (f : String → Fact) :
    ((review check_53638b5fc022_7 e).1 = .recorded ↔
      check_53638b5fc022_7.verbs ≠ [] ∧ e.scope check_53638b5fc022_7.context = .yes ∧
      e.sameSubject check_53638b5fc022_7.subject = .yes ∧
      ∀ v ∈ check_53638b5fc022_7.verbs, e.measure v check_53638b5fc022_7.subject = .yes) ∧
    review check_53638b5fc022_7 {e with outcome := f} = ((review check_53638b5fc022_7 e).1, f check_53638b5fc022_7.subject) :=
  ⟨recorded_iff check_53638b5fc022_7 e, outcome_independent check_53638b5fc022_7 e f⟩
example : tests check_53638b5fc022_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
