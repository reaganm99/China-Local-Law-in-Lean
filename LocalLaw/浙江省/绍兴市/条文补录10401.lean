import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第九条（节选）　本市推进人才管理改革试验区建设，破解制约人才引进、培养、评价、使用、激励、保障等环节的体制机制障碍，创新人才服务管理体制机制。
工作措施与目标分列核对
-/
def check_cfb2d66d102a_9 : Rule :=
  ⟨"本市", ["推进"], "人才管理改革试验区建设，破解制约人才引进、培养、评价、使用、激励、保障等环节的体制机制障碍，创新人才服务管理体制机制"⟩
theorem rule_cfb2d66d102a_9 (e : Evidence) (f : String → Fact) :
    ((review check_cfb2d66d102a_9 e).1 = .recorded ↔
      check_cfb2d66d102a_9.verbs ≠ [] ∧ e.scope check_cfb2d66d102a_9.context = .yes ∧
      e.sameSubject check_cfb2d66d102a_9.subject = .yes ∧
      ∀ v ∈ check_cfb2d66d102a_9.verbs, e.measure v check_cfb2d66d102a_9.subject = .yes) ∧
    review check_cfb2d66d102a_9 {e with outcome := f} = ((review check_cfb2d66d102a_9 e).1, f check_cfb2d66d102a_9.subject) :=
  ⟨recorded_iff check_cfb2d66d102a_9 e, outcome_independent check_cfb2d66d102a_9 e f⟩
example : tests check_cfb2d66d102a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十四条（节选）　市、县（市、区）人民政府组织实施卓越工程师培养计划，加强工程硕博士联合培养，推进卓越工程师实践基地、工程师协同创新中心和现代产业学院建设。
工作措施与目标分列核对
-/
def check_cfb2d66d102a_24 : Rule :=
  ⟨"市、县（市、区）人民政府", ["组织"], "实施卓越工程师培养计划，加强工程硕博士联合培养，推进卓越工程师实践基地、工程师协同创新中心和现代产业学院建设"⟩
theorem rule_cfb2d66d102a_24 (e : Evidence) (f : String → Fact) :
    ((review check_cfb2d66d102a_24 e).1 = .recorded ↔
      check_cfb2d66d102a_24.verbs ≠ [] ∧ e.scope check_cfb2d66d102a_24.context = .yes ∧
      e.sameSubject check_cfb2d66d102a_24.subject = .yes ∧
      ∀ v ∈ check_cfb2d66d102a_24.verbs, e.measure v check_cfb2d66d102a_24.subject = .yes) ∧
    review check_cfb2d66d102a_24 {e with outcome := f} = ((review check_cfb2d66d102a_24 e).1, f check_cfb2d66d102a_24.subject) :=
  ⟨recorded_iff check_cfb2d66d102a_24 e, outcome_independent check_cfb2d66d102a_24 e f⟩
example : tests check_cfb2d66d102a_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十五条（节选）　市、县（市、区）人民政府推进产业工人队伍建设改革，实施新时代工匠培育工程，推进公共实训、企业实习基地等建设，鼓励技艺传承和技术技能创新，畅通高技能人才职业发展通道。
工作措施与目标分列核对
-/
def check_cfb2d66d102a_25 : Rule :=
  ⟨"市、县（市、区）人民政府", ["推进"], "产业工人队伍建设改革，实施新时代工匠培育工程，推进公共实训、企业实习基地等建设，鼓励技艺传承和技术技能创新，畅通高技能人才职业发展通道"⟩
theorem rule_cfb2d66d102a_25 (e : Evidence) (f : String → Fact) :
    ((review check_cfb2d66d102a_25 e).1 = .recorded ↔
      check_cfb2d66d102a_25.verbs ≠ [] ∧ e.scope check_cfb2d66d102a_25.context = .yes ∧
      e.sameSubject check_cfb2d66d102a_25.subject = .yes ∧
      ∀ v ∈ check_cfb2d66d102a_25.verbs, e.measure v check_cfb2d66d102a_25.subject = .yes) ∧
    review check_cfb2d66d102a_25 {e with outcome := f} = ((review check_cfb2d66d102a_25 e).1, f check_cfb2d66d102a_25.subject) :=
  ⟨recorded_iff check_cfb2d66d102a_25 e, outcome_independent check_cfb2d66d102a_25 e f⟩
example : tests check_cfb2d66d102a_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十六条（节选）　市、县（市、区）人民政府实施名师名医名家名教练培育工程，加强越医、越剧、书画等具有绍兴特色的教育卫生文化体育事业人才的培养。
工作措施与目标分列核对
-/
def check_cfb2d66d102a_26 : Rule :=
  ⟨"市、县（市、区）人民政府", ["实施"], "名师名医名家名教练培育工程，加强越医、越剧、书画等具有绍兴特色的教育卫生文化体育事业人才的培养"⟩
