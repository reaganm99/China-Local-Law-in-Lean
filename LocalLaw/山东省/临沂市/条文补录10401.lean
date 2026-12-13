import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十九条（节选）　本市建立由热线督办、媒体监督、政务督查、人大和政协监督、纪委监委监督组成的监督体系。
工作措施与目标分列核对
-/
def check_40881c0ebe39_29 : Rule :=
  ⟨"本市", ["建立"], "由热线督办、媒体监督、政务督查、人大和政协监督、纪委监委监督组成的监督体系"⟩
theorem rule_40881c0ebe39_29 (e : Evidence) (f : String → Fact) :
    ((review check_40881c0ebe39_29 e).1 = .recorded ↔
      check_40881c0ebe39_29.verbs ≠ [] ∧ e.scope check_40881c0ebe39_29.context = .yes ∧
      e.sameSubject check_40881c0ebe39_29.subject = .yes ∧
      ∀ v ∈ check_40881c0ebe39_29.verbs, e.measure v check_40881c0ebe39_29.subject = .yes) ∧
    review check_40881c0ebe39_29 {e with outcome := f} = ((review check_40881c0ebe39_29 e).1, f check_40881c0ebe39_29.subject) :=
  ⟨recorded_iff check_40881c0ebe39_29 e, outcome_independent check_40881c0ebe39_29 e f⟩
example : tests check_40881c0ebe39_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第六十一条（节选）　本市探索建立市场主体评议政府部门优化营商环境工作的制度，推动有关部门及其工作人员增强服务意识、改进工作作风、强化执行能力。
工作措施与目标分列核对
-/
def check_4042fff46363_61 : Rule :=
  ⟨"本市探索建立市场主体评议政府部门", ["优化"], "营商环境工作的制度，推动有关部门及其工作人员增强服务意识、改进工作作风、强化执行能力"⟩
theorem rule_4042fff46363_61 (e : Evidence) (f : String → Fact) :
    ((review check_4042fff46363_61 e).1 = .recorded ↔
      check_4042fff46363_61.verbs ≠ [] ∧ e.scope check_4042fff46363_61.context = .yes ∧
      e.sameSubject check_4042fff46363_61.subject = .yes ∧
      ∀ v ∈ check_4042fff46363_61.verbs, e.measure v check_4042fff46363_61.subject = .yes) ∧
    review check_4042fff46363_61 {e with outcome := f} = ((review check_4042fff46363_61 e).1, f check_4042fff46363_61.subject) :=
  ⟨recorded_iff check_4042fff46363_61 e, outcome_independent check_4042fff46363_61 e f⟩
example : tests check_4042fff46363_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第五条（节选）　鼓励和扶持供热科学技术研究，推广先进节能环保供热技术，提倡利用清洁能源和可再生能源供热，积极推进供热分户计量，提高供热科学技术和管理水平。
两项措施逐项核对
-/
def check_48a761f06ac4_5 : Rule :=
  ⟨"", ["鼓励", "扶持"], "供热科学技术研究，推广先进节能环保供热技术，提倡利用清洁能源和可再生能源供热，积极推进供热分户计量，提高供热科学技术和管理水平"⟩
theorem rule_48a761f06ac4_5 (e : Evidence) (f : String → Fact) :
    ((review check_48a761f06ac4_5 e).1 = .recorded ↔
      check_48a761f06ac4_5.verbs ≠ [] ∧ e.scope check_48a761f06ac4_5.context = .yes ∧
      e.sameSubject check_48a761f06ac4_5.subject = .yes ∧
      ∀ v ∈ check_48a761f06ac4_5.verbs, e.measure v check_48a761f06ac4_5.subject = .yes) ∧
    review check_48a761f06ac4_5 {e with outcome := f} = ((review check_48a761f06ac4_5 e).1, f check_48a761f06ac4_5.subject) :=
  ⟨recorded_iff check_48a761f06ac4_5 e, outcome_independent check_48a761f06ac4_5 e f⟩
