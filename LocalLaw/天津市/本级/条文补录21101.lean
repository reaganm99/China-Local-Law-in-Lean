import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第八条（节选）　鼓励、支持管委会创新管理体制和运营模式，根据精简、高效的原则和市人民政府授予的权限，实行企业化管理，对管委会负责人和高级管理人员实行竞争选拔制和任期目标制，推行全员聘任制，自主决定机构设置和岗位设置，建立岗位绩效工资体系。
地方治理明确措施的记录
-/
def check_3a3560ea55e1_8 : Rule :=
  ⟨"鼓励、支持管委会创新管理体制和运营模式，根据精简、高效的原则和市人民政府授予的权限，", ["实行"], "企业化管理"⟩
theorem rule_3a3560ea55e1_8 (e : Evidence) (f : String → Fact) :
    ((review check_3a3560ea55e1_8 e).1 = .recorded ↔
      check_3a3560ea55e1_8.verbs ≠ [] ∧ e.scope check_3a3560ea55e1_8.context = .yes ∧
      e.sameSubject check_3a3560ea55e1_8.subject = .yes ∧
      ∀ v ∈ check_3a3560ea55e1_8.verbs, e.measure v check_3a3560ea55e1_8.subject = .yes) ∧
    review check_3a3560ea55e1_8 {e with outcome := f} = ((review check_3a3560ea55e1_8 e).1, f check_3a3560ea55e1_8.subject) :=
  ⟨recorded_iff check_3a3560ea55e1_8 e, outcome_independent check_3a3560ea55e1_8 e f⟩
example : tests check_3a3560ea55e1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第六条（节选）　本市加强与北京市、河北省以及其他地区专利促进工作的交流和协作，建立健全专利促进工作区域协同机制，集聚专利资源，加快成果转化。
地方治理明确措施的记录
-/
def check_2e1a026705c4_6 : Rule :=
  ⟨"本市加强与北京市、河北省以及其他地区专利促进工作的交流和协作，", ["建立"], "健全专利促进工作区域协同机制"⟩
theorem rule_2e1a026705c4_6 (e : Evidence) (f : String → Fact) :
    ((review check_2e1a026705c4_6 e).1 = .recorded ↔
      check_2e1a026705c4_6.verbs ≠ [] ∧ e.scope check_2e1a026705c4_6.context = .yes ∧
      e.sameSubject check_2e1a026705c4_6.subject = .yes ∧
      ∀ v ∈ check_2e1a026705c4_6.verbs, e.measure v check_2e1a026705c4_6.subject = .yes) ∧
    review check_2e1a026705c4_6 {e with outcome := f} = ((review check_2e1a026705c4_6 e).1, f check_2e1a026705c4_6.subject) :=
  ⟨recorded_iff check_2e1a026705c4_6 e, outcome_independent check_2e1a026705c4_6 e f⟩
example : tests check_2e1a026705c4_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二条（节选）　本市依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，开展人口与计划生育工作。
地方治理明确措施的记录
-/
def check_a0fc0b3c2f55_2 : Rule :=
  ⟨"本市依靠宣传教育、科学技术进步、综合服务、建立健全奖励和社会保障制度，", ["开展"], "人口与计划生育工作"⟩
theorem rule_a0fc0b3c2f55_2 (e : Evidence) (f : String → Fact) :
    ((review check_a0fc0b3c2f55_2 e).1 = .recorded ↔
      check_a0fc0b3c2f55_2.verbs ≠ [] ∧ e.scope check_a0fc0b3c2f55_2.context = .yes ∧
      e.sameSubject check_a0fc0b3c2f55_2.subject = .yes ∧
      ∀ v ∈ check_a0fc0b3c2f55_2.verbs, e.measure v check_a0fc0b3c2f55_2.subject = .yes) ∧
    review check_a0fc0b3c2f55_2 {e with outcome := f} = ((review check_a0fc0b3c2f55_2 e).1, f check_a0fc0b3c2f55_2.subject) :=
  ⟨recorded_iff check_a0fc0b3c2f55_2 e, outcome_independent check_a0fc0b3c2f55_2 e f⟩
example : tests check_a0fc0b3c2f55_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第十一条（节选）　本市加强与北京市、河北省及其他地区的交流合作，促进会展业区域协同发展，推动会展资源共享和有序流动，探索特色展会联展、巡展，深化会展产业合作，共同打造具有国际影响力的品牌展会。
地方治理明确措施的记录
-/
def check_cadd6af4b158_11 : Rule :=
  ⟨"本市加强与北京市、河北省及其他地区的交流合作，", ["促进"], "会展业区域协同发展"⟩
theorem rule_cadd6af4b158_11 (e : Evidence) (f : String → Fact) :
    ((review check_cadd6af4b158_11 e).1 = .recorded ↔
      check_cadd6af4b158_11.verbs ≠ [] ∧ e.scope check_cadd6af4b158_11.context = .yes ∧
      e.sameSubject check_cadd6af4b158_11.subject = .yes ∧
      ∀ v ∈ check_cadd6af4b158_11.verbs, e.measure v check_cadd6af4b158_11.subject = .yes) ∧
    review check_cadd6af4b158_11 {e with outcome := f} = ((review check_cadd6af4b158_11 e).1, f check_cadd6af4b158_11.subject) :=
  ⟨recorded_iff check_cadd6af4b158_11 e, outcome_independent check_cadd6af4b158_11 e f⟩
example : tests check_cadd6af4b158_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第五条（节选）　紧紧围绕重点产业、战略性新兴产业、未来产业，促进智能技术、数字技术、绿色技术等赋能产业发展，推动产业高端化、智能化、绿色化发展，打造带动全市高质量发展的重要动力引擎和新的增长极。
地方治理明确措施的记录
-/
def check_02801c824f6b_5 : Rule :=
  ⟨"紧紧围绕重点产业、战略性新兴产业、未来产业，", ["促进"], "智能技术、数字技术、绿色技术等赋能产业发展"⟩
theorem rule_02801c824f6b_5 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_5 e).1 = .recorded ↔
      check_02801c824f6b_5.verbs ≠ [] ∧ e.scope check_02801c824f6b_5.context = .yes ∧
      e.sameSubject check_02801c824f6b_5.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_5.verbs, e.measure v check_02801c824f6b_5.subject = .yes) ∧
    review check_02801c824f6b_5 {e with outcome := f} = ((review check_02801c824f6b_5 e).1, f check_02801c824f6b_5.subject) :=
  ⟨recorded_iff check_02801c824f6b_5 e, outcome_independent check_02801c824f6b_5 e f⟩
example : tests check_02801c824f6b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第八条（节选）　本市加强与北京市、河北省等地区在智能网联汽车领域的协同创新，推动政策互认、标准兼容、场景联通、服务共享、产业协作，为多场景、跨区域的智能网联汽车创新应用活动提供支持，促进区域产业布局优化和产业链上下游协同，推动京津冀智能网联新能源汽车国家先进制造业集群建设。
地方治理明确措施的记录
-/
def check_2deb94a4c7e5_8 : Rule :=
  ⟨"本市加强与北京市、河北省等地区在智能网联汽车领域的协同创新，", ["推动"], "政策互认、标准兼容、场景联通、服务共享、产业协作"⟩
