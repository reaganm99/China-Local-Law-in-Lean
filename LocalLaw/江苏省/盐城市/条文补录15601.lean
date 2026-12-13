import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十四条（节选）　鼓励公用企事业单位为经营主体提供全程代办服务。
地方行动与政策成效分开记录
-/
def check_6933ba02e798_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公用企事业单位为经营主体提供全程代办服务"⟩
theorem rule_6933ba02e798_34 (e : Evidence) (f : String → Fact) :
    ((review check_6933ba02e798_34 e).1 = .recorded ↔
      check_6933ba02e798_34.verbs ≠ [] ∧ e.scope check_6933ba02e798_34.context = .yes ∧
      e.sameSubject check_6933ba02e798_34.subject = .yes ∧
      ∀ v ∈ check_6933ba02e798_34.verbs, e.measure v check_6933ba02e798_34.subject = .yes) ∧
    review check_6933ba02e798_34 {e with outcome := f} = ((review check_6933ba02e798_34 e).1, f check_6933ba02e798_34.subject) :=
  ⟨recorded_iff check_6933ba02e798_34 e, outcome_independent check_6933ba02e798_34 e f⟩
example : tests check_6933ba02e798_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第二十三条（节选）　鼓励其他生产经营单位投保安全生产责任保险。
地方行动与政策成效分开记录
-/
def check_0919c8706069_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "其他生产经营单位投保安全生产责任保险"⟩
theorem rule_0919c8706069_23 (e : Evidence) (f : String → Fact) :
    ((review check_0919c8706069_23 e).1 = .recorded ↔
      check_0919c8706069_23.verbs ≠ [] ∧ e.scope check_0919c8706069_23.context = .yes ∧
      e.sameSubject check_0919c8706069_23.subject = .yes ∧
      ∀ v ∈ check_0919c8706069_23.verbs, e.measure v check_0919c8706069_23.subject = .yes) ∧
    review check_0919c8706069_23 {e with outcome := f} = ((review check_0919c8706069_23 e).1, f check_0919c8706069_23.subject) :=
  ⟨recorded_iff check_0919c8706069_23 e, outcome_independent check_0919c8706069_23 e f⟩
example : tests check_0919c8706069_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第十一条（节选）　推进海洋经济发展示范区建设，优化海洋产业发展空间布局，鼓励开展产业体系、发展模式、管理机制创新实践。
地方行动与政策成效分开记录
-/
def check_a50627bafb6b_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "海洋经济发展示范区建设，优化海洋产业发展空间布局，鼓励开展产业体系、发展模式、管理机制创新实践"⟩
theorem rule_a50627bafb6b_11 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_11 e).1 = .recorded ↔
      check_a50627bafb6b_11.verbs ≠ [] ∧ e.scope check_a50627bafb6b_11.context = .yes ∧
      e.sameSubject check_a50627bafb6b_11.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_11.verbs, e.measure v check_a50627bafb6b_11.subject = .yes) ∧
    review check_a50627bafb6b_11 {e with outcome := f} = ((review check_a50627bafb6b_11 e).1, f check_a50627bafb6b_11.subject) :=
  ⟨recorded_iff check_a50627bafb6b_11 e, outcome_independent check_a50627bafb6b_11 e f⟩
example : tests check_a50627bafb6b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第十四条（节选）　培育海上能源岛、新型储能、零碳负碳等未来产业，推进海洋新能源综合利用。
地方行动与政策成效分开记录
-/
def check_a50627bafb6b_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "海上能源岛、新型储能、零碳负碳等未来产业，推进海洋新能源综合利用"⟩
theorem rule_a50627bafb6b_14 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_14 e).1 = .recorded ↔
      check_a50627bafb6b_14.verbs ≠ [] ∧ e.scope check_a50627bafb6b_14.context = .yes ∧
      e.sameSubject check_a50627bafb6b_14.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_14.verbs, e.measure v check_a50627bafb6b_14.subject = .yes) ∧
    review check_a50627bafb6b_14 {e with outcome := f} = ((review check_a50627bafb6b_14 e).1, f check_a50627bafb6b_14.subject) :=
  ⟨recorded_iff check_a50627bafb6b_14 e, outcome_independent check_a50627bafb6b_14 e f⟩
example : tests check_a50627bafb6b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第十八条（节选）　加强海洋工程装备自主研发和制造，提升产业配套能力；
地方行动与政策成效分开记录
-/
def check_a50627bafb6b_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "海洋工程装备自主研发和制造，提升产业配套能力"⟩
theorem rule_a50627bafb6b_18 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_18 e).1 = .recorded ↔
      check_a50627bafb6b_18.verbs ≠ [] ∧ e.scope check_a50627bafb6b_18.context = .yes ∧
      e.sameSubject check_a50627bafb6b_18.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_18.verbs, e.measure v check_a50627bafb6b_18.subject = .yes) ∧
    review check_a50627bafb6b_18 {e with outcome := f} = ((review check_a50627bafb6b_18 e).1, f check_a50627bafb6b_18.subject) :=
  ⟨recorded_iff check_a50627bafb6b_18 e, outcome_independent check_a50627bafb6b_18 e f⟩