example : tests check_48a761f06ac4_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第六条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_a839ff582847_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_a839ff582847_6 (e : Evidence) (f : String → Fact) :
    ((review check_a839ff582847_6 e).1 = .recorded ↔
      check_a839ff582847_6.verbs ≠ [] ∧ e.scope check_a839ff582847_6.context = .yes ∧
      e.sameSubject check_a839ff582847_6.subject = .yes ∧
      ∀ v ∈ check_a839ff582847_6.verbs, e.measure v check_a839ff582847_6.subject = .yes) ∧
    review check_a839ff582847_6 {e with outcome := f} = ((review check_a839ff582847_6 e).1, f check_a839ff582847_6.subject) :=
  ⟨recorded_iff check_a839ff582847_6 e, outcome_independent check_a839ff582847_6 e f⟩
example : tests check_a839ff582847_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第五条（节选）　鼓励金融业相关协会在政策建议、咨询服务、纠纷调解等方面，为普惠金融服务乡村振兴提供支持。
工作措施与目标分列核对
-/
def check_3fefb085defd_5 : Rule :=
  ⟨"", ["鼓励"], "金融业相关协会在政策建议、咨询服务、纠纷调解等方面，为普惠金融服务乡村振兴提供支持"⟩
theorem rule_3fefb085defd_5 (e : Evidence) (f : String → Fact) :
    ((review check_3fefb085defd_5 e).1 = .recorded ↔
      check_3fefb085defd_5.verbs ≠ [] ∧ e.scope check_3fefb085defd_5.context = .yes ∧
      e.sameSubject check_3fefb085defd_5.subject = .yes ∧
      ∀ v ∈ check_3fefb085defd_5.verbs, e.measure v check_3fefb085defd_5.subject = .yes) ∧
    review check_3fefb085defd_5 {e with outcome := f} = ((review check_3fefb085defd_5 e).1, f check_3fefb085defd_5.subject) :=
  ⟨recorded_iff check_3fefb085defd_5 e, outcome_independent check_3fefb085defd_5 e f⟩
example : tests check_3fefb085defd_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十三条（节选）　鼓励银行业金融机构开发个性化信贷产品，加大对高素质农民、农村实用人才、创新创业带头人等人才的金融支持，引导其通过多种方式服务乡村振兴。
工作措施与目标分列核对
-/
def check_3fefb085defd_13 : Rule :=
  ⟨"", ["鼓励"], "银行业金融机构开发个性化信贷产品，加大对高素质农民、农村实用人才、创新创业带头人等人才的金融支持，引导其通过多种方式服务乡村振兴"⟩
theorem rule_3fefb085defd_13 (e : Evidence) (f : String → Fact) :
    ((review check_3fefb085defd_13 e).1 = .recorded ↔
      check_3fefb085defd_13.verbs ≠ [] ∧ e.scope check_3fefb085defd_13.context = .yes ∧
      e.sameSubject check_3fefb085defd_13.subject = .yes ∧
      ∀ v ∈ check_3fefb085defd_13.verbs, e.measure v check_3fefb085defd_13.subject = .yes) ∧
    review check_3fefb085defd_13 {e with outcome := f} = ((review check_3fefb085defd_13 e).1, f check_3fefb085defd_13.subject) :=
  ⟨recorded_iff check_3fefb085defd_13 e, outcome_independent check_3fefb085defd_13 e f⟩
example : tests check_3fefb085defd_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十七条（节选）　鼓励金融机构创新农业供应链金融业务模式，为供应链企业提供融资、结算、财务管理等金融服务，支持供应链核心企业引领带动上下游企业融资增信、经营增收。
工作措施与目标分列核对
-/
def check_3fefb085defd_17 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新农业供应链金融业务模式，为供应链企业提供融资、结算、财务管理等金融服务，支持供应链核心企业引领带动上下游企业融资增信、经营增收"⟩
theorem rule_3fefb085defd_17 (e : Evidence) (f : String → Fact) :
    ((review check_3fefb085defd_17 e).1 = .recorded ↔
      check_3fefb085defd_17.verbs ≠ [] ∧ e.scope check_3fefb085defd_17.context = .yes ∧
      e.sameSubject check_3fefb085defd_17.subject = .yes ∧
      ∀ v ∈ check_3fefb085defd_17.verbs, e.measure v check_3fefb085defd_17.subject = .yes) ∧
    review check_3fefb085defd_17 {e with outcome := f} = ((review check_3fefb085defd_17 e).1, f check_3fefb085defd_17.subject) :=
  ⟨recorded_iff check_3fefb085defd_17 e, outcome_independent check_3fefb085defd_17 e f⟩
example : tests check_3fefb085defd_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
