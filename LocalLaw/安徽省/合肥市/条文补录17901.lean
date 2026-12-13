import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第四条（节选）　三河历史文化名镇实行分区保护。
制度和政策行动的记录与成效分核
-/
def check_bc246a44de47_4 : Rule :=
  ⟨"三河历史文化名镇", ["实行"], "分区保护"⟩
theorem rule_bc246a44de47_4 (e : Evidence) (f : String → Fact) :
    ((review check_bc246a44de47_4 e).1 = .recorded ↔
      check_bc246a44de47_4.verbs ≠ [] ∧ e.scope check_bc246a44de47_4.context = .yes ∧
      e.sameSubject check_bc246a44de47_4.subject = .yes ∧
      ∀ v ∈ check_bc246a44de47_4.verbs, e.measure v check_bc246a44de47_4.subject = .yes) ∧
    review check_bc246a44de47_4 {e with outcome := f} = ((review check_bc246a44de47_4 e).1, f check_bc246a44de47_4.subject) :=
  ⟨recorded_iff check_bc246a44de47_4 e, outcome_independent check_bc246a44de47_4 e f⟩
example : tests check_bc246a44de47_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第九条（节选）　养犬管理按照重点管理区域和一般管理区域实行分区域管理，重点管理区域由市公安机关会同市城市管理部门向社会公布。
制度和政策行动的记录与成效分核
-/
def check_0ed234e1bec3_9 : Rule :=
  ⟨"养犬管理按照重点管理区域和一般管理区域", ["实行"], "分区域管理，重点管理区域由市公安机关会同市城市管理部门向社会公布"⟩
theorem rule_0ed234e1bec3_9 (e : Evidence) (f : String → Fact) :
    ((review check_0ed234e1bec3_9 e).1 = .recorded ↔
      check_0ed234e1bec3_9.verbs ≠ [] ∧ e.scope check_0ed234e1bec3_9.context = .yes ∧
      e.sameSubject check_0ed234e1bec3_9.subject = .yes ∧
      ∀ v ∈ check_0ed234e1bec3_9.verbs, e.measure v check_0ed234e1bec3_9.subject = .yes) ∧
    review check_0ed234e1bec3_9 {e with outcome := f} = ((review check_0ed234e1bec3_9 e).1, f check_0ed234e1bec3_9.subject) :=
  ⟨recorded_iff check_0ed234e1bec3_9 e, outcome_independent check_0ed234e1bec3_9 e f⟩
example : tests check_0ed234e1bec3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三条（节选）　城市供水坚持合理开发水源和计划用水、节约用水相结合，保障供水与确保水质相结合的原则，优先保障城市生活用水。
制度和政策行动的记录与成效分核
-/
def check_26073ceee461_3 : Rule :=
  ⟨"城市供水", ["坚持"], "合理开发水源和计划用水、节约用水相结合，保障供水与确保水质相结合的原则，优先保障城市生活用水"⟩
theorem rule_26073ceee461_3 (e : Evidence) (f : String → Fact) :
    ((review check_26073ceee461_3 e).1 = .recorded ↔
      check_26073ceee461_3.verbs ≠ [] ∧ e.scope check_26073ceee461_3.context = .yes ∧
      e.sameSubject check_26073ceee461_3.subject = .yes ∧
      ∀ v ∈ check_26073ceee461_3.verbs, e.measure v check_26073ceee461_3.subject = .yes) ∧
    review check_26073ceee461_3 {e with outcome := f} = ((review check_26073ceee461_3 e).1, f check_26073ceee461_3.subject) :=
  ⟨recorded_iff check_26073ceee461_3 e, outcome_independent check_26073ceee461_3 e f⟩
example : tests check_26073ceee461_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第三条（节选）　志愿服务活动以关爱他人、关爱社会、关爱自然为主要内容，遵循自愿、平等、诚信、合法和节俭、非营利性的原则。
制度和政策行动的记录与成效分核
-/
def check_badc40058ed6_3 : Rule :=
  ⟨"志愿服务活动以关爱他人、关爱社会、关爱自然为主要内容，", ["遵循"], "自愿、平等、诚信、合法和节俭、非营利性的原则"⟩
theorem rule_badc40058ed6_3 (e : Evidence) (f : String → Fact) :
    ((review check_badc40058ed6_3 e).1 = .recorded ↔
      check_badc40058ed6_3.verbs ≠ [] ∧ e.scope check_badc40058ed6_3.context = .yes ∧
      e.sameSubject check_badc40058ed6_3.subject = .yes ∧
      ∀ v ∈ check_badc40058ed6_3.verbs, e.measure v check_badc40058ed6_3.subject = .yes) ∧
    review check_badc40058ed6_3 {e with outcome := f} = ((review check_badc40058ed6_3 e).1, f check_badc40058ed6_3.subject) :=
  ⟨recorded_iff check_badc40058ed6_3 e, outcome_independent check_badc40058ed6_3 e f⟩
