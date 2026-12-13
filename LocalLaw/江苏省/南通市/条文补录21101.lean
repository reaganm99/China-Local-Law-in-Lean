import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第六条（节选）　发挥用人单位在人才引进、培养和使用中的主导作用，全面落实国有企业、高等院校、科研院所等企事业单位和社会组织的用人自主权。
地方治理明确措施的记录
-/
def check_dc288d5eb02b_6 : Rule :=
  ⟨"发挥用人单位在人才引进、培养和使用中的主导作用，全面", ["落实"], "国有企业、高等院校、科研院所等企事业单位和社会组织的用人自主权"⟩
theorem rule_dc288d5eb02b_6 (e : Evidence) (f : String → Fact) :
    ((review check_dc288d5eb02b_6 e).1 = .recorded ↔
      check_dc288d5eb02b_6.verbs ≠ [] ∧ e.scope check_dc288d5eb02b_6.context = .yes ∧
      e.sameSubject check_dc288d5eb02b_6.subject = .yes ∧
      ∀ v ∈ check_dc288d5eb02b_6.verbs, e.measure v check_dc288d5eb02b_6.subject = .yes) ∧
    review check_dc288d5eb02b_6 {e with outcome := f} = ((review check_dc288d5eb02b_6 e).1, f check_dc288d5eb02b_6.subject) :=
  ⟨recorded_iff check_dc288d5eb02b_6 e, outcome_independent check_dc288d5eb02b_6 e f⟩
example : tests check_dc288d5eb02b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第七条（节选）　积极参与长三角区域营商环境建设，以融入苏南、接轨上海为重点，在产业创新协同、交通互联、园区共建、港口联动等方面深化区域合作，推进政务服务标准统一、资质互认、跨域通办，促进市场要素自由流动，强化执法协作。
地方治理明确措施的记录
-/
def check_2def7840c361_7 : Rule :=
  ⟨"积极参与长三角区域营商环境建设，以融入苏南、接轨上海为重点，在产业创新协同、交通互联、园区共建、港口联动等方面深化区域合作，", ["推进"], "政务服务标准统一、资质互认、跨域通办"⟩
theorem rule_2def7840c361_7 (e : Evidence) (f : String → Fact) :
    ((review check_2def7840c361_7 e).1 = .recorded ↔
      check_2def7840c361_7.verbs ≠ [] ∧ e.scope check_2def7840c361_7.context = .yes ∧
      e.sameSubject check_2def7840c361_7.subject = .yes ∧
      ∀ v ∈ check_2def7840c361_7.verbs, e.measure v check_2def7840c361_7.subject = .yes) ∧
    review check_2def7840c361_7 {e with outcome := f} = ((review check_2def7840c361_7 e).1, f check_2def7840c361_7.subject) :=
  ⟨recorded_iff check_2def7840c361_7 e, outcome_independent check_2def7840c361_7 e f⟩
example : tests check_2def7840c361_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十条（节选）　树立南通服务品牌，建设服务标准化试点示范项目，引导提供服务的组织建立全过程质量管控机制，完善服务质量承诺、社会满意度第三方评价、服务质量认证等制度。
地方治理明确措施的记录
-/
def check_e331550be6ae_20 : Rule :=
  ⟨"树立南通服务品牌，建设服务标准化试点示范项目，引导提供服务的组织建立全过程质量管控机制，", ["完善"], "服务质量承诺、社会满意度第三方评价、服务质量认证等制度"⟩
theorem rule_e331550be6ae_20 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_20 e).1 = .recorded ↔
      check_e331550be6ae_20.verbs ≠ [] ∧ e.scope check_e331550be6ae_20.context = .yes ∧
      e.sameSubject check_e331550be6ae_20.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_20.verbs, e.measure v check_e331550be6ae_20.subject = .yes) ∧
    review check_e331550be6ae_20 {e with outcome := f} = ((review check_e331550be6ae_20 e).1, f check_e331550be6ae_20.subject) :=
  ⟨recorded_iff check_e331550be6ae_20 e, outcome_independent check_e331550be6ae_20 e f⟩
example : tests check_e331550be6ae_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
