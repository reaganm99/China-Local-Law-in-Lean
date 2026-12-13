import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第三十条（节选）　鼓励县级以上人民政府出台保费补贴政策，引导保险机构推出生产经营类意外险，弥补市场主体因不可抗力导致的损失。
工作措施与目标分列核对
-/
def check_abfeea60a4d5_30 : Rule :=
  ⟨"", ["鼓励"], "县级以上人民政府出台保费补贴政策，引导保险机构推出生产经营类意外险，弥补市场主体因不可抗力导致的损失"⟩
theorem rule_abfeea60a4d5_30 (e : Evidence) (f : String → Fact) :
    ((review check_abfeea60a4d5_30 e).1 = .recorded ↔
      check_abfeea60a4d5_30.verbs ≠ [] ∧ e.scope check_abfeea60a4d5_30.context = .yes ∧
      e.sameSubject check_abfeea60a4d5_30.subject = .yes ∧
      ∀ v ∈ check_abfeea60a4d5_30.verbs, e.measure v check_abfeea60a4d5_30.subject = .yes) ∧
    review check_abfeea60a4d5_30 {e with outcome := f} = ((review check_abfeea60a4d5_30 e).1, f check_abfeea60a4d5_30.subject) :=
  ⟨recorded_iff check_abfeea60a4d5_30 e, outcome_independent check_abfeea60a4d5_30 e f⟩
example : tests check_abfeea60a4d5_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第二十一条（节选）　鼓励金融机构加大对先进制造业资源配置，增加先进制造业贷款投放，创新金融产品和服务，加大对先进制造业的融资支持力度。
工作措施与目标分列核对
-/
def check_826a7469f3cf_21 : Rule :=
  ⟨"", ["鼓励"], "金融机构加大对先进制造业资源配置，增加先进制造业贷款投放，创新金融产品和服务，加大对先进制造业的融资支持力度"⟩
theorem rule_826a7469f3cf_21 (e : Evidence) (f : String → Fact) :
    ((review check_826a7469f3cf_21 e).1 = .recorded ↔
      check_826a7469f3cf_21.verbs ≠ [] ∧ e.scope check_826a7469f3cf_21.context = .yes ∧
      e.sameSubject check_826a7469f3cf_21.subject = .yes ∧
      ∀ v ∈ check_826a7469f3cf_21.verbs, e.measure v check_826a7469f3cf_21.subject = .yes) ∧
    review check_826a7469f3cf_21 {e with outcome := f} = ((review check_826a7469f3cf_21 e).1, f check_826a7469f3cf_21.subject) :=
  ⟨recorded_iff check_826a7469f3cf_21 e, outcome_independent check_826a7469f3cf_21 e f⟩
example : tests check_826a7469f3cf_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十一条（节选）　鼓励和扶持个体工商户、私营企业开发、培育、发展名牌产品，按规定程序参加名牌产品、著名商标、驰名商标的认定。
两项措施逐项核对
-/
def check_68b5880eb965_11 : Rule :=
  ⟨"", ["鼓励", "扶持"], "个体工商户、私营企业开发、培育、发展名牌产品，按规定程序参加名牌产品、著名商标、驰名商标的认定"⟩
theorem rule_68b5880eb965_11 (e : Evidence) (f : String → Fact) :
    ((review check_68b5880eb965_11 e).1 = .recorded ↔
      check_68b5880eb965_11.verbs ≠ [] ∧ e.scope check_68b5880eb965_11.context = .yes ∧
      e.sameSubject check_68b5880eb965_11.subject = .yes ∧
      ∀ v ∈ check_68b5880eb965_11.verbs, e.measure v check_68b5880eb965_11.subject = .yes) ∧
    review check_68b5880eb965_11 {e with outcome := f} = ((review check_68b5880eb965_11 e).1, f check_68b5880eb965_11.subject) :=
  ⟨recorded_iff check_68b5880eb965_11 e, outcome_independent check_68b5880eb965_11 e f⟩
