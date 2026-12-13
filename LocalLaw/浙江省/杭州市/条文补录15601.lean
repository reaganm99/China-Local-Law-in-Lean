import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第七条（节选）　引导鼓励社会力量参与重大科技基础设施建设。
地方行动与政策成效分开记录
-/
def check_22c08332ab1d_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导"], "鼓励社会力量参与重大科技基础设施建设"⟩
theorem rule_22c08332ab1d_7 (e : Evidence) (f : String → Fact) :
    ((review check_22c08332ab1d_7 e).1 = .recorded ↔
      check_22c08332ab1d_7.verbs ≠ [] ∧ e.scope check_22c08332ab1d_7.context = .yes ∧
      e.sameSubject check_22c08332ab1d_7.subject = .yes ∧
      ∀ v ∈ check_22c08332ab1d_7.verbs, e.measure v check_22c08332ab1d_7.subject = .yes) ∧
    review check_22c08332ab1d_7 {e with outcome := f} = ((review check_22c08332ab1d_7 e).1, f check_22c08332ab1d_7.subject) :=
  ⟨recorded_iff check_22c08332ab1d_7 e, outcome_independent check_22c08332ab1d_7 e f⟩
example : tests check_22c08332ab1d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第三十三条（节选）　市人民政府支持在大走廊推进国际贸易便利化，鼓励对标高标准国际贸易和投资规则，鼓励和促进外商投资。
地方行动与政策成效分开记录
-/
def check_22c08332ab1d_33 : Rule :=
  ⟨"市人民政府", ["支持"], "在大走廊推进国际贸易便利化，鼓励对标高标准国际贸易和投资规则，鼓励和促进外商投资"⟩
theorem rule_22c08332ab1d_33 (e : Evidence) (f : String → Fact) :
    ((review check_22c08332ab1d_33 e).1 = .recorded ↔
      check_22c08332ab1d_33.verbs ≠ [] ∧ e.scope check_22c08332ab1d_33.context = .yes ∧
      e.sameSubject check_22c08332ab1d_33.subject = .yes ∧
      ∀ v ∈ check_22c08332ab1d_33.verbs, e.measure v check_22c08332ab1d_33.subject = .yes) ∧
    review check_22c08332ab1d_33 {e with outcome := f} = ((review check_22c08332ab1d_33 e).1, f check_22c08332ab1d_33.subject) :=
  ⟨recorded_iff check_22c08332ab1d_33 e, outcome_independent check_22c08332ab1d_33 e f⟩
example : tests check_22c08332ab1d_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第七条（节选）　推动长江三角洲区域具身智能机器人产业协同发展，深化与国内其他区域的具身智能机器人产业合作，探索建立具身智能机器人技术标准和检测结果等跨区域互认机制。
地方行动与政策成效分开记录
-/
def check_abe2750c26eb_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "长江三角洲区域具身智能机器人产业协同发展，深化与国内其他区域的具身智能机器人产业合作，探索建立具身智能机器人技术标准和检测结果等跨区域互认机制"⟩
theorem rule_abe2750c26eb_7 (e : Evidence) (f : String → Fact) :
    ((review check_abe2750c26eb_7 e).1 = .recorded ↔
      check_abe2750c26eb_7.verbs ≠ [] ∧ e.scope check_abe2750c26eb_7.context = .yes ∧
      e.sameSubject check_abe2750c26eb_7.subject = .yes ∧
      ∀ v ∈ check_abe2750c26eb_7.verbs, e.measure v check_abe2750c26eb_7.subject = .yes) ∧
    review check_abe2750c26eb_7 {e with outcome := f} = ((review check_abe2750c26eb_7 e).1, f check_abe2750c26eb_7.subject) :=
  ⟨recorded_iff check_abe2750c26eb_7 e, outcome_independent check_abe2750c26eb_7 e f⟩
