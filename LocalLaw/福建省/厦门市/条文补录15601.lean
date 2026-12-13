import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十八条（节选）　推行垃圾源头减量，限制过度包装，鼓励、支持资源回收利用。
地方行动与政策成效分开记录
-/
def check_d60bbb56fa37_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "垃圾源头减量，限制过度包装，鼓励、支持资源回收利用"⟩
theorem rule_d60bbb56fa37_28 (e : Evidence) (f : String → Fact) :
    ((review check_d60bbb56fa37_28 e).1 = .recorded ↔
      check_d60bbb56fa37_28.verbs ≠ [] ∧ e.scope check_d60bbb56fa37_28.context = .yes ∧
      e.sameSubject check_d60bbb56fa37_28.subject = .yes ∧
      ∀ v ∈ check_d60bbb56fa37_28.verbs, e.measure v check_d60bbb56fa37_28.subject = .yes) ∧
    review check_d60bbb56fa37_28 {e with outcome := f} = ((review check_d60bbb56fa37_28 e).1, f check_d60bbb56fa37_28.subject) :=
  ⟨recorded_iff check_d60bbb56fa37_28 e, outcome_independent check_d60bbb56fa37_28 e f⟩
example : tests check_d60bbb56fa37_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第九条（节选）　加强海洋生态环境科学技术研究开发和推广应用，支持专业化、国际化、复合型人才培养和培训，深化国际人才交流合作，提升海洋科学技术水平。
地方行动与政策成效分开记录
-/
def check_e3ad5a99602b_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "海洋生态环境科学技术研究开发和推广应用，支持专业化、国际化、复合型人才培养和培训，深化国际人才交流合作，提升海洋科学技术水平"⟩
theorem rule_e3ad5a99602b_9 (e : Evidence) (f : String → Fact) :
    ((review check_e3ad5a99602b_9 e).1 = .recorded ↔
      check_e3ad5a99602b_9.verbs ≠ [] ∧ e.scope check_e3ad5a99602b_9.context = .yes ∧
      e.sameSubject check_e3ad5a99602b_9.subject = .yes ∧
      ∀ v ∈ check_e3ad5a99602b_9.verbs, e.measure v check_e3ad5a99602b_9.subject = .yes) ∧
    review check_e3ad5a99602b_9 {e with outcome := f} = ((review check_e3ad5a99602b_9 e).1, f check_e3ad5a99602b_9.subject) :=
  ⟨recorded_iff check_e3ad5a99602b_9 e, outcome_independent check_e3ad5a99602b_9 e f⟩
example : tests check_e3ad5a99602b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第十条（节选）　加强海洋生态环境保护宣传教育，支持有关单位、个人参与海洋生态环境管理、海洋生物多样性养护和海洋生态修复，增强社会公众海洋生态环境保护意识。
地方行动与政策成效分开记录
-/
def check_e3ad5a99602b_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "海洋生态环境保护宣传教育，支持有关单位、个人参与海洋生态环境管理、海洋生物多样性养护和海洋生态修复，增强社会公众海洋生态环境保护意识"⟩
theorem rule_e3ad5a99602b_10 (e : Evidence) (f : String → Fact) :
    ((review check_e3ad5a99602b_10 e).1 = .recorded ↔
      check_e3ad5a99602b_10.verbs ≠ [] ∧ e.scope check_e3ad5a99602b_10.context = .yes ∧
      e.sameSubject check_e3ad5a99602b_10.subject = .yes ∧
      ∀ v ∈ check_e3ad5a99602b_10.verbs, e.measure v check_e3ad5a99602b_10.subject = .yes) ∧
    review check_e3ad5a99602b_10 {e with outcome := f} = ((review check_e3ad5a99602b_10 e).1, f check_e3ad5a99602b_10.subject) :=
  ⟨recorded_iff check_e3ad5a99602b_10 e, outcome_independent check_e3ad5a99602b_10 e f⟩
example : tests check_e3ad5a99602b_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第十四条（节选）　健全海洋生物多样性调查、监测、评估和保护体系，促进海洋生物多样性养护和可持续利用，维护海洋生态系统的完整性。
地方行动与政策成效分开记录
-/
def check_e3ad5a99602b_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "海洋生物多样性调查、监测、评估和保护体系，促进海洋生物多样性养护和可持续利用，维护海洋生态系统的完整性"⟩
theorem rule_e3ad5a99602b_14 (e : Evidence) (f : String → Fact) :
    ((review check_e3ad5a99602b_14 e).1 = .recorded ↔
      check_e3ad5a99602b_14.verbs ≠ [] ∧ e.scope check_e3ad5a99602b_14.context = .yes ∧
      e.sameSubject check_e3ad5a99602b_14.subject = .yes ∧
      ∀ v ∈ check_e3ad5a99602b_14.verbs, e.measure v check_e3ad5a99602b_14.subject = .yes) ∧
    review check_e3ad5a99602b_14 {e with outcome := f} = ((review check_e3ad5a99602b_14 e).1, f check_e3ad5a99602b_14.subject) :=
  ⟨recorded_iff check_e3ad5a99602b_14 e, outcome_independent check_e3ad5a99602b_14 e f⟩
