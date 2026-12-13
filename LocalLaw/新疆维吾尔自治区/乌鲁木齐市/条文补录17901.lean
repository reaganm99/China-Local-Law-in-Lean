import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第四条（节选）　管廊的建设和管理坚持政府主导、规划先行、市场参与、统筹建设、信息共享、安全运行、有偿使用的原则。
制度和政策行动的记录与成效分核
-/
def check_34e5a026d9a4_4 : Rule :=
  ⟨"管廊的建设和管理", ["坚持"], "政府主导、规划先行、市场参与、统筹建设、信息共享、安全运行、有偿使用的原则"⟩
theorem rule_34e5a026d9a4_4 (e : Evidence) (f : String → Fact) :
    ((review check_34e5a026d9a4_4 e).1 = .recorded ↔
      check_34e5a026d9a4_4.verbs ≠ [] ∧ e.scope check_34e5a026d9a4_4.context = .yes ∧
      e.sameSubject check_34e5a026d9a4_4.subject = .yes ∧
      ∀ v ∈ check_34e5a026d9a4_4.verbs, e.measure v check_34e5a026d9a4_4.subject = .yes) ∧
    review check_34e5a026d9a4_4 {e with outcome := f} = ((review check_34e5a026d9a4_4 e).1, f check_34e5a026d9a4_4.subject) :=
  ⟨recorded_iff check_34e5a026d9a4_4 e, outcome_independent check_34e5a026d9a4_4 e f⟩
example : tests check_34e5a026d9a4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十五条（节选）　城市公共排水设施实行有偿使用。
制度和政策行动的记录与成效分核
-/
def check_50a753d7c8bd_25 : Rule :=
  ⟨"城市公共排水设施", ["实行"], "有偿使用"⟩
theorem rule_50a753d7c8bd_25 (e : Evidence) (f : String → Fact) :
    ((review check_50a753d7c8bd_25 e).1 = .recorded ↔
      check_50a753d7c8bd_25.verbs ≠ [] ∧ e.scope check_50a753d7c8bd_25.context = .yes ∧
      e.sameSubject check_50a753d7c8bd_25.subject = .yes ∧
      ∀ v ∈ check_50a753d7c8bd_25.verbs, e.measure v check_50a753d7c8bd_25.subject = .yes) ∧
    review check_50a753d7c8bd_25 {e with outcome := f} = ((review check_50a753d7c8bd_25 e).1, f check_50a753d7c8bd_25.subject) :=
  ⟨recorded_iff check_50a753d7c8bd_25 e, outcome_independent check_50a753d7c8bd_25 e f⟩
example : tests check_50a753d7c8bd_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第六条（节选）　市城市道路行政主管部门应按照管养分开的原则，组织做好对城市道路养护和维修，加强工程质量的监督检查，保障城市道路完好。
制度和政策行动的记录与成效分核
-/
def check_5263dfcf94ea_6 : Rule :=
  ⟨"市城市道路行政主管部门应按照管养分开的原则，组织做好对城市道路养护和维修，", ["加强"], "工程质量的监督检查，保障城市道路完好"⟩
theorem rule_5263dfcf94ea_6 (e : Evidence) (f : String → Fact) :
    ((review check_5263dfcf94ea_6 e).1 = .recorded ↔
      check_5263dfcf94ea_6.verbs ≠ [] ∧ e.scope check_5263dfcf94ea_6.context = .yes ∧
      e.sameSubject check_5263dfcf94ea_6.subject = .yes ∧
      ∀ v ∈ check_5263dfcf94ea_6.verbs, e.measure v check_5263dfcf94ea_6.subject = .yes) ∧
    review check_5263dfcf94ea_6 {e with outcome := f} = ((review check_5263dfcf94ea_6 e).1, f check_5263dfcf94ea_6.subject) :=
  ⟨recorded_iff check_5263dfcf94ea_6 e, outcome_independent check_5263dfcf94ea_6 e f⟩
