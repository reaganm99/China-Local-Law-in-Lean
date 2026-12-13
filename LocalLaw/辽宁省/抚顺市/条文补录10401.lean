import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十二条（节选）　鼓励和扶持具有本市地方特色的旅游纪念品、工艺品、旅游用品、土特产品等旅游商品的研制、开发、生产、销售。
两项措施逐项核对
-/
def check_81282ad65c31_12 : Rule :=
  ⟨"", ["鼓励", "扶持"], "具有本市地方特色的旅游纪念品、工艺品、旅游用品、土特产品等旅游商品的研制、开发、生产、销售"⟩
theorem rule_81282ad65c31_12 (e : Evidence) (f : String → Fact) :
    ((review check_81282ad65c31_12 e).1 = .recorded ↔
      check_81282ad65c31_12.verbs ≠ [] ∧ e.scope check_81282ad65c31_12.context = .yes ∧
      e.sameSubject check_81282ad65c31_12.subject = .yes ∧
      ∀ v ∈ check_81282ad65c31_12.verbs, e.measure v check_81282ad65c31_12.subject = .yes) ∧
    review check_81282ad65c31_12 {e with outcome := f} = ((review check_81282ad65c31_12 e).1, f check_81282ad65c31_12.subject) :=
  ⟨recorded_iff check_81282ad65c31_12 e, outcome_independent check_81282ad65c31_12 e f⟩
example : tests check_81282ad65c31_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第九条（节选）　鼓励民营经济组织参与国有企业混合所有制改革，支持民营资本投资主体通过出资入股、收购股权、认购可转债、股权置换等多种方式，参与国有企业改制重组或者国有控股上市公司增资扩股以及企业经营管理。
工作措施与目标分列核对
-/
def check_80aaaaa7d9dc_9 : Rule :=
  ⟨"", ["鼓励"], "民营经济组织参与国有企业混合所有制改革，支持民营资本投资主体通过出资入股、收购股权、认购可转债、股权置换等多种方式，参与国有企业改制重组或者国有控股上市公司增资扩股以及企业经营管理"⟩
theorem rule_80aaaaa7d9dc_9 (e : Evidence) (f : String → Fact) :
    ((review check_80aaaaa7d9dc_9 e).1 = .recorded ↔
      check_80aaaaa7d9dc_9.verbs ≠ [] ∧ e.scope check_80aaaaa7d9dc_9.context = .yes ∧
      e.sameSubject check_80aaaaa7d9dc_9.subject = .yes ∧
      ∀ v ∈ check_80aaaaa7d9dc_9.verbs, e.measure v check_80aaaaa7d9dc_9.subject = .yes) ∧
    review check_80aaaaa7d9dc_9 {e with outcome := f} = ((review check_80aaaaa7d9dc_9 e).1, f check_80aaaaa7d9dc_9.subject) :=
  ⟨recorded_iff check_80aaaaa7d9dc_9 e, outcome_independent check_80aaaaa7d9dc_9 e f⟩
example : tests check_80aaaaa7d9dc_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第七条（节选）　本市实行城市市容责任区制度。
工作措施与目标分列核对
-/
def check_f03b27fc5762_7 : Rule :=
  ⟨"本市", ["实行"], "城市市容责任区制度"⟩
theorem rule_f03b27fc5762_7 (e : Evidence) (f : String → Fact) :
    ((review check_f03b27fc5762_7 e).1 = .recorded ↔
      check_f03b27fc5762_7.verbs ≠ [] ∧ e.scope check_f03b27fc5762_7.context = .yes ∧
      e.sameSubject check_f03b27fc5762_7.subject = .yes ∧
      ∀ v ∈ check_f03b27fc5762_7.verbs, e.measure v check_f03b27fc5762_7.subject = .yes) ∧
    review check_f03b27fc5762_7 {e with outcome := f} = ((review check_f03b27fc5762_7 e).1, f check_f03b27fc5762_7.subject) :=
  ⟨recorded_iff check_f03b27fc5762_7 e, outcome_independent check_f03b27fc5762_7 e f⟩
example : tests check_f03b27fc5762_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十一条（节选）　本市实行生活垃圾分类管理责任人制度。
工作措施与目标分列核对
-/
def check_5bd3e7a2b4f3_21 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类管理责任人制度"⟩
theorem rule_5bd3e7a2b4f3_21 (e : Evidence) (f : String → Fact) :
    ((review check_5bd3e7a2b4f3_21 e).1 = .recorded ↔
      check_5bd3e7a2b4f3_21.verbs ≠ [] ∧ e.scope check_5bd3e7a2b4f3_21.context = .yes ∧
      e.sameSubject check_5bd3e7a2b4f3_21.subject = .yes ∧
      ∀ v ∈ check_5bd3e7a2b4f3_21.verbs, e.measure v check_5bd3e7a2b4f3_21.subject = .yes) ∧
    review check_5bd3e7a2b4f3_21 {e with outcome := f} = ((review check_5bd3e7a2b4f3_21 e).1, f check_5bd3e7a2b4f3_21.subject) :=
  ⟨recorded_iff check_5bd3e7a2b4f3_21 e, outcome_independent check_5bd3e7a2b4f3_21 e f⟩
example : tests check_5bd3e7a2b4f3_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第十一条（节选）　鼓励符合条件的企业申报国家级高新技术企业，对新获批的国家级高新技术企业给予奖励。
工作措施与目标分列核对
-/
def check_a3d245287a44_11 : Rule :=
  ⟨"", ["鼓励"], "符合条件的企业申报国家级高新技术企业，对新获批的国家级高新技术企业给予奖励"⟩
theorem rule_a3d245287a44_11 (e : Evidence) (f : String → Fact) :
    ((review check_a3d245287a44_11 e).1 = .recorded ↔
      check_a3d245287a44_11.verbs ≠ [] ∧ e.scope check_a3d245287a44_11.context = .yes ∧
      e.sameSubject check_a3d245287a44_11.subject = .yes ∧
      ∀ v ∈ check_a3d245287a44_11.verbs, e.measure v check_a3d245287a44_11.subject = .yes) ∧
    review check_a3d245287a44_11 {e with outcome := f} = ((review check_a3d245287a44_11 e).1, f check_a3d245287a44_11.subject) :=
  ⟨recorded_iff check_a3d245287a44_11 e, outcome_independent check_a3d245287a44_11 e f⟩
example : tests check_a3d245287a44_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
