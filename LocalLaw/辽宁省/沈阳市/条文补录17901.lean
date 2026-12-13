import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第八条（节选）　保护公共汽车客运职工的合法权益，建立职工工资保障机制和工资正常增长机制，确保职工收入与本市经济社会发展水平相适应。
制度和政策行动的记录与成效分核
-/
def check_d2495461dbe2_8 : Rule :=
  ⟨"保护公共汽车客运职工的合法权益，", ["建立"], "职工工资保障机制和工资正常增长机制，确保职工收入与本市经济社会发展水平相适应"⟩
theorem rule_d2495461dbe2_8 (e : Evidence) (f : String → Fact) :
    ((review check_d2495461dbe2_8 e).1 = .recorded ↔
      check_d2495461dbe2_8.verbs ≠ [] ∧ e.scope check_d2495461dbe2_8.context = .yes ∧
      e.sameSubject check_d2495461dbe2_8.subject = .yes ∧
      ∀ v ∈ check_d2495461dbe2_8.verbs, e.measure v check_d2495461dbe2_8.subject = .yes) ∧
    review check_d2495461dbe2_8 {e with outcome := f} = ((review check_d2495461dbe2_8 e).1, f check_d2495461dbe2_8.subject) :=
  ⟨recorded_iff check_d2495461dbe2_8 e, outcome_independent check_d2495461dbe2_8 e f⟩
example : tests check_d2495461dbe2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十四条（节选）　市城建档案馆和区、县（市）城建档案馆（室）统筹传统载体城建档案数字化，推进建筑信息模型技术在城建档案管理工作中的应用，建设数字档案馆，为社会提供城市建设基础数据。
制度和政策行动的记录与成效分核
-/
def check_0567c9cbefc0_34 : Rule :=
  ⟨"市城建档案馆和区、县（市）城建档案馆（室）统筹传统载体城建档案数字化，", ["推进"], "建筑信息模型技术在城建档案管理工作中的应用，建设数字档案馆，为社会提供城市建设基础数据"⟩
theorem rule_0567c9cbefc0_34 (e : Evidence) (f : String → Fact) :
    ((review check_0567c9cbefc0_34 e).1 = .recorded ↔
      check_0567c9cbefc0_34.verbs ≠ [] ∧ e.scope check_0567c9cbefc0_34.context = .yes ∧
      e.sameSubject check_0567c9cbefc0_34.subject = .yes ∧
      ∀ v ∈ check_0567c9cbefc0_34.verbs, e.measure v check_0567c9cbefc0_34.subject = .yes) ∧
    review check_0567c9cbefc0_34 {e with outcome := f} = ((review check_0567c9cbefc0_34 e).1, f check_0567c9cbefc0_34.subject) :=
  ⟨recorded_iff check_0567c9cbefc0_34 e, outcome_independent check_0567c9cbefc0_34 e f⟩
example : tests check_0567c9cbefc0_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十五条（节选）　城市道路施工，实行工程质量监督制度。
制度和政策行动的记录与成效分核
-/
def check_986a460e49dd_15 : Rule :=
  ⟨"城市道路施工，", ["实行"], "工程质量监督制度"⟩
theorem rule_986a460e49dd_15 (e : Evidence) (f : String → Fact) :
    ((review check_986a460e49dd_15 e).1 = .recorded ↔
      check_986a460e49dd_15.verbs ≠ [] ∧ e.scope check_986a460e49dd_15.context = .yes ∧
      e.sameSubject check_986a460e49dd_15.subject = .yes ∧
      ∀ v ∈ check_986a460e49dd_15.verbs, e.measure v check_986a460e49dd_15.subject = .yes) ∧
    review check_986a460e49dd_15 {e with outcome := f} = ((review check_986a460e49dd_15 e).1, f check_986a460e49dd_15.subject) :=
  ⟨recorded_iff check_986a460e49dd_15 e, outcome_independent check_986a460e49dd_15 e f⟩
