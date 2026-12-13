import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_8cc1596624e5_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_8cc1596624e5_49 (e : Evidence) (f : String → Fact) :
    ((review check_8cc1596624e5_49 e).1 = .recorded ↔
      check_8cc1596624e5_49.verbs ≠ [] ∧ e.scope check_8cc1596624e5_49.context = .yes ∧
      e.sameSubject check_8cc1596624e5_49.subject = .yes ∧
      ∀ v ∈ check_8cc1596624e5_49.verbs, e.measure v check_8cc1596624e5_49.subject = .yes) ∧
    review check_8cc1596624e5_49 {e with outcome := f} = ((review check_8cc1596624e5_49 e).1, f check_8cc1596624e5_49.subject) :=
  ⟨recorded_iff check_8cc1596624e5_49 e, outcome_independent check_8cc1596624e5_49 e f⟩
example : tests check_8cc1596624e5_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第六条（节选）　市人民政府建立历史文化名城名镇名村保护专家库，组织专家对历史文化名城、名镇、名村保护相关的重大事项、重大政策措施进行论证或者评审，提供专业咨询意见。
工作措施与目标分列核对
-/
def check_3fcc33cad437_6 : Rule :=
  ⟨"市人民政府", ["建立"], "历史文化名城名镇名村保护专家库，组织专家对历史文化名城、名镇、名村保护相关的重大事项、重大政策措施进行论证或者评审，提供专业咨询意见"⟩
theorem rule_3fcc33cad437_6 (e : Evidence) (f : String → Fact) :
    ((review check_3fcc33cad437_6 e).1 = .recorded ↔
      check_3fcc33cad437_6.verbs ≠ [] ∧ e.scope check_3fcc33cad437_6.context = .yes ∧
      e.sameSubject check_3fcc33cad437_6.subject = .yes ∧
      ∀ v ∈ check_3fcc33cad437_6.verbs, e.measure v check_3fcc33cad437_6.subject = .yes) ∧
    review check_3fcc33cad437_6 {e with outcome := f} = ((review check_3fcc33cad437_6 e).1, f check_3fcc33cad437_6.subject) :=
  ⟨recorded_iff check_3fcc33cad437_6 e, outcome_independent check_3fcc33cad437_6 e f⟩
example : tests check_3fcc33cad437_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第二十二条（节选）　鼓励和支持业主中的中国共产党党员参选业主委员会委员、候补委员。
两项措施逐项核对
-/
def check_1d5ed61d42c6_22 : Rule :=
  ⟨"", ["鼓励", "支持"], "业主中的中国共产党党员参选业主委员会委员、候补委员"⟩
theorem rule_1d5ed61d42c6_22 (e : Evidence) (f : String → Fact) :
    ((review check_1d5ed61d42c6_22 e).1 = .recorded ↔
      check_1d5ed61d42c6_22.verbs ≠ [] ∧ e.scope check_1d5ed61d42c6_22.context = .yes ∧
      e.sameSubject check_1d5ed61d42c6_22.subject = .yes ∧
      ∀ v ∈ check_1d5ed61d42c6_22.verbs, e.measure v check_1d5ed61d42c6_22.subject = .yes) ∧
    review check_1d5ed61d42c6_22 {e with outcome := f} = ((review check_1d5ed61d42c6_22 e).1, f check_1d5ed61d42c6_22.subject) :=
  ⟨recorded_iff check_1d5ed61d42c6_22 e, outcome_independent check_1d5ed61d42c6_22 e f⟩
example : tests check_1d5ed61d42c6_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
