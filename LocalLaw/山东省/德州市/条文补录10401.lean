import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十八条（节选）　市、县（市、区）人民政府及其有关部门应当持续推进工程建设项目审批制度改革，推行工程建设项目分级分类管理，精简审批环节和事项，压减审批时间，实现工程建设项目审批流程统一、信息数据平台统一、审批管理体系统一和监管方式统一。
工作措施与目标分列核对
-/
def check_8c5dca763ec2_28 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当持续", ["推进"], "工程建设项目审批制度改革，推行工程建设项目分级分类管理，精简审批环节和事项，压减审批时间，实现工程建设项目审批流程统一、信息数据平台统一、审批管理体系统一和监管方式统一"⟩
theorem rule_8c5dca763ec2_28 (e : Evidence) (f : String → Fact) :
    ((review check_8c5dca763ec2_28 e).1 = .recorded ↔
      check_8c5dca763ec2_28.verbs ≠ [] ∧ e.scope check_8c5dca763ec2_28.context = .yes ∧
      e.sameSubject check_8c5dca763ec2_28.subject = .yes ∧
      ∀ v ∈ check_8c5dca763ec2_28.verbs, e.measure v check_8c5dca763ec2_28.subject = .yes) ∧
    review check_8c5dca763ec2_28 {e with outcome := f} = ((review check_8c5dca763ec2_28 e).1, f check_8c5dca763ec2_28.subject) :=
  ⟨recorded_iff check_8c5dca763ec2_28 e, outcome_independent check_8c5dca763ec2_28 e f⟩
example : tests check_8c5dca763ec2_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十一条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_36473c9b213a_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_36473c9b213a_11 (e : Evidence) (f : String → Fact) :
    ((review check_36473c9b213a_11 e).1 = .recorded ↔
      check_36473c9b213a_11.verbs ≠ [] ∧ e.scope check_36473c9b213a_11.context = .yes ∧
      e.sameSubject check_36473c9b213a_11.subject = .yes ∧
      ∀ v ∈ check_36473c9b213a_11.verbs, e.measure v check_36473c9b213a_11.subject = .yes) ∧
    review check_36473c9b213a_11 {e with outcome := f} = ((review check_36473c9b213a_11 e).1, f check_36473c9b213a_11.subject) :=
  ⟨recorded_iff check_36473c9b213a_11 e, outcome_independent check_36473c9b213a_11 e f⟩
example : tests check_36473c9b213a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第九条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_5258097beab7_9 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_5258097beab7_9 (e : Evidence) (f : String → Fact) :
    ((review check_5258097beab7_9 e).1 = .recorded ↔
      check_5258097beab7_9.verbs ≠ [] ∧ e.scope check_5258097beab7_9.context = .yes ∧
      e.sameSubject check_5258097beab7_9.subject = .yes ∧
      ∀ v ∈ check_5258097beab7_9.verbs, e.measure v check_5258097beab7_9.subject = .yes) ∧
    review check_5258097beab7_9 {e with outcome := f} = ((review check_5258097beab7_9 e).1, f check_5258097beab7_9.subject) :=
  ⟨recorded_iff check_5258097beab7_9 e, outcome_independent check_5258097beab7_9 e f⟩
example : tests check_5258097beab7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第十八条（节选）　鼓励环保组织、志愿者组织等社会公益组织开展生活垃圾分类示范、引导和服务等实践活动，传播生态文明理念，倡导绿色生活方式，普及生活垃圾分类常识，促进公众形成生活垃圾分类投放的良好行为习惯。
工作措施与目标分列核对
-/
def check_5258097beab7_18 : Rule :=
  ⟨"", ["鼓励"], "环保组织、志愿者组织等社会公益组织开展生活垃圾分类示范、引导和服务等实践活动，传播生态文明理念，倡导绿色生活方式，普及生活垃圾分类常识，促进公众形成生活垃圾分类投放的良好行为习惯"⟩
theorem rule_5258097beab7_18 (e : Evidence) (f : String → Fact) :
    ((review check_5258097beab7_18 e).1 = .recorded ↔
      check_5258097beab7_18.verbs ≠ [] ∧ e.scope check_5258097beab7_18.context = .yes ∧
      e.sameSubject check_5258097beab7_18.subject = .yes ∧
      ∀ v ∈ check_5258097beab7_18.verbs, e.measure v check_5258097beab7_18.subject = .yes) ∧
    review check_5258097beab7_18 {e with outcome := f} = ((review check_5258097beab7_18 e).1, f check_5258097beab7_18.subject) :=
  ⟨recorded_iff check_5258097beab7_18 e, outcome_independent check_5258097beab7_18 e f⟩
example : tests check_5258097beab7_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