example : tests check_68b5880eb965_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四条（节选）　国家依法保护集体土地所有者的合法权益，保护承包方的土地承包经营权，保持农村土地承包关系稳定并长久不变。
工作措施与目标分列核对
-/
def check_e091b4510f99_4 : Rule :=
  ⟨"国家", ["依法保护"], "集体土地所有者的合法权益，保护承包方的土地承包经营权，保持农村土地承包关系稳定并长久不变"⟩
theorem rule_e091b4510f99_4 (e : Evidence) (f : String → Fact) :
    ((review check_e091b4510f99_4 e).1 = .recorded ↔
      check_e091b4510f99_4.verbs ≠ [] ∧ e.scope check_e091b4510f99_4.context = .yes ∧
      e.sameSubject check_e091b4510f99_4.subject = .yes ∧
      ∀ v ∈ check_e091b4510f99_4.verbs, e.measure v check_e091b4510f99_4.subject = .yes) ∧
    review check_e091b4510f99_4 {e with outcome := f} = ((review check_e091b4510f99_4 e).1, f check_e091b4510f99_4.subject) :=
  ⟨recorded_iff check_e091b4510f99_4 e, outcome_independent check_e091b4510f99_4 e f⟩
example : tests check_e091b4510f99_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十六条（节选）　支持注册地或者主要经营资产在本省的台湾同胞投资企业依法在多层次资本市场上市、挂牌融资，享受本省上市企业相关支持政策。
工作措施与目标分列核对
-/
def check_287fae14f6aa_16 : Rule :=
  ⟨"", ["支持"], "注册地或者主要经营资产在本省的台湾同胞投资企业依法在多层次资本市场上市、挂牌融资，享受本省上市企业相关支持政策"⟩
theorem rule_287fae14f6aa_16 (e : Evidence) (f : String → Fact) :
    ((review check_287fae14f6aa_16 e).1 = .recorded ↔
      check_287fae14f6aa_16.verbs ≠ [] ∧ e.scope check_287fae14f6aa_16.context = .yes ∧
      e.sameSubject check_287fae14f6aa_16.subject = .yes ∧
      ∀ v ∈ check_287fae14f6aa_16.verbs, e.measure v check_287fae14f6aa_16.subject = .yes) ∧
    review check_287fae14f6aa_16 {e with outcome := f} = ((review check_287fae14f6aa_16 e).1, f check_287fae14f6aa_16.subject) :=
  ⟨recorded_iff check_287fae14f6aa_16 e, outcome_independent check_287fae14f6aa_16 e f⟩
example : tests check_287fae14f6aa_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第五十条（节选）　引导开发老年宜居住宅和代际亲情住宅，鼓励家庭成员与老年人共同生活或者就近居住。
工作措施与目标分列核对
-/
def check_a0a3e8b3a550_50 : Rule :=
  ⟨"", ["引导"], "开发老年宜居住宅和代际亲情住宅，鼓励家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_a0a3e8b3a550_50 (e : Evidence) (f : String → Fact) :
    ((review check_a0a3e8b3a550_50 e).1 = .recorded ↔
      check_a0a3e8b3a550_50.verbs ≠ [] ∧ e.scope check_a0a3e8b3a550_50.context = .yes ∧
      e.sameSubject check_a0a3e8b3a550_50.subject = .yes ∧
      ∀ v ∈ check_a0a3e8b3a550_50.verbs, e.measure v check_a0a3e8b3a550_50.subject = .yes) ∧
    review check_a0a3e8b3a550_50 {e with outcome := f} = ((review check_a0a3e8b3a550_50 e).1, f check_a0a3e8b3a550_50.subject) :=
  ⟨recorded_iff check_a0a3e8b3a550_50 e, outcome_independent check_a0a3e8b3a550_50 e f⟩
