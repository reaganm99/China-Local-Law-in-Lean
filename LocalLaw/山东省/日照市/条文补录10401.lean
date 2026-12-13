import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_7c2358d84109_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_7c2358d84109_48 (e : Evidence) (f : String → Fact) :
    ((review check_7c2358d84109_48 e).1 = .recorded ↔
      check_7c2358d84109_48.verbs ≠ [] ∧ e.scope check_7c2358d84109_48.context = .yes ∧
      e.sameSubject check_7c2358d84109_48.subject = .yes ∧
      ∀ v ∈ check_7c2358d84109_48.verbs, e.measure v check_7c2358d84109_48.subject = .yes) ∧
    review check_7c2358d84109_48 {e with outcome := f} = ((review check_7c2358d84109_48 e).1, f check_7c2358d84109_48.subject) :=
  ⟨recorded_iff check_7c2358d84109_48 e, outcome_independent check_7c2358d84109_48 e f⟩
example : tests check_7c2358d84109_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十一条（节选）　市、区人民政府鼓励和支持人工智能、新能源、船艇无人驾驶等先进科学技术在海上交通安全工作中的应用，促进海上交通安全现代化建设，提高海上交通安全科学技术水平。
两项措施逐项核对
-/
def check_7d936bc43c44_11 : Rule :=
  ⟨"市、区人民政府", ["鼓励", "支持"], "人工智能、新能源、船艇无人驾驶等先进科学技术在海上交通安全工作中的应用，促进海上交通安全现代化建设，提高海上交通安全科学技术水平"⟩
theorem rule_7d936bc43c44_11 (e : Evidence) (f : String → Fact) :
    ((review check_7d936bc43c44_11 e).1 = .recorded ↔
      check_7d936bc43c44_11.verbs ≠ [] ∧ e.scope check_7d936bc43c44_11.context = .yes ∧
      e.sameSubject check_7d936bc43c44_11.subject = .yes ∧
      ∀ v ∈ check_7d936bc43c44_11.verbs, e.measure v check_7d936bc43c44_11.subject = .yes) ∧
    review check_7d936bc43c44_11 {e with outcome := f} = ((review check_7d936bc43c44_11 e).1, f check_7d936bc43c44_11.subject) :=
  ⟨recorded_iff check_7d936bc43c44_11 e, outcome_independent check_7d936bc43c44_11 e f⟩
example : tests check_7d936bc43c44_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十四条（节选）　鼓励社会组织、志愿者开展生活垃圾分类宣传、引导和服务等实践活动，倡导绿色生活方式，普及生活垃圾分类知识，促进公众养成生活垃圾分类习惯。
工作措施与目标分列核对
-/
def check_39147acbc030_34 : Rule :=
  ⟨"", ["鼓励"], "社会组织、志愿者开展生活垃圾分类宣传、引导和服务等实践活动，倡导绿色生活方式，普及生活垃圾分类知识，促进公众养成生活垃圾分类习惯"⟩
theorem rule_39147acbc030_34 (e : Evidence) (f : String → Fact) :
    ((review check_39147acbc030_34 e).1 = .recorded ↔
      check_39147acbc030_34.verbs ≠ [] ∧ e.scope check_39147acbc030_34.context = .yes ∧
      e.sameSubject check_39147acbc030_34.subject = .yes ∧
      ∀ v ∈ check_39147acbc030_34.verbs, e.measure v check_39147acbc030_34.subject = .yes) ∧
    review check_39147acbc030_34 {e with outcome := f} = ((review check_39147acbc030_34 e).1, f check_39147acbc030_34.subject) :=
  ⟨recorded_iff check_39147acbc030_34 e, outcome_independent check_39147acbc030_34 e f⟩
example : tests check_39147acbc030_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
