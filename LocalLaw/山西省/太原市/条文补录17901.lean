import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三条（节选）　本市体育发展坚持以人民为中心，培育和践行社会主义核心价值观，以全民健身为基础，普及与提高相结合，提升竞技体育水平，发展体育产业，促进体育事业全面发展。
制度和政策行动的记录与成效分核
-/
def check_c7284fbcbe79_3 : Rule :=
  ⟨"本市体育发展", ["坚持"], "以人民为中心，培育和践行社会主义核心价值观，以全民健身为基础，普及与提高相结合，提升竞技体育水平，发展体育产业，促进体育事业全面发展"⟩
theorem rule_c7284fbcbe79_3 (e : Evidence) (f : String → Fact) :
    ((review check_c7284fbcbe79_3 e).1 = .recorded ↔
      check_c7284fbcbe79_3.verbs ≠ [] ∧ e.scope check_c7284fbcbe79_3.context = .yes ∧
      e.sameSubject check_c7284fbcbe79_3.subject = .yes ∧
      ∀ v ∈ check_c7284fbcbe79_3.verbs, e.measure v check_c7284fbcbe79_3.subject = .yes) ∧
    review check_c7284fbcbe79_3 {e with outcome := f} = ((review check_c7284fbcbe79_3 e).1, f check_c7284fbcbe79_3.subject) :=
  ⟨recorded_iff check_c7284fbcbe79_3 e, outcome_independent check_c7284fbcbe79_3 e f⟩
example : tests check_c7284fbcbe79_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第七条（节选）　市设立文化产业专家咨询委员会，对文化产业的相关政策和重点项目等进行咨询研究，为政府决策提供参考。
制度和政策行动的记录与成效分核
-/
def check_d51a232df57c_7 : Rule :=
  ⟨"市", ["设立"], "文化产业专家咨询委员会，对文化产业的相关政策和重点项目等进行咨询研究，为政府决策提供参考"⟩
theorem rule_d51a232df57c_7 (e : Evidence) (f : String → Fact) :
    ((review check_d51a232df57c_7 e).1 = .recorded ↔
      check_d51a232df57c_7.verbs ≠ [] ∧ e.scope check_d51a232df57c_7.context = .yes ∧
      e.sameSubject check_d51a232df57c_7.subject = .yes ∧
      ∀ v ∈ check_d51a232df57c_7.verbs, e.measure v check_d51a232df57c_7.subject = .yes) ∧
    review check_d51a232df57c_7 {e with outcome := f} = ((review check_d51a232df57c_7 e).1, f check_d51a232df57c_7.subject) :=
  ⟨recorded_iff check_d51a232df57c_7 e, outcome_independent check_d51a232df57c_7 e f⟩
example : tests check_d51a232df57c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第七条（节选）　学校要依照《中华人民共和国国旗法》，坚持升降国旗制度。
制度和政策行动的记录与成效分核
-/
def check_4a7065597de8_7 : Rule :=
  ⟨"学校要依照《中华人民共和国国旗法》，", ["坚持"], "升降国旗制度"⟩
theorem rule_4a7065597de8_7 (e : Evidence) (f : String → Fact) :
    ((review check_4a7065597de8_7 e).1 = .recorded ↔
      check_4a7065597de8_7.verbs ≠ [] ∧ e.scope check_4a7065597de8_7.context = .yes ∧
      e.sameSubject check_4a7065597de8_7.subject = .yes ∧
      ∀ v ∈ check_4a7065597de8_7.verbs, e.measure v check_4a7065597de8_7.subject = .yes) ∧
    review check_4a7065597de8_7 {e with outcome := f} = ((review check_4a7065597de8_7 e).1, f check_4a7065597de8_7.subject) :=
  ⟨recorded_iff check_4a7065597de8_7 e, outcome_independent check_4a7065597de8_7 e f⟩
example : tests check_4a7065597de8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第三条（节选）　养犬管理实行政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_8d9d6755b5dc_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_8d9d6755b5dc_3 (e : Evidence) (f : String → Fact) :
    ((review check_8d9d6755b5dc_3 e).1 = .recorded ↔
      check_8d9d6755b5dc_3.verbs ≠ [] ∧ e.scope check_8d9d6755b5dc_3.context = .yes ∧
      e.sameSubject check_8d9d6755b5dc_3.subject = .yes ∧
      ∀ v ∈ check_8d9d6755b5dc_3.verbs, e.measure v check_8d9d6755b5dc_3.subject = .yes) ∧
    review check_8d9d6755b5dc_3 {e with outcome := f} = ((review check_8d9d6755b5dc_3 e).1, f check_8d9d6755b5dc_3.subject) :=
  ⟨recorded_iff check_8d9d6755b5dc_3 e, outcome_independent check_8d9d6755b5dc_3 e f⟩
