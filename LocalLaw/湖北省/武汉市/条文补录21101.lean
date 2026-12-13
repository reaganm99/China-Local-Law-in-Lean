import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十八条（节选）　本市通过人力资源市场市际协同发展，促进人力资源政策协调、信息共享、服务标准统一，推进人力资源合理流动和有效配置。
地方治理明确措施的记录
-/
def check_c217686a9158_18 : Rule :=
  ⟨"本市通过人力资源市场市际协同发展，促进人力资源政策协调、信息共享、服务标准统一，", ["推进"], "人力资源合理流动和有效配置"⟩
theorem rule_c217686a9158_18 (e : Evidence) (f : String → Fact) :
    ((review check_c217686a9158_18 e).1 = .recorded ↔
      check_c217686a9158_18.verbs ≠ [] ∧ e.scope check_c217686a9158_18.context = .yes ∧
      e.sameSubject check_c217686a9158_18.subject = .yes ∧
      ∀ v ∈ check_c217686a9158_18.verbs, e.measure v check_c217686a9158_18.subject = .yes) ∧
    review check_c217686a9158_18 {e with outcome := f} = ((review check_c217686a9158_18 e).1, f check_c217686a9158_18.subject) :=
  ⟨recorded_iff check_c217686a9158_18 e, outcome_independent check_c217686a9158_18 e f⟩
example : tests check_c217686a9158_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二十四条（节选）　采取财政投入、金融支持、社会融资相结合的方式，建立科技风险投资公司、科技担保机构，支持高新技术成果的转化。
地方治理明确措施的记录
-/
def check_ce65f8a77d3f_24 : Rule :=
  ⟨"采取财政投入、金融支持、社会融资相结合的方式，", ["建立"], "科技风险投资公司、科技担保机构"⟩
theorem rule_ce65f8a77d3f_24 (e : Evidence) (f : String → Fact) :
    ((review check_ce65f8a77d3f_24 e).1 = .recorded ↔
      check_ce65f8a77d3f_24.verbs ≠ [] ∧ e.scope check_ce65f8a77d3f_24.context = .yes ∧
      e.sameSubject check_ce65f8a77d3f_24.subject = .yes ∧
      ∀ v ∈ check_ce65f8a77d3f_24.verbs, e.measure v check_ce65f8a77d3f_24.subject = .yes) ∧
    review check_ce65f8a77d3f_24 {e with outcome := f} = ((review check_ce65f8a77d3f_24 e).1, f check_ce65f8a77d3f_24.subject) :=
  ⟨recorded_iff check_ce65f8a77d3f_24 e, outcome_independent check_ce65f8a77d3f_24 e f⟩
example : tests check_ce65f8a77d3f_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第六条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当大力推行节约用水措施，推广节约用水新技术、新工艺，培育和发展节约用水产业，对节约用水成绩显著的单位和个人给予表彰和奖励。
地方治理明确措施的记录
-/
def check_6282b8a740fe_6 : Rule :=
  ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当大力", ["推行"], "节约用水措施"⟩
theorem rule_6282b8a740fe_6 (e : Evidence) (f : String → Fact) :
    ((review check_6282b8a740fe_6 e).1 = .recorded ↔
      check_6282b8a740fe_6.verbs ≠ [] ∧ e.scope check_6282b8a740fe_6.context = .yes ∧
      e.sameSubject check_6282b8a740fe_6.subject = .yes ∧
      ∀ v ∈ check_6282b8a740fe_6.verbs, e.measure v check_6282b8a740fe_6.subject = .yes) ∧
    review check_6282b8a740fe_6 {e with outcome := f} = ((review check_6282b8a740fe_6 e).1, f check_6282b8a740fe_6.subject) :=
  ⟨recorded_iff check_6282b8a740fe_6 e, outcome_independent check_6282b8a740fe_6 e f⟩
