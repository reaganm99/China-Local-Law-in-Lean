import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第四条（节选）　市、县（市、区）人民政府加强对全民健身促进工作的领导，制定全民健身实施计划，将全民健身事业纳入国民经济和社会发展规划，建立健全与全民健身需求、国民经济和社会发展相适应的工作协调以及财政保障机制。
工作措施与目标分列核对
-/
def check_3a8e44e9d056_4 : Rule :=
  ⟨"市、县（市、区）人民政府", ["加强"], "对全民健身促进工作的领导，制定全民健身实施计划，将全民健身事业纳入国民经济和社会发展规划，建立健全与全民健身需求、国民经济和社会发展相适应的工作协调以及财政保障机制"⟩
theorem rule_3a8e44e9d056_4 (e : Evidence) (f : String → Fact) :
    ((review check_3a8e44e9d056_4 e).1 = .recorded ↔
      check_3a8e44e9d056_4.verbs ≠ [] ∧ e.scope check_3a8e44e9d056_4.context = .yes ∧
      e.sameSubject check_3a8e44e9d056_4.subject = .yes ∧
      ∀ v ∈ check_3a8e44e9d056_4.verbs, e.measure v check_3a8e44e9d056_4.subject = .yes) ∧
    review check_3a8e44e9d056_4 {e with outcome := f} = ((review check_3a8e44e9d056_4 e).1, f check_3a8e44e9d056_4.subject) :=
  ⟨recorded_iff check_3a8e44e9d056_4 e, outcome_independent check_3a8e44e9d056_4 e f⟩
example : tests check_3a8e44e9d056_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十四条（节选）　县（市、区）人民政府及其体育行政部门应当扶持、加强农村全民健身设施建设，支持村民委员会、农村集体经济组织利用农村公共文化设施、村内闲置建筑以及室外公共场地等场所，根据农村生产劳动和文化生活习惯因地制宜设置全民健身设施，方便群众就近参加健身活动。
两项措施逐项核对
-/
def check_3a8e44e9d056_14 : Rule :=
  ⟨"县（市、区）人民政府及其体育行政部门应当", ["扶持", "加强"], "农村全民健身设施建设，支持村民委员会、农村集体经济组织利用农村公共文化设施、村内闲置建筑以及室外公共场地等场所，根据农村生产劳动和文化生活习惯因地制宜设置全民健身设施，方便群众就近参加健身活动"⟩
theorem rule_3a8e44e9d056_14 (e : Evidence) (f : String → Fact) :
    ((review check_3a8e44e9d056_14 e).1 = .recorded ↔
      check_3a8e44e9d056_14.verbs ≠ [] ∧ e.scope check_3a8e44e9d056_14.context = .yes ∧
      e.sameSubject check_3a8e44e9d056_14.subject = .yes ∧
      ∀ v ∈ check_3a8e44e9d056_14.verbs, e.measure v check_3a8e44e9d056_14.subject = .yes) ∧
    review check_3a8e44e9d056_14 {e with outcome := f} = ((review check_3a8e44e9d056_14 e).1, f check_3a8e44e9d056_14.subject) :=
  ⟨recorded_iff check_3a8e44e9d056_14 e, outcome_independent check_3a8e44e9d056_14 e f⟩
example : tests check_3a8e44e9d056_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三十四条（节选）　鼓励和引导全民健身设施管理单位将全民健身设施的名称、地址以及本条例第十七条第二项规定的服务基本信息录入健身服务应用系统。
两项措施逐项核对
-/
def check_3a8e44e9d056_34 : Rule :=
  ⟨"", ["鼓励", "引导"], "全民健身设施管理单位将全民健身设施的名称、地址以及本条例第十七条第二项规定的服务基本信息录入健身服务应用系统"⟩
theorem rule_3a8e44e9d056_34 (e : Evidence) (f : String → Fact) :
    ((review check_3a8e44e9d056_34 e).1 = .recorded ↔
      check_3a8e44e9d056_34.verbs ≠ [] ∧ e.scope check_3a8e44e9d056_34.context = .yes ∧
      e.sameSubject check_3a8e44e9d056_34.subject = .yes ∧
      ∀ v ∈ check_3a8e44e9d056_34.verbs, e.measure v check_3a8e44e9d056_34.subject = .yes) ∧
    review check_3a8e44e9d056_34 {e with outcome := f} = ((review check_3a8e44e9d056_34 e).1, f check_3a8e44e9d056_34.subject) :=
  ⟨recorded_iff check_3a8e44e9d056_34 e, outcome_independent check_3a8e44e9d056_34 e f⟩