example : tests check_986a460e49dd_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第九条（节选）　居家养老服务坚持政府主导、社会参与、家庭尽责、市场运作、保障基本、就近便利的原则。
制度和政策行动的记录与成效分核
-/
def check_cc39fc899056_9 : Rule :=
  ⟨"居家养老服务", ["坚持"], "政府主导、社会参与、家庭尽责、市场运作、保障基本、就近便利的原则"⟩
theorem rule_cc39fc899056_9 (e : Evidence) (f : String → Fact) :
    ((review check_cc39fc899056_9 e).1 = .recorded ↔
      check_cc39fc899056_9.verbs ≠ [] ∧ e.scope check_cc39fc899056_9.context = .yes ∧
      e.sameSubject check_cc39fc899056_9.subject = .yes ∧
      ∀ v ∈ check_cc39fc899056_9.verbs, e.measure v check_cc39fc899056_9.subject = .yes) ∧
    review check_cc39fc899056_9 {e with outcome := f} = ((review check_cc39fc899056_9 e).1, f check_cc39fc899056_9.subject) :=
  ⟨recorded_iff check_cc39fc899056_9 e, outcome_independent check_cc39fc899056_9 e f⟩
example : tests check_cc39fc899056_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四条（节选）　坚持党对志愿服务工作的领导，发挥共产党员、共青团员在志愿服务活动中的先锋模范作用，大力推动志愿服务事业制度化、常态化发展，支持志愿者、志愿服务组织广泛开展志愿服务活动，促进精神文明建设和社会治理创新，满足人民群众日益增长的社会服务需求。
制度和政策行动的记录与成效分核
-/
def check_f4a13763b3db_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "党对志愿服务工作的领导，发挥共产党员、共青团员在志愿服务活动中的先锋模范作用，大力推动志愿服务事业制度化、常态化发展，支持志愿者、志愿服务组织广泛开展志愿服务活动，促进精神文明建设和社会治理创新，满足人民群众日益增长的社会服务需求"⟩
theorem rule_f4a13763b3db_4 (e : Evidence) (f : String → Fact) :
    ((review check_f4a13763b3db_4 e).1 = .recorded ↔
      check_f4a13763b3db_4.verbs ≠ [] ∧ e.scope check_f4a13763b3db_4.context = .yes ∧
      e.sameSubject check_f4a13763b3db_4.subject = .yes ∧
      ∀ v ∈ check_f4a13763b3db_4.verbs, e.measure v check_f4a13763b3db_4.subject = .yes) ∧
    review check_f4a13763b3db_4 {e with outcome := f} = ((review check_f4a13763b3db_4 e).1, f check_f4a13763b3db_4.subject) :=
  ⟨recorded_iff check_f4a13763b3db_4 e, outcome_independent check_f4a13763b3db_4 e f⟩
example : tests check_f4a13763b3db_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第六条（节选）　文明行为促进工作坚持党委统一领导、政府组织实施、部门各负其责、基层组织落实、社会协同推进、群众共同参与的原则。
制度和政策行动的记录与成效分核
-/
def check_4d4d502c67ce_6 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导、政府组织实施、部门各负其责、基层组织落实、社会协同推进、群众共同参与的原则"⟩
theorem rule_4d4d502c67ce_6 (e : Evidence) (f : String → Fact) :
    ((review check_4d4d502c67ce_6 e).1 = .recorded ↔
      check_4d4d502c67ce_6.verbs ≠ [] ∧ e.scope check_4d4d502c67ce_6.context = .yes ∧
      e.sameSubject check_4d4d502c67ce_6.subject = .yes ∧
      ∀ v ∈ check_4d4d502c67ce_6.verbs, e.measure v check_4d4d502c67ce_6.subject = .yes) ∧
    review check_4d4d502c67ce_6 {e with outcome := f} = ((review check_4d4d502c67ce_6 e).1, f check_4d4d502c67ce_6.subject) :=
  ⟨recorded_iff check_4d4d502c67ce_6 e, outcome_independent check_4d4d502c67ce_6 e f⟩
