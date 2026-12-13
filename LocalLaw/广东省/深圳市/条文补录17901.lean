import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二条（节选）　住房保障遵循政府主导、社会参与、分层次适度保障和循序渐进的原则。
制度和政策行动的记录与成效分核
-/
def check_7257f4aa1490_2 : Rule :=
  ⟨"住房保障", ["遵循"], "政府主导、社会参与、分层次适度保障和循序渐进的原则"⟩
theorem rule_7257f4aa1490_2 (e : Evidence) (f : String → Fact) :
    ((review check_7257f4aa1490_2 e).1 = .recorded ↔
      check_7257f4aa1490_2.verbs ≠ [] ∧ e.scope check_7257f4aa1490_2.context = .yes ∧
      e.sameSubject check_7257f4aa1490_2.subject = .yes ∧
      ∀ v ∈ check_7257f4aa1490_2.verbs, e.measure v check_7257f4aa1490_2.subject = .yes) ∧
    review check_7257f4aa1490_2 {e with outcome := f} = ((review check_7257f4aa1490_2 e).1, f check_7257f4aa1490_2.subject) :=
  ⟨recorded_iff check_7257f4aa1490_2 e, outcome_independent check_7257f4aa1490_2 e f⟩
example : tests check_7257f4aa1490_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十六条（节选）　住房保障实行申请、审核、公示、轮候制度。
制度和政策行动的记录与成效分核
-/
def check_7257f4aa1490_26 : Rule :=
  ⟨"住房保障", ["实行"], "申请、审核、公示、轮候制度"⟩
theorem rule_7257f4aa1490_26 (e : Evidence) (f : String → Fact) :
    ((review check_7257f4aa1490_26 e).1 = .recorded ↔
      check_7257f4aa1490_26.verbs ≠ [] ∧ e.scope check_7257f4aa1490_26.context = .yes ∧
      e.sameSubject check_7257f4aa1490_26.subject = .yes ∧
      ∀ v ∈ check_7257f4aa1490_26.verbs, e.measure v check_7257f4aa1490_26.subject = .yes) ∧
    review check_7257f4aa1490_26 {e with outcome := f} = ((review check_7257f4aa1490_26 e).1, f check_7257f4aa1490_26.subject) :=
  ⟨recorded_iff check_7257f4aa1490_26 e, outcome_independent check_7257f4aa1490_26 e f⟩
example : tests check_7257f4aa1490_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第五条（节选）　建筑废弃物实行分类管理、集中处置。
制度和政策行动的记录与成效分核
-/
def check_520bbccb31f3_5 : Rule :=
  ⟨"建筑废弃物", ["实行"], "分类管理、集中处置"⟩
theorem rule_520bbccb31f3_5 (e : Evidence) (f : String → Fact) :
    ((review check_520bbccb31f3_5 e).1 = .recorded ↔
      check_520bbccb31f3_5.verbs ≠ [] ∧ e.scope check_520bbccb31f3_5.context = .yes ∧
      e.sameSubject check_520bbccb31f3_5.subject = .yes ∧
      ∀ v ∈ check_520bbccb31f3_5.verbs, e.measure v check_520bbccb31f3_5.subject = .yes) ∧
    review check_520bbccb31f3_5 {e with outcome := f} = ((review check_520bbccb31f3_5 e).1, f check_520bbccb31f3_5.subject) :=
  ⟨recorded_iff check_520bbccb31f3_5 e, outcome_independent check_520bbccb31f3_5 e f⟩
example : tests check_520bbccb31f3_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四条（节选）　生活垃圾分类管理工作遵循政府推动、全民参与、制度约束、习惯养成、系统推进、循序渐进的原则。
制度和政策行动的记录与成效分核
-/
def check_c9757f2a337c_4 : Rule :=
  ⟨"生活垃圾分类管理工作", ["遵循"], "政府推动、全民参与、制度约束、习惯养成、系统推进、循序渐进的原则"⟩
theorem rule_c9757f2a337c_4 (e : Evidence) (f : String → Fact) :
    ((review check_c9757f2a337c_4 e).1 = .recorded ↔
      check_c9757f2a337c_4.verbs ≠ [] ∧ e.scope check_c9757f2a337c_4.context = .yes ∧
      e.sameSubject check_c9757f2a337c_4.subject = .yes ∧
      ∀ v ∈ check_c9757f2a337c_4.verbs, e.measure v check_c9757f2a337c_4.subject = .yes) ∧
    review check_c9757f2a337c_4 {e with outcome := f} = ((review check_c9757f2a337c_4 e).1, f check_c9757f2a337c_4.subject) :=
  ⟨recorded_iff check_c9757f2a337c_4 e, outcome_independent check_c9757f2a337c_4 e f⟩
example : tests check_c9757f2a337c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十条（节选）　废物排放可能对环境造成污染和破坏，且能进行资源综合利用的企业，实行资源综合利用工程与建设项目主体工程同时设计、同时施工、同时投产的制度。
制度和政策行动的记录与成效分核
-/
def check_b8df6aa54308_10 : Rule :=
  ⟨"废物排放可能对环境造成污染和破坏，且能进行资源综合利用的企业，", ["实行"], "资源综合利用工程与建设项目主体工程同时设计、同时施工、同时投产的制度"⟩
theorem rule_b8df6aa54308_10 (e : Evidence) (f : String → Fact) :
    ((review check_b8df6aa54308_10 e).1 = .recorded ↔
      check_b8df6aa54308_10.verbs ≠ [] ∧ e.scope check_b8df6aa54308_10.context = .yes ∧
      e.sameSubject check_b8df6aa54308_10.subject = .yes ∧
      ∀ v ∈ check_b8df6aa54308_10.verbs, e.measure v check_b8df6aa54308_10.subject = .yes) ∧
    review check_b8df6aa54308_10 {e with outcome := f} = ((review check_b8df6aa54308_10 e).1, f check_b8df6aa54308_10.subject) :=
  ⟨recorded_iff check_b8df6aa54308_10 e, outcome_independent check_b8df6aa54308_10 e f⟩
example : tests check_b8df6aa54308_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
