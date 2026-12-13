import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六条（节选）　鼓励通过各种途径引荐投资者在本市投资。
工作措施与目标分列核对
-/
def check_f9422a839238_6 : Rule :=
  ⟨"", ["鼓励"], "通过各种途径引荐投资者在本市投资"⟩
theorem rule_f9422a839238_6 (e : Evidence) (f : String → Fact) :
    ((review check_f9422a839238_6 e).1 = .recorded ↔
      check_f9422a839238_6.verbs ≠ [] ∧ e.scope check_f9422a839238_6.context = .yes ∧
      e.sameSubject check_f9422a839238_6.subject = .yes ∧
      ∀ v ∈ check_f9422a839238_6.verbs, e.measure v check_f9422a839238_6.subject = .yes) ∧
    review check_f9422a839238_6 {e with outcome := f} = ((review check_f9422a839238_6 e).1, f check_f9422a839238_6.subject) :=
  ⟨recorded_iff check_f9422a839238_6 e, outcome_independent check_f9422a839238_6 e f⟩
example : tests check_f9422a839238_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十六条（节选）　鼓励开展文明单位、文明村镇（社区）、文明校园、文明家庭等精神文明创建活动。
工作措施与目标分列核对
-/
def check_ba6bf778f9ca_26 : Rule :=
  ⟨"", ["鼓励"], "开展文明单位、文明村镇（社区）、文明校园、文明家庭等精神文明创建活动"⟩
theorem rule_ba6bf778f9ca_26 (e : Evidence) (f : String → Fact) :
    ((review check_ba6bf778f9ca_26 e).1 = .recorded ↔
      check_ba6bf778f9ca_26.verbs ≠ [] ∧ e.scope check_ba6bf778f9ca_26.context = .yes ∧
      e.sameSubject check_ba6bf778f9ca_26.subject = .yes ∧
      ∀ v ∈ check_ba6bf778f9ca_26.verbs, e.measure v check_ba6bf778f9ca_26.subject = .yes) ∧
    review check_ba6bf778f9ca_26 {e with outcome := f} = ((review check_ba6bf778f9ca_26 e).1, f check_ba6bf778f9ca_26.subject) :=
  ⟨recorded_iff check_ba6bf778f9ca_26 e, outcome_independent check_ba6bf778f9ca_26 e f⟩
example : tests check_ba6bf778f9ca_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第十一条（节选）　鼓励以独资、合资、合作等方式建设森林公园或者在森林公园内开发旅游项目，修建服务设施。
工作措施与目标分列核对
-/
def check_edc15a268f3c_11 : Rule :=
  ⟨"", ["鼓励"], "以独资、合资、合作等方式建设森林公园或者在森林公园内开发旅游项目，修建服务设施"⟩
theorem rule_edc15a268f3c_11 (e : Evidence) (f : String → Fact) :
    ((review check_edc15a268f3c_11 e).1 = .recorded ↔
      check_edc15a268f3c_11.verbs ≠ [] ∧ e.scope check_edc15a268f3c_11.context = .yes ∧
      e.sameSubject check_edc15a268f3c_11.subject = .yes ∧
      ∀ v ∈ check_edc15a268f3c_11.verbs, e.measure v check_edc15a268f3c_11.subject = .yes) ∧
    review check_edc15a268f3c_11 {e with outcome := f} = ((review check_edc15a268f3c_11 e).1, f check_edc15a268f3c_11.subject) :=
  ⟨recorded_iff check_edc15a268f3c_11 e, outcome_independent check_edc15a268f3c_11 e f⟩
example : tests check_edc15a268f3c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十八条（节选）　提倡和鼓励以寄存、播撒、深埋、壁葬、塔葬、植树葬等不占或者少占土地的方式安置骨灰。
两项措施逐项核对
-/
def check_0929beb286f5_28 : Rule :=
  ⟨"", ["提倡", "鼓励"], "以寄存、播撒、深埋、壁葬、塔葬、植树葬等不占或者少占土地的方式安置骨灰"⟩
theorem rule_0929beb286f5_28 (e : Evidence) (f : String → Fact) :
    ((review check_0929beb286f5_28 e).1 = .recorded ↔
      check_0929beb286f5_28.verbs ≠ [] ∧ e.scope check_0929beb286f5_28.context = .yes ∧
      e.sameSubject check_0929beb286f5_28.subject = .yes ∧
      ∀ v ∈ check_0929beb286f5_28.verbs, e.measure v check_0929beb286f5_28.subject = .yes) ∧
    review check_0929beb286f5_28 {e with outcome := f} = ((review check_0929beb286f5_28 e).1, f check_0929beb286f5_28.subject) :=
  ⟨recorded_iff check_0929beb286f5_28 e, outcome_independent check_0929beb286f5_28 e f⟩
