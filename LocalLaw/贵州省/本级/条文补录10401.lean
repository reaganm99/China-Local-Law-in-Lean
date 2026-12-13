import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第七十三条（节选）　鼓励金融机构发展绿色信贷、绿色债券、绿色保险等金融产品，在环境高风险领域依法推行环境污染责任保险，为乌江流域生态环境保护和绿色发展提供金融支持。
工作措施与目标分列核对
-/
def check_560d0390d2af_73 : Rule :=
  ⟨"", ["鼓励"], "金融机构发展绿色信贷、绿色债券、绿色保险等金融产品，在环境高风险领域依法推行环境污染责任保险，为乌江流域生态环境保护和绿色发展提供金融支持"⟩
theorem rule_560d0390d2af_73 (e : Evidence) (f : String → Fact) :
    ((review check_560d0390d2af_73 e).1 = .recorded ↔
      check_560d0390d2af_73.verbs ≠ [] ∧ e.scope check_560d0390d2af_73.context = .yes ∧
      e.sameSubject check_560d0390d2af_73.subject = .yes ∧
      ∀ v ∈ check_560d0390d2af_73.verbs, e.measure v check_560d0390d2af_73.subject = .yes) ∧
    review check_560d0390d2af_73 {e with outcome := f} = ((review check_560d0390d2af_73 e).1, f check_560d0390d2af_73.subject) :=
  ⟨recorded_iff check_560d0390d2af_73 e, outcome_independent check_560d0390d2af_73 e f⟩
example : tests check_560d0390d2af_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二条（节选）　乡、民族乡、镇人民代表大会实行民主集中制原则。
工作措施与目标分列核对
-/
def check_4e7888ee4e7a_2 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", ["实行"], "民主集中制原则"⟩
theorem rule_4e7888ee4e7a_2 (e : Evidence) (f : String → Fact) :
    ((review check_4e7888ee4e7a_2 e).1 = .recorded ↔
      check_4e7888ee4e7a_2.verbs ≠ [] ∧ e.scope check_4e7888ee4e7a_2.context = .yes ∧
      e.sameSubject check_4e7888ee4e7a_2.subject = .yes ∧
      ∀ v ∈ check_4e7888ee4e7a_2.verbs, e.measure v check_4e7888ee4e7a_2.subject = .yes) ∧
    review check_4e7888ee4e7a_2 {e with outcome := f} = ((review check_4e7888ee4e7a_2 e).1, f check_4e7888ee4e7a_2.subject) :=
  ⟨recorded_iff check_4e7888ee4e7a_2 e, outcome_independent check_4e7888ee4e7a_2 e f⟩
example : tests check_4e7888ee4e7a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第十七条（节选）　本省加大对中小投资者权益的保护力度，完善中小投资者权益保护机制，依法保障中小投资者的知情权、参与权，提升中小投资者维护合法权益的便利度。
工作措施与目标分列核对
-/
def check_dfdc5c01499e_17 : Rule :=
  ⟨"本省", ["加大"], "对中小投资者权益的保护力度，完善中小投资者权益保护机制，依法保障中小投资者的知情权、参与权，提升中小投资者维护合法权益的便利度"⟩
theorem rule_dfdc5c01499e_17 (e : Evidence) (f : String → Fact) :
    ((review check_dfdc5c01499e_17 e).1 = .recorded ↔
      check_dfdc5c01499e_17.verbs ≠ [] ∧ e.scope check_dfdc5c01499e_17.context = .yes ∧
      e.sameSubject check_dfdc5c01499e_17.subject = .yes ∧
      ∀ v ∈ check_dfdc5c01499e_17.verbs, e.measure v check_dfdc5c01499e_17.subject = .yes) ∧
    review check_dfdc5c01499e_17 {e with outcome := f} = ((review check_dfdc5c01499e_17 e).1, f check_dfdc5c01499e_17.subject) :=
  ⟨recorded_iff check_dfdc5c01499e_17 e, outcome_independent check_dfdc5c01499e_17 e f⟩
example : tests check_dfdc5c01499e_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第四十一条（节选）　县级以上人民政府及有关部门积极支持传统村落建立健全多种形式的集体经济组织，培育和壮大传统村落集体经济。
工作措施与目标分列核对
-/
def check_bc7c48a1e45f_41 : Rule :=
  ⟨"县级以上人民政府及有关部门积极", ["支持"], "传统村落建立健全多种形式的集体经济组织，培育和壮大传统村落集体经济"⟩
theorem rule_bc7c48a1e45f_41 (e : Evidence) (f : String → Fact) :
    ((review check_bc7c48a1e45f_41 e).1 = .recorded ↔
      check_bc7c48a1e45f_41.verbs ≠ [] ∧ e.scope check_bc7c48a1e45f_41.context = .yes ∧
      e.sameSubject check_bc7c48a1e45f_41.subject = .yes ∧
      ∀ v ∈ check_bc7c48a1e45f_41.verbs, e.measure v check_bc7c48a1e45f_41.subject = .yes) ∧
    review check_bc7c48a1e45f_41 {e with outcome := f} = ((review check_bc7c48a1e45f_41 e).1, f check_bc7c48a1e45f_41.subject) :=
  ⟨recorded_iff check_bc7c48a1e45f_41 e, outcome_independent check_bc7c48a1e45f_41 e f⟩
example : tests check_bc7c48a1e45f_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第十条（节选）　鼓励各民族加强文化交流，尊重和支持民族优秀文化的传承、发展和创新，弘扬民族优秀传统文化。
工作措施与目标分列核对
-/
def check_35fdb7b54d77_10 : Rule :=
  ⟨"", ["鼓励"], "各民族加强文化交流，尊重和支持民族优秀文化的传承、发展和创新，弘扬民族优秀传统文化"⟩
theorem rule_35fdb7b54d77_10 (e : Evidence) (f : String → Fact) :
    ((review check_35fdb7b54d77_10 e).1 = .recorded ↔
      check_35fdb7b54d77_10.verbs ≠ [] ∧ e.scope check_35fdb7b54d77_10.context = .yes ∧
      e.sameSubject check_35fdb7b54d77_10.subject = .yes ∧
      ∀ v ∈ check_35fdb7b54d77_10.verbs, e.measure v check_35fdb7b54d77_10.subject = .yes) ∧
    review check_35fdb7b54d77_10 {e with outcome := f} = ((review check_35fdb7b54d77_10 e).1, f check_35fdb7b54d77_10.subject) :=
  ⟨recorded_iff check_35fdb7b54d77_10 e, outcome_independent check_35fdb7b54d77_10 e f⟩
example : tests check_35fdb7b54d77_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十条（节选）　鼓励和支持研究开发机构、高等院校通过签订合作研究、委托研究、技术开发、技术咨询、技术服务合同等方式，与公民、法人或者其他组织进行产学研合作，为经济社会建设提供技术支持。
两项措施逐项核对
-/
def check_cbe903034ad2_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "研究开发机构、高等院校通过签订合作研究、委托研究、技术开发、技术咨询、技术服务合同等方式，与公民、法人或者其他组织进行产学研合作，为经济社会建设提供技术支持"⟩
theorem rule_cbe903034ad2_20 (e : Evidence) (f : String → Fact) :
    ((review check_cbe903034ad2_20 e).1 = .recorded ↔
      check_cbe903034ad2_20.verbs ≠ [] ∧ e.scope check_cbe903034ad2_20.context = .yes ∧
      e.sameSubject check_cbe903034ad2_20.subject = .yes ∧
      ∀ v ∈ check_cbe903034ad2_20.verbs, e.measure v check_cbe903034ad2_20.subject = .yes) ∧
    review check_cbe903034ad2_20 {e with outcome := f} = ((review check_cbe903034ad2_20 e).1, f check_cbe903034ad2_20.subject) :=
  ⟨recorded_iff check_cbe903034ad2_20 e, outcome_independent check_cbe903034ad2_20 e f⟩
