import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第七条（节选）　鼓励单位和个人投资建设城市排水设施，支持相关新技术、新成果的推广和应用。
鼓励和支持措施的记录
-/
def check_50a753d7c8bd_7 : Rule :=
  ⟨"鼓励单位和个人投资建设城市排水设施，", ["支持"], "相关新技术、新成果的推广和应用"⟩
theorem rule_50a753d7c8bd_7 (e : Evidence) (f : String → Fact) :
    ((review check_50a753d7c8bd_7 e).1 = .recorded ↔
      check_50a753d7c8bd_7.verbs ≠ [] ∧ e.scope check_50a753d7c8bd_7.context = .yes ∧
      e.sameSubject check_50a753d7c8bd_7.subject = .yes ∧
      ∀ v ∈ check_50a753d7c8bd_7.verbs, e.measure v check_50a753d7c8bd_7.subject = .yes) ∧
    review check_50a753d7c8bd_7 {e with outcome := f} = ((review check_50a753d7c8bd_7 e).1, f check_50a753d7c8bd_7.subject) :=
  ⟨recorded_iff check_50a753d7c8bd_7 e, outcome_independent check_50a753d7c8bd_7 e f⟩
example : tests check_50a753d7c8bd_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第三条（节选）　本市行政区域内城市道路的规划、建设、养护、维修和路政管理应遵守国务院《城市道路管理条例》及本条例。
地方治理明确措施的记录
-/
def check_5263dfcf94ea_3 : Rule :=
  ⟨"本市行政区域内城市道路的规划、建设、养护、维修和路政管理应", ["遵守"], "国务院《城市道路管理条例》及本条例"⟩
theorem rule_5263dfcf94ea_3 (e : Evidence) (f : String → Fact) :
    ((review check_5263dfcf94ea_3 e).1 = .recorded ↔
      check_5263dfcf94ea_3.verbs ≠ [] ∧ e.scope check_5263dfcf94ea_3.context = .yes ∧
      e.sameSubject check_5263dfcf94ea_3.subject = .yes ∧
      ∀ v ∈ check_5263dfcf94ea_3.verbs, e.measure v check_5263dfcf94ea_3.subject = .yes) ∧
    review check_5263dfcf94ea_3 {e with outcome := f} = ((review check_5263dfcf94ea_3 e).1, f check_5263dfcf94ea_3.subject) :=
  ⟨recorded_iff check_5263dfcf94ea_3 e, outcome_independent check_5263dfcf94ea_3 e f⟩
example : tests check_5263dfcf94ea_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第六条（节选）　鼓励单位和个人投资建设和开办公共停车场，鼓励建设立体式停车场和利用地下空间建设停车场。
鼓励和支持措施的记录
-/
def check_3d742c8d7643_6 : Rule :=
  ⟨"鼓励单位和个人投资建设和开办公共停车场，", ["鼓励"], "建设立体式停车场和利用地下空间建设停车场"⟩
theorem rule_3d742c8d7643_6 (e : Evidence) (f : String → Fact) :
    ((review check_3d742c8d7643_6 e).1 = .recorded ↔
      check_3d742c8d7643_6.verbs ≠ [] ∧ e.scope check_3d742c8d7643_6.context = .yes ∧
      e.sameSubject check_3d742c8d7643_6.subject = .yes ∧
      ∀ v ∈ check_3d742c8d7643_6.verbs, e.measure v check_3d742c8d7643_6.subject = .yes) ∧
    review check_3d742c8d7643_6 {e with outcome := f} = ((review check_3d742c8d7643_6 e).1, f check_3d742c8d7643_6.subject) :=
  ⟨recorded_iff check_3d742c8d7643_6 e, outcome_independent check_3d742c8d7643_6 e f⟩
example : tests check_3d742c8d7643_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第九条（节选）　优先发展公共交通，积极推进绿色公交体系建设，完善公交线路，改善公交车和行人的道路通行条件，降低非公交类机动车使用强度，减少机动车排气污染。
地方治理明确措施的记录
-/
def check_bb0aee8de5a2_9 : Rule :=
  ⟨"优先发展公共交通，积极", ["推进"], "绿色公交体系建设"⟩
theorem rule_bb0aee8de5a2_9 (e : Evidence) (f : String → Fact) :
    ((review check_bb0aee8de5a2_9 e).1 = .recorded ↔
      check_bb0aee8de5a2_9.verbs ≠ [] ∧ e.scope check_bb0aee8de5a2_9.context = .yes ∧
      e.sameSubject check_bb0aee8de5a2_9.subject = .yes ∧
      ∀ v ∈ check_bb0aee8de5a2_9.verbs, e.measure v check_bb0aee8de5a2_9.subject = .yes) ∧
    review check_bb0aee8de5a2_9 {e with outcome := f} = ((review check_bb0aee8de5a2_9 e).1, f check_bb0aee8de5a2_9.subject) :=
  ⟨recorded_iff check_bb0aee8de5a2_9 e, outcome_independent check_bb0aee8de5a2_9 e f⟩
example : tests check_bb0aee8de5a2_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第六条（节选）　鼓励和支持防雷减灾的科学技术研究和开发，推广应用防雷科技研究成果，加强防雷标准化工作，提高防雷技术水平，开展防雷减灾科普宣传，增强全民防雷减灾意识。
地方治理明确措施的记录
-/
def check_4dbf274a3075_6 : Rule :=
  ⟨"鼓励和支持防雷减灾的科学技术研究和开发，推广应用防雷科技研究成果，", ["加强"], "防雷标准化工作"⟩
theorem rule_4dbf274a3075_6 (e : Evidence) (f : String → Fact) :
    ((review check_4dbf274a3075_6 e).1 = .recorded ↔
      check_4dbf274a3075_6.verbs ≠ [] ∧ e.scope check_4dbf274a3075_6.context = .yes ∧
      e.sameSubject check_4dbf274a3075_6.subject = .yes ∧
      ∀ v ∈ check_4dbf274a3075_6.verbs, e.measure v check_4dbf274a3075_6.subject = .yes) ∧
    review check_4dbf274a3075_6 {e with outcome := f} = ((review check_4dbf274a3075_6 e).1, f check_4dbf274a3075_6.subject) :=
  ⟨recorded_iff check_4dbf274a3075_6 e, outcome_independent check_4dbf274a3075_6 e f⟩
example : tests check_4dbf274a3075_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第十三条（节选）　高新区应健全企业和各项经济活动的配套服务体系。
地方治理明确措施的记录
-/
def check_e0ec2a3c178f_13 : Rule :=
  ⟨"高新区应", ["健全"], "企业和各项经济活动的配套服务体系"⟩
theorem rule_e0ec2a3c178f_13 (e : Evidence) (f : String → Fact) :
    ((review check_e0ec2a3c178f_13 e).1 = .recorded ↔
      check_e0ec2a3c178f_13.verbs ≠ [] ∧ e.scope check_e0ec2a3c178f_13.context = .yes ∧
      e.sameSubject check_e0ec2a3c178f_13.subject = .yes ∧
      ∀ v ∈ check_e0ec2a3c178f_13.verbs, e.measure v check_e0ec2a3c178f_13.subject = .yes) ∧
    review check_e0ec2a3c178f_13 {e with outcome := f} = ((review check_e0ec2a3c178f_13 e).1, f check_e0ec2a3c178f_13.subject) :=
  ⟨recorded_iff check_e0ec2a3c178f_13 e, outcome_independent check_e0ec2a3c178f_13 e f⟩
example : tests check_e0ec2a3c178f_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