example : tests check_8d9d6755b5dc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第四条（节选）　养老机构的发展坚持政府主导、社会参与、市场运作、保障基本、统筹兼顾的原则。
制度和政策行动的记录与成效分核
-/
def check_b05487710c02_4 : Rule :=
  ⟨"养老机构的发展", ["坚持"], "政府主导、社会参与、市场运作、保障基本、统筹兼顾的原则"⟩
theorem rule_b05487710c02_4 (e : Evidence) (f : String → Fact) :
    ((review check_b05487710c02_4 e).1 = .recorded ↔
      check_b05487710c02_4.verbs ≠ [] ∧ e.scope check_b05487710c02_4.context = .yes ∧
      e.sameSubject check_b05487710c02_4.subject = .yes ∧
      ∀ v ∈ check_b05487710c02_4.verbs, e.measure v check_b05487710c02_4.subject = .yes) ∧
    review check_b05487710c02_4 {e with outcome := f} = ((review check_b05487710c02_4 e).1, f check_b05487710c02_4.subject) :=
  ⟨recorded_iff check_b05487710c02_4 e, outcome_independent check_b05487710c02_4 e f⟩
example : tests check_b05487710c02_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
原文节选
第五条（节选）　街道工作委员会议定事项，实行民主集中制原则。
制度和政策行动的记录与成效分核
-/
def check_88cca4dc22a5_5 : Rule :=
  ⟨"街道工作委员会议定事项，", ["实行"], "民主集中制原则"⟩
theorem rule_88cca4dc22a5_5 (e : Evidence) (f : String → Fact) :
    ((review check_88cca4dc22a5_5 e).1 = .recorded ↔
      check_88cca4dc22a5_5.verbs ≠ [] ∧ e.scope check_88cca4dc22a5_5.context = .yes ∧
      e.sameSubject check_88cca4dc22a5_5.subject = .yes ∧
      ∀ v ∈ check_88cca4dc22a5_5.verbs, e.measure v check_88cca4dc22a5_5.subject = .yes) ∧
    review check_88cca4dc22a5_5 {e with outcome := f} = ((review check_88cca4dc22a5_5 e).1, f check_88cca4dc22a5_5.subject) :=
  ⟨recorded_iff check_88cca4dc22a5_5 e, outcome_independent check_88cca4dc22a5_5 e f⟩
example : tests check_88cca4dc22a5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第三条（节选）　大气污染防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_a835eea91058_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_a835eea91058_3 (e : Evidence) (f : String → Fact) :
    ((review check_a835eea91058_3 e).1 = .recorded ↔
      check_a835eea91058_3.verbs ≠ [] ∧ e.scope check_a835eea91058_3.context = .yes ∧
      e.sameSubject check_a835eea91058_3.subject = .yes ∧
      ∀ v ∈ check_a835eea91058_3.verbs, e.measure v check_a835eea91058_3.subject = .yes) ∧
    review check_a835eea91058_3 {e with outcome := f} = ((review check_a835eea91058_3 e).1, f check_a835eea91058_3.subject) :=
  ⟨recorded_iff check_a835eea91058_3 e, outcome_independent check_a835eea91058_3 e f⟩
example : tests check_a835eea91058_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二十一条（节选）　在晋阳古城遗址保护区内，鼓励从事有利于遗址保护的绿化、种植和旅游事业，提倡和支持在遗址保护区内开发展示遗址格局和风貌、宣传晋阳历史文化等内容的项目。
制度和政策行动的记录与成效分核
-/
def check_b305528cc6c1_21 : Rule :=
  ⟨"在晋阳古城遗址保护区内，", ["鼓励"], "从事有利于遗址保护的绿化、种植和旅游事业，提倡和支持在遗址保护区内开发展示遗址格局和风貌、宣传晋阳历史文化等内容的项目"⟩