example : tests check_a0a3e8b3a550_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十二条（节选）　鼓励依法设立公益性家庭教育基金，鼓励单位和个人向家庭教育基金捐赠，支持家庭教育事业发展。
工作措施与目标分列核对
-/
def check_54b4d3be4eb1_42 : Rule :=
  ⟨"", ["鼓励"], "依法设立公益性家庭教育基金，鼓励单位和个人向家庭教育基金捐赠，支持家庭教育事业发展"⟩
theorem rule_54b4d3be4eb1_42 (e : Evidence) (f : String → Fact) :
    ((review check_54b4d3be4eb1_42 e).1 = .recorded ↔
      check_54b4d3be4eb1_42.verbs ≠ [] ∧ e.scope check_54b4d3be4eb1_42.context = .yes ∧
      e.sameSubject check_54b4d3be4eb1_42.subject = .yes ∧
      ∀ v ∈ check_54b4d3be4eb1_42.verbs, e.measure v check_54b4d3be4eb1_42.subject = .yes) ∧
    review check_54b4d3be4eb1_42 {e with outcome := f} = ((review check_54b4d3be4eb1_42 e).1, f check_54b4d3be4eb1_42.subject) :=
  ⟨recorded_iff check_54b4d3be4eb1_42 e, outcome_independent check_54b4d3be4eb1_42 e f⟩
example : tests check_54b4d3be4eb1_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第二十三条（节选）　县级以上人民政府培育和完善统一开放、竞争有序的人力资源市场，加强对人力资源市场秩序的管理，规范公共就业服务、职业中介、用人单位招用人员等行为，促进劳动者通过市场实现就业。
两项措施逐项核对
-/
def check_57e3d3b5b0ff_23 : Rule :=
  ⟨"县级以上人民政府", ["培育", "完善"], "统一开放、竞争有序的人力资源市场，加强对人力资源市场秩序的管理，规范公共就业服务、职业中介、用人单位招用人员等行为，促进劳动者通过市场实现就业"⟩
theorem rule_57e3d3b5b0ff_23 (e : Evidence) (f : String → Fact) :
    ((review check_57e3d3b5b0ff_23 e).1 = .recorded ↔
      check_57e3d3b5b0ff_23.verbs ≠ [] ∧ e.scope check_57e3d3b5b0ff_23.context = .yes ∧
      e.sameSubject check_57e3d3b5b0ff_23.subject = .yes ∧
      ∀ v ∈ check_57e3d3b5b0ff_23.verbs, e.measure v check_57e3d3b5b0ff_23.subject = .yes) ∧
    review check_57e3d3b5b0ff_23 {e with outcome := f} = ((review check_57e3d3b5b0ff_23 e).1, f check_57e3d3b5b0ff_23.subject) :=
  ⟨recorded_iff check_57e3d3b5b0ff_23 e, outcome_independent check_57e3d3b5b0ff_23 e f⟩
example : tests check_57e3d3b5b0ff_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第二十七条（节选）　县级以上人民政府及人力资源和社会保障、市场监督管理等部门加强对职业中介机构的管理，鼓励其提高服务质量，发挥其在促进就业中的作用。
工作措施与目标分列核对
-/
def check_57e3d3b5b0ff_27 : Rule :=
  ⟨"县级以上人民政府及人力资源和社会保障、市场监督管理等部门", ["加强"], "对职业中介机构的管理，鼓励其提高服务质量，发挥其在促进就业中的作用"⟩
theorem rule_57e3d3b5b0ff_27 (e : Evidence) (f : String → Fact) :
    ((review check_57e3d3b5b0ff_27 e).1 = .recorded ↔
      check_57e3d3b5b0ff_27.verbs ≠ [] ∧ e.scope check_57e3d3b5b0ff_27.context = .yes ∧
      e.sameSubject check_57e3d3b5b0ff_27.subject = .yes ∧
      ∀ v ∈ check_57e3d3b5b0ff_27.verbs, e.measure v check_57e3d3b5b0ff_27.subject = .yes) ∧
    review check_57e3d3b5b0ff_27 {e with outcome := f} = ((review check_57e3d3b5b0ff_27 e).1, f check_57e3d3b5b0ff_27.subject) :=
  ⟨recorded_iff check_57e3d3b5b0ff_27 e, outcome_independent check_57e3d3b5b0ff_27 e f⟩
