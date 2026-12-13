import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第九条（节选）　实行义务教育工作目标责任制度和问责制度，将义务教育均衡发展、入学保障、教师队伍建设、素质教育、经费投入、学校安全等情况，作为考核县级以上人民政府及其有关部门主要负责人的重要内容。
地方行动与政策成效分开记录
-/
def check_a3325c4dc336_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "义务教育工作目标责任制度和问责制度，将义务教育均衡发展、入学保障、教师队伍建设、素质教育、经费投入、学校安全等情况，作为考核县级以上人民政府及其有关部门主要负责人的重要内容"⟩
theorem rule_a3325c4dc336_9 (e : Evidence) (f : String → Fact) :
    ((review check_a3325c4dc336_9 e).1 = .recorded ↔
      check_a3325c4dc336_9.verbs ≠ [] ∧ e.scope check_a3325c4dc336_9.context = .yes ∧
      e.sameSubject check_a3325c4dc336_9.subject = .yes ∧
      ∀ v ∈ check_a3325c4dc336_9.verbs, e.measure v check_a3325c4dc336_9.subject = .yes) ∧
    review check_a3325c4dc336_9 {e with outcome := f} = ((review check_a3325c4dc336_9 e).1, f check_a3325c4dc336_9.subject) :=
  ⟨recorded_iff check_a3325c4dc336_9 e, outcome_independent check_a3325c4dc336_9 e f⟩
example : tests check_a3325c4dc336_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第四条（节选）　乡、民族乡、镇人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_4e7888ee4e7a_4 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_4e7888ee4e7a_4 (e : Evidence) (f : String → Fact) :
    ((review check_4e7888ee4e7a_4 e).1 = .recorded ↔
      check_4e7888ee4e7a_4.verbs ≠ [] ∧ e.scope check_4e7888ee4e7a_4.context = .yes ∧
      e.sameSubject check_4e7888ee4e7a_4.subject = .yes ∧
      ∀ v ∈ check_4e7888ee4e7a_4.verbs, e.measure v check_4e7888ee4e7a_4.subject = .yes) ∧
    review check_4e7888ee4e7a_4 {e with outcome := f} = ((review check_4e7888ee4e7a_4 e).1, f check_4e7888ee4e7a_4.subject) :=
  ⟨recorded_iff check_4e7888ee4e7a_4 e, outcome_independent check_4e7888ee4e7a_4 e f⟩
example : tests check_4e7888ee4e7a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第六十七条（节选）　鼓励企业参与“法治文化建设示范企业”创建活动，提高企业法治文化建设意识，发挥法治文化建设在企业经营管理中的重要作用，提升企业依法经营、依法维权、依法办事、依法管理水平。
地方行动与政策成效分开记录
-/
def check_dfdc5c01499e_67 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业参与“法治文化建设示范企业”创建活动，提高企业法治文化建设意识，发挥法治文化建设在企业经营管理中的重要作用，提升企业依法经营、依法维权、依法办事、依法管理水平"⟩
theorem rule_dfdc5c01499e_67 (e : Evidence) (f : String → Fact) :
    ((review check_dfdc5c01499e_67 e).1 = .recorded ↔
      check_dfdc5c01499e_67.verbs ≠ [] ∧ e.scope check_dfdc5c01499e_67.context = .yes ∧
      e.sameSubject check_dfdc5c01499e_67.subject = .yes ∧
      ∀ v ∈ check_dfdc5c01499e_67.verbs, e.measure v check_dfdc5c01499e_67.subject = .yes) ∧
    review check_dfdc5c01499e_67 {e with outcome := f} = ((review check_dfdc5c01499e_67 e).1, f check_dfdc5c01499e_67.subject) :=
  ⟨recorded_iff check_dfdc5c01499e_67 e, outcome_independent check_dfdc5c01499e_67 e f⟩
example : tests check_dfdc5c01499e_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第七十二条（节选）　完善调解、仲裁、行政复议、行政裁决和诉讼等多元化纠纷解决机制，为市场主体提供高效、便捷的纠纷解决途径。
地方行动与政策成效分开记录
-/
def check_dfdc5c01499e_72 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "调解、仲裁、行政复议、行政裁决和诉讼等多元化纠纷解决机制，为市场主体提供高效、便捷的纠纷解决途径"⟩
theorem rule_dfdc5c01499e_72 (e : Evidence) (f : String → Fact) :
    ((review check_dfdc5c01499e_72 e).1 = .recorded ↔
      check_dfdc5c01499e_72.verbs ≠ [] ∧ e.scope check_dfdc5c01499e_72.context = .yes ∧
      e.sameSubject check_dfdc5c01499e_72.subject = .yes ∧
      ∀ v ∈ check_dfdc5c01499e_72.verbs, e.measure v check_dfdc5c01499e_72.subject = .yes) ∧
    review check_dfdc5c01499e_72 {e with outcome := f} = ((review check_dfdc5c01499e_72 e).1, f check_dfdc5c01499e_72.subject) :=
  ⟨recorded_iff check_dfdc5c01499e_72 e, outcome_independent check_dfdc5c01499e_72 e f⟩
example : tests check_dfdc5c01499e_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第三十六条（节选）　建立传统村落驻村专家、村级联络员制度。
地方行动与政策成效分开记录
-/
def check_bc7c48a1e45f_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "传统村落驻村专家、村级联络员制度"⟩
theorem rule_bc7c48a1e45f_36 (e : Evidence) (f : String → Fact) :
    ((review check_bc7c48a1e45f_36 e).1 = .recorded ↔
      check_bc7c48a1e45f_36.verbs ≠ [] ∧ e.scope check_bc7c48a1e45f_36.context = .yes ∧
      e.sameSubject check_bc7c48a1e45f_36.subject = .yes ∧
      ∀ v ∈ check_bc7c48a1e45f_36.verbs, e.measure v check_bc7c48a1e45f_36.subject = .yes) ∧
    review check_bc7c48a1e45f_36 {e with outcome := f} = ((review check_bc7c48a1e45f_36 e).1, f check_bc7c48a1e45f_36.subject) :=
  ⟨recorded_iff check_bc7c48a1e45f_36 e, outcome_independent check_bc7c48a1e45f_36 e f⟩