example : tests check_a50627bafb6b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十三条（节选）　加强海洋科技型企业培育，鼓励企业引进先进技术和装备，加大研发投入，加快技术攻关，提高自主创新能力。
地方行动与政策成效分开记录
-/
def check_a50627bafb6b_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "海洋科技型企业培育，鼓励企业引进先进技术和装备，加大研发投入，加快技术攻关，提高自主创新能力"⟩
theorem rule_a50627bafb6b_23 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_23 e).1 = .recorded ↔
      check_a50627bafb6b_23.verbs ≠ [] ∧ e.scope check_a50627bafb6b_23.context = .yes ∧
      e.sameSubject check_a50627bafb6b_23.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_23.verbs, e.measure v check_a50627bafb6b_23.subject = .yes) ∧
    review check_a50627bafb6b_23 {e with outcome := f} = ((review check_a50627bafb6b_23 e).1, f check_a50627bafb6b_23.subject) :=
  ⟨recorded_iff check_a50627bafb6b_23 e, outcome_independent check_a50627bafb6b_23 e f⟩
example : tests check_a50627bafb6b_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十四条（节选）　推进海洋综合研究机构建设，鼓励和支持国家级、省级科研机构在本市设立海洋科创基地。
地方行动与政策成效分开记录
-/
def check_a50627bafb6b_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "海洋综合研究机构建设，鼓励和支持国家级、省级科研机构在本市设立海洋科创基地"⟩
theorem rule_a50627bafb6b_24 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_24 e).1 = .recorded ↔
      check_a50627bafb6b_24.verbs ≠ [] ∧ e.scope check_a50627bafb6b_24.context = .yes ∧
      e.sameSubject check_a50627bafb6b_24.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_24.verbs, e.measure v check_a50627bafb6b_24.subject = .yes) ∧
    review check_a50627bafb6b_24 {e with outcome := f} = ((review check_a50627bafb6b_24 e).1, f check_a50627bafb6b_24.subject) :=
  ⟨recorded_iff check_a50627bafb6b_24 e, outcome_independent check_a50627bafb6b_24 e f⟩
example : tests check_a50627bafb6b_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十六条（节选）　加强海洋科技领域知识产权保护，推动相关知识产权转化运用，支撑海洋科技创新发展。
地方行动与政策成效分开记录
-/
def check_a50627bafb6b_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "海洋科技领域知识产权保护，推动相关知识产权转化运用，支撑海洋科技创新发展"⟩
theorem rule_a50627bafb6b_26 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_26 e).1 = .recorded ↔
      check_a50627bafb6b_26.verbs ≠ [] ∧ e.scope check_a50627bafb6b_26.context = .yes ∧
      e.sameSubject check_a50627bafb6b_26.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_26.verbs, e.measure v check_a50627bafb6b_26.subject = .yes) ∧
    review check_a50627bafb6b_26 {e with outcome := f} = ((review check_a50627bafb6b_26 e).1, f check_a50627bafb6b_26.subject) :=
  ⟨recorded_iff check_a50627bafb6b_26 e, outcome_independent check_a50627bafb6b_26 e f⟩
example : tests check_a50627bafb6b_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第七条（节选）　鼓励物业服务人聘请具有消防工作经验的人员参与物业服务区域内的消防安全工作。
地方行动与政策成效分开记录
-/
def check_95551916b0be_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "物业服务人聘请具有消防工作经验的人员参与物业服务区域内的消防安全工作"⟩
theorem rule_95551916b0be_7 (e : Evidence) (f : String → Fact) :
    ((review check_95551916b0be_7 e).1 = .recorded ↔
      check_95551916b0be_7.verbs ≠ [] ∧ e.scope check_95551916b0be_7.context = .yes ∧
      e.sameSubject check_95551916b0be_7.subject = .yes ∧
      ∀ v ∈ check_95551916b0be_7.verbs, e.measure v check_95551916b0be_7.subject = .yes) ∧
    review check_95551916b0be_7 {e with outcome := f} = ((review check_95551916b0be_7 e).1, f check_95551916b0be_7.subject) :=
  ⟨recorded_iff check_95551916b0be_7 e, outcome_independent check_95551916b0be_7 e f⟩