example : tests check_4d4d502c67ce_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第八条（节选）　本市农村地区生活垃圾的管理，实行村收集、乡（镇）转运、县（市）处置的基本制度。
制度和政策行动的记录与成效分核
-/
def check_06c0477e609c_8 : Rule :=
  ⟨"本市农村地区生活垃圾的管理，", ["实行"], "村收集、乡（镇）转运、县（市）处置的基本制度"⟩
theorem rule_06c0477e609c_8 (e : Evidence) (f : String → Fact) :
    ((review check_06c0477e609c_8 e).1 = .recorded ↔
      check_06c0477e609c_8.verbs ≠ [] ∧ e.scope check_06c0477e609c_8.context = .yes ∧
      e.sameSubject check_06c0477e609c_8.subject = .yes ∧
      ∀ v ∈ check_06c0477e609c_8.verbs, e.measure v check_06c0477e609c_8.subject = .yes) ∧
    review check_06c0477e609c_8 {e with outcome := f} = ((review check_06c0477e609c_8 e).1, f check_06c0477e609c_8.subject) :=
  ⟨recorded_iff check_06c0477e609c_8 e, outcome_independent check_06c0477e609c_8 e f⟩
example : tests check_06c0477e609c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第十二条（节选）　普及科学技术是全社会的共同责任，社会各界均应积极参加和支持开展科普工作。
制度和政策行动的记录与成效分核
-/
def check_8911e70accc4_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["普及"], "科学技术是全社会的共同责任，社会各界均应积极参加和支持开展科普工作"⟩
theorem rule_8911e70accc4_12 (e : Evidence) (f : String → Fact) :
    ((review check_8911e70accc4_12 e).1 = .recorded ↔
      check_8911e70accc4_12.verbs ≠ [] ∧ e.scope check_8911e70accc4_12.context = .yes ∧
      e.sameSubject check_8911e70accc4_12.subject = .yes ∧
      ∀ v ∈ check_8911e70accc4_12.verbs, e.measure v check_8911e70accc4_12.subject = .yes) ∧
    review check_8911e70accc4_12 {e with outcome := f} = ((review check_8911e70accc4_12 e).1, f check_8911e70accc4_12.subject) :=
  ⟨recorded_iff check_8911e70accc4_12 e, outcome_independent check_8911e70accc4_12 e f⟩
example : tests check_8911e70accc4_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第四条（节选）　耕地质量保护遵循政府主导、多方参与、科学规划、合理利用、严格保护、综合治理的原则。
制度和政策行动的记录与成效分核
-/
def check_cc8bf1ee6755_4 : Rule :=
  ⟨"耕地质量保护", ["遵循"], "政府主导、多方参与、科学规划、合理利用、严格保护、综合治理的原则"⟩
theorem rule_cc8bf1ee6755_4 (e : Evidence) (f : String → Fact) :
    ((review check_cc8bf1ee6755_4 e).1 = .recorded ↔
      check_cc8bf1ee6755_4.verbs ≠ [] ∧ e.scope check_cc8bf1ee6755_4.context = .yes ∧
      e.sameSubject check_cc8bf1ee6755_4.subject = .yes ∧
      ∀ v ∈ check_cc8bf1ee6755_4.verbs, e.measure v check_cc8bf1ee6755_4.subject = .yes) ∧
    review check_cc8bf1ee6755_4 {e with outcome := f} = ((review check_cc8bf1ee6755_4 e).1, f check_cc8bf1ee6755_4.subject) :=
  ⟨recorded_iff check_cc8bf1ee6755_4 e, outcome_independent check_cc8bf1ee6755_4 e f⟩
example : tests check_cc8bf1ee6755_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