example : tests check_bc7c48a1e45f_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第六条（节选）　本省优先发展青少年和学校体育，坚持体育和教育融合，文化学习和体育锻炼协调，体魄与人格并重，促进青少年全面发展。
地方行动与政策成效分开记录
-/
def check_c455b91e5b79_6 : Rule :=
  ⟨"本省优先", ["发展"], "青少年和学校体育，坚持体育和教育融合，文化学习和体育锻炼协调，体魄与人格并重，促进青少年全面发展"⟩
theorem rule_c455b91e5b79_6 (e : Evidence) (f : String → Fact) :
    ((review check_c455b91e5b79_6 e).1 = .recorded ↔
      check_c455b91e5b79_6.verbs ≠ [] ∧ e.scope check_c455b91e5b79_6.context = .yes ∧
      e.sameSubject check_c455b91e5b79_6.subject = .yes ∧
      ∀ v ∈ check_c455b91e5b79_6.verbs, e.measure v check_c455b91e5b79_6.subject = .yes) ∧
    review check_c455b91e5b79_6 {e with outcome := f} = ((review check_c455b91e5b79_6 e).1, f check_c455b91e5b79_6.subject) :=
  ⟨recorded_iff check_c455b91e5b79_6 e, outcome_independent check_c455b91e5b79_6 e f⟩
example : tests check_c455b91e5b79_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第三十条（节选）　实行病死动物集中无害化处理制度。
地方行动与政策成效分开记录
-/
def check_77cfc6987009_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "病死动物集中无害化处理制度"⟩
theorem rule_77cfc6987009_30 (e : Evidence) (f : String → Fact) :
    ((review check_77cfc6987009_30 e).1 = .recorded ↔
      check_77cfc6987009_30.verbs ≠ [] ∧ e.scope check_77cfc6987009_30.context = .yes ∧
      e.sameSubject check_77cfc6987009_30.subject = .yes ∧
      ∀ v ∈ check_77cfc6987009_30.verbs, e.measure v check_77cfc6987009_30.subject = .yes) ∧
    review check_77cfc6987009_30 {e with outcome := f} = ((review check_77cfc6987009_30 e).1, f check_77cfc6987009_30.subject) :=
  ⟨recorded_iff check_77cfc6987009_30 e, outcome_independent check_77cfc6987009_30 e f⟩
example : tests check_77cfc6987009_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第六条（节选）　完善备案审查衔接联动机制。
地方行动与政策成效分开记录
-/
def check_934a29169caa_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "备案审查衔接联动机制"⟩
theorem rule_934a29169caa_6 (e : Evidence) (f : String → Fact) :
    ((review check_934a29169caa_6 e).1 = .recorded ↔
      check_934a29169caa_6.verbs ≠ [] ∧ e.scope check_934a29169caa_6.context = .yes ∧
      e.sameSubject check_934a29169caa_6.subject = .yes ∧
      ∀ v ∈ check_934a29169caa_6.verbs, e.measure v check_934a29169caa_6.subject = .yes) ∧
    review check_934a29169caa_6 {e with outcome := f} = ((review check_934a29169caa_6 e).1, f check_934a29169caa_6.subject) :=
  ⟨recorded_iff check_934a29169caa_6 e, outcome_independent check_934a29169caa_6 e f⟩
example : tests check_934a29169caa_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第四条（节选）　实行声环境质量目标责任制和考核评价制度，将声环境质量目标完成情况纳入各级人民政府生态文明建设目标责任考核。
地方行动与政策成效分开记录
-/
def check_b581e6e7ef0b_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "声环境质量目标责任制和考核评价制度，将声环境质量目标完成情况纳入各级人民政府生态文明建设目标责任考核"⟩
theorem rule_b581e6e7ef0b_4 (e : Evidence) (f : String → Fact) :
    ((review check_b581e6e7ef0b_4 e).1 = .recorded ↔
      check_b581e6e7ef0b_4.verbs ≠ [] ∧ e.scope check_b581e6e7ef0b_4.context = .yes ∧
      e.sameSubject check_b581e6e7ef0b_4.subject = .yes ∧
      ∀ v ∈ check_b581e6e7ef0b_4.verbs, e.measure v check_b581e6e7ef0b_4.subject = .yes) ∧
    review check_b581e6e7ef0b_4 {e with outcome := f} = ((review check_b581e6e7ef0b_4 e).1, f check_b581e6e7ef0b_4.subject) :=
  ⟨recorded_iff check_b581e6e7ef0b_4 e, outcome_independent check_b581e6e7ef0b_4 e f⟩
example : tests check_b581e6e7ef0b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十一条（节选）　实行噪声污染投诉首问受理制度。
地方行动与政策成效分开记录
-/
def check_b581e6e7ef0b_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "噪声污染投诉首问受理制度"⟩
theorem rule_b581e6e7ef0b_21 (e : Evidence) (f : String → Fact) :
    ((review check_b581e6e7ef0b_21 e).1 = .recorded ↔
      check_b581e6e7ef0b_21.verbs ≠ [] ∧ e.scope check_b581e6e7ef0b_21.context = .yes ∧
      e.sameSubject check_b581e6e7ef0b_21.subject = .yes ∧
      ∀ v ∈ check_b581e6e7ef0b_21.verbs, e.measure v check_b581e6e7ef0b_21.subject = .yes) ∧
    review check_b581e6e7ef0b_21 {e with outcome := f} = ((review check_b581e6e7ef0b_21 e).1, f check_b581e6e7ef0b_21.subject) :=
  ⟨recorded_iff check_b581e6e7ef0b_21 e, outcome_independent check_b581e6e7ef0b_21 e f⟩
example : tests check_b581e6e7ef0b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十七条（节选）　省人民政府制定并适时调整耕地开垦费标准以及补充耕地指标调剂费指导价格。
地方行动与政策成效分开记录
-/
def check_8fb18be3bb51_17 : Rule :=
  ⟨"省人民政府", ["制定"], "并适时调整耕地开垦费标准以及补充耕地指标调剂费指导价格"⟩
theorem rule_8fb18be3bb51_17 (e : Evidence) (f : String → Fact) :
    ((review check_8fb18be3bb51_17 e).1 = .recorded ↔
      check_8fb18be3bb51_17.verbs ≠ [] ∧ e.scope check_8fb18be3bb51_17.context = .yes ∧
      e.sameSubject check_8fb18be3bb51_17.subject = .yes ∧
      ∀ v ∈ check_8fb18be3bb51_17.verbs, e.measure v check_8fb18be3bb51_17.subject = .yes) ∧
    review check_8fb18be3bb51_17 {e with outcome := f} = ((review check_8fb18be3bb51_17 e).1, f check_8fb18be3bb51_17.subject) :=
  ⟨recorded_iff check_8fb18be3bb51_17 e, outcome_independent check_8fb18be3bb51_17 e f⟩
