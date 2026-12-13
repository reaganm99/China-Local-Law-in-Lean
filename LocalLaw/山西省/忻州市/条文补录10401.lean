import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十四条（节选）　鼓励绿色有机产品申报和地理标志农产品认证以及名牌产品、生态原产地保护产品、中国好粮油等的认定，鼓励企业开发优质、特色、高端产品，打造产品品牌和企业品牌。
工作措施与目标分列核对
-/
def check_b000d7eace51_14 : Rule :=
  ⟨"", ["鼓励"], "绿色有机产品申报和地理标志农产品认证以及名牌产品、生态原产地保护产品、中国好粮油等的认定，鼓励企业开发优质、特色、高端产品，打造产品品牌和企业品牌"⟩
theorem rule_b000d7eace51_14 (e : Evidence) (f : String → Fact) :
    ((review check_b000d7eace51_14 e).1 = .recorded ↔
      check_b000d7eace51_14.verbs ≠ [] ∧ e.scope check_b000d7eace51_14.context = .yes ∧
      e.sameSubject check_b000d7eace51_14.subject = .yes ∧
      ∀ v ∈ check_b000d7eace51_14.verbs, e.measure v check_b000d7eace51_14.subject = .yes) ∧
    review check_b000d7eace51_14 {e with outcome := f} = ((review check_b000d7eace51_14 e).1, f check_b000d7eace51_14.subject) :=
  ⟨recorded_iff check_b000d7eace51_14 e, outcome_independent check_b000d7eace51_14 e f⟩
example : tests check_b000d7eace51_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十五条（节选）　鼓励法兰企业集聚集约发展，支持创建新型工业化产业示范基地、特色产业集聚区。
工作措施与目标分列核对
-/
def check_30a8bf37de5d_15 : Rule :=
  ⟨"", ["鼓励"], "法兰企业集聚集约发展，支持创建新型工业化产业示范基地、特色产业集聚区"⟩
theorem rule_30a8bf37de5d_15 (e : Evidence) (f : String → Fact) :
    ((review check_30a8bf37de5d_15 e).1 = .recorded ↔
      check_30a8bf37de5d_15.verbs ≠ [] ∧ e.scope check_30a8bf37de5d_15.context = .yes ∧
      e.sameSubject check_30a8bf37de5d_15.subject = .yes ∧
      ∀ v ∈ check_30a8bf37de5d_15.verbs, e.measure v check_30a8bf37de5d_15.subject = .yes) ∧
    review check_30a8bf37de5d_15 {e with outcome := f} = ((review check_30a8bf37de5d_15 e).1, f check_30a8bf37de5d_15.subject) :=
  ⟨recorded_iff check_30a8bf37de5d_15 e, outcome_independent check_30a8bf37de5d_15 e f⟩
example : tests check_30a8bf37de5d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十一条（节选）　支持法兰企业建立健全产品质量管理制度，引导企业完善质量管理体系，强化质量设计和过程控制，提升关键环节、关键产品质量管控水平。
工作措施与目标分列核对
-/
def check_30a8bf37de5d_21 : Rule :=
  ⟨"", ["支持"], "法兰企业建立健全产品质量管理制度，引导企业完善质量管理体系，强化质量设计和过程控制，提升关键环节、关键产品质量管控水平"⟩
theorem rule_30a8bf37de5d_21 (e : Evidence) (f : String → Fact) :
    ((review check_30a8bf37de5d_21 e).1 = .recorded ↔
      check_30a8bf37de5d_21.verbs ≠ [] ∧ e.scope check_30a8bf37de5d_21.context = .yes ∧
      e.sameSubject check_30a8bf37de5d_21.subject = .yes ∧
      ∀ v ∈ check_30a8bf37de5d_21.verbs, e.measure v check_30a8bf37de5d_21.subject = .yes) ∧
    review check_30a8bf37de5d_21 {e with outcome := f} = ((review check_30a8bf37de5d_21 e).1, f check_30a8bf37de5d_21.subject) :=
  ⟨recorded_iff check_30a8bf37de5d_21 e, outcome_independent check_30a8bf37de5d_21 e f⟩
example : tests check_30a8bf37de5d_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十二条（节选）　支持法兰企业参与制定、修订国际标准和国家标准，鼓励法兰企业、行业协会、产业技术联盟等制定满足市场需要、适应技术发展方向的企业标准和团体标准。
工作措施与目标分列核对
-/
def check_30a8bf37de5d_22 : Rule :=
  ⟨"", ["支持"], "法兰企业参与制定、修订国际标准和国家标准，鼓励法兰企业、行业协会、产业技术联盟等制定满足市场需要、适应技术发展方向的企业标准和团体标准"⟩
