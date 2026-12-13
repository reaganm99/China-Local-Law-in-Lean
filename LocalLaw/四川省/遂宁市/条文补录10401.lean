import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第八条（节选）　鼓励养老机构利用专业优势开展助餐、助浴、助洁、助行、助医、助急等社区居家养老服务。
工作措施与目标分列核对
-/
def check_5c7da169b3a0_8 : Rule :=
  ⟨"", ["鼓励"], "养老机构利用专业优势开展助餐、助浴、助洁、助行、助医、助急等社区居家养老服务"⟩
theorem rule_5c7da169b3a0_8 (e : Evidence) (f : String → Fact) :
    ((review check_5c7da169b3a0_8 e).1 = .recorded ↔
      check_5c7da169b3a0_8.verbs ≠ [] ∧ e.scope check_5c7da169b3a0_8.context = .yes ∧
      e.sameSubject check_5c7da169b3a0_8.subject = .yes ∧
      ∀ v ∈ check_5c7da169b3a0_8.verbs, e.measure v check_5c7da169b3a0_8.subject = .yes) ∧
    review check_5c7da169b3a0_8 {e with outcome := f} = ((review check_5c7da169b3a0_8 e).1, f check_5c7da169b3a0_8.subject) :=
  ⟨recorded_iff check_5c7da169b3a0_8 e, outcome_independent check_5c7da169b3a0_8 e f⟩
example : tests check_5c7da169b3a0_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第十八条（节选）　鼓励和引导金融机构创新金融产品和服务方式，加大对养老机构的金融支持力度。
两项措施逐项核对
-/
def check_5c7da169b3a0_18 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构创新金融产品和服务方式，加大对养老机构的金融支持力度"⟩
theorem rule_5c7da169b3a0_18 (e : Evidence) (f : String → Fact) :
    ((review check_5c7da169b3a0_18 e).1 = .recorded ↔
      check_5c7da169b3a0_18.verbs ≠ [] ∧ e.scope check_5c7da169b3a0_18.context = .yes ∧
      e.sameSubject check_5c7da169b3a0_18.subject = .yes ∧
      ∀ v ∈ check_5c7da169b3a0_18.verbs, e.measure v check_5c7da169b3a0_18.subject = .yes) ∧
    review check_5c7da169b3a0_18 {e with outcome := f} = ((review check_5c7da169b3a0_18 e).1, f check_5c7da169b3a0_18.subject) :=
  ⟨recorded_iff check_5c7da169b3a0_18 e, outcome_independent check_5c7da169b3a0_18 e f⟩
example : tests check_5c7da169b3a0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十条（节选）　市、县（市、区）人民政府组织水行政等主管部门，对水量丰沛稳定、水质良好、适宜划定保护区的水体进行论证，科学确定集中式饮用水水源，合理布局取水口。
工作措施与目标分列核对
-/
def check_8b097fe53623_10 : Rule :=
  ⟨"市、县（市、区）人民政府", ["组织"], "水行政等主管部门，对水量丰沛稳定、水质良好、适宜划定保护区的水体进行论证，科学确定集中式饮用水水源，合理布局取水口"⟩
theorem rule_8b097fe53623_10 (e : Evidence) (f : String → Fact) :
    ((review check_8b097fe53623_10 e).1 = .recorded ↔
      check_8b097fe53623_10.verbs ≠ [] ∧ e.scope check_8b097fe53623_10.context = .yes ∧
      e.sameSubject check_8b097fe53623_10.subject = .yes ∧
      ∀ v ∈ check_8b097fe53623_10.verbs, e.measure v check_8b097fe53623_10.subject = .yes) ∧
    review check_8b097fe53623_10 {e with outcome := f} = ((review check_8b097fe53623_10 e).1, f check_8b097fe53623_10.subject) :=
  ⟨recorded_iff check_8b097fe53623_10 e, outcome_independent check_8b097fe53623_10 e f⟩
example : tests check_8b097fe53623_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