example : tests check_5263dfcf94ea_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第五条（节选）　巡游车运价实行政府定价或者政府指导价，市交通运输主管部门会同市发展和改革部门建立巡游车运价动态调整机制。
制度和政策行动的记录与成效分核
-/
def check_1593c14a785c_5 : Rule :=
  ⟨"巡游车运价", ["实行"], "政府定价或者政府指导价，市交通运输主管部门会同市发展和改革部门建立巡游车运价动态调整机制"⟩
theorem rule_1593c14a785c_5 (e : Evidence) (f : String → Fact) :
    ((review check_1593c14a785c_5 e).1 = .recorded ↔
      check_1593c14a785c_5.verbs ≠ [] ∧ e.scope check_1593c14a785c_5.context = .yes ∧
      e.sameSubject check_1593c14a785c_5.subject = .yes ∧
      ∀ v ∈ check_1593c14a785c_5.verbs, e.measure v check_1593c14a785c_5.subject = .yes) ∧
    review check_1593c14a785c_5 {e with outcome := f} = ((review check_1593c14a785c_5 e).1, f check_1593c14a785c_5.subject) :=
  ⟨recorded_iff check_1593c14a785c_5 e, outcome_independent check_1593c14a785c_5 e f⟩
example : tests check_1593c14a785c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第五条（节选）　促进高新技术企业与高等院校、科研院所的结合，推进研究、开发、中试、生产、经营一体化；
制度和政策行动的记录与成效分核
-/
def check_e0ec2a3c178f_5 : Rule :=
  ⟨"促进高新技术企业与高等院校、科研院所的结合，", ["推进"], "研究、开发、中试、生产、经营一体化"⟩
theorem rule_e0ec2a3c178f_5 (e : Evidence) (f : String → Fact) :
    ((review check_e0ec2a3c178f_5 e).1 = .recorded ↔
      check_e0ec2a3c178f_5.verbs ≠ [] ∧ e.scope check_e0ec2a3c178f_5.context = .yes ∧
      e.sameSubject check_e0ec2a3c178f_5.subject = .yes ∧
      ∀ v ∈ check_e0ec2a3c178f_5.verbs, e.measure v check_e0ec2a3c178f_5.subject = .yes) ∧
    review check_e0ec2a3c178f_5 {e with outcome := f} = ((review check_e0ec2a3c178f_5 e).1, f check_e0ec2a3c178f_5.subject) :=
  ⟨recorded_iff check_e0ec2a3c178f_5 e, outcome_independent check_e0ec2a3c178f_5 e f⟩
example : tests check_e0ec2a3c178f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第十四条（节选）　高新区应依法设立风险投资机构，建立风险投资基金，推进高新技术成果的转化和产业发展。
制度和政策行动的记录与成效分核
-/
def check_e0ec2a3c178f_14 : Rule :=
  ⟨"高新区应依法", ["设立"], "风险投资机构，建立风险投资基金，推进高新技术成果的转化和产业发展"⟩
theorem rule_e0ec2a3c178f_14 (e : Evidence) (f : String → Fact) :
    ((review check_e0ec2a3c178f_14 e).1 = .recorded ↔
      check_e0ec2a3c178f_14.verbs ≠ [] ∧ e.scope check_e0ec2a3c178f_14.context = .yes ∧
      e.sameSubject check_e0ec2a3c178f_14.subject = .yes ∧
      ∀ v ∈ check_e0ec2a3c178f_14.verbs, e.measure v check_e0ec2a3c178f_14.subject = .yes) ∧
    review check_e0ec2a3c178f_14 {e with outcome := f} = ((review check_e0ec2a3c178f_14 e).1, f check_e0ec2a3c178f_14.subject) :=
  ⟨recorded_iff check_e0ec2a3c178f_14 e, outcome_independent check_e0ec2a3c178f_14 e f⟩
example : tests check_e0ec2a3c178f_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