example : tests check_abe2750c26eb_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第九条（节选）　鼓励成立具身智能机器人领域行业协会、产业联盟和标准化组织，参与产业发展规划、技术创新推动、标准规范制定、应用场景拓展、专业咨询服务等工作，加强行业自律，引导产业良性有序发展。
地方行动与政策成效分开记录
-/
def check_abe2750c26eb_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "成立具身智能机器人领域行业协会、产业联盟和标准化组织，参与产业发展规划、技术创新推动、标准规范制定、应用场景拓展、专业咨询服务等工作，加强行业自律，引导产业良性有序发展"⟩
theorem rule_abe2750c26eb_9 (e : Evidence) (f : String → Fact) :
    ((review check_abe2750c26eb_9 e).1 = .recorded ↔
      check_abe2750c26eb_9.verbs ≠ [] ∧ e.scope check_abe2750c26eb_9.context = .yes ∧
      e.sameSubject check_abe2750c26eb_9.subject = .yes ∧
      ∀ v ∈ check_abe2750c26eb_9.verbs, e.measure v check_abe2750c26eb_9.subject = .yes) ∧
    review check_abe2750c26eb_9 {e with outcome := f} = ((review check_abe2750c26eb_9 e).1, f check_abe2750c26eb_9.subject) :=
  ⟨recorded_iff check_abe2750c26eb_9 e, outcome_independent check_abe2750c26eb_9 e f⟩
example : tests check_abe2750c26eb_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第十五条（节选）　健全具身智能机器人领域的科研仪器和设施开放共享机制，加大重大科研基础设施开放力度。
地方行动与政策成效分开记录
-/
def check_abe2750c26eb_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "具身智能机器人领域的科研仪器和设施开放共享机制，加大重大科研基础设施开放力度"⟩
theorem rule_abe2750c26eb_15 (e : Evidence) (f : String → Fact) :
    ((review check_abe2750c26eb_15 e).1 = .recorded ↔
      check_abe2750c26eb_15.verbs ≠ [] ∧ e.scope check_abe2750c26eb_15.context = .yes ∧
      e.sameSubject check_abe2750c26eb_15.subject = .yes ∧
      ∀ v ∈ check_abe2750c26eb_15.verbs, e.measure v check_abe2750c26eb_15.subject = .yes) ∧
    review check_abe2750c26eb_15 {e with outcome := f} = ((review check_abe2750c26eb_15 e).1, f check_abe2750c26eb_15.subject) :=
  ⟨recorded_iff check_abe2750c26eb_15 e, outcome_independent check_abe2750c26eb_15 e f⟩