example : tests check_cbe903034ad2_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第二十八条（节选）　鼓励和引导信息基础设施运营者开放数据资源、平台计算能力等，支持科研机构、高等院校、企业创建信息基础设施领域众创空间、科技企业孵化器、科技企业加速器、大学科技园等创新创业载体，推动构建协同共生的信息技术产业创新创业生态。
两项措施逐项核对
-/
def check_ab2b47c563df_28 : Rule :=
  ⟨"", ["鼓励", "引导"], "信息基础设施运营者开放数据资源、平台计算能力等，支持科研机构、高等院校、企业创建信息基础设施领域众创空间、科技企业孵化器、科技企业加速器、大学科技园等创新创业载体，推动构建协同共生的信息技术产业创新创业生态"⟩
theorem rule_ab2b47c563df_28 (e : Evidence) (f : String → Fact) :
    ((review check_ab2b47c563df_28 e).1 = .recorded ↔
      check_ab2b47c563df_28.verbs ≠ [] ∧ e.scope check_ab2b47c563df_28.context = .yes ∧
      e.sameSubject check_ab2b47c563df_28.subject = .yes ∧
      ∀ v ∈ check_ab2b47c563df_28.verbs, e.measure v check_ab2b47c563df_28.subject = .yes) ∧
    review check_ab2b47c563df_28 {e with outcome := f} = ((review check_ab2b47c563df_28 e).1, f check_ab2b47c563df_28.subject) :=
  ⟨recorded_iff check_ab2b47c563df_28 e, outcome_independent check_ab2b47c563df_28 e f⟩
example : tests check_ab2b47c563df_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第三十七条（节选）　县级人民政府保障乡镇（街道）、村（社区）的基本公共文化设施建设、运行和开展公共文化活动的经费。
工作措施与目标分列核对
-/
def check_9e8339ab0789_37 : Rule :=
  ⟨"县级人民政府", ["保障"], "乡镇（街道）、村（社区）的基本公共文化设施建设、运行和开展公共文化活动的经费"⟩
theorem rule_9e8339ab0789_37 (e : Evidence) (f : String → Fact) :
    ((review check_9e8339ab0789_37 e).1 = .recorded ↔
      check_9e8339ab0789_37.verbs ≠ [] ∧ e.scope check_9e8339ab0789_37.context = .yes ∧
      e.sameSubject check_9e8339ab0789_37.subject = .yes ∧
      ∀ v ∈ check_9e8339ab0789_37.verbs, e.measure v check_9e8339ab0789_37.subject = .yes) ∧
    review check_9e8339ab0789_37 {e with outcome := f} = ((review check_9e8339ab0789_37 e).1, f check_9e8339ab0789_37.subject) :=
  ⟨recorded_iff check_9e8339ab0789_37 e, outcome_independent check_9e8339ab0789_37 e f⟩
example : tests check_9e8339ab0789_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第七条（节选）　村（居）民委员会发挥基层群众性自治组织作用，协助乡镇人民政府、街道办事处做好养老服务工作。
工作措施与目标分列核对
-/
def check_452161a4cf5b_7 : Rule :=
  ⟨"村（居）民委员会", ["发挥"], "基层群众性自治组织作用，协助乡镇人民政府、街道办事处做好养老服务工作"⟩
theorem rule_452161a4cf5b_7 (e : Evidence) (f : String → Fact) :
    ((review check_452161a4cf5b_7 e).1 = .recorded ↔
      check_452161a4cf5b_7.verbs ≠ [] ∧ e.scope check_452161a4cf5b_7.context = .yes ∧
      e.sameSubject check_452161a4cf5b_7.subject = .yes ∧
      ∀ v ∈ check_452161a4cf5b_7.verbs, e.measure v check_452161a4cf5b_7.subject = .yes) ∧
    review check_452161a4cf5b_7 {e with outcome := f} = ((review check_452161a4cf5b_7 e).1, f check_452161a4cf5b_7.subject) :=
  ⟨recorded_iff check_452161a4cf5b_7 e, outcome_independent check_452161a4cf5b_7 e f⟩
example : tests check_452161a4cf5b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第四十六条（节选）　鼓励和引导金融机构为种子生产经营和收储提供信贷支持。
两项措施逐项核对
-/
def check_b2202d0dd9e2_46 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构为种子生产经营和收储提供信贷支持"⟩
theorem rule_b2202d0dd9e2_46 (e : Evidence) (f : String → Fact) :
    ((review check_b2202d0dd9e2_46 e).1 = .recorded ↔
      check_b2202d0dd9e2_46.verbs ≠ [] ∧ e.scope check_b2202d0dd9e2_46.context = .yes ∧
      e.sameSubject check_b2202d0dd9e2_46.subject = .yes ∧
      ∀ v ∈ check_b2202d0dd9e2_46.verbs, e.measure v check_b2202d0dd9e2_46.subject = .yes) ∧
    review check_b2202d0dd9e2_46 {e with outcome := f} = ((review check_b2202d0dd9e2_46 e).1, f check_b2202d0dd9e2_46.subject) :=
  ⟨recorded_iff check_b2202d0dd9e2_46 e, outcome_independent check_b2202d0dd9e2_46 e f⟩
example : tests check_b2202d0dd9e2_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第二十五条（节选）　鼓励科研机构、大专院校与企业开展古茶树产学研结合，支持科技人员到企业从事古茶树保护和利用活动。
工作措施与目标分列核对
-/
def check_6ef9cc845d8f_25 : Rule :=
  ⟨"", ["鼓励"], "科研机构、大专院校与企业开展古茶树产学研结合，支持科技人员到企业从事古茶树保护和利用活动"⟩
theorem rule_6ef9cc845d8f_25 (e : Evidence) (f : String → Fact) :
    ((review check_6ef9cc845d8f_25 e).1 = .recorded ↔
      check_6ef9cc845d8f_25.verbs ≠ [] ∧ e.scope check_6ef9cc845d8f_25.context = .yes ∧
      e.sameSubject check_6ef9cc845d8f_25.subject = .yes ∧
      ∀ v ∈ check_6ef9cc845d8f_25.verbs, e.measure v check_6ef9cc845d8f_25.subject = .yes) ∧
    review check_6ef9cc845d8f_25 {e with outcome := f} = ((review check_6ef9cc845d8f_25 e).1, f check_6ef9cc845d8f_25.subject) :=
  ⟨recorded_iff check_6ef9cc845d8f_25 e, outcome_independent check_6ef9cc845d8f_25 e f⟩
example : tests check_6ef9cc845d8f_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第十二条（节选）　鼓励支持噪声污染防治科学技术的研究开发、成果转化和推广应用，提高声环境保护的科学技术水平，支持噪声污染防治产业的发展。
工作措施与目标分列核对
-/
def check_b581e6e7ef0b_12 : Rule :=
  ⟨"", ["鼓励"], "支持噪声污染防治科学技术的研究开发、成果转化和推广应用，提高声环境保护的科学技术水平，支持噪声污染防治产业的发展"⟩
theorem rule_b581e6e7ef0b_12 (e : Evidence) (f : String → Fact) :
    ((review check_b581e6e7ef0b_12 e).1 = .recorded ↔
      check_b581e6e7ef0b_12.verbs ≠ [] ∧ e.scope check_b581e6e7ef0b_12.context = .yes ∧
      e.sameSubject check_b581e6e7ef0b_12.subject = .yes ∧
      ∀ v ∈ check_b581e6e7ef0b_12.verbs, e.measure v check_b581e6e7ef0b_12.subject = .yes) ∧
    review check_b581e6e7ef0b_12 {e with outcome := f} = ((review check_b581e6e7ef0b_12 e).1, f check_b581e6e7ef0b_12.subject) :=
  ⟨recorded_iff check_b581e6e7ef0b_12 e, outcome_independent check_b581e6e7ef0b_12 e f⟩
