import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十六条（节选）　加强与区外物流产业聚集区协同发展，推进实施多式联运等创新发展模式。
地方治理明确措施的记录
-/
def check_717d784f77f3_46 : Rule :=
  ⟨"加强与区外物流产业聚集区协同发展，", ["推进"], "实施多式联运等创新发展模式"⟩
theorem rule_717d784f77f3_46 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_46 e).1 = .recorded ↔
      check_717d784f77f3_46.verbs ≠ [] ∧ e.scope check_717d784f77f3_46.context = .yes ∧
      e.sameSubject check_717d784f77f3_46.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_46.verbs, e.measure v check_717d784f77f3_46.subject = .yes) ∧
    review check_717d784f77f3_46 {e with outcome := f} = ((review check_717d784f77f3_46 e).1, f check_717d784f77f3_46.subject) :=
  ⟨recorded_iff check_717d784f77f3_46 e, outcome_independent check_717d784f77f3_46 e f⟩
example : tests check_717d784f77f3_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第一条（节选）　根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称《地方组织法》）《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）等法律，结合省人民代表大会的实践经验，制定本规则。
地方治理明确措施的记录
-/
def check_43e1d2b81e64_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称《地方组织法》）《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称《选举法》）等法律，结合省人民代表大会的实践经验，", ["制定"], "本规则"⟩
theorem rule_43e1d2b81e64_1 (e : Evidence) (f : String → Fact) :
    ((review check_43e1d2b81e64_1 e).1 = .recorded ↔
      check_43e1d2b81e64_1.verbs ≠ [] ∧ e.scope check_43e1d2b81e64_1.context = .yes ∧
      e.sameSubject check_43e1d2b81e64_1.subject = .yes ∧
      ∀ v ∈ check_43e1d2b81e64_1.verbs, e.measure v check_43e1d2b81e64_1.subject = .yes) ∧
    review check_43e1d2b81e64_1 {e with outcome := f} = ((review check_43e1d2b81e64_1 e).1, f check_43e1d2b81e64_1.subject) :=
  ⟨recorded_iff check_43e1d2b81e64_1 e, outcome_independent check_43e1d2b81e64_1 e f⟩
example : tests check_43e1d2b81e64_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五十二条（节选）　发挥市场主体作用，扩大多层次、多样化、个性化养老服务和产品供给，重点推动养老照护服务、康复辅助器具、智慧养老、康养项目、养老金融等领域的养老产业发展。
地方治理明确措施的记录
-/
def check_a83ad8cdf931_52 : Rule :=
  ⟨"发挥市场主体作用，扩大多层次、多样化、个性化养老服务和产品供给，重点", ["推动"], "养老照护服务、康复辅助器具、智慧养老、康养项目、养老金融等领域的养老产业发展"⟩
theorem rule_a83ad8cdf931_52 (e : Evidence) (f : String → Fact) :
    ((review check_a83ad8cdf931_52 e).1 = .recorded ↔
      check_a83ad8cdf931_52.verbs ≠ [] ∧ e.scope check_a83ad8cdf931_52.context = .yes ∧
      e.sameSubject check_a83ad8cdf931_52.subject = .yes ∧
      ∀ v ∈ check_a83ad8cdf931_52.verbs, e.measure v check_a83ad8cdf931_52.subject = .yes) ∧
    review check_a83ad8cdf931_52 {e with outcome := f} = ((review check_a83ad8cdf931_52 e).1, f check_a83ad8cdf931_52.subject) :=
  ⟨recorded_iff check_a83ad8cdf931_52 e, outcome_independent check_a83ad8cdf931_52 e f⟩
example : tests check_a83ad8cdf931_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第八条（节选）　区、不设区的市按街道办事处区划或者系统（含几个选区的大单位）设立选举工作指导组，作为区、不设区的市的选举委员会的派出机构，指导本区域内或者本系统（单位）的选举工作。
地方治理明确措施的记录
-/
def check_d2e74a1f21c2_8 : Rule :=
  ⟨"区、不设区的市按街道办事处区划或者系统（含几个选区的大单位）设立选举工作指导组，作为区、不设区的市的选举委员会的派出机构，", ["指导"], "本区域内或者本系统（单位）的选举工作"⟩
