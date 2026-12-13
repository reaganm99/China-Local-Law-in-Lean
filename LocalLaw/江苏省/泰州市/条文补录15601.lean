import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十三条（节选）　加快建设青年和人才友好型城市，完善青年人才专项政策，构建就业创业指导、配偶随迁安置、住房保障、医疗保障、子女入学等政策体系，吸引更多优秀青年人才在泰就业创业。
地方行动与政策成效分开记录
-/
def check_b18b82cdcd80_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "建设青年和人才友好型城市，完善青年人才专项政策，构建就业创业指导、配偶随迁安置、住房保障、医疗保障、子女入学等政策体系，吸引更多优秀青年人才在泰就业创业"⟩
theorem rule_b18b82cdcd80_43 (e : Evidence) (f : String → Fact) :
    ((review check_b18b82cdcd80_43 e).1 = .recorded ↔
      check_b18b82cdcd80_43.verbs ≠ [] ∧ e.scope check_b18b82cdcd80_43.context = .yes ∧
      e.sameSubject check_b18b82cdcd80_43.subject = .yes ∧
      ∀ v ∈ check_b18b82cdcd80_43.verbs, e.measure v check_b18b82cdcd80_43.subject = .yes) ∧
    review check_b18b82cdcd80_43 {e with outcome := f} = ((review check_b18b82cdcd80_43 e).1, f check_b18b82cdcd80_43.subject) :=
  ⟨recorded_iff check_b18b82cdcd80_43 e, outcome_independent check_b18b82cdcd80_43 e f⟩
example : tests check_b18b82cdcd80_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第五条（节选）　建立健全社区（村）党组织领导下村民委员会、居民委员会、业主委员会、业主、物业服务人等共同参与的议事协调机制，发挥社区（村）党组织在基层社会治理中的领导作用。
地方行动与政策成效分开记录
-/
def check_c919c7221288_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区（村）党组织领导下村民委员会、居民委员会、业主委员会、业主、物业服务人等共同参与的议事协调机制，发挥社区（村）党组织在基层社会治理中的领导作用"⟩
theorem rule_c919c7221288_5 (e : Evidence) (f : String → Fact) :
    ((review check_c919c7221288_5 e).1 = .recorded ↔
      check_c919c7221288_5.verbs ≠ [] ∧ e.scope check_c919c7221288_5.context = .yes ∧
      e.sameSubject check_c919c7221288_5.subject = .yes ∧
      ∀ v ∈ check_c919c7221288_5.verbs, e.measure v check_c919c7221288_5.subject = .yes) ∧
    review check_c919c7221288_5 {e with outcome := f} = ((review check_c919c7221288_5 e).1, f check_c919c7221288_5.subject) :=
  ⟨recorded_iff check_c919c7221288_5 e, outcome_independent check_c919c7221288_5 e f⟩
example : tests check_c919c7221288_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第二十五条（节选）　支持有条件的乡镇卫生院和社区卫生服务中心利用现有人员、设施、技术等资源设置护理院，支持在社区依法开设护理站，为居家老年人提供医疗护理、康复指导等服务。
地方行动与政策成效分开记录
-/
def check_7ba8c41acfe3_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "有条件的乡镇卫生院和社区卫生服务中心利用现有人员、设施、技术等资源设置护理院，支持在社区依法开设护理站，为居家老年人提供医疗护理、康复指导等服务"⟩
theorem rule_7ba8c41acfe3_25 (e : Evidence) (f : String → Fact) :
    ((review check_7ba8c41acfe3_25 e).1 = .recorded ↔
      check_7ba8c41acfe3_25.verbs ≠ [] ∧ e.scope check_7ba8c41acfe3_25.context = .yes ∧
      e.sameSubject check_7ba8c41acfe3_25.subject = .yes ∧
      ∀ v ∈ check_7ba8c41acfe3_25.verbs, e.measure v check_7ba8c41acfe3_25.subject = .yes) ∧
    review check_7ba8c41acfe3_25 {e with outcome := f} = ((review check_7ba8c41acfe3_25 e).1, f check_7ba8c41acfe3_25.subject) :=
  ⟨recorded_iff check_7ba8c41acfe3_25 e, outcome_independent check_7ba8c41acfe3_25 e f⟩