theorem rule_cfb2d66d102a_26 (e : Evidence) (f : String → Fact) :
    ((review check_cfb2d66d102a_26 e).1 = .recorded ↔
      check_cfb2d66d102a_26.verbs ≠ [] ∧ e.scope check_cfb2d66d102a_26.context = .yes ∧
      e.sameSubject check_cfb2d66d102a_26.subject = .yes ∧
      ∀ v ∈ check_cfb2d66d102a_26.verbs, e.measure v check_cfb2d66d102a_26.subject = .yes) ∧
    review check_cfb2d66d102a_26 {e with outcome := f} = ((review check_cfb2d66d102a_26 e).1, f check_cfb2d66d102a_26.subject) :=
  ⟨recorded_iff check_cfb2d66d102a_26 e, outcome_independent check_cfb2d66d102a_26 e f⟩
example : tests check_cfb2d66d102a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四十条（节选）　鼓励、支持金融机构创新金融产品，加强对人才创新创业的信贷支持、企业上市支持和保险保障服务等。
两项措施逐项核对
-/
def check_cfb2d66d102a_40 : Rule :=
  ⟨"", ["鼓励", "支持"], "金融机构创新金融产品，加强对人才创新创业的信贷支持、企业上市支持和保险保障服务等"⟩
theorem rule_cfb2d66d102a_40 (e : Evidence) (f : String → Fact) :
    ((review check_cfb2d66d102a_40 e).1 = .recorded ↔
      check_cfb2d66d102a_40.verbs ≠ [] ∧ e.scope check_cfb2d66d102a_40.context = .yes ∧
      e.sameSubject check_cfb2d66d102a_40.subject = .yes ∧
      ∀ v ∈ check_cfb2d66d102a_40.verbs, e.measure v check_cfb2d66d102a_40.subject = .yes) ∧
    review check_cfb2d66d102a_40 {e with outcome := f} = ((review check_cfb2d66d102a_40 e).1, f check_cfb2d66d102a_40.subject) :=
  ⟨recorded_iff check_cfb2d66d102a_40 e, outcome_independent check_cfb2d66d102a_40 e f⟩
example : tests check_cfb2d66d102a_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十二条（节选）　支持建设半导体和集成电路的优质项目和产业集聚区，全链条推进技术攻关、成果应用。
工作措施与目标分列核对
-/
def check_aeebc9a1b2d1_22 : Rule :=
  ⟨"", ["支持"], "建设半导体和集成电路的优质项目和产业集聚区，全链条推进技术攻关、成果应用"⟩
theorem rule_aeebc9a1b2d1_22 (e : Evidence) (f : String → Fact) :
    ((review check_aeebc9a1b2d1_22 e).1 = .recorded ↔
      check_aeebc9a1b2d1_22.verbs ≠ [] ∧ e.scope check_aeebc9a1b2d1_22.context = .yes ∧
      e.sameSubject check_aeebc9a1b2d1_22.subject = .yes ∧
      ∀ v ∈ check_aeebc9a1b2d1_22.verbs, e.measure v check_aeebc9a1b2d1_22.subject = .yes) ∧
    review check_aeebc9a1b2d1_22 {e with outcome := f} = ((review check_aeebc9a1b2d1_22 e).1, f check_aeebc9a1b2d1_22.subject) :=
  ⟨recorded_iff check_aeebc9a1b2d1_22 e, outcome_independent check_aeebc9a1b2d1_22 e f⟩
example : tests check_aeebc9a1b2d1_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第二十七条（节选）　鼓励金融机构开发适合绍兴老字号特点的金融产品，鼓励符合条件的社会资本发起设立绍兴老字号发展基金。
工作措施与目标分列核对
-/
def check_bb72ebc40a63_27 : Rule :=
  ⟨"", ["鼓励"], "金融机构开发适合绍兴老字号特点的金融产品，鼓励符合条件的社会资本发起设立绍兴老字号发展基金"⟩
theorem rule_bb72ebc40a63_27 (e : Evidence) (f : String → Fact) :
    ((review check_bb72ebc40a63_27 e).1 = .recorded ↔
      check_bb72ebc40a63_27.verbs ≠ [] ∧ e.scope check_bb72ebc40a63_27.context = .yes ∧
      e.sameSubject check_bb72ebc40a63_27.subject = .yes ∧
      ∀ v ∈ check_bb72ebc40a63_27.verbs, e.measure v check_bb72ebc40a63_27.subject = .yes) ∧
    review check_bb72ebc40a63_27 {e with outcome := f} = ((review check_bb72ebc40a63_27 e).1, f check_bb72ebc40a63_27.subject) :=
  ⟨recorded_iff check_bb72ebc40a63_27 e, outcome_independent check_bb72ebc40a63_27 e f⟩
example : tests check_bb72ebc40a63_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