theorem rule_d2e74a1f21c2_8 (e : Evidence) (f : String → Fact) :
    ((review check_d2e74a1f21c2_8 e).1 = .recorded ↔
      check_d2e74a1f21c2_8.verbs ≠ [] ∧ e.scope check_d2e74a1f21c2_8.context = .yes ∧
      e.sameSubject check_d2e74a1f21c2_8.subject = .yes ∧
      ∀ v ∈ check_d2e74a1f21c2_8.verbs, e.measure v check_d2e74a1f21c2_8.subject = .yes) ∧
    review check_d2e74a1f21c2_8 {e with outcome := f} = ((review check_d2e74a1f21c2_8 e).1, f check_d2e74a1f21c2_8.subject) :=
  ⟨recorded_iff check_d2e74a1f21c2_8 e, outcome_independent check_d2e74a1f21c2_8 e f⟩
example : tests check_d2e74a1f21c2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第三十四条（节选）　燃气经营者应当向燃气用户持续、稳定、安全地供应燃气，保障供气质量，燃气成分、压力、警示性臭味等指标应当符合国家质量标准。
地方治理明确措施的记录
-/
def check_94644be9d427_34 : Rule :=
  ⟨"燃气经营者应当向燃气用户持续、稳定、安全地供应燃气，", ["保障"], "供气质量"⟩
theorem rule_94644be9d427_34 (e : Evidence) (f : String → Fact) :
    ((review check_94644be9d427_34 e).1 = .recorded ↔
      check_94644be9d427_34.verbs ≠ [] ∧ e.scope check_94644be9d427_34.context = .yes ∧
      e.sameSubject check_94644be9d427_34.subject = .yes ∧
      ∀ v ∈ check_94644be9d427_34.verbs, e.measure v check_94644be9d427_34.subject = .yes) ∧
    review check_94644be9d427_34 {e with outcome := f} = ((review check_94644be9d427_34 e).1, f check_94644be9d427_34.subject) :=
  ⟨recorded_iff check_94644be9d427_34 e, outcome_independent check_94644be9d427_34 e f⟩
example : tests check_94644be9d427_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第八条（节选）　农业科研单位和有关学校，应不断提供先进实用的科研成果和合格的技术人才，并积极到农村开展科研与生产的横向联合，开展职业技术教育和培训，使科技开发、教育与技术推广有效地结合起来。
地方治理明确措施的记录
-/
def check_32defba479e6_8 : Rule :=
  ⟨"农业科研单位和有关学校，应不断提供先进实用的科研成果和合格的技术人才，并积极到农村开展科研与生产的横向联合，", ["开展"], "职业技术教育和培训"⟩
theorem rule_32defba479e6_8 (e : Evidence) (f : String → Fact) :
    ((review check_32defba479e6_8 e).1 = .recorded ↔
      check_32defba479e6_8.verbs ≠ [] ∧ e.scope check_32defba479e6_8.context = .yes ∧
      e.sameSubject check_32defba479e6_8.subject = .yes ∧
      ∀ v ∈ check_32defba479e6_8.verbs, e.measure v check_32defba479e6_8.subject = .yes) ∧
    review check_32defba479e6_8 {e with outcome := f} = ((review check_32defba479e6_8 e).1, f check_32defba479e6_8.subject) :=
  ⟨recorded_iff check_32defba479e6_8 e, outcome_independent check_32defba479e6_8 e f⟩
example : tests check_32defba479e6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十条（节选）　省、市、县归国华侨联合会代表归侨、侨眷的利益，依法维护归侨、侨眷的合法权益。
地方治理明确措施的记录
-/
def check_81124c499603_10 : Rule :=
  ⟨"省、市、县归国华侨联合会代表归侨、侨眷的利益，依法", ["维护"], "归侨、侨眷的合法权益"⟩