theorem rule_2deb94a4c7e5_8 (e : Evidence) (f : String → Fact) :
    ((review check_2deb94a4c7e5_8 e).1 = .recorded ↔
      check_2deb94a4c7e5_8.verbs ≠ [] ∧ e.scope check_2deb94a4c7e5_8.context = .yes ∧
      e.sameSubject check_2deb94a4c7e5_8.subject = .yes ∧
      ∀ v ∈ check_2deb94a4c7e5_8.verbs, e.measure v check_2deb94a4c7e5_8.subject = .yes) ∧
    review check_2deb94a4c7e5_8 {e with outcome := f} = ((review check_2deb94a4c7e5_8 e).1, f check_2deb94a4c7e5_8.subject) :=
  ⟨recorded_iff check_2deb94a4c7e5_8 e, outcome_independent check_2deb94a4c7e5_8 e f⟩
example : tests check_2deb94a4c7e5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十七条（节选）　本市通过设立政策性担保资金等方式，支持担保机构为科技企业实施科技成果转化提供贷款担保。
鼓励和支持措施的记录
-/
def check_6fa23c517bf7_37 : Rule :=
  ⟨"本市通过设立政策性担保资金等方式，", ["支持"], "担保机构为科技企业实施科技成果转化提供贷款担保"⟩
theorem rule_6fa23c517bf7_37 (e : Evidence) (f : String → Fact) :
    ((review check_6fa23c517bf7_37 e).1 = .recorded ↔
      check_6fa23c517bf7_37.verbs ≠ [] ∧ e.scope check_6fa23c517bf7_37.context = .yes ∧
      e.sameSubject check_6fa23c517bf7_37.subject = .yes ∧
      ∀ v ∈ check_6fa23c517bf7_37.verbs, e.measure v check_6fa23c517bf7_37.subject = .yes) ∧
    review check_6fa23c517bf7_37 {e with outcome := f} = ((review check_6fa23c517bf7_37 e).1, f check_6fa23c517bf7_37.subject) :=
  ⟨recorded_iff check_6fa23c517bf7_37 e, outcome_independent check_6fa23c517bf7_37 e f⟩
example : tests check_6fa23c517bf7_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第五条（节选）　本市精神文明建设在党委统一领导下，实行政府组织推进、部门各负其责、全社会共同参与的工作机制。
地方治理明确措施的记录
-/
def check_11b3d906f18f_5 : Rule :=
  ⟨"本市精神文明建设在党委统一领导下，", ["实行"], "政府组织推进、部门各负其责、全社会共同参与的工作机制"⟩
theorem rule_11b3d906f18f_5 (e : Evidence) (f : String → Fact) :
    ((review check_11b3d906f18f_5 e).1 = .recorded ↔
      check_11b3d906f18f_5.verbs ≠ [] ∧ e.scope check_11b3d906f18f_5.context = .yes ∧
      e.sameSubject check_11b3d906f18f_5.subject = .yes ∧
      ∀ v ∈ check_11b3d906f18f_5.verbs, e.measure v check_11b3d906f18f_5.subject = .yes) ∧
    review check_11b3d906f18f_5 {e with outcome := f} = ((review check_11b3d906f18f_5 e).1, f check_11b3d906f18f_5.subject) :=
  ⟨recorded_iff check_11b3d906f18f_5 e, outcome_independent check_11b3d906f18f_5 e f⟩
example : tests check_11b3d906f18f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二条（节选）　区人民代表大会和乡、民族乡、镇人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_6c08b68ed8d9_2 : Rule :=
  ⟨"区人民代表大会和乡、民族乡、镇人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_6c08b68ed8d9_2 (e : Evidence) (f : String → Fact) :
    ((review check_6c08b68ed8d9_2 e).1 = .recorded ↔
      check_6c08b68ed8d9_2.verbs ≠ [] ∧ e.scope check_6c08b68ed8d9_2.context = .yes ∧
      e.sameSubject check_6c08b68ed8d9_2.subject = .yes ∧
      ∀ v ∈ check_6c08b68ed8d9_2.verbs, e.measure v check_6c08b68ed8d9_2.subject = .yes) ∧
    review check_6c08b68ed8d9_2 {e with outcome := f} = ((review check_6c08b68ed8d9_2 e).1, f check_6c08b68ed8d9_2.subject) :=
  ⟨recorded_iff check_6c08b68ed8d9_2 e, outcome_independent check_6c08b68ed8d9_2 e f⟩
example : tests check_6c08b68ed8d9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第三十五条（节选）　公布代表候选人名单按姓名笔画顺序排列。
地方治理明确措施的记录
-/
def check_6c08b68ed8d9_35 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["公布"], "代表候选人名单按姓名笔画顺序排列"⟩
theorem rule_6c08b68ed8d9_35 (e : Evidence) (f : String → Fact) :
    ((review check_6c08b68ed8d9_35 e).1 = .recorded ↔
      check_6c08b68ed8d9_35.verbs ≠ [] ∧ e.scope check_6c08b68ed8d9_35.context = .yes ∧
      e.sameSubject check_6c08b68ed8d9_35.subject = .yes ∧
      ∀ v ∈ check_6c08b68ed8d9_35.verbs, e.measure v check_6c08b68ed8d9_35.subject = .yes) ∧
    review check_6c08b68ed8d9_35 {e with outcome := f} = ((review check_6c08b68ed8d9_35 e).1, f check_6c08b68ed8d9_35.subject) :=
  ⟨recorded_iff check_6c08b68ed8d9_35 e, outcome_independent check_6c08b68ed8d9_35 e f⟩
example : tests check_6c08b68ed8d9_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第九条（节选）　本市加强与北京市、河北省以及周边地区在历史文化名城保护工作方面的区域协作，统筹推进大运河文化带、长城文化带等建设，塑造京津冀协同发展文化纽带，推进京津冀文化协同发展。
地方治理明确措施的记录
-/
def check_cb0a147a2168_9 : Rule :=
  ⟨"本市加强与北京市、河北省以及周边地区在历史文化名城保护工作方面的区域协作，", ["统筹"], "推进大运河文化带、长城文化带等建设"⟩
theorem rule_cb0a147a2168_9 (e : Evidence) (f : String → Fact) :
    ((review check_cb0a147a2168_9 e).1 = .recorded ↔
      check_cb0a147a2168_9.verbs ≠ [] ∧ e.scope check_cb0a147a2168_9.context = .yes ∧
      e.sameSubject check_cb0a147a2168_9.subject = .yes ∧
      ∀ v ∈ check_cb0a147a2168_9.verbs, e.measure v check_cb0a147a2168_9.subject = .yes) ∧
    review check_cb0a147a2168_9 {e with outcome := f} = ((review check_cb0a147a2168_9 e).1, f check_cb0a147a2168_9.subject) :=
  ⟨recorded_iff check_cb0a147a2168_9 e, outcome_independent check_cb0a147a2168_9 e f⟩
example : tests check_cb0a147a2168_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第四十条（节选）　支持与历史文化名城保护相关的传统工匠的培养、传统工艺的传承利用、传统材料的生产，依法保护相关知识产权。
地方治理明确措施的记录
-/
def check_cb0a147a2168_40 : Rule :=
  ⟨"支持与历史文化名城保护相关的传统工匠的培养、传统工艺的传承利用、传统材料的生产，依法", ["保护"], "相关知识产权"⟩
theorem rule_cb0a147a2168_40 (e : Evidence) (f : String → Fact) :
    ((review check_cb0a147a2168_40 e).1 = .recorded ↔
      check_cb0a147a2168_40.verbs ≠ [] ∧ e.scope check_cb0a147a2168_40.context = .yes ∧
      e.sameSubject check_cb0a147a2168_40.subject = .yes ∧
      ∀ v ∈ check_cb0a147a2168_40.verbs, e.measure v check_cb0a147a2168_40.subject = .yes) ∧
    review check_cb0a147a2168_40 {e with outcome := f} = ((review check_cb0a147a2168_40 e).1, f check_cb0a147a2168_40.subject) :=
  ⟨recorded_iff check_cb0a147a2168_40 e, outcome_independent check_cb0a147a2168_40 e f⟩