example : tests check_6282b8a740fe_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十九条（节选）　设立市级残疾人事业发展项目专项统筹资金，每年按残疾人就业保障金总额的百分之十五提取，统筹协调全市残疾人就业工作。
地方治理明确措施的记录
-/
def check_088f7da97324_29 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["设立"], "市级残疾人事业发展项目专项统筹资金"⟩
theorem rule_088f7da97324_29 (e : Evidence) (f : String → Fact) :
    ((review check_088f7da97324_29 e).1 = .recorded ↔
      check_088f7da97324_29.verbs ≠ [] ∧ e.scope check_088f7da97324_29.context = .yes ∧
      e.sameSubject check_088f7da97324_29.subject = .yes ∧
      ∀ v ∈ check_088f7da97324_29.verbs, e.measure v check_088f7da97324_29.subject = .yes) ∧
    review check_088f7da97324_29 {e with outcome := f} = ((review check_088f7da97324_29 e).1, f check_088f7da97324_29.subject) :=
  ⟨recorded_iff check_088f7da97324_29 e, outcome_independent check_088f7da97324_29 e f⟩
example : tests check_088f7da97324_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第九条（节选）　在自然灾害、事故灾难和公共卫生事件等突发事件中，执行救援、救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利。
地方治理明确措施的记录
-/
def check_40b5b63a820c_9 : Rule :=
  ⟨"在自然灾害、事故灾难和公共卫生事件等突发事件中，", ["执行"], "救援、救助任务并标有红十字标志的人员、物资和交通工具有优先通行的权利"⟩
theorem rule_40b5b63a820c_9 (e : Evidence) (f : String → Fact) :
    ((review check_40b5b63a820c_9 e).1 = .recorded ↔
      check_40b5b63a820c_9.verbs ≠ [] ∧ e.scope check_40b5b63a820c_9.context = .yes ∧
      e.sameSubject check_40b5b63a820c_9.subject = .yes ∧
      ∀ v ∈ check_40b5b63a820c_9.verbs, e.measure v check_40b5b63a820c_9.subject = .yes) ∧
    review check_40b5b63a820c_9 {e with outcome := f} = ((review check_40b5b63a820c_9 e).1, f check_40b5b63a820c_9.subject) :=
  ⟨recorded_iff check_40b5b63a820c_9 e, outcome_independent check_40b5b63a820c_9 e f⟩
example : tests check_40b5b63a820c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十九条（节选）　机关工会通过职工（代表）大会或者联席会等形式，组织职工参与机关内部事务的民主管理和民主监督，促进政务公开，推进政治文明建设，保障职工民主权利和经济利益，听取和反映职工群众的意见和要求，参与机关干部民主评议和年度考评工作。
地方治理明确措施的记录
-/
def check_045fd4103b9f_29 : Rule :=
  ⟨"机关工会通过职工（代表）大会或者联席会等形式，组织职工参与机关内部事务的民主管理和民主监督，", ["促进"], "政务公开"⟩
theorem rule_045fd4103b9f_29 (e : Evidence) (f : String → Fact) :
    ((review check_045fd4103b9f_29 e).1 = .recorded ↔
      check_045fd4103b9f_29.verbs ≠ [] ∧ e.scope check_045fd4103b9f_29.context = .yes ∧
      e.sameSubject check_045fd4103b9f_29.subject = .yes ∧
      ∀ v ∈ check_045fd4103b9f_29.verbs, e.measure v check_045fd4103b9f_29.subject = .yes) ∧
    review check_045fd4103b9f_29 {e with outcome := f} = ((review check_045fd4103b9f_29 e).1, f check_045fd4103b9f_29.subject) :=
  ⟨recorded_iff check_045fd4103b9f_29 e, outcome_independent check_045fd4103b9f_29 e f⟩
example : tests check_045fd4103b9f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第十七条（节选）　依法成立的市、区志愿服务联合会是由各类志愿服务组织和志愿者组成的志愿服务联合组织，在同级精神文明建设指导机构统筹指导下开展工作，接受民政部门的监督管理，并按照志愿服务联合会章程规定，协调志愿服务组织开展志愿服务活动，维护志愿服务组织和志愿者合法权益。
地方治理明确措施的记录
-/
def check_365b5dc7a592_17 : Rule :=
  ⟨"依法成立的市、区志愿服务联合会是由各类志愿服务组织和志愿者组成的志愿服务联合组织，在同级精神文明建设指导机构统筹指导下开展工作，接受民政部门的监督管理，并按照志愿服务联合会章程规定，", ["协调"], "志愿服务组织开展志愿服务活动"⟩
