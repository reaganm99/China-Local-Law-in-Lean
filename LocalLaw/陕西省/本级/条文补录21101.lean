import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，维护人民利益，为人民服务，对人民负责，受人民监督。
地方治理明确措施的记录
-/
def check_52d9ef2a5f71_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["维护"], "人民利益"⟩
theorem rule_52d9ef2a5f71_3 (e : Evidence) (f : String → Fact) :
    ((review check_52d9ef2a5f71_3 e).1 = .recorded ↔
      check_52d9ef2a5f71_3.verbs ≠ [] ∧ e.scope check_52d9ef2a5f71_3.context = .yes ∧
      e.sameSubject check_52d9ef2a5f71_3.subject = .yes ∧
      ∀ v ∈ check_52d9ef2a5f71_3.verbs, e.measure v check_52d9ef2a5f71_3.subject = .yes) ∧
    review check_52d9ef2a5f71_3 {e with outcome := f} = ((review check_52d9ef2a5f71_3 e).1, f check_52d9ef2a5f71_3.subject) :=
  ⟨recorded_iff check_52d9ef2a5f71_3 e, outcome_independent check_52d9ef2a5f71_3 e f⟩
example : tests check_52d9ef2a5f71_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四条（节选）　常务委员会保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会的决议、决定在本行政区域的遵守和执行，维护国家法治统一、尊严、权威。
地方治理明确措施的记录
-/
def check_221747cf4789_4 : Rule :=
  ⟨"常务委员会保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会的决议、决定在本行政区域的遵守和执行，", ["维护"], "国家法治统一、尊严、权威"⟩
theorem rule_221747cf4789_4 (e : Evidence) (f : String → Fact) :
    ((review check_221747cf4789_4 e).1 = .recorded ↔
      check_221747cf4789_4.verbs ≠ [] ∧ e.scope check_221747cf4789_4.context = .yes ∧
      e.sameSubject check_221747cf4789_4.subject = .yes ∧
      ∀ v ∈ check_221747cf4789_4.verbs, e.measure v check_221747cf4789_4.subject = .yes) ∧
    review check_221747cf4789_4 {e with outcome := f} = ((review check_221747cf4789_4 e).1, f check_221747cf4789_4.subject) :=
  ⟨recorded_iff check_221747cf4789_4 e, outcome_independent check_221747cf4789_4 e f⟩
example : tests check_221747cf4789_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二十八条（节选）　常务委员会运用现代信息技术开展联网监督，建立健全信息共享和工作贯通协调机制，提高财政经济工作监督效能。
地方治理明确措施的记录
-/
def check_221747cf4789_28 : Rule :=
  ⟨"常务委员会运用现代信息技术开展联网监督，", ["建立"], "健全信息共享和工作贯通协调机制"⟩
theorem rule_221747cf4789_28 (e : Evidence) (f : String → Fact) :
    ((review check_221747cf4789_28 e).1 = .recorded ↔
      check_221747cf4789_28.verbs ≠ [] ∧ e.scope check_221747cf4789_28.context = .yes ∧
      e.sameSubject check_221747cf4789_28.subject = .yes ∧
      ∀ v ∈ check_221747cf4789_28.verbs, e.measure v check_221747cf4789_28.subject = .yes) ∧
    review check_221747cf4789_28 {e with outcome := f} = ((review check_221747cf4789_28 e).1, f check_221747cf4789_28.subject) :=
  ⟨recorded_iff check_221747cf4789_28 e, outcome_independent check_221747cf4789_28 e f⟩
example : tests check_221747cf4789_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门通过政府购买服务、孵化扶持、鼓励公益事业单位设置社会工作专业岗位等方式，培育和发展未成年人保护社会组织，加强社会工作专业队伍建设，支持开展有利于未成年人健康成长的社会活动和服务。
地方治理明确措施的记录
-/
def check_22c5cd8c48b6_43 : Rule :=
  ⟨"县级以上人民政府及其有关部门通过政府购买服务、孵化扶持、鼓励公益事业单位设置社会工作专业岗位等方式，培育和发展未成年人保护社会组织，", ["加强"], "社会工作专业队伍建设"⟩
