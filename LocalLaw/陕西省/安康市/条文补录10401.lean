import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第三十三条（节选）　市、县（市、区）教育行政主管部门建立中小学劳动教育教学指导委员会，聘任劳动教育教学指导专家，指导学校、劳动教育实践基地开设中小学劳动教育课程，为中小学劳动教育师资培训、劳动教育实践基地评审认定等提供咨询服务。
工作措施与目标分列核对
-/
def check_5861900f2674_33 : Rule :=
  ⟨"市、县（市、区）教育行政主管部门", ["建立"], "中小学劳动教育教学指导委员会，聘任劳动教育教学指导专家，指导学校、劳动教育实践基地开设中小学劳动教育课程，为中小学劳动教育师资培训、劳动教育实践基地评审认定等提供咨询服务"⟩
theorem rule_5861900f2674_33 (e : Evidence) (f : String → Fact) :
    ((review check_5861900f2674_33 e).1 = .recorded ↔
      check_5861900f2674_33.verbs ≠ [] ∧ e.scope check_5861900f2674_33.context = .yes ∧
      e.sameSubject check_5861900f2674_33.subject = .yes ∧
      ∀ v ∈ check_5861900f2674_33.verbs, e.measure v check_5861900f2674_33.subject = .yes) ∧
    review check_5861900f2674_33 {e with outcome := f} = ((review check_5861900f2674_33 e).1, f check_5861900f2674_33.subject) :=
  ⟨recorded_iff check_5861900f2674_33 e, outcome_independent check_5861900f2674_33 e f⟩
example : tests check_5861900f2674_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第八条（节选）　鼓励将倡导勤俭节约、反对餐饮浪费纳入居民公约、村规民约，推进婚丧嫁娶移风易俗、理性餐饮。
工作措施与目标分列核对
-/
def check_c455d5cc0af8_8 : Rule :=
  ⟨"", ["鼓励"], "将倡导勤俭节约、反对餐饮浪费纳入居民公约、村规民约，推进婚丧嫁娶移风易俗、理性餐饮"⟩
theorem rule_c455d5cc0af8_8 (e : Evidence) (f : String → Fact) :
    ((review check_c455d5cc0af8_8 e).1 = .recorded ↔
      check_c455d5cc0af8_8.verbs ≠ [] ∧ e.scope check_c455d5cc0af8_8.context = .yes ∧
      e.sameSubject check_c455d5cc0af8_8.subject = .yes ∧
      ∀ v ∈ check_c455d5cc0af8_8.verbs, e.measure v check_c455d5cc0af8_8.subject = .yes) ∧
    review check_c455d5cc0af8_8 {e with outcome := f} = ((review check_c455d5cc0af8_8 e).1, f check_c455d5cc0af8_8.subject) :=
  ⟨recorded_iff check_c455d5cc0af8_8 e, outcome_independent check_c455d5cc0af8_8 e f⟩
example : tests check_c455d5cc0af8_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三十条（节选）　支持以健康养老为主业和具有康养业务板块的国有企业在服务标准、设施运营、人员培养等方面发挥引领作用，提升国有经济对养老服务体系的支持能力。
工作措施与目标分列核对
-/
def check_7b9186209e1a_30 : Rule :=
  ⟨"", ["支持"], "以健康养老为主业和具有康养业务板块的国有企业在服务标准、设施运营、人员培养等方面发挥引领作用，提升国有经济对养老服务体系的支持能力"⟩
theorem rule_7b9186209e1a_30 (e : Evidence) (f : String → Fact) :
    ((review check_7b9186209e1a_30 e).1 = .recorded ↔
      check_7b9186209e1a_30.verbs ≠ [] ∧ e.scope check_7b9186209e1a_30.context = .yes ∧
      e.sameSubject check_7b9186209e1a_30.subject = .yes ∧
      ∀ v ∈ check_7b9186209e1a_30.verbs, e.measure v check_7b9186209e1a_30.subject = .yes) ∧
    review check_7b9186209e1a_30 {e with outcome := f} = ((review check_7b9186209e1a_30 e).1, f check_7b9186209e1a_30.subject) :=
  ⟨recorded_iff check_7b9186209e1a_30 e, outcome_independent check_7b9186209e1a_30 e f⟩
example : tests check_7b9186209e1a_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十二条（节选）　市、县（市、区）人民政府依法制定相关政策措施，支持传统产业转型升级和绿色产业发展，培育壮大重点绿色产业链和产业集群。
工作措施与目标分列核对
-/
def check_5d7e0c0b3893_32 : Rule :=
  ⟨"市、县（市、区）人民政府依法", ["制定"], "相关政策措施，支持传统产业转型升级和绿色产业发展，培育壮大重点绿色产业链和产业集群"⟩
theorem rule_5d7e0c0b3893_32 (e : Evidence) (f : String → Fact) :
    ((review check_5d7e0c0b3893_32 e).1 = .recorded ↔
      check_5d7e0c0b3893_32.verbs ≠ [] ∧ e.scope check_5d7e0c0b3893_32.context = .yes ∧
      e.sameSubject check_5d7e0c0b3893_32.subject = .yes ∧
      ∀ v ∈ check_5d7e0c0b3893_32.verbs, e.measure v check_5d7e0c0b3893_32.subject = .yes) ∧
    review check_5d7e0c0b3893_32 {e with outcome := f} = ((review check_5d7e0c0b3893_32 e).1, f check_5d7e0c0b3893_32.subject) :=
  ⟨recorded_iff check_5d7e0c0b3893_32 e, outcome_independent check_5d7e0c0b3893_32 e f⟩