example : tests check_57e3d3b5b0ff_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第七条（节选）　鼓励将志愿服务精神纳入居民公约、村规民约、行业规范、学生守则等，倡导企业将志愿服务精神融入企业文化建设。
工作措施与目标分列核对
-/
def check_d543a621503f_7 : Rule :=
  ⟨"", ["鼓励"], "将志愿服务精神纳入居民公约、村规民约、行业规范、学生守则等，倡导企业将志愿服务精神融入企业文化建设"⟩
theorem rule_d543a621503f_7 (e : Evidence) (f : String → Fact) :
    ((review check_d543a621503f_7 e).1 = .recorded ↔
      check_d543a621503f_7.verbs ≠ [] ∧ e.scope check_d543a621503f_7.context = .yes ∧
      e.sameSubject check_d543a621503f_7.subject = .yes ∧
      ∀ v ∈ check_d543a621503f_7.verbs, e.measure v check_d543a621503f_7.subject = .yes) ∧
    review check_d543a621503f_7 {e with outcome := f} = ((review check_d543a621503f_7 e).1, f check_d543a621503f_7.subject) :=
  ⟨recorded_iff check_d543a621503f_7 e, outcome_independent check_d543a621503f_7 e f⟩
example : tests check_d543a621503f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第二条（节选）　本省采取措施推进无障碍环境建设，为残疾人、老年人等有无障碍需求的社会成员自主安全地通行道路、出入建筑物以及使用其附属设施、搭乘公共交通运输工具，获取、使用和交流信息，获得社会服务等提供便利。
工作措施与目标分列核对
-/
def check_5a223fca4f85_2 : Rule :=
  ⟨"本省", ["采取"], "措施推进无障碍环境建设，为残疾人、老年人等有无障碍需求的社会成员自主安全地通行道路、出入建筑物以及使用其附属设施、搭乘公共交通运输工具，获取、使用和交流信息，获得社会服务等提供便利"⟩
theorem rule_5a223fca4f85_2 (e : Evidence) (f : String → Fact) :
    ((review check_5a223fca4f85_2 e).1 = .recorded ↔
      check_5a223fca4f85_2.verbs ≠ [] ∧ e.scope check_5a223fca4f85_2.context = .yes ∧
      e.sameSubject check_5a223fca4f85_2.subject = .yes ∧
      ∀ v ∈ check_5a223fca4f85_2.verbs, e.measure v check_5a223fca4f85_2.subject = .yes) ∧
    review check_5a223fca4f85_2 {e with outcome := f} = ((review check_5a223fca4f85_2 e).1, f check_5a223fca4f85_2.subject) :=
  ⟨recorded_iff check_5a223fca4f85_2 e, outcome_independent check_5a223fca4f85_2 e f⟩
example : tests check_5a223fca4f85_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第三十七条（节选）　支持开展环武夷山国家公园保护发展带建设，通过实施生态环境保护、历史文化遗产保护、基础设施提升、文旅融合发展、乡村振兴示范建设，加强政策扶持和资金支持，推动武夷山国家公园与周边社区融合发展。
工作措施与目标分列核对
-/
def check_48e7f3ed55fa_37 : Rule :=
  ⟨"", ["支持"], "开展环武夷山国家公园保护发展带建设，通过实施生态环境保护、历史文化遗产保护、基础设施提升、文旅融合发展、乡村振兴示范建设，加强政策扶持和资金支持，推动武夷山国家公园与周边社区融合发展"⟩