example : tests check_b581e6e7ef0b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十一条（节选）　省人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_3f94a88eb82f_51 : Rule :=
  ⟨"省人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_3f94a88eb82f_51 (e : Evidence) (f : String → Fact) :
    ((review check_3f94a88eb82f_51 e).1 = .recorded ↔
      check_3f94a88eb82f_51.verbs ≠ [] ∧ e.scope check_3f94a88eb82f_51.context = .yes ∧
      e.sameSubject check_3f94a88eb82f_51.subject = .yes ∧
      ∀ v ∈ check_3f94a88eb82f_51.verbs, e.measure v check_3f94a88eb82f_51.subject = .yes) ∧
    review check_3f94a88eb82f_51 {e with outcome := f} = ((review check_3f94a88eb82f_51 e).1, f check_3f94a88eb82f_51.subject) :=
  ⟨recorded_iff check_3f94a88eb82f_51 e, outcome_independent check_3f94a88eb82f_51 e f⟩
example : tests check_3f94a88eb82f_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十四条（节选）　省人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_3f94a88eb82f_64 : Rule :=
  ⟨"省人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_3f94a88eb82f_64 (e : Evidence) (f : String → Fact) :
    ((review check_3f94a88eb82f_64 e).1 = .recorded ↔
      check_3f94a88eb82f_64.verbs ≠ [] ∧ e.scope check_3f94a88eb82f_64.context = .yes ∧
      e.sameSubject check_3f94a88eb82f_64.subject = .yes ∧
      ∀ v ∈ check_3f94a88eb82f_64.verbs, e.measure v check_3f94a88eb82f_64.subject = .yes) ∧
    review check_3f94a88eb82f_64 {e with outcome := f} = ((review check_3f94a88eb82f_64 e).1, f check_3f94a88eb82f_64.subject) :=
  ⟨recorded_iff check_3f94a88eb82f_64 e, outcome_independent check_3f94a88eb82f_64 e f⟩
example : tests check_3f94a88eb82f_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第九条（节选）　鼓励算力相关企业在贵安数据中心集群建设智算中心，支持已建智算中心扩容升级。
工作措施与目标分列核对
-/
def check_825fbb2010b8_9 : Rule :=
  ⟨"", ["鼓励"], "算力相关企业在贵安数据中心集群建设智算中心，支持已建智算中心扩容升级"⟩
theorem rule_825fbb2010b8_9 (e : Evidence) (f : String → Fact) :
    ((review check_825fbb2010b8_9 e).1 = .recorded ↔
      check_825fbb2010b8_9.verbs ≠ [] ∧ e.scope check_825fbb2010b8_9.context = .yes ∧
      e.sameSubject check_825fbb2010b8_9.subject = .yes ∧
      ∀ v ∈ check_825fbb2010b8_9.verbs, e.measure v check_825fbb2010b8_9.subject = .yes) ∧
    review check_825fbb2010b8_9 {e with outcome := f} = ((review check_825fbb2010b8_9 e).1, f check_825fbb2010b8_9.subject) :=
  ⟨recorded_iff check_825fbb2010b8_9 e, outcome_independent check_825fbb2010b8_9 e f⟩
example : tests check_825fbb2010b8_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第四十四条（节选）　鼓励金融机构创新金融产品，完善金融服务，支持大数据安全相关产业、技术、产品发展应用。
工作措施与目标分列核对
-/
def check_a29264758ec6_44 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新金融产品，完善金融服务，支持大数据安全相关产业、技术、产品发展应用"⟩
theorem rule_a29264758ec6_44 (e : Evidence) (f : String → Fact) :
    ((review check_a29264758ec6_44 e).1 = .recorded ↔
      check_a29264758ec6_44.verbs ≠ [] ∧ e.scope check_a29264758ec6_44.context = .yes ∧
      e.sameSubject check_a29264758ec6_44.subject = .yes ∧
      ∀ v ∈ check_a29264758ec6_44.verbs, e.measure v check_a29264758ec6_44.subject = .yes) ∧
    review check_a29264758ec6_44 {e with outcome := f} = ((review check_a29264758ec6_44 e).1, f check_a29264758ec6_44.subject) :=
  ⟨recorded_iff check_a29264758ec6_44 e, outcome_independent check_a29264758ec6_44 e f⟩
example : tests check_a29264758ec6_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第四十七条（节选）　县级以上人民政府推进大数据安全社会化服务体系建设，鼓励和支持企业开展安全测评、电子认证、数据加密、容灾备份等数据安全服务。
工作措施与目标分列核对
-/
def check_a29264758ec6_47 : Rule :=
  ⟨"县级以上人民政府", ["推进"], "大数据安全社会化服务体系建设，鼓励和支持企业开展安全测评、电子认证、数据加密、容灾备份等数据安全服务"⟩
theorem rule_a29264758ec6_47 (e : Evidence) (f : String → Fact) :
    ((review check_a29264758ec6_47 e).1 = .recorded ↔
      check_a29264758ec6_47.verbs ≠ [] ∧ e.scope check_a29264758ec6_47.context = .yes ∧
      e.sameSubject check_a29264758ec6_47.subject = .yes ∧
      ∀ v ∈ check_a29264758ec6_47.verbs, e.measure v check_a29264758ec6_47.subject = .yes) ∧
    review check_a29264758ec6_47 {e with outcome := f} = ((review check_a29264758ec6_47 e).1, f check_a29264758ec6_47.subject) :=
  ⟨recorded_iff check_a29264758ec6_47 e, outcome_independent check_a29264758ec6_47 e f⟩
example : tests check_a29264758ec6_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第四十八条（节选）　鼓励企业事业单位使用符合大数据安全要求的产品、技术、服务，并依法享受优惠政策。
工作措施与目标分列核对
-/
def check_a29264758ec6_48 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位使用符合大数据安全要求的产品、技术、服务，并依法享受优惠政策"⟩
theorem rule_a29264758ec6_48 (e : Evidence) (f : String → Fact) :
    ((review check_a29264758ec6_48 e).1 = .recorded ↔
      check_a29264758ec6_48.verbs ≠ [] ∧ e.scope check_a29264758ec6_48.context = .yes ∧
      e.sameSubject check_a29264758ec6_48.subject = .yes ∧
      ∀ v ∈ check_a29264758ec6_48.verbs, e.measure v check_a29264758ec6_48.subject = .yes) ∧
    review check_a29264758ec6_48 {e with outcome := f} = ((review check_a29264758ec6_48 e).1, f check_a29264758ec6_48.subject) :=
  ⟨recorded_iff check_a29264758ec6_48 e, outcome_independent check_a29264758ec6_48 e f⟩
example : tests check_a29264758ec6_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第二十三条（节选）　上级国家机关鼓励和支持民族自治地方建设农产品批发市场、民族工业用品贸易中心和物资集散中心，促进民族自治地方商品和物资的流通。
两项措施逐项核对
-/
def check_3c5c2a096c79_23 : Rule :=
  ⟨"上级国家机关", ["鼓励", "支持"], "民族自治地方建设农产品批发市场、民族工业用品贸易中心和物资集散中心，促进民族自治地方商品和物资的流通"⟩