theorem rule_22c5cd8c48b6_43 (e : Evidence) (f : String → Fact) :
    ((review check_22c5cd8c48b6_43 e).1 = .recorded ↔
      check_22c5cd8c48b6_43.verbs ≠ [] ∧ e.scope check_22c5cd8c48b6_43.context = .yes ∧
      e.sameSubject check_22c5cd8c48b6_43.subject = .yes ∧
      ∀ v ∈ check_22c5cd8c48b6_43.verbs, e.measure v check_22c5cd8c48b6_43.subject = .yes) ∧
    review check_22c5cd8c48b6_43 {e with outcome := f} = ((review check_22c5cd8c48b6_43 e).1, f check_22c5cd8c48b6_43.subject) :=
  ⟨recorded_iff check_22c5cd8c48b6_43 e, outcome_independent check_22c5cd8c48b6_43 e f⟩
example : tests check_22c5cd8c48b6_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十八条（节选）　村民小组长负责召集村民小组会议，执行村民小组会议的决定，收集并向村民委员会反映本组村民的建议、意见，向本组村民传达村民委员会做出的有关决定，协助村民委员会办理本村的公共事务和公益事业，办理本村民小组相关事项。
地方治理明确措施的记录
-/
def check_30bb1f1dd100_28 : Rule :=
  ⟨"村民小组长负责召集村民小组会议，", ["执行"], "村民小组会议的决定"⟩
theorem rule_30bb1f1dd100_28 (e : Evidence) (f : String → Fact) :
    ((review check_30bb1f1dd100_28 e).1 = .recorded ↔
      check_30bb1f1dd100_28.verbs ≠ [] ∧ e.scope check_30bb1f1dd100_28.context = .yes ∧
      e.sameSubject check_30bb1f1dd100_28.subject = .yes ∧
      ∀ v ∈ check_30bb1f1dd100_28.verbs, e.measure v check_30bb1f1dd100_28.subject = .yes) ∧
    review check_30bb1f1dd100_28 {e with outcome := f} = ((review check_30bb1f1dd100_28 e).1, f check_30bb1f1dd100_28.subject) :=
  ⟨recorded_iff check_30bb1f1dd100_28 e, outcome_independent check_30bb1f1dd100_28 e f⟩
example : tests check_30bb1f1dd100_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四十四条（节选）　县级以上各级人民代表大会常务委员会和乡镇人民代表大会在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，保障村民依法行使自治权利。
地方治理明确措施的记录
-/
def check_30bb1f1dd100_44 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会和乡镇人民代表大会在本行政区域内保证《中华人民共和国村民委员会组织法》和本办法的实施，", ["保障"], "村民依法行使自治权利"⟩
theorem rule_30bb1f1dd100_44 (e : Evidence) (f : String → Fact) :
    ((review check_30bb1f1dd100_44 e).1 = .recorded ↔
      check_30bb1f1dd100_44.verbs ≠ [] ∧ e.scope check_30bb1f1dd100_44.context = .yes ∧
      e.sameSubject check_30bb1f1dd100_44.subject = .yes ∧
      ∀ v ∈ check_30bb1f1dd100_44.verbs, e.measure v check_30bb1f1dd100_44.subject = .yes) ∧
    review check_30bb1f1dd100_44 {e with outcome := f} = ((review check_30bb1f1dd100_44 e).1, f check_30bb1f1dd100_44.subject) :=
  ⟨recorded_iff check_30bb1f1dd100_44 e, outcome_independent check_30bb1f1dd100_44 e f⟩
example : tests check_30bb1f1dd100_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第六条（节选）　残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，团结教育残疾人，为残疾人服务；
地方治理明确措施的记录
-/
def check_bed25dc007e5_6 : Rule :=
  ⟨"残疾人联合会代表残疾人的共同利益，", ["维护"], "残疾人的合法权益"⟩
