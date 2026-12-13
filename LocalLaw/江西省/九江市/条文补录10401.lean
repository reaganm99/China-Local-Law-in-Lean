import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十七条（节选）　鼓励社会资本参与投资建设。
工作措施与目标分列核对
-/
def check_dc5044daa8a9_17 : Rule :=
  ⟨"", ["鼓励"], "社会资本参与投资建设"⟩
theorem rule_dc5044daa8a9_17 (e : Evidence) (f : String → Fact) :
    ((review check_dc5044daa8a9_17 e).1 = .recorded ↔
      check_dc5044daa8a9_17.verbs ≠ [] ∧ e.scope check_dc5044daa8a9_17.context = .yes ∧
      e.sameSubject check_dc5044daa8a9_17.subject = .yes ∧
      ∀ v ∈ check_dc5044daa8a9_17.verbs, e.measure v check_dc5044daa8a9_17.subject = .yes) ∧
    review check_dc5044daa8a9_17 {e with outcome := f} = ((review check_dc5044daa8a9_17 e).1, f check_dc5044daa8a9_17.subject) :=
  ⟨recorded_iff check_dc5044daa8a9_17 e, outcome_independent check_dc5044daa8a9_17 e f⟩
example : tests check_dc5044daa8a9_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第七条（节选）　鼓励和加强城市绿化科学研究，推广应用绿化先进技术、设备和适合本地自然条件的优良植物品种，提高城市绿化的科技和艺术水平。
两项措施逐项核对
-/
def check_f39c8fc309c3_7 : Rule :=
  ⟨"", ["鼓励", "加强"], "城市绿化科学研究，推广应用绿化先进技术、设备和适合本地自然条件的优良植物品种，提高城市绿化的科技和艺术水平"⟩
theorem rule_f39c8fc309c3_7 (e : Evidence) (f : String → Fact) :
    ((review check_f39c8fc309c3_7 e).1 = .recorded ↔
      check_f39c8fc309c3_7.verbs ≠ [] ∧ e.scope check_f39c8fc309c3_7.context = .yes ∧
      e.sameSubject check_f39c8fc309c3_7.subject = .yes ∧
      ∀ v ∈ check_f39c8fc309c3_7.verbs, e.measure v check_f39c8fc309c3_7.subject = .yes) ∧
    review check_f39c8fc309c3_7 {e with outcome := f} = ((review check_f39c8fc309c3_7 e).1, f check_f39c8fc309c3_7.subject) :=
  ⟨recorded_iff check_f39c8fc309c3_7 e, outcome_independent check_f39c8fc309c3_7 e f⟩
example : tests check_f39c8fc309c3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第四条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_ea03e2b1a720_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_ea03e2b1a720_4 (e : Evidence) (f : String → Fact) :
    ((review check_ea03e2b1a720_4 e).1 = .recorded ↔
      check_ea03e2b1a720_4.verbs ≠ [] ∧ e.scope check_ea03e2b1a720_4.context = .yes ∧
      e.sameSubject check_ea03e2b1a720_4.subject = .yes ∧
      ∀ v ∈ check_ea03e2b1a720_4.verbs, e.measure v check_ea03e2b1a720_4.subject = .yes) ∧
    review check_ea03e2b1a720_4 {e with outcome := f} = ((review check_ea03e2b1a720_4 e).1, f check_ea03e2b1a720_4.subject) :=
  ⟨recorded_iff check_ea03e2b1a720_4 e, outcome_independent check_ea03e2b1a720_4 e f⟩
example : tests check_ea03e2b1a720_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