example : tests check_8fb18be3bb51_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十二条（节选）　完善以最低生活保障为基础，以特困人员供养、受灾人员救助、医疗救助、教育救助、住房救助、就业救助、临时救助等专项救助为辅助，以社会力量参与为补充的新型社会救助体系，整合救助资源，提高救助标准，实现精准救助。
地方行动与政策成效分开记录
-/
def check_fbfe4831ebdb_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "以最低生活保障为基础，以特困人员供养、受灾人员救助、医疗救助、教育救助、住房救助、就业救助、临时救助等专项救助为辅助，以社会力量参与为补充的新型社会救助体系，整合救助资源，提高救助标准，实现精准救助"⟩
theorem rule_fbfe4831ebdb_32 (e : Evidence) (f : String → Fact) :
    ((review check_fbfe4831ebdb_32 e).1 = .recorded ↔
      check_fbfe4831ebdb_32.verbs ≠ [] ∧ e.scope check_fbfe4831ebdb_32.context = .yes ∧
      e.sameSubject check_fbfe4831ebdb_32.subject = .yes ∧
      ∀ v ∈ check_fbfe4831ebdb_32.verbs, e.measure v check_fbfe4831ebdb_32.subject = .yes) ∧
    review check_fbfe4831ebdb_32 {e with outcome := f} = ((review check_fbfe4831ebdb_32 e).1, f check_fbfe4831ebdb_32.subject) :=
  ⟨recorded_iff check_fbfe4831ebdb_32 e, outcome_independent check_fbfe4831ebdb_32 e f⟩
example : tests check_fbfe4831ebdb_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五十六条（节选）　建立健全扶贫项目信息化管理机制，依托精准扶贫大数据管理平台，对扶贫项目立项、审批、实施、验收、监督、评估等进行全过程精准管理。
地方行动与政策成效分开记录
-/
def check_fbfe4831ebdb_56 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "扶贫项目信息化管理机制，依托精准扶贫大数据管理平台，对扶贫项目立项、审批、实施、验收、监督、评估等进行全过程精准管理"⟩
theorem rule_fbfe4831ebdb_56 (e : Evidence) (f : String → Fact) :
    ((review check_fbfe4831ebdb_56 e).1 = .recorded ↔
      check_fbfe4831ebdb_56.verbs ≠ [] ∧ e.scope check_fbfe4831ebdb_56.context = .yes ∧
      e.sameSubject check_fbfe4831ebdb_56.subject = .yes ∧
      ∀ v ∈ check_fbfe4831ebdb_56.verbs, e.measure v check_fbfe4831ebdb_56.subject = .yes) ∧
    review check_fbfe4831ebdb_56 {e with outcome := f} = ((review check_fbfe4831ebdb_56 e).1, f check_fbfe4831ebdb_56.subject) :=
  ⟨recorded_iff check_fbfe4831ebdb_56 e, outcome_independent check_fbfe4831ebdb_56 e f⟩
example : tests check_fbfe4831ebdb_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第五条（节选）　本省坚持总体国家安全观，统筹大数据发展和安全，建立完善促进算力、数据、应用、产业协同发展的制度体系。
地方行动与政策成效分开记录
-/
def check_825fbb2010b8_5 : Rule :=
  ⟨"本省", ["坚持"], "总体国家安全观，统筹大数据发展和安全，建立完善促进算力、数据、应用、产业协同发展的制度体系"⟩
theorem rule_825fbb2010b8_5 (e : Evidence) (f : String → Fact) :
    ((review check_825fbb2010b8_5 e).1 = .recorded ↔
      check_825fbb2010b8_5.verbs ≠ [] ∧ e.scope check_825fbb2010b8_5.context = .yes ∧
      e.sameSubject check_825fbb2010b8_5.subject = .yes ∧
      ∀ v ∈ check_825fbb2010b8_5.verbs, e.measure v check_825fbb2010b8_5.subject = .yes) ∧
    review check_825fbb2010b8_5 {e with outcome := f} = ((review check_825fbb2010b8_5 e).1, f check_825fbb2010b8_5.subject) :=
  ⟨recorded_iff check_825fbb2010b8_5 e, outcome_independent check_825fbb2010b8_5 e f⟩
example : tests check_825fbb2010b8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第九条（节选）　建立宗教工作联动机制，严格落实宗教工作责任，健全宗教工作信息联络员、协管员队伍，落实分级负责、属地管理和责任追究制度，形成宗教工作网络。
地方行动与政策成效分开记录
-/
def check_5ca8e990f689_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "宗教工作联动机制，严格落实宗教工作责任，健全宗教工作信息联络员、协管员队伍，落实分级负责、属地管理和责任追究制度，形成宗教工作网络"⟩
theorem rule_5ca8e990f689_9 (e : Evidence) (f : String → Fact) :
    ((review check_5ca8e990f689_9 e).1 = .recorded ↔
      check_5ca8e990f689_9.verbs ≠ [] ∧ e.scope check_5ca8e990f689_9.context = .yes ∧
      e.sameSubject check_5ca8e990f689_9.subject = .yes ∧
      ∀ v ∈ check_5ca8e990f689_9.verbs, e.measure v check_5ca8e990f689_9.subject = .yes) ∧
    review check_5ca8e990f689_9 {e with outcome := f} = ((review check_5ca8e990f689_9 e).1, f check_5ca8e990f689_9.subject) :=
  ⟨recorded_iff check_5ca8e990f689_9 e, outcome_independent check_5ca8e990f689_9 e f⟩
example : tests check_5ca8e990f689_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第十二条（节选）　上级国家机关安排的中小企业发展专项资金，对民族自治地方的中小企业予以倾斜。
地方行动与政策成效分开记录
-/
def check_3c5c2a096c79_12 : Rule :=
  ⟨"上级国家机关安排的中小企业", ["发展"], "专项资金，对民族自治地方的中小企业予以倾斜"⟩
