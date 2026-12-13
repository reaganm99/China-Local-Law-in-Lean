import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第八条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，应当按照同时设计、同时施工、同时验收交付使用的原则，同步配建、增建机动车停车场。
并列工作原则逐项记录
-/
def check_f50eb2e5cae2_8 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，应当按照同时设计、同时施工、同时验收交付使用的原则，同步配建、增建机动车停车场。", ["同时设计", "同时施工", "同时验收交付使用"], .plain⟩
theorem rule_f50eb2e5cae2_8 (e : Evidence) :
    review check_f50eb2e5cae2_8 e = .recorded ↔ e.scope check_f50eb2e5cae2_8.passage = .yes ∧ e.sameCase = .yes ∧
      check_f50eb2e5cae2_8.items ≠ [] ∧ (∀ x ∈ check_f50eb2e5cae2_8.items, e.item x = .yes) ∧
      relationFact check_f50eb2e5cae2_8 e = .yes :=
  recorded_iff check_f50eb2e5cae2_8 e
example : tests check_f50eb2e5cae2_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第三条（节选）　绿色矿山建设，应当坚持政府引导、部门协作、企业建设、社会监督的原则。
并列工作原则逐项记录
-/
def check_fd538ac1607f_3 : Rule :=
  ⟨"绿色矿山建设，应当坚持政府引导、部门协作、企业建设、社会监督的原则。", ["政府引导", "部门协作", "企业建设", "社会监督"], .plain⟩
theorem rule_fd538ac1607f_3 (e : Evidence) :
    review check_fd538ac1607f_3 e = .recorded ↔ e.scope check_fd538ac1607f_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_fd538ac1607f_3.items ≠ [] ∧ (∀ x ∈ check_fd538ac1607f_3.items, e.item x = .yes) ∧
      relationFact check_fd538ac1607f_3 e = .yes :=
  recorded_iff check_fd538ac1607f_3 e
example : tests check_fd538ac1607f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