theorem rule_3c5c2a096c79_23 (e : Evidence) (f : String → Fact) :
    ((review check_3c5c2a096c79_23 e).1 = .recorded ↔
      check_3c5c2a096c79_23.verbs ≠ [] ∧ e.scope check_3c5c2a096c79_23.context = .yes ∧
      e.sameSubject check_3c5c2a096c79_23.subject = .yes ∧
      ∀ v ∈ check_3c5c2a096c79_23.verbs, e.measure v check_3c5c2a096c79_23.subject = .yes) ∧
    review check_3c5c2a096c79_23 {e with outcome := f} = ((review check_3c5c2a096c79_23 e).1, f check_3c5c2a096c79_23.subject) :=
  ⟨recorded_iff check_3c5c2a096c79_23 e, outcome_independent check_3c5c2a096c79_23 e f⟩
example : tests check_3c5c2a096c79_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第三条（节选）　国家依法实行取水许可和有偿使用制度。
工作措施与目标分列核对
-/
def check_76fa98a93921_3 : Rule :=
  ⟨"国家依法", ["实行"], "取水许可和有偿使用制度"⟩
theorem rule_76fa98a93921_3 (e : Evidence) (f : String → Fact) :
    ((review check_76fa98a93921_3 e).1 = .recorded ↔
      check_76fa98a93921_3.verbs ≠ [] ∧ e.scope check_76fa98a93921_3.context = .yes ∧
      e.sameSubject check_76fa98a93921_3.subject = .yes ∧
      ∀ v ∈ check_76fa98a93921_3.verbs, e.measure v check_76fa98a93921_3.subject = .yes) ∧
    review check_76fa98a93921_3 {e with outcome := f} = ((review check_76fa98a93921_3 e).1, f check_76fa98a93921_3.subject) :=
  ⟨recorded_iff check_76fa98a93921_3 e, outcome_independent check_76fa98a93921_3 e f⟩
example : tests check_76fa98a93921_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第七条（节选）　本省深化产业工人队伍建设改革，强化统筹协调，落实改革举措。
工作措施与目标分列核对
-/
def check_43176c0f8570_7 : Rule :=
  ⟨"本省", ["深化"], "产业工人队伍建设改革，强化统筹协调，落实改革举措"⟩
theorem rule_43176c0f8570_7 (e : Evidence) (f : String → Fact) :
    ((review check_43176c0f8570_7 e).1 = .recorded ↔
      check_43176c0f8570_7.verbs ≠ [] ∧ e.scope check_43176c0f8570_7.context = .yes ∧
      e.sameSubject check_43176c0f8570_7.subject = .yes ∧
      ∀ v ∈ check_43176c0f8570_7.verbs, e.measure v check_43176c0f8570_7.subject = .yes) ∧
    review check_43176c0f8570_7 {e with outcome := f} = ((review check_43176c0f8570_7 e).1, f check_43176c0f8570_7.subject) :=
  ⟨recorded_iff check_43176c0f8570_7 e, outcome_independent check_43176c0f8570_7 e f⟩
example : tests check_43176c0f8570_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十四条（节选）　工会组织开展五一劳动奖状（章）、工人先锋号等先进集体和个人的评选、表彰、培养和管理工作。
工作措施与目标分列核对
-/
def check_43176c0f8570_34 : Rule :=
  ⟨"工会", ["组织"], "开展五一劳动奖状（章）、工人先锋号等先进集体和个人的评选、表彰、培养和管理工作"⟩
theorem rule_43176c0f8570_34 (e : Evidence) (f : String → Fact) :
    ((review check_43176c0f8570_34 e).1 = .recorded ↔
      check_43176c0f8570_34.verbs ≠ [] ∧ e.scope check_43176c0f8570_34.context = .yes ∧
      e.sameSubject check_43176c0f8570_34.subject = .yes ∧
      ∀ v ∈ check_43176c0f8570_34.verbs, e.measure v check_43176c0f8570_34.subject = .yes) ∧
    review check_43176c0f8570_34 {e with outcome := f} = ((review check_43176c0f8570_34 e).1, f check_43176c0f8570_34.subject) :=
  ⟨recorded_iff check_43176c0f8570_34 e, outcome_independent check_43176c0f8570_34 e f⟩
example : tests check_43176c0f8570_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十六条（节选）　鼓励其他建设工程交易活动在有形建筑市场进行。
工作措施与目标分列核对
-/
def check_314e16b7b217_26 : Rule :=
  ⟨"", ["鼓励"], "其他建设工程交易活动在有形建筑市场进行"⟩
theorem rule_314e16b7b217_26 (e : Evidence) (f : String → Fact) :
    ((review check_314e16b7b217_26 e).1 = .recorded ↔
      check_314e16b7b217_26.verbs ≠ [] ∧ e.scope check_314e16b7b217_26.context = .yes ∧
      e.sameSubject check_314e16b7b217_26.subject = .yes ∧
      ∀ v ∈ check_314e16b7b217_26.verbs, e.measure v check_314e16b7b217_26.subject = .yes) ∧
    review check_314e16b7b217_26 {e with outcome := f} = ((review check_314e16b7b217_26 e).1, f check_314e16b7b217_26.subject) :=
  ⟨recorded_iff check_314e16b7b217_26 e, outcome_independent check_314e16b7b217_26 e f⟩
example : tests check_314e16b7b217_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十条（节选）　鼓励和支持在有条件的开发区建设综合保税区、出口加工区、保税仓库、无水港等海关特殊监管区，改善物流通关环境，提高对外开放水平，增强承载产业发展能力。
两项措施逐项核对
-/
def check_0a3fa4418af9_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "在有条件的开发区建设综合保税区、出口加工区、保税仓库、无水港等海关特殊监管区，改善物流通关环境，提高对外开放水平，增强承载产业发展能力"⟩
theorem rule_0a3fa4418af9_20 (e : Evidence) (f : String → Fact) :
    ((review check_0a3fa4418af9_20 e).1 = .recorded ↔
      check_0a3fa4418af9_20.verbs ≠ [] ∧ e.scope check_0a3fa4418af9_20.context = .yes ∧
      e.sameSubject check_0a3fa4418af9_20.subject = .yes ∧
      ∀ v ∈ check_0a3fa4418af9_20.verbs, e.measure v check_0a3fa4418af9_20.subject = .yes) ∧
    review check_0a3fa4418af9_20 {e with outcome := f} = ((review check_0a3fa4418af9_20 e).1, f check_0a3fa4418af9_20.subject) :=
  ⟨recorded_iff check_0a3fa4418af9_20 e, outcome_independent check_0a3fa4418af9_20 e f⟩
example : tests check_0a3fa4418af9_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十四条（节选）　支持和引导开发区企业开拓国际市场，对开发区企业申请国家及省鼓励出口的各项资金及配额、许可等，予以优先安排。
两项措施逐项核对
-/
def check_0a3fa4418af9_34 : Rule :=
  ⟨"", ["支持", "引导"], "开发区企业开拓国际市场，对开发区企业申请国家及省鼓励出口的各项资金及配额、许可等，予以优先安排"⟩
theorem rule_0a3fa4418af9_34 (e : Evidence) (f : String → Fact) :
    ((review check_0a3fa4418af9_34 e).1 = .recorded ↔
      check_0a3fa4418af9_34.verbs ≠ [] ∧ e.scope check_0a3fa4418af9_34.context = .yes ∧
      e.sameSubject check_0a3fa4418af9_34.subject = .yes ∧
      ∀ v ∈ check_0a3fa4418af9_34.verbs, e.measure v check_0a3fa4418af9_34.subject = .yes) ∧
    review check_0a3fa4418af9_34 {e with outcome := f} = ((review check_0a3fa4418af9_34 e).1, f check_0a3fa4418af9_34.subject) :=
  ⟨recorded_iff check_0a3fa4418af9_34 e, outcome_independent check_0a3fa4418af9_34 e f⟩