example : tests check_cb0a147a2168_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第七条（节选）　本市支持、推动司法鉴定机构规范化、规模化、专业化发展，鼓励高等学校、科研机构、医疗机构等单位，建设高水平司法鉴定机构。
鼓励和支持措施的记录
-/
def check_ee98dc9bc782_7 : Rule :=
  ⟨"本市支持、推动司法鉴定机构规范化、规模化、专业化发展，", ["鼓励"], "高等学校、科研机构、医疗机构等单位"⟩
theorem rule_ee98dc9bc782_7 (e : Evidence) (f : String → Fact) :
    ((review check_ee98dc9bc782_7 e).1 = .recorded ↔
      check_ee98dc9bc782_7.verbs ≠ [] ∧ e.scope check_ee98dc9bc782_7.context = .yes ∧
      e.sameSubject check_ee98dc9bc782_7.subject = .yes ∧
      ∀ v ∈ check_ee98dc9bc782_7.verbs, e.measure v check_ee98dc9bc782_7.subject = .yes) ∧
    review check_ee98dc9bc782_7 {e with outcome := f} = ((review check_ee98dc9bc782_7 e).1, f check_ee98dc9bc782_7.subject) :=
  ⟨recorded_iff check_ee98dc9bc782_7 e, outcome_independent check_ee98dc9bc782_7 e f⟩
example : tests check_ee98dc9bc782_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第三条（节选）　本市严格落实十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持节约集约用地，实行土地用途管制制度，优化土地资源配置，促进生态文明建设。
地方治理明确措施的记录
-/
def check_a4b35057b5bb_3 : Rule :=
  ⟨"本市严格", ["落实"], "十分珍惜、合理利用土地和切实保护耕地的基本国策"⟩
theorem rule_a4b35057b5bb_3 (e : Evidence) (f : String → Fact) :
    ((review check_a4b35057b5bb_3 e).1 = .recorded ↔
      check_a4b35057b5bb_3.verbs ≠ [] ∧ e.scope check_a4b35057b5bb_3.context = .yes ∧
      e.sameSubject check_a4b35057b5bb_3.subject = .yes ∧
      ∀ v ∈ check_a4b35057b5bb_3.verbs, e.measure v check_a4b35057b5bb_3.subject = .yes) ∧
    review check_a4b35057b5bb_3 {e with outcome := f} = ((review check_a4b35057b5bb_3 e).1, f check_a4b35057b5bb_3.subject) :=
  ⟨recorded_iff check_a4b35057b5bb_3 e, outcome_independent check_a4b35057b5bb_3 e f⟩
example : tests check_a4b35057b5bb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第九条（节选）　本市鼓励、支持、引导各类市场主体参与城市更新、投资建设运营城市更新项目，支持多领域专业力量和服务机构参与城市更新，畅通参与渠道，依法保障其合法权益。
鼓励和支持措施的记录
-/
def check_b8083ba54a43_9 : Rule :=
  ⟨"本市鼓励、支持、引导各类市场主体参与城市更新、投资建设运营城市更新项目，", ["支持"], "多领域专业力量和服务机构参与城市更新"⟩
theorem rule_b8083ba54a43_9 (e : Evidence) (f : String → Fact) :
    ((review check_b8083ba54a43_9 e).1 = .recorded ↔
      check_b8083ba54a43_9.verbs ≠ [] ∧ e.scope check_b8083ba54a43_9.context = .yes ∧
      e.sameSubject check_b8083ba54a43_9.subject = .yes ∧
      ∀ v ∈ check_b8083ba54a43_9.verbs, e.measure v check_b8083ba54a43_9.subject = .yes) ∧
    review check_b8083ba54a43_9 {e with outcome := f} = ((review check_b8083ba54a43_9 e).1, f check_b8083ba54a43_9.subject) :=
  ⟨recorded_iff check_b8083ba54a43_9 e, outcome_independent check_b8083ba54a43_9 e f⟩
example : tests check_b8083ba54a43_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十条（节选）　设立由政府代表、企业代表、工会代表和退休人员代表组成的养老保险监督机构，加强对养老保险法律、法规、规章执行情况和基金管理工作的监督。
地方治理明确措施的记录
-/
def check_8f06f2d45a09_30 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["设立"], "由政府代表、企业代表、工会代表和退休人员代表组成的养老保险监督机构"⟩
theorem rule_8f06f2d45a09_30 (e : Evidence) (f : String → Fact) :
    ((review check_8f06f2d45a09_30 e).1 = .recorded ↔
      check_8f06f2d45a09_30.verbs ≠ [] ∧ e.scope check_8f06f2d45a09_30.context = .yes ∧
      e.sameSubject check_8f06f2d45a09_30.subject = .yes ∧
      ∀ v ∈ check_8f06f2d45a09_30.verbs, e.measure v check_8f06f2d45a09_30.subject = .yes) ∧
    review check_8f06f2d45a09_30 {e with outcome := f} = ((review check_8f06f2d45a09_30 e).1, f check_8f06f2d45a09_30.subject) :=
  ⟨recorded_iff check_8f06f2d45a09_30 e, outcome_independent check_8f06f2d45a09_30 e f⟩
example : tests check_8f06f2d45a09_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第二十四条（节选）　职工基本医疗保险基金和城乡居民基本医疗保险基金分别建账，分账核算，执行国家统一的基金财务制度、会计制度和基金预决算管理制度。
地方治理明确措施的记录
-/
def check_83ad3ddb4c04_24 : Rule :=
  ⟨"职工基本医疗保险基金和城乡居民基本医疗保险基金分别建账，分账核算，", ["执行"], "国家统一的基金财务制度、会计制度和基金预决算管理制度"⟩
theorem rule_83ad3ddb4c04_24 (e : Evidence) (f : String → Fact) :
    ((review check_83ad3ddb4c04_24 e).1 = .recorded ↔
      check_83ad3ddb4c04_24.verbs ≠ [] ∧ e.scope check_83ad3ddb4c04_24.context = .yes ∧
      e.sameSubject check_83ad3ddb4c04_24.subject = .yes ∧
      ∀ v ∈ check_83ad3ddb4c04_24.verbs, e.measure v check_83ad3ddb4c04_24.subject = .yes) ∧
    review check_83ad3ddb4c04_24 {e with outcome := f} = ((review check_83ad3ddb4c04_24 e).1, f check_83ad3ddb4c04_24.subject) :=
  ⟨recorded_iff check_83ad3ddb4c04_24 e, outcome_independent check_83ad3ddb4c04_24 e f⟩
example : tests check_83ad3ddb4c04_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第九条（节选）　本市落实妇女发展状况统计调查制度，完善性别统计监测指标，定期开展妇女发展状况和权益保障统计调查和分析，发布有关信息，为相关决策提供客观、全面、准确的依据。
地方治理明确措施的记录
-/
def check_a245b9d067f2_9 : Rule :=
  ⟨"本市", ["落实"], "妇女发展状况统计调查制度"⟩