theorem rule_81124c499603_10 (e : Evidence) (f : String → Fact) :
    ((review check_81124c499603_10 e).1 = .recorded ↔
      check_81124c499603_10.verbs ≠ [] ∧ e.scope check_81124c499603_10.context = .yes ∧
      e.sameSubject check_81124c499603_10.subject = .yes ∧
      ∀ v ∈ check_81124c499603_10.verbs, e.measure v check_81124c499603_10.subject = .yes) ∧
    review check_81124c499603_10 {e with outcome := f} = ((review check_81124c499603_10 e).1, f check_81124c499603_10.subject) :=
  ⟨recorded_iff check_81124c499603_10 e, outcome_independent check_81124c499603_10 e f⟩
example : tests check_81124c499603_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十六条（节选）　各级教育行政部门、学校主管部门、教师进修院校应为教师进修培训创造必要的条件，学校和其他教育机构应制定教师培训规划和计划，采取措施保证教师参加进修培训。
地方治理明确措施的记录
-/
def check_1f943f699e04_16 : Rule :=
  ⟨"各级教育行政部门、学校主管部门、教师进修院校应为教师进修培训创造必要的条件，学校和其他教育机构应制定教师培训规划和计划，", ["采取"], "措施保证教师参加进修培训"⟩
theorem rule_1f943f699e04_16 (e : Evidence) (f : String → Fact) :
    ((review check_1f943f699e04_16 e).1 = .recorded ↔
      check_1f943f699e04_16.verbs ≠ [] ∧ e.scope check_1f943f699e04_16.context = .yes ∧
      e.sameSubject check_1f943f699e04_16.subject = .yes ∧
      ∀ v ∈ check_1f943f699e04_16.verbs, e.measure v check_1f943f699e04_16.subject = .yes) ∧
    review check_1f943f699e04_16 {e with outcome := f} = ((review check_1f943f699e04_16 e).1, f check_1f943f699e04_16.subject) :=
  ⟨recorded_iff check_1f943f699e04_16 e, outcome_independent check_1f943f699e04_16 e f⟩
example : tests check_1f943f699e04_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十一条（节选）　省财政部门通过各项财政转移支付以及其他方式，逐步加大对自治县的财政转移支付力度，保证自治县国家机关正常运转、财政供养人员工资按时足额发放、基础教育正常经费支出。
地方治理明确措施的记录
-/
def check_4d8ffbd0de34_11 : Rule :=
  ⟨"省财政部门通过各项财政转移支付以及其他方式，逐步", ["加大"], "对自治县的财政转移支付力度"⟩
theorem rule_4d8ffbd0de34_11 (e : Evidence) (f : String → Fact) :
    ((review check_4d8ffbd0de34_11 e).1 = .recorded ↔
      check_4d8ffbd0de34_11.verbs ≠ [] ∧ e.scope check_4d8ffbd0de34_11.context = .yes ∧
      e.sameSubject check_4d8ffbd0de34_11.subject = .yes ∧
      ∀ v ∈ check_4d8ffbd0de34_11.verbs, e.measure v check_4d8ffbd0de34_11.subject = .yes) ∧
    review check_4d8ffbd0de34_11 {e with outcome := f} = ((review check_4d8ffbd0de34_11 e).1, f check_4d8ffbd0de34_11.subject) :=
  ⟨recorded_iff check_4d8ffbd0de34_11 e, outcome_independent check_4d8ffbd0de34_11 e f⟩
example : tests check_4d8ffbd0de34_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第五条（节选）　各级人民政府通过制定科学技术发展规划和政策，确定科学技术的重大项目，优化科学技术资源配置，保障科学技术进步与经济建设和社会发展相协调。
地方治理明确措施的记录
-/
def check_6624395082bc_5 : Rule :=
  ⟨"各级人民政府通过制定科学技术发展规划和政策，确定科学技术的重大项目，", ["优化"], "科学技术资源配置"⟩
theorem rule_6624395082bc_5 (e : Evidence) (f : String → Fact) :
    ((review check_6624395082bc_5 e).1 = .recorded ↔
      check_6624395082bc_5.verbs ≠ [] ∧ e.scope check_6624395082bc_5.context = .yes ∧
      e.sameSubject check_6624395082bc_5.subject = .yes ∧
      ∀ v ∈ check_6624395082bc_5.verbs, e.measure v check_6624395082bc_5.subject = .yes) ∧
    review check_6624395082bc_5 {e with outcome := f} = ((review check_6624395082bc_5 e).1, f check_6624395082bc_5.subject) :=
  ⟨recorded_iff check_6624395082bc_5 e, outcome_independent check_6624395082bc_5 e f⟩
