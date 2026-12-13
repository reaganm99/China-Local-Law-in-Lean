import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第七条（节选）　鼓励推行科学的质量管理方法，采用先进的科学技术，鼓励企业产品质量达到并超过行业标准、国家标准和国际标准。
工作措施与目标分列核对
-/
def check_6c9af649edd1_7 : Rule :=
  ⟨"", ["鼓励"], "推行科学的质量管理方法，采用先进的科学技术，鼓励企业产品质量达到并超过行业标准、国家标准和国际标准"⟩
theorem rule_6c9af649edd1_7 (e : Evidence) (f : String → Fact) :
    ((review check_6c9af649edd1_7 e).1 = .recorded ↔
      check_6c9af649edd1_7.verbs ≠ [] ∧ e.scope check_6c9af649edd1_7.context = .yes ∧
      e.sameSubject check_6c9af649edd1_7.subject = .yes ∧
      ∀ v ∈ check_6c9af649edd1_7.verbs, e.measure v check_6c9af649edd1_7.subject = .yes) ∧
    review check_6c9af649edd1_7 {e with outcome := f} = ((review check_6c9af649edd1_7 e).1, f check_6c9af649edd1_7.subject) :=
  ⟨recorded_iff check_6c9af649edd1_7 e, outcome_independent check_6c9af649edd1_7 e f⟩
example : tests check_6c9af649edd1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第七条（节选）　本市鼓励和支持普通教育和职业教育双向融通，中等职业教育和高等职业教育相互衔接。
两项措施逐项核对
-/
def check_76cf1a8fa0d1_7 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "普通教育和职业教育双向融通，中等职业教育和高等职业教育相互衔接"⟩
theorem rule_76cf1a8fa0d1_7 (e : Evidence) (f : String → Fact) :
    ((review check_76cf1a8fa0d1_7 e).1 = .recorded ↔
      check_76cf1a8fa0d1_7.verbs ≠ [] ∧ e.scope check_76cf1a8fa0d1_7.context = .yes ∧
      e.sameSubject check_76cf1a8fa0d1_7.subject = .yes ∧
      ∀ v ∈ check_76cf1a8fa0d1_7.verbs, e.measure v check_76cf1a8fa0d1_7.subject = .yes) ∧
    review check_76cf1a8fa0d1_7 {e with outcome := f} = ((review check_76cf1a8fa0d1_7 e).1, f check_76cf1a8fa0d1_7.subject) :=
  ⟨recorded_iff check_76cf1a8fa0d1_7 e, outcome_independent check_76cf1a8fa0d1_7 e f⟩
example : tests check_76cf1a8fa0d1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第二十条（节选）　鼓励食用农产品批发市场、超市、集贸市场开辟无公害农产品、绿色食品或有机农产品专门交易区。
工作措施与目标分列核对
-/
def check_1c42001855f0_20 : Rule :=
  ⟨"", ["鼓励"], "食用农产品批发市场、超市、集贸市场开辟无公害农产品、绿色食品或有机农产品专门交易区"⟩
theorem rule_1c42001855f0_20 (e : Evidence) (f : String → Fact) :
    ((review check_1c42001855f0_20 e).1 = .recorded ↔
      check_1c42001855f0_20.verbs ≠ [] ∧ e.scope check_1c42001855f0_20.context = .yes ∧
      e.sameSubject check_1c42001855f0_20.subject = .yes ∧
      ∀ v ∈ check_1c42001855f0_20.verbs, e.measure v check_1c42001855f0_20.subject = .yes) ∧
    review check_1c42001855f0_20 {e with outcome := f} = ((review check_1c42001855f0_20 e).1, f check_1c42001855f0_20.subject) :=
  ⟨recorded_iff check_1c42001855f0_20 e, outcome_independent check_1c42001855f0_20 e f⟩
example : tests check_1c42001855f0_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第二十六条（节选）　本市实行市级食用农产品质量安全信息通报和公告制度。
工作措施与目标分列核对
-/
def check_1c42001855f0_26 : Rule :=
  ⟨"本市", ["实行"], "市级食用农产品质量安全信息通报和公告制度"⟩
theorem rule_1c42001855f0_26 (e : Evidence) (f : String → Fact) :
    ((review check_1c42001855f0_26 e).1 = .recorded ↔
      check_1c42001855f0_26.verbs ≠ [] ∧ e.scope check_1c42001855f0_26.context = .yes ∧
      e.sameSubject check_1c42001855f0_26.subject = .yes ∧
      ∀ v ∈ check_1c42001855f0_26.verbs, e.measure v check_1c42001855f0_26.subject = .yes) ∧
    review check_1c42001855f0_26 {e with outcome := f} = ((review check_1c42001855f0_26 e).1, f check_1c42001855f0_26.subject) :=
  ⟨recorded_iff check_1c42001855f0_26 e, outcome_independent check_1c42001855f0_26 e f⟩
example : tests check_1c42001855f0_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
