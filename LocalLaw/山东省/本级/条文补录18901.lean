import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十条（节选）　省人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_54d1c01650ec_20 : Rule :=
  ⟨"省人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_54d1c01650ec_20 (e : Evidence) (f : String → Fact) :
    ((review check_54d1c01650ec_20 e).1 = .recorded ↔
      check_54d1c01650ec_20.verbs ≠ [] ∧ e.scope check_54d1c01650ec_20.context = .yes ∧
      e.sameSubject check_54d1c01650ec_20.subject = .yes ∧
      ∀ v ∈ check_54d1c01650ec_20.verbs, e.measure v check_54d1c01650ec_20.subject = .yes) ∧
    review check_54d1c01650ec_20 {e with outcome := f} = ((review check_54d1c01650ec_20 e).1, f check_54d1c01650ec_20.subject) :=
  ⟨recorded_iff check_54d1c01650ec_20 e, outcome_independent check_54d1c01650ec_20 e f⟩
example : tests check_54d1c01650ec_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第二十六条（节选）　企业实施技术改造，依法享受国家规定的固定资产加速折旧、研发费用加计扣除、专用设备抵免等税收优惠政策。
专门事项的工作原则与地方行动
-/
def check_c5d6378a7c8d_26 : Rule :=
  ⟨"企业", ["实施"], "技术改造，依法享受国家规定的固定资产加速折旧、研发费用加计扣除、专用设备抵免等税收优惠政策"⟩
theorem rule_c5d6378a7c8d_26 (e : Evidence) (f : String → Fact) :
    ((review check_c5d6378a7c8d_26 e).1 = .recorded ↔
      check_c5d6378a7c8d_26.verbs ≠ [] ∧ e.scope check_c5d6378a7c8d_26.context = .yes ∧
      e.sameSubject check_c5d6378a7c8d_26.subject = .yes ∧
      ∀ v ∈ check_c5d6378a7c8d_26.verbs, e.measure v check_c5d6378a7c8d_26.subject = .yes) ∧
    review check_c5d6378a7c8d_26 {e with outcome := f} = ((review check_c5d6378a7c8d_26 e).1, f check_c5d6378a7c8d_26.subject) :=
  ⟨recorded_iff check_c5d6378a7c8d_26 e, outcome_independent check_c5d6378a7c8d_26 e f⟩
example : tests check_c5d6378a7c8d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
