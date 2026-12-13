import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十七条（节选）　本市建立行政执法和刑事司法衔接机制，制定和完善案件移送标准和程序，建立行政执法机关、公安机关、检察机关、审判机关信息共享、案情通报、案件移送制度。
制度和政策行动的记录与成效分核
-/
def check_d6ee9170b8fc_47 : Rule :=
  ⟨"本市", ["建立"], "行政执法和刑事司法衔接机制，制定和完善案件移送标准和程序，建立行政执法机关、公安机关、检察机关、审判机关信息共享、案情通报、案件移送制度"⟩
theorem rule_d6ee9170b8fc_47 (e : Evidence) (f : String → Fact) :
    ((review check_d6ee9170b8fc_47 e).1 = .recorded ↔
      check_d6ee9170b8fc_47.verbs ≠ [] ∧ e.scope check_d6ee9170b8fc_47.context = .yes ∧
      e.sameSubject check_d6ee9170b8fc_47.subject = .yes ∧
      ∀ v ∈ check_d6ee9170b8fc_47.verbs, e.measure v check_d6ee9170b8fc_47.subject = .yes) ∧
    review check_d6ee9170b8fc_47 {e with outcome := f} = ((review check_d6ee9170b8fc_47 e).1, f check_d6ee9170b8fc_47.subject) :=
  ⟨recorded_iff check_d6ee9170b8fc_47 e, outcome_independent check_d6ee9170b8fc_47 e f⟩
example : tests check_d6ee9170b8fc_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第二十二条（节选）　全市公共图书馆实行统一标志，并纳入路标、路牌、公共交通等城市标志系统。
制度和政策行动的记录与成效分核
-/
def check_c0555304d246_22 : Rule :=
  ⟨"全市公共图书馆", ["实行"], "统一标志，并纳入路标、路牌、公共交通等城市标志系统"⟩
theorem rule_c0555304d246_22 (e : Evidence) (f : String → Fact) :
    ((review check_c0555304d246_22 e).1 = .recorded ↔
      check_c0555304d246_22.verbs ≠ [] ∧ e.scope check_c0555304d246_22.context = .yes ∧
      e.sameSubject check_c0555304d246_22.subject = .yes ∧
      ∀ v ∈ check_c0555304d246_22.verbs, e.measure v check_c0555304d246_22.subject = .yes) ∧
    review check_c0555304d246_22 {e with outcome := f} = ((review check_c0555304d246_22 e).1, f check_c0555304d246_22.subject) :=
  ⟨recorded_iff check_c0555304d246_22 e, outcome_independent check_c0555304d246_22 e f⟩
example : tests check_c0555304d246_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第四条（节选）　本市公园事业的发展坚持政府主导、统一规划、规范服务、公众参与、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_7f49e8eb3eca_4 : Rule :=
  ⟨"本市公园事业的发展", ["坚持"], "政府主导、统一规划、规范服务、公众参与、社会监督的原则"⟩
theorem rule_7f49e8eb3eca_4 (e : Evidence) (f : String → Fact) :
    ((review check_7f49e8eb3eca_4 e).1 = .recorded ↔
      check_7f49e8eb3eca_4.verbs ≠ [] ∧ e.scope check_7f49e8eb3eca_4.context = .yes ∧
      e.sameSubject check_7f49e8eb3eca_4.subject = .yes ∧
      ∀ v ∈ check_7f49e8eb3eca_4.verbs, e.measure v check_7f49e8eb3eca_4.subject = .yes) ∧
    review check_7f49e8eb3eca_4 {e with outcome := f} = ((review check_7f49e8eb3eca_4 e).1, f check_7f49e8eb3eca_4.subject) :=
  ⟨recorded_iff check_7f49e8eb3eca_4 e, outcome_independent check_7f49e8eb3eca_4 e f⟩
example : tests check_7f49e8eb3eca_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三条（节选）　本市市容环境卫生工作实行统一领导、分级管理、公众参与、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_96bfb17d468d_3 : Rule :=
  ⟨"本市市容环境卫生工作", ["实行"], "统一领导、分级管理、公众参与、社会监督的原则"⟩
theorem rule_96bfb17d468d_3 (e : Evidence) (f : String → Fact) :
    ((review check_96bfb17d468d_3 e).1 = .recorded ↔
      check_96bfb17d468d_3.verbs ≠ [] ∧ e.scope check_96bfb17d468d_3.context = .yes ∧
      e.sameSubject check_96bfb17d468d_3.subject = .yes ∧
      ∀ v ∈ check_96bfb17d468d_3.verbs, e.measure v check_96bfb17d468d_3.subject = .yes) ∧
    review check_96bfb17d468d_3 {e with outcome := f} = ((review check_96bfb17d468d_3 e).1, f check_96bfb17d468d_3.subject) :=
  ⟨recorded_iff check_96bfb17d468d_3 e, outcome_independent check_96bfb17d468d_3 e f⟩
example : tests check_96bfb17d468d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第七条（节选）　预防职务犯罪工作实行国家机关和有关单位各司其职，各负其责，相互配合，公民和社会各界共同参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_d5f65e098446_7 : Rule :=
  ⟨"预防职务犯罪工作", ["实行"], "国家机关和有关单位各司其职，各负其责，相互配合，公民和社会各界共同参与的工作机制"⟩
theorem rule_d5f65e098446_7 (e : Evidence) (f : String → Fact) :
    ((review check_d5f65e098446_7 e).1 = .recorded ↔
      check_d5f65e098446_7.verbs ≠ [] ∧ e.scope check_d5f65e098446_7.context = .yes ∧
      e.sameSubject check_d5f65e098446_7.subject = .yes ∧
      ∀ v ∈ check_d5f65e098446_7.verbs, e.measure v check_d5f65e098446_7.subject = .yes) ∧
    review check_d5f65e098446_7 {e with outcome := f} = ((review check_d5f65e098446_7 e).1, f check_d5f65e098446_7.subject) :=
  ⟨recorded_iff check_d5f65e098446_7 e, outcome_independent check_d5f65e098446_7 e f⟩
example : tests check_d5f65e098446_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第四十五条（节选）　村民委员会、居民委员会和村集体经济组织等基层组织，参照本条例开展预防职务犯罪工作。
制度和政策行动的记录与成效分核
-/
def check_d5f65e098446_45 : Rule :=
  ⟨"村民委员会、居民委员会和村集体经济组织等基层组织，参照本条例", ["开展"], "预防职务犯罪工作"⟩
theorem rule_d5f65e098446_45 (e : Evidence) (f : String → Fact) :
    ((review check_d5f65e098446_45 e).1 = .recorded ↔
      check_d5f65e098446_45.verbs ≠ [] ∧ e.scope check_d5f65e098446_45.context = .yes ∧
      e.sameSubject check_d5f65e098446_45.subject = .yes ∧
      ∀ v ∈ check_d5f65e098446_45.verbs, e.measure v check_d5f65e098446_45.subject = .yes) ∧
    review check_d5f65e098446_45 {e with outcome := f} = ((review check_d5f65e098446_45 e).1, f check_d5f65e098446_45.subject) :=
  ⟨recorded_iff check_d5f65e098446_45 e, outcome_independent check_d5f65e098446_45 e f⟩
example : tests check_d5f65e098446_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