example : tests check_0a3fa4418af9_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第二十八条（节选）　鼓励发展社区慈善事业，支持有条件的地方设立社区慈善组织，加强社区志愿者队伍建设。
工作措施与目标分列核对
-/
def check_d6c709412b76_28 : Rule :=
  ⟨"", ["鼓励"], "发展社区慈善事业，支持有条件的地方设立社区慈善组织，加强社区志愿者队伍建设"⟩
theorem rule_d6c709412b76_28 (e : Evidence) (f : String → Fact) :
    ((review check_d6c709412b76_28 e).1 = .recorded ↔
      check_d6c709412b76_28.verbs ≠ [] ∧ e.scope check_d6c709412b76_28.context = .yes ∧
      e.sameSubject check_d6c709412b76_28.subject = .yes ∧
      ∀ v ∈ check_d6c709412b76_28.verbs, e.measure v check_d6c709412b76_28.subject = .yes) ∧
    review check_d6c709412b76_28 {e with outcome := f} = ((review check_d6c709412b76_28 e).1, f check_d6c709412b76_28.subject) :=
  ⟨recorded_iff check_d6c709412b76_28 e, outcome_independent check_d6c709412b76_28 e f⟩
example : tests check_d6c709412b76_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三十三条（节选）　鼓励挖掘和宣传地方饮食文化，支持黔菜创新和改良，打造推广特色美食产品、美食品牌，培育壮大餐饮市场主体，提升旅游餐饮服务水平。
工作措施与目标分列核对
-/
def check_c368abf7ef45_33 : Rule :=
  ⟨"", ["鼓励"], "挖掘和宣传地方饮食文化，支持黔菜创新和改良，打造推广特色美食产品、美食品牌，培育壮大餐饮市场主体，提升旅游餐饮服务水平"⟩
theorem rule_c368abf7ef45_33 (e : Evidence) (f : String → Fact) :
    ((review check_c368abf7ef45_33 e).1 = .recorded ↔
      check_c368abf7ef45_33.verbs ≠ [] ∧ e.scope check_c368abf7ef45_33.context = .yes ∧
      e.sameSubject check_c368abf7ef45_33.subject = .yes ∧
      ∀ v ∈ check_c368abf7ef45_33.verbs, e.measure v check_c368abf7ef45_33.subject = .yes) ∧
    review check_c368abf7ef45_33 {e with outcome := f} = ((review check_c368abf7ef45_33 e).1, f check_c368abf7ef45_33.subject) :=
  ⟨recorded_iff check_c368abf7ef45_33 e, outcome_independent check_c368abf7ef45_33 e f⟩
example : tests check_c368abf7ef45_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十八条（节选）　提倡和推行母乳喂养。
两项措施逐项核对
-/
def check_2cdefc8ea881_18 : Rule :=
  ⟨"", ["提倡", "推行"], "母乳喂养"⟩
theorem rule_2cdefc8ea881_18 (e : Evidence) (f : String → Fact) :
    ((review check_2cdefc8ea881_18 e).1 = .recorded ↔
      check_2cdefc8ea881_18.verbs ≠ [] ∧ e.scope check_2cdefc8ea881_18.context = .yes ∧
      e.sameSubject check_2cdefc8ea881_18.subject = .yes ∧
      ∀ v ∈ check_2cdefc8ea881_18.verbs, e.measure v check_2cdefc8ea881_18.subject = .yes) ∧
    review check_2cdefc8ea881_18 {e with outcome := f} = ((review check_2cdefc8ea881_18 e).1, f check_2cdefc8ea881_18.subject) :=
  ⟨recorded_iff check_2cdefc8ea881_18 e, outcome_independent check_2cdefc8ea881_18 e f⟩
example : tests check_2cdefc8ea881_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第十六条（节选）　鼓励金融机构创新金融产品和服务方式，增设服务网点，优化服务流程，扩大小额信贷规模，加大对民族乡产业发展、基础设施建设、易地扶贫搬迁、农村电子商务发展等的金融资金支持。
工作措施与目标分列核对
-/
def check_ed8ac5f24ffd_16 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新金融产品和服务方式，增设服务网点，优化服务流程，扩大小额信贷规模，加大对民族乡产业发展、基础设施建设、易地扶贫搬迁、农村电子商务发展等的金融资金支持"⟩
theorem rule_ed8ac5f24ffd_16 (e : Evidence) (f : String → Fact) :
    ((review check_ed8ac5f24ffd_16 e).1 = .recorded ↔
      check_ed8ac5f24ffd_16.verbs ≠ [] ∧ e.scope check_ed8ac5f24ffd_16.context = .yes ∧
      e.sameSubject check_ed8ac5f24ffd_16.subject = .yes ∧
      ∀ v ∈ check_ed8ac5f24ffd_16.verbs, e.measure v check_ed8ac5f24ffd_16.subject = .yes) ∧
    review check_ed8ac5f24ffd_16 {e with outcome := f} = ((review check_ed8ac5f24ffd_16 e).1, f check_ed8ac5f24ffd_16.subject) :=
  ⟨recorded_iff check_ed8ac5f24ffd_16 e, outcome_independent check_ed8ac5f24ffd_16 e f⟩
example : tests check_ed8ac5f24ffd_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第八条（节选）　鼓励发展建设工程的预制和装配技术，提高建筑工业化技术集成水平，支持集研发、设计、生产、施工于一体的建筑工业化基地建设，推动建筑工业化。
工作措施与目标分列核对
-/
def check_0149c14be79d_8 : Rule :=
  ⟨"", ["鼓励"], "发展建设工程的预制和装配技术，提高建筑工业化技术集成水平，支持集研发、设计、生产、施工于一体的建筑工业化基地建设，推动建筑工业化"⟩
theorem rule_0149c14be79d_8 (e : Evidence) (f : String → Fact) :
    ((review check_0149c14be79d_8 e).1 = .recorded ↔
      check_0149c14be79d_8.verbs ≠ [] ∧ e.scope check_0149c14be79d_8.context = .yes ∧
      e.sameSubject check_0149c14be79d_8.subject = .yes ∧
      ∀ v ∈ check_0149c14be79d_8.verbs, e.measure v check_0149c14be79d_8.subject = .yes) ∧
    review check_0149c14be79d_8 {e with outcome := f} = ((review check_0149c14be79d_8 e).1, f check_0149c14be79d_8.subject) :=
  ⟨recorded_iff check_0149c14be79d_8 e, outcome_independent check_0149c14be79d_8 e f⟩
example : tests check_0149c14be79d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十二条（节选）　省人民政府、民用航空管理机构及相关部门依法加强对机场安全管理工作的领导，督促机场管理机构履行安全管理职责，协调、解决机场安全运营中的问题。
工作措施与目标分列核对
-/
def check_c16980c9bd82_12 : Rule :=
  ⟨"省人民政府、民用航空管理机构及相关部门依法", ["加强"], "对机场安全管理工作的领导，督促机场管理机构履行安全管理职责，协调、解决机场安全运营中的问题"⟩
theorem rule_c16980c9bd82_12 (e : Evidence) (f : String → Fact) :
    ((review check_c16980c9bd82_12 e).1 = .recorded ↔
      check_c16980c9bd82_12.verbs ≠ [] ∧ e.scope check_c16980c9bd82_12.context = .yes ∧
      e.sameSubject check_c16980c9bd82_12.subject = .yes ∧
      ∀ v ∈ check_c16980c9bd82_12.verbs, e.measure v check_c16980c9bd82_12.subject = .yes) ∧
    review check_c16980c9bd82_12 {e with outcome := f} = ((review check_c16980c9bd82_12 e).1, f check_c16980c9bd82_12.subject) :=
  ⟨recorded_iff check_c16980c9bd82_12 e, outcome_independent check_c16980c9bd82_12 e f⟩
