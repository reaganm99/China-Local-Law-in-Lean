import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十七条（节选）　鼓励引导各类金融机构对民营企业、中小微企业开展金融支持，降低市场主体综合融资成本，为市场主体提供优质高效便捷的金融支持。
工作措施与目标分列核对
-/
def check_ee3cb8939a94_17 : Rule :=
  ⟨"", ["鼓励"], "引导各类金融机构对民营企业、中小微企业开展金融支持，降低市场主体综合融资成本，为市场主体提供优质高效便捷的金融支持"⟩
theorem rule_ee3cb8939a94_17 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_17 e).1 = .recorded ↔
      check_ee3cb8939a94_17.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_17.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_17.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_17.verbs, e.measure v check_ee3cb8939a94_17.subject = .yes) ∧
    review check_ee3cb8939a94_17 {e with outcome := f} = ((review check_ee3cb8939a94_17 e).1, f check_ee3cb8939a94_17.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_17 e, outcome_independent check_ee3cb8939a94_17 e f⟩
example : tests check_ee3cb8939a94_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第十四条（节选）　市、县（区）人民政府依法开展生态岛礁工程建设，保护和修复海岛生态环境。
工作措施与目标分列核对
-/
def check_6cff3ba4926c_14 : Rule :=
  ⟨"市、县（区）人民政府依法", ["开展"], "生态岛礁工程建设，保护和修复海岛生态环境"⟩
theorem rule_6cff3ba4926c_14 (e : Evidence) (f : String → Fact) :
    ((review check_6cff3ba4926c_14 e).1 = .recorded ↔
      check_6cff3ba4926c_14.verbs ≠ [] ∧ e.scope check_6cff3ba4926c_14.context = .yes ∧
      e.sameSubject check_6cff3ba4926c_14.subject = .yes ∧
      ∀ v ∈ check_6cff3ba4926c_14.verbs, e.measure v check_6cff3ba4926c_14.subject = .yes) ∧
    review check_6cff3ba4926c_14 {e with outcome := f} = ((review check_6cff3ba4926c_14 e).1, f check_6cff3ba4926c_14.subject) :=
  ⟨recorded_iff check_6cff3ba4926c_14 e, outcome_independent check_6cff3ba4926c_14 e f⟩
example : tests check_6cff3ba4926c_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第二十三条（节选）　市、县（区）人民政府应当逐步建立海洋牧场生态保护补偿制度。
工作措施与目标分列核对
-/
def check_a6b684cc7f61_23 : Rule :=
  ⟨"市、县（区）人民政府应当逐步", ["建立"], "海洋牧场生态保护补偿制度"⟩
theorem rule_a6b684cc7f61_23 (e : Evidence) (f : String → Fact) :
    ((review check_a6b684cc7f61_23 e).1 = .recorded ↔
      check_a6b684cc7f61_23.verbs ≠ [] ∧ e.scope check_a6b684cc7f61_23.context = .yes ∧
      e.sameSubject check_a6b684cc7f61_23.subject = .yes ∧
      ∀ v ∈ check_a6b684cc7f61_23.verbs, e.measure v check_a6b684cc7f61_23.subject = .yes) ∧
    review check_a6b684cc7f61_23 {e with outcome := f} = ((review check_a6b684cc7f61_23 e).1, f check_a6b684cc7f61_23.subject) :=
  ⟨recorded_iff check_a6b684cc7f61_23 e, outcome_independent check_a6b684cc7f61_23 e f⟩
example : tests check_a6b684cc7f61_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第十七条（节选）　本市实行生活垃圾分类投放管理责任人（以下称管理责任人）制度。
工作措施与目标分列核对
-/
def check_27144837d422_17 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人（以下称管理责任人）制度"⟩
theorem rule_27144837d422_17 (e : Evidence) (f : String → Fact) :
    ((review check_27144837d422_17 e).1 = .recorded ↔
      check_27144837d422_17.verbs ≠ [] ∧ e.scope check_27144837d422_17.context = .yes ∧
      e.sameSubject check_27144837d422_17.subject = .yes ∧
      ∀ v ∈ check_27144837d422_17.verbs, e.measure v check_27144837d422_17.subject = .yes) ∧
    review check_27144837d422_17 {e with outcome := f} = ((review check_27144837d422_17 e).1, f check_27144837d422_17.subject) :=
  ⟨recorded_iff check_27144837d422_17 e, outcome_independent check_27144837d422_17 e f⟩
example : tests check_27144837d422_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四十条（节选）　支持连云港市知识产权保护中心建设，积极争取国家和省相关专业机构支持。
工作措施与目标分列核对
-/
def check_6a915530506b_40 : Rule :=
  ⟨"", ["支持"], "连云港市知识产权保护中心建设，积极争取国家和省相关专业机构支持"⟩
theorem rule_6a915530506b_40 (e : Evidence) (f : String → Fact) :
    ((review check_6a915530506b_40 e).1 = .recorded ↔
      check_6a915530506b_40.verbs ≠ [] ∧ e.scope check_6a915530506b_40.context = .yes ∧
      e.sameSubject check_6a915530506b_40.subject = .yes ∧
      ∀ v ∈ check_6a915530506b_40.verbs, e.measure v check_6a915530506b_40.subject = .yes) ∧
    review check_6a915530506b_40 {e with outcome := f} = ((review check_6a915530506b_40 e).1, f check_6a915530506b_40.subject) :=
  ⟨recorded_iff check_6a915530506b_40 e, outcome_independent check_6a915530506b_40 e f⟩
example : tests check_6a915530506b_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