example : tests check_e3ad5a99602b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第十八条（节选）　推动构建海洋碳汇交易机制，支持开展海洋碳汇研究与标准制定，鼓励通过认购海洋碳汇、参与海洋碳汇项目等方式，承担海洋生态环境损害赔偿责任。
地方行动与政策成效分开记录
-/
def check_e3ad5a99602b_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "构建海洋碳汇交易机制，支持开展海洋碳汇研究与标准制定，鼓励通过认购海洋碳汇、参与海洋碳汇项目等方式，承担海洋生态环境损害赔偿责任"⟩
theorem rule_e3ad5a99602b_18 (e : Evidence) (f : String → Fact) :
    ((review check_e3ad5a99602b_18 e).1 = .recorded ↔
      check_e3ad5a99602b_18.verbs ≠ [] ∧ e.scope check_e3ad5a99602b_18.context = .yes ∧
      e.sameSubject check_e3ad5a99602b_18.subject = .yes ∧
      ∀ v ∈ check_e3ad5a99602b_18.verbs, e.measure v check_e3ad5a99602b_18.subject = .yes) ∧
    review check_e3ad5a99602b_18 {e with outcome := f} = ((review check_e3ad5a99602b_18 e).1, f check_e3ad5a99602b_18.subject) :=
  ⟨recorded_iff check_e3ad5a99602b_18 e, outcome_independent check_e3ad5a99602b_18 e f⟩
example : tests check_e3ad5a99602b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十三条（节选）　鼓励发展工厂化循环海水养殖等生态健康养殖模式，减少养殖尾水排放。
地方行动与政策成效分开记录
-/
def check_e3ad5a99602b_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展工厂化循环海水养殖等生态健康养殖模式，减少养殖尾水排放"⟩
theorem rule_e3ad5a99602b_23 (e : Evidence) (f : String → Fact) :
    ((review check_e3ad5a99602b_23 e).1 = .recorded ↔
      check_e3ad5a99602b_23.verbs ≠ [] ∧ e.scope check_e3ad5a99602b_23.context = .yes ∧
      e.sameSubject check_e3ad5a99602b_23.subject = .yes ∧
      ∀ v ∈ check_e3ad5a99602b_23.verbs, e.measure v check_e3ad5a99602b_23.subject = .yes) ∧
    review check_e3ad5a99602b_23 {e with outcome := f} = ((review check_e3ad5a99602b_23 e).1, f check_e3ad5a99602b_23.subject) :=
  ⟨recorded_iff check_e3ad5a99602b_23 e, outcome_independent check_e3ad5a99602b_23 e f⟩
example : tests check_e3ad5a99602b_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十八条（节选）　完善海洋与渔业领域综合行政执法制度。
地方行动与政策成效分开记录
-/
def check_e3ad5a99602b_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "海洋与渔业领域综合行政执法制度"⟩
theorem rule_e3ad5a99602b_28 (e : Evidence) (f : String → Fact) :
    ((review check_e3ad5a99602b_28 e).1 = .recorded ↔
      check_e3ad5a99602b_28.verbs ≠ [] ∧ e.scope check_e3ad5a99602b_28.context = .yes ∧
      e.sameSubject check_e3ad5a99602b_28.subject = .yes ∧
      ∀ v ∈ check_e3ad5a99602b_28.verbs, e.measure v check_e3ad5a99602b_28.subject = .yes) ∧
    review check_e3ad5a99602b_28 {e with outcome := f} = ((review check_e3ad5a99602b_28 e).1, f check_e3ad5a99602b_28.subject) :=
  ⟨recorded_iff check_e3ad5a99602b_28 e, outcome_independent check_e3ad5a99602b_28 e f⟩
example : tests check_e3ad5a99602b_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第五条（节选）　建立物业管理联席会议制度，协调处理业主大会成立、业主委员会换届、业主委员会不依法履行职责、物业服务企业退出等物业管理中的重大问题。
地方行动与政策成效分开记录
-/
def check_19c266686d9d_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "物业管理联席会议制度，协调处理业主大会成立、业主委员会换届、业主委员会不依法履行职责、物业服务企业退出等物业管理中的重大问题"⟩
theorem rule_19c266686d9d_5 (e : Evidence) (f : String → Fact) :
    ((review check_19c266686d9d_5 e).1 = .recorded ↔
      check_19c266686d9d_5.verbs ≠ [] ∧ e.scope check_19c266686d9d_5.context = .yes ∧
      e.sameSubject check_19c266686d9d_5.subject = .yes ∧
      ∀ v ∈ check_19c266686d9d_5.verbs, e.measure v check_19c266686d9d_5.subject = .yes) ∧
    review check_19c266686d9d_5 {e with outcome := f} = ((review check_19c266686d9d_5 e).1, f check_19c266686d9d_5.subject) :=
  ⟨recorded_iff check_19c266686d9d_5 e, outcome_independent check_19c266686d9d_5 e f⟩
example : tests check_19c266686d9d_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三十六条（节选）　推行电力需求侧管理，定期组织开展电力需求侧管理潜力调查，制定年度负荷管理目标、节电目标和实施方案。
地方行动与政策成效分开记录
-/
def check_ea9fad361c4a_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "电力需求侧管理，定期组织开展电力需求侧管理潜力调查，制定年度负荷管理目标、节电目标和实施方案"⟩
theorem rule_ea9fad361c4a_36 (e : Evidence) (f : String → Fact) :
    ((review check_ea9fad361c4a_36 e).1 = .recorded ↔
      check_ea9fad361c4a_36.verbs ≠ [] ∧ e.scope check_ea9fad361c4a_36.context = .yes ∧
      e.sameSubject check_ea9fad361c4a_36.subject = .yes ∧
      ∀ v ∈ check_ea9fad361c4a_36.verbs, e.measure v check_ea9fad361c4a_36.subject = .yes) ∧
    review check_ea9fad361c4a_36 {e with outcome := f} = ((review check_ea9fad361c4a_36 e).1, f check_ea9fad361c4a_36.subject) :=
  ⟨recorded_iff check_ea9fad361c4a_36 e, outcome_independent check_ea9fad361c4a_36 e f⟩
example : tests check_ea9fad361c4a_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
