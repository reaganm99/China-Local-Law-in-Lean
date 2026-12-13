import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第七条（节选）　加强对城市及其周边地区的山坡林地、河湖水系、湿地等自然生态区域的保护，构建城市绿化生态系统。
地方行动与政策成效分开记录
-/
def check_b01603cd0151_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对城市及其周边地区的山坡林地、河湖水系、湿地等自然生态区域的保护，构建城市绿化生态系统"⟩
theorem rule_b01603cd0151_7 (e : Evidence) (f : String → Fact) :
    ((review check_b01603cd0151_7 e).1 = .recorded ↔
      check_b01603cd0151_7.verbs ≠ [] ∧ e.scope check_b01603cd0151_7.context = .yes ∧
      e.sameSubject check_b01603cd0151_7.subject = .yes ∧
      ∀ v ∈ check_b01603cd0151_7.verbs, e.measure v check_b01603cd0151_7.subject = .yes) ∧
    review check_b01603cd0151_7 {e with outcome := f} = ((review check_b01603cd0151_7 e).1, f check_b01603cd0151_7.subject) :=
  ⟨recorded_iff check_b01603cd0151_7 e, outcome_independent check_b01603cd0151_7 e f⟩
example : tests check_b01603cd0151_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第六条（节选）　鼓励有条件的高等院校开展技术经理人学历教育，建立联合培育、定向培育机制。
地方行动与政策成效分开记录
-/
def check_efe234ed0d7d_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有条件的高等院校开展技术经理人学历教育，建立联合培育、定向培育机制"⟩
theorem rule_efe234ed0d7d_6 (e : Evidence) (f : String → Fact) :
    ((review check_efe234ed0d7d_6 e).1 = .recorded ↔
      check_efe234ed0d7d_6.verbs ≠ [] ∧ e.scope check_efe234ed0d7d_6.context = .yes ∧
      e.sameSubject check_efe234ed0d7d_6.subject = .yes ∧
      ∀ v ∈ check_efe234ed0d7d_6.verbs, e.measure v check_efe234ed0d7d_6.subject = .yes) ∧
    review check_efe234ed0d7d_6 {e with outcome := f} = ((review check_efe234ed0d7d_6 e).1, f check_efe234ed0d7d_6.subject) :=
  ⟨recorded_iff check_efe234ed0d7d_6 e, outcome_independent check_efe234ed0d7d_6 e f⟩
example : tests check_efe234ed0d7d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第十九条（节选）　推动建立跨区域技术经理人联合培育和互认机制，加强技术经理人交流合作，推进科技成果跨区域转化。
地方行动与政策成效分开记录
-/
def check_efe234ed0d7d_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立跨区域技术经理人联合培育和互认机制，加强技术经理人交流合作，推进科技成果跨区域转化"⟩
theorem rule_efe234ed0d7d_19 (e : Evidence) (f : String → Fact) :
    ((review check_efe234ed0d7d_19 e).1 = .recorded ↔
      check_efe234ed0d7d_19.verbs ≠ [] ∧ e.scope check_efe234ed0d7d_19.context = .yes ∧
      e.sameSubject check_efe234ed0d7d_19.subject = .yes ∧
      ∀ v ∈ check_efe234ed0d7d_19.verbs, e.measure v check_efe234ed0d7d_19.subject = .yes) ∧
    review check_efe234ed0d7d_19 {e with outcome := f} = ((review check_efe234ed0d7d_19 e).1, f check_efe234ed0d7d_19.subject) :=
  ⟨recorded_iff check_efe234ed0d7d_19 e, outcome_independent check_efe234ed0d7d_19 e f⟩
example : tests check_efe234ed0d7d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十七条（节选）　建立科学、合理、经济的环城公园水体补水机制。
地方行动与政策成效分开记录
-/
def check_f0ff3d26269a_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "科学、合理、经济的环城公园水体补水机制"⟩
theorem rule_f0ff3d26269a_17 (e : Evidence) (f : String → Fact) :
    ((review check_f0ff3d26269a_17 e).1 = .recorded ↔
      check_f0ff3d26269a_17.verbs ≠ [] ∧ e.scope check_f0ff3d26269a_17.context = .yes ∧
      e.sameSubject check_f0ff3d26269a_17.subject = .yes ∧
      ∀ v ∈ check_f0ff3d26269a_17.verbs, e.measure v check_f0ff3d26269a_17.subject = .yes) ∧
    review check_f0ff3d26269a_17 {e with outcome := f} = ((review check_f0ff3d26269a_17 e).1, f check_f0ff3d26269a_17.subject) :=
  ⟨recorded_iff check_f0ff3d26269a_17 e, outcome_independent check_f0ff3d26269a_17 e f⟩