example : tests check_c16980c9bd82_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十二条（节选）　本省保障民营经济组织依法平等使用资金、技术、人力资源、数据、土地以及其他自然资源、水电气网等生产要素和公共服务资源，依法平等适用国家和本省支持发展的政策。
工作措施与目标分列核对
-/
def check_8717252db81a_12 : Rule :=
  ⟨"本省", ["保障"], "民营经济组织依法平等使用资金、技术、人力资源、数据、土地以及其他自然资源、水电气网等生产要素和公共服务资源，依法平等适用国家和本省支持发展的政策"⟩
theorem rule_8717252db81a_12 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_12 e).1 = .recorded ↔
      check_8717252db81a_12.verbs ≠ [] ∧ e.scope check_8717252db81a_12.context = .yes ∧
      e.sameSubject check_8717252db81a_12.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_12.verbs, e.measure v check_8717252db81a_12.subject = .yes) ∧
    review check_8717252db81a_12 {e with outcome := f} = ((review check_8717252db81a_12 e).1, f check_8717252db81a_12.subject) :=
  ⟨recorded_iff check_8717252db81a_12 e, outcome_independent check_8717252db81a_12 e f⟩
example : tests check_8717252db81a_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十六条（节选）　支持民营经济组织参与国家和本省重大战略和重大工程，围绕国家产业结构调整指导目录中鼓励类领域和本省重点产业发展方向，投资建设项目。
工作措施与目标分列核对
-/
def check_8717252db81a_16 : Rule :=
  ⟨"", ["支持"], "民营经济组织参与国家和本省重大战略和重大工程，围绕国家产业结构调整指导目录中鼓励类领域和本省重点产业发展方向，投资建设项目"⟩
theorem rule_8717252db81a_16 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_16 e).1 = .recorded ↔
      check_8717252db81a_16.verbs ≠ [] ∧ e.scope check_8717252db81a_16.context = .yes ∧
      e.sameSubject check_8717252db81a_16.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_16.verbs, e.measure v check_8717252db81a_16.subject = .yes) ∧
    review check_8717252db81a_16 {e with outcome := f} = ((review check_8717252db81a_16 e).1, f check_8717252db81a_16.subject) :=
  ⟨recorded_iff check_8717252db81a_16 e, outcome_independent check_8717252db81a_16 e f⟩
example : tests check_8717252db81a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十条（节选）　本省落实国家制定的小型微型民营经济组织金融服务差异化政策，推动金融机构和地方金融组织加强对小微金融业务的资源保障和支持，提升专业服务能力。
工作措施与目标分列核对
-/
def check_8717252db81a_20 : Rule :=
  ⟨"本省", ["落实"], "国家制定的小型微型民营经济组织金融服务差异化政策，推动金融机构和地方金融组织加强对小微金融业务的资源保障和支持，提升专业服务能力"⟩
theorem rule_8717252db81a_20 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_20 e).1 = .recorded ↔
      check_8717252db81a_20.verbs ≠ [] ∧ e.scope check_8717252db81a_20.context = .yes ∧
      e.sameSubject check_8717252db81a_20.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_20.verbs, e.measure v check_8717252db81a_20.subject = .yes) ∧
    review check_8717252db81a_20 {e with outcome := f} = ((review check_8717252db81a_20 e).1, f check_8717252db81a_20.subject) :=
  ⟨recorded_iff check_8717252db81a_20 e, outcome_independent check_8717252db81a_20 e f⟩
example : tests check_8717252db81a_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十二条（节选）　本省加强对民营经济组织及其经营者原始创新的保护。
工作措施与目标分列核对
-/
def check_8717252db81a_32 : Rule :=
  ⟨"本省", ["加强"], "对民营经济组织及其经营者原始创新的保护"⟩
theorem rule_8717252db81a_32 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_32 e).1 = .recorded ↔
      check_8717252db81a_32.verbs ≠ [] ∧ e.scope check_8717252db81a_32.context = .yes ∧
      e.sameSubject check_8717252db81a_32.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_32.verbs, e.measure v check_8717252db81a_32.subject = .yes) ∧
    review check_8717252db81a_32 {e with outcome := f} = ((review check_8717252db81a_32 e).1, f check_8717252db81a_32.subject) :=
  ⟨recorded_iff check_8717252db81a_32 e, outcome_independent check_8717252db81a_32 e f⟩
example : tests check_8717252db81a_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十三条（节选）　鼓励和支持民营经济组织实施品牌发展战略，引导民营经济组织在重点领域和行业打造产业品牌、区域品牌、特色品牌、国际品牌，支持民营经济组织通过联合、兼并等方式进行品牌整合，增强品牌优势，提升品牌价值及影响力。
两项措施逐项核对
-/
def check_8717252db81a_33 : Rule :=
  ⟨"", ["鼓励", "支持"], "民营经济组织实施品牌发展战略，引导民营经济组织在重点领域和行业打造产业品牌、区域品牌、特色品牌、国际品牌，支持民营经济组织通过联合、兼并等方式进行品牌整合，增强品牌优势，提升品牌价值及影响力"⟩
theorem rule_8717252db81a_33 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_33 e).1 = .recorded ↔
      check_8717252db81a_33.verbs ≠ [] ∧ e.scope check_8717252db81a_33.context = .yes ∧
      e.sameSubject check_8717252db81a_33.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_33.verbs, e.measure v check_8717252db81a_33.subject = .yes) ∧
    review check_8717252db81a_33 {e with outcome := f} = ((review check_8717252db81a_33 e).1, f check_8717252db81a_33.subject) :=
  ⟨recorded_iff check_8717252db81a_33 e, outcome_independent check_8717252db81a_33 e f⟩
example : tests check_8717252db81a_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十四条（节选）　本省保障民营经济组织依法参与国家标准、行业标准、地方标准、团体标准制定和复审工作，强化标准制定的信息公开和社会监督。
工作措施与目标分列核对
-/
def check_8717252db81a_34 : Rule :=
  ⟨"本省", ["保障"], "民营经济组织依法参与国家标准、行业标准、地方标准、团体标准制定和复审工作，强化标准制定的信息公开和社会监督"⟩
theorem rule_8717252db81a_34 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_34 e).1 = .recorded ↔
      check_8717252db81a_34.verbs ≠ [] ∧ e.scope check_8717252db81a_34.context = .yes ∧
      e.sameSubject check_8717252db81a_34.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_34.verbs, e.measure v check_8717252db81a_34.subject = .yes) ∧
    review check_8717252db81a_34 {e with outcome := f} = ((review check_8717252db81a_34 e).1, f check_8717252db81a_34.subject) :=
  ⟨recorded_iff check_8717252db81a_34 e, outcome_independent check_8717252db81a_34 e f⟩
example : tests check_8717252db81a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第十五条（节选）　县级以上人民政府及其交通运输等有关部门推动进港铁路、进港公路建设，发展公路、铁路等与水路多式联运，鼓励大宗货物及中长距离货物运输向水运有序转移。
工作措施与目标分列核对
-/
def check_0b4121f8d584_15 : Rule :=
  ⟨"县级以上人民政府及其交通运输等有关部门", ["推动"], "进港铁路、进港公路建设，发展公路、铁路等与水路多式联运，鼓励大宗货物及中长距离货物运输向水运有序转移"⟩
theorem rule_0b4121f8d584_15 (e : Evidence) (f : String → Fact) :
    ((review check_0b4121f8d584_15 e).1 = .recorded ↔
      check_0b4121f8d584_15.verbs ≠ [] ∧ e.scope check_0b4121f8d584_15.context = .yes ∧
      e.sameSubject check_0b4121f8d584_15.subject = .yes ∧
      ∀ v ∈ check_0b4121f8d584_15.verbs, e.measure v check_0b4121f8d584_15.subject = .yes) ∧
    review check_0b4121f8d584_15 {e with outcome := f} = ((review check_0b4121f8d584_15 e).1, f check_0b4121f8d584_15.subject) :=
  ⟨recorded_iff check_0b4121f8d584_15 e, outcome_independent check_0b4121f8d584_15 e f⟩
