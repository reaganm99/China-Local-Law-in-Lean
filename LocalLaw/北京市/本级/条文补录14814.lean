import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二十六条（节选）　本市支持符合条件的境内外仲裁从业人员申报有关人才计划，享受人才支持和保障政策。
工作措施与目标分列核对
-/
def check_fa5052356a3c_26 : Rule :=
  ⟨"本市", ["支持"], "符合条件的境内外仲裁从业人员申报有关人才计划，享受人才支持和保障政策"⟩
theorem rule_fa5052356a3c_26 (e : Evidence) (f : String → Fact) :
    ((review check_fa5052356a3c_26 e).1 = .recorded ↔
      check_fa5052356a3c_26.verbs ≠ [] ∧ e.scope check_fa5052356a3c_26.context = .yes ∧
      e.sameSubject check_fa5052356a3c_26.subject = .yes ∧
      ∀ v ∈ check_fa5052356a3c_26.verbs, e.measure v check_fa5052356a3c_26.subject = .yes) ∧
    review check_fa5052356a3c_26 {e with outcome := f} = ((review check_fa5052356a3c_26 e).1, f check_fa5052356a3c_26.subject) :=
  ⟨recorded_iff check_fa5052356a3c_26 e, outcome_independent check_fa5052356a3c_26 e f⟩
example : tests check_fa5052356a3c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五十一条（节选）　鼓励和支持提供电信、广播电视服务的单位对盲人、听力残疾人、言语残疾人给予优惠。
两项措施逐项核对
-/
def check_d4c0b22ca88a_51 : Rule :=
  ⟨"", ["鼓励", "支持"], "提供电信、广播电视服务的单位对盲人、听力残疾人、言语残疾人给予优惠"⟩
theorem rule_d4c0b22ca88a_51 (e : Evidence) (f : String → Fact) :
    ((review check_d4c0b22ca88a_51 e).1 = .recorded ↔
      check_d4c0b22ca88a_51.verbs ≠ [] ∧ e.scope check_d4c0b22ca88a_51.context = .yes ∧
      e.sameSubject check_d4c0b22ca88a_51.subject = .yes ∧
      ∀ v ∈ check_d4c0b22ca88a_51.verbs, e.measure v check_d4c0b22ca88a_51.subject = .yes) ∧
    review check_d4c0b22ca88a_51 {e with outcome := f} = ((review check_d4c0b22ca88a_51 e).1, f check_d4c0b22ca88a_51.subject) :=
  ⟨recorded_iff check_d4c0b22ca88a_51 e, outcome_independent check_d4c0b22ca88a_51 e f⟩
example : tests check_d4c0b22ca88a_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