example : tests check_95551916b0be_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十七条（节选）　鼓励火灾高危单位聘请注册消防工程师参与消防工作。
地方行动与政策成效分开记录
-/
def check_95551916b0be_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "火灾高危单位聘请注册消防工程师参与消防工作"⟩
theorem rule_95551916b0be_17 (e : Evidence) (f : String → Fact) :
    ((review check_95551916b0be_17 e).1 = .recorded ↔
      check_95551916b0be_17.verbs ≠ [] ∧ e.scope check_95551916b0be_17.context = .yes ∧
      e.sameSubject check_95551916b0be_17.subject = .yes ∧
      ∀ v ∈ check_95551916b0be_17.verbs, e.measure v check_95551916b0be_17.subject = .yes) ∧
    review check_95551916b0be_17 {e with outcome := f} = ((review check_95551916b0be_17 e).1, f check_95551916b0be_17.subject) :=
  ⟨recorded_iff check_95551916b0be_17 e, outcome_independent check_95551916b0be_17 e f⟩
example : tests check_95551916b0be_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第十九条（节选）　鼓励淮剧表演团体和高等院校、职业学校开展人才联合培养。
地方行动与政策成效分开记录
-/
def check_d3e36e1a80fc_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "淮剧表演团体和高等院校、职业学校开展人才联合培养"⟩
theorem rule_d3e36e1a80fc_19 (e : Evidence) (f : String → Fact) :
    ((review check_d3e36e1a80fc_19 e).1 = .recorded ↔
      check_d3e36e1a80fc_19.verbs ≠ [] ∧ e.scope check_d3e36e1a80fc_19.context = .yes ∧
      e.sameSubject check_d3e36e1a80fc_19.subject = .yes ∧
      ∀ v ∈ check_d3e36e1a80fc_19.verbs, e.measure v check_d3e36e1a80fc_19.subject = .yes) ∧
    review check_d3e36e1a80fc_19 {e with outcome := f} = ((review check_d3e36e1a80fc_19 e).1, f check_d3e36e1a80fc_19.subject) :=
  ⟨recorded_iff check_d3e36e1a80fc_19 e, outcome_independent check_d3e36e1a80fc_19 e f⟩
example : tests check_d3e36e1a80fc_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十一条（节选）　市人民政府支持有关县（市、区）人民政府创建“中国淮剧之乡”，设立以淮剧保护为核心的文化生态保护区，实行区域性整体保护；
地方行动与政策成效分开记录
-/
def check_d3e36e1a80fc_31 : Rule :=
  ⟨"市人民政府", ["支持"], "有关县（市、区）人民政府创建“中国淮剧之乡”，设立以淮剧保护为核心的文化生态保护区，实行区域性整体保护"⟩
theorem rule_d3e36e1a80fc_31 (e : Evidence) (f : String → Fact) :
    ((review check_d3e36e1a80fc_31 e).1 = .recorded ↔
      check_d3e36e1a80fc_31.verbs ≠ [] ∧ e.scope check_d3e36e1a80fc_31.context = .yes ∧
      e.sameSubject check_d3e36e1a80fc_31.subject = .yes ∧
      ∀ v ∈ check_d3e36e1a80fc_31.verbs, e.measure v check_d3e36e1a80fc_31.subject = .yes) ∧
    review check_d3e36e1a80fc_31 {e with outcome := f} = ((review check_d3e36e1a80fc_31 e).1, f check_d3e36e1a80fc_31.subject) :=
  ⟨recorded_iff check_d3e36e1a80fc_31 e, outcome_independent check_d3e36e1a80fc_31 e f⟩
example : tests check_d3e36e1a80fc_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第八条（节选）　本市推行电梯安全责任保险，鼓励电梯生产、使用、维护保养单位以及相关人员投保电梯安全责任保险，提高电梯事故赔付能力。
地方行动与政策成效分开记录
-/
def check_47ce0af61449_8 : Rule :=
  ⟨"本市", ["推行"], "电梯安全责任保险，鼓励电梯生产、使用、维护保养单位以及相关人员投保电梯安全责任保险，提高电梯事故赔付能力"⟩
theorem rule_47ce0af61449_8 (e : Evidence) (f : String → Fact) :
    ((review check_47ce0af61449_8 e).1 = .recorded ↔
      check_47ce0af61449_8.verbs ≠ [] ∧ e.scope check_47ce0af61449_8.context = .yes ∧
      e.sameSubject check_47ce0af61449_8.subject = .yes ∧
      ∀ v ∈ check_47ce0af61449_8.verbs, e.measure v check_47ce0af61449_8.subject = .yes) ∧
    review check_47ce0af61449_8 {e with outcome := f} = ((review check_47ce0af61449_8 e).1, f check_47ce0af61449_8.subject) :=
  ⟨recorded_iff check_47ce0af61449_8 e, outcome_independent check_47ce0af61449_8 e f⟩
example : tests check_47ce0af61449_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