example : tests check_badc40058ed6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第四条（节选）　社会治安综合治理坚持打击和防范并举，治标和治本兼顾，重在治本的方针；
制度和政策行动的记录与成效分核
-/
def check_4938627d94e0_4 : Rule :=
  ⟨"社会治安综合治理", ["坚持"], "打击和防范并举，治标和治本兼顾，重在治本的方针"⟩
theorem rule_4938627d94e0_4 (e : Evidence) (f : String → Fact) :
    ((review check_4938627d94e0_4 e).1 = .recorded ↔
      check_4938627d94e0_4.verbs ≠ [] ∧ e.scope check_4938627d94e0_4.context = .yes ∧
      e.sameSubject check_4938627d94e0_4.subject = .yes ∧
      ∀ v ∈ check_4938627d94e0_4.verbs, e.measure v check_4938627d94e0_4.subject = .yes) ∧
    review check_4938627d94e0_4 {e with outcome := f} = ((review check_4938627d94e0_4 e).1, f check_4938627d94e0_4.subject) :=
  ⟨recorded_iff check_4938627d94e0_4 e, outcome_independent check_4938627d94e0_4 e f⟩
example : tests check_4938627d94e0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十一条（节选）　市长、县长、区长、乡长、镇长对辖区内的社会治安综合治理工作负全面责任，实行目标管理责任制。
制度和政策行动的记录与成效分核
-/
def check_4938627d94e0_11 : Rule :=
  ⟨"市长、县长、区长、乡长、镇长对辖区内的社会治安综合治理工作负全面责任，", ["实行"], "目标管理责任制"⟩
theorem rule_4938627d94e0_11 (e : Evidence) (f : String → Fact) :
    ((review check_4938627d94e0_11 e).1 = .recorded ↔
      check_4938627d94e0_11.verbs ≠ [] ∧ e.scope check_4938627d94e0_11.context = .yes ∧
      e.sameSubject check_4938627d94e0_11.subject = .yes ∧
      ∀ v ∈ check_4938627d94e0_11.verbs, e.measure v check_4938627d94e0_11.subject = .yes) ∧
    review check_4938627d94e0_11 {e with outcome := f} = ((review check_4938627d94e0_11 e).1, f check_4938627d94e0_11.subject) :=
  ⟨recorded_iff check_4938627d94e0_11 e, outcome_independent check_4938627d94e0_11 e f⟩
example : tests check_4938627d94e0_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三条（节选）　坚持把创新驱动作为全市发展主导战略，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，构建以应用基础研究、技术创新、成果转化、产业创新、人才支撑、科技金融、知识产权为重点的全过程创新生态链。
制度和政策行动的记录与成效分核
-/
def check_9f4cb42d018c_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "把创新驱动作为全市发展主导战略，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，构建以应用基础研究、技术创新、成果转化、产业创新、人才支撑、科技金融、知识产权为重点的全过程创新生态链"⟩
theorem rule_9f4cb42d018c_3 (e : Evidence) (f : String → Fact) :
    ((review check_9f4cb42d018c_3 e).1 = .recorded ↔
      check_9f4cb42d018c_3.verbs ≠ [] ∧ e.scope check_9f4cb42d018c_3.context = .yes ∧
      e.sameSubject check_9f4cb42d018c_3.subject = .yes ∧
      ∀ v ∈ check_9f4cb42d018c_3.verbs, e.measure v check_9f4cb42d018c_3.subject = .yes) ∧
    review check_9f4cb42d018c_3 {e with outcome := f} = ((review check_9f4cb42d018c_3 e).1, f check_9f4cb42d018c_3.subject) :=
  ⟨recorded_iff check_9f4cb42d018c_3 e, outcome_independent check_9f4cb42d018c_3 e f⟩
example : tests check_9f4cb42d018c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第二十二条（节选）　本市互联网租赁非机动车实行总量控制。
制度和政策行动的记录与成效分核
-/
def check_a761f4bb454d_22 : Rule :=
  ⟨"本市互联网租赁非机动车", ["实行"], "总量控制"⟩
theorem rule_a761f4bb454d_22 (e : Evidence) (f : String → Fact) :
    ((review check_a761f4bb454d_22 e).1 = .recorded ↔
      check_a761f4bb454d_22.verbs ≠ [] ∧ e.scope check_a761f4bb454d_22.context = .yes ∧
      e.sameSubject check_a761f4bb454d_22.subject = .yes ∧
      ∀ v ∈ check_a761f4bb454d_22.verbs, e.measure v check_a761f4bb454d_22.subject = .yes) ∧
    review check_a761f4bb454d_22 {e with outcome := f} = ((review check_a761f4bb454d_22 e).1, f check_a761f4bb454d_22.subject) :=
  ⟨recorded_iff check_a761f4bb454d_22 e, outcome_independent check_a761f4bb454d_22 e f⟩
example : tests check_a761f4bb454d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