example : tests check_6624395082bc_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十三条（节选）　办好经国务院和省人民政府批准的高新技术产业开发区，逐步建立辽东半岛高新技术产业开发带。
地方治理明确措施的记录
-/
def check_6624395082bc_23 : Rule :=
  ⟨"办好经国务院和省人民政府批准的高新技术产业开发区，逐步", ["建立"], "辽东半岛高新技术产业开发带"⟩
theorem rule_6624395082bc_23 (e : Evidence) (f : String → Fact) :
    ((review check_6624395082bc_23 e).1 = .recorded ↔
      check_6624395082bc_23.verbs ≠ [] ∧ e.scope check_6624395082bc_23.context = .yes ∧
      e.sameSubject check_6624395082bc_23.subject = .yes ∧
      ∀ v ∈ check_6624395082bc_23.verbs, e.measure v check_6624395082bc_23.subject = .yes) ∧
    review check_6624395082bc_23 {e with outcome := f} = ((review check_6624395082bc_23 e).1, f check_6624395082bc_23.subject) :=
  ⟨recorded_iff check_6624395082bc_23 e, outcome_independent check_6624395082bc_23 e f⟩
example : tests check_6624395082bc_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第三十六条（节选）　县级以上人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强对本行政区域内文明行为促进工作的监督。
地方治理明确措施的记录
-/
def check_20b8f0a91543_36 : Rule :=
  ⟨"县级以上人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，", ["加强"], "对本行政区域内文明行为促进工作的监督"⟩
theorem rule_20b8f0a91543_36 (e : Evidence) (f : String → Fact) :
    ((review check_20b8f0a91543_36 e).1 = .recorded ↔
      check_20b8f0a91543_36.verbs ≠ [] ∧ e.scope check_20b8f0a91543_36.context = .yes ∧
      e.sameSubject check_20b8f0a91543_36.subject = .yes ∧
      ∀ v ∈ check_20b8f0a91543_36.verbs, e.measure v check_20b8f0a91543_36.subject = .yes) ∧
    review check_20b8f0a91543_36 {e with outcome := f} = ((review check_20b8f0a91543_36 e).1, f check_20b8f0a91543_36.subject) :=
  ⟨recorded_iff check_20b8f0a91543_36 e, outcome_independent check_20b8f0a91543_36 e f⟩
example : tests check_20b8f0a91543_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第一条（节选）　为加强渔船管理，保护和合理利用渔业资源，维护渔业生产秩序，保障渔船所有人、经营人的合法权益和生命财产安全，促进渔业生产发展，根据《中华人民共和国渔业法》、《中华人民共和国海上交通安全法》及有关法律、法规，结合我省情况，制定本条例。
地方治理明确措施的记录
-/
def check_4b4d8eff6f11_1 : Rule :=
  ⟨"为加强渔船管理，保护和合理利用渔业资源，", ["维护"], "渔业生产秩序"⟩
theorem rule_4b4d8eff6f11_1 (e : Evidence) (f : String → Fact) :
    ((review check_4b4d8eff6f11_1 e).1 = .recorded ↔
      check_4b4d8eff6f11_1.verbs ≠ [] ∧ e.scope check_4b4d8eff6f11_1.context = .yes ∧
      e.sameSubject check_4b4d8eff6f11_1.subject = .yes ∧
      ∀ v ∈ check_4b4d8eff6f11_1.verbs, e.measure v check_4b4d8eff6f11_1.subject = .yes) ∧
    review check_4b4d8eff6f11_1 {e with outcome := f} = ((review check_4b4d8eff6f11_1 e).1, f check_4b4d8eff6f11_1.subject) :=
  ⟨recorded_iff check_4b4d8eff6f11_1 e, outcome_independent check_4b4d8eff6f11_1 e f⟩
example : tests check_4b4d8eff6f11_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十条（节选）　爱国卫生工作按照统一领导和分级管理的原则，实行目标管理制度，其目标纳入本地区、本单位的目标管理内容。
地方治理明确措施的记录
-/
def check_e67428e3329d_10 : Rule :=
  ⟨"爱国卫生工作按照统一领导和分级管理的原则，", ["实行"], "目标管理制度"⟩