theorem rule_3c5c2a096c79_12 (e : Evidence) (f : String → Fact) :
    ((review check_3c5c2a096c79_12 e).1 = .recorded ↔
      check_3c5c2a096c79_12.verbs ≠ [] ∧ e.scope check_3c5c2a096c79_12.context = .yes ∧
      e.sameSubject check_3c5c2a096c79_12.subject = .yes ∧
      ∀ v ∈ check_3c5c2a096c79_12.verbs, e.measure v check_3c5c2a096c79_12.subject = .yes) ∧
    review check_3c5c2a096c79_12 {e with outcome := f} = ((review check_3c5c2a096c79_12 e).1, f check_3c5c2a096c79_12.subject) :=
  ⟨recorded_iff check_3c5c2a096c79_12 e, outcome_independent check_3c5c2a096c79_12 e f⟩
example : tests check_3c5c2a096c79_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第十九条（节选）　加强烟草制品品牌保护，依法查处品牌仿冒、商标侵权等违法行为。
地方行动与政策成效分开记录
-/
def check_ed63417f03ac_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "烟草制品品牌保护，依法查处品牌仿冒、商标侵权等违法行为"⟩
theorem rule_ed63417f03ac_19 (e : Evidence) (f : String → Fact) :
    ((review check_ed63417f03ac_19 e).1 = .recorded ↔
      check_ed63417f03ac_19.verbs ≠ [] ∧ e.scope check_ed63417f03ac_19.context = .yes ∧
      e.sameSubject check_ed63417f03ac_19.subject = .yes ∧
      ∀ v ∈ check_ed63417f03ac_19.verbs, e.measure v check_ed63417f03ac_19.subject = .yes) ∧
    review check_ed63417f03ac_19 {e with outcome := f} = ((review check_ed63417f03ac_19 e).1, f check_ed63417f03ac_19.subject) :=
  ⟨recorded_iff check_ed63417f03ac_19 e, outcome_independent check_ed63417f03ac_19 e f⟩
example : tests check_ed63417f03ac_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第二十七条（节选）　促进慈善捐赠数据跨地区、跨部门共享和互信互认，优化捐赠人税前扣除流程。
地方行动与政策成效分开记录
-/
def check_d6c709412b76_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "慈善捐赠数据跨地区、跨部门共享和互信互认，优化捐赠人税前扣除流程"⟩
theorem rule_d6c709412b76_27 (e : Evidence) (f : String → Fact) :
    ((review check_d6c709412b76_27 e).1 = .recorded ↔
      check_d6c709412b76_27.verbs ≠ [] ∧ e.scope check_d6c709412b76_27.context = .yes ∧
      e.sameSubject check_d6c709412b76_27.subject = .yes ∧
      ∀ v ∈ check_d6c709412b76_27.verbs, e.measure v check_d6c709412b76_27.subject = .yes) ∧
    review check_d6c709412b76_27 {e with outcome := f} = ((review check_d6c709412b76_27 e).1, f check_d6c709412b76_27.subject) :=
  ⟨recorded_iff check_d6c709412b76_27 e, outcome_independent check_d6c709412b76_27 e f⟩
example : tests check_d6c709412b76_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第六条（节选）　建立市场主体以及第三方参与的社会评价机制，对招标投标公共服务平台、交易中心、交易场所提供服务情况进行考核评价。
地方行动与政策成效分开记录
-/
def check_f3c80488bb5b_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市场主体以及第三方参与的社会评价机制，对招标投标公共服务平台、交易中心、交易场所提供服务情况进行考核评价"⟩
theorem rule_f3c80488bb5b_6 (e : Evidence) (f : String → Fact) :
    ((review check_f3c80488bb5b_6 e).1 = .recorded ↔
      check_f3c80488bb5b_6.verbs ≠ [] ∧ e.scope check_f3c80488bb5b_6.context = .yes ∧
      e.sameSubject check_f3c80488bb5b_6.subject = .yes ∧
      ∀ v ∈ check_f3c80488bb5b_6.verbs, e.measure v check_f3c80488bb5b_6.subject = .yes) ∧
    review check_f3c80488bb5b_6 {e with outcome := f} = ((review check_f3c80488bb5b_6 e).1, f check_f3c80488bb5b_6.subject) :=
  ⟨recorded_iff check_f3c80488bb5b_6 e, outcome_independent check_f3c80488bb5b_6 e f⟩
example : tests check_f3c80488bb5b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十五条（节选）　推动国家垂直管理的政务服务机构在本行政区域办理的政务服务事项纳入所在地政务服务大厅集中办理。
地方行动与政策成效分开记录
-/
def check_8c04426c8c57_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "国家垂直管理的政务服务机构在本行政区域办理的政务服务事项纳入所在地政务服务大厅集中办理"⟩
theorem rule_8c04426c8c57_15 (e : Evidence) (f : String → Fact) :
    ((review check_8c04426c8c57_15 e).1 = .recorded ↔
      check_8c04426c8c57_15.verbs ≠ [] ∧ e.scope check_8c04426c8c57_15.context = .yes ∧
      e.sameSubject check_8c04426c8c57_15.subject = .yes ∧
      ∀ v ∈ check_8c04426c8c57_15.verbs, e.measure v check_8c04426c8c57_15.subject = .yes) ∧
    review check_8c04426c8c57_15 {e with outcome := f} = ((review check_8c04426c8c57_15 e).1, f check_8c04426c8c57_15.subject) :=
  ⟨recorded_iff check_8c04426c8c57_15 e, outcome_independent check_8c04426c8c57_15 e f⟩
example : tests check_8c04426c8c57_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第十五条（节选）　加强旅游业知识产权创造、运用、保护、管理和服务工作，提高旅游经营者运用知识产权参与市场竞争的能力。
地方行动与政策成效分开记录
-/
def check_c368abf7ef45_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "旅游业知识产权创造、运用、保护、管理和服务工作，提高旅游经营者运用知识产权参与市场竞争的能力"⟩
theorem rule_c368abf7ef45_15 (e : Evidence) (f : String → Fact) :
    ((review check_c368abf7ef45_15 e).1 = .recorded ↔
      check_c368abf7ef45_15.verbs ≠ [] ∧ e.scope check_c368abf7ef45_15.context = .yes ∧
      e.sameSubject check_c368abf7ef45_15.subject = .yes ∧
      ∀ v ∈ check_c368abf7ef45_15.verbs, e.measure v check_c368abf7ef45_15.subject = .yes) ∧
    review check_c368abf7ef45_15 {e with outcome := f} = ((review check_c368abf7ef45_15 e).1, f check_c368abf7ef45_15.subject) :=
  ⟨recorded_iff check_c368abf7ef45_15 e, outcome_independent check_c368abf7ef45_15 e f⟩
