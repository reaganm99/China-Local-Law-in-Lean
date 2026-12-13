import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十八条（节选）　加强大汶口文化遗址相关知识产权保护、管理工作，依法查处侵犯大汶口文化遗址相关知识产权的违法行为。
地方行动与政策成效分开记录
-/
def check_99aad82d84eb_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "大汶口文化遗址相关知识产权保护、管理工作，依法查处侵犯大汶口文化遗址相关知识产权的违法行为"⟩
theorem rule_99aad82d84eb_28 (e : Evidence) (f : String → Fact) :
    ((review check_99aad82d84eb_28 e).1 = .recorded ↔
      check_99aad82d84eb_28.verbs ≠ [] ∧ e.scope check_99aad82d84eb_28.context = .yes ∧
      e.sameSubject check_99aad82d84eb_28.subject = .yes ∧
      ∀ v ∈ check_99aad82d84eb_28.verbs, e.measure v check_99aad82d84eb_28.subject = .yes) ∧
    review check_99aad82d84eb_28 {e with outcome := f} = ((review check_99aad82d84eb_28 e).1, f check_99aad82d84eb_28.subject) :=
  ⟨recorded_iff check_99aad82d84eb_28 e, outcome_independent check_99aad82d84eb_28 e f⟩
example : tests check_99aad82d84eb_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十一条（节选）　推进老年人家庭无障碍设施建设和适老化改造，开展适老化产品安装、康复辅助器具配备和使用指导、智慧养老相关硬件和软件安装使用等服务。
地方行动与政策成效分开记录
-/
def check_640fdb30557a_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "老年人家庭无障碍设施建设和适老化改造，开展适老化产品安装、康复辅助器具配备和使用指导、智慧养老相关硬件和软件安装使用等服务"⟩
theorem rule_640fdb30557a_21 (e : Evidence) (f : String → Fact) :
    ((review check_640fdb30557a_21 e).1 = .recorded ↔
      check_640fdb30557a_21.verbs ≠ [] ∧ e.scope check_640fdb30557a_21.context = .yes ∧
      e.sameSubject check_640fdb30557a_21.subject = .yes ∧
      ∀ v ∈ check_640fdb30557a_21.verbs, e.measure v check_640fdb30557a_21.subject = .yes) ∧
    review check_640fdb30557a_21 {e with outcome := f} = ((review check_640fdb30557a_21 e).1, f check_640fdb30557a_21.subject) :=
  ⟨recorded_iff check_640fdb30557a_21 e, outcome_independent check_640fdb30557a_21 e f⟩
example : tests check_640fdb30557a_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十六条（节选）　鼓励医疗卫生机构上门为老年人提供康复、护理等服务。
地方行动与政策成效分开记录
-/
def check_640fdb30557a_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "医疗卫生机构上门为老年人提供康复、护理等服务"⟩
theorem rule_640fdb30557a_26 (e : Evidence) (f : String → Fact) :
    ((review check_640fdb30557a_26 e).1 = .recorded ↔
      check_640fdb30557a_26.verbs ≠ [] ∧ e.scope check_640fdb30557a_26.context = .yes ∧
      e.sameSubject check_640fdb30557a_26.subject = .yes ∧
      ∀ v ∈ check_640fdb30557a_26.verbs, e.measure v check_640fdb30557a_26.subject = .yes) ∧
    review check_640fdb30557a_26 {e with outcome := f} = ((review check_640fdb30557a_26 e).1, f check_640fdb30557a_26.subject) :=
  ⟨recorded_iff check_640fdb30557a_26 e, outcome_independent check_640fdb30557a_26 e f⟩
example : tests check_640fdb30557a_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第三十七条（节选）　鼓励生活垃圾处理单位采用高于国家标准或者行业标准的先进技术处理生活垃圾。
地方行动与政策成效分开记录
-/
def check_0b36fc171dda_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "生活垃圾处理单位采用高于国家标准或者行业标准的先进技术处理生活垃圾"⟩
theorem rule_0b36fc171dda_37 (e : Evidence) (f : String → Fact) :
    ((review check_0b36fc171dda_37 e).1 = .recorded ↔
      check_0b36fc171dda_37.verbs ≠ [] ∧ e.scope check_0b36fc171dda_37.context = .yes ∧
      e.sameSubject check_0b36fc171dda_37.subject = .yes ∧
      ∀ v ∈ check_0b36fc171dda_37.verbs, e.measure v check_0b36fc171dda_37.subject = .yes) ∧
    review check_0b36fc171dda_37 {e with outcome := f} = ((review check_0b36fc171dda_37 e).1, f check_0b36fc171dda_37.subject) :=
  ⟨recorded_iff check_0b36fc171dda_37 e, outcome_independent check_0b36fc171dda_37 e f⟩
example : tests check_0b36fc171dda_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
