import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十七条（节选）　市人民代表大会常务委员会加强对基层立法联系点的指导和支持，推进基层立法联系点实效化特色化建设。
工作措施与目标分列核对
-/
def check_de56739a2c3a_37 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "对基层立法联系点的指导和支持，推进基层立法联系点实效化特色化建设"⟩
theorem rule_de56739a2c3a_37 (e : Evidence) (f : String → Fact) :
    ((review check_de56739a2c3a_37 e).1 = .recorded ↔
      check_de56739a2c3a_37.verbs ≠ [] ∧ e.scope check_de56739a2c3a_37.context = .yes ∧
      e.sameSubject check_de56739a2c3a_37.subject = .yes ∧
      ∀ v ∈ check_de56739a2c3a_37.verbs, e.measure v check_de56739a2c3a_37.subject = .yes) ∧
    review check_de56739a2c3a_37 {e with outcome := f} = ((review check_de56739a2c3a_37 e).1, f check_de56739a2c3a_37.subject) :=
  ⟨recorded_iff check_de56739a2c3a_37 e, outcome_independent check_de56739a2c3a_37 e f⟩
example : tests check_de56739a2c3a_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第五条（节选）　精神文明建设工作机构统筹协调本行政区域内的文明行为促进工作。
工作措施与目标分列核对
-/
def check_04fb399c6b68_5 : Rule :=
  ⟨"精神文明建设工作机构", ["统筹"], "协调本行政区域内的文明行为促进工作"⟩
theorem rule_04fb399c6b68_5 (e : Evidence) (f : String → Fact) :
    ((review check_04fb399c6b68_5 e).1 = .recorded ↔
      check_04fb399c6b68_5.verbs ≠ [] ∧ e.scope check_04fb399c6b68_5.context = .yes ∧
      e.sameSubject check_04fb399c6b68_5.subject = .yes ∧
      ∀ v ∈ check_04fb399c6b68_5.verbs, e.measure v check_04fb399c6b68_5.subject = .yes) ∧
    review check_04fb399c6b68_5 {e with outcome := f} = ((review check_04fb399c6b68_5 e).1, f check_04fb399c6b68_5.subject) :=
  ⟨recorded_iff check_04fb399c6b68_5 e, outcome_independent check_04fb399c6b68_5 e f⟩
example : tests check_04fb399c6b68_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第三十条（节选）　市、县级人民政府根据需要建立红色文化教育培训基地，利用红色文化遗址、遗物和文化史料，开展爱国主义和红色文化传统教育。
工作措施与目标分列核对
-/
def check_7dbe70dc532a_30 : Rule :=
  ⟨"市、县级人民政府根据需要", ["建立"], "红色文化教育培训基地，利用红色文化遗址、遗物和文化史料，开展爱国主义和红色文化传统教育"⟩
theorem rule_7dbe70dc532a_30 (e : Evidence) (f : String → Fact) :
    ((review check_7dbe70dc532a_30 e).1 = .recorded ↔
      check_7dbe70dc532a_30.verbs ≠ [] ∧ e.scope check_7dbe70dc532a_30.context = .yes ∧
      e.sameSubject check_7dbe70dc532a_30.subject = .yes ∧
      ∀ v ∈ check_7dbe70dc532a_30.verbs, e.measure v check_7dbe70dc532a_30.subject = .yes) ∧
    review check_7dbe70dc532a_30 {e with outcome := f} = ((review check_7dbe70dc532a_30 e).1, f check_7dbe70dc532a_30.subject) :=
  ⟨recorded_iff check_7dbe70dc532a_30 e, outcome_independent check_7dbe70dc532a_30 e f⟩
example : tests check_7dbe70dc532a_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