example : tests check_abe2750c26eb_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第十八条（节选）　加强服务业领域国际合作，引进国际高端服务企业，支持建设金融、科技、文化和国际高端服务业集聚区，提升服务业国际化水平。
地方行动与政策成效分开记录
-/
def check_b7fbb9fe4361_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "服务业领域国际合作，引进国际高端服务企业，支持建设金融、科技、文化和国际高端服务业集聚区，提升服务业国际化水平"⟩
theorem rule_b7fbb9fe4361_18 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_18 e).1 = .recorded ↔
      check_b7fbb9fe4361_18.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_18.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_18.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_18.verbs, e.measure v check_b7fbb9fe4361_18.subject = .yes) ∧
    review check_b7fbb9fe4361_18 {e with outcome := f} = ((review check_b7fbb9fe4361_18 e).1, f check_b7fbb9fe4361_18.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_18 e, outcome_independent check_b7fbb9fe4361_18 e f⟩
example : tests check_b7fbb9fe4361_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十条（节选）　加强公共法律服务体系建设，完善涉外律师、公证、司法鉴定、仲裁等法律服务，为外籍人员和在杭国际组织、企业等提供法律服务。
地方行动与政策成效分开记录
-/
def check_b7fbb9fe4361_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "公共法律服务体系建设，完善涉外律师、公证、司法鉴定、仲裁等法律服务，为外籍人员和在杭国际组织、企业等提供法律服务"⟩
theorem rule_b7fbb9fe4361_40 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_40 e).1 = .recorded ↔
      check_b7fbb9fe4361_40.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_40.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_40.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_40.verbs, e.measure v check_b7fbb9fe4361_40.subject = .yes) ∧
    review check_b7fbb9fe4361_40 {e with outcome := f} = ((review check_b7fbb9fe4361_40 e).1, f check_b7fbb9fe4361_40.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_40 e, outcome_independent check_b7fbb9fe4361_40 e f⟩
example : tests check_b7fbb9fe4361_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十一条（节选）　本市坚持精致和谐、大气开放的城市人文精神，培育开放包容、多元共融的城市文化，塑造东方文化品牌，建设东方文化国际交流重要城市。
地方行动与政策成效分开记录
-/
def check_b7fbb9fe4361_41 : Rule :=
  ⟨"本市", ["坚持"], "精致和谐、大气开放的城市人文精神，培育开放包容、多元共融的城市文化，塑造东方文化品牌，建设东方文化国际交流重要城市"⟩
theorem rule_b7fbb9fe4361_41 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_41 e).1 = .recorded ↔
      check_b7fbb9fe4361_41.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_41.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_41.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_41.verbs, e.measure v check_b7fbb9fe4361_41.subject = .yes) ∧
    review check_b7fbb9fe4361_41 {e with outcome := f} = ((review check_b7fbb9fe4361_41 e).1, f check_b7fbb9fe4361_41.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_41 e, outcome_independent check_b7fbb9fe4361_41 e f⟩
example : tests check_b7fbb9fe4361_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十六条（节选）　本市探索建立子女护理照料假制度。
地方行动与政策成效分开记录
-/
def check_c8036594617d_36 : Rule :=
  ⟨"本市", ["探索"], "建立子女护理照料假制度"⟩
theorem rule_c8036594617d_36 (e : Evidence) (f : String → Fact) :
    ((review check_c8036594617d_36 e).1 = .recorded ↔
      check_c8036594617d_36.verbs ≠ [] ∧ e.scope check_c8036594617d_36.context = .yes ∧
      e.sameSubject check_c8036594617d_36.subject = .yes ∧
      ∀ v ∈ check_c8036594617d_36.verbs, e.measure v check_c8036594617d_36.subject = .yes) ∧
    review check_c8036594617d_36 {e with outcome := f} = ((review check_c8036594617d_36 e).1, f check_c8036594617d_36.subject) :=
  ⟨recorded_iff check_c8036594617d_36 e, outcome_independent check_c8036594617d_36 e f⟩
example : tests check_c8036594617d_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十七条（节选）　推动传统外贸转型升级，提升传统外贸数字化水平。
地方行动与政策成效分开记录
-/
def check_eb661f87f076_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "传统外贸转型升级，提升传统外贸数字化水平"⟩
theorem rule_eb661f87f076_17 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_17 e).1 = .recorded ↔
      check_eb661f87f076_17.verbs ≠ [] ∧ e.scope check_eb661f87f076_17.context = .yes ∧
      e.sameSubject check_eb661f87f076_17.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_17.verbs, e.measure v check_eb661f87f076_17.subject = .yes) ∧
    review check_eb661f87f076_17 {e with outcome := f} = ((review check_eb661f87f076_17 e).1, f check_eb661f87f076_17.subject) :=
  ⟨recorded_iff check_eb661f87f076_17 e, outcome_independent check_eb661f87f076_17 e f⟩
example : tests check_eb661f87f076_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十二条（节选）　支持建立离岸研发、就地转化的产学研合作机制。
地方行动与政策成效分开记录
-/
def check_eb661f87f076_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "建立离岸研发、就地转化的产学研合作机制"⟩
theorem rule_eb661f87f076_32 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_32 e).1 = .recorded ↔
      check_eb661f87f076_32.verbs ≠ [] ∧ e.scope check_eb661f87f076_32.context = .yes ∧
      e.sameSubject check_eb661f87f076_32.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_32.verbs, e.measure v check_eb661f87f076_32.subject = .yes) ∧
    review check_eb661f87f076_32 {e with outcome := f} = ((review check_eb661f87f076_32 e).1, f check_eb661f87f076_32.subject) :=
  ⟨recorded_iff check_eb661f87f076_32 e, outcome_independent check_eb661f87f076_32 e f⟩