theorem rule_a245b9d067f2_9 (e : Evidence) (f : String → Fact) :
    ((review check_a245b9d067f2_9 e).1 = .recorded ↔
      check_a245b9d067f2_9.verbs ≠ [] ∧ e.scope check_a245b9d067f2_9.context = .yes ∧
      e.sameSubject check_a245b9d067f2_9.subject = .yes ∧
      ∀ v ∈ check_a245b9d067f2_9.verbs, e.measure v check_a245b9d067f2_9.subject = .yes) ∧
    review check_a245b9d067f2_9 {e with outcome := f} = ((review check_a245b9d067f2_9 e).1, f check_a245b9d067f2_9.subject) :=
  ⟨recorded_iff check_a245b9d067f2_9 e, outcome_independent check_a245b9d067f2_9 e f⟩
example : tests check_a245b9d067f2_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第一条（节选）　为加强本市居民委员会的建设，促进城市基层社会主义民主和城市社会主义物质文明、精神文明建设的发展，根据《中华人民共和国城市居民委员会组织法》，结合本市情况，制定本办法。
地方治理明确措施的记录
-/
def check_20c636b1e497_1 : Rule :=
  ⟨"为加强本市居民委员会的建设，", ["促进"], "城市基层社会主义民主和城市社会主义物质文明、精神文明建设的发展"⟩
theorem rule_20c636b1e497_1 (e : Evidence) (f : String → Fact) :
    ((review check_20c636b1e497_1 e).1 = .recorded ↔
      check_20c636b1e497_1.verbs ≠ [] ∧ e.scope check_20c636b1e497_1.context = .yes ∧
      e.sameSubject check_20c636b1e497_1.subject = .yes ∧
      ∀ v ∈ check_20c636b1e497_1.verbs, e.measure v check_20c636b1e497_1.subject = .yes) ∧
    review check_20c636b1e497_1 {e with outcome := f} = ((review check_20c636b1e497_1 e).1, f check_20c636b1e497_1.subject) :=
  ⟨recorded_iff check_20c636b1e497_1 e, outcome_independent check_20c636b1e497_1 e f⟩
example : tests check_20c636b1e497_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十九条（节选）　在山地丘陵区，以饮用水水源保护区保护为重点，采取预防保护、自然修复和综合治理措施，配套建设植物过滤带，积极推广沼气，加强清洁小流域建设，依法严格控制化肥和农药的使用，防止和减少水土流失引起的面源污染。
地方治理明确措施的记录
-/
def check_7f837aac0764_19 : Rule :=
  ⟨"在山地丘陵区，以饮用水水源保护区保护为重点，", ["采取"], "预防保护、自然修复和综合治理措施"⟩
theorem rule_7f837aac0764_19 (e : Evidence) (f : String → Fact) :
    ((review check_7f837aac0764_19 e).1 = .recorded ↔
      check_7f837aac0764_19.verbs ≠ [] ∧ e.scope check_7f837aac0764_19.context = .yes ∧
      e.sameSubject check_7f837aac0764_19.subject = .yes ∧
      ∀ v ∈ check_7f837aac0764_19.verbs, e.measure v check_7f837aac0764_19.subject = .yes) ∧
    review check_7f837aac0764_19 {e with outcome := f} = ((review check_7f837aac0764_19 e).1, f check_7f837aac0764_19.subject) :=
  ⟨recorded_iff check_7f837aac0764_19 e, outcome_independent check_7f837aac0764_19 e f⟩
example : tests check_7f837aac0764_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第四十四条（节选）　本市通过保险费补贴等措施，支持发展种业生产保险。
鼓励和支持措施的记录
-/
def check_cde4d7109e23_44 : Rule :=
  ⟨"本市通过保险费补贴等措施，", ["支持"], "发展种业生产保险"⟩
theorem rule_cde4d7109e23_44 (e : Evidence) (f : String → Fact) :
    ((review check_cde4d7109e23_44 e).1 = .recorded ↔
      check_cde4d7109e23_44.verbs ≠ [] ∧ e.scope check_cde4d7109e23_44.context = .yes ∧
      e.sameSubject check_cde4d7109e23_44.subject = .yes ∧
      ∀ v ∈ check_cde4d7109e23_44.verbs, e.measure v check_cde4d7109e23_44.subject = .yes) ∧
    review check_cde4d7109e23_44 {e with outcome := f} = ((review check_cde4d7109e23_44 e).1, f check_cde4d7109e23_44.subject) :=
  ⟨recorded_iff check_cde4d7109e23_44 e, outcome_independent check_cde4d7109e23_44 e f⟩
example : tests check_cde4d7109e23_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三条（节选）　家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，弘扬社会主义先进文化、革命文化、中华优秀传统文化，促进未成年人健康成长。
地方治理明确措施的记录
-/
def check_c3fd5a83cc88_3 : Rule :=
  ⟨"家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，", ["弘扬"], "社会主义先进文化、革命文化、中华优秀传统文化"⟩
theorem rule_c3fd5a83cc88_3 (e : Evidence) (f : String → Fact) :
    ((review check_c3fd5a83cc88_3 e).1 = .recorded ↔
      check_c3fd5a83cc88_3.verbs ≠ [] ∧ e.scope check_c3fd5a83cc88_3.context = .yes ∧
      e.sameSubject check_c3fd5a83cc88_3.subject = .yes ∧
      ∀ v ∈ check_c3fd5a83cc88_3.verbs, e.measure v check_c3fd5a83cc88_3.subject = .yes) ∧
    review check_c3fd5a83cc88_3 {e with outcome := f} = ((review check_c3fd5a83cc88_3 e).1, f check_c3fd5a83cc88_3.subject) :=
  ⟨recorded_iff check_c3fd5a83cc88_3 e, outcome_independent check_c3fd5a83cc88_3 e f⟩
example : tests check_c3fd5a83cc88_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第三条（节选）　市和区市场监督管理部门是市场主体的登记机关，负责本行政区域内市场主体登记管理工作，加强统筹指导和监督管理。
地方治理明确措施的记录
-/
def check_7ca75783b055_3 : Rule :=
  ⟨"市和区市场监督管理部门是市场主体的登记机关，负责本行政区域内市场主体登记管理工作，", ["加强"], "统筹指导和监督管理"⟩
theorem rule_7ca75783b055_3 (e : Evidence) (f : String → Fact) :
    ((review check_7ca75783b055_3 e).1 = .recorded ↔
      check_7ca75783b055_3.verbs ≠ [] ∧ e.scope check_7ca75783b055_3.context = .yes ∧
      e.sameSubject check_7ca75783b055_3.subject = .yes ∧
      ∀ v ∈ check_7ca75783b055_3.verbs, e.measure v check_7ca75783b055_3.subject = .yes) ∧
    review check_7ca75783b055_3 {e with outcome := f} = ((review check_7ca75783b055_3 e).1, f check_7ca75783b055_3.subject) :=
  ⟨recorded_iff check_7ca75783b055_3 e, outcome_independent check_7ca75783b055_3 e f⟩
example : tests check_7ca75783b055_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十条（节选）　本市加强与北京市、河北省平安建设合作与交流，在信息共享、重大突发事件处置、矛盾风险防范与化解等方面加强协作，促进京津冀平安建设协同发展。
地方治理明确措施的记录
-/
def check_28bde0b0a6f8_10 : Rule :=
  ⟨"本市加强与北京市、河北省平安建设合作与交流，在信息共享、重大突发事件处置、矛盾风险防范与化解等方面加强协作，", ["促进"], "京津冀平安建设协同发展"⟩
