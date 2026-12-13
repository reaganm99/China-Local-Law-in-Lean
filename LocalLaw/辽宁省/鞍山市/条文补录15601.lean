import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十五条（节选）　鼓励节约用餐、科学分餐，提倡“光盘打包”和“公筷公勺”，少用或者不用一次性餐具。
地方行动与政策成效分开记录
-/
def check_b1296230f444_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "节约用餐、科学分餐，提倡“光盘打包”和“公筷公勺”，少用或者不用一次性餐具"⟩
theorem rule_b1296230f444_25 (e : Evidence) (f : String → Fact) :
    ((review check_b1296230f444_25 e).1 = .recorded ↔
      check_b1296230f444_25.verbs ≠ [] ∧ e.scope check_b1296230f444_25.context = .yes ∧
      e.sameSubject check_b1296230f444_25.subject = .yes ∧
      ∀ v ∈ check_b1296230f444_25.verbs, e.measure v check_b1296230f444_25.subject = .yes) ∧
    review check_b1296230f444_25 {e with outcome := f} = ((review check_b1296230f444_25 e).1, f check_b1296230f444_25.subject) :=
  ⟨recorded_iff check_b1296230f444_25 e, outcome_independent check_b1296230f444_25 e f⟩
example : tests check_b1296230f444_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第十条（节选）　建立健全社区、村党组织领导下的居（村）民委员会、业主委员会、物业服务企业议事协调机制，发挥所在社区的企业事业单位、社会组织、联系社区的有关部门等参与物业管理活动的积极性，促进和谐社区建设。
地方行动与政策成效分开记录
-/
def check_88c5a80c8c16_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区、村党组织领导下的居（村）民委员会、业主委员会、物业服务企业议事协调机制，发挥所在社区的企业事业单位、社会组织、联系社区的有关部门等参与物业管理活动的积极性，促进和谐社区建设"⟩
theorem rule_88c5a80c8c16_10 (e : Evidence) (f : String → Fact) :
    ((review check_88c5a80c8c16_10 e).1 = .recorded ↔
      check_88c5a80c8c16_10.verbs ≠ [] ∧ e.scope check_88c5a80c8c16_10.context = .yes ∧
      e.sameSubject check_88c5a80c8c16_10.subject = .yes ∧
      ∀ v ∈ check_88c5a80c8c16_10.verbs, e.measure v check_88c5a80c8c16_10.subject = .yes) ∧
    review check_88c5a80c8c16_10 {e with outcome := f} = ((review check_88c5a80c8c16_10 e).1, f check_88c5a80c8c16_10.subject) :=
  ⟨recorded_iff check_88c5a80c8c16_10 e, outcome_independent check_88c5a80c8c16_10 e f⟩
example : tests check_88c5a80c8c16_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十七条（节选）　建立健全矿业权人信用约束机制。
地方行动与政策成效分开记录
-/
def check_cab53316512f_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "矿业权人信用约束机制"⟩
theorem rule_cab53316512f_27 (e : Evidence) (f : String → Fact) :
    ((review check_cab53316512f_27 e).1 = .recorded ↔
      check_cab53316512f_27.verbs ≠ [] ∧ e.scope check_cab53316512f_27.context = .yes ∧
      e.sameSubject check_cab53316512f_27.subject = .yes ∧
      ∀ v ∈ check_cab53316512f_27.verbs, e.measure v check_cab53316512f_27.subject = .yes) ∧
    review check_cab53316512f_27 {e with outcome := f} = ((review check_cab53316512f_27 e).1, f check_cab53316512f_27.subject) :=
  ⟨recorded_iff check_cab53316512f_27 e, outcome_independent check_cab53316512f_27 e f⟩
example : tests check_cab53316512f_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十八条（节选）　开展科学技术扶贫，鼓励、引导科学技术资源和科学技术人员向贫困地区流动，并提供必要的生活和科研条件。
地方行动与政策成效分开记录
-/
def check_fa3276c16b72_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "科学技术扶贫，鼓励、引导科学技术资源和科学技术人员向贫困地区流动，并提供必要的生活和科研条件"⟩
theorem rule_fa3276c16b72_28 (e : Evidence) (f : String → Fact) :
    ((review check_fa3276c16b72_28 e).1 = .recorded ↔
      check_fa3276c16b72_28.verbs ≠ [] ∧ e.scope check_fa3276c16b72_28.context = .yes ∧
      e.sameSubject check_fa3276c16b72_28.subject = .yes ∧
      ∀ v ∈ check_fa3276c16b72_28.verbs, e.measure v check_fa3276c16b72_28.subject = .yes) ∧
    review check_fa3276c16b72_28 {e with outcome := f} = ((review check_fa3276c16b72_28 e).1, f check_fa3276c16b72_28.subject) :=
  ⟨recorded_iff check_fa3276c16b72_28 e, outcome_independent check_fa3276c16b72_28 e f⟩
example : tests check_fa3276c16b72_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十二条（节选）　建立高新区社会化、市场化的人才供求机制，广泛吸纳各类高素质的技术创新人才和经营管理人才。
地方行动与政策成效分开记录
-/
def check_6d29969ce931_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "高新区社会化、市场化的人才供求机制，广泛吸纳各类高素质的技术创新人才和经营管理人才"⟩
theorem rule_6d29969ce931_22 (e : Evidence) (f : String → Fact) :
    ((review check_6d29969ce931_22 e).1 = .recorded ↔
      check_6d29969ce931_22.verbs ≠ [] ∧ e.scope check_6d29969ce931_22.context = .yes ∧
      e.sameSubject check_6d29969ce931_22.subject = .yes ∧
      ∀ v ∈ check_6d29969ce931_22.verbs, e.measure v check_6d29969ce931_22.subject = .yes) ∧
    review check_6d29969ce931_22 {e with outcome := f} = ((review check_6d29969ce931_22 e).1, f check_6d29969ce931_22.subject) :=
  ⟨recorded_iff check_6d29969ce931_22 e, outcome_independent check_6d29969ce931_22 e f⟩
example : tests check_6d29969ce931_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