example : tests check_eb661f87f076_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十三条（节选）　支持参与“一带一路”建设，依托“丝路电商”等合作机制，加强数字贸易领域国际交流与合作，鼓励数字贸易市场主体、行业协会等参与数字贸易领域国际规则和标准制定。
地方行动与政策成效分开记录
-/
def check_eb661f87f076_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "参与“一带一路”建设，依托“丝路电商”等合作机制，加强数字贸易领域国际交流与合作，鼓励数字贸易市场主体、行业协会等参与数字贸易领域国际规则和标准制定"⟩
theorem rule_eb661f87f076_33 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_33 e).1 = .recorded ↔
      check_eb661f87f076_33.verbs ≠ [] ∧ e.scope check_eb661f87f076_33.context = .yes ∧
      e.sameSubject check_eb661f87f076_33.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_33.verbs, e.measure v check_eb661f87f076_33.subject = .yes) ∧
    review check_eb661f87f076_33 {e with outcome := f} = ((review check_eb661f87f076_33 e).1, f check_eb661f87f076_33.subject) :=
  ⟨recorded_iff check_eb661f87f076_33 e, outcome_independent check_eb661f87f076_33 e f⟩
example : tests check_eb661f87f076_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十八条（节选）　支持“数谷”等具有行业引领特点的专业性数据产业区发展，鼓励各区、县（市）围绕本区域优势产业形成各具特色的数据产业集聚区，构建科学合理的数据产业空间布局。
地方行动与政策成效分开记录
-/
def check_920313a43a78_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "“数谷”等具有行业引领特点的专业性数据产业区发展，鼓励各区、县（市）围绕本区域优势产业形成各具特色的数据产业集聚区，构建科学合理的数据产业空间布局"⟩
theorem rule_920313a43a78_28 (e : Evidence) (f : String → Fact) :
    ((review check_920313a43a78_28 e).1 = .recorded ↔
      check_920313a43a78_28.verbs ≠ [] ∧ e.scope check_920313a43a78_28.context = .yes ∧
      e.sameSubject check_920313a43a78_28.subject = .yes ∧
      ∀ v ∈ check_920313a43a78_28.verbs, e.measure v check_920313a43a78_28.subject = .yes) ∧
    review check_920313a43a78_28 {e with outcome := f} = ((review check_920313a43a78_28 e).1, f check_920313a43a78_28.subject) :=
  ⟨recorded_iff check_920313a43a78_28 e, outcome_independent check_920313a43a78_28 e f⟩
example : tests check_920313a43a78_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第八条（节选）　本市发挥规划体系的引领、指导和约束作用，构建以国土空间规划为基础、统一用途管制为手段的国土空间开发保护格局，优化生产、生活、生态空间。
地方行动与政策成效分开记录
-/
def check_f0b4232fc984_8 : Rule :=
  ⟨"本市", ["发挥"], "规划体系的引领、指导和约束作用，构建以国土空间规划为基础、统一用途管制为手段的国土空间开发保护格局，优化生产、生活、生态空间"⟩
theorem rule_f0b4232fc984_8 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_8 e).1 = .recorded ↔
      check_f0b4232fc984_8.verbs ≠ [] ∧ e.scope check_f0b4232fc984_8.context = .yes ∧
      e.sameSubject check_f0b4232fc984_8.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_8.verbs, e.measure v check_f0b4232fc984_8.subject = .yes) ∧
    review check_f0b4232fc984_8 {e with outcome := f} = ((review check_f0b4232fc984_8 e).1, f check_f0b4232fc984_8.subject) :=
  ⟨recorded_iff check_f0b4232fc984_8 e, outcome_independent check_f0b4232fc984_8 e f⟩
example : tests check_f0b4232fc984_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第十六条（节选）　本市坚持绿色低碳高质量发展，实施全面节约集约战略，协同推进降碳、减污、扩绿、增长，全方位、全领域、全地域推进绿色低碳转型。
地方行动与政策成效分开记录
-/
def check_f0b4232fc984_16 : Rule :=
  ⟨"本市", ["坚持"], "绿色低碳高质量发展，实施全面节约集约战略，协同推进降碳、减污、扩绿、增长，全方位、全领域、全地域推进绿色低碳转型"⟩