example : tests check_c368abf7ef45_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第三十三条（节选）　鼓励森林公园培育多树种、多层次、乔灌草相结合，具有地方特色的植物群落，丰富生物多样性，提高游览观光价值和综合功能。
地方行动与政策成效分开记录
-/
def check_3449659e2555_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "森林公园培育多树种、多层次、乔灌草相结合，具有地方特色的植物群落，丰富生物多样性，提高游览观光价值和综合功能"⟩
theorem rule_3449659e2555_33 (e : Evidence) (f : String → Fact) :
    ((review check_3449659e2555_33 e).1 = .recorded ↔
      check_3449659e2555_33.verbs ≠ [] ∧ e.scope check_3449659e2555_33.context = .yes ∧
      e.sameSubject check_3449659e2555_33.subject = .yes ∧
      ∀ v ∈ check_3449659e2555_33.verbs, e.measure v check_3449659e2555_33.subject = .yes) ∧
    review check_3449659e2555_33 {e with outcome := f} = ((review check_3449659e2555_33 e).1, f check_3449659e2555_33.subject) :=
  ⟨recorded_iff check_3449659e2555_33 e, outcome_independent check_3449659e2555_33 e f⟩
example : tests check_3449659e2555_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第三条（节选）　逐步推行母婴保健保偿制度。
地方行动与政策成效分开记录
-/
def check_2cdefc8ea881_3 : Rule :=
  ⟨"逐步", ["推行"], "母婴保健保偿制度"⟩
theorem rule_2cdefc8ea881_3 (e : Evidence) (f : String → Fact) :
    ((review check_2cdefc8ea881_3 e).1 = .recorded ↔
      check_2cdefc8ea881_3.verbs ≠ [] ∧ e.scope check_2cdefc8ea881_3.context = .yes ∧
      e.sameSubject check_2cdefc8ea881_3.subject = .yes ∧
      ∀ v ∈ check_2cdefc8ea881_3.verbs, e.measure v check_2cdefc8ea881_3.subject = .yes) ∧
    review check_2cdefc8ea881_3 {e with outcome := f} = ((review check_2cdefc8ea881_3 e).1, f check_2cdefc8ea881_3.subject) :=
  ⟨recorded_iff check_2cdefc8ea881_3 e, outcome_independent check_2cdefc8ea881_3 e f⟩
example : tests check_2cdefc8ea881_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第七条（节选）　实行婚前自愿医学检查制度。
地方行动与政策成效分开记录
-/
def check_2cdefc8ea881_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "婚前自愿医学检查制度"⟩
theorem rule_2cdefc8ea881_7 (e : Evidence) (f : String → Fact) :
    ((review check_2cdefc8ea881_7 e).1 = .recorded ↔
      check_2cdefc8ea881_7.verbs ≠ [] ∧ e.scope check_2cdefc8ea881_7.context = .yes ∧
      e.sameSubject check_2cdefc8ea881_7.subject = .yes ∧
      ∀ v ∈ check_2cdefc8ea881_7.verbs, e.measure v check_2cdefc8ea881_7.subject = .yes) ∧
    review check_2cdefc8ea881_7 {e with outcome := f} = ((review check_2cdefc8ea881_7 e).1, f check_2cdefc8ea881_7.subject) :=
  ⟨recorded_iff check_2cdefc8ea881_7 e, outcome_independent check_2cdefc8ea881_7 e f⟩
example : tests check_2cdefc8ea881_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十五条（节选）　县级以上人民政府卫生健康主管部门设立专（兼）职母婴保健监督员。
地方行动与政策成效分开记录
-/
def check_2cdefc8ea881_25 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", ["设立"], "专（兼）职母婴保健监督员"⟩
theorem rule_2cdefc8ea881_25 (e : Evidence) (f : String → Fact) :
    ((review check_2cdefc8ea881_25 e).1 = .recorded ↔
      check_2cdefc8ea881_25.verbs ≠ [] ∧ e.scope check_2cdefc8ea881_25.context = .yes ∧
      e.sameSubject check_2cdefc8ea881_25.subject = .yes ∧
      ∀ v ∈ check_2cdefc8ea881_25.verbs, e.measure v check_2cdefc8ea881_25.subject = .yes) ∧
    review check_2cdefc8ea881_25 {e with outcome := f} = ((review check_2cdefc8ea881_25 e).1, f check_2cdefc8ea881_25.subject) :=
  ⟨recorded_iff check_2cdefc8ea881_25 e, outcome_independent check_2cdefc8ea881_25 e f⟩
example : tests check_2cdefc8ea881_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十条（节选）　本省依法落实民营经济统计制度，对民营经济发展情况进行统计分析，定期发布有关信息；
地方行动与政策成效分开记录
-/
def check_8717252db81a_10 : Rule :=
  ⟨"本省依法", ["落实"], "民营经济统计制度，对民营经济发展情况进行统计分析，定期发布有关信息"⟩
theorem rule_8717252db81a_10 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_10 e).1 = .recorded ↔
      check_8717252db81a_10.verbs ≠ [] ∧ e.scope check_8717252db81a_10.context = .yes ∧
      e.sameSubject check_8717252db81a_10.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_10.verbs, e.measure v check_8717252db81a_10.subject = .yes) ∧
    review check_8717252db81a_10 {e with outcome := f} = ((review check_8717252db81a_10 e).1, f check_8717252db81a_10.subject) :=
  ⟨recorded_iff check_8717252db81a_10 e, outcome_independent check_8717252db81a_10 e f⟩
example : tests check_8717252db81a_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四十七条（节选）　鼓励超高层建筑、大型城市综合体、重大危险源企业等单位和场所聘用注册消防工程师从事消防管理工作。
地方行动与政策成效分开记录
-/
def check_662daf1c56b6_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "超高层建筑、大型城市综合体、重大危险源企业等单位和场所聘用注册消防工程师从事消防管理工作"⟩
theorem rule_662daf1c56b6_47 (e : Evidence) (f : String → Fact) :
    ((review check_662daf1c56b6_47 e).1 = .recorded ↔
      check_662daf1c56b6_47.verbs ≠ [] ∧ e.scope check_662daf1c56b6_47.context = .yes ∧
      e.sameSubject check_662daf1c56b6_47.subject = .yes ∧
      ∀ v ∈ check_662daf1c56b6_47.verbs, e.measure v check_662daf1c56b6_47.subject = .yes) ∧
    review check_662daf1c56b6_47 {e with outcome := f} = ((review check_662daf1c56b6_47 e).1, f check_662daf1c56b6_47.subject) :=
  ⟨recorded_iff check_662daf1c56b6_47 e, outcome_independent check_662daf1c56b6_47 e f⟩
