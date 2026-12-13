import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十九条（节选）　加强企业品牌培育，支持引进国内外知名企业品牌，强化产品宣传推介，提高辽源冰雪装备制造产业的知名度。
地方行动与政策成效分开记录
-/
def check_da4e42fac18c_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "企业品牌培育，支持引进国内外知名企业品牌，强化产品宣传推介，提高辽源冰雪装备制造产业的知名度"⟩
theorem rule_da4e42fac18c_29 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_29 e).1 = .recorded ↔
      check_da4e42fac18c_29.verbs ≠ [] ∧ e.scope check_da4e42fac18c_29.context = .yes ∧
      e.sameSubject check_da4e42fac18c_29.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_29.verbs, e.measure v check_da4e42fac18c_29.subject = .yes) ∧
    review check_da4e42fac18c_29 {e with outcome := f} = ((review check_da4e42fac18c_29 e).1, f check_da4e42fac18c_29.subject) :=
  ⟨recorded_iff check_da4e42fac18c_29 e, outcome_independent check_da4e42fac18c_29 e f⟩
example : tests check_da4e42fac18c_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十二条（节选）　推广具有民族特色和关东民俗文化特色的餐饮服务，打造特色美食餐饮品牌，促进餐饮文化与民俗文化新体验互动，提升餐饮附加值。
地方行动与政策成效分开记录
-/
def check_da4e42fac18c_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "具有民族特色和关东民俗文化特色的餐饮服务，打造特色美食餐饮品牌，促进餐饮文化与民俗文化新体验互动，提升餐饮附加值"⟩
theorem rule_da4e42fac18c_32 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_32 e).1 = .recorded ↔
      check_da4e42fac18c_32.verbs ≠ [] ∧ e.scope check_da4e42fac18c_32.context = .yes ∧
      e.sameSubject check_da4e42fac18c_32.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_32.verbs, e.measure v check_da4e42fac18c_32.subject = .yes) ∧
    review check_da4e42fac18c_32 {e with outcome := f} = ((review check_da4e42fac18c_32 e).1, f check_da4e42fac18c_32.subject) :=
  ⟨recorded_iff check_da4e42fac18c_32 e, outcome_independent check_da4e42fac18c_32 e f⟩
example : tests check_da4e42fac18c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四十六条（节选）　完善冰雪市场监管联动机制，加强食品药品安全和价格监管，依法维护市场秩序和经营者、消费者合法权益。
地方行动与政策成效分开记录
-/
def check_da4e42fac18c_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "冰雪市场监管联动机制，加强食品药品安全和价格监管，依法维护市场秩序和经营者、消费者合法权益"⟩
theorem rule_da4e42fac18c_46 (e : Evidence) (f : String → Fact) :
    ((review check_da4e42fac18c_46 e).1 = .recorded ↔
      check_da4e42fac18c_46.verbs ≠ [] ∧ e.scope check_da4e42fac18c_46.context = .yes ∧
      e.sameSubject check_da4e42fac18c_46.subject = .yes ∧
      ∀ v ∈ check_da4e42fac18c_46.verbs, e.measure v check_da4e42fac18c_46.subject = .yes) ∧
    review check_da4e42fac18c_46 {e with outcome := f} = ((review check_da4e42fac18c_46 e).1, f check_da4e42fac18c_46.subject) :=
  ⟨recorded_iff check_da4e42fac18c_46 e, outcome_independent check_da4e42fac18c_46 e f⟩
example : tests check_da4e42fac18c_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第十三条（节选）　建立社区社会组织综合服务平台，培育和建立为社区提供服务的各类社会组织，完善专业社会组织参与社区治理和社区服务的工作体系。
地方行动与政策成效分开记录
-/
def check_81363e7a7b78_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "社区社会组织综合服务平台，培育和建立为社区提供服务的各类社会组织，完善专业社会组织参与社区治理和社区服务的工作体系"⟩
theorem rule_81363e7a7b78_13 (e : Evidence) (f : String → Fact) :
    ((review check_81363e7a7b78_13 e).1 = .recorded ↔
      check_81363e7a7b78_13.verbs ≠ [] ∧ e.scope check_81363e7a7b78_13.context = .yes ∧
      e.sameSubject check_81363e7a7b78_13.subject = .yes ∧
      ∀ v ∈ check_81363e7a7b78_13.verbs, e.measure v check_81363e7a7b78_13.subject = .yes) ∧
    review check_81363e7a7b78_13 {e with outcome := f} = ((review check_81363e7a7b78_13 e).1, f check_81363e7a7b78_13.subject) :=
  ⟨recorded_iff check_81363e7a7b78_13 e, outcome_independent check_81363e7a7b78_13 e f⟩
example : tests check_81363e7a7b78_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第二十二条（节选）　完善居（村）民委员会纠纷调处机制，发挥人民调解员、基层法律工作者、仲裁员等专业人员在物业纠纷、家庭纠纷、邻里纠纷等领域调解和多元化解纠纷的重要作用。
地方行动与政策成效分开记录
-/
def check_81363e7a7b78_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "居（村）民委员会纠纷调处机制，发挥人民调解员、基层法律工作者、仲裁员等专业人员在物业纠纷、家庭纠纷、邻里纠纷等领域调解和多元化解纠纷的重要作用"⟩
theorem rule_81363e7a7b78_22 (e : Evidence) (f : String → Fact) :
    ((review check_81363e7a7b78_22 e).1 = .recorded ↔
      check_81363e7a7b78_22.verbs ≠ [] ∧ e.scope check_81363e7a7b78_22.context = .yes ∧
      e.sameSubject check_81363e7a7b78_22.subject = .yes ∧
      ∀ v ∈ check_81363e7a7b78_22.verbs, e.measure v check_81363e7a7b78_22.subject = .yes) ∧
    review check_81363e7a7b78_22 {e with outcome := f} = ((review check_81363e7a7b78_22 e).1, f check_81363e7a7b78_22.subject) :=
  ⟨recorded_iff check_81363e7a7b78_22 e, outcome_independent check_81363e7a7b78_22 e f⟩
example : tests check_81363e7a7b78_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第四条（节选）　市、县（区）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
地方行动与政策成效分开记录
-/
def check_4bd7faafca9d_4 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会", ["统筹"], "推进本行政区域内的文明行为促进工作"⟩
theorem rule_4bd7faafca9d_4 (e : Evidence) (f : String → Fact) :
    ((review check_4bd7faafca9d_4 e).1 = .recorded ↔
      check_4bd7faafca9d_4.verbs ≠ [] ∧ e.scope check_4bd7faafca9d_4.context = .yes ∧
      e.sameSubject check_4bd7faafca9d_4.subject = .yes ∧
      ∀ v ∈ check_4bd7faafca9d_4.verbs, e.measure v check_4bd7faafca9d_4.subject = .yes) ∧
    review check_4bd7faafca9d_4 {e with outcome := f} = ((review check_4bd7faafca9d_4 e).1, f check_4bd7faafca9d_4.subject) :=
  ⟨recorded_iff check_4bd7faafca9d_4 e, outcome_independent check_4bd7faafca9d_4 e f⟩
example : tests check_4bd7faafca9d_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
