import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第六十一条（节选）　鼓励安宁河流域县级以上地方人民政府与相邻同级人民政府建立安宁河流域横向生态保护补偿长效机制。
工作措施与目标分列核对
-/
def check_25d18bb74d44_61 : Rule :=
  ⟨"", ["鼓励"], "安宁河流域县级以上地方人民政府与相邻同级人民政府建立安宁河流域横向生态保护补偿长效机制"⟩
theorem rule_25d18bb74d44_61 (e : Evidence) (f : String → Fact) :
    ((review check_25d18bb74d44_61 e).1 = .recorded ↔
      check_25d18bb74d44_61.verbs ≠ [] ∧ e.scope check_25d18bb74d44_61.context = .yes ∧
      e.sameSubject check_25d18bb74d44_61.subject = .yes ∧
      ∀ v ∈ check_25d18bb74d44_61.verbs, e.measure v check_25d18bb74d44_61.subject = .yes) ∧
    review check_25d18bb74d44_61 {e with outcome := f} = ((review check_25d18bb74d44_61 e).1, f check_25d18bb74d44_61.subject) :=
  ⟨recorded_iff check_25d18bb74d44_61 e, outcome_independent check_25d18bb74d44_61 e f⟩
example : tests check_25d18bb74d44_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十四条（节选）　鼓励开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动。
工作措施与目标分列核对
-/
def check_73fb3fb68f61_24 : Rule :=
  ⟨"", ["鼓励"], "开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动"⟩
theorem rule_73fb3fb68f61_24 (e : Evidence) (f : String → Fact) :
    ((review check_73fb3fb68f61_24 e).1 = .recorded ↔
      check_73fb3fb68f61_24.verbs ≠ [] ∧ e.scope check_73fb3fb68f61_24.context = .yes ∧
      e.sameSubject check_73fb3fb68f61_24.subject = .yes ∧
      ∀ v ∈ check_73fb3fb68f61_24.verbs, e.measure v check_73fb3fb68f61_24.subject = .yes) ∧
    review check_73fb3fb68f61_24 {e with outcome := f} = ((review check_73fb3fb68f61_24 e).1, f check_73fb3fb68f61_24.subject) :=
  ⟨recorded_iff check_73fb3fb68f61_24 e, outcome_independent check_73fb3fb68f61_24 e f⟩
example : tests check_73fb3fb68f61_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十一条（节选）　鼓励村（居）民委员会、业主委员会、行业协会将文明行为规范依法纳入村规民约、居民公约、业主规约、行业规范，加强文明行为的宣传和引导。
工作措施与目标分列核对
-/
def check_73fb3fb68f61_31 : Rule :=
  ⟨"", ["鼓励"], "村（居）民委员会、业主委员会、行业协会将文明行为规范依法纳入村规民约、居民公约、业主规约、行业规范，加强文明行为的宣传和引导"⟩
theorem rule_73fb3fb68f61_31 (e : Evidence) (f : String → Fact) :
    ((review check_73fb3fb68f61_31 e).1 = .recorded ↔
      check_73fb3fb68f61_31.verbs ≠ [] ∧ e.scope check_73fb3fb68f61_31.context = .yes ∧
      e.sameSubject check_73fb3fb68f61_31.subject = .yes ∧
      ∀ v ∈ check_73fb3fb68f61_31.verbs, e.measure v check_73fb3fb68f61_31.subject = .yes) ∧
    review check_73fb3fb68f61_31 {e with outcome := f} = ((review check_73fb3fb68f61_31 e).1, f check_73fb3fb68f61_31.subject) :=
  ⟨recorded_iff check_73fb3fb68f61_31 e, outcome_independent check_73fb3fb68f61_31 e f⟩
example : tests check_73fb3fb68f61_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
