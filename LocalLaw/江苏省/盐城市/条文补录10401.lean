import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_3cc0e546483a_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_3cc0e546483a_10 (e : Evidence) (f : String → Fact) :
    ((review check_3cc0e546483a_10 e).1 = .recorded ↔
      check_3cc0e546483a_10.verbs ≠ [] ∧ e.scope check_3cc0e546483a_10.context = .yes ∧
      e.sameSubject check_3cc0e546483a_10.subject = .yes ∧
      ∀ v ∈ check_3cc0e546483a_10.verbs, e.measure v check_3cc0e546483a_10.subject = .yes) ∧
    review check_3cc0e546483a_10 {e with outcome := f} = ((review check_3cc0e546483a_10 e).1, f check_3cc0e546483a_10.subject) :=
  ⟨recorded_iff check_3cc0e546483a_10 e, outcome_independent check_3cc0e546483a_10 e f⟩
example : tests check_3cc0e546483a_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第九条（节选）　镇人民政府和街道办事处配合相关部门开展扬尘污染防治工作。
工作措施与目标分列核对
-/
def check_7cea6337b33b_9 : Rule :=
  ⟨"镇人民政府和街道办事处配合相关部门", ["开展"], "扬尘污染防治工作"⟩
theorem rule_7cea6337b33b_9 (e : Evidence) (f : String → Fact) :
    ((review check_7cea6337b33b_9 e).1 = .recorded ↔
      check_7cea6337b33b_9.verbs ≠ [] ∧ e.scope check_7cea6337b33b_9.context = .yes ∧
      e.sameSubject check_7cea6337b33b_9.subject = .yes ∧
      ∀ v ∈ check_7cea6337b33b_9.verbs, e.measure v check_7cea6337b33b_9.subject = .yes) ∧
    review check_7cea6337b33b_9 {e with outcome := f} = ((review check_7cea6337b33b_9 e).1, f check_7cea6337b33b_9.subject) :=
  ⟨recorded_iff check_7cea6337b33b_9 e, outcome_independent check_7cea6337b33b_9 e f⟩
example : tests check_7cea6337b33b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第八条（节选）　鼓励和支持各类市场主体参与海洋经济领域投资、建设和运营，推进企业梯度培育，支持龙头企业、高新技术企业和专精特新中小企业发展，引进培育海洋产业链核心企业，提升综合竞争力。
两项措施逐项核对
-/
def check_a50627bafb6b_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "各类市场主体参与海洋经济领域投资、建设和运营，推进企业梯度培育，支持龙头企业、高新技术企业和专精特新中小企业发展，引进培育海洋产业链核心企业，提升综合竞争力"⟩
theorem rule_a50627bafb6b_8 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_8 e).1 = .recorded ↔
      check_a50627bafb6b_8.verbs ≠ [] ∧ e.scope check_a50627bafb6b_8.context = .yes ∧
      e.sameSubject check_a50627bafb6b_8.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_8.verbs, e.measure v check_a50627bafb6b_8.subject = .yes) ∧
    review check_a50627bafb6b_8 {e with outcome := f} = ((review check_a50627bafb6b_8 e).1, f check_a50627bafb6b_8.subject) :=
  ⟨recorded_iff check_a50627bafb6b_8 e, outcome_independent check_a50627bafb6b_8 e f⟩
example : tests check_a50627bafb6b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第七条（节选）　黄海湿地所在地镇人民政府、街道办事处组织群众做好黄海湿地保护工作，村民委员会、居民委员会依法予以协助。
工作措施与目标分列核对
-/
def check_621d53efe274_7 : Rule :=
  ⟨"黄海湿地所在地镇人民政府、街道办事处", ["组织"], "群众做好黄海湿地保护工作，村民委员会、居民委员会依法予以协助"⟩
theorem rule_621d53efe274_7 (e : Evidence) (f : String → Fact) :
    ((review check_621d53efe274_7 e).1 = .recorded ↔
      check_621d53efe274_7.verbs ≠ [] ∧ e.scope check_621d53efe274_7.context = .yes ∧
      e.sameSubject check_621d53efe274_7.subject = .yes ∧
      ∀ v ∈ check_621d53efe274_7.verbs, e.measure v check_621d53efe274_7.subject = .yes) ∧
    review check_621d53efe274_7 {e with outcome := f} = ((review check_621d53efe274_7 e).1, f check_621d53efe274_7.subject) :=
  ⟨recorded_iff check_621d53efe274_7 e, outcome_independent check_621d53efe274_7 e f⟩
example : tests check_621d53efe274_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