example : tests check_0929beb286f5_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第十三条（节选）　鼓励投资者在开发区内采取国家允许的方式进行投资、经营。
工作措施与目标分列核对
-/
def check_7a9ee90f8115_13 : Rule :=
  ⟨"", ["鼓励"], "投资者在开发区内采取国家允许的方式进行投资、经营"⟩
theorem rule_7a9ee90f8115_13 (e : Evidence) (f : String → Fact) :
    ((review check_7a9ee90f8115_13 e).1 = .recorded ↔
      check_7a9ee90f8115_13.verbs ≠ [] ∧ e.scope check_7a9ee90f8115_13.context = .yes ∧
      e.sameSubject check_7a9ee90f8115_13.subject = .yes ∧
      ∀ v ∈ check_7a9ee90f8115_13.verbs, e.measure v check_7a9ee90f8115_13.subject = .yes) ∧
    review check_7a9ee90f8115_13 {e with outcome := f} = ((review check_7a9ee90f8115_13 e).1, f check_7a9ee90f8115_13.subject) :=
  ⟨recorded_iff check_7a9ee90f8115_13 e, outcome_independent check_7a9ee90f8115_13 e f⟩
example : tests check_7a9ee90f8115_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第十四条（节选）　鼓励投资兴办高新技术企业、先进技术企业和产品出口企业。
工作措施与目标分列核对
-/
def check_7a9ee90f8115_14 : Rule :=
  ⟨"", ["鼓励"], "投资兴办高新技术企业、先进技术企业和产品出口企业"⟩
theorem rule_7a9ee90f8115_14 (e : Evidence) (f : String → Fact) :
    ((review check_7a9ee90f8115_14 e).1 = .recorded ↔
      check_7a9ee90f8115_14.verbs ≠ [] ∧ e.scope check_7a9ee90f8115_14.context = .yes ∧
      e.sameSubject check_7a9ee90f8115_14.subject = .yes ∧
      ∀ v ∈ check_7a9ee90f8115_14.verbs, e.measure v check_7a9ee90f8115_14.subject = .yes) ∧
    review check_7a9ee90f8115_14 {e with outcome := f} = ((review check_7a9ee90f8115_14 e).1, f check_7a9ee90f8115_14.subject) :=
  ⟨recorded_iff check_7a9ee90f8115_14 e, outcome_independent check_7a9ee90f8115_14 e f⟩
example : tests check_7a9ee90f8115_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第六条（节选）　鼓励国内外的组织和个人在高新区投资或者设立高新技术企业和研究开发机构，从事高新技术及其产品的研究、开发、生产、经营和咨询等活动。
工作措施与目标分列核对
-/
def check_047e107cf487_6 : Rule :=
  ⟨"", ["鼓励"], "国内外的组织和个人在高新区投资或者设立高新技术企业和研究开发机构，从事高新技术及其产品的研究、开发、生产、经营和咨询等活动"⟩
theorem rule_047e107cf487_6 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_6 e).1 = .recorded ↔
      check_047e107cf487_6.verbs ≠ [] ∧ e.scope check_047e107cf487_6.context = .yes ∧
      e.sameSubject check_047e107cf487_6.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_6.verbs, e.measure v check_047e107cf487_6.subject = .yes) ∧
    review check_047e107cf487_6 {e with outcome := f} = ((review check_047e107cf487_6 e).1, f check_047e107cf487_6.subject) :=
  ⟨recorded_iff check_047e107cf487_6 e, outcome_independent check_047e107cf487_6 e f⟩
example : tests check_047e107cf487_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十九条（节选）　鼓励高等院校、科研机构、企业以及其他组织和个人在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者各类专业孵化器，为在孵企业提供创业服务。
工作措施与目标分列核对
-/
def check_047e107cf487_19 : Rule :=
  ⟨"", ["鼓励"], "高等院校、科研机构、企业以及其他组织和个人在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者各类专业孵化器，为在孵企业提供创业服务"⟩