theorem rule_f0b4232fc984_16 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_16 e).1 = .recorded ↔
      check_f0b4232fc984_16.verbs ≠ [] ∧ e.scope check_f0b4232fc984_16.context = .yes ∧
      e.sameSubject check_f0b4232fc984_16.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_16.verbs, e.measure v check_f0b4232fc984_16.subject = .yes) ∧
    review check_f0b4232fc984_16 {e with outcome := f} = ((review check_f0b4232fc984_16 e).1, f check_f0b4232fc984_16.subject) :=
  ⟨recorded_iff check_f0b4232fc984_16 e, outcome_independent check_f0b4232fc984_16 e f⟩
example : tests check_f0b4232fc984_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十条（节选）　本市坚持保护江、河、湖、溪、山、林、田、湿地等自然生态体系，统筹推进一体化保护、系统治理和生态修复。
地方行动与政策成效分开记录
-/
def check_f0b4232fc984_40 : Rule :=
  ⟨"本市", ["坚持"], "保护江、河、湖、溪、山、林、田、湿地等自然生态体系，统筹推进一体化保护、系统治理和生态修复"⟩
theorem rule_f0b4232fc984_40 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_40 e).1 = .recorded ↔
      check_f0b4232fc984_40.verbs ≠ [] ∧ e.scope check_f0b4232fc984_40.context = .yes ∧
      e.sameSubject check_f0b4232fc984_40.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_40.verbs, e.measure v check_f0b4232fc984_40.subject = .yes) ∧
    review check_f0b4232fc984_40 {e with outcome := f} = ((review check_f0b4232fc984_40 e).1, f check_f0b4232fc984_40.subject) :=
  ⟨recorded_iff check_f0b4232fc984_40 e, outcome_independent check_f0b4232fc984_40 e f⟩
example : tests check_f0b4232fc984_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十三条（节选）　本市建立健全防范应对外来物种入侵制度，严格控制外来物种引入，加强对外来物种入侵的监测和评估，防控松材线虫、美国白蛾、红火蚁、加拿大一枝黄花、福寿螺等外来入侵物种。
地方行动与政策成效分开记录
-/
def check_f0b4232fc984_43 : Rule :=
  ⟨"本市", ["建立健全"], "防范应对外来物种入侵制度，严格控制外来物种引入，加强对外来物种入侵的监测和评估，防控松材线虫、美国白蛾、红火蚁、加拿大一枝黄花、福寿螺等外来入侵物种"⟩
theorem rule_f0b4232fc984_43 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_43 e).1 = .recorded ↔
      check_f0b4232fc984_43.verbs ≠ [] ∧ e.scope check_f0b4232fc984_43.context = .yes ∧
      e.sameSubject check_f0b4232fc984_43.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_43.verbs, e.measure v check_f0b4232fc984_43.subject = .yes) ∧
    review check_f0b4232fc984_43 {e with outcome := f} = ((review check_f0b4232fc984_43 e).1, f check_f0b4232fc984_43.subject) :=
  ⟨recorded_iff check_f0b4232fc984_43 e, outcome_independent check_f0b4232fc984_43 e f⟩
example : tests check_f0b4232fc984_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十一条（节选）　本市坚持以“自然、传统、现代、和谐”为理念，推进城乡风貌样板区建设，建设生态友好、普惠共享、城乡一体的宜居环境。
地方行动与政策成效分开记录
-/
def check_f0b4232fc984_51 : Rule :=
  ⟨"本市", ["坚持"], "以“自然、传统、现代、和谐”为理念，推进城乡风貌样板区建设，建设生态友好、普惠共享、城乡一体的宜居环境"⟩
theorem rule_f0b4232fc984_51 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_51 e).1 = .recorded ↔
      check_f0b4232fc984_51.verbs ≠ [] ∧ e.scope check_f0b4232fc984_51.context = .yes ∧
      e.sameSubject check_f0b4232fc984_51.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_51.verbs, e.measure v check_f0b4232fc984_51.subject = .yes) ∧
    review check_f0b4232fc984_51 {e with outcome := f} = ((review check_f0b4232fc984_51 e).1, f check_f0b4232fc984_51.subject) :=
  ⟨recorded_iff check_f0b4232fc984_51 e, outcome_independent check_f0b4232fc984_51 e f⟩
