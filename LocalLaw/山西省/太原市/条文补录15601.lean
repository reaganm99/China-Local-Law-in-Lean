import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十一条（节选）　培育繁荣、活跃、有序的文化市场。
地方行动与政策成效分开记录
-/
def check_d51a232df57c_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "繁荣、活跃、有序的文化市场"⟩
theorem rule_d51a232df57c_11 (e : Evidence) (f : String → Fact) :
    ((review check_d51a232df57c_11 e).1 = .recorded ↔
      check_d51a232df57c_11.verbs ≠ [] ∧ e.scope check_d51a232df57c_11.context = .yes ∧
      e.sameSubject check_d51a232df57c_11.subject = .yes ∧
      ∀ v ∈ check_d51a232df57c_11.verbs, e.measure v check_d51a232df57c_11.subject = .yes) ∧
    review check_d51a232df57c_11 {e with outcome := f} = ((review check_d51a232df57c_11 e).1, f check_d51a232df57c_11.subject) :=
  ⟨recorded_iff check_d51a232df57c_11 e, outcome_independent check_d51a232df57c_11 e f⟩
example : tests check_d51a232df57c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第三十五条（节选）　培育文化消费市场，引导、鼓励公众文化消费，提倡健康文明的文化消费方式。
地方行动与政策成效分开记录
-/
def check_d51a232df57c_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "文化消费市场，引导、鼓励公众文化消费，提倡健康文明的文化消费方式"⟩
theorem rule_d51a232df57c_35 (e : Evidence) (f : String → Fact) :
    ((review check_d51a232df57c_35 e).1 = .recorded ↔
      check_d51a232df57c_35.verbs ≠ [] ∧ e.scope check_d51a232df57c_35.context = .yes ∧
      e.sameSubject check_d51a232df57c_35.subject = .yes ∧
      ∀ v ∈ check_d51a232df57c_35.verbs, e.measure v check_d51a232df57c_35.subject = .yes) ∧
    review check_d51a232df57c_35 {e with outcome := f} = ((review check_d51a232df57c_35 e).1, f check_d51a232df57c_35.subject) :=
  ⟨recorded_iff check_d51a232df57c_35 e, outcome_independent check_d51a232df57c_35 e f⟩
example : tests check_d51a232df57c_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第三十六条（节选）　公安机关设立犬只留检机构，收留流浪犬只、养犬人送交的犬只、依法留置或者没收的犬只。
地方行动与政策成效分开记录
-/
def check_8d9d6755b5dc_36 : Rule :=
  ⟨"公安机关", ["设立"], "犬只留检机构，收留流浪犬只、养犬人送交的犬只、依法留置或者没收的犬只"⟩
theorem rule_8d9d6755b5dc_36 (e : Evidence) (f : String → Fact) :
    ((review check_8d9d6755b5dc_36 e).1 = .recorded ↔
      check_8d9d6755b5dc_36.verbs ≠ [] ∧ e.scope check_8d9d6755b5dc_36.context = .yes ∧
      e.sameSubject check_8d9d6755b5dc_36.subject = .yes ∧
      ∀ v ∈ check_8d9d6755b5dc_36.verbs, e.measure v check_8d9d6755b5dc_36.subject = .yes) ∧
    review check_8d9d6755b5dc_36 {e with outcome := f} = ((review check_8d9d6755b5dc_36 e).1, f check_8d9d6755b5dc_36.subject) :=
  ⟨recorded_iff check_8d9d6755b5dc_36 e, outcome_independent check_8d9d6755b5dc_36 e f⟩
example : tests check_8d9d6755b5dc_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第四十条（节选）　加强对具有历史价值的商业老字号、老物件、老技艺、老剧目等的保护利用，打造太原经典传统文化品牌，结合历史文化街区等合理布局非物质文化遗产传承空间，为其提供生存、传播和发展的条件；
地方行动与政策成效分开记录
-/
def check_0484d56bea63_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对具有历史价值的商业老字号、老物件、老技艺、老剧目等的保护利用，打造太原经典传统文化品牌，结合历史文化街区等合理布局非物质文化遗产传承空间，为其提供生存、传播和发展的条件"⟩
theorem rule_0484d56bea63_40 (e : Evidence) (f : String → Fact) :
    ((review check_0484d56bea63_40 e).1 = .recorded ↔
      check_0484d56bea63_40.verbs ≠ [] ∧ e.scope check_0484d56bea63_40.context = .yes ∧
      e.sameSubject check_0484d56bea63_40.subject = .yes ∧
      ∀ v ∈ check_0484d56bea63_40.verbs, e.measure v check_0484d56bea63_40.subject = .yes) ∧
    review check_0484d56bea63_40 {e with outcome := f} = ((review check_0484d56bea63_40 e).1, f check_0484d56bea63_40.subject) :=
  ⟨recorded_iff check_0484d56bea63_40 e, outcome_independent check_0484d56bea63_40 e f⟩
example : tests check_0484d56bea63_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第十五条（节选）　鼓励国家工作人员、现役军人、医务人员和高等院校学生带头献血。
地方行动与政策成效分开记录
-/
def check_0d1e46b165a9_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "国家工作人员、现役军人、医务人员和高等院校学生带头献血"⟩
theorem rule_0d1e46b165a9_15 (e : Evidence) (f : String → Fact) :
    ((review check_0d1e46b165a9_15 e).1 = .recorded ↔
      check_0d1e46b165a9_15.verbs ≠ [] ∧ e.scope check_0d1e46b165a9_15.context = .yes ∧
      e.sameSubject check_0d1e46b165a9_15.subject = .yes ∧
      ∀ v ∈ check_0d1e46b165a9_15.verbs, e.measure v check_0d1e46b165a9_15.subject = .yes) ∧
    review check_0d1e46b165a9_15 {e with outcome := f} = ((review check_0d1e46b165a9_15 e).1, f check_0d1e46b165a9_15.subject) :=
  ⟨recorded_iff check_0d1e46b165a9_15 e, outcome_independent check_0d1e46b165a9_15 e f⟩