example : tests check_3a8e44e9d056_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第七条（节选）　鼓励、支持市容环境卫生科学技术的研究和推广，推进市容环境卫生服务市场化和社会化，引导社会资本参与环境卫生设施的建设和经营。
两项措施逐项核对
-/
def check_82ed56df4de1_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "市容环境卫生科学技术的研究和推广，推进市容环境卫生服务市场化和社会化，引导社会资本参与环境卫生设施的建设和经营"⟩
theorem rule_82ed56df4de1_7 (e : Evidence) (f : String → Fact) :
    ((review check_82ed56df4de1_7 e).1 = .recorded ↔
      check_82ed56df4de1_7.verbs ≠ [] ∧ e.scope check_82ed56df4de1_7.context = .yes ∧
      e.sameSubject check_82ed56df4de1_7.subject = .yes ∧
      ∀ v ∈ check_82ed56df4de1_7.verbs, e.measure v check_82ed56df4de1_7.subject = .yes) ∧
    review check_82ed56df4de1_7 {e with outcome := f} = ((review check_82ed56df4de1_7 e).1, f check_82ed56df4de1_7.subject) :=
  ⟨recorded_iff check_82ed56df4de1_7 e, outcome_independent check_82ed56df4de1_7 e f⟩
example : tests check_82ed56df4de1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十四条（节选）　鼓励保险机构提供市政设施安全运营、公众责任等相关保险产品和服务，鼓励市政设施养护维修单位根据需要进行投保，提升市政设施风险防范水平。
工作措施与目标分列核对
-/
def check_dc034aa30139_14 : Rule :=
  ⟨"", ["鼓励"], "保险机构提供市政设施安全运营、公众责任等相关保险产品和服务，鼓励市政设施养护维修单位根据需要进行投保，提升市政设施风险防范水平"⟩
theorem rule_dc034aa30139_14 (e : Evidence) (f : String → Fact) :
    ((review check_dc034aa30139_14 e).1 = .recorded ↔
      check_dc034aa30139_14.verbs ≠ [] ∧ e.scope check_dc034aa30139_14.context = .yes ∧
      e.sameSubject check_dc034aa30139_14.subject = .yes ∧
      ∀ v ∈ check_dc034aa30139_14.verbs, e.measure v check_dc034aa30139_14.subject = .yes) ∧
    review check_dc034aa30139_14 {e with outcome := f} = ((review check_dc034aa30139_14 e).1, f check_dc034aa30139_14.subject) :=
  ⟨recorded_iff check_dc034aa30139_14 e, outcome_independent check_dc034aa30139_14 e f⟩
example : tests check_dc034aa30139_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第九条（节选）　物业管理行业协会和业主委员会协会依法制定和组织实施自律性规范，组织业务培训，协助调解处理物业管理纠纷。
两项措施逐项核对
-/
def check_a02c5e47175c_9 : Rule :=
  ⟨"物业管理行业协会和业主委员会协会依法", ["制定", "组织"], "实施自律性规范，组织业务培训，协助调解处理物业管理纠纷"⟩
theorem rule_a02c5e47175c_9 (e : Evidence) (f : String → Fact) :
    ((review check_a02c5e47175c_9 e).1 = .recorded ↔
      check_a02c5e47175c_9.verbs ≠ [] ∧ e.scope check_a02c5e47175c_9.context = .yes ∧
      e.sameSubject check_a02c5e47175c_9.subject = .yes ∧
      ∀ v ∈ check_a02c5e47175c_9.verbs, e.measure v check_a02c5e47175c_9.subject = .yes) ∧
    review check_a02c5e47175c_9 {e with outcome := f} = ((review check_a02c5e47175c_9 e).1, f check_a02c5e47175c_9.subject) :=
  ⟨recorded_iff check_a02c5e47175c_9 e, outcome_independent check_a02c5e47175c_9 e f⟩