example : tests check_0b4121f8d584_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第二十九条（节选）　鼓励和规范城镇地下空间开发利用。
两项措施逐项核对
-/
def check_7dcdcdea39ef_29 : Rule :=
  ⟨"", ["鼓励", "规范"], "城镇地下空间开发利用"⟩
theorem rule_7dcdcdea39ef_29 (e : Evidence) (f : String → Fact) :
    ((review check_7dcdcdea39ef_29 e).1 = .recorded ↔
      check_7dcdcdea39ef_29.verbs ≠ [] ∧ e.scope check_7dcdcdea39ef_29.context = .yes ∧
      e.sameSubject check_7dcdcdea39ef_29.subject = .yes ∧
      ∀ v ∈ check_7dcdcdea39ef_29.verbs, e.measure v check_7dcdcdea39ef_29.subject = .yes) ∧
    review check_7dcdcdea39ef_29 {e with outcome := f} = ((review check_7dcdcdea39ef_29 e).1, f check_7dcdcdea39ef_29.subject) :=
  ⟨recorded_iff check_7dcdcdea39ef_29 e, outcome_independent check_7dcdcdea39ef_29 e f⟩
example : tests check_7dcdcdea39ef_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十六条（节选）　县级以上人民政府支持发展新型研究开发机构等新型创新主体，完善投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的发展模式，引导新型创新主体聚焦科学研究、技术创新和研发服务。
工作措施与目标分列核对
-/
def check_48c96caf5639_26 : Rule :=
  ⟨"县级以上人民政府", ["支持"], "发展新型研究开发机构等新型创新主体，完善投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的发展模式，引导新型创新主体聚焦科学研究、技术创新和研发服务"⟩
theorem rule_48c96caf5639_26 (e : Evidence) (f : String → Fact) :
    ((review check_48c96caf5639_26 e).1 = .recorded ↔
      check_48c96caf5639_26.verbs ≠ [] ∧ e.scope check_48c96caf5639_26.context = .yes ∧
      e.sameSubject check_48c96caf5639_26.subject = .yes ∧
      ∀ v ∈ check_48c96caf5639_26.verbs, e.measure v check_48c96caf5639_26.subject = .yes) ∧
    review check_48c96caf5639_26 {e with outcome := f} = ((review check_48c96caf5639_26 e).1, f check_48c96caf5639_26.subject) :=
  ⟨recorded_iff check_48c96caf5639_26 e, outcome_independent check_48c96caf5639_26 e f⟩
example : tests check_48c96caf5639_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第三十二条（节选）　省人民政府完善科学技术资源规划布局，统筹各地科技创新发展，引导创新资源和创新主体合理分布，培育发展新动能，促进区域创新协调发展。
工作措施与目标分列核对
-/
def check_48c96caf5639_32 : Rule :=
  ⟨"省人民政府", ["完善"], "科学技术资源规划布局，统筹各地科技创新发展，引导创新资源和创新主体合理分布，培育发展新动能，促进区域创新协调发展"⟩
theorem rule_48c96caf5639_32 (e : Evidence) (f : String → Fact) :
    ((review check_48c96caf5639_32 e).1 = .recorded ↔
      check_48c96caf5639_32.verbs ≠ [] ∧ e.scope check_48c96caf5639_32.context = .yes ∧
      e.sameSubject check_48c96caf5639_32.subject = .yes ∧
      ∀ v ∈ check_48c96caf5639_32.verbs, e.measure v check_48c96caf5639_32.subject = .yes) ∧
    review check_48c96caf5639_32 {e with outcome := f} = ((review check_48c96caf5639_32 e).1, f check_48c96caf5639_32.subject) :=
  ⟨recorded_iff check_48c96caf5639_32 e, outcome_independent check_48c96caf5639_32 e f⟩
example : tests check_48c96caf5639_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第四十四条（节选）　鼓励科学技术人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好环境。
工作措施与目标分列核对
-/
def check_48c96caf5639_44 : Rule :=
  ⟨"", ["鼓励"], "科学技术人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好环境"⟩
theorem rule_48c96caf5639_44 (e : Evidence) (f : String → Fact) :
    ((review check_48c96caf5639_44 e).1 = .recorded ↔
      check_48c96caf5639_44.verbs ≠ [] ∧ e.scope check_48c96caf5639_44.context = .yes ∧
      e.sameSubject check_48c96caf5639_44.subject = .yes ∧
      ∀ v ∈ check_48c96caf5639_44.verbs, e.measure v check_48c96caf5639_44.subject = .yes) ∧
    review check_48c96caf5639_44 {e with outcome := f} = ((review check_48c96caf5639_44 e).1, f check_48c96caf5639_44.subject) :=
  ⟨recorded_iff check_48c96caf5639_44 e, outcome_independent check_48c96caf5639_44 e f⟩
example : tests check_48c96caf5639_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第十七条（节选）　县级人民政府建立健全社区老年教育网络，充分利用社区教育机构、职业教育中心等公益性教育平台，开展老年教育活动。
工作措施与目标分列核对
-/
def check_ea27cbe79a97_17 : Rule :=
  ⟨"县级人民政府", ["建立"], "健全社区老年教育网络，充分利用社区教育机构、职业教育中心等公益性教育平台，开展老年教育活动"⟩
theorem rule_ea27cbe79a97_17 (e : Evidence) (f : String → Fact) :
    ((review check_ea27cbe79a97_17 e).1 = .recorded ↔
      check_ea27cbe79a97_17.verbs ≠ [] ∧ e.scope check_ea27cbe79a97_17.context = .yes ∧
      e.sameSubject check_ea27cbe79a97_17.subject = .yes ∧
      ∀ v ∈ check_ea27cbe79a97_17.verbs, e.measure v check_ea27cbe79a97_17.subject = .yes) ∧
    review check_ea27cbe79a97_17 {e with outcome := f} = ((review check_ea27cbe79a97_17 e).1, f check_ea27cbe79a97_17.subject) :=
  ⟨recorded_iff check_ea27cbe79a97_17 e, outcome_independent check_ea27cbe79a97_17 e f⟩
example : tests check_ea27cbe79a97_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第五十七条（节选）　农业农村、林业等部门落实扶持政策，指导灾区农作物改种补种、生态恢复，协助农业经营主体做好保险理赔等工作，及时为农业经营主体提供技术指导、培训和服务。
工作措施与目标分列核对
-/
def check_46c6e8b741f1_57 : Rule :=
  ⟨"农业农村、林业等部门", ["落实"], "扶持政策，指导灾区农作物改种补种、生态恢复，协助农业经营主体做好保险理赔等工作，及时为农业经营主体提供技术指导、培训和服务"⟩
theorem rule_46c6e8b741f1_57 (e : Evidence) (f : String → Fact) :
    ((review check_46c6e8b741f1_57 e).1 = .recorded ↔
      check_46c6e8b741f1_57.verbs ≠ [] ∧ e.scope check_46c6e8b741f1_57.context = .yes ∧
      e.sameSubject check_46c6e8b741f1_57.subject = .yes ∧
      ∀ v ∈ check_46c6e8b741f1_57.verbs, e.measure v check_46c6e8b741f1_57.subject = .yes) ∧
    review check_46c6e8b741f1_57 {e with outcome := f} = ((review check_46c6e8b741f1_57 e).1, f check_46c6e8b741f1_57.subject) :=
  ⟨recorded_iff check_46c6e8b741f1_57 e, outcome_independent check_46c6e8b741f1_57 e f⟩