theorem rule_047e107cf487_19 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_19 e).1 = .recorded ↔
      check_047e107cf487_19.verbs ≠ [] ∧ e.scope check_047e107cf487_19.context = .yes ∧
      e.sameSubject check_047e107cf487_19.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_19.verbs, e.measure v check_047e107cf487_19.subject = .yes) ∧
    review check_047e107cf487_19 {e with outcome := f} = ((review check_047e107cf487_19 e).1, f check_047e107cf487_19.subject) :=
  ⟨recorded_iff check_047e107cf487_19 e, outcome_independent check_047e107cf487_19 e f⟩
example : tests check_047e107cf487_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十一条（节选）　鼓励各类专业人才到高新区工作。
工作措施与目标分列核对
-/
def check_047e107cf487_21 : Rule :=
  ⟨"", ["鼓励"], "各类专业人才到高新区工作"⟩
theorem rule_047e107cf487_21 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_21 e).1 = .recorded ↔
      check_047e107cf487_21.verbs ≠ [] ∧ e.scope check_047e107cf487_21.context = .yes ∧
      e.sameSubject check_047e107cf487_21.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_21.verbs, e.measure v check_047e107cf487_21.subject = .yes) ∧
    review check_047e107cf487_21 {e with outcome := f} = ((review check_047e107cf487_21 e).1, f check_047e107cf487_21.subject) :=
  ⟨recorded_iff check_047e107cf487_21 e, outcome_independent check_047e107cf487_21 e f⟩
example : tests check_047e107cf487_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十一条（节选）　鼓励企业和其他市场主体在高新区依法设立信用担保机构，为中小企业提供以融资担保为主的信用担保。
工作措施与目标分列核对
-/
def check_047e107cf487_31 : Rule :=
  ⟨"", ["鼓励"], "企业和其他市场主体在高新区依法设立信用担保机构，为中小企业提供以融资担保为主的信用担保"⟩
theorem rule_047e107cf487_31 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_31 e).1 = .recorded ↔
      check_047e107cf487_31.verbs ≠ [] ∧ e.scope check_047e107cf487_31.context = .yes ∧
      e.sameSubject check_047e107cf487_31.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_31.verbs, e.measure v check_047e107cf487_31.subject = .yes) ∧
    review check_047e107cf487_31 {e with outcome := f} = ((review check_047e107cf487_31 e).1, f check_047e107cf487_31.subject) :=
  ⟨recorded_iff check_047e107cf487_31 e, outcome_independent check_047e107cf487_31 e f⟩
example : tests check_047e107cf487_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十二条（节选）　鼓励在高新区设立风险投资机构。
工作措施与目标分列核对
-/
def check_047e107cf487_32 : Rule :=
  ⟨"", ["鼓励"], "在高新区设立风险投资机构"⟩
theorem rule_047e107cf487_32 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_32 e).1 = .recorded ↔
      check_047e107cf487_32.verbs ≠ [] ∧ e.scope check_047e107cf487_32.context = .yes ∧
      e.sameSubject check_047e107cf487_32.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_32.verbs, e.measure v check_047e107cf487_32.subject = .yes) ∧
    review check_047e107cf487_32 {e with outcome := f} = ((review check_047e107cf487_32 e).1, f check_047e107cf487_32.subject) :=
  ⟨recorded_iff check_047e107cf487_32 e, outcome_independent check_047e107cf487_32 e f⟩
example : tests check_047e107cf487_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十四条（节选）　鼓励企业、科研机构、高等院校及其相关人员进行专利申请、商标注册、集成电路布图设计登记、软件著作权登记，取得自主知识产权，并对其自主知识产权依法采取保护措施。
工作措施与目标分列核对
-/
def check_047e107cf487_34 : Rule :=
  ⟨"", ["鼓励"], "企业、科研机构、高等院校及其相关人员进行专利申请、商标注册、集成电路布图设计登记、软件著作权登记，取得自主知识产权，并对其自主知识产权依法采取保护措施"⟩
theorem rule_047e107cf487_34 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_34 e).1 = .recorded ↔
      check_047e107cf487_34.verbs ≠ [] ∧ e.scope check_047e107cf487_34.context = .yes ∧
      e.sameSubject check_047e107cf487_34.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_34.verbs, e.measure v check_047e107cf487_34.subject = .yes) ∧
    review check_047e107cf487_34 {e with outcome := f} = ((review check_047e107cf487_34 e).1, f check_047e107cf487_34.subject) :=
  ⟨recorded_iff check_047e107cf487_34 e, outcome_independent check_047e107cf487_34 e f⟩
example : tests check_047e107cf487_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