theorem rule_bed25dc007e5_6 (e : Evidence) (f : String → Fact) :
    ((review check_bed25dc007e5_6 e).1 = .recorded ↔
      check_bed25dc007e5_6.verbs ≠ [] ∧ e.scope check_bed25dc007e5_6.context = .yes ∧
      e.sameSubject check_bed25dc007e5_6.subject = .yes ∧
      ∀ v ∈ check_bed25dc007e5_6.verbs, e.measure v check_bed25dc007e5_6.subject = .yes) ∧
    review check_bed25dc007e5_6 {e with outcome := f} = ((review check_bed25dc007e5_6 e).1, f check_bed25dc007e5_6.subject) :=
  ⟨recorded_iff check_bed25dc007e5_6 e, outcome_independent check_bed25dc007e5_6 e f⟩
example : tests check_bed25dc007e5_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十六条（节选）　县级以上人民政府通过政策引导和资金扶持等措施，支持举办残疾人福利企业、盲人按摩机构和其他福利性单位，集中安排残疾人就业。
鼓励和支持措施的记录
-/
def check_bed25dc007e5_26 : Rule :=
  ⟨"县级以上人民政府通过政策引导和资金扶持等措施，", ["支持"], "举办残疾人福利企业、盲人按摩机构和其他福利性单位"⟩
theorem rule_bed25dc007e5_26 (e : Evidence) (f : String → Fact) :
    ((review check_bed25dc007e5_26 e).1 = .recorded ↔
      check_bed25dc007e5_26.verbs ≠ [] ∧ e.scope check_bed25dc007e5_26.context = .yes ∧
      e.sameSubject check_bed25dc007e5_26.subject = .yes ∧
      ∀ v ∈ check_bed25dc007e5_26.verbs, e.measure v check_bed25dc007e5_26.subject = .yes) ∧
    review check_bed25dc007e5_26 {e with outcome := f} = ((review check_bed25dc007e5_26 e).1, f check_bed25dc007e5_26.subject) :=
  ⟨recorded_iff check_bed25dc007e5_26 e, outcome_independent check_bed25dc007e5_26 e f⟩
example : tests check_bed25dc007e5_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第四条（节选）　本省鼓励、支持、引导民营经济组织深度融入共建“一带一路”大格局，参与新时代西部大开发、黄河流域生态保护和高质量发展、西部陆海新通道、西安区域科技创新中心等建设，促进民营经济与县域经济、开放型经济、数字经济融合发展。
地方治理明确措施的记录
-/
def check_5824505e4a11_4 : Rule :=
  ⟨"本省鼓励、支持、引导民营经济组织深度融入共建“一带一路”大格局，参与新时代西部大开发、黄河流域生态保护和高质量发展、西部陆海新通道、西安区域科技创新中心等建设，", ["促进"], "民营经济与县域经济、开放型经济、数字经济融合发展"⟩
theorem rule_5824505e4a11_4 (e : Evidence) (f : String → Fact) :
    ((review check_5824505e4a11_4 e).1 = .recorded ↔
      check_5824505e4a11_4.verbs ≠ [] ∧ e.scope check_5824505e4a11_4.context = .yes ∧
      e.sameSubject check_5824505e4a11_4.subject = .yes ∧
      ∀ v ∈ check_5824505e4a11_4.verbs, e.measure v check_5824505e4a11_4.subject = .yes) ∧
    review check_5824505e4a11_4 {e with outcome := f} = ((review check_5824505e4a11_4 e).1, f check_5824505e4a11_4.subject) :=
  ⟨recorded_iff check_5824505e4a11_4 e, outcome_independent check_5824505e4a11_4 e f⟩
example : tests check_5824505e4a11_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十六条（节选）　〔工作责任制〕各级人民政府对本行政区域的突发事件应对工作实行行政领导负责制，建立健全24小时值守应急管理制度，落实应急管理责任，及时处置、上报突发事件。
地方治理明确措施的记录
-/
def check_8aee92e0b832_16 : Rule :=
  ⟨"〔工作责任制〕各级人民政府对本行政区域的突发事件应对工作实行行政领导负责制，", ["建立"], "健全24小时值守应急管理制度"⟩