example : tests check_a02c5e47175c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第二十一条（节选）　鼓励通过业主共同决定或者业主大会议事规则、管理规约规定，选聘物业服务人、业主共有资产租赁或者选聘施工单位维修、改建、重建建筑物及其附属设施等事项采用公开招投标方式进行。
工作措施与目标分列核对
-/
def check_a02c5e47175c_21 : Rule :=
  ⟨"", ["鼓励"], "通过业主共同决定或者业主大会议事规则、管理规约规定，选聘物业服务人、业主共有资产租赁或者选聘施工单位维修、改建、重建建筑物及其附属设施等事项采用公开招投标方式进行"⟩
theorem rule_a02c5e47175c_21 (e : Evidence) (f : String → Fact) :
    ((review check_a02c5e47175c_21 e).1 = .recorded ↔
      check_a02c5e47175c_21.verbs ≠ [] ∧ e.scope check_a02c5e47175c_21.context = .yes ∧
      e.sameSubject check_a02c5e47175c_21.subject = .yes ∧
      ∀ v ∈ check_a02c5e47175c_21.verbs, e.measure v check_a02c5e47175c_21.subject = .yes) ∧
    review check_a02c5e47175c_21 {e with outcome := f} = ((review check_a02c5e47175c_21 e).1, f check_a02c5e47175c_21.subject) :=
  ⟨recorded_iff check_a02c5e47175c_21 e, outcome_independent check_a02c5e47175c_21 e f⟩
example : tests check_a02c5e47175c_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第三十九条（节选）　市物业管理主管部门建立全市统一的物业服务项目招投标专家库，为建设单位选聘物业服务人提供服务。
工作措施与目标分列核对
-/
def check_a02c5e47175c_39 : Rule :=
  ⟨"市物业管理主管部门", ["建立"], "全市统一的物业服务项目招投标专家库，为建设单位选聘物业服务人提供服务"⟩
theorem rule_a02c5e47175c_39 (e : Evidence) (f : String → Fact) :
    ((review check_a02c5e47175c_39 e).1 = .recorded ↔
      check_a02c5e47175c_39.verbs ≠ [] ∧ e.scope check_a02c5e47175c_39.context = .yes ∧
      e.sameSubject check_a02c5e47175c_39.subject = .yes ∧
      ∀ v ∈ check_a02c5e47175c_39.verbs, e.measure v check_a02c5e47175c_39.subject = .yes) ∧
    review check_a02c5e47175c_39 {e with outcome := f} = ((review check_a02c5e47175c_39 e).1, f check_a02c5e47175c_39.subject) :=
  ⟨recorded_iff check_a02c5e47175c_39 e, outcome_independent check_a02c5e47175c_39 e f⟩
example : tests check_a02c5e47175c_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第六条（节选）　鼓励瓯柑生产经营者成立行业协会，加强瓯柑行业自律管理，为瓯柑生产经营者提供服务，引导会员依法生产经营。
工作措施与目标分列核对
-/
def check_0c1985eb45d7_6 : Rule :=
  ⟨"", ["鼓励"], "瓯柑生产经营者成立行业协会，加强瓯柑行业自律管理，为瓯柑生产经营者提供服务，引导会员依法生产经营"⟩
theorem rule_0c1985eb45d7_6 (e : Evidence) (f : String → Fact) :
    ((review check_0c1985eb45d7_6 e).1 = .recorded ↔
      check_0c1985eb45d7_6.verbs ≠ [] ∧ e.scope check_0c1985eb45d7_6.context = .yes ∧
      e.sameSubject check_0c1985eb45d7_6.subject = .yes ∧
      ∀ v ∈ check_0c1985eb45d7_6.verbs, e.measure v check_0c1985eb45d7_6.subject = .yes) ∧
    review check_0c1985eb45d7_6 {e with outcome := f} = ((review check_0c1985eb45d7_6 e).1, f check_0c1985eb45d7_6.subject) :=
  ⟨recorded_iff check_0c1985eb45d7_6 e, outcome_independent check_0c1985eb45d7_6 e f⟩
example : tests check_0c1985eb45d7_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