example : tests check_46c6e8b741f1_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第三十二条（节选）　鼓励金融机构推出符合节约用水项目需求的金融产品和服务，对符合贷款条件的节水项目，优先给予支持。
工作措施与目标分列核对
-/
def check_ee156d4894e9_32 : Rule :=
  ⟨"", ["鼓励"], "金融机构推出符合节约用水项目需求的金融产品和服务，对符合贷款条件的节水项目，优先给予支持"⟩
theorem rule_ee156d4894e9_32 (e : Evidence) (f : String → Fact) :
    ((review check_ee156d4894e9_32 e).1 = .recorded ↔
      check_ee156d4894e9_32.verbs ≠ [] ∧ e.scope check_ee156d4894e9_32.context = .yes ∧
      e.sameSubject check_ee156d4894e9_32.subject = .yes ∧
      ∀ v ∈ check_ee156d4894e9_32.verbs, e.measure v check_ee156d4894e9_32.subject = .yes) ∧
    review check_ee156d4894e9_32 {e with outcome := f} = ((review check_ee156d4894e9_32 e).1, f check_ee156d4894e9_32.subject) :=
  ⟨recorded_iff check_ee156d4894e9_32 e, outcome_independent check_ee156d4894e9_32 e f⟩
example : tests check_ee156d4894e9_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三十条（节选）　鼓励使用茶叶公用品牌，支持做大做强知名子品牌和企业产品品牌。
工作措施与目标分列核对
-/
def check_4d625032bfb3_30 : Rule :=
  ⟨"", ["鼓励"], "使用茶叶公用品牌，支持做大做强知名子品牌和企业产品品牌"⟩
theorem rule_4d625032bfb3_30 (e : Evidence) (f : String → Fact) :
    ((review check_4d625032bfb3_30 e).1 = .recorded ↔
      check_4d625032bfb3_30.verbs ≠ [] ∧ e.scope check_4d625032bfb3_30.context = .yes ∧
      e.sameSubject check_4d625032bfb3_30.subject = .yes ∧
      ∀ v ∈ check_4d625032bfb3_30.verbs, e.measure v check_4d625032bfb3_30.subject = .yes) ∧
    review check_4d625032bfb3_30 {e with outcome := f} = ((review check_4d625032bfb3_30 e).1, f check_4d625032bfb3_30.subject) :=
  ⟨recorded_iff check_4d625032bfb3_30 e, outcome_independent check_4d625032bfb3_30 e f⟩
example : tests check_4d625032bfb3_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第七条（节选）　鼓励白酒行业协会参与酱香型白酒生产环境保护，制定行业行为规范，引导会员自律，维护会员权益，服务酱香型白酒产业健康发展。
工作措施与目标分列核对
-/
def check_8d2333d41077_7 : Rule :=
  ⟨"", ["鼓励"], "白酒行业协会参与酱香型白酒生产环境保护，制定行业行为规范，引导会员自律，维护会员权益，服务酱香型白酒产业健康发展"⟩
theorem rule_8d2333d41077_7 (e : Evidence) (f : String → Fact) :
    ((review check_8d2333d41077_7 e).1 = .recorded ↔
      check_8d2333d41077_7.verbs ≠ [] ∧ e.scope check_8d2333d41077_7.context = .yes ∧
      e.sameSubject check_8d2333d41077_7.subject = .yes ∧
      ∀ v ∈ check_8d2333d41077_7.verbs, e.measure v check_8d2333d41077_7.subject = .yes) ∧
    review check_8d2333d41077_7 {e with outcome := f} = ((review check_8d2333d41077_7 e).1, f check_8d2333d41077_7.subject) :=
  ⟨recorded_iff check_8d2333d41077_7 e, outcome_independent check_8d2333d41077_7 e f⟩
example : tests check_8d2333d41077_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第二十六条（节选）　鼓励金融机构为赤水河流域酱香型白酒生产环境保护以及原料辅料种植、基酒储存等提供金融支持。
工作措施与目标分列核对
-/
def check_8d2333d41077_26 : Rule :=
  ⟨"", ["鼓励"], "金融机构为赤水河流域酱香型白酒生产环境保护以及原料辅料种植、基酒储存等提供金融支持"⟩
theorem rule_8d2333d41077_26 (e : Evidence) (f : String → Fact) :
    ((review check_8d2333d41077_26 e).1 = .recorded ↔
      check_8d2333d41077_26.verbs ≠ [] ∧ e.scope check_8d2333d41077_26.context = .yes ∧
      e.sameSubject check_8d2333d41077_26.subject = .yes ∧
      ∀ v ∈ check_8d2333d41077_26.verbs, e.measure v check_8d2333d41077_26.subject = .yes) ∧
    review check_8d2333d41077_26 {e with outcome := f} = ((review check_8d2333d41077_26 e).1, f check_8d2333d41077_26.subject) :=
  ⟨recorded_iff check_8d2333d41077_26 e, outcome_independent check_8d2333d41077_26 e f⟩
example : tests check_8d2333d41077_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第四条（节选）　鼓励道路运输科技进步，促进节能减排工作，推进道路运输信息化，引导道路运输企业实行规模化、集约化经营。
工作措施与目标分列核对
-/
def check_af7c70afe5e8_4 : Rule :=
  ⟨"", ["鼓励"], "道路运输科技进步，促进节能减排工作，推进道路运输信息化，引导道路运输企业实行规模化、集约化经营"⟩
theorem rule_af7c70afe5e8_4 (e : Evidence) (f : String → Fact) :
    ((review check_af7c70afe5e8_4 e).1 = .recorded ↔
      check_af7c70afe5e8_4.verbs ≠ [] ∧ e.scope check_af7c70afe5e8_4.context = .yes ∧
      e.sameSubject check_af7c70afe5e8_4.subject = .yes ∧
      ∀ v ∈ check_af7c70afe5e8_4.verbs, e.measure v check_af7c70afe5e8_4.subject = .yes) ∧
    review check_af7c70afe5e8_4 {e with outcome := f} = ((review check_af7c70afe5e8_4 e).1, f check_af7c70afe5e8_4.subject) :=
  ⟨recorded_iff check_af7c70afe5e8_4 e, outcome_independent check_af7c70afe5e8_4 e f⟩
example : tests check_af7c70afe5e8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十二条（节选）　鼓励和引导从事高新技术产业发展活动的企业开拓国际市场，生产符合国际标准的高新技术产品，参与各种不同类型的国际经济技术区域建设和贸易活动，根据需要设立境外机构，推进高新技术产业的国际化。
两项措施逐项核对
-/
def check_bb0aaecca007_12 : Rule :=
  ⟨"", ["鼓励", "引导"], "从事高新技术产业发展活动的企业开拓国际市场，生产符合国际标准的高新技术产品，参与各种不同类型的国际经济技术区域建设和贸易活动，根据需要设立境外机构，推进高新技术产业的国际化"⟩
theorem rule_bb0aaecca007_12 (e : Evidence) (f : String → Fact) :
    ((review check_bb0aaecca007_12 e).1 = .recorded ↔
      check_bb0aaecca007_12.verbs ≠ [] ∧ e.scope check_bb0aaecca007_12.context = .yes ∧
      e.sameSubject check_bb0aaecca007_12.subject = .yes ∧
      ∀ v ∈ check_bb0aaecca007_12.verbs, e.measure v check_bb0aaecca007_12.subject = .yes) ∧
    review check_bb0aaecca007_12 {e with outcome := f} = ((review check_bb0aaecca007_12 e).1, f check_bb0aaecca007_12.subject) :=
  ⟨recorded_iff check_bb0aaecca007_12 e, outcome_independent check_bb0aaecca007_12 e f⟩
example : tests check_bb0aaecca007_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