theorem rule_48e7f3ed55fa_37 (e : Evidence) (f : String → Fact) :
    ((review check_48e7f3ed55fa_37 e).1 = .recorded ↔
      check_48e7f3ed55fa_37.verbs ≠ [] ∧ e.scope check_48e7f3ed55fa_37.context = .yes ∧
      e.sameSubject check_48e7f3ed55fa_37.subject = .yes ∧
      ∀ v ∈ check_48e7f3ed55fa_37.verbs, e.measure v check_48e7f3ed55fa_37.subject = .yes) ∧
    review check_48e7f3ed55fa_37 {e with outcome := f} = ((review check_48e7f3ed55fa_37 e).1, f check_48e7f3ed55fa_37.subject) :=
  ⟨recorded_iff check_48e7f3ed55fa_37 e, outcome_independent check_48e7f3ed55fa_37 e f⟩
example : tests check_48e7f3ed55fa_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十七条（节选）　鼓励金融机构运用信贷手段，支持民办教育事业的发展。
工作措施与目标分列核对
-/
def check_f367c1328ca0_37 : Rule :=
  ⟨"", ["鼓励"], "金融机构运用信贷手段，支持民办教育事业的发展"⟩
theorem rule_f367c1328ca0_37 (e : Evidence) (f : String → Fact) :
    ((review check_f367c1328ca0_37 e).1 = .recorded ↔
      check_f367c1328ca0_37.verbs ≠ [] ∧ e.scope check_f367c1328ca0_37.context = .yes ∧
      e.sameSubject check_f367c1328ca0_37.subject = .yes ∧
      ∀ v ∈ check_f367c1328ca0_37.verbs, e.measure v check_f367c1328ca0_37.subject = .yes) ∧
    review check_f367c1328ca0_37 {e with outcome := f} = ((review check_f367c1328ca0_37 e).1, f check_f367c1328ca0_37.subject) :=
  ⟨recorded_iff check_f367c1328ca0_37 e, outcome_independent check_f367c1328ca0_37 e f⟩
example : tests check_f367c1328ca0_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第十条（节选）　鼓励社会力量参与爱国卫生活动，支持志愿服务组织和志愿者参与爱国卫生活动。
工作措施与目标分列核对
-/
def check_980be898e706_10 : Rule :=
  ⟨"", ["鼓励"], "社会力量参与爱国卫生活动，支持志愿服务组织和志愿者参与爱国卫生活动"⟩
theorem rule_980be898e706_10 (e : Evidence) (f : String → Fact) :
    ((review check_980be898e706_10 e).1 = .recorded ↔
      check_980be898e706_10.verbs ≠ [] ∧ e.scope check_980be898e706_10.context = .yes ∧
      e.sameSubject check_980be898e706_10.subject = .yes ∧
      ∀ v ∈ check_980be898e706_10.verbs, e.measure v check_980be898e706_10.subject = .yes) ∧
    review check_980be898e706_10 {e with outcome := f} = ((review check_980be898e706_10 e).1, f check_980be898e706_10.subject) :=
  ⟨recorded_iff check_980be898e706_10 e, outcome_independent check_980be898e706_10 e f⟩
example : tests check_980be898e706_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第十九条（节选）　鼓励矿产资源开采企业利用不能进行再次利用的尾矿、煤矸石等回填复垦塌陷区。
工作措施与目标分列核对
-/
def check_2df9c29578e6_19 : Rule :=
  ⟨"", ["鼓励"], "矿产资源开采企业利用不能进行再次利用的尾矿、煤矸石等回填复垦塌陷区"⟩
theorem rule_2df9c29578e6_19 (e : Evidence) (f : String → Fact) :
    ((review check_2df9c29578e6_19 e).1 = .recorded ↔
      check_2df9c29578e6_19.verbs ≠ [] ∧ e.scope check_2df9c29578e6_19.context = .yes ∧
      e.sameSubject check_2df9c29578e6_19.subject = .yes ∧
      ∀ v ∈ check_2df9c29578e6_19.verbs, e.measure v check_2df9c29578e6_19.subject = .yes) ∧
    review check_2df9c29578e6_19 {e with outcome := f} = ((review check_2df9c29578e6_19 e).1, f check_2df9c29578e6_19.subject) :=
  ⟨recorded_iff check_2df9c29578e6_19 e, outcome_independent check_2df9c29578e6_19 e f⟩