theorem rule_30a8bf37de5d_22 (e : Evidence) (f : String → Fact) :
    ((review check_30a8bf37de5d_22 e).1 = .recorded ↔
      check_30a8bf37de5d_22.verbs ≠ [] ∧ e.scope check_30a8bf37de5d_22.context = .yes ∧
      e.sameSubject check_30a8bf37de5d_22.subject = .yes ∧
      ∀ v ∈ check_30a8bf37de5d_22.verbs, e.measure v check_30a8bf37de5d_22.subject = .yes) ∧
    review check_30a8bf37de5d_22 {e with outcome := f} = ((review check_30a8bf37de5d_22 e).1, f check_30a8bf37de5d_22.subject) :=
  ⟨recorded_iff check_30a8bf37de5d_22 e, outcome_independent check_30a8bf37de5d_22 e f⟩
example : tests check_30a8bf37de5d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十三条（节选）　鼓励金融机构开发适合食品小作坊、小经营店和小摊点的普惠金融产品，提供小额贷款、创业担保贷款政策支持。
工作措施与目标分列核对
-/
def check_c120e6d173dc_13 : Rule :=
  ⟨"", ["鼓励"], "金融机构开发适合食品小作坊、小经营店和小摊点的普惠金融产品，提供小额贷款、创业担保贷款政策支持"⟩
theorem rule_c120e6d173dc_13 (e : Evidence) (f : String → Fact) :
    ((review check_c120e6d173dc_13 e).1 = .recorded ↔
      check_c120e6d173dc_13.verbs ≠ [] ∧ e.scope check_c120e6d173dc_13.context = .yes ∧
      e.sameSubject check_c120e6d173dc_13.subject = .yes ∧
      ∀ v ∈ check_c120e6d173dc_13.verbs, e.measure v check_c120e6d173dc_13.subject = .yes) ∧
    review check_c120e6d173dc_13 {e with outcome := f} = ((review check_c120e6d173dc_13 e).1, f check_c120e6d173dc_13.subject) :=
  ⟨recorded_iff check_c120e6d173dc_13 e, outcome_independent check_c120e6d173dc_13 e f⟩
example : tests check_c120e6d173dc_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十四条（节选）　鼓励举办地方美食节、特色小吃评选等活动，助推食品小作坊、小经营店和小摊点提高知名度，支持区域特色的品牌与旅游、温泉、影剧院等融合发展，形成价值升级。
工作措施与目标分列核对
-/
def check_c120e6d173dc_14 : Rule :=
  ⟨"", ["鼓励"], "举办地方美食节、特色小吃评选等活动，助推食品小作坊、小经营店和小摊点提高知名度，支持区域特色的品牌与旅游、温泉、影剧院等融合发展，形成价值升级"⟩
theorem rule_c120e6d173dc_14 (e : Evidence) (f : String → Fact) :
    ((review check_c120e6d173dc_14 e).1 = .recorded ↔
      check_c120e6d173dc_14.verbs ≠ [] ∧ e.scope check_c120e6d173dc_14.context = .yes ∧
      e.sameSubject check_c120e6d173dc_14.subject = .yes ∧
      ∀ v ∈ check_c120e6d173dc_14.verbs, e.measure v check_c120e6d173dc_14.subject = .yes) ∧
    review check_c120e6d173dc_14 {e with outcome := f} = ((review check_c120e6d173dc_14 e).1, f check_c120e6d173dc_14.subject) :=
  ⟨recorded_iff check_c120e6d173dc_14 e, outcome_independent check_c120e6d173dc_14 e f⟩
example : tests check_c120e6d173dc_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第八条（节选）　鼓励黄酒产业生产经营者依法成立行业协会，组织实施行业和产品整体宣传和品牌塑造，制定行业行为规范，开展行业诚信建设，引导黄酒生产经营者依法生产经营。
工作措施与目标分列核对
-/
def check_c7661b942355_8 : Rule :=
  ⟨"", ["鼓励"], "黄酒产业生产经营者依法成立行业协会，组织实施行业和产品整体宣传和品牌塑造，制定行业行为规范，开展行业诚信建设，引导黄酒生产经营者依法生产经营"⟩
theorem rule_c7661b942355_8 (e : Evidence) (f : String → Fact) :
    ((review check_c7661b942355_8 e).1 = .recorded ↔
      check_c7661b942355_8.verbs ≠ [] ∧ e.scope check_c7661b942355_8.context = .yes ∧
      e.sameSubject check_c7661b942355_8.subject = .yes ∧
      ∀ v ∈ check_c7661b942355_8.verbs, e.measure v check_c7661b942355_8.subject = .yes) ∧
    review check_c7661b942355_8 {e with outcome := f} = ((review check_c7661b942355_8 e).1, f check_c7661b942355_8.subject) :=
  ⟨recorded_iff check_c7661b942355_8 e, outcome_independent check_c7661b942355_8 e f⟩
example : tests check_c7661b942355_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