theorem rule_28bde0b0a6f8_10 (e : Evidence) (f : String → Fact) :
    ((review check_28bde0b0a6f8_10 e).1 = .recorded ↔
      check_28bde0b0a6f8_10.verbs ≠ [] ∧ e.scope check_28bde0b0a6f8_10.context = .yes ∧
      e.sameSubject check_28bde0b0a6f8_10.subject = .yes ∧
      ∀ v ∈ check_28bde0b0a6f8_10.verbs, e.measure v check_28bde0b0a6f8_10.subject = .yes) ∧
    review check_28bde0b0a6f8_10 {e with outcome := f} = ((review check_28bde0b0a6f8_10 e).1, f check_28bde0b0a6f8_10.subject) :=
  ⟨recorded_iff check_28bde0b0a6f8_10 e, outcome_independent check_28bde0b0a6f8_10 e f⟩
example : tests check_28bde0b0a6f8_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第十七条（节选）　每年5月31日的“世界无烟日”，集中开展控制吸烟宣传，并倡导烟草制品销售者停止售烟一天、吸烟者停止吸烟一天。
地方治理明确措施的记录
-/
def check_50f9571e3ab5_17 : Rule :=
  ⟨"每年5月31日的“世界无烟日”，集中", ["开展"], "控制吸烟宣传"⟩
theorem rule_50f9571e3ab5_17 (e : Evidence) (f : String → Fact) :
    ((review check_50f9571e3ab5_17 e).1 = .recorded ↔
      check_50f9571e3ab5_17.verbs ≠ [] ∧ e.scope check_50f9571e3ab5_17.context = .yes ∧
      e.sameSubject check_50f9571e3ab5_17.subject = .yes ∧
      ∀ v ∈ check_50f9571e3ab5_17.verbs, e.measure v check_50f9571e3ab5_17.subject = .yes) ∧
    review check_50f9571e3ab5_17 {e with outcome := f} = ((review check_50f9571e3ab5_17 e).1, f check_50f9571e3ab5_17.subject) :=
  ⟨recorded_iff check_50f9571e3ab5_17 e, outcome_independent check_50f9571e3ab5_17 e f⟩
example : tests check_50f9571e3ab5_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十三条（节选）　积极争取国家有关部门支持，促进相关先进经验复制推广至天津港其他区域以及相关航运服务集聚区。
地方治理明确措施的记录
-/
def check_72f30b0c0fa3_43 : Rule :=
  ⟨"积极争取国家有关部门支持，", ["促进"], "相关先进经验复制推广至天津港其他区域以及相关航运服务集聚区"⟩
theorem rule_72f30b0c0fa3_43 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_43 e).1 = .recorded ↔
      check_72f30b0c0fa3_43.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_43.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_43.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_43.verbs, e.measure v check_72f30b0c0fa3_43.subject = .yes) ∧
    review check_72f30b0c0fa3_43 {e with outcome := f} = ((review check_72f30b0c0fa3_43 e).1, f check_72f30b0c0fa3_43.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_43 e, outcome_independent check_72f30b0c0fa3_43 e f⟩
example : tests check_72f30b0c0fa3_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十五条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立和落实档案工作责任制，依法健全档案管理制度，确定本单位档案工作组织结构、职责分工，落实档案工作领导责任、管理责任、执行责任，健全单位主要负责人承担档案完整与安全第一责任人职责相关制度，明确档案管理、档案基础设施建设、档案信息化等工作要求。
地方治理明确措施的记录
-/
def check_a01d2347a516_15 : Rule :=
  ⟨"按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立和落实档案工作责任制，依法", ["健全"], "档案管理制度"⟩
theorem rule_a01d2347a516_15 (e : Evidence) (f : String → Fact) :
    ((review check_a01d2347a516_15 e).1 = .recorded ↔
      check_a01d2347a516_15.verbs ≠ [] ∧ e.scope check_a01d2347a516_15.context = .yes ∧
      e.sameSubject check_a01d2347a516_15.subject = .yes ∧
      ∀ v ∈ check_a01d2347a516_15.verbs, e.measure v check_a01d2347a516_15.subject = .yes) ∧
    review check_a01d2347a516_15 {e with outcome := f} = ((review check_a01d2347a516_15 e).1, f check_a01d2347a516_15.subject) :=
  ⟨recorded_iff check_a01d2347a516_15 e, outcome_independent check_a01d2347a516_15 e f⟩
example : tests check_a01d2347a516_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十四条（节选）　各级人民政府有关部门支持特殊教育学校对具有接受教育能力但不能到校接受义务教育的适龄重度残疾儿童少年开展送教服务。
鼓励和支持措施的记录
-/
def check_f1feda06fcc4_24 : Rule :=
  ⟨"各级人民政府有关部门", ["支持"], "特殊教育学校对具有接受教育能力但不能到校接受义务教育的适龄重度残疾儿童少年开展送教服务"⟩
theorem rule_f1feda06fcc4_24 (e : Evidence) (f : String → Fact) :
    ((review check_f1feda06fcc4_24 e).1 = .recorded ↔
      check_f1feda06fcc4_24.verbs ≠ [] ∧ e.scope check_f1feda06fcc4_24.context = .yes ∧
      e.sameSubject check_f1feda06fcc4_24.subject = .yes ∧
      ∀ v ∈ check_f1feda06fcc4_24.verbs, e.measure v check_f1feda06fcc4_24.subject = .yes) ∧
    review check_f1feda06fcc4_24 {e with outcome := f} = ((review check_f1feda06fcc4_24 e).1, f check_f1feda06fcc4_24.subject) :=
  ⟨recorded_iff check_f1feda06fcc4_24 e, outcome_independent check_f1feda06fcc4_24 e f⟩
example : tests check_f1feda06fcc4_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第九条（节选）　本市加强与北京市、河北省在气候资源保护和开发利用领域的沟通协作，健全区域信息共享机制，优化气象探测设施布局，加强云水资源等方面的合作开发利用，推动京津冀气候资源保护和开发利用工作协同发展。
地方治理明确措施的记录
-/
def check_b1d0296d60e2_9 : Rule :=
  ⟨"本市加强与北京市、河北省在气候资源保护和开发利用领域的沟通协作，健全区域信息共享机制，", ["优化"], "气象探测设施布局"⟩
theorem rule_b1d0296d60e2_9 (e : Evidence) (f : String → Fact) :
    ((review check_b1d0296d60e2_9 e).1 = .recorded ↔
      check_b1d0296d60e2_9.verbs ≠ [] ∧ e.scope check_b1d0296d60e2_9.context = .yes ∧
      e.sameSubject check_b1d0296d60e2_9.subject = .yes ∧
      ∀ v ∈ check_b1d0296d60e2_9.verbs, e.measure v check_b1d0296d60e2_9.subject = .yes) ∧
    review check_b1d0296d60e2_9 {e with outcome := f} = ((review check_b1d0296d60e2_9 e).1, f check_b1d0296d60e2_9.subject) :=
  ⟨recorded_iff check_b1d0296d60e2_9 e, outcome_independent check_b1d0296d60e2_9 e f⟩
example : tests check_b1d0296d60e2_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十九条（节选）　本市推动与河北省建立引滦水环境补偿机制，促进水污染治理，保障水环境质量。
地方治理明确措施的记录
-/
def check_6796228f520e_69 : Rule :=
  ⟨"本市推动与河北省建立引滦水环境补偿机制，", ["促进"], "水污染治理"⟩
theorem rule_6796228f520e_69 (e : Evidence) (f : String → Fact) :
    ((review check_6796228f520e_69 e).1 = .recorded ↔
      check_6796228f520e_69.verbs ≠ [] ∧ e.scope check_6796228f520e_69.context = .yes ∧
      e.sameSubject check_6796228f520e_69.subject = .yes ∧
      ∀ v ∈ check_6796228f520e_69.verbs, e.measure v check_6796228f520e_69.subject = .yes) ∧
    review check_6796228f520e_69 {e with outcome := f} = ((review check_6796228f520e_69 e).1, f check_6796228f520e_69.subject) :=
  ⟨recorded_iff check_6796228f520e_69 e, outcome_independent check_6796228f520e_69 e f⟩
example : tests check_6796228f520e_69 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第四条（节选）　本市在国家有关部门的统筹指导下，加强与北京市、河北省和山西省、内蒙古自治区的协同，处理好上下游、左右岸、干支流关系，落实永定河全流域统一规划、统一治理、统一调度、统一管理要求。
地方治理明确措施的记录
-/
def check_1565e1b7abde_4 : Rule :=
  ⟨"本市在国家有关部门的统筹指导下，加强与北京市、河北省和山西省、内蒙古自治区的协同，处理好上下游、左右岸、干支流关系，", ["落实"], "永定河全流域统一规划、统一治理、统一调度、统一管理要求"⟩
theorem rule_1565e1b7abde_4 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_4 e).1 = .recorded ↔
      check_1565e1b7abde_4.verbs ≠ [] ∧ e.scope check_1565e1b7abde_4.context = .yes ∧
      e.sameSubject check_1565e1b7abde_4.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_4.verbs, e.measure v check_1565e1b7abde_4.subject = .yes) ∧
    review check_1565e1b7abde_4 {e with outcome := f} = ((review check_1565e1b7abde_4 e).1, f check_1565e1b7abde_4.subject) :=
  ⟨recorded_iff check_1565e1b7abde_4 e, outcome_independent check_1565e1b7abde_4 e f⟩