example : tests check_0d1e46b165a9_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第八条（节选）　逐步建立以绿色GDP为主要内容的国民经济核算体系。
地方行动与政策成效分开记录
-/
def check_85861e3d6f3a_8 : Rule :=
  ⟨"逐步", ["建立"], "以绿色GDP为主要内容的国民经济核算体系"⟩
theorem rule_85861e3d6f3a_8 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_8 e).1 = .recorded ↔
      check_85861e3d6f3a_8.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_8.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_8.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_8.verbs, e.measure v check_85861e3d6f3a_8.subject = .yes) ∧
    review check_85861e3d6f3a_8 {e with outcome := f} = ((review check_85861e3d6f3a_8 e).1, f check_85861e3d6f3a_8.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_8 e, outcome_independent check_85861e3d6f3a_8 e f⟩
example : tests check_85861e3d6f3a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十一条（节选）　实行绿色市场准入制度。
地方行动与政策成效分开记录
-/
def check_85861e3d6f3a_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "绿色市场准入制度"⟩
theorem rule_85861e3d6f3a_31 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_31 e).1 = .recorded ↔
      check_85861e3d6f3a_31.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_31.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_31.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_31.verbs, e.measure v check_85861e3d6f3a_31.subject = .yes) ∧
    review check_85861e3d6f3a_31 {e with outcome := f} = ((review check_85861e3d6f3a_31 e).1, f check_85861e3d6f3a_31.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_31 e, outcome_independent check_85861e3d6f3a_31 e f⟩
example : tests check_85861e3d6f3a_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十三条（节选）　建立能够反映污染治理成本的排污收费机制。
地方行动与政策成效分开记录
-/
def check_85861e3d6f3a_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "能够反映污染治理成本的排污收费机制"⟩
theorem rule_85861e3d6f3a_33 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_33 e).1 = .recorded ↔
      check_85861e3d6f3a_33.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_33.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_33.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_33.verbs, e.measure v check_85861e3d6f3a_33.subject = .yes) ∧
    review check_85861e3d6f3a_33 {e with outcome := f} = ((review check_85861e3d6f3a_33 e).1, f check_85861e3d6f3a_33.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_33 e, outcome_independent check_85861e3d6f3a_33 e f⟩
example : tests check_85861e3d6f3a_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十四条（节选）　实行食品生产、加工、流通、消费全过程的安全检测和监督管理制度，推行科学的、有益于健康和环境保护的食品消费模式。
地方行动与政策成效分开记录
-/
def check_85861e3d6f3a_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "食品生产、加工、流通、消费全过程的安全检测和监督管理制度，推行科学的、有益于健康和环境保护的食品消费模式"⟩
theorem rule_85861e3d6f3a_34 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_34 e).1 = .recorded ↔
      check_85861e3d6f3a_34.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_34.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_34.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_34.verbs, e.measure v check_85861e3d6f3a_34.subject = .yes) ∧
    review check_85861e3d6f3a_34 {e with outcome := f} = ((review check_85861e3d6f3a_34 e).1, f check_85861e3d6f3a_34.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_34 e, outcome_independent check_85861e3d6f3a_34 e f⟩
example : tests check_85861e3d6f3a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十九条（节选）　市、县（市、区）人民政府设立生态文明奖，对国家机关、事业单位完成绿色转型年度考核目标的给予奖励。
地方行动与政策成效分开记录
-/
def check_85861e3d6f3a_49 : Rule :=
  ⟨"市、县（市、区）人民政府", ["设立"], "生态文明奖，对国家机关、事业单位完成绿色转型年度考核目标的给予奖励"⟩
theorem rule_85861e3d6f3a_49 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_49 e).1 = .recorded ↔
      check_85861e3d6f3a_49.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_49.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_49.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_49.verbs, e.measure v check_85861e3d6f3a_49.subject = .yes) ∧
    review check_85861e3d6f3a_49 {e with outcome := f} = ((review check_85861e3d6f3a_49 e).1, f check_85861e3d6f3a_49.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_49 e, outcome_independent check_85861e3d6f3a_49 e f⟩
example : tests check_85861e3d6f3a_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五十条（节选）　实行“绿色十佳”年度单位、人物评选制度。
地方行动与政策成效分开记录
-/
def check_85861e3d6f3a_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "“绿色十佳”年度单位、人物评选制度"⟩
theorem rule_85861e3d6f3a_50 (e : Evidence) (f : String → Fact) :
    ((review check_85861e3d6f3a_50 e).1 = .recorded ↔
      check_85861e3d6f3a_50.verbs ≠ [] ∧ e.scope check_85861e3d6f3a_50.context = .yes ∧
      e.sameSubject check_85861e3d6f3a_50.subject = .yes ∧
      ∀ v ∈ check_85861e3d6f3a_50.verbs, e.measure v check_85861e3d6f3a_50.subject = .yes) ∧
    review check_85861e3d6f3a_50 {e with outcome := f} = ((review check_85861e3d6f3a_50 e).1, f check_85861e3d6f3a_50.subject) :=
  ⟨recorded_iff check_85861e3d6f3a_50 e, outcome_independent check_85861e3d6f3a_50 e f⟩
example : tests check_85861e3d6f3a_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