example : tests check_662daf1c56b6_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第八条（节选）　实行公民个人储血、家庭成员互助、单位互助和社会援助相结合的用血制度。
地方行动与政策成效分开记录
-/
def check_fc22918bcd9f_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "公民个人储血、家庭成员互助、单位互助和社会援助相结合的用血制度"⟩
theorem rule_fc22918bcd9f_8 (e : Evidence) (f : String → Fact) :
    ((review check_fc22918bcd9f_8 e).1 = .recorded ↔
      check_fc22918bcd9f_8.verbs ≠ [] ∧ e.scope check_fc22918bcd9f_8.context = .yes ∧
      e.sameSubject check_fc22918bcd9f_8.subject = .yes ∧
      ∀ v ∈ check_fc22918bcd9f_8.verbs, e.measure v check_fc22918bcd9f_8.subject = .yes) ∧
    review check_fc22918bcd9f_8 {e with outcome := f} = ((review check_fc22918bcd9f_8 e).1, f check_fc22918bcd9f_8.subject) :=
  ⟨recorded_iff check_fc22918bcd9f_8 e, outcome_independent check_fc22918bcd9f_8 e f⟩
example : tests check_fc22918bcd9f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第二十五条（节选）　开展生态文明社区、单位、家庭以及示范教育基地等创建活动，树立绿色消费观念，分类投放生活垃圾，形成文明的生活习惯，提高全民生态文明素质，增强全民生态文明建设的责任感，促进全社会形成良好的生态文明风尚。
地方行动与政策成效分开记录
-/
def check_7dcdcdea39ef_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "生态文明社区、单位、家庭以及示范教育基地等创建活动，树立绿色消费观念，分类投放生活垃圾，形成文明的生活习惯，提高全民生态文明素质，增强全民生态文明建设的责任感，促进全社会形成良好的生态文明风尚"⟩
theorem rule_7dcdcdea39ef_25 (e : Evidence) (f : String → Fact) :
    ((review check_7dcdcdea39ef_25 e).1 = .recorded ↔
      check_7dcdcdea39ef_25.verbs ≠ [] ∧ e.scope check_7dcdcdea39ef_25.context = .yes ∧
      e.sameSubject check_7dcdcdea39ef_25.subject = .yes ∧
      ∀ v ∈ check_7dcdcdea39ef_25.verbs, e.measure v check_7dcdcdea39ef_25.subject = .yes) ∧
    review check_7dcdcdea39ef_25 {e with outcome := f} = ((review check_7dcdcdea39ef_25 e).1, f check_7dcdcdea39ef_25.subject) :=
  ⟨recorded_iff check_7dcdcdea39ef_25 e, outcome_independent check_7dcdcdea39ef_25 e f⟩
example : tests check_7dcdcdea39ef_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五十三条（节选）　建立区域生态文明联动机制，统一区域产业环保准入标准，实施环境信息共享，推进区域水污染、大气污染联防联控。
地方行动与政策成效分开记录
-/
def check_7dcdcdea39ef_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "区域生态文明联动机制，统一区域产业环保准入标准，实施环境信息共享，推进区域水污染、大气污染联防联控"⟩
theorem rule_7dcdcdea39ef_53 (e : Evidence) (f : String → Fact) :
    ((review check_7dcdcdea39ef_53 e).1 = .recorded ↔
      check_7dcdcdea39ef_53.verbs ≠ [] ∧ e.scope check_7dcdcdea39ef_53.context = .yes ∧
      e.sameSubject check_7dcdcdea39ef_53.subject = .yes ∧
      ∀ v ∈ check_7dcdcdea39ef_53.verbs, e.measure v check_7dcdcdea39ef_53.subject = .yes) ∧
    review check_7dcdcdea39ef_53 {e with outcome := f} = ((review check_7dcdcdea39ef_53 e).1, f check_7dcdcdea39ef_53.subject) :=
  ⟨recorded_iff check_7dcdcdea39ef_53 e, outcome_independent check_7dcdcdea39ef_53 e f⟩
example : tests check_7dcdcdea39ef_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第二十二条（节选）　建立完善省级生态环境保护督察和生态环境监察专员制度，对市州、县级人民政府和省人民政府有关部门执行生态环境保护法律法规、履行生态环境保护职责以及环境质量改善等情况进行督察、监察。
地方行动与政策成效分开记录
-/
def check_99ecb89ee271_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善省级生态环境保护督察和生态环境监察专员制度，对市州、县级人民政府和省人民政府有关部门执行生态环境保护法律法规、履行生态环境保护职责以及环境质量改善等情况进行督察、监察"⟩
theorem rule_99ecb89ee271_22 (e : Evidence) (f : String → Fact) :
    ((review check_99ecb89ee271_22 e).1 = .recorded ↔
      check_99ecb89ee271_22.verbs ≠ [] ∧ e.scope check_99ecb89ee271_22.context = .yes ∧
      e.sameSubject check_99ecb89ee271_22.subject = .yes ∧
      ∀ v ∈ check_99ecb89ee271_22.verbs, e.measure v check_99ecb89ee271_22.subject = .yes) ∧
    review check_99ecb89ee271_22 {e with outcome := f} = ((review check_99ecb89ee271_22 e).1, f check_99ecb89ee271_22.subject) :=
  ⟨recorded_iff check_99ecb89ee271_22 e, outcome_independent check_99ecb89ee271_22 e f⟩
example : tests check_99ecb89ee271_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第六条（节选）　推动建立区域信用合作机制，推进与其他省（自治区、直辖市）的社会信用信息共享和信用评价结果互认，加强跨区域信用联合激励和惩戒。
地方行动与政策成效分开记录
-/
def check_12718b360098_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立区域信用合作机制，推进与其他省（自治区、直辖市）的社会信用信息共享和信用评价结果互认，加强跨区域信用联合激励和惩戒"⟩
theorem rule_12718b360098_6 (e : Evidence) (f : String → Fact) :
    ((review check_12718b360098_6 e).1 = .recorded ↔
      check_12718b360098_6.verbs ≠ [] ∧ e.scope check_12718b360098_6.context = .yes ∧
      e.sameSubject check_12718b360098_6.subject = .yes ∧
      ∀ v ∈ check_12718b360098_6.verbs, e.measure v check_12718b360098_6.subject = .yes) ∧
    review check_12718b360098_6 {e with outcome := f} = ((review check_12718b360098_6 e).1, f check_12718b360098_6.subject) :=
  ⟨recorded_iff check_12718b360098_6 e, outcome_independent check_12718b360098_6 e f⟩