theorem rule_8aee92e0b832_16 (e : Evidence) (f : String → Fact) :
    ((review check_8aee92e0b832_16 e).1 = .recorded ↔
      check_8aee92e0b832_16.verbs ≠ [] ∧ e.scope check_8aee92e0b832_16.context = .yes ∧
      e.sameSubject check_8aee92e0b832_16.subject = .yes ∧
      ∀ v ∈ check_8aee92e0b832_16.verbs, e.measure v check_8aee92e0b832_16.subject = .yes) ∧
    review check_8aee92e0b832_16 {e with outcome := f} = ((review check_8aee92e0b832_16 e).1, f check_8aee92e0b832_16.subject) :=
  ⟨recorded_iff check_8aee92e0b832_16 e, outcome_independent check_8aee92e0b832_16 e f⟩
example : tests check_8aee92e0b832_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十条（节选）　省红十字会在中国红十字会总会统一协调和指导下，积极参与国际红十字运动事务，加强与“一带一路”沿线国家和地区人道领域交流合作，加强省际间以及与香港特别行政区、澳门特别行政区红十字会、台湾地区红十字组织的交流合作。
地方治理明确措施的记录
-/
def check_16098ed68b90_10 : Rule :=
  ⟨"省红十字会在中国红十字会总会统一协调和指导下，积极参与国际红十字运动事务，加强与“一带一路”沿线国家和地区人道领域交流合作，", ["加强"], "省际间以及与香港特别行政区、澳门特别行政区红十字会、台湾地区红十字组织的交流合作"⟩
theorem rule_16098ed68b90_10 (e : Evidence) (f : String → Fact) :
    ((review check_16098ed68b90_10 e).1 = .recorded ↔
      check_16098ed68b90_10.verbs ≠ [] ∧ e.scope check_16098ed68b90_10.context = .yes ∧
      e.sameSubject check_16098ed68b90_10.subject = .yes ∧
      ∀ v ∈ check_16098ed68b90_10.verbs, e.measure v check_16098ed68b90_10.subject = .yes) ∧
    review check_16098ed68b90_10 {e with outcome := f} = ((review check_16098ed68b90_10 e).1, f check_16098ed68b90_10.subject) :=
  ⟨recorded_iff check_16098ed68b90_10 e, outcome_independent check_16098ed68b90_10 e f⟩
example : tests check_16098ed68b90_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第一条（节选）　为实施《中华人民共和国统计法》，加强统计工作的管理和监督，保障统计资料的准确性和及时性，结合本省实际，制定本法。
地方治理明确措施的记录
-/
def check_6130e969ab9d_1 : Rule :=
  ⟨"为实施《中华人民共和国统计法》，", ["加强"], "统计工作的管理和监督"⟩
theorem rule_6130e969ab9d_1 (e : Evidence) (f : String → Fact) :
    ((review check_6130e969ab9d_1 e).1 = .recorded ↔
      check_6130e969ab9d_1.verbs ≠ [] ∧ e.scope check_6130e969ab9d_1.context = .yes ∧
      e.sameSubject check_6130e969ab9d_1.subject = .yes ∧
      ∀ v ∈ check_6130e969ab9d_1.verbs, e.measure v check_6130e969ab9d_1.subject = .yes) ∧
    review check_6130e969ab9d_1 {e with outcome := f} = ((review check_6130e969ab9d_1 e).1, f check_6130e969ab9d_1.subject) :=
  ⟨recorded_iff check_6130e969ab9d_1 e, outcome_independent check_6130e969ab9d_1 e f⟩
example : tests check_6130e969ab9d_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十四条（节选）　各级人民政府创造公平就业的环境，消除就业歧视，保障劳动者公平就业权利。
地方治理明确措施的记录
-/
def check_561be661a124_14 : Rule :=
  ⟨"各级人民政府创造公平就业的环境，消除就业歧视，", ["保障"], "劳动者公平就业权利"⟩