example : tests check_5d7e0c0b3893_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十七条（节选）　市、县（市、区）人民政府鼓励和支持在保护生态环境的前提下，依托河湖等水生态资源，依法开发亲水旅游项目和产品。
两项措施逐项核对
-/
def check_4bfbf97d6eb8_17 : Rule :=
  ⟨"市、县（市、区）人民政府", ["鼓励", "支持"], "在保护生态环境的前提下，依托河湖等水生态资源，依法开发亲水旅游项目和产品"⟩
theorem rule_4bfbf97d6eb8_17 (e : Evidence) (f : String → Fact) :
    ((review check_4bfbf97d6eb8_17 e).1 = .recorded ↔
      check_4bfbf97d6eb8_17.verbs ≠ [] ∧ e.scope check_4bfbf97d6eb8_17.context = .yes ∧
      e.sameSubject check_4bfbf97d6eb8_17.subject = .yes ∧
      ∀ v ∈ check_4bfbf97d6eb8_17.verbs, e.measure v check_4bfbf97d6eb8_17.subject = .yes) ∧
    review check_4bfbf97d6eb8_17 {e with outcome := f} = ((review check_4bfbf97d6eb8_17 e).1, f check_4bfbf97d6eb8_17.subject) :=
  ⟨recorded_iff check_4bfbf97d6eb8_17 e, outcome_independent check_4bfbf97d6eb8_17 e f⟩
example : tests check_4bfbf97d6eb8_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十五条（节选）　鼓励高等学校、科研院所及其他组织和个人的硒资源保护与利用科技成果落地转化，并享受相关优惠政策。
工作措施与目标分列核对
-/
def check_cb192b0190a6_15 : Rule :=
  ⟨"", ["鼓励"], "高等学校、科研院所及其他组织和个人的硒资源保护与利用科技成果落地转化，并享受相关优惠政策"⟩
theorem rule_cb192b0190a6_15 (e : Evidence) (f : String → Fact) :
    ((review check_cb192b0190a6_15 e).1 = .recorded ↔
      check_cb192b0190a6_15.verbs ≠ [] ∧ e.scope check_cb192b0190a6_15.context = .yes ∧
      e.sameSubject check_cb192b0190a6_15.subject = .yes ∧
      ∀ v ∈ check_cb192b0190a6_15.verbs, e.measure v check_cb192b0190a6_15.subject = .yes) ∧
    review check_cb192b0190a6_15 {e with outcome := f} = ((review check_cb192b0190a6_15 e).1, f check_cb192b0190a6_15.subject) :=
  ⟨recorded_iff check_cb192b0190a6_15 e, outcome_independent check_cb192b0190a6_15 e f⟩
example : tests check_cb192b0190a6_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十七条（节选）　市、县（市、区）人民政府制定硒资源保护与利用人才发展规划，建立人才引进激励机制。
工作措施与目标分列核对
-/
def check_cb192b0190a6_17 : Rule :=
  ⟨"市、县（市、区）人民政府", ["制定"], "硒资源保护与利用人才发展规划，建立人才引进激励机制"⟩
theorem rule_cb192b0190a6_17 (e : Evidence) (f : String → Fact) :
    ((review check_cb192b0190a6_17 e).1 = .recorded ↔
      check_cb192b0190a6_17.verbs ≠ [] ∧ e.scope check_cb192b0190a6_17.context = .yes ∧
      e.sameSubject check_cb192b0190a6_17.subject = .yes ∧
      ∀ v ∈ check_cb192b0190a6_17.verbs, e.measure v check_cb192b0190a6_17.subject = .yes) ∧
    review check_cb192b0190a6_17 {e with outcome := f} = ((review check_cb192b0190a6_17 e).1, f check_cb192b0190a6_17.subject) :=
  ⟨recorded_iff check_cb192b0190a6_17 e, outcome_independent check_cb192b0190a6_17 e f⟩
example : tests check_cb192b0190a6_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十三条（节选）　市、县（市、区）人民政府支持企业、行业协会等组织设立硒产品品牌推广机构，培育安康硒产品品牌，促进安康硒产业品牌化经营。
工作措施与目标分列核对
-/
def check_cb192b0190a6_23 : Rule :=
  ⟨"市、县（市、区）人民政府", ["支持"], "企业、行业协会等组织设立硒产品品牌推广机构，培育安康硒产品品牌，促进安康硒产业品牌化经营"⟩
theorem rule_cb192b0190a6_23 (e : Evidence) (f : String → Fact) :
    ((review check_cb192b0190a6_23 e).1 = .recorded ↔
      check_cb192b0190a6_23.verbs ≠ [] ∧ e.scope check_cb192b0190a6_23.context = .yes ∧
      e.sameSubject check_cb192b0190a6_23.subject = .yes ∧
      ∀ v ∈ check_cb192b0190a6_23.verbs, e.measure v check_cb192b0190a6_23.subject = .yes) ∧
    review check_cb192b0190a6_23 {e with outcome := f} = ((review check_cb192b0190a6_23 e).1, f check_cb192b0190a6_23.subject) :=
  ⟨recorded_iff check_cb192b0190a6_23 e, outcome_independent check_cb192b0190a6_23 e f⟩
example : tests check_cb192b0190a6_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