example : tests check_12718b360098_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十二条（节选）　鼓励、支持企业吸引科学技术研究开发机构和高等学校的科学技术人员按照规定到企业兼职、挂职，参与企业技术创新活动。
同一事项的两项地方行动记录
-/
def check_48c96caf5639_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "企业吸引科学技术研究开发机构和高等学校的科学技术人员按照规定到企业兼职、挂职，参与企业技术创新活动"⟩
theorem rule_48c96caf5639_22 (e : Evidence) (f : String → Fact) :
    ((review check_48c96caf5639_22 e).1 = .recorded ↔
      check_48c96caf5639_22.verbs ≠ [] ∧ e.scope check_48c96caf5639_22.context = .yes ∧
      e.sameSubject check_48c96caf5639_22.subject = .yes ∧
      ∀ v ∈ check_48c96caf5639_22.verbs, e.measure v check_48c96caf5639_22.subject = .yes) ∧
    review check_48c96caf5639_22 {e with outcome := f} = ((review check_48c96caf5639_22 e).1, f check_48c96caf5639_22.subject) :=
  ⟨recorded_iff check_48c96caf5639_22 e, outcome_independent check_48c96caf5639_22 e f⟩
example : tests check_48c96caf5639_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十五条（节选）　允许科研类事业单位实行比一般事业单位更灵活的管理制度，探索实行企业化管理。
地方行动与政策成效分开记录
-/
def check_48c96caf5639_25 : Rule :=
  ⟨"允许科研类事业单位", ["实行"], "比一般事业单位更灵活的管理制度，探索实行企业化管理"⟩
theorem rule_48c96caf5639_25 (e : Evidence) (f : String → Fact) :
    ((review check_48c96caf5639_25 e).1 = .recorded ↔
      check_48c96caf5639_25.verbs ≠ [] ∧ e.scope check_48c96caf5639_25.context = .yes ∧
      e.sameSubject check_48c96caf5639_25.subject = .yes ∧
      ∀ v ∈ check_48c96caf5639_25.verbs, e.measure v check_48c96caf5639_25.subject = .yes) ∧
    review check_48c96caf5639_25 {e with outcome := f} = ((review check_48c96caf5639_25 e).1, f check_48c96caf5639_25.subject) :=
  ⟨recorded_iff check_48c96caf5639_25 e, outcome_independent check_48c96caf5639_25 e f⟩
example : tests check_48c96caf5639_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第四十九条（节选）　政府设立的医疗卫生机构开展科研管理、成果转化，参照本条例规定执行。
地方行动与政策成效分开记录
-/
def check_48c96caf5639_49 : Rule :=
  ⟨"政府设立的医疗卫生机构", ["开展"], "科研管理、成果转化，参照本条例规定执行"⟩
theorem rule_48c96caf5639_49 (e : Evidence) (f : String → Fact) :
    ((review check_48c96caf5639_49 e).1 = .recorded ↔
      check_48c96caf5639_49.verbs ≠ [] ∧ e.scope check_48c96caf5639_49.context = .yes ∧
      e.sameSubject check_48c96caf5639_49.subject = .yes ∧
      ∀ v ∈ check_48c96caf5639_49.verbs, e.measure v check_48c96caf5639_49.subject = .yes) ∧
    review check_48c96caf5639_49 {e with outcome := f} = ((review check_48c96caf5639_49 e).1, f check_48c96caf5639_49.subject) :=
  ⟨recorded_iff check_48c96caf5639_49 e, outcome_independent check_48c96caf5639_49 e f⟩
example : tests check_48c96caf5639_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第九条（节选）　加强红色资源保护传承利用交流合作，推动建立红色资源保护传承利用协同合作、全国性相同类型纪念场馆联盟等跨区域合作机制，支持相邻地区或者相同类型的红色资源管理单位组建合作联盟。
地方行动与政策成效分开记录
-/
def check_de3c6091d0b1_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "红色资源保护传承利用交流合作，推动建立红色资源保护传承利用协同合作、全国性相同类型纪念场馆联盟等跨区域合作机制，支持相邻地区或者相同类型的红色资源管理单位组建合作联盟"⟩
theorem rule_de3c6091d0b1_9 (e : Evidence) (f : String → Fact) :
    ((review check_de3c6091d0b1_9 e).1 = .recorded ↔
      check_de3c6091d0b1_9.verbs ≠ [] ∧ e.scope check_de3c6091d0b1_9.context = .yes ∧
      e.sameSubject check_de3c6091d0b1_9.subject = .yes ∧
      ∀ v ∈ check_de3c6091d0b1_9.verbs, e.measure v check_de3c6091d0b1_9.subject = .yes) ∧
    review check_de3c6091d0b1_9 {e with outcome := f} = ((review check_de3c6091d0b1_9 e).1, f check_de3c6091d0b1_9.subject) :=
  ⟨recorded_iff check_de3c6091d0b1_9 e, outcome_independent check_de3c6091d0b1_9 e f⟩
example : tests check_de3c6091d0b1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第六条（节选）　建立健全统计工作考核和责任追究机制，将执行统计法律法规和保障统计数据质量的情况纳入各级人民政府、政府统计机构及有关部门政绩考核体系。
地方行动与政策成效分开记录
-/
def check_5cb2b48239ab_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "统计工作考核和责任追究机制，将执行统计法律法规和保障统计数据质量的情况纳入各级人民政府、政府统计机构及有关部门政绩考核体系"⟩
theorem rule_5cb2b48239ab_6 (e : Evidence) (f : String → Fact) :
    ((review check_5cb2b48239ab_6 e).1 = .recorded ↔
      check_5cb2b48239ab_6.verbs ≠ [] ∧ e.scope check_5cb2b48239ab_6.context = .yes ∧
      e.sameSubject check_5cb2b48239ab_6.subject = .yes ∧
      ∀ v ∈ check_5cb2b48239ab_6.verbs, e.measure v check_5cb2b48239ab_6.subject = .yes) ∧
    review check_5cb2b48239ab_6 {e with outcome := f} = ((review check_5cb2b48239ab_6 e).1, f check_5cb2b48239ab_6.subject) :=
  ⟨recorded_iff check_5cb2b48239ab_6 e, outcome_independent check_5cb2b48239ab_6 e f⟩
