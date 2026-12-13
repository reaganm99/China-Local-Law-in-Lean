import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第十三条（节选）　鼓励运用物联网、区块链、大数据等数字技术赋能赣南脐橙产业发展，支持专业合作社、产业协会等赣南脐橙社会化服务组织建设，推动建立全产业链社会化服务体系。
工作措施与目标分列核对
-/
def check_b5b0f644db03_13 : Rule :=
  ⟨"", ["鼓励"], "运用物联网、区块链、大数据等数字技术赋能赣南脐橙产业发展，支持专业合作社、产业协会等赣南脐橙社会化服务组织建设，推动建立全产业链社会化服务体系"⟩
theorem rule_b5b0f644db03_13 (e : Evidence) (f : String → Fact) :
    ((review check_b5b0f644db03_13 e).1 = .recorded ↔
      check_b5b0f644db03_13.verbs ≠ [] ∧ e.scope check_b5b0f644db03_13.context = .yes ∧
      e.sameSubject check_b5b0f644db03_13.subject = .yes ∧
      ∀ v ∈ check_b5b0f644db03_13.verbs, e.measure v check_b5b0f644db03_13.subject = .yes) ∧
    review check_b5b0f644db03_13 {e with outcome := f} = ((review check_b5b0f644db03_13 e).1, f check_b5b0f644db03_13.subject) :=
  ⟨recorded_iff check_b5b0f644db03_13 e, outcome_independent check_b5b0f644db03_13 e f⟩
example : tests check_b5b0f644db03_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十九条（节选）　市、县（市、区）人民政府实施科技创新型企业入库培育，支持高成长型科技企业进行股份制改造，完善企业上市扶持政策，鼓励企业境内外上市、新三板挂牌、股权交易中心挂牌和并购、重组等。
工作措施与目标分列核对
-/
def check_ebc53005dcdc_29 : Rule :=
  ⟨"市、县（市、区）人民政府", ["实施"], "科技创新型企业入库培育，支持高成长型科技企业进行股份制改造，完善企业上市扶持政策，鼓励企业境内外上市、新三板挂牌、股权交易中心挂牌和并购、重组等"⟩
theorem rule_ebc53005dcdc_29 (e : Evidence) (f : String → Fact) :
    ((review check_ebc53005dcdc_29 e).1 = .recorded ↔
      check_ebc53005dcdc_29.verbs ≠ [] ∧ e.scope check_ebc53005dcdc_29.context = .yes ∧
      e.sameSubject check_ebc53005dcdc_29.subject = .yes ∧
      ∀ v ∈ check_ebc53005dcdc_29.verbs, e.measure v check_ebc53005dcdc_29.subject = .yes) ∧
    review check_ebc53005dcdc_29 {e with outcome := f} = ((review check_ebc53005dcdc_29 e).1, f check_ebc53005dcdc_29.subject) :=
  ⟨recorded_iff check_ebc53005dcdc_29 e, outcome_independent check_ebc53005dcdc_29 e f⟩
example : tests check_ebc53005dcdc_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_b2672f70f034_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_b2672f70f034_4 (e : Evidence) (f : String → Fact) :
    ((review check_b2672f70f034_4 e).1 = .recorded ↔
      check_b2672f70f034_4.verbs ≠ [] ∧ e.scope check_b2672f70f034_4.context = .yes ∧
      e.sameSubject check_b2672f70f034_4.subject = .yes ∧
      ∀ v ∈ check_b2672f70f034_4.verbs, e.measure v check_b2672f70f034_4.subject = .yes) ∧
    review check_b2672f70f034_4 {e with outcome := f} = ((review check_b2672f70f034_4 e).1, f check_b2672f70f034_4.subject) :=
  ⟨recorded_iff check_b2672f70f034_4 e, outcome_independent check_b2672f70f034_4 e f⟩
example : tests check_b2672f70f034_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