example : tests check_f0b4232fc984_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十七条（节选）　本市建设美丽杭州数字化治理体系，深化人工智能等数字技术应用，推动生态文明感知、决策、治理、服务等能力发展，推进绿色智慧的数字生态文明。
地方行动与政策成效分开记录
-/
def check_f0b4232fc984_67 : Rule :=
  ⟨"本市", ["建设"], "美丽杭州数字化治理体系，深化人工智能等数字技术应用，推动生态文明感知、决策、治理、服务等能力发展，推进绿色智慧的数字生态文明"⟩
theorem rule_f0b4232fc984_67 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_67 e).1 = .recorded ↔
      check_f0b4232fc984_67.verbs ≠ [] ∧ e.scope check_f0b4232fc984_67.context = .yes ∧
      e.sameSubject check_f0b4232fc984_67.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_67.verbs, e.measure v check_f0b4232fc984_67.subject = .yes) ∧
    review check_f0b4232fc984_67 {e with outcome := f} = ((review check_f0b4232fc984_67 e).1, f check_f0b4232fc984_67.subject) :=
  ⟨recorded_iff check_f0b4232fc984_67 e, outcome_independent check_f0b4232fc984_67 e f⟩
example : tests check_f0b4232fc984_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第二十三条（节选）　鼓励和支持商业秘密权利人和行业组织建立商业秘密管理制度和合规体系。
同一事项的两项地方行动记录
-/
def check_4b9eec68d12d_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "商业秘密权利人和行业组织建立商业秘密管理制度和合规体系"⟩
theorem rule_4b9eec68d12d_23 (e : Evidence) (f : String → Fact) :
    ((review check_4b9eec68d12d_23 e).1 = .recorded ↔
      check_4b9eec68d12d_23.verbs ≠ [] ∧ e.scope check_4b9eec68d12d_23.context = .yes ∧
      e.sameSubject check_4b9eec68d12d_23.subject = .yes ∧
      ∀ v ∈ check_4b9eec68d12d_23.verbs, e.measure v check_4b9eec68d12d_23.subject = .yes) ∧
    review check_4b9eec68d12d_23 {e with outcome := f} = ((review check_4b9eec68d12d_23 e).1, f check_4b9eec68d12d_23.subject) :=
  ⟨recorded_iff check_4b9eec68d12d_23 e, outcome_independent check_4b9eec68d12d_23 e f⟩
example : tests check_4b9eec68d12d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第十条（节选）　本市建立以精神卫生专科医疗机构为主体，设置精神科门诊或者心理治疗门诊的综合性医疗机构、专门从事心理治疗的医疗机构为辅助，社区卫生服务机构、精神障碍患者社区康复机构、精神障碍患者社区养护机构和心理咨询机构等为依托的功能完善的精神卫生服务体系。
地方行动与政策成效分开记录
-/
def check_75bf4d77c42c_10 : Rule :=
  ⟨"本市", ["建立"], "以精神卫生专科医疗机构为主体，设置精神科门诊或者心理治疗门诊的综合性医疗机构、专门从事心理治疗的医疗机构为辅助，社区卫生服务机构、精神障碍患者社区康复机构、精神障碍患者社区养护机构和心理咨询机构等为依托的功能完善的精神卫生服务体系"⟩
theorem rule_75bf4d77c42c_10 (e : Evidence) (f : String → Fact) :
    ((review check_75bf4d77c42c_10 e).1 = .recorded ↔
      check_75bf4d77c42c_10.verbs ≠ [] ∧ e.scope check_75bf4d77c42c_10.context = .yes ∧
      e.sameSubject check_75bf4d77c42c_10.subject = .yes ∧
      ∀ v ∈ check_75bf4d77c42c_10.verbs, e.measure v check_75bf4d77c42c_10.subject = .yes) ∧
    review check_75bf4d77c42c_10 {e with outcome := f} = ((review check_75bf4d77c42c_10 e).1, f check_75bf4d77c42c_10.subject) :=
  ⟨recorded_iff check_75bf4d77c42c_10 e, outcome_independent check_75bf4d77c42c_10 e f⟩
