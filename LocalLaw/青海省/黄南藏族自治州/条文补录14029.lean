import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第八条（节选）　鼓励公民、法人和其他组织通过依法捐赠、捐助、投资、入股、租赁和提供技术服务等方式，参与传统村落保护发展。
工作措施与目标分列核对
-/
def check_7bc50d582a7c_8 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织通过依法捐赠、捐助、投资、入股、租赁和提供技术服务等方式，参与传统村落保护发展"⟩
theorem rule_7bc50d582a7c_8 (e : Evidence) (f : String → Fact) :
    ((review check_7bc50d582a7c_8 e).1 = .recorded ↔
      check_7bc50d582a7c_8.verbs ≠ [] ∧ e.scope check_7bc50d582a7c_8.context = .yes ∧
      e.sameSubject check_7bc50d582a7c_8.subject = .yes ∧
      ∀ v ∈ check_7bc50d582a7c_8.verbs, e.measure v check_7bc50d582a7c_8.subject = .yes) ∧
    review check_7bc50d582a7c_8 {e with outcome := f} = ((review check_7bc50d582a7c_8 e).1, f check_7bc50d582a7c_8.subject) :=
  ⟨recorded_iff check_7bc50d582a7c_8 e, outcome_independent check_7bc50d582a7c_8 e f⟩
example : tests check_7bc50d582a7c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第六条（节选）　鼓励村（居）民委员会将历史文化名城保护纳入居民公约、村规民约，引导村（居）民参与历史文化名城保护工作。
工作措施与目标分列核对
-/
def check_a2c899b65792_6 : Rule :=
  ⟨"", ["鼓励"], "村（居）民委员会将历史文化名城保护纳入居民公约、村规民约，引导村（居）民参与历史文化名城保护工作"⟩
theorem rule_a2c899b65792_6 (e : Evidence) (f : String → Fact) :
    ((review check_a2c899b65792_6 e).1 = .recorded ↔
      check_a2c899b65792_6.verbs ≠ [] ∧ e.scope check_a2c899b65792_6.context = .yes ∧
      e.sameSubject check_a2c899b65792_6.subject = .yes ∧
      ∀ v ∈ check_a2c899b65792_6.verbs, e.measure v check_a2c899b65792_6.subject = .yes) ∧
    review check_a2c899b65792_6 {e with outcome := f} = ((review check_a2c899b65792_6 e).1, f check_a2c899b65792_6.subject) :=
  ⟨recorded_iff check_a2c899b65792_6 e, outcome_independent check_a2c899b65792_6 e f⟩
example : tests check_a2c899b65792_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第八条（节选）　鼓励社会各界参与水资源保护和监督工作。
工作措施与目标分列核对
-/
def check_77c69c4c8cf1_8 : Rule :=
  ⟨"", ["鼓励"], "社会各界参与水资源保护和监督工作"⟩
theorem rule_77c69c4c8cf1_8 (e : Evidence) (f : String → Fact) :
    ((review check_77c69c4c8cf1_8 e).1 = .recorded ↔
      check_77c69c4c8cf1_8.verbs ≠ [] ∧ e.scope check_77c69c4c8cf1_8.context = .yes ∧
      e.sameSubject check_77c69c4c8cf1_8.subject = .yes ∧
      ∀ v ∈ check_77c69c4c8cf1_8.verbs, e.measure v check_77c69c4c8cf1_8.subject = .yes) ∧
    review check_77c69c4c8cf1_8 {e with outcome := f} = ((review check_77c69c4c8cf1_8 e).1, f check_77c69c4c8cf1_8.subject) :=
  ⟨recorded_iff check_77c69c4c8cf1_8 e, outcome_independent check_77c69c4c8cf1_8 e f⟩
example : tests check_77c69c4c8cf1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十条（节选）　自治州、县人民政府鼓励探索草原生态旅游模式和管理制度，在旅游沿线、景区设置观景台、停车场、垃圾收集等防损害防污染设施。
工作措施与目标分列核对
-/
def check_d4116681597b_20 : Rule :=
  ⟨"自治州、县人民政府", ["鼓励"], "探索草原生态旅游模式和管理制度，在旅游沿线、景区设置观景台、停车场、垃圾收集等防损害防污染设施"⟩
theorem rule_d4116681597b_20 (e : Evidence) (f : String → Fact) :
    ((review check_d4116681597b_20 e).1 = .recorded ↔
      check_d4116681597b_20.verbs ≠ [] ∧ e.scope check_d4116681597b_20.context = .yes ∧
      e.sameSubject check_d4116681597b_20.subject = .yes ∧
      ∀ v ∈ check_d4116681597b_20.verbs, e.measure v check_d4116681597b_20.subject = .yes) ∧
    review check_d4116681597b_20 {e with outcome := f} = ((review check_d4116681597b_20 e).1, f check_d4116681597b_20.subject) :=
  ⟨recorded_iff check_d4116681597b_20 e, outcome_independent check_d4116681597b_20 e f⟩
example : tests check_d4116681597b_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十二条（节选）　鼓励和支持设立与非遗相关的民间民俗馆、名人故居、民间博物馆、农（牧）业生态博物馆等，支持开展非物质文化遗产的培训、宣传、展示、展演和异地考察交流等活动。
两项措施逐项核对
-/
def check_dd80a416f643_22 : Rule :=
  ⟨"", ["鼓励", "支持"], "设立与非遗相关的民间民俗馆、名人故居、民间博物馆、农（牧）业生态博物馆等，支持开展非物质文化遗产的培训、宣传、展示、展演和异地考察交流等活动"⟩
theorem rule_dd80a416f643_22 (e : Evidence) (f : String → Fact) :
    ((review check_dd80a416f643_22 e).1 = .recorded ↔
      check_dd80a416f643_22.verbs ≠ [] ∧ e.scope check_dd80a416f643_22.context = .yes ∧
      e.sameSubject check_dd80a416f643_22.subject = .yes ∧
      ∀ v ∈ check_dd80a416f643_22.verbs, e.measure v check_dd80a416f643_22.subject = .yes) ∧
    review check_dd80a416f643_22 {e with outcome := f} = ((review check_dd80a416f643_22 e).1, f check_dd80a416f643_22.subject) :=
  ⟨recorded_iff check_dd80a416f643_22 e, outcome_independent check_dd80a416f643_22 e f⟩
example : tests check_dd80a416f643_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