theorem rule_561be661a124_14 (e : Evidence) (f : String → Fact) :
    ((review check_561be661a124_14 e).1 = .recorded ↔
      check_561be661a124_14.verbs ≠ [] ∧ e.scope check_561be661a124_14.context = .yes ∧
      e.sameSubject check_561be661a124_14.subject = .yes ∧
      ∀ v ∈ check_561be661a124_14.verbs, e.measure v check_561be661a124_14.subject = .yes) ∧
    review check_561be661a124_14 {e with outcome := f} = ((review check_561be661a124_14 e).1, f check_561be661a124_14.subject) :=
  ⟨recorded_iff check_561be661a124_14 e, outcome_independent check_561be661a124_14 e f⟩
example : tests check_561be661a124_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十六条（节选）　国家和省规定放开价格的建筑材料、设备等，实行市场价格。
地方治理明确措施的记录
-/
def check_7e62a9b07b49_26 : Rule :=
  ⟨"国家和省规定放开价格的建筑材料、设备等，", ["实行"], "市场价格"⟩
theorem rule_7e62a9b07b49_26 (e : Evidence) (f : String → Fact) :
    ((review check_7e62a9b07b49_26 e).1 = .recorded ↔
      check_7e62a9b07b49_26.verbs ≠ [] ∧ e.scope check_7e62a9b07b49_26.context = .yes ∧
      e.sameSubject check_7e62a9b07b49_26.subject = .yes ∧
      ∀ v ∈ check_7e62a9b07b49_26.verbs, e.measure v check_7e62a9b07b49_26.subject = .yes) ∧
    review check_7e62a9b07b49_26 {e with outcome := f} = ((review check_7e62a9b07b49_26 e).1, f check_7e62a9b07b49_26.subject) :=
  ⟨recorded_iff check_7e62a9b07b49_26 e, outcome_independent check_7e62a9b07b49_26 e f⟩
example : tests check_7e62a9b07b49_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第四条（节选）　志愿服务组织、志愿者开展志愿服务活动，遵循自愿、无偿、平等、诚信、合法的原则。
方针原则的适用记录
-/
def check_9a8640773da2_4 : Rule :=
  ⟨"志愿服务组织、志愿者开展志愿服务活动，", ["遵循"], "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_9a8640773da2_4 (e : Evidence) (f : String → Fact) :
    ((review check_9a8640773da2_4 e).1 = .recorded ↔
      check_9a8640773da2_4.verbs ≠ [] ∧ e.scope check_9a8640773da2_4.context = .yes ∧
      e.sameSubject check_9a8640773da2_4.subject = .yes ∧
      ∀ v ∈ check_9a8640773da2_4.verbs, e.measure v check_9a8640773da2_4.subject = .yes) ∧
    review check_9a8640773da2_4 {e with outcome := f} = ((review check_9a8640773da2_4 e).1, f check_9a8640773da2_4.subject) :=
  ⟨recorded_iff check_9a8640773da2_4 e, outcome_independent check_9a8640773da2_4 e f⟩
example : tests check_9a8640773da2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三十二条（节选）　现代农业园区内种植业、养殖业及相应的农业生产设施、附属设施和深加工等用水、用电价格，执行省价格主管部门公布的农业用水、用电优惠价格标准。
地方治理明确措施的记录
-/
def check_959e08de7261_32 : Rule :=
  ⟨"现代农业园区内种植业、养殖业及相应的农业生产设施、附属设施和深加工等用水、用电价格，", ["执行"], "省价格主管部门公布的农业用水、用电优惠价格标准"⟩
theorem rule_959e08de7261_32 (e : Evidence) (f : String → Fact) :
    ((review check_959e08de7261_32 e).1 = .recorded ↔
      check_959e08de7261_32.verbs ≠ [] ∧ e.scope check_959e08de7261_32.context = .yes ∧
      e.sameSubject check_959e08de7261_32.subject = .yes ∧
      ∀ v ∈ check_959e08de7261_32.verbs, e.measure v check_959e08de7261_32.subject = .yes) ∧
    review check_959e08de7261_32 {e with outcome := f} = ((review check_959e08de7261_32 e).1, f check_959e08de7261_32.subject) :=
  ⟨recorded_iff check_959e08de7261_32 e, outcome_independent check_959e08de7261_32 e f⟩