theorem rule_e67428e3329d_10 (e : Evidence) (f : String → Fact) :
    ((review check_e67428e3329d_10 e).1 = .recorded ↔
      check_e67428e3329d_10.verbs ≠ [] ∧ e.scope check_e67428e3329d_10.context = .yes ∧
      e.sameSubject check_e67428e3329d_10.subject = .yes ∧
      ∀ v ∈ check_e67428e3329d_10.verbs, e.measure v check_e67428e3329d_10.subject = .yes) ∧
    review check_e67428e3329d_10 {e with outcome := f} = ((review check_e67428e3329d_10 e).1, f check_e67428e3329d_10.subject) :=
  ⟨recorded_iff check_e67428e3329d_10 e, outcome_independent check_e67428e3329d_10 e f⟩
example : tests check_e67428e3329d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第七条（节选）　发挥省自然科学基金的引导作用，鼓励企业事业单位通过与省自然科学基金建立联合基金等方式，为基础研究和应用基础研究提供支持。
鼓励和支持措施的记录
-/
def check_7cb127f765c1_7 : Rule :=
  ⟨"发挥省自然科学基金的引导作用，", ["鼓励"], "企业事业单位通过与省自然科学基金建立联合基金等方式"⟩
theorem rule_7cb127f765c1_7 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_7 e).1 = .recorded ↔
      check_7cb127f765c1_7.verbs ≠ [] ∧ e.scope check_7cb127f765c1_7.context = .yes ∧
      e.sameSubject check_7cb127f765c1_7.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_7.verbs, e.measure v check_7cb127f765c1_7.subject = .yes) ∧
    review check_7cb127f765c1_7 {e with outcome := f} = ((review check_7cb127f765c1_7 e).1, f check_7cb127f765c1_7.subject) :=
  ⟨recorded_iff check_7cb127f765c1_7 e, outcome_independent check_7cb127f765c1_7 e f⟩
example : tests check_7cb127f765c1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五十五条（节选）　健全和完善知识产权保护制度，加强科技创新成果创造、运用、管理和保护，加大知识产权执法力度，依法实施惩罚性赔偿制度，营造尊重知识产权的社会氛围，激励科技创新。
地方治理明确措施的记录
-/
def check_7cb127f765c1_55 : Rule :=
  ⟨"健全和完善知识产权保护制度，", ["加强"], "科技创新成果创造、运用、管理和保护"⟩
theorem rule_7cb127f765c1_55 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_55 e).1 = .recorded ↔
      check_7cb127f765c1_55.verbs ≠ [] ∧ e.scope check_7cb127f765c1_55.context = .yes ∧
      e.sameSubject check_7cb127f765c1_55.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_55.verbs, e.measure v check_7cb127f765c1_55.subject = .yes) ∧
    review check_7cb127f765c1_55 {e with outcome := f} = ((review check_7cb127f765c1_55 e).1, f check_7cb127f765c1_55.subject) :=
  ⟨recorded_iff check_7cb127f765c1_55 e, outcome_independent check_7cb127f765c1_55 e f⟩
example : tests check_7cb127f765c1_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合我省情况，制定本规定。
地方治理明确措施的记录
-/
def check_9fd599223f74_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合我省情况，", ["制定"], "本规定"⟩
theorem rule_9fd599223f74_1 (e : Evidence) (f : String → Fact) :
    ((review check_9fd599223f74_1 e).1 = .recorded ↔
      check_9fd599223f74_1.verbs ≠ [] ∧ e.scope check_9fd599223f74_1.context = .yes ∧
      e.sameSubject check_9fd599223f74_1.subject = .yes ∧
      ∀ v ∈ check_9fd599223f74_1.verbs, e.measure v check_9fd599223f74_1.subject = .yes) ∧
    review check_9fd599223f74_1 {e with outcome := f} = ((review check_9fd599223f74_1 e).1, f check_9fd599223f74_1.subject) :=
  ⟨recorded_iff check_9fd599223f74_1 e, outcome_independent check_9fd599223f74_1 e f⟩
example : tests check_9fd599223f74_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