example : tests check_2df9c29578e6_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第五十条（节选）　鼓励汽车租赁经营者实行连锁经营，利用互联网等信息技术开展分时租赁服务，建立完善服务管理机制，加强对租赁车辆有序停放、安全行车的管理。
工作措施与目标分列核对
-/
def check_27675f8628bd_50 : Rule :=
  ⟨"", ["鼓励"], "汽车租赁经营者实行连锁经营，利用互联网等信息技术开展分时租赁服务，建立完善服务管理机制，加强对租赁车辆有序停放、安全行车的管理"⟩
theorem rule_27675f8628bd_50 (e : Evidence) (f : String → Fact) :
    ((review check_27675f8628bd_50 e).1 = .recorded ↔
      check_27675f8628bd_50.verbs ≠ [] ∧ e.scope check_27675f8628bd_50.context = .yes ∧
      e.sameSubject check_27675f8628bd_50.subject = .yes ∧
      ∀ v ∈ check_27675f8628bd_50.verbs, e.measure v check_27675f8628bd_50.subject = .yes) ∧
    review check_27675f8628bd_50 {e with outcome := f} = ((review check_27675f8628bd_50 e).1, f check_27675f8628bd_50.subject) :=
  ⟨recorded_iff check_27675f8628bd_50 e, outcome_independent check_27675f8628bd_50 e f⟩
example : tests check_27675f8628bd_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十七条（节选）　地震灾区县级以上人民政府依法保护典型的地震遗址、遗迹，作为防震减灾科学研究和宣传教育基地，并列入灾区的重建规划。
工作措施与目标分列核对
-/
def check_ee0c0e3e8790_47 : Rule :=
  ⟨"地震灾区县级以上人民政府", ["依法保护"], "典型的地震遗址、遗迹，作为防震减灾科学研究和宣传教育基地，并列入灾区的重建规划"⟩
theorem rule_ee0c0e3e8790_47 (e : Evidence) (f : String → Fact) :
    ((review check_ee0c0e3e8790_47 e).1 = .recorded ↔
      check_ee0c0e3e8790_47.verbs ≠ [] ∧ e.scope check_ee0c0e3e8790_47.context = .yes ∧
      e.sameSubject check_ee0c0e3e8790_47.subject = .yes ∧
      ∀ v ∈ check_ee0c0e3e8790_47.verbs, e.measure v check_ee0c0e3e8790_47.subject = .yes) ∧
    review check_ee0c0e3e8790_47 {e with outcome := f} = ((review check_ee0c0e3e8790_47 e).1, f check_ee0c0e3e8790_47.subject) :=
  ⟨recorded_iff check_ee0c0e3e8790_47 e, outcome_independent check_ee0c0e3e8790_47 e f⟩
example : tests check_ee0c0e3e8790_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二条（节选）　本省县级以上人民代表大会及其常务委员会开展预算审查监督工作，适用本条例。
工作措施与目标分列核对
-/
def check_3bed69c150c6_2 : Rule :=
  ⟨"本省县级以上人民代表大会及其常务委员会", ["开展"], "预算审查监督工作，适用本条例"⟩
theorem rule_3bed69c150c6_2 (e : Evidence) (f : String → Fact) :
    ((review check_3bed69c150c6_2 e).1 = .recorded ↔
      check_3bed69c150c6_2.verbs ≠ [] ∧ e.scope check_3bed69c150c6_2.context = .yes ∧
      e.sameSubject check_3bed69c150c6_2.subject = .yes ∧
      ∀ v ∈ check_3bed69c150c6_2.verbs, e.measure v check_3bed69c150c6_2.subject = .yes) ∧
    review check_3bed69c150c6_2 {e with outcome := f} = ((review check_3bed69c150c6_2 e).1, f check_3bed69c150c6_2.subject) :=
  ⟨recorded_iff check_3bed69c150c6_2 e, outcome_independent check_3bed69c150c6_2 e f⟩
example : tests check_3bed69c150c6_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