example : tests check_1565e1b7abde_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第八条（节选）　市和区司法行政部门是本行政区域法治宣传教育工作的主管部门，负责组织协调、监督指导、考核评估本行政区域的法治宣传教育工作，指导社会主义法治文化建设，组织开展法治宣传教育有关的培训考试，总结推广法治宣传教育先进经验和典型做法，推动开展法治示范创建、表彰奖励等工作。
地方治理明确措施的记录
-/
def check_aac27703cae1_8 : Rule :=
  ⟨"市和区司法行政部门是本行政区域法治宣传教育工作的主管部门，负责组织协调、监督指导、考核评估本行政区域的法治宣传教育工作，", ["指导"], "社会主义法治文化建设"⟩
theorem rule_aac27703cae1_8 (e : Evidence) (f : String → Fact) :
    ((review check_aac27703cae1_8 e).1 = .recorded ↔
      check_aac27703cae1_8.verbs ≠ [] ∧ e.scope check_aac27703cae1_8.context = .yes ∧
      e.sameSubject check_aac27703cae1_8.subject = .yes ∧
      ∀ v ∈ check_aac27703cae1_8.verbs, e.measure v check_aac27703cae1_8.subject = .yes) ∧
    review check_aac27703cae1_8 {e with outcome := f} = ((review check_aac27703cae1_8 e).1, f check_aac27703cae1_8.subject) :=
  ⟨recorded_iff check_aac27703cae1_8 e, outcome_independent check_aac27703cae1_8 e f⟩
example : tests check_aac27703cae1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十九条（节选）　本市加强与北京市、河北省以及其他地区的法治宣传教育合作，协同开展专项法治宣传教育和法治实践活动，促进京津冀区域普法效能和社会治理水平提升。
地方治理明确措施的记录
-/
def check_aac27703cae1_29 : Rule :=
  ⟨"本市加强与北京市、河北省以及其他地区的法治宣传教育合作，协同开展专项法治宣传教育和法治实践活动，", ["促进"], "京津冀区域普法效能和社会治理水平提升"⟩
theorem rule_aac27703cae1_29 (e : Evidence) (f : String → Fact) :
    ((review check_aac27703cae1_29 e).1 = .recorded ↔
      check_aac27703cae1_29.verbs ≠ [] ∧ e.scope check_aac27703cae1_29.context = .yes ∧
      e.sameSubject check_aac27703cae1_29.subject = .yes ∧
      ∀ v ∈ check_aac27703cae1_29.verbs, e.measure v check_aac27703cae1_29.subject = .yes) ∧
    review check_aac27703cae1_29 {e with outcome := f} = ((review check_aac27703cae1_29 e).1, f check_aac27703cae1_29.subject) :=
  ⟨recorded_iff check_aac27703cae1_29 e, outcome_independent check_aac27703cae1_29 e f⟩
example : tests check_aac27703cae1_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第九条（节选）　业主委员会和物业服务企业要在党组织的领导下开展物业管理活动，建立健全社区党组织领导下的居民委员会、业主委员会和物业服务企业议事协调机制。
地方治理明确措施的记录
-/
def check_d020bc3e5b24_9 : Rule :=
  ⟨"业主委员会和物业服务企业要在党组织的领导下开展物业管理活动，", ["建立"], "健全社区党组织领导下的居民委员会、业主委员会和物业服务企业议事协调机制"⟩
theorem rule_d020bc3e5b24_9 (e : Evidence) (f : String → Fact) :
    ((review check_d020bc3e5b24_9 e).1 = .recorded ↔
      check_d020bc3e5b24_9.verbs ≠ [] ∧ e.scope check_d020bc3e5b24_9.context = .yes ∧
      e.sameSubject check_d020bc3e5b24_9.subject = .yes ∧
      ∀ v ∈ check_d020bc3e5b24_9.verbs, e.measure v check_d020bc3e5b24_9.subject = .yes) ∧
    review check_d020bc3e5b24_9 {e with outcome := f} = ((review check_d020bc3e5b24_9 e).1, f check_d020bc3e5b24_9.subject) :=
  ⟨recorded_iff check_d020bc3e5b24_9 e, outcome_independent check_d020bc3e5b24_9 e f⟩
example : tests check_d020bc3e5b24_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第三条（节选）　本市对特种设备的生产、经营、使用，实施分类的、全过程的安全监督管理。
地方治理明确措施的记录
-/
def check_d171608ee244_3 : Rule :=
  ⟨"本市对特种设备的生产、经营、使用，", ["实施"], "分类的、全过程的安全监督管理"⟩
theorem rule_d171608ee244_3 (e : Evidence) (f : String → Fact) :
    ((review check_d171608ee244_3 e).1 = .recorded ↔
      check_d171608ee244_3.verbs ≠ [] ∧ e.scope check_d171608ee244_3.context = .yes ∧
      e.sameSubject check_d171608ee244_3.subject = .yes ∧
      ∀ v ∈ check_d171608ee244_3.verbs, e.measure v check_d171608ee244_3.subject = .yes) ∧
    review check_d171608ee244_3 {e with outcome := f} = ((review check_d171608ee244_3 e).1, f check_d171608ee244_3.subject) :=
  ⟨recorded_iff check_d171608ee244_3 e, outcome_independent check_d171608ee244_3 e f⟩
example : tests check_d171608ee244_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第二十四条（节选）　本市加强与北京市、河北省及其他地区的生态文明教育合作，采取交流宣传活动经验、联合开展宣传活动等方式，推进生态文明教育区域协同发展。
地方治理明确措施的记录
-/
def check_23eba352c589_24 : Rule :=
  ⟨"本市加强与北京市、河北省及其他地区的生态文明教育合作，", ["采取"], "交流宣传活动经验、联合开展宣传活动等方式"⟩