example : tests check_75bf4d77c42c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十五条（节选）　本市探索建立知识、技术、管理等人力资本产权激励机制，引进跨境电子商务创新人才，开展跨境电子商务商业模式创新和技术创新。
地方行动与政策成效分开记录
-/
def check_1397956036ca_35 : Rule :=
  ⟨"本市", ["探索"], "建立知识、技术、管理等人力资本产权激励机制，引进跨境电子商务创新人才，开展跨境电子商务商业模式创新和技术创新"⟩
theorem rule_1397956036ca_35 (e : Evidence) (f : String → Fact) :
    ((review check_1397956036ca_35 e).1 = .recorded ↔
      check_1397956036ca_35.verbs ≠ [] ∧ e.scope check_1397956036ca_35.context = .yes ∧
      e.sameSubject check_1397956036ca_35.subject = .yes ∧
      ∀ v ∈ check_1397956036ca_35.verbs, e.measure v check_1397956036ca_35.subject = .yes) ∧
    review check_1397956036ca_35 {e with outcome := f} = ((review check_1397956036ca_35 e).1, f check_1397956036ca_35.subject) :=
  ⟨recorded_iff check_1397956036ca_35 e, outcome_independent check_1397956036ca_35 e f⟩
example : tests check_1397956036ca_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十六条（节选）　鼓励企业、高等院校、科研院所、新型研发机构等在高新区兴办科技企业孵化器、大学科技园、概念验证中心、中试平台等，鼓励发展科技服务业，强化科技创新服务载体集聚，促进科技资源开放共享。
地方行动与政策成效分开记录
-/
def check_d85438399aa2_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业、高等院校、科研院所、新型研发机构等在高新区兴办科技企业孵化器、大学科技园、概念验证中心、中试平台等，鼓励发展科技服务业，强化科技创新服务载体集聚，促进科技资源开放共享"⟩
theorem rule_d85438399aa2_16 (e : Evidence) (f : String → Fact) :
    ((review check_d85438399aa2_16 e).1 = .recorded ↔
      check_d85438399aa2_16.verbs ≠ [] ∧ e.scope check_d85438399aa2_16.context = .yes ∧
      e.sameSubject check_d85438399aa2_16.subject = .yes ∧
      ∀ v ∈ check_d85438399aa2_16.verbs, e.measure v check_d85438399aa2_16.subject = .yes) ∧
    review check_d85438399aa2_16 {e with outcome := f} = ((review check_d85438399aa2_16 e).1, f check_d85438399aa2_16.subject) :=
  ⟨recorded_iff check_d85438399aa2_16 e, outcome_independent check_d85438399aa2_16 e f⟩
example : tests check_d85438399aa2_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第七条（节选）　市和临安区人民政府支持保护区管理机构在生物多样性保护等领域开展国际合作，加强生物多样性保护措施、科学技术、人才培养等方面的交流，鼓励开展有利于生物多样性保护的项目合作。
地方行动与政策成效分开记录
-/
def check_8ae7a8bb0dd5_7 : Rule :=
  ⟨"市和临安区人民政府", ["支持"], "保护区管理机构在生物多样性保护等领域开展国际合作，加强生物多样性保护措施、科学技术、人才培养等方面的交流，鼓励开展有利于生物多样性保护的项目合作"⟩
theorem rule_8ae7a8bb0dd5_7 (e : Evidence) (f : String → Fact) :
    ((review check_8ae7a8bb0dd5_7 e).1 = .recorded ↔
      check_8ae7a8bb0dd5_7.verbs ≠ [] ∧ e.scope check_8ae7a8bb0dd5_7.context = .yes ∧
      e.sameSubject check_8ae7a8bb0dd5_7.subject = .yes ∧
      ∀ v ∈ check_8ae7a8bb0dd5_7.verbs, e.measure v check_8ae7a8bb0dd5_7.subject = .yes) ∧
    review check_8ae7a8bb0dd5_7 {e with outcome := f} = ((review check_8ae7a8bb0dd5_7 e).1, f check_8ae7a8bb0dd5_7.subject) :=
  ⟨recorded_iff check_8ae7a8bb0dd5_7 e, outcome_independent check_8ae7a8bb0dd5_7 e f⟩
example : tests check_8ae7a8bb0dd5_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