theorem rule_365b5dc7a592_17 (e : Evidence) (f : String → Fact) :
    ((review check_365b5dc7a592_17 e).1 = .recorded ↔
      check_365b5dc7a592_17.verbs ≠ [] ∧ e.scope check_365b5dc7a592_17.context = .yes ∧
      e.sameSubject check_365b5dc7a592_17.subject = .yes ∧
      ∀ v ∈ check_365b5dc7a592_17.verbs, e.measure v check_365b5dc7a592_17.subject = .yes) ∧
    review check_365b5dc7a592_17 {e with outcome := f} = ((review check_365b5dc7a592_17 e).1, f check_365b5dc7a592_17.subject) :=
  ⟨recorded_iff check_365b5dc7a592_17 e, outcome_independent check_365b5dc7a592_17 e f⟩
example : tests check_365b5dc7a592_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十二条（节选）　文明上网，不编造、不传播虚假信息和低级媚俗信息，维护健康网络环境。
地方治理明确措施的记录
-/
def check_5d0326d43d71_12 : Rule :=
  ⟨"文明上网，不编造、不传播虚假信息和低级媚俗信息，", ["维护"], "健康网络环境"⟩
theorem rule_5d0326d43d71_12 (e : Evidence) (f : String → Fact) :
    ((review check_5d0326d43d71_12 e).1 = .recorded ↔
      check_5d0326d43d71_12.verbs ≠ [] ∧ e.scope check_5d0326d43d71_12.context = .yes ∧
      e.sameSubject check_5d0326d43d71_12.subject = .yes ∧
      ∀ v ∈ check_5d0326d43d71_12.verbs, e.measure v check_5d0326d43d71_12.subject = .yes) ∧
    review check_5d0326d43d71_12 {e with outcome := f} = ((review check_5d0326d43d71_12 e).1, f check_5d0326d43d71_12.subject) :=
  ⟨recorded_iff check_5d0326d43d71_12 e, outcome_independent check_5d0326d43d71_12 e f⟩
example : tests check_5d0326d43d71_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十一条（节选）　在每年四月的爱国卫生活动月，全市集中开展爱国卫生主题活动，推动解决社会关注、群众关心的突出卫生问题。
地方治理明确措施的记录
-/
def check_bdb807bda002_31 : Rule :=
  ⟨"在每年四月的爱国卫生活动月，全市集中", ["开展"], "爱国卫生主题活动"⟩
theorem rule_bdb807bda002_31 (e : Evidence) (f : String → Fact) :
    ((review check_bdb807bda002_31 e).1 = .recorded ↔
      check_bdb807bda002_31.verbs ≠ [] ∧ e.scope check_bdb807bda002_31.context = .yes ∧
      e.sameSubject check_bdb807bda002_31.subject = .yes ∧
      ∀ v ∈ check_bdb807bda002_31.verbs, e.measure v check_bdb807bda002_31.subject = .yes) ∧
    review check_bdb807bda002_31 {e with outcome := f} = ((review check_bdb807bda002_31 e).1, f check_bdb807bda002_31.subject) :=
  ⟨recorded_iff check_bdb807bda002_31 e, outcome_independent check_bdb807bda002_31 e f⟩
example : tests check_bdb807bda002_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第二十六条（节选）　市、区人民政府确定本行政区域内高新技术发展的重点领域、重点区域、重点工程和重点项目，制定扶持高新技术产业开发区、大学科技园区、科技企业孵化器等发展的优惠政策，提高基础设施配套水平和管理服务水平，为高新技术研究、高新技术成果转化和高新技术产业化提供良好环境。
地方治理明确措施的记录
-/
def check_7255433f243b_26 : Rule :=
  ⟨"市、区人民政府确定本行政区域内高新技术发展的重点领域、重点区域、重点工程和重点项目，", ["制定"], "扶持高新技术产业开发区、大学科技园区、科技企业孵化器等发展的优惠政策"⟩
theorem rule_7255433f243b_26 (e : Evidence) (f : String → Fact) :
    ((review check_7255433f243b_26 e).1 = .recorded ↔
      check_7255433f243b_26.verbs ≠ [] ∧ e.scope check_7255433f243b_26.context = .yes ∧
      e.sameSubject check_7255433f243b_26.subject = .yes ∧
      ∀ v ∈ check_7255433f243b_26.verbs, e.measure v check_7255433f243b_26.subject = .yes) ∧
    review check_7255433f243b_26 {e with outcome := f} = ((review check_7255433f243b_26 e).1, f check_7255433f243b_26.subject) :=
  ⟨recorded_iff check_7255433f243b_26 e, outcome_independent check_7255433f243b_26 e f⟩
example : tests check_7255433f243b_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