theorem rule_23eba352c589_24 (e : Evidence) (f : String → Fact) :
    ((review check_23eba352c589_24 e).1 = .recorded ↔
      check_23eba352c589_24.verbs ≠ [] ∧ e.scope check_23eba352c589_24.context = .yes ∧
      e.sameSubject check_23eba352c589_24.subject = .yes ∧
      ∀ v ∈ check_23eba352c589_24.verbs, e.measure v check_23eba352c589_24.subject = .yes) ∧
    review check_23eba352c589_24 {e with outcome := f} = ((review check_23eba352c589_24 e).1, f check_23eba352c589_24.subject) :=
  ⟨recorded_iff check_23eba352c589_24 e, outcome_independent check_23eba352c589_24 e f⟩
example : tests check_23eba352c589_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四十六条（节选）　预防和治理工业生产、建筑施工、交通运输和社会生活中所产生的环境噪声污染，保护和改善生活、生产环境，保障人体健康。
地方治理明确措施的记录
-/
def check_bff3b40f8659_46 : Rule :=
  ⟨"预防和治理工业生产、建筑施工、交通运输和社会生活中所产生的环境噪声污染，保护和改善生活、生产环境，", ["保障"], "人体健康"⟩
theorem rule_bff3b40f8659_46 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_46 e).1 = .recorded ↔
      check_bff3b40f8659_46.verbs ≠ [] ∧ e.scope check_bff3b40f8659_46.context = .yes ∧
      e.sameSubject check_bff3b40f8659_46.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_46.verbs, e.measure v check_bff3b40f8659_46.subject = .yes) ∧
    review check_bff3b40f8659_46 {e with outcome := f} = ((review check_bff3b40f8659_46 e).1, f check_bff3b40f8659_46.subject) :=
  ⟨recorded_iff check_bff3b40f8659_46 e, outcome_independent check_bff3b40f8659_46 e f⟩
example : tests check_bff3b40f8659_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三条（节选）　本市坚持和发展新时代“枫桥经验”，践行以人民为中心的发展思想，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，坚持系统治理、依法治理、综合治理、源头治理，健全有机衔接、协调联动、高效便捷的矛盾纠纷多元化解机制，有效预防和化解矛盾纠纷，不断增强人民群众的获得感、幸福感、安全感。
方针原则的适用记录
-/
def check_2aa8d306f41a_3 : Rule :=
  ⟨"本市坚持和发展新时代“枫桥经验”，践行以人民为中心的发展思想，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，", ["坚持"], "系统治理、依法治理、综合治理、源头治理"⟩
theorem rule_2aa8d306f41a_3 (e : Evidence) (f : String → Fact) :
    ((review check_2aa8d306f41a_3 e).1 = .recorded ↔
      check_2aa8d306f41a_3.verbs ≠ [] ∧ e.scope check_2aa8d306f41a_3.context = .yes ∧
      e.sameSubject check_2aa8d306f41a_3.subject = .yes ∧
      ∀ v ∈ check_2aa8d306f41a_3.verbs, e.measure v check_2aa8d306f41a_3.subject = .yes) ∧
    review check_2aa8d306f41a_3 {e with outcome := f} = ((review check_2aa8d306f41a_3 e).1, f check_2aa8d306f41a_3.subject) :=
  ⟨recorded_iff check_2aa8d306f41a_3 e, outcome_independent check_2aa8d306f41a_3 e f⟩
example : tests check_2aa8d306f41a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十一条（节选）　本市加强与北京市、河北省等地的粮食安全保障工作协同，开展产销合作、监管执法、应急保供、人才建设等方面的协作交流，在统一监管标准、质量安全全程追溯、检验结果互认等方面加强协同联动和信息共享，提高区域粮食安全综合保障能力。
地方治理明确措施的记录
-/
def check_23a30bbbffe6_11 : Rule :=
  ⟨"本市加强与北京市、河北省等地的粮食安全保障工作协同，", ["开展"], "产销合作、监管执法、应急保供、人才建设等方面的协作交流"⟩
theorem rule_23a30bbbffe6_11 (e : Evidence) (f : String → Fact) :
    ((review check_23a30bbbffe6_11 e).1 = .recorded ↔
      check_23a30bbbffe6_11.verbs ≠ [] ∧ e.scope check_23a30bbbffe6_11.context = .yes ∧
      e.sameSubject check_23a30bbbffe6_11.subject = .yes ∧
      ∀ v ∈ check_23a30bbbffe6_11.verbs, e.measure v check_23a30bbbffe6_11.subject = .yes) ∧
    review check_23a30bbbffe6_11 {e with outcome := f} = ((review check_23a30bbbffe6_11 e).1, f check_23a30bbbffe6_11.subject) :=
  ⟨recorded_iff check_23a30bbbffe6_11 e, outcome_independent check_23a30bbbffe6_11 e f⟩
example : tests check_23a30bbbffe6_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三十九条（节选）　推动与其他省市档案馆、党史馆、纪念馆、博物馆、美术馆、图书馆等组建合作联盟，加强馆际红色资源共享和协作开发，开展红色资源巡展联展、人才培养等活动。
地方治理明确措施的记录
-/
def check_73ae437a02ae_39 : Rule :=
  ⟨"推动与其他省市档案馆、党史馆、纪念馆、博物馆、美术馆、图书馆等组建合作联盟，", ["加强"], "馆际红色资源共享和协作开发"⟩
theorem rule_73ae437a02ae_39 (e : Evidence) (f : String → Fact) :
    ((review check_73ae437a02ae_39 e).1 = .recorded ↔
      check_73ae437a02ae_39.verbs ≠ [] ∧ e.scope check_73ae437a02ae_39.context = .yes ∧
      e.sameSubject check_73ae437a02ae_39.subject = .yes ∧
      ∀ v ∈ check_73ae437a02ae_39.verbs, e.measure v check_73ae437a02ae_39.subject = .yes) ∧
    review check_73ae437a02ae_39 {e with outcome := f} = ((review check_73ae437a02ae_39 e).1, f check_73ae437a02ae_39.subject) :=
  ⟨recorded_iff check_73ae437a02ae_39 e, outcome_independent check_73ae437a02ae_39 e f⟩
example : tests check_73ae437a02ae_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十三条（节选）　在统计法律、法规和统计制度以及国家有关规定之外提供的统计信息咨询，实行有偿服务。
地方治理明确措施的记录
-/
def check_4f213ae6c14b_23 : Rule :=
  ⟨"在统计法律、法规和统计制度以及国家有关规定之外提供的统计信息咨询，", ["实行"], "有偿服务"⟩
theorem rule_4f213ae6c14b_23 (e : Evidence) (f : String → Fact) :
    ((review check_4f213ae6c14b_23 e).1 = .recorded ↔
      check_4f213ae6c14b_23.verbs ≠ [] ∧ e.scope check_4f213ae6c14b_23.context = .yes ∧
      e.sameSubject check_4f213ae6c14b_23.subject = .yes ∧
      ∀ v ∈ check_4f213ae6c14b_23.verbs, e.measure v check_4f213ae6c14b_23.subject = .yes) ∧
    review check_4f213ae6c14b_23 {e with outcome := f} = ((review check_4f213ae6c14b_23 e).1, f check_4f213ae6c14b_23.subject) :=
  ⟨recorded_iff check_4f213ae6c14b_23 e, outcome_independent check_4f213ae6c14b_23 e f⟩