example : tests check_5cb2b48239ab_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十四条（节选）　实行居民用电阶梯电价，引导合理、节约用电。
地方行动与政策成效分开记录
-/
def check_ff441e9bcb99_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "居民用电阶梯电价，引导合理、节约用电"⟩
theorem rule_ff441e9bcb99_14 (e : Evidence) (f : String → Fact) :
    ((review check_ff441e9bcb99_14 e).1 = .recorded ↔
      check_ff441e9bcb99_14.verbs ≠ [] ∧ e.scope check_ff441e9bcb99_14.context = .yes ∧
      e.sameSubject check_ff441e9bcb99_14.subject = .yes ∧
      ∀ v ∈ check_ff441e9bcb99_14.verbs, e.measure v check_ff441e9bcb99_14.subject = .yes) ∧
    review check_ff441e9bcb99_14 {e with outcome := f} = ((review check_ff441e9bcb99_14 e).1, f check_ff441e9bcb99_14.subject) :=
  ⟨recorded_iff check_ff441e9bcb99_14 e, outcome_independent check_ff441e9bcb99_14 e f⟩
example : tests check_ff441e9bcb99_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十八条（节选）　加快普及推广农村户用沼气、大中型沼气工程等生物质能和太阳能、水能以及其他可再生能源利用技术，推广省柴节煤炉灶、节能灯和新型高效燃料技术等农村生活节能技术和节能产品。
地方行动与政策成效分开记录
-/
def check_ff441e9bcb99_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "普及推广农村户用沼气、大中型沼气工程等生物质能和太阳能、水能以及其他可再生能源利用技术，推广省柴节煤炉灶、节能灯和新型高效燃料技术等农村生活节能技术和节能产品"⟩
theorem rule_ff441e9bcb99_28 (e : Evidence) (f : String → Fact) :
    ((review check_ff441e9bcb99_28 e).1 = .recorded ↔
      check_ff441e9bcb99_28.verbs ≠ [] ∧ e.scope check_ff441e9bcb99_28.context = .yes ∧
      e.sameSubject check_ff441e9bcb99_28.subject = .yes ∧
      ∀ v ∈ check_ff441e9bcb99_28.verbs, e.measure v check_ff441e9bcb99_28.subject = .yes) ∧
    review check_ff441e9bcb99_28 {e with outcome := f} = ((review check_ff441e9bcb99_28 e).1, f check_ff441e9bcb99_28.subject) :=
  ⟨recorded_iff check_ff441e9bcb99_28 e, outcome_independent check_ff441e9bcb99_28 e f⟩
example : tests check_ff441e9bcb99_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十条（节选）　推进农村节能型住宅建设，加大对农村建筑使用节能材料和节能技术知识的推广和宣传力度，组织对农村建筑设计、施工人员进行节能材料、节能技术知识的应用培训，为农民新建住宅提供节能技术咨询服务。
地方行动与政策成效分开记录
-/
def check_ff441e9bcb99_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "农村节能型住宅建设，加大对农村建筑使用节能材料和节能技术知识的推广和宣传力度，组织对农村建筑设计、施工人员进行节能材料、节能技术知识的应用培训，为农民新建住宅提供节能技术咨询服务"⟩
theorem rule_ff441e9bcb99_30 (e : Evidence) (f : String → Fact) :
    ((review check_ff441e9bcb99_30 e).1 = .recorded ↔
      check_ff441e9bcb99_30.verbs ≠ [] ∧ e.scope check_ff441e9bcb99_30.context = .yes ∧
      e.sameSubject check_ff441e9bcb99_30.subject = .yes ∧
      ∀ v ∈ check_ff441e9bcb99_30.verbs, e.measure v check_ff441e9bcb99_30.subject = .yes) ∧
    review check_ff441e9bcb99_30 {e with outcome := f} = ((review check_ff441e9bcb99_30 e).1, f check_ff441e9bcb99_30.subject) :=
  ⟨recorded_iff check_ff441e9bcb99_30 e, outcome_independent check_ff441e9bcb99_30 e f⟩
example : tests check_ff441e9bcb99_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十二条（节选）　赤水河流域县级以上人民政府与邻省同级人民政府协同加强赤水河流域内生态环境保护基础设施建设，建立流域内城乡生活垃圾、污水处理合作机制和固体废物跨区域联防联控机制。
地方行动与政策成效分开记录
-/
def check_346715be7abf_72 : Rule :=
  ⟨"赤水河流域县级以上人民政府与邻省同级人民政府协同", ["加强"], "赤水河流域内生态环境保护基础设施建设，建立流域内城乡生活垃圾、污水处理合作机制和固体废物跨区域联防联控机制"⟩
theorem rule_346715be7abf_72 (e : Evidence) (f : String → Fact) :
    ((review check_346715be7abf_72 e).1 = .recorded ↔
      check_346715be7abf_72.verbs ≠ [] ∧ e.scope check_346715be7abf_72.context = .yes ∧
      e.sameSubject check_346715be7abf_72.subject = .yes ∧
      ∀ v ∈ check_346715be7abf_72.verbs, e.measure v check_346715be7abf_72.subject = .yes) ∧
    review check_346715be7abf_72 {e with outcome := f} = ((review check_346715be7abf_72 e).1, f check_346715be7abf_72.subject) :=
  ⟨recorded_iff check_346715be7abf_72 e, outcome_independent check_346715be7abf_72 e f⟩
example : tests check_346715be7abf_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五十三条（节选）　本省依法设立道路交通事故社会救助基金。
地方行动与政策成效分开记录
-/
def check_38af5d638033_53 : Rule :=
  ⟨"本省依法", ["设立"], "道路交通事故社会救助基金"⟩
theorem rule_38af5d638033_53 (e : Evidence) (f : String → Fact) :
    ((review check_38af5d638033_53 e).1 = .recorded ↔
      check_38af5d638033_53.verbs ≠ [] ∧ e.scope check_38af5d638033_53.context = .yes ∧
      e.sameSubject check_38af5d638033_53.subject = .yes ∧
      ∀ v ∈ check_38af5d638033_53.verbs, e.measure v check_38af5d638033_53.subject = .yes) ∧
    review check_38af5d638033_53 {e with outcome := f} = ((review check_38af5d638033_53 e).1, f check_38af5d638033_53.subject) :=
  ⟨recorded_iff check_38af5d638033_53 e, outcome_independent check_38af5d638033_53 e f⟩
example : tests check_38af5d638033_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