theorem rule_b305528cc6c1_21 (e : Evidence) (f : String → Fact) :
    ((review check_b305528cc6c1_21 e).1 = .recorded ↔
      check_b305528cc6c1_21.verbs ≠ [] ∧ e.scope check_b305528cc6c1_21.context = .yes ∧
      e.sameSubject check_b305528cc6c1_21.subject = .yes ∧
      ∀ v ∈ check_b305528cc6c1_21.verbs, e.measure v check_b305528cc6c1_21.subject = .yes) ∧
    review check_b305528cc6c1_21 {e with outcome := f} = ((review check_b305528cc6c1_21 e).1, f check_b305528cc6c1_21.subject) :=
  ⟨recorded_iff check_b305528cc6c1_21 e, outcome_independent check_b305528cc6c1_21 e f⟩
example : tests check_b305528cc6c1_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十二条（节选）　健全残疾儿童康复救助制度，为残疾儿童提供残疾筛查诊断、康复训练、手术、辅助器具适配、支持性康复等方面的服务。
制度和政策行动的记录与成效分核
-/
def check_5adcd3d18e69_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "残疾儿童康复救助制度，为残疾儿童提供残疾筛查诊断、康复训练、手术、辅助器具适配、支持性康复等方面的服务"⟩
theorem rule_5adcd3d18e69_12 (e : Evidence) (f : String → Fact) :
    ((review check_5adcd3d18e69_12 e).1 = .recorded ↔
      check_5adcd3d18e69_12.verbs ≠ [] ∧ e.scope check_5adcd3d18e69_12.context = .yes ∧
      e.sameSubject check_5adcd3d18e69_12.subject = .yes ∧
      ∀ v ∈ check_5adcd3d18e69_12.verbs, e.measure v check_5adcd3d18e69_12.subject = .yes) ∧
    review check_5adcd3d18e69_12 {e with outcome := f} = ((review check_5adcd3d18e69_12 e).1, f check_5adcd3d18e69_12.subject) :=
  ⟨recorded_iff check_5adcd3d18e69_12 e, outcome_independent check_5adcd3d18e69_12 e f⟩
example : tests check_5adcd3d18e69_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十二条（节选）　尸体火化后，提倡不留骨灰。
制度和政策行动的记录与成效分核
-/
def check_da2ff37411b1_12 : Rule :=
  ⟨"尸体火化后，", ["提倡"], "不留骨灰"⟩
theorem rule_da2ff37411b1_12 (e : Evidence) (f : String → Fact) :
    ((review check_da2ff37411b1_12 e).1 = .recorded ↔
      check_da2ff37411b1_12.verbs ≠ [] ∧ e.scope check_da2ff37411b1_12.context = .yes ∧
      e.sameSubject check_da2ff37411b1_12.subject = .yes ∧
      ∀ v ∈ check_da2ff37411b1_12.verbs, e.measure v check_da2ff37411b1_12.subject = .yes) ∧
    review check_da2ff37411b1_12 {e with outcome := f} = ((review check_da2ff37411b1_12 e).1, f check_da2ff37411b1_12.subject) :=
  ⟨recorded_iff check_da2ff37411b1_12 e, outcome_independent check_da2ff37411b1_12 e f⟩
example : tests check_da2ff37411b1_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第四条（节选）　献血工作实行政府主导、多方协同、社会参与、公民自愿的原则。
制度和政策行动的记录与成效分核
-/
def check_0d1e46b165a9_4 : Rule :=
  ⟨"献血工作", ["实行"], "政府主导、多方协同、社会参与、公民自愿的原则"⟩
theorem rule_0d1e46b165a9_4 (e : Evidence) (f : String → Fact) :
    ((review check_0d1e46b165a9_4 e).1 = .recorded ↔
      check_0d1e46b165a9_4.verbs ≠ [] ∧ e.scope check_0d1e46b165a9_4.context = .yes ∧
      e.sameSubject check_0d1e46b165a9_4.subject = .yes ∧
      ∀ v ∈ check_0d1e46b165a9_4.verbs, e.measure v check_0d1e46b165a9_4.subject = .yes) ∧
    review check_0d1e46b165a9_4 {e with outcome := f} = ((review check_0d1e46b165a9_4 e).1, f check_0d1e46b165a9_4.subject) :=
  ⟨recorded_iff check_0d1e46b165a9_4 e, outcome_independent check_0d1e46b165a9_4 e f⟩
