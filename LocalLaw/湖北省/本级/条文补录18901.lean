import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十九条（节选）　各级人民代表大会常务委员会通过听取和审议本级人民政府履行出资人职责的情况和国有资产监督管理情况的专项工作报告，组织对本条例实施情况的执法检查，依法行使监督职权。
专门事项的工作原则与地方行动
-/
def check_1607f82761db_39 : Rule :=
  ⟨"各级人民代表大会常务委员会通过听取和审议本级人民政府", ["履行"], "出资人职责的情况和国有资产监督管理情况的专项工作报告，组织对本条例实施情况的执法检查，依法行使监督职权"⟩
theorem rule_1607f82761db_39 (e : Evidence) (f : String → Fact) :
    ((review check_1607f82761db_39 e).1 = .recorded ↔
      check_1607f82761db_39.verbs ≠ [] ∧ e.scope check_1607f82761db_39.context = .yes ∧
      e.sameSubject check_1607f82761db_39.subject = .yes ∧
      ∀ v ∈ check_1607f82761db_39.verbs, e.measure v check_1607f82761db_39.subject = .yes) ∧
    review check_1607f82761db_39 {e with outcome := f} = ((review check_1607f82761db_39 e).1, f check_1607f82761db_39.subject) :=
  ⟨recorded_iff check_1607f82761db_39 e, outcome_independent check_1607f82761db_39 e f⟩
example : tests check_1607f82761db_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第二十四条（节选）　职工董事、职工监事代表职工参与企业决策和监督，维护职工合法权益。
专门事项的工作原则与地方行动
-/
def check_b9e68fa0a43b_24 : Rule :=
  ⟨"职工董事、职工监事代表职工", ["参与"], "企业决策和监督，维护职工合法权益"⟩
theorem rule_b9e68fa0a43b_24 (e : Evidence) (f : String → Fact) :
    ((review check_b9e68fa0a43b_24 e).1 = .recorded ↔
      check_b9e68fa0a43b_24.verbs ≠ [] ∧ e.scope check_b9e68fa0a43b_24.context = .yes ∧
      e.sameSubject check_b9e68fa0a43b_24.subject = .yes ∧
      ∀ v ∈ check_b9e68fa0a43b_24.verbs, e.measure v check_b9e68fa0a43b_24.subject = .yes) ∧
    review check_b9e68fa0a43b_24 {e with outcome := f} = ((review check_b9e68fa0a43b_24 e).1, f check_b9e68fa0a43b_24.subject) :=
  ⟨recorded_iff check_b9e68fa0a43b_24 e, outcome_independent check_b9e68fa0a43b_24 e f⟩
example : tests check_b9e68fa0a43b_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第四条（节选）　村民委员会在县级人民政府及交通主管部门、乡（镇）人民政府指导帮助下，做好本村村道建设和日常养护的组织实施工作。
专门事项的工作原则与地方行动
-/
def check_d1ff492bedb4_4 : Rule :=
  ⟨"村民委员会在县级人民政府及交通主管部门、乡（镇）人民政府", ["指导"], "帮助下，做好本村村道建设和日常养护的组织实施工作"⟩
theorem rule_d1ff492bedb4_4 (e : Evidence) (f : String → Fact) :
    ((review check_d1ff492bedb4_4 e).1 = .recorded ↔
      check_d1ff492bedb4_4.verbs ≠ [] ∧ e.scope check_d1ff492bedb4_4.context = .yes ∧
      e.sameSubject check_d1ff492bedb4_4.subject = .yes ∧
      ∀ v ∈ check_d1ff492bedb4_4.verbs, e.measure v check_d1ff492bedb4_4.subject = .yes) ∧
    review check_d1ff492bedb4_4 {e with outcome := f} = ((review check_d1ff492bedb4_4 e).1, f check_d1ff492bedb4_4.subject) :=
  ⟨recorded_iff check_d1ff492bedb4_4 e, outcome_independent check_d1ff492bedb4_4 e f⟩
example : tests check_d1ff492bedb4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三条（节选）　无线电管理工作贯彻科学管理、保护资源、保障安全、促进发展的方针。
专门事项的工作原则与地方行动
-/
def check_f4f7a9a06d81_3 : Rule :=
  ⟨"无线电管理工作", ["贯彻"], "科学管理、保护资源、保障安全、促进发展的方针"⟩
theorem rule_f4f7a9a06d81_3 (e : Evidence) (f : String → Fact) :
    ((review check_f4f7a9a06d81_3 e).1 = .recorded ↔
      check_f4f7a9a06d81_3.verbs ≠ [] ∧ e.scope check_f4f7a9a06d81_3.context = .yes ∧
      e.sameSubject check_f4f7a9a06d81_3.subject = .yes ∧
      ∀ v ∈ check_f4f7a9a06d81_3.verbs, e.measure v check_f4f7a9a06d81_3.subject = .yes) ∧
    review check_f4f7a9a06d81_3 {e with outcome := f} = ((review check_f4f7a9a06d81_3 e).1, f check_f4f7a9a06d81_3.subject) :=
  ⟨recorded_iff check_f4f7a9a06d81_3 e, outcome_independent check_f4f7a9a06d81_3 e f⟩
