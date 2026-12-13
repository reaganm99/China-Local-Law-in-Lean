import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十二条（节选）　支持和规范新业态新领域多样化劳动用工，依法保护劳动者的合法权益，促进劳动关系和谐稳定。
两项措施逐项核对
-/
def check_3a4a2cfe2c46_12 : Rule :=
  ⟨"", ["支持", "规范"], "新业态新领域多样化劳动用工，依法保护劳动者的合法权益，促进劳动关系和谐稳定"⟩
theorem rule_3a4a2cfe2c46_12 (e : Evidence) (f : String → Fact) :
    ((review check_3a4a2cfe2c46_12 e).1 = .recorded ↔
      check_3a4a2cfe2c46_12.verbs ≠ [] ∧ e.scope check_3a4a2cfe2c46_12.context = .yes ∧
      e.sameSubject check_3a4a2cfe2c46_12.subject = .yes ∧
      ∀ v ∈ check_3a4a2cfe2c46_12.verbs, e.measure v check_3a4a2cfe2c46_12.subject = .yes) ∧
    review check_3a4a2cfe2c46_12 {e with outcome := f} = ((review check_3a4a2cfe2c46_12 e).1, f check_3a4a2cfe2c46_12.subject) :=
  ⟨recorded_iff check_3a4a2cfe2c46_12 e, outcome_independent check_3a4a2cfe2c46_12 e f⟩
example : tests check_3a4a2cfe2c46_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第六条（节选）　鼓励和支持企业、行业协会、基金等投资、建设光伏产业和项目，支持和促进高等院校、科研机构、学术团体等与光伏企业开展合作。
两项措施逐项核对
-/
def check_b70f48f99b83_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业、行业协会、基金等投资、建设光伏产业和项目，支持和促进高等院校、科研机构、学术团体等与光伏企业开展合作"⟩
theorem rule_b70f48f99b83_6 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_6 e).1 = .recorded ↔
      check_b70f48f99b83_6.verbs ≠ [] ∧ e.scope check_b70f48f99b83_6.context = .yes ∧
      e.sameSubject check_b70f48f99b83_6.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_6.verbs, e.measure v check_b70f48f99b83_6.subject = .yes) ∧
    review check_b70f48f99b83_6 {e with outcome := f} = ((review check_b70f48f99b83_6 e).1, f check_b70f48f99b83_6.subject) :=
  ⟨recorded_iff check_b70f48f99b83_6 e, outcome_independent check_b70f48f99b83_6 e f⟩
example : tests check_b70f48f99b83_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十八条（节选）　市场监督管理部门、工业和信息化部门支持光伏企业依法制定相关企业标准，鼓励高等学校、科研机构、企业、行业协会等主导、参与光伏产业国际标准、国家标准、行业标准、地方标准、团体标准的制定和修订。
工作措施与目标分列核对
-/
def check_b70f48f99b83_18 : Rule :=
  ⟨"市场监督管理部门、工业和信息化部门", ["支持"], "光伏企业依法制定相关企业标准，鼓励高等学校、科研机构、企业、行业协会等主导、参与光伏产业国际标准、国家标准、行业标准、地方标准、团体标准的制定和修订"⟩
theorem rule_b70f48f99b83_18 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_18 e).1 = .recorded ↔
      check_b70f48f99b83_18.verbs ≠ [] ∧ e.scope check_b70f48f99b83_18.context = .yes ∧
      e.sameSubject check_b70f48f99b83_18.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_18.verbs, e.measure v check_b70f48f99b83_18.subject = .yes) ∧
    review check_b70f48f99b83_18 {e with outcome := f} = ((review check_b70f48f99b83_18 e).1, f check_b70f48f99b83_18.subject) :=
  ⟨recorded_iff check_b70f48f99b83_18 e, outcome_independent check_b70f48f99b83_18 e f⟩
example : tests check_b70f48f99b83_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十六条（节选）　市、县（市、区）人民政府建立健全光伏产业财政支持机制，统筹安排资金支持光伏产业发展。
工作措施与目标分列核对
-/
def check_b70f48f99b83_26 : Rule :=
  ⟨"市、县（市、区）人民政府", ["建立"], "健全光伏产业财政支持机制，统筹安排资金支持光伏产业发展"⟩
theorem rule_b70f48f99b83_26 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_26 e).1 = .recorded ↔
      check_b70f48f99b83_26.verbs ≠ [] ∧ e.scope check_b70f48f99b83_26.context = .yes ∧
      e.sameSubject check_b70f48f99b83_26.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_26.verbs, e.measure v check_b70f48f99b83_26.subject = .yes) ∧
    review check_b70f48f99b83_26 {e with outcome := f} = ((review check_b70f48f99b83_26 e).1, f check_b70f48f99b83_26.subject) :=
  ⟨recorded_iff check_b70f48f99b83_26 e, outcome_independent check_b70f48f99b83_26 e f⟩
example : tests check_b70f48f99b83_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十八条（节选）　引导金融机构加大对先进光伏及配套产业的精准支持力度。
工作措施与目标分列核对
-/
def check_b70f48f99b83_28 : Rule :=
  ⟨"", ["引导"], "金融机构加大对先进光伏及配套产业的精准支持力度"⟩
theorem rule_b70f48f99b83_28 (e : Evidence) (f : String → Fact) :
    ((review check_b70f48f99b83_28 e).1 = .recorded ↔
      check_b70f48f99b83_28.verbs ≠ [] ∧ e.scope check_b70f48f99b83_28.context = .yes ∧
      e.sameSubject check_b70f48f99b83_28.subject = .yes ∧
      ∀ v ∈ check_b70f48f99b83_28.verbs, e.measure v check_b70f48f99b83_28.subject = .yes) ∧
    review check_b70f48f99b83_28 {e with outcome := f} = ((review check_b70f48f99b83_28 e).1, f check_b70f48f99b83_28.subject) :=
  ⟨recorded_iff check_b70f48f99b83_28 e, outcome_independent check_b70f48f99b83_28 e f⟩
example : tests check_b70f48f99b83_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