example : tests check_959e08de7261_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第九条（节选）　贯彻执行国家有关法律、法规和政策；
方针原则的适用记录
-/
def check_e3264b2340ff_9 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["贯彻"], "执行国家有关法律、法规和政策"⟩
theorem rule_e3264b2340ff_9 (e : Evidence) (f : String → Fact) :
    ((review check_e3264b2340ff_9 e).1 = .recorded ↔
      check_e3264b2340ff_9.verbs ≠ [] ∧ e.scope check_e3264b2340ff_9.context = .yes ∧
      e.sameSubject check_e3264b2340ff_9.subject = .yes ∧
      ∀ v ∈ check_e3264b2340ff_9.verbs, e.measure v check_e3264b2340ff_9.subject = .yes) ∧
    review check_e3264b2340ff_9 {e with outcome := f} = ((review check_e3264b2340ff_9 e).1, f check_e3264b2340ff_9.subject) :=
  ⟨recorded_iff check_e3264b2340ff_9 e, outcome_independent check_e3264b2340ff_9 e f⟩
example : tests check_e3264b2340ff_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第二十三条（节选）　董事会向股东会或者股东代表会负责，执行股东会或者股东代表会决议，处理股东会或者股东代表会议闭会期间的日常业务，以及行使企业章程规定的其他职权。
地方治理明确措施的记录
-/
def check_10fc39ce3a38_23 : Rule :=
  ⟨"董事会向股东会或者股东代表会负责，", ["执行"], "股东会或者股东代表会决议"⟩
theorem rule_10fc39ce3a38_23 (e : Evidence) (f : String → Fact) :
    ((review check_10fc39ce3a38_23 e).1 = .recorded ↔
      check_10fc39ce3a38_23.verbs ≠ [] ∧ e.scope check_10fc39ce3a38_23.context = .yes ∧
      e.sameSubject check_10fc39ce3a38_23.subject = .yes ∧
      ∀ v ∈ check_10fc39ce3a38_23.verbs, e.measure v check_10fc39ce3a38_23.subject = .yes) ∧
    review check_10fc39ce3a38_23 {e with outcome := f} = ((review check_10fc39ce3a38_23 e).1, f check_10fc39ce3a38_23.subject) :=
  ⟨recorded_iff check_10fc39ce3a38_23 e, outcome_independent check_10fc39ce3a38_23 e f⟩
example : tests check_10fc39ce3a38_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十条（节选）　县级以上发展和改革、科学技术、工业和信息化、自然资源、财政、住房和城乡建设、农业农村、林业、生态环境等有关主管部门在对高新技术企业和高新技术产业发展项目的立项、用地、技术改造等方面予以支持，优先支持企业高新技术自主创新、集成创新和引进消化吸收再创新，鼓励企业运用高新技术改造和提升传统产业，引导企业推广应用节能降耗、环境保护和可再生资源利用技术。
鼓励和支持措施的记录
-/
def check_28b65dc24aef_10 : Rule :=
  ⟨"县级以上发展和改革、科学技术、工业和信息化、自然资源、财政、住房和城乡建设、农业农村、林业、生态环境等有关主管部门在对高新技术企业和高新技术产业发展项目的立项、用地、技术改造等方面予以支持，优先", ["支持"], "企业高新技术自主创新、集成创新和引进消化吸收再创新"⟩
theorem rule_28b65dc24aef_10 (e : Evidence) (f : String → Fact) :
    ((review check_28b65dc24aef_10 e).1 = .recorded ↔
      check_28b65dc24aef_10.verbs ≠ [] ∧ e.scope check_28b65dc24aef_10.context = .yes ∧
      e.sameSubject check_28b65dc24aef_10.subject = .yes ∧
      ∀ v ∈ check_28b65dc24aef_10.verbs, e.measure v check_28b65dc24aef_10.subject = .yes) ∧
    review check_28b65dc24aef_10 {e with outcome := f} = ((review check_28b65dc24aef_10 e).1, f check_28b65dc24aef_10.subject) :=
  ⟨recorded_iff check_28b65dc24aef_10 e, outcome_independent check_28b65dc24aef_10 e f⟩
example : tests check_28b65dc24aef_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