example : tests check_0d1e46b165a9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第三条（节选）　终身教育工作坚持政府主导、社会参与、统筹协调、资源共享的原则。
制度和政策行动的记录与成效分核
-/
def check_13ee6d05dd8e_3 : Rule :=
  ⟨"终身教育工作", ["坚持"], "政府主导、社会参与、统筹协调、资源共享的原则"⟩
theorem rule_13ee6d05dd8e_3 (e : Evidence) (f : String → Fact) :
    ((review check_13ee6d05dd8e_3 e).1 = .recorded ↔
      check_13ee6d05dd8e_3.verbs ≠ [] ∧ e.scope check_13ee6d05dd8e_3.context = .yes ∧
      e.sameSubject check_13ee6d05dd8e_3.subject = .yes ∧
      ∀ v ∈ check_13ee6d05dd8e_3.verbs, e.measure v check_13ee6d05dd8e_3.subject = .yes) ∧
    review check_13ee6d05dd8e_3 {e with outcome := f} = ((review check_13ee6d05dd8e_3 e).1, f check_13ee6d05dd8e_3.subject) :=
  ⟨recorded_iff check_13ee6d05dd8e_3 e, outcome_independent check_13ee6d05dd8e_3 e f⟩
example : tests check_13ee6d05dd8e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十一条（节选）　建立健全联合执法机制，完善环境监察制度，加强现场执法检查。
制度和政策行动的记录与成效分核
-/
def check_85861e3d6f3a_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "联合执法机制，完善环境监察制度，加强现场执法检查"⟩
theorem rule_85861e3d6f3a_41 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_41 e).1 = .recorded ↔
      check_85861e3d6f3a_41.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_41.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_41.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_41.verbs, e.measure v check_85861e3d6f3a_41.subject = .yes) ∧
    review check_85861e3d6f3a_41 {e with outcome := f} = ((review check_85861e3d6f3a_41 e).1, f check_85861e3d6f3a_41.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_41 e, outcome_independent check_85861e3d6f3a_41 e f⟩
example : tests check_85861e3d6f3a_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十九条（节选）　全社会对老年人实行优待和扶助。
制度和政策行动的记录与成效分核
-/
def check_8a3ff8ccc4bd_29 : Rule :=
  ⟨"全社会对老年人", ["实行"], "优待和扶助"⟩
theorem rule_8a3ff8ccc4bd_29 (e : Evidence) (f : String → Fact) :
    ((review check_8a3ff8ccc4bd_29 e).1 = .recorded ↔
      check_8a3ff8ccc4bd_29.verbs ≠ [] ∧ e.scope check_8a3ff8ccc4bd_29.context = .yes ∧
      e.sameSubject check_8a3ff8ccc4bd_29.subject = .yes ∧
      ∀ v ∈ check_8a3ff8ccc4bd_29.verbs, e.measure v check_8a3ff8ccc4bd_29.subject = .yes) ∧
    review check_8a3ff8ccc4bd_29 {e with outcome := f} = ((review check_8a3ff8ccc4bd_29 e).1, f check_8a3ff8ccc4bd_29.subject) :=
  ⟨recorded_iff check_8a3ff8ccc4bd_29 e, outcome_independent check_8a3ff8ccc4bd_29 e f⟩
example : tests check_8a3ff8ccc4bd_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第三十五条（节选）　对艾滋病病人死后遗留的孤儿在义务教育阶段实行免费就学。
制度和政策行动的记录与成效分核
-/
def check_dad72953b103_35 : Rule :=
  ⟨"对艾滋病病人死后遗留的孤儿在义务教育阶段", ["实行"], "免费就学"⟩
theorem rule_dad72953b103_35 (e : Evidence) (f : String → Fact) :
    ((review check_dad72953b103_35 e).1 = .recorded ↔
      check_dad72953b103_35.verbs ≠ [] ∧ e.scope check_dad72953b103_35.context = .yes ∧
      e.sameSubject check_dad72953b103_35.subject = .yes ∧
      ∀ v ∈ check_dad72953b103_35.verbs, e.measure v check_dad72953b103_35.subject = .yes) ∧
    review check_dad72953b103_35 {e with outcome := f} = ((review check_dad72953b103_35 e).1, f check_dad72953b103_35.subject) :=
  ⟨recorded_iff check_dad72953b103_35 e, outcome_independent check_dad72953b103_35 e f⟩
example : tests check_dad72953b103_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