example : tests check_4f213ae6c14b_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十九条（节选）　市和区人民政府通过举办世界职业技术教育发展大会等形式，支持中外职业教育交流合作，加强互学互鉴、共建共享。
地方治理明确措施的记录
-/
def check_8b2b9d4ca953_49 : Rule :=
  ⟨"市和区人民政府通过举办世界职业技术教育发展大会等形式，支持中外职业教育交流合作，", ["加强"], "互学互鉴、共建共享"⟩
theorem rule_8b2b9d4ca953_49 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_49 e).1 = .recorded ↔
      check_8b2b9d4ca953_49.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_49.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_49.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_49.verbs, e.measure v check_8b2b9d4ca953_49.subject = .yes) ∧
    review check_8b2b9d4ca953_49 {e with outcome := f} = ((review check_8b2b9d4ca953_49 e).1, f check_8b2b9d4ca953_49.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_49 e, outcome_independent check_8b2b9d4ca953_49 e f⟩
example : tests check_8b2b9d4ca953_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十四条（节选）　本市采用资金补助等方式，鼓励工业企业采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、余热余压余气利用、洁净煤以及先进的用能监测和控制等技术。
鼓励和支持措施的记录
-/
def check_bd5974a5473a_34 : Rule :=
  ⟨"本市采用资金补助等方式，", ["鼓励"], "工业企业采用高效、节能的电动机、锅炉、窑炉、风机、泵类等设备"⟩
theorem rule_bd5974a5473a_34 (e : Evidence) (f : String → Fact) :
    ((review check_bd5974a5473a_34 e).1 = .recorded ↔
      check_bd5974a5473a_34.verbs ≠ [] ∧ e.scope check_bd5974a5473a_34.context = .yes ∧
      e.sameSubject check_bd5974a5473a_34.subject = .yes ∧
      ∀ v ∈ check_bd5974a5473a_34.verbs, e.measure v check_bd5974a5473a_34.subject = .yes) ∧
    review check_bd5974a5473a_34 {e with outcome := f} = ((review check_bd5974a5473a_34 e).1, f check_bd5974a5473a_34.subject) :=
  ⟨recorded_iff check_bd5974a5473a_34 e, outcome_independent check_bd5974a5473a_34 e f⟩
example : tests check_bd5974a5473a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第四十七条（节选）　本市加强与北京市、河北省道路运输领域的科技创新合作，组织开展区域道路运输重大问题的联合科研，推动关键核心技术联合攻关，持续提升区域道路运输自主创新能力。
地方治理明确措施的记录
-/
def check_b31ded5f9ff3_47 : Rule :=
  ⟨"本市加强与北京市、河北省道路运输领域的科技创新合作，组织开展区域道路运输重大问题的联合科研，", ["推动"], "关键核心技术联合攻关"⟩
theorem rule_b31ded5f9ff3_47 (e : Evidence) (f : String → Fact) :
    ((review check_b31ded5f9ff3_47 e).1 = .recorded ↔
      check_b31ded5f9ff3_47.verbs ≠ [] ∧ e.scope check_b31ded5f9ff3_47.context = .yes ∧
      e.sameSubject check_b31ded5f9ff3_47.subject = .yes ∧
      ∀ v ∈ check_b31ded5f9ff3_47.verbs, e.measure v check_b31ded5f9ff3_47.subject = .yes) ∧
    review check_b31ded5f9ff3_47 {e with outcome := f} = ((review check_b31ded5f9ff3_47 e).1, f check_b31ded5f9ff3_47.subject) :=
  ⟨recorded_iff check_b31ded5f9ff3_47 e, outcome_independent check_b31ded5f9ff3_47 e f⟩
example : tests check_b31ded5f9ff3_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第七条（节选）　本市建立健全与北京市、河北省的长城协同保护机制，协商长城保护修缮、开放利用等重大事项，加强规划衔接、信息共享、联合执法、应急联动，共同提升区域长城保护整体水平。
地方治理明确措施的记录
-/
def check_64f87b800f49_7 : Rule :=
  ⟨"本市", ["建立"], "健全与北京市、河北省的长城协同保护机制"⟩
theorem rule_64f87b800f49_7 (e : Evidence) (f : String → Fact) :
    ((review check_64f87b800f49_7 e).1 = .recorded ↔
      check_64f87b800f49_7.verbs ≠ [] ∧ e.scope check_64f87b800f49_7.context = .yes ∧
      e.sameSubject check_64f87b800f49_7.subject = .yes ∧
      ∀ v ∈ check_64f87b800f49_7.verbs, e.measure v check_64f87b800f49_7.subject = .yes) ∧
    review check_64f87b800f49_7 {e with outcome := f} = ((review check_64f87b800f49_7 e).1, f check_64f87b800f49_7.subject) :=
  ⟨recorded_iff check_64f87b800f49_7 e, outcome_independent check_64f87b800f49_7 e f⟩
example : tests check_64f87b800f49_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四条（节选）　本市将预防未成年人犯罪工作纳入平安建设，在各级人民政府组织领导下，实行综合治理。
地方治理明确措施的记录
-/
def check_7748fcb17c58_4 : Rule :=
  ⟨"本市将预防未成年人犯罪工作纳入平安建设，在各级人民政府组织领导下，", ["实行"], "综合治理"⟩
theorem rule_7748fcb17c58_4 (e : Evidence) (f : String → Fact) :
    ((review check_7748fcb17c58_4 e).1 = .recorded ↔
      check_7748fcb17c58_4.verbs ≠ [] ∧ e.scope check_7748fcb17c58_4.context = .yes ∧
      e.sameSubject check_7748fcb17c58_4.subject = .yes ∧
      ∀ v ∈ check_7748fcb17c58_4.verbs, e.measure v check_7748fcb17c58_4.subject = .yes) ∧
    review check_7748fcb17c58_4 {e with outcome := f} = ((review check_7748fcb17c58_4 e).1, f check_7748fcb17c58_4.subject) :=
  ⟨recorded_iff check_7748fcb17c58_4 e, outcome_independent check_7748fcb17c58_4 e f⟩
example : tests check_7748fcb17c58_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十二条（节选）　本市全力支持中国—上海合作组织合作平台、合作中心建设运行，推动滨海新区用好中国—上海合作组织数字经济合作平台，在跨境数据流动、人工智能应用、智慧城市建设、数字贸易等重点领域加强对外交流合作。
地方治理明确措施的记录
-/
def check_3cc4e70e5bb8_32 : Rule :=
  ⟨"本市全力支持中国—上海合作组织合作平台、合作中心建设运行，", ["推动"], "滨海新区用好中国—上海合作组织数字经济合作平台"⟩
theorem rule_3cc4e70e5bb8_32 (e : Evidence) (f : String → Fact) :
    ((review check_3cc4e70e5bb8_32 e).1 = .recorded ↔
      check_3cc4e70e5bb8_32.verbs ≠ [] ∧ e.scope check_3cc4e70e5bb8_32.context = .yes ∧
      e.sameSubject check_3cc4e70e5bb8_32.subject = .yes ∧
      ∀ v ∈ check_3cc4e70e5bb8_32.verbs, e.measure v check_3cc4e70e5bb8_32.subject = .yes) ∧
    review check_3cc4e70e5bb8_32 {e with outcome := f} = ((review check_3cc4e70e5bb8_32 e).1, f check_3cc4e70e5bb8_32.subject) :=
  ⟨recorded_iff check_3cc4e70e5bb8_32 e, outcome_independent check_3cc4e70e5bb8_32 e f⟩
example : tests check_3cc4e70e5bb8_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