example : tests check_f4f7a9a06d81_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第三条（节选）　气象灾害防御工作坚持政府主导、部门联动、社会参与、科学防御的原则。
专门事项的工作原则与地方行动
-/
def check_8d472559ef07_3 : Rule :=
  ⟨"气象灾害防御工作", ["坚持"], "政府主导、部门联动、社会参与、科学防御的原则"⟩
theorem rule_8d472559ef07_3 (e : Evidence) (f : String → Fact) :
    ((review check_8d472559ef07_3 e).1 = .recorded ↔
      check_8d472559ef07_3.verbs ≠ [] ∧ e.scope check_8d472559ef07_3.context = .yes ∧
      e.sameSubject check_8d472559ef07_3.subject = .yes ∧
      ∀ v ∈ check_8d472559ef07_3.verbs, e.measure v check_8d472559ef07_3.subject = .yes) ∧
    review check_8d472559ef07_3 {e with outcome := f} = ((review check_8d472559ef07_3 e).1, f check_8d472559ef07_3.subject) :=
  ⟨recorded_iff check_8d472559ef07_3 e, outcome_independent check_8d472559ef07_3 e f⟩
example : tests check_8d472559ef07_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第三条（节选）　绿色建筑发展坚持以人为本、低碳发展，政府推动、市场主导，因地制宜、统筹兼顾，科技引领、创新驱动的原则。
专门事项的工作原则与地方行动
-/
def check_eae75f59858a_3 : Rule :=
  ⟨"绿色建筑发展", ["坚持"], "以人为本、低碳发展，政府推动、市场主导，因地制宜、统筹兼顾，科技引领、创新驱动的原则"⟩
theorem rule_eae75f59858a_3 (e : Evidence) (f : String → Fact) :
    ((review check_eae75f59858a_3 e).1 = .recorded ↔
      check_eae75f59858a_3.verbs ≠ [] ∧ e.scope check_eae75f59858a_3.context = .yes ∧
      e.sameSubject check_eae75f59858a_3.subject = .yes ∧
      ∀ v ∈ check_eae75f59858a_3.verbs, e.measure v check_eae75f59858a_3.subject = .yes) ∧
    review check_eae75f59858a_3 {e with outcome := f} = ((review check_eae75f59858a_3 e).1, f check_eae75f59858a_3.subject) :=
  ⟨recorded_iff check_eae75f59858a_3 e, outcome_independent check_eae75f59858a_3 e f⟩
example : tests check_eae75f59858a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第九条（节选）　行政执法接受有关国家机关和社会的监督。
专门事项的工作原则与地方行动
-/
def check_5c25e84629db_9 : Rule :=
  ⟨"行政执法", ["接受"], "有关国家机关和社会的监督"⟩
theorem rule_5c25e84629db_9 (e : Evidence) (f : String → Fact) :
    ((review check_5c25e84629db_9 e).1 = .recorded ↔
      check_5c25e84629db_9.verbs ≠ [] ∧ e.scope check_5c25e84629db_9.context = .yes ∧
      e.sameSubject check_5c25e84629db_9.subject = .yes ∧
      ∀ v ∈ check_5c25e84629db_9.verbs, e.measure v check_5c25e84629db_9.subject = .yes) ∧
    review check_5c25e84629db_9 {e with outcome := f} = ((review check_5c25e84629db_9 e).1, f check_5c25e84629db_9.subject) :=
  ⟨recorded_iff check_5c25e84629db_9 e, outcome_independent check_5c25e84629db_9 e f⟩
example : tests check_5c25e84629db_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十三条（节选）　禁止小餐饮服务提供者经营裱花类糕点、生食类水产品、自制生鲜乳饮品以及国家和省规定禁止经营的其他食品。
专门事项的工作原则与地方行动
-/
def check_73230c315ebb_43 : Rule :=
  ⟨"禁止小餐饮服务", ["提供"], "者经营裱花类糕点、生食类水产品、自制生鲜乳饮品以及国家和省规定禁止经营的其他食品"⟩
theorem rule_73230c315ebb_43 (e : Evidence) (f : String → Fact) :
    ((review check_73230c315ebb_43 e).1 = .recorded ↔
      check_73230c315ebb_43.verbs ≠ [] ∧ e.scope check_73230c315ebb_43.context = .yes ∧
      e.sameSubject check_73230c315ebb_43.subject = .yes ∧
      ∀ v ∈ check_73230c315ebb_43.verbs, e.measure v check_73230c315ebb_43.subject = .yes) ∧
    review check_73230c315ebb_43 {e with outcome := f} = ((review check_73230c315ebb_43 e).1, f check_73230c315ebb_43.subject) :=
  ⟨recorded_iff check_73230c315ebb_43 e, outcome_independent check_73230c315ebb_43 e f⟩
example : tests check_73230c315ebb_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