example : tests check_f0ff3d26269a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十条（节选）　国家机关、社会团体、学校和企业事业单位设立社会治安综合治理领导小组，主要负责人任组长，确定保卫组织或其他工作部门为办事机构，并配备专职或兼职人员处理日常工作。
地方行动与政策成效分开记录
-/
def check_4938627d94e0_10 : Rule :=
  ⟨"国家机关、社会团体、学校和企业事业单位", ["设立"], "社会治安综合治理领导小组，主要负责人任组长，确定保卫组织或其他工作部门为办事机构，并配备专职或兼职人员处理日常工作"⟩
theorem rule_4938627d94e0_10 (e : Evidence) (f : String → Fact) :
    ((review check_4938627d94e0_10 e).1 = .recorded ↔
      check_4938627d94e0_10.verbs ≠ [] ∧ e.scope check_4938627d94e0_10.context = .yes ∧
      e.sameSubject check_4938627d94e0_10.subject = .yes ∧
      ∀ v ∈ check_4938627d94e0_10.verbs, e.measure v check_4938627d94e0_10.subject = .yes) ∧
    review check_4938627d94e0_10 {e with outcome := f} = ((review check_4938627d94e0_10 e).1, f check_4938627d94e0_10.subject) :=
  ⟨recorded_iff check_4938627d94e0_10 e, outcome_independent check_4938627d94e0_10 e f⟩
example : tests check_4938627d94e0_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十八条（节选）　市、县、区社会治安综合治理委员会设立见义勇为奖励基金会，对在维护社会治安中见义勇为的公民给予奖励。
地方行动与政策成效分开记录
-/
def check_4938627d94e0_18 : Rule :=
  ⟨"市、县、区社会治安综合治理委员会", ["设立"], "见义勇为奖励基金会，对在维护社会治安中见义勇为的公民给予奖励"⟩
theorem rule_4938627d94e0_18 (e : Evidence) (f : String → Fact) :
    ((review check_4938627d94e0_18 e).1 = .recorded ↔
      check_4938627d94e0_18.verbs ≠ [] ∧ e.scope check_4938627d94e0_18.context = .yes ∧
      e.sameSubject check_4938627d94e0_18.subject = .yes ∧
      ∀ v ∈ check_4938627d94e0_18.verbs, e.measure v check_4938627d94e0_18.subject = .yes) ∧
    review check_4938627d94e0_18 {e with outcome := f} = ((review check_4938627d94e0_18 e).1, f check_4938627d94e0_18.subject) :=
  ⟨recorded_iff check_4938627d94e0_18 e, outcome_independent check_4938627d94e0_18 e f⟩
example : tests check_4938627d94e0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第七条（节选）　倡导绿色生活方式与行为节能，鼓励社会公众积极参与绿色建筑相关活动，监督绿色建筑活动中的违法行为。
地方行动与政策成效分开记录
-/
def check_70211215ceab_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导"], "绿色生活方式与行为节能，鼓励社会公众积极参与绿色建筑相关活动，监督绿色建筑活动中的违法行为"⟩
theorem rule_70211215ceab_7 (e : Evidence) (f : String → Fact) :
    ((review check_70211215ceab_7 e).1 = .recorded ↔
      check_70211215ceab_7.verbs ≠ [] ∧ e.scope check_70211215ceab_7.context = .yes ∧
      e.sameSubject check_70211215ceab_7.subject = .yes ∧
      ∀ v ∈ check_70211215ceab_7.verbs, e.measure v check_70211215ceab_7.subject = .yes) ∧
    review check_70211215ceab_7 {e with outcome := f} = ((review check_70211215ceab_7 e).1, f check_70211215ceab_7.subject) :=
  ⟨recorded_iff check_70211215ceab_7 e, outcome_independent check_70211215ceab_7 e f⟩
example : tests check_70211215ceab_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
