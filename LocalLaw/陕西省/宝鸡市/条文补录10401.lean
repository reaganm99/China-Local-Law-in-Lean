import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第二十六条（节选）　鼓励支持采用现代科技手段创新文物展示方式，增强互动性和体验性，利用博物馆资源开展教育教学研学等社会实践活动，发挥文物的公共文化服务和社会教育功能。
工作措施与目标分列核对
-/
def check_9abb529e6cd5_26 : Rule :=
  ⟨"", ["鼓励"], "支持采用现代科技手段创新文物展示方式，增强互动性和体验性，利用博物馆资源开展教育教学研学等社会实践活动，发挥文物的公共文化服务和社会教育功能"⟩
theorem rule_9abb529e6cd5_26 (e : Evidence) (f : String → Fact) :
    ((review check_9abb529e6cd5_26 e).1 = .recorded ↔
      check_9abb529e6cd5_26.verbs ≠ [] ∧ e.scope check_9abb529e6cd5_26.context = .yes ∧
      e.sameSubject check_9abb529e6cd5_26.subject = .yes ∧
      ∀ v ∈ check_9abb529e6cd5_26.verbs, e.measure v check_9abb529e6cd5_26.subject = .yes) ∧
    review check_9abb529e6cd5_26 {e with outcome := f} = ((review check_9abb529e6cd5_26 e).1, f check_9abb529e6cd5_26.subject) :=
  ⟨recorded_iff check_9abb529e6cd5_26 e, outcome_independent check_9abb529e6cd5_26 e f⟩
example : tests check_9abb529e6cd5_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第二十一条（节选）　市、县（区）人民政府鼓励和支持在有效保护的基础上，推动非物质文化遗产与旅游融合发展，为非物质文化遗产提供更多的实践和应用场景，丰富旅游的文化内涵。
两项措施逐项核对
-/
def check_9ccd462ab41d_21 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励", "支持"], "在有效保护的基础上，推动非物质文化遗产与旅游融合发展，为非物质文化遗产提供更多的实践和应用场景，丰富旅游的文化内涵"⟩
theorem rule_9ccd462ab41d_21 (e : Evidence) (f : String → Fact) :
    ((review check_9ccd462ab41d_21 e).1 = .recorded ↔
      check_9ccd462ab41d_21.verbs ≠ [] ∧ e.scope check_9ccd462ab41d_21.context = .yes ∧
      e.sameSubject check_9ccd462ab41d_21.subject = .yes ∧
      ∀ v ∈ check_9ccd462ab41d_21.verbs, e.measure v check_9ccd462ab41d_21.subject = .yes) ∧
    review check_9ccd462ab41d_21 {e with outcome := f} = ((review check_9ccd462ab41d_21 e).1, f check_9ccd462ab41d_21.subject) :=
  ⟨recorded_iff check_9ccd462ab41d_21 e, outcome_independent check_9ccd462ab41d_21 e f⟩
example : tests check_9ccd462ab41d_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
