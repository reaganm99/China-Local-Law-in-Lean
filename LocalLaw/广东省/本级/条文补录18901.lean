import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第七条（节选）　人大街道工委主任负责召集并主持人大街道工委会议，处理人大街道工委的日常工作。
专门事项的工作原则与地方行动
-/
def check_7fc7232fd51f_7 : Rule :=
  ⟨"人大街道工委主任", ["负责"], "召集并主持人大街道工委会议，处理人大街道工委的日常工作"⟩
theorem rule_7fc7232fd51f_7 (e : Evidence) (f : String → Fact) :
    ((review check_7fc7232fd51f_7 e).1 = .recorded ↔
      check_7fc7232fd51f_7.verbs ≠ [] ∧ e.scope check_7fc7232fd51f_7.context = .yes ∧
      e.sameSubject check_7fc7232fd51f_7.subject = .yes ∧
      ∀ v ∈ check_7fc7232fd51f_7.verbs, e.measure v check_7fc7232fd51f_7.subject = .yes) ∧
    review check_7fc7232fd51f_7 {e with outcome := f} = ((review check_7fc7232fd51f_7 e).1, f check_7fc7232fd51f_7.subject) :=
  ⟨recorded_iff check_7fc7232fd51f_7 e, outcome_independent check_7fc7232fd51f_7 e f⟩
example : tests check_7fc7232fd51f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二十九条（节选）　乡镇人民代表大会主席、副主席接受上级人民代表大会常务委员会的工作指导。
专门事项的工作原则与地方行动
-/
def check_771f7932214d_29 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席", ["接受"], "上级人民代表大会常务委员会的工作指导"⟩
theorem rule_771f7932214d_29 (e : Evidence) (f : String → Fact) :
    ((review check_771f7932214d_29 e).1 = .recorded ↔
      check_771f7932214d_29.verbs ≠ [] ∧ e.scope check_771f7932214d_29.context = .yes ∧
      e.sameSubject check_771f7932214d_29.subject = .yes ∧
      ∀ v ∈ check_771f7932214d_29.verbs, e.measure v check_771f7932214d_29.subject = .yes) ∧
    review check_771f7932214d_29 {e with outcome := f} = ((review check_771f7932214d_29 e).1, f check_771f7932214d_29.subject) :=
  ⟨recorded_iff check_771f7932214d_29 e, outcome_independent check_771f7932214d_29 e f⟩
example : tests check_771f7932214d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第七条（节选）　村级河长湖长负责组织制定村规民约、居民公约等，引导村民、居民自觉维护河道整洁。
专门事项的工作原则与地方行动
-/
def check_0a4d2fb00dff_7 : Rule :=
  ⟨"村级河长湖长负责组织", ["制定"], "村规民约、居民公约等，引导村民、居民自觉维护河道整洁"⟩
theorem rule_0a4d2fb00dff_7 (e : Evidence) (f : String → Fact) :
    ((review check_0a4d2fb00dff_7 e).1 = .recorded ↔
      check_0a4d2fb00dff_7.verbs ≠ [] ∧ e.scope check_0a4d2fb00dff_7.context = .yes ∧
      e.sameSubject check_0a4d2fb00dff_7.subject = .yes ∧
      ∀ v ∈ check_0a4d2fb00dff_7.verbs, e.measure v check_0a4d2fb00dff_7.subject = .yes) ∧
    review check_0a4d2fb00dff_7 {e with outcome := f} = ((review check_0a4d2fb00dff_7 e).1, f check_0a4d2fb00dff_7.subject) :=
  ⟨recorded_iff check_0a4d2fb00dff_7 e, outcome_independent check_0a4d2fb00dff_7 e f⟩
example : tests check_0a4d2fb00dff_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第五条（节选）　市、县（区）人民政府具体负责本行政区域内突发事件的应急处理工作。
专门事项的工作原则与地方行动
-/
def check_e2a7e3873933_5 : Rule :=
  ⟨"市、县（区）人民政府具体", ["负责"], "本行政区域内突发事件的应急处理工作"⟩
theorem rule_e2a7e3873933_5 (e : Evidence) (f : String → Fact) :
    ((review check_e2a7e3873933_5 e).1 = .recorded ↔
      check_e2a7e3873933_5.verbs ≠ [] ∧ e.scope check_e2a7e3873933_5.context = .yes ∧
      e.sameSubject check_e2a7e3873933_5.subject = .yes ∧
      ∀ v ∈ check_e2a7e3873933_5.verbs, e.measure v check_e2a7e3873933_5.subject = .yes) ∧
    review check_e2a7e3873933_5 {e with outcome := f} = ((review check_e2a7e3873933_5 e).1, f check_e2a7e3873933_5.subject) :=
  ⟨recorded_iff check_e2a7e3873933_5 e, outcome_independent check_e2a7e3873933_5 e f⟩
example : tests check_e2a7e3873933_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第六条（节选）　维护市场秩序和公平竞争，沟通会员与政府、社会之间的关系，发挥其促进社会公共利益的作用。
专门事项的工作原则与地方行动
-/
def check_1ed78d4841c5_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["维护"], "市场秩序和公平竞争，沟通会员与政府、社会之间的关系，发挥其促进社会公共利益的作用"⟩
theorem rule_1ed78d4841c5_6 (e : Evidence) (f : String → Fact) :
    ((review check_1ed78d4841c5_6 e).1 = .recorded ↔
      check_1ed78d4841c5_6.verbs ≠ [] ∧ e.scope check_1ed78d4841c5_6.context = .yes ∧
      e.sameSubject check_1ed78d4841c5_6.subject = .yes ∧
      ∀ v ∈ check_1ed78d4841c5_6.verbs, e.measure v check_1ed78d4841c5_6.subject = .yes) ∧
    review check_1ed78d4841c5_6 {e with outcome := f} = ((review check_1ed78d4841c5_6 e).1, f check_1ed78d4841c5_6.subject) :=
  ⟨recorded_iff check_1ed78d4841c5_6 e, outcome_independent check_1ed78d4841c5_6 e f⟩
example : tests check_1ed78d4841c5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