example : tests check_7ba8c41acfe3_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十六条（节选）　加强大气、水、土壤等污染防治标准的实施，推进生态环境保护和建设；
地方行动与政策成效分开记录
-/
def check_8b345bf64c37_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "大气、水、土壤等污染防治标准的实施，推进生态环境保护和建设"⟩
theorem rule_8b345bf64c37_26 (e : Evidence) (f : String → Fact) :
    ((review check_8b345bf64c37_26 e).1 = .recorded ↔
      check_8b345bf64c37_26.verbs ≠ [] ∧ e.scope check_8b345bf64c37_26.context = .yes ∧
      e.sameSubject check_8b345bf64c37_26.subject = .yes ∧
      ∀ v ∈ check_8b345bf64c37_26.verbs, e.measure v check_8b345bf64c37_26.subject = .yes) ∧
    review check_8b345bf64c37_26 {e with outcome := f} = ((review check_8b345bf64c37_26 e).1, f check_8b345bf64c37_26.subject) :=
  ⟨recorded_iff check_8b345bf64c37_26 e, outcome_independent check_8b345bf64c37_26 e f⟩
example : tests check_8b345bf64c37_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十一条（节选）　推广水生态健康养殖、工厂化池塘生态系统养殖、节水养殖等技术，减少养殖废水排放，降低水产养殖面源污染。
地方行动与政策成效分开记录
-/
def check_91529792f64c_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "水生态健康养殖、工厂化池塘生态系统养殖、节水养殖等技术，减少养殖废水排放，降低水产养殖面源污染"⟩
theorem rule_91529792f64c_21 (e : Evidence) (f : String → Fact) :
    ((review check_91529792f64c_21 e).1 = .recorded ↔
      check_91529792f64c_21.verbs ≠ [] ∧ e.scope check_91529792f64c_21.context = .yes ∧
      e.sameSubject check_91529792f64c_21.subject = .yes ∧
      ∀ v ∈ check_91529792f64c_21.verbs, e.measure v check_91529792f64c_21.subject = .yes) ∧
    review check_91529792f64c_21 {e with outcome := f} = ((review check_91529792f64c_21 e).1, f check_91529792f64c_21.subject) :=
  ⟨recorded_iff check_91529792f64c_21 e, outcome_independent check_91529792f64c_21 e f⟩
example : tests check_91529792f64c_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第五条（节选）　鼓励、支持社会力量开展消防公益宣传、火灾预防等志愿服务活动。
同一事项的两项地方行动记录
-/
def check_4aaa91f4290a_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会力量开展消防公益宣传、火灾预防等志愿服务活动"⟩
theorem rule_4aaa91f4290a_5 (e : Evidence) (f : String → Fact) :
    ((review check_4aaa91f4290a_5 e).1 = .recorded ↔
      check_4aaa91f4290a_5.verbs ≠ [] ∧ e.scope check_4aaa91f4290a_5.context = .yes ∧
      e.sameSubject check_4aaa91f4290a_5.subject = .yes ∧
      ∀ v ∈ check_4aaa91f4290a_5.verbs, e.measure v check_4aaa91f4290a_5.subject = .yes) ∧
    review check_4aaa91f4290a_5 {e with outcome := f} = ((review check_4aaa91f4290a_5 e).1, f check_4aaa91f4290a_5.subject) :=
  ⟨recorded_iff check_4aaa91f4290a_5 e, outcome_independent check_4aaa91f4290a_5 e f⟩
example : tests check_4aaa91f4290a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
