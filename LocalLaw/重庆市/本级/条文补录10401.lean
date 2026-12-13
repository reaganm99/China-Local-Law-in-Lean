import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十二条（节选）　自贸试验区依法制定外商投资促进和便利化政策措施，积极吸引外商投资，支持境外投资者全面参与自贸试验区建设，保护境外投资者和外商投资企业合法权益。
工作措施与目标分列核对
-/
def check_13bb0ee18277_12 : Rule :=
  ⟨"自贸试验区依法", ["制定"], "外商投资促进和便利化政策措施，积极吸引外商投资，支持境外投资者全面参与自贸试验区建设，保护境外投资者和外商投资企业合法权益"⟩
theorem rule_13bb0ee18277_12 (e : Evidence) (f : String → Fact) :
    ((review check_13bb0ee18277_12 e).1 = .recorded ↔
      check_13bb0ee18277_12.verbs ≠ [] ∧ e.scope check_13bb0ee18277_12.context = .yes ∧
      e.sameSubject check_13bb0ee18277_12.subject = .yes ∧
      ∀ v ∈ check_13bb0ee18277_12.verbs, e.measure v check_13bb0ee18277_12.subject = .yes) ∧
    review check_13bb0ee18277_12 {e with outcome := f} = ((review check_13bb0ee18277_12 e).1, f check_13bb0ee18277_12.subject) :=
  ⟨recorded_iff check_13bb0ee18277_12 e, outcome_independent check_13bb0ee18277_12 e f⟩
example : tests check_13bb0ee18277_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十六条（节选）　自贸试验区应当深化行政审批制度改革，推进审批规范化、标准化和信息化建设，优化网上审批、并联审批等模式，提高审批效能。
工作措施与目标分列核对
-/
def check_13bb0ee18277_16 : Rule :=
  ⟨"自贸试验区应当", ["深化"], "行政审批制度改革，推进审批规范化、标准化和信息化建设，优化网上审批、并联审批等模式，提高审批效能"⟩
theorem rule_13bb0ee18277_16 (e : Evidence) (f : String → Fact) :
    ((review check_13bb0ee18277_16 e).1 = .recorded ↔
      check_13bb0ee18277_16.verbs ≠ [] ∧ e.scope check_13bb0ee18277_16.context = .yes ∧
      e.sameSubject check_13bb0ee18277_16.subject = .yes ∧
      ∀ v ∈ check_13bb0ee18277_16.verbs, e.measure v check_13bb0ee18277_16.subject = .yes) ∧
    review check_13bb0ee18277_16 {e with outcome := f} = ((review check_13bb0ee18277_16 e).1, f check_13bb0ee18277_16.subject) :=
  ⟨recorded_iff check_13bb0ee18277_16 e, outcome_independent check_13bb0ee18277_16 e f⟩
example : tests check_13bb0ee18277_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十五条（节选）　自贸试验区支持在区内设立西部陆海新通道运营中心和跨国跨区域合资运营平台，推动形成跨区域共建机制。
工作措施与目标分列核对
-/
def check_13bb0ee18277_35 : Rule :=
  ⟨"自贸试验区", ["支持"], "在区内设立西部陆海新通道运营中心和跨国跨区域合资运营平台，推动形成跨区域共建机制"⟩
theorem rule_13bb0ee18277_35 (e : Evidence) (f : String → Fact) :
    ((review check_13bb0ee18277_35 e).1 = .recorded ↔
      check_13bb0ee18277_35.verbs ≠ [] ∧ e.scope check_13bb0ee18277_35.context = .yes ∧
      e.sameSubject check_13bb0ee18277_35.subject = .yes ∧
      ∀ v ∈ check_13bb0ee18277_35.verbs, e.measure v check_13bb0ee18277_35.subject = .yes) ∧
    review check_13bb0ee18277_35 {e with outcome := f} = ((review check_13bb0ee18277_35 e).1, f check_13bb0ee18277_35.subject) :=
  ⟨recorded_iff check_13bb0ee18277_35 e, outcome_independent check_13bb0ee18277_35 e f⟩
example : tests check_13bb0ee18277_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十二条（节选）　自贸试验区应当不断优化法治环境、政务环境、市场环境、社会环境，深化行政管理体制改革和提高行政管理效能，构建法治化、国际化、便利化营商环境。
工作措施与目标分列核对
-/
def check_13bb0ee18277_42 : Rule :=
  ⟨"自贸试验区应当不断", ["优化"], "法治环境、政务环境、市场环境、社会环境，深化行政管理体制改革和提高行政管理效能，构建法治化、国际化、便利化营商环境"⟩
theorem rule_13bb0ee18277_42 (e : Evidence) (f : String → Fact) :
    ((review check_13bb0ee18277_42 e).1 = .recorded ↔
      check_13bb0ee18277_42.verbs ≠ [] ∧ e.scope check_13bb0ee18277_42.context = .yes ∧
      e.sameSubject check_13bb0ee18277_42.subject = .yes ∧
      ∀ v ∈ check_13bb0ee18277_42.verbs, e.measure v check_13bb0ee18277_42.subject = .yes) ∧
    review check_13bb0ee18277_42 {e with outcome := f} = ((review check_13bb0ee18277_42 e).1, f check_13bb0ee18277_42.subject) :=
  ⟨recorded_iff check_13bb0ee18277_42 e, outcome_independent check_13bb0ee18277_42 e f⟩
example : tests check_13bb0ee18277_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十二条（节选）　支持保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，发挥保险增加信用、分散风险作用，支持中小企业融资。
工作措施与目标分列核对
-/
def check_01a011b1d5d0_22 : Rule :=
  ⟨"", ["支持"], "保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，发挥保险增加信用、分散风险作用，支持中小企业融资"⟩
theorem rule_01a011b1d5d0_22 (e : Evidence) (f : String → Fact) :
    ((review check_01a011b1d5d0_22 e).1 = .recorded ↔
      check_01a011b1d5d0_22.verbs ≠ [] ∧ e.scope check_01a011b1d5d0_22.context = .yes ∧
      e.sameSubject check_01a011b1d5d0_22.subject = .yes ∧
      ∀ v ∈ check_01a011b1d5d0_22.verbs, e.measure v check_01a011b1d5d0_22.subject = .yes) ∧
    review check_01a011b1d5d0_22 {e with outcome := f} = ((review check_01a011b1d5d0_22 e).1, f check_01a011b1d5d0_22.subject) :=
  ⟨recorded_iff check_01a011b1d5d0_22 e, outcome_independent check_01a011b1d5d0_22 e f⟩
example : tests check_01a011b1d5d0_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三条（节选）　乡、民族乡、镇人民代表大会及其主席团实行民主集中制和集体行使职权的原则。
工作措施与目标分列核对
-/
def check_2469a33f4d6e_3 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会及其主席团", ["实行"], "民主集中制和集体行使职权的原则"⟩
theorem rule_2469a33f4d6e_3 (e : Evidence) (f : String → Fact) :
    ((review check_2469a33f4d6e_3 e).1 = .recorded ↔
      check_2469a33f4d6e_3.verbs ≠ [] ∧ e.scope check_2469a33f4d6e_3.context = .yes ∧
      e.sameSubject check_2469a33f4d6e_3.subject = .yes ∧
      ∀ v ∈ check_2469a33f4d6e_3.verbs, e.measure v check_2469a33f4d6e_3.subject = .yes) ∧
    review check_2469a33f4d6e_3 {e with outcome := f} = ((review check_2469a33f4d6e_3 e).1, f check_2469a33f4d6e_3.subject) :=
  ⟨recorded_iff check_2469a33f4d6e_3 e, outcome_independent check_2469a33f4d6e_3 e f⟩
example : tests check_2469a33f4d6e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十三条（节选）　市、区县（自治县）人民政府鼓励人力资源服务机构管理创新、技术创新、产品创新和服务创新，鼓励并规范高级人才寻访、人力资源测评、管理咨询、人力资源信息软件服务等业态发展，提高人力资源服务业发展水平。
工作措施与目标分列核对
-/
def check_36aa6ed1d30c_13 : Rule :=
  ⟨"市、区县（自治县）人民政府", ["鼓励"], "人力资源服务机构管理创新、技术创新、产品创新和服务创新，鼓励并规范高级人才寻访、人力资源测评、管理咨询、人力资源信息软件服务等业态发展，提高人力资源服务业发展水平"⟩
theorem rule_36aa6ed1d30c_13 (e : Evidence) (f : String → Fact) :
    ((review check_36aa6ed1d30c_13 e).1 = .recorded ↔
      check_36aa6ed1d30c_13.verbs ≠ [] ∧ e.scope check_36aa6ed1d30c_13.context = .yes ∧
      e.sameSubject check_36aa6ed1d30c_13.subject = .yes ∧
      ∀ v ∈ check_36aa6ed1d30c_13.verbs, e.measure v check_36aa6ed1d30c_13.subject = .yes) ∧
    review check_36aa6ed1d30c_13 {e with outcome := f} = ((review check_36aa6ed1d30c_13 e).1, f check_36aa6ed1d30c_13.subject) :=
  ⟨recorded_iff check_36aa6ed1d30c_13 e, outcome_independent check_36aa6ed1d30c_13 e f⟩
example : tests check_36aa6ed1d30c_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二条（节选）　市人民代表大会实行民主集中制原则。
工作措施与目标分列核对
-/
def check_d51fe30272d4_2 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制原则"⟩
theorem rule_d51fe30272d4_2 (e : Evidence) (f : String → Fact) :
    ((review check_d51fe30272d4_2 e).1 = .recorded ↔
      check_d51fe30272d4_2.verbs ≠ [] ∧ e.scope check_d51fe30272d4_2.context = .yes ∧
      e.sameSubject check_d51fe30272d4_2.subject = .yes ∧
      ∀ v ∈ check_d51fe30272d4_2.verbs, e.measure v check_d51fe30272d4_2.subject = .yes) ∧
    review check_d51fe30272d4_2 {e with outcome := f} = ((review check_d51fe30272d4_2 e).1, f check_d51fe30272d4_2.subject) :=
  ⟨recorded_iff check_d51fe30272d4_2 e, outcome_independent check_d51fe30272d4_2 e f⟩
example : tests check_d51fe30272d4_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十五条（节选）　市、区县（自治县）人民政府加大中小投资者权益保护力度，完善中小投资者权益保护机制，保障中小投资者的知情权、表决权、收益权和监督权等合法权益，畅通中小投资者维权渠道，提升中小投资者维护合法权益的便利度。
工作措施与目标分列核对
-/
def check_f5a18c8da102_15 : Rule :=
  ⟨"市、区县（自治县）人民政府", ["加大"], "中小投资者权益保护力度，完善中小投资者权益保护机制，保障中小投资者的知情权、表决权、收益权和监督权等合法权益，畅通中小投资者维权渠道，提升中小投资者维护合法权益的便利度"⟩
theorem rule_f5a18c8da102_15 (e : Evidence) (f : String → Fact) :
    ((review check_f5a18c8da102_15 e).1 = .recorded ↔
      check_f5a18c8da102_15.verbs ≠ [] ∧ e.scope check_f5a18c8da102_15.context = .yes ∧
      e.sameSubject check_f5a18c8da102_15.subject = .yes ∧
      ∀ v ∈ check_f5a18c8da102_15.verbs, e.measure v check_f5a18c8da102_15.subject = .yes) ∧
    review check_f5a18c8da102_15 {e with outcome := f} = ((review check_f5a18c8da102_15 e).1, f check_f5a18c8da102_15.subject) :=
  ⟨recorded_iff check_f5a18c8da102_15 e, outcome_independent check_f5a18c8da102_15 e f⟩
example : tests check_f5a18c8da102_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第二十二条（节选）　本市鼓励和促进外商投资，平等对待外商投资企业，完善外商投资投诉协调工作机制，保护外商投资合法权益。
两项措施逐项核对
-/
def check_f5a18c8da102_22 : Rule :=
  ⟨"本市", ["鼓励", "促进"], "外商投资，平等对待外商投资企业，完善外商投资投诉协调工作机制，保护外商投资合法权益"⟩
theorem rule_f5a18c8da102_22 (e : Evidence) (f : String → Fact) :
    ((review check_f5a18c8da102_22 e).1 = .recorded ↔
      check_f5a18c8da102_22.verbs ≠ [] ∧ e.scope check_f5a18c8da102_22.context = .yes ∧
      e.sameSubject check_f5a18c8da102_22.subject = .yes ∧
      ∀ v ∈ check_f5a18c8da102_22.verbs, e.measure v check_f5a18c8da102_22.subject = .yes) ∧
    review check_f5a18c8da102_22 {e with outcome := f} = ((review check_f5a18c8da102_22 e).1, f check_f5a18c8da102_22.subject) :=
  ⟨recorded_iff check_f5a18c8da102_22 e, outcome_independent check_f5a18c8da102_22 e f⟩
example : tests check_f5a18c8da102_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五十五条（节选）　市、区县（自治县）人民政府及其有关部门应当建立常态化政企沟通机制，通过座谈、问卷调查、主动上门、互联网征求意见、大数据分析等方式，听取市场主体的反映和诉求，依法解决市场主体生产经营中遇到的困难和问题。
工作措施与目标分列核对
-/
def check_f5a18c8da102_55 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门应当", ["建立"], "常态化政企沟通机制，通过座谈、问卷调查、主动上门、互联网征求意见、大数据分析等方式，听取市场主体的反映和诉求，依法解决市场主体生产经营中遇到的困难和问题"⟩
theorem rule_f5a18c8da102_55 (e : Evidence) (f : String → Fact) :
    ((review check_f5a18c8da102_55 e).1 = .recorded ↔
      check_f5a18c8da102_55.verbs ≠ [] ∧ e.scope check_f5a18c8da102_55.context = .yes ∧
      e.sameSubject check_f5a18c8da102_55.subject = .yes ∧
      ∀ v ∈ check_f5a18c8da102_55.verbs, e.measure v check_f5a18c8da102_55.subject = .yes) ∧
    review check_f5a18c8da102_55 {e with outcome := f} = ((review check_f5a18c8da102_55 e).1, f check_f5a18c8da102_55.subject) :=
  ⟨recorded_iff check_f5a18c8da102_55 e, outcome_independent check_f5a18c8da102_55 e f⟩
example : tests check_f5a18c8da102_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十二条（节选）　市人民政府建立高新技术、海外留学回国人员等创业基地，支持本市企业、科研机构与市外、境外科研机构、跨国公司共建研发平台，完善创业和技术成果转化的支持保障体系，促进创新和引进技术的产业化。
工作措施与目标分列核对
-/
def check_6021afe05ab6_22 : Rule :=
  ⟨"市人民政府", ["建立"], "高新技术、海外留学回国人员等创业基地，支持本市企业、科研机构与市外、境外科研机构、跨国公司共建研发平台，完善创业和技术成果转化的支持保障体系，促进创新和引进技术的产业化"⟩
theorem rule_6021afe05ab6_22 (e : Evidence) (f : String → Fact) :
    ((review check_6021afe05ab6_22 e).1 = .recorded ↔
      check_6021afe05ab6_22.verbs ≠ [] ∧ e.scope check_6021afe05ab6_22.context = .yes ∧
      e.sameSubject check_6021afe05ab6_22.subject = .yes ∧
      ∀ v ∈ check_6021afe05ab6_22.verbs, e.measure v check_6021afe05ab6_22.subject = .yes) ∧
    review check_6021afe05ab6_22 {e with outcome := f} = ((review check_6021afe05ab6_22 e).1, f check_6021afe05ab6_22.subject) :=
  ⟨recorded_iff check_6021afe05ab6_22 e, outcome_independent check_6021afe05ab6_22 e f⟩
example : tests check_6021afe05ab6_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十四条（节选）　鼓励科研机构、高等院校、企业等开展全民健身科学研究，推广全民健身新项目、新方法、新器材、新材料，鼓励运用互联网、大数据、人工智能等科技手段与全民健身相结合，依靠科学技术发展全民健身事业。
工作措施与目标分列核对
-/
def check_324ff434fc20_34 : Rule :=
  ⟨"", ["鼓励"], "科研机构、高等院校、企业等开展全民健身科学研究，推广全民健身新项目、新方法、新器材、新材料，鼓励运用互联网、大数据、人工智能等科技手段与全民健身相结合，依靠科学技术发展全民健身事业"⟩
theorem rule_324ff434fc20_34 (e : Evidence) (f : String → Fact) :
    ((review check_324ff434fc20_34 e).1 = .recorded ↔
      check_324ff434fc20_34.verbs ≠ [] ∧ e.scope check_324ff434fc20_34.context = .yes ∧
      e.sameSubject check_324ff434fc20_34.subject = .yes ∧
      ∀ v ∈ check_324ff434fc20_34.verbs, e.measure v check_324ff434fc20_34.subject = .yes) ∧
    review check_324ff434fc20_34 {e with outcome := f} = ((review check_324ff434fc20_34 e).1, f check_324ff434fc20_34.subject) :=
  ⟨recorded_iff check_324ff434fc20_34 e, outcome_independent check_324ff434fc20_34 e f⟩
example : tests check_324ff434fc20_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第九条（节选）　本市加快养老服务能力建设，丰富数字化服务场景，推广智慧养老应用，推进养老服务体系与社会保障体系、健康支撑体系衔接，打造便捷高效养老服务圈。
工作措施与目标分列核对
-/
def check_d1e863f783fb_9 : Rule :=
  ⟨"本市", ["加快"], "养老服务能力建设，丰富数字化服务场景，推广智慧养老应用，推进养老服务体系与社会保障体系、健康支撑体系衔接，打造便捷高效养老服务圈"⟩
theorem rule_d1e863f783fb_9 (e : Evidence) (f : String → Fact) :
    ((review check_d1e863f783fb_9 e).1 = .recorded ↔
      check_d1e863f783fb_9.verbs ≠ [] ∧ e.scope check_d1e863f783fb_9.context = .yes ∧
      e.sameSubject check_d1e863f783fb_9.subject = .yes ∧
      ∀ v ∈ check_d1e863f783fb_9.verbs, e.measure v check_d1e863f783fb_9.subject = .yes) ∧
    review check_d1e863f783fb_9 {e with outcome := f} = ((review check_d1e863f783fb_9 e).1, f check_d1e863f783fb_9.subject) :=
  ⟨recorded_iff check_d1e863f783fb_9 e, outcome_independent check_d1e863f783fb_9 e f⟩
example : tests check_d1e863f783fb_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十条（节选）　本市加强养老服务跨区域合作，推进成渝地区双城经济圈养老服务资源互补、信息互通、市场共享、人才共建，加强养老服务有关技术标准、服务模式、发展经验等方面的国内外交流，为老年人提供支持和便利。
工作措施与目标分列核对
-/
def check_d1e863f783fb_10 : Rule :=
  ⟨"本市", ["加强"], "养老服务跨区域合作，推进成渝地区双城经济圈养老服务资源互补、信息互通、市场共享、人才共建，加强养老服务有关技术标准、服务模式、发展经验等方面的国内外交流，为老年人提供支持和便利"⟩
theorem rule_d1e863f783fb_10 (e : Evidence) (f : String → Fact) :
    ((review check_d1e863f783fb_10 e).1 = .recorded ↔
      check_d1e863f783fb_10.verbs ≠ [] ∧ e.scope check_d1e863f783fb_10.context = .yes ∧
      e.sameSubject check_d1e863f783fb_10.subject = .yes ∧
      ∀ v ∈ check_d1e863f783fb_10.verbs, e.measure v check_d1e863f783fb_10.subject = .yes) ∧
    review check_d1e863f783fb_10 {e with outcome := f} = ((review check_d1e863f783fb_10 e).1, f check_d1e863f783fb_10.subject) :=
  ⟨recorded_iff check_d1e863f783fb_10 e, outcome_independent check_d1e863f783fb_10 e f⟩
example : tests check_d1e863f783fb_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第四十四条（节选）　鼓励和支持社会力量举办完全市场型养老机构，支持打造品牌化、连锁化、规模化的养老机构。
两项措施逐项核对
-/
def check_d1e863f783fb_44 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量举办完全市场型养老机构，支持打造品牌化、连锁化、规模化的养老机构"⟩
theorem rule_d1e863f783fb_44 (e : Evidence) (f : String → Fact) :
    ((review check_d1e863f783fb_44 e).1 = .recorded ↔
      check_d1e863f783fb_44.verbs ≠ [] ∧ e.scope check_d1e863f783fb_44.context = .yes ∧
      e.sameSubject check_d1e863f783fb_44.subject = .yes ∧
      ∀ v ∈ check_d1e863f783fb_44.verbs, e.measure v check_d1e863f783fb_44.subject = .yes) ∧
    review check_d1e863f783fb_44 {e with outcome := f} = ((review check_d1e863f783fb_44 e).1, f check_d1e863f783fb_44.subject) :=
  ⟨recorded_iff check_d1e863f783fb_44 e, outcome_independent check_d1e863f783fb_44 e f⟩
example : tests check_d1e863f783fb_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十七条（节选）　市、区县（自治县）人民政府应当鼓励和扶持农民以及其他从事农业生产经营的组织和个人实行农业机械联合经营或者合作经营，扶持农机大户、农机专业户以及农机合作社、农机作业公司等社会化服务组织，建立健全农业机械化服务体系，推进农业机械化服务机制创新，推动服务向市场化、社会化、多元化发展。
两项措施逐项核对
-/
def check_546193f402a3_27 : Rule :=
  ⟨"市、区县（自治县）人民政府应当", ["鼓励", "扶持"], "农民以及其他从事农业生产经营的组织和个人实行农业机械联合经营或者合作经营，扶持农机大户、农机专业户以及农机合作社、农机作业公司等社会化服务组织，建立健全农业机械化服务体系，推进农业机械化服务机制创新，推动服务向市场化、社会化、多元化发展"⟩
theorem rule_546193f402a3_27 (e : Evidence) (f : String → Fact) :
    ((review check_546193f402a3_27 e).1 = .recorded ↔
      check_546193f402a3_27.verbs ≠ [] ∧ e.scope check_546193f402a3_27.context = .yes ∧
      e.sameSubject check_546193f402a3_27.subject = .yes ∧
      ∀ v ∈ check_546193f402a3_27.verbs, e.measure v check_546193f402a3_27.subject = .yes) ∧
    review check_546193f402a3_27 {e with outcome := f} = ((review check_546193f402a3_27 e).1, f check_546193f402a3_27.subject) :=
  ⟨recorded_iff check_546193f402a3_27 e, outcome_independent check_546193f402a3_27 e f⟩
example : tests check_546193f402a3_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第八条（节选）　支持台湾同胞投资者依法参与能源、交通、水利、环境保护、市政公用工程、旅游等基础设施建设。
工作措施与目标分列核对
-/
def check_da46986c004a_8 : Rule :=
  ⟨"", ["支持"], "台湾同胞投资者依法参与能源、交通、水利、环境保护、市政公用工程、旅游等基础设施建设"⟩
theorem rule_da46986c004a_8 (e : Evidence) (f : String → Fact) :
    ((review check_da46986c004a_8 e).1 = .recorded ↔
      check_da46986c004a_8.verbs ≠ [] ∧ e.scope check_da46986c004a_8.context = .yes ∧
      e.sameSubject check_da46986c004a_8.subject = .yes ∧
      ∀ v ∈ check_da46986c004a_8.verbs, e.measure v check_da46986c004a_8.subject = .yes) ∧
    review check_da46986c004a_8 {e with outcome := f} = ((review check_da46986c004a_8 e).1, f check_da46986c004a_8.subject) :=
  ⟨recorded_iff check_da46986c004a_8 e, outcome_independent check_da46986c004a_8 e f⟩
example : tests check_da46986c004a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第九条（节选）　支持台湾同胞投资企业转型升级，在帮扶资金和政策扶持方面与本市企业享受同等待遇。
工作措施与目标分列核对
-/
def check_da46986c004a_9 : Rule :=
  ⟨"", ["支持"], "台湾同胞投资企业转型升级，在帮扶资金和政策扶持方面与本市企业享受同等待遇"⟩
theorem rule_da46986c004a_9 (e : Evidence) (f : String → Fact) :
    ((review check_da46986c004a_9 e).1 = .recorded ↔
      check_da46986c004a_9.verbs ≠ [] ∧ e.scope check_da46986c004a_9.context = .yes ∧
      e.sameSubject check_da46986c004a_9.subject = .yes ∧
      ∀ v ∈ check_da46986c004a_9.verbs, e.measure v check_da46986c004a_9.subject = .yes) ∧
    review check_da46986c004a_9 {e with outcome := f} = ((review check_da46986c004a_9 e).1, f check_da46986c004a_9.subject) :=
  ⟨recorded_iff check_da46986c004a_9 e, outcome_independent check_da46986c004a_9 e f⟩
example : tests check_da46986c004a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第二条（节选）　市和区县（自治县）人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_db50c4654fe3_2 : Rule :=
  ⟨"市和区县（自治县）人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_db50c4654fe3_2 (e : Evidence) (f : String → Fact) :
    ((review check_db50c4654fe3_2 e).1 = .recorded ↔
      check_db50c4654fe3_2.verbs ≠ [] ∧ e.scope check_db50c4654fe3_2.context = .yes ∧
      e.sameSubject check_db50c4654fe3_2.subject = .yes ∧
      ∀ v ∈ check_db50c4654fe3_2.verbs, e.measure v check_db50c4654fe3_2.subject = .yes) ∧
    review check_db50c4654fe3_2 {e with outcome := f} = ((review check_db50c4654fe3_2 e).1, f check_db50c4654fe3_2.subject) :=
  ⟨recorded_iff check_db50c4654fe3_2 e, outcome_independent check_db50c4654fe3_2 e f⟩
example : tests check_db50c4654fe3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第十八条（节选）　市、区县（自治县）人民政府及有关部门应当优化哲学社会科学科研管理机制，减轻科研人员负担，弘扬科学家精神，为科研人员潜心科研营造尊重学术、尊重人才、崇尚科学、追求真理的良好氛围。
工作措施与目标分列核对
-/
def check_c7dc6621b01a_18 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门应当", ["优化"], "哲学社会科学科研管理机制，减轻科研人员负担，弘扬科学家精神，为科研人员潜心科研营造尊重学术、尊重人才、崇尚科学、追求真理的良好氛围"⟩
theorem rule_c7dc6621b01a_18 (e : Evidence) (f : String → Fact) :
    ((review check_c7dc6621b01a_18 e).1 = .recorded ↔
      check_c7dc6621b01a_18.verbs ≠ [] ∧ e.scope check_c7dc6621b01a_18.context = .yes ∧
      e.sameSubject check_c7dc6621b01a_18.subject = .yes ∧
      ∀ v ∈ check_c7dc6621b01a_18.verbs, e.measure v check_c7dc6621b01a_18.subject = .yes) ∧
    review check_c7dc6621b01a_18 {e with outcome := f} = ((review check_c7dc6621b01a_18 e).1, f check_c7dc6621b01a_18.subject) :=
  ⟨recorded_iff check_c7dc6621b01a_18 e, outcome_independent check_c7dc6621b01a_18 e f⟩
example : tests check_c7dc6621b01a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第八十一条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_6e1533977beb_81 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_6e1533977beb_81 (e : Evidence) (f : String → Fact) :
    ((review check_6e1533977beb_81 e).1 = .recorded ↔
      check_6e1533977beb_81.verbs ≠ [] ∧ e.scope check_6e1533977beb_81.context = .yes ∧
      e.sameSubject check_6e1533977beb_81.subject = .yes ∧
      ∀ v ∈ check_6e1533977beb_81.verbs, e.measure v check_6e1533977beb_81.subject = .yes) ∧
    review check_6e1533977beb_81 {e with outcome := f} = ((review check_6e1533977beb_81 e).1, f check_6e1533977beb_81.subject) :=
  ⟨recorded_iff check_6e1533977beb_81 e, outcome_independent check_6e1533977beb_81 e f⟩
example : tests check_6e1533977beb_81 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第八十二条（节选）　市人民代表大会常务委员会加强立法工作数字化建设，构建法规立项、起草、审查、审议、公布等环节一体化应用的立法数字系统。
工作措施与目标分列核对
-/
def check_6e1533977beb_82 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法工作数字化建设，构建法规立项、起草、审查、审议、公布等环节一体化应用的立法数字系统"⟩
theorem rule_6e1533977beb_82 (e : Evidence) (f : String → Fact) :
    ((review check_6e1533977beb_82 e).1 = .recorded ↔
      check_6e1533977beb_82.verbs ≠ [] ∧ e.scope check_6e1533977beb_82.context = .yes ∧
      e.sameSubject check_6e1533977beb_82.subject = .yes ∧
      ∀ v ∈ check_6e1533977beb_82.verbs, e.measure v check_6e1533977beb_82.subject = .yes) ∧
    review check_6e1533977beb_82 {e with outcome := f} = ((review check_6e1533977beb_82 e).1, f check_6e1533977beb_82.subject) :=
  ⟨recorded_iff check_6e1533977beb_82 e, outcome_independent check_6e1533977beb_82 e f⟩
example : tests check_6e1533977beb_82 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第三十九条（节选）　本市加强城市管线数字化建设，建立城市管线一体化智慧监管体系，充分运用大数据、人工智能、数字孪生等技术手段，推动应用系统互联互通、信息数据共建共享、业务管理协同联动，实现城市管线全生命周期安全监管。
工作措施与目标分列核对
-/
def check_7b5d1b11c9b6_39 : Rule :=
  ⟨"本市", ["加强"], "城市管线数字化建设，建立城市管线一体化智慧监管体系，充分运用大数据、人工智能、数字孪生等技术手段，推动应用系统互联互通、信息数据共建共享、业务管理协同联动，实现城市管线全生命周期安全监管"⟩
theorem rule_7b5d1b11c9b6_39 (e : Evidence) (f : String → Fact) :
    ((review check_7b5d1b11c9b6_39 e).1 = .recorded ↔
      check_7b5d1b11c9b6_39.verbs ≠ [] ∧ e.scope check_7b5d1b11c9b6_39.context = .yes ∧
      e.sameSubject check_7b5d1b11c9b6_39.subject = .yes ∧
      ∀ v ∈ check_7b5d1b11c9b6_39.verbs, e.measure v check_7b5d1b11c9b6_39.subject = .yes) ∧
    review check_7b5d1b11c9b6_39 {e with outcome := f} = ((review check_7b5d1b11c9b6_39 e).1, f check_7b5d1b11c9b6_39.subject) :=
  ⟨recorded_iff check_7b5d1b11c9b6_39 e, outcome_independent check_7b5d1b11c9b6_39 e f⟩
example : tests check_7b5d1b11c9b6_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十条（节选）　市、区县（自治县）人民政府及其相关部门应当鼓励和支持钢铁、水泥、焦化等重点行业和燃煤锅炉超低排放改造、烧结砖瓦窑关闭、生活垃圾焚烧发电企业深度治理、燃煤锅炉清洁能源改造、污染企业环保搬迁等。
两项措施逐项核对
-/
def check_01c5111672d9_30 : Rule :=
  ⟨"市、区县（自治县）人民政府及其相关部门应当", ["鼓励", "支持"], "钢铁、水泥、焦化等重点行业和燃煤锅炉超低排放改造、烧结砖瓦窑关闭、生活垃圾焚烧发电企业深度治理、燃煤锅炉清洁能源改造、污染企业环保搬迁等"⟩
theorem rule_01c5111672d9_30 (e : Evidence) (f : String → Fact) :
    ((review check_01c5111672d9_30 e).1 = .recorded ↔
      check_01c5111672d9_30.verbs ≠ [] ∧ e.scope check_01c5111672d9_30.context = .yes ∧
      e.sameSubject check_01c5111672d9_30.subject = .yes ∧
      ∀ v ∈ check_01c5111672d9_30.verbs, e.measure v check_01c5111672d9_30.subject = .yes) ∧
    review check_01c5111672d9_30 {e with outcome := f} = ((review check_01c5111672d9_30 e).1, f check_01c5111672d9_30.subject) :=
  ⟨recorded_iff check_01c5111672d9_30 e, outcome_independent check_01c5111672d9_30 e f⟩
example : tests check_01c5111672d9_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第五条（节选）　本市实行以区县（自治县）为主的行政执法体制。
工作措施与目标分列核对
-/
def check_e4b13ef22c8d_5 : Rule :=
  ⟨"本市", ["实行"], "以区县（自治县）为主的行政执法体制"⟩
theorem rule_e4b13ef22c8d_5 (e : Evidence) (f : String → Fact) :
    ((review check_e4b13ef22c8d_5 e).1 = .recorded ↔
      check_e4b13ef22c8d_5.verbs ≠ [] ∧ e.scope check_e4b13ef22c8d_5.context = .yes ∧
      e.sameSubject check_e4b13ef22c8d_5.subject = .yes ∧
      ∀ v ∈ check_e4b13ef22c8d_5.verbs, e.measure v check_e4b13ef22c8d_5.subject = .yes) ∧
    review check_e4b13ef22c8d_5 {e with outcome := f} = ((review check_e4b13ef22c8d_5 e).1, f check_e4b13ef22c8d_5.subject) :=
  ⟨recorded_iff check_e4b13ef22c8d_5 e, outcome_independent check_e4b13ef22c8d_5 e f⟩
example : tests check_e4b13ef22c8d_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十七条（节选）　本市建立全市统一的行政执法以及执法监督数字应用，实现行政执法事项、行政执法主体、行政执法人员、行政执法活动线上管理，行政执法行为和效能实时监督评议，并融入三级数字化城市运行和治理中心。
工作措施与目标分列核对
-/
def check_e4b13ef22c8d_17 : Rule :=
  ⟨"本市", ["建立"], "全市统一的行政执法以及执法监督数字应用，实现行政执法事项、行政执法主体、行政执法人员、行政执法活动线上管理，行政执法行为和效能实时监督评议，并融入三级数字化城市运行和治理中心"⟩
theorem rule_e4b13ef22c8d_17 (e : Evidence) (f : String → Fact) :
    ((review check_e4b13ef22c8d_17 e).1 = .recorded ↔
      check_e4b13ef22c8d_17.verbs ≠ [] ∧ e.scope check_e4b13ef22c8d_17.context = .yes ∧
      e.sameSubject check_e4b13ef22c8d_17.subject = .yes ∧
      ∀ v ∈ check_e4b13ef22c8d_17.verbs, e.measure v check_e4b13ef22c8d_17.subject = .yes) ∧
    review check_e4b13ef22c8d_17 {e with outcome := f} = ((review check_e4b13ef22c8d_17 e).1, f check_e4b13ef22c8d_17.subject) :=
  ⟨recorded_iff check_e4b13ef22c8d_17 e, outcome_independent check_e4b13ef22c8d_17 e f⟩
example : tests check_e4b13ef22c8d_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十三条（节选）　市、区县（自治县）人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当组织本级人民代表大会代表对建议、批评和意见办理工作进行监督检查。
工作措施与目标分列核对
-/
def check_a75e051f3c19_63 : Rule :=
  ⟨"市、区县（自治县）人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当", ["组织"], "本级人民代表大会代表对建议、批评和意见办理工作进行监督检查"⟩
theorem rule_a75e051f3c19_63 (e : Evidence) (f : String → Fact) :
    ((review check_a75e051f3c19_63 e).1 = .recorded ↔
      check_a75e051f3c19_63.verbs ≠ [] ∧ e.scope check_a75e051f3c19_63.context = .yes ∧
      e.sameSubject check_a75e051f3c19_63.subject = .yes ∧
      ∀ v ∈ check_a75e051f3c19_63.verbs, e.measure v check_a75e051f3c19_63.subject = .yes) ∧
    review check_a75e051f3c19_63 {e with outcome := f} = ((review check_a75e051f3c19_63 e).1, f check_a75e051f3c19_63.subject) :=
  ⟨recorded_iff check_a75e051f3c19_63 e, outcome_independent check_a75e051f3c19_63 e f⟩
example : tests check_a75e051f3c19_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三十条（节选）　支持和引导具有巴渝地方特色的优秀公共文化产品的创作生产，丰富公共文化产品供给，创建具有地方特色的文化产品和活动品牌，支持优秀文化活动的开展。
两项措施逐项核对
-/
def check_e5e70d0fa486_30 : Rule :=
  ⟨"", ["支持", "引导"], "具有巴渝地方特色的优秀公共文化产品的创作生产，丰富公共文化产品供给，创建具有地方特色的文化产品和活动品牌，支持优秀文化活动的开展"⟩
theorem rule_e5e70d0fa486_30 (e : Evidence) (f : String → Fact) :
    ((review check_e5e70d0fa486_30 e).1 = .recorded ↔
      check_e5e70d0fa486_30.verbs ≠ [] ∧ e.scope check_e5e70d0fa486_30.context = .yes ∧
      e.sameSubject check_e5e70d0fa486_30.subject = .yes ∧
      ∀ v ∈ check_e5e70d0fa486_30.verbs, e.measure v check_e5e70d0fa486_30.subject = .yes) ∧
    review check_e5e70d0fa486_30 {e with outcome := f} = ((review check_e5e70d0fa486_30 e).1, f check_e5e70d0fa486_30.subject) :=
  ⟨recorded_iff check_e5e70d0fa486_30 e, outcome_independent check_e5e70d0fa486_30 e f⟩
example : tests check_e5e70d0fa486_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第八条（节选）　乡镇、街道依法建立工会组织。
工作措施与目标分列核对
-/
def check_bbaa37f8d789_8 : Rule :=
  ⟨"乡镇、街道依法", ["建立"], "工会组织"⟩
theorem rule_bbaa37f8d789_8 (e : Evidence) (f : String → Fact) :
    ((review check_bbaa37f8d789_8 e).1 = .recorded ↔
      check_bbaa37f8d789_8.verbs ≠ [] ∧ e.scope check_bbaa37f8d789_8.context = .yes ∧
      e.sameSubject check_bbaa37f8d789_8.subject = .yes ∧
      ∀ v ∈ check_bbaa37f8d789_8.verbs, e.measure v check_bbaa37f8d789_8.subject = .yes) ∧
    review check_bbaa37f8d789_8 {e with outcome := f} = ((review check_bbaa37f8d789_8 e).1, f check_bbaa37f8d789_8.subject) :=
  ⟨recorded_iff check_bbaa37f8d789_8 e, outcome_independent check_bbaa37f8d789_8 e f⟩
example : tests check_bbaa37f8d789_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第十九条（节选）　提倡优先为未成年人、老年人、残疾人和其他有特殊困难的社会群体以及个人提供志愿服务。
工作措施与目标分列核对
-/
def check_b0e86174e2ee_19 : Rule :=
  ⟨"", ["提倡"], "优先为未成年人、老年人、残疾人和其他有特殊困难的社会群体以及个人提供志愿服务"⟩
theorem rule_b0e86174e2ee_19 (e : Evidence) (f : String → Fact) :
    ((review check_b0e86174e2ee_19 e).1 = .recorded ↔
      check_b0e86174e2ee_19.verbs ≠ [] ∧ e.scope check_b0e86174e2ee_19.context = .yes ∧
      e.sameSubject check_b0e86174e2ee_19.subject = .yes ∧
      ∀ v ∈ check_b0e86174e2ee_19.verbs, e.measure v check_b0e86174e2ee_19.subject = .yes) ∧
    review check_b0e86174e2ee_19 {e with outcome := f} = ((review check_b0e86174e2ee_19 e).1, f check_b0e86174e2ee_19.subject) :=
  ⟨recorded_iff check_b0e86174e2ee_19 e, outcome_independent check_b0e86174e2ee_19 e f⟩
example : tests check_b0e86174e2ee_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十八条（节选）　鼓励依法设立志愿服务基金会或者志愿服务基金，支持志愿服务事业发展。
工作措施与目标分列核对
-/
def check_b0e86174e2ee_28 : Rule :=
  ⟨"", ["鼓励"], "依法设立志愿服务基金会或者志愿服务基金，支持志愿服务事业发展"⟩
theorem rule_b0e86174e2ee_28 (e : Evidence) (f : String → Fact) :
    ((review check_b0e86174e2ee_28 e).1 = .recorded ↔
      check_b0e86174e2ee_28.verbs ≠ [] ∧ e.scope check_b0e86174e2ee_28.context = .yes ∧
      e.sameSubject check_b0e86174e2ee_28.subject = .yes ∧
      ∀ v ∈ check_b0e86174e2ee_28.verbs, e.measure v check_b0e86174e2ee_28.subject = .yes) ∧
    review check_b0e86174e2ee_28 {e with outcome := f} = ((review check_b0e86174e2ee_28 e).1, f check_b0e86174e2ee_28.subject) :=
  ⟨recorded_iff check_b0e86174e2ee_28 e, outcome_independent check_b0e86174e2ee_28 e f⟩
example : tests check_b0e86174e2ee_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五条（节选）　市、区县（自治县）人民政府建立统一规范的招标投标交易场所，为招标投标活动提供服务，为招标投标活动的监督管理提供必要条件。
工作措施与目标分列核对
-/
def check_52e643524797_5 : Rule :=
  ⟨"市、区县（自治县）人民政府", ["建立"], "统一规范的招标投标交易场所，为招标投标活动提供服务，为招标投标活动的监督管理提供必要条件"⟩
theorem rule_52e643524797_5 (e : Evidence) (f : String → Fact) :
    ((review check_52e643524797_5 e).1 = .recorded ↔
      check_52e643524797_5.verbs ≠ [] ∧ e.scope check_52e643524797_5.context = .yes ∧
      e.sameSubject check_52e643524797_5.subject = .yes ∧
      ∀ v ∈ check_52e643524797_5.verbs, e.measure v check_52e643524797_5.subject = .yes) ∧
    review check_52e643524797_5 {e with outcome := f} = ((review check_52e643524797_5 e).1, f check_52e643524797_5.subject) :=
  ⟨recorded_iff check_52e643524797_5 e, outcome_independent check_52e643524797_5 e f⟩
example : tests check_52e643524797_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十五条（节选）　市发展改革部门建立全市统一的招标代理机构信息管理系统，归集在本市开展业务的招标代理机构信息，并向社会公开。
工作措施与目标分列核对
-/
def check_52e643524797_15 : Rule :=
  ⟨"市发展改革部门", ["建立"], "全市统一的招标代理机构信息管理系统，归集在本市开展业务的招标代理机构信息，并向社会公开"⟩
theorem rule_52e643524797_15 (e : Evidence) (f : String → Fact) :
    ((review check_52e643524797_15 e).1 = .recorded ↔
      check_52e643524797_15.verbs ≠ [] ∧ e.scope check_52e643524797_15.context = .yes ∧
      e.sameSubject check_52e643524797_15.subject = .yes ∧
      ∀ v ∈ check_52e643524797_15.verbs, e.measure v check_52e643524797_15.subject = .yes) ∧
    review check_52e643524797_15 {e with outcome := f} = ((review check_52e643524797_15 e).1, f check_52e643524797_15.subject) :=
  ⟨recorded_iff check_52e643524797_15 e, outcome_independent check_52e643524797_15 e f⟩
example : tests check_52e643524797_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第十六条（节选）　本市依法保障各类创新主体平等获取创新资源、公平参与市场竞争、自主开展创新活动，破除限制创新要素自由流动的体制机制障碍。
工作措施与目标分列核对
-/
def check_502b691b0830_16 : Rule :=
  ⟨"本市依法", ["保障"], "各类创新主体平等获取创新资源、公平参与市场竞争、自主开展创新活动，破除限制创新要素自由流动的体制机制障碍"⟩
theorem rule_502b691b0830_16 (e : Evidence) (f : String → Fact) :
    ((review check_502b691b0830_16 e).1 = .recorded ↔
      check_502b691b0830_16.verbs ≠ [] ∧ e.scope check_502b691b0830_16.context = .yes ∧
      e.sameSubject check_502b691b0830_16.subject = .yes ∧
      ∀ v ∈ check_502b691b0830_16.verbs, e.measure v check_502b691b0830_16.subject = .yes) ∧
    review check_502b691b0830_16 {e with outcome := f} = ((review check_502b691b0830_16 e).1, f check_502b691b0830_16.subject) :=
  ⟨recorded_iff check_502b691b0830_16 e, outcome_independent check_502b691b0830_16 e f⟩
example : tests check_502b691b0830_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第二十条（节选）　本市支持和规范游戏动漫、数字影视、数字文学、数字音乐、网络直播、虚拟偶像、电子竞技等数字内容产业发展，培育虚拟现实、增强现实等沉浸式业态，探索创意内容消费新场景。
两项措施逐项核对
-/
def check_99ba332f51f2_20 : Rule :=
  ⟨"本市", ["支持", "规范"], "游戏动漫、数字影视、数字文学、数字音乐、网络直播、虚拟偶像、电子竞技等数字内容产业发展，培育虚拟现实、增强现实等沉浸式业态，探索创意内容消费新场景"⟩
theorem rule_99ba332f51f2_20 (e : Evidence) (f : String → Fact) :
    ((review check_99ba332f51f2_20 e).1 = .recorded ↔
      check_99ba332f51f2_20.verbs ≠ [] ∧ e.scope check_99ba332f51f2_20.context = .yes ∧
      e.sameSubject check_99ba332f51f2_20.subject = .yes ∧
      ∀ v ∈ check_99ba332f51f2_20.verbs, e.measure v check_99ba332f51f2_20.subject = .yes) ∧
    review check_99ba332f51f2_20 {e with outcome := f} = ((review check_99ba332f51f2_20 e).1, f check_99ba332f51f2_20.subject) :=
  ⟨recorded_iff check_99ba332f51f2_20 e, outcome_independent check_99ba332f51f2_20 e f⟩
example : tests check_99ba332f51f2_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第九条（节选）　本市支持开展数据安全相关法律法规和政策宣传解读，引导广播、电视、报刊、互联网等媒体开展数据安全保护公益宣传，提高全社会的数据安全保护意识和水平，形成全社会共同维护数据安全的良好氛围。
工作措施与目标分列核对
-/
def check_6bd4072b5580_9 : Rule :=
  ⟨"本市", ["支持"], "开展数据安全相关法律法规和政策宣传解读，引导广播、电视、报刊、互联网等媒体开展数据安全保护公益宣传，提高全社会的数据安全保护意识和水平，形成全社会共同维护数据安全的良好氛围"⟩
theorem rule_6bd4072b5580_9 (e : Evidence) (f : String → Fact) :
    ((review check_6bd4072b5580_9 e).1 = .recorded ↔
      check_6bd4072b5580_9.verbs ≠ [] ∧ e.scope check_6bd4072b5580_9.context = .yes ∧
      e.sameSubject check_6bd4072b5580_9.subject = .yes ∧
      ∀ v ∈ check_6bd4072b5580_9.verbs, e.measure v check_6bd4072b5580_9.subject = .yes) ∧
    review check_6bd4072b5580_9 {e with outcome := f} = ((review check_6bd4072b5580_9 e).1, f check_6bd4072b5580_9.subject) :=
  ⟨recorded_iff check_6bd4072b5580_9 e, outcome_independent check_6bd4072b5580_9 e f⟩
example : tests check_6bd4072b5580_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第九条（节选）　市、区县（自治县）人民政府鼓励社会资金投入旅游基础设施、配套设施建设和环境改造。
工作措施与目标分列核对
-/
def check_f9de6045d20c_9 : Rule :=
  ⟨"市、区县（自治县）人民政府", ["鼓励"], "社会资金投入旅游基础设施、配套设施建设和环境改造"⟩
theorem rule_f9de6045d20c_9 (e : Evidence) (f : String → Fact) :
    ((review check_f9de6045d20c_9 e).1 = .recorded ↔
      check_f9de6045d20c_9.verbs ≠ [] ∧ e.scope check_f9de6045d20c_9.context = .yes ∧
      e.sameSubject check_f9de6045d20c_9.subject = .yes ∧
      ∀ v ∈ check_f9de6045d20c_9.verbs, e.measure v check_f9de6045d20c_9.subject = .yes) ∧
    review check_f9de6045d20c_9 {e with outcome := f} = ((review check_f9de6045d20c_9 e).1, f check_f9de6045d20c_9.subject) :=
  ⟨recorded_iff check_f9de6045d20c_9 e, outcome_independent check_f9de6045d20c_9 e f⟩
example : tests check_f9de6045d20c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十三条（节选）　本市支持智能网联汽车有关数据依法合理有效利用，建立健全智能网联汽车产业链上下游数据开发利用的合作机制，鼓励开发数据服务产品。
工作措施与目标分列核对
-/
def check_9b47cd5a9146_13 : Rule :=
  ⟨"本市", ["支持"], "智能网联汽车有关数据依法合理有效利用，建立健全智能网联汽车产业链上下游数据开发利用的合作机制，鼓励开发数据服务产品"⟩
theorem rule_9b47cd5a9146_13 (e : Evidence) (f : String → Fact) :
    ((review check_9b47cd5a9146_13 e).1 = .recorded ↔
      check_9b47cd5a9146_13.verbs ≠ [] ∧ e.scope check_9b47cd5a9146_13.context = .yes ∧
      e.sameSubject check_9b47cd5a9146_13.subject = .yes ∧
      ∀ v ∈ check_9b47cd5a9146_13.verbs, e.measure v check_9b47cd5a9146_13.subject = .yes) ∧
    review check_9b47cd5a9146_13 {e with outcome := f} = ((review check_9b47cd5a9146_13 e).1, f check_9b47cd5a9146_13.subject) :=
  ⟨recorded_iff check_9b47cd5a9146_13 e, outcome_independent check_9b47cd5a9146_13 e f⟩
example : tests check_9b47cd5a9146_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第二十一条（节选）　鼓励社会捐资支持寄宿制学校和托管服务机构建设。
工作措施与目标分列核对
-/
def check_3319b6f498f7_21 : Rule :=
  ⟨"", ["鼓励"], "社会捐资支持寄宿制学校和托管服务机构建设"⟩
theorem rule_3319b6f498f7_21 (e : Evidence) (f : String → Fact) :
    ((review check_3319b6f498f7_21 e).1 = .recorded ↔
      check_3319b6f498f7_21.verbs ≠ [] ∧ e.scope check_3319b6f498f7_21.context = .yes ∧
      e.sameSubject check_3319b6f498f7_21.subject = .yes ∧
      ∀ v ∈ check_3319b6f498f7_21.verbs, e.measure v check_3319b6f498f7_21.subject = .yes) ∧
    review check_3319b6f498f7_21 {e with outcome := f} = ((review check_3319b6f498f7_21 e).1, f check_3319b6f498f7_21.subject) :=
  ⟨recorded_iff check_3319b6f498f7_21 e, outcome_independent check_3319b6f498f7_21 e f⟩
example : tests check_3319b6f498f7_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第九条（节选）　鼓励和支持档案科学研究和技术创新，加强政策引导、资金支持和人才培养，促进科技与档案工作紧密结合，推动科技成果在档案工作中的转化和应用。
两项措施逐项核对
-/
def check_c2fc4ef72123_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "档案科学研究和技术创新，加强政策引导、资金支持和人才培养，促进科技与档案工作紧密结合，推动科技成果在档案工作中的转化和应用"⟩
theorem rule_c2fc4ef72123_9 (e : Evidence) (f : String → Fact) :
    ((review check_c2fc4ef72123_9 e).1 = .recorded ↔
      check_c2fc4ef72123_9.verbs ≠ [] ∧ e.scope check_c2fc4ef72123_9.context = .yes ∧
      e.sameSubject check_c2fc4ef72123_9.subject = .yes ∧
      ∀ v ∈ check_c2fc4ef72123_9.verbs, e.measure v check_c2fc4ef72123_9.subject = .yes) ∧
    review check_c2fc4ef72123_9 {e with outcome := f} = ((review check_c2fc4ef72123_9 e).1, f check_c2fc4ef72123_9.subject) :=
  ⟨recorded_iff check_c2fc4ef72123_9 e, outcome_independent check_c2fc4ef72123_9 e f⟩
example : tests check_c2fc4ef72123_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十五条（节选）　政府鼓励和支持提供电信、广播电视服务的单位对盲人、听力残疾人、言语残疾人给予优惠。
两项措施逐项核对
-/
def check_f2bf49c1e2d0_35 : Rule :=
  ⟨"政府", ["鼓励", "支持"], "提供电信、广播电视服务的单位对盲人、听力残疾人、言语残疾人给予优惠"⟩
theorem rule_f2bf49c1e2d0_35 (e : Evidence) (f : String → Fact) :
    ((review check_f2bf49c1e2d0_35 e).1 = .recorded ↔
      check_f2bf49c1e2d0_35.verbs ≠ [] ∧ e.scope check_f2bf49c1e2d0_35.context = .yes ∧
      e.sameSubject check_f2bf49c1e2d0_35.subject = .yes ∧
      ∀ v ∈ check_f2bf49c1e2d0_35.verbs, e.measure v check_f2bf49c1e2d0_35.subject = .yes) ∧
    review check_f2bf49c1e2d0_35 {e with outcome := f} = ((review check_f2bf49c1e2d0_35 e).1, f check_f2bf49c1e2d0_35.subject) :=
  ⟨recorded_iff check_f2bf49c1e2d0_35 e, outcome_independent check_f2bf49c1e2d0_35 e f⟩
example : tests check_f2bf49c1e2d0_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十三条（节选）　本市保障民营经济组织依法平等使用各类生产要素和公共服务资源，依法平等适用支持发展政策。
工作措施与目标分列核对
-/
def check_b9136bcbbbc2_13 : Rule :=
  ⟨"本市", ["保障"], "民营经济组织依法平等使用各类生产要素和公共服务资源，依法平等适用支持发展政策"⟩
theorem rule_b9136bcbbbc2_13 (e : Evidence) (f : String → Fact) :
    ((review check_b9136bcbbbc2_13 e).1 = .recorded ↔
      check_b9136bcbbbc2_13.verbs ≠ [] ∧ e.scope check_b9136bcbbbc2_13.context = .yes ∧
      e.sameSubject check_b9136bcbbbc2_13.subject = .yes ∧
      ∀ v ∈ check_b9136bcbbbc2_13.verbs, e.measure v check_b9136bcbbbc2_13.subject = .yes) ∧
    review check_b9136bcbbbc2_13 {e with outcome := f} = ((review check_b9136bcbbbc2_13 e).1, f check_b9136bcbbbc2_13.subject) :=
  ⟨recorded_iff check_b9136bcbbbc2_13 e, outcome_independent check_b9136bcbbbc2_13 e f⟩
example : tests check_b9136bcbbbc2_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十四条（节选）　市、区县（自治县）人民政府及其有关部门应当采取措施，推动金融机构建立增设发放贷款条件、中止发放贷款或者提前收回贷款等提前通报制度，为民营经济组织提供金融预警。
工作措施与目标分列核对
-/
def check_b9136bcbbbc2_24 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门应当", ["采取"], "措施，推动金融机构建立增设发放贷款条件、中止发放贷款或者提前收回贷款等提前通报制度，为民营经济组织提供金融预警"⟩
theorem rule_b9136bcbbbc2_24 (e : Evidence) (f : String → Fact) :
    ((review check_b9136bcbbbc2_24 e).1 = .recorded ↔
      check_b9136bcbbbc2_24.verbs ≠ [] ∧ e.scope check_b9136bcbbbc2_24.context = .yes ∧
      e.sameSubject check_b9136bcbbbc2_24.subject = .yes ∧
      ∀ v ∈ check_b9136bcbbbc2_24.verbs, e.measure v check_b9136bcbbbc2_24.subject = .yes) ∧
    review check_b9136bcbbbc2_24 {e with outcome := f} = ((review check_b9136bcbbbc2_24 e).1, f check_b9136bcbbbc2_24.subject) :=
  ⟨recorded_iff check_b9136bcbbbc2_24 e, outcome_independent check_b9136bcbbbc2_24 e f⟩
example : tests check_b9136bcbbbc2_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十五条（节选）　本市落实国家小型微型民营经济组织金融服务差异化政策，引导金融机构合理设置不良贷款容忍度、建立健全尽职免责机制、提升专业服务能力，提高为民营经济组织提供金融服务的水平。
工作措施与目标分列核对
-/
def check_b9136bcbbbc2_25 : Rule :=
  ⟨"本市", ["落实"], "国家小型微型民营经济组织金融服务差异化政策，引导金融机构合理设置不良贷款容忍度、建立健全尽职免责机制、提升专业服务能力，提高为民营经济组织提供金融服务的水平"⟩
theorem rule_b9136bcbbbc2_25 (e : Evidence) (f : String → Fact) :
    ((review check_b9136bcbbbc2_25 e).1 = .recorded ↔
      check_b9136bcbbbc2_25.verbs ≠ [] ∧ e.scope check_b9136bcbbbc2_25.context = .yes ∧
      e.sameSubject check_b9136bcbbbc2_25.subject = .yes ∧
      ∀ v ∈ check_b9136bcbbbc2_25.verbs, e.measure v check_b9136bcbbbc2_25.subject = .yes) ∧
    review check_b9136bcbbbc2_25 {e with outcome := f} = ((review check_b9136bcbbbc2_25 e).1, f check_b9136bcbbbc2_25.subject) :=
  ⟨recorded_iff check_b9136bcbbbc2_25 e, outcome_independent check_b9136bcbbbc2_25 e f⟩
example : tests check_b9136bcbbbc2_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第九条（节选）　支持航运服务集聚区建设，鼓励吸引国际国内航运企业入驻，推动航运交易、金融保险、商贸结算、海事法律、航运技术、航运人才、物流代理、航运信息服务等要素集聚，推进现代航运服务业高质量发展。
工作措施与目标分列核对
-/
def check_fe14586dbbc0_9 : Rule :=
  ⟨"", ["支持"], "航运服务集聚区建设，鼓励吸引国际国内航运企业入驻，推动航运交易、金融保险、商贸结算、海事法律、航运技术、航运人才、物流代理、航运信息服务等要素集聚，推进现代航运服务业高质量发展"⟩
theorem rule_fe14586dbbc0_9 (e : Evidence) (f : String → Fact) :
    ((review check_fe14586dbbc0_9 e).1 = .recorded ↔
      check_fe14586dbbc0_9.verbs ≠ [] ∧ e.scope check_fe14586dbbc0_9.context = .yes ∧
      e.sameSubject check_fe14586dbbc0_9.subject = .yes ∧
      ∀ v ∈ check_fe14586dbbc0_9.verbs, e.measure v check_fe14586dbbc0_9.subject = .yes) ∧
    review check_fe14586dbbc0_9 {e with outcome := f} = ((review check_fe14586dbbc0_9 e).1, f check_fe14586dbbc0_9.subject) :=
  ⟨recorded_iff check_fe14586dbbc0_9 e, outcome_independent check_fe14586dbbc0_9 e f⟩
example : tests check_fe14586dbbc0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十一条（节选）　烟草专卖行政主管部门组织同级质量技术监督等有关部门和烟叶种植者代表组成烟叶评级复核小组。
工作措施与目标分列核对
-/
def check_a833291cc530_11 : Rule :=
  ⟨"烟草专卖行政主管部门", ["组织"], "同级质量技术监督等有关部门和烟叶种植者代表组成烟叶评级复核小组"⟩
theorem rule_a833291cc530_11 (e : Evidence) (f : String → Fact) :
    ((review check_a833291cc530_11 e).1 = .recorded ↔
      check_a833291cc530_11.verbs ≠ [] ∧ e.scope check_a833291cc530_11.context = .yes ∧
      e.sameSubject check_a833291cc530_11.subject = .yes ∧
      ∀ v ∈ check_a833291cc530_11.verbs, e.measure v check_a833291cc530_11.subject = .yes) ∧
    review check_a833291cc530_11 {e with outcome := f} = ((review check_a833291cc530_11 e).1, f check_a833291cc530_11.subject) :=
  ⟨recorded_iff check_a833291cc530_11 e, outcome_independent check_a833291cc530_11 e f⟩
example : tests check_a833291cc530_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第六十五条（节选）　鼓励物业服务企业拓展家政服务、信息服务、养老服务、健康服务等其他生活性服务领域。
工作措施与目标分列核对
-/
def check_53b44a05d5c7_65 : Rule :=
  ⟨"", ["鼓励"], "物业服务企业拓展家政服务、信息服务、养老服务、健康服务等其他生活性服务领域"⟩
theorem rule_53b44a05d5c7_65 (e : Evidence) (f : String → Fact) :
    ((review check_53b44a05d5c7_65 e).1 = .recorded ↔
      check_53b44a05d5c7_65.verbs ≠ [] ∧ e.scope check_53b44a05d5c7_65.context = .yes ∧
      e.sameSubject check_53b44a05d5c7_65.subject = .yes ∧
      ∀ v ∈ check_53b44a05d5c7_65.verbs, e.measure v check_53b44a05d5c7_65.subject = .yes) ∧
    review check_53b44a05d5c7_65 {e with outcome := f} = ((review check_53b44a05d5c7_65 e).1, f check_53b44a05d5c7_65.subject) :=
  ⟨recorded_iff check_53b44a05d5c7_65 e, outcome_independent check_53b44a05d5c7_65 e f⟩
example : tests check_53b44a05d5c7_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三条（节选）　本市建立健全分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，逐步实现生活垃圾减量化、资源化、无害化。
工作措施与目标分列核对
-/
def check_087a2ec4ec71_3 : Rule :=
  ⟨"本市", ["建立"], "健全分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，逐步实现生活垃圾减量化、资源化、无害化"⟩
theorem rule_087a2ec4ec71_3 (e : Evidence) (f : String → Fact) :
    ((review check_087a2ec4ec71_3 e).1 = .recorded ↔
      check_087a2ec4ec71_3.verbs ≠ [] ∧ e.scope check_087a2ec4ec71_3.context = .yes ∧
      e.sameSubject check_087a2ec4ec71_3.subject = .yes ∧
      ∀ v ∈ check_087a2ec4ec71_3.verbs, e.measure v check_087a2ec4ec71_3.subject = .yes) ∧
    review check_087a2ec4ec71_3 {e with outcome := f} = ((review check_087a2ec4ec71_3 e).1, f check_087a2ec4ec71_3.subject) :=
  ⟨recorded_iff check_087a2ec4ec71_3 e, outcome_independent check_087a2ec4ec71_3 e f⟩
example : tests check_087a2ec4ec71_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第三条（节选）　市、区县（自治县）人民政府依法建立健全电信监管规则，加强对电信业务经营者资费行为的监管，维护消费者合法权益。
工作措施与目标分列核对
-/
def check_e02e0e62e5fa_3 : Rule :=
  ⟨"市、区县（自治县）人民政府依法", ["建立"], "健全电信监管规则，加强对电信业务经营者资费行为的监管，维护消费者合法权益"⟩
theorem rule_e02e0e62e5fa_3 (e : Evidence) (f : String → Fact) :
    ((review check_e02e0e62e5fa_3 e).1 = .recorded ↔
      check_e02e0e62e5fa_3.verbs ≠ [] ∧ e.scope check_e02e0e62e5fa_3.context = .yes ∧
      e.sameSubject check_e02e0e62e5fa_3.subject = .yes ∧
      ∀ v ∈ check_e02e0e62e5fa_3.verbs, e.measure v check_e02e0e62e5fa_3.subject = .yes) ∧
    review check_e02e0e62e5fa_3 {e with outcome := f} = ((review check_e02e0e62e5fa_3 e).1, f check_e02e0e62e5fa_3.subject) :=
  ⟨recorded_iff check_e02e0e62e5fa_3 e, outcome_independent check_e02e0e62e5fa_3 e f⟩
example : tests check_e02e0e62e5fa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十七条（节选）　鼓励公证机构参与矛盾纠纷化解工作，依法开展家事、商事等领域公证活动，有效预防化解矛盾纠纷。
工作措施与目标分列核对
-/
def check_1200e13e8daf_27 : Rule :=
  ⟨"", ["鼓励"], "公证机构参与矛盾纠纷化解工作，依法开展家事、商事等领域公证活动，有效预防化解矛盾纠纷"⟩
theorem rule_1200e13e8daf_27 (e : Evidence) (f : String → Fact) :
    ((review check_1200e13e8daf_27 e).1 = .recorded ↔
      check_1200e13e8daf_27.verbs ≠ [] ∧ e.scope check_1200e13e8daf_27.context = .yes ∧
      e.sameSubject check_1200e13e8daf_27.subject = .yes ∧
      ∀ v ∈ check_1200e13e8daf_27.verbs, e.measure v check_1200e13e8daf_27.subject = .yes) ∧
    review check_1200e13e8daf_27 {e with outcome := f} = ((review check_1200e13e8daf_27 e).1, f check_1200e13e8daf_27.subject) :=
  ⟨recorded_iff check_1200e13e8daf_27 e, outcome_independent check_1200e13e8daf_27 e f⟩
example : tests check_1200e13e8daf_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第九条（节选）　市、区县（自治县）人民政府支持鼓励开展矿产资源勘查、开采和保护的科学技术研究。
工作措施与目标分列核对
-/
def check_6a8481b08d26_9 : Rule :=
  ⟨"市、区县（自治县）人民政府", ["支持"], "鼓励开展矿产资源勘查、开采和保护的科学技术研究"⟩
theorem rule_6a8481b08d26_9 (e : Evidence) (f : String → Fact) :
    ((review check_6a8481b08d26_9 e).1 = .recorded ↔
      check_6a8481b08d26_9.verbs ≠ [] ∧ e.scope check_6a8481b08d26_9.context = .yes ∧
      e.sameSubject check_6a8481b08d26_9.subject = .yes ∧
      ∀ v ∈ check_6a8481b08d26_9.verbs, e.measure v check_6a8481b08d26_9.subject = .yes) ∧
    review check_6a8481b08d26_9 {e with outcome := f} = ((review check_6a8481b08d26_9 e).1, f check_6a8481b08d26_9.subject) :=
  ⟨recorded_iff check_6a8481b08d26_9 e, outcome_independent check_6a8481b08d26_9 e f⟩
example : tests check_6a8481b08d26_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十二条（节选）　本市全面推进社会保障、教育科研、劳动用工、环境保护和节约能源等领域社会诚信建设，鼓励社会成员之间以诚相待、以信为本、信守承诺，促进社会文明进步，实现社会和谐稳定。
工作措施与目标分列核对
-/
def check_380fb232551f_12 : Rule :=
  ⟨"本市全面", ["推进"], "社会保障、教育科研、劳动用工、环境保护和节约能源等领域社会诚信建设，鼓励社会成员之间以诚相待、以信为本、信守承诺，促进社会文明进步，实现社会和谐稳定"⟩
theorem rule_380fb232551f_12 (e : Evidence) (f : String → Fact) :
    ((review check_380fb232551f_12 e).1 = .recorded ↔
      check_380fb232551f_12.verbs ≠ [] ∧ e.scope check_380fb232551f_12.context = .yes ∧
      e.sameSubject check_380fb232551f_12.subject = .yes ∧
      ∀ v ∈ check_380fb232551f_12.verbs, e.measure v check_380fb232551f_12.subject = .yes) ∧
    review check_380fb232551f_12 {e with outcome := f} = ((review check_380fb232551f_12 e).1, f check_380fb232551f_12.subject) :=
  ⟨recorded_iff check_380fb232551f_12 e, outcome_independent check_380fb232551f_12 e f⟩
example : tests check_380fb232551f_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第七条（节选）　支持和促进科普工作对外交流与合作。
两项措施逐项核对
-/
def check_2d5068a3b091_7 : Rule :=
  ⟨"", ["支持", "促进"], "科普工作对外交流与合作"⟩
theorem rule_2d5068a3b091_7 (e : Evidence) (f : String → Fact) :
    ((review check_2d5068a3b091_7 e).1 = .recorded ↔
      check_2d5068a3b091_7.verbs ≠ [] ∧ e.scope check_2d5068a3b091_7.context = .yes ∧
      e.sameSubject check_2d5068a3b091_7.subject = .yes ∧
      ∀ v ∈ check_2d5068a3b091_7.verbs, e.measure v check_2d5068a3b091_7.subject = .yes) ∧
    review check_2d5068a3b091_7 {e with outcome := f} = ((review check_2d5068a3b091_7 e).1, f check_2d5068a3b091_7.subject) :=
  ⟨recorded_iff check_2d5068a3b091_7 e, outcome_independent check_2d5068a3b091_7 e f⟩
example : tests check_2d5068a3b091_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第七条（节选）　市、区县（自治县）人民政府及其有关部门应当弘扬科学家精神，积极营造尊重知识、崇尚创新、尊重人才、热爱科学、献身科学的社会氛围。
工作措施与目标分列核对
-/
def check_5d8cb914bc4c_7 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门应当", ["弘扬"], "科学家精神，积极营造尊重知识、崇尚创新、尊重人才、热爱科学、献身科学的社会氛围"⟩
theorem rule_5d8cb914bc4c_7 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_7 e).1 = .recorded ↔
      check_5d8cb914bc4c_7.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_7.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_7.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_7.verbs, e.measure v check_5d8cb914bc4c_7.subject = .yes) ∧
    review check_5d8cb914bc4c_7 {e with outcome := f} = ((review check_5d8cb914bc4c_7 e).1, f check_5d8cb914bc4c_7.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_7 e, outcome_independent check_5d8cb914bc4c_7 e f⟩
example : tests check_5d8cb914bc4c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十四条（节选）　本市建立红色资源联线保护传承机制，推动全市红色资源互联互通互动，在重要红色资源集中的区域规划连片保护工程，打造特色红色资源保护传承示范区。
工作措施与目标分列核对
-/
def check_460a103c8bc2_14 : Rule :=
  ⟨"本市", ["建立"], "红色资源联线保护传承机制，推动全市红色资源互联互通互动，在重要红色资源集中的区域规划连片保护工程，打造特色红色资源保护传承示范区"⟩
theorem rule_460a103c8bc2_14 (e : Evidence) (f : String → Fact) :
    ((review check_460a103c8bc2_14 e).1 = .recorded ↔
      check_460a103c8bc2_14.verbs ≠ [] ∧ e.scope check_460a103c8bc2_14.context = .yes ∧
      e.sameSubject check_460a103c8bc2_14.subject = .yes ∧
      ∀ v ∈ check_460a103c8bc2_14.verbs, e.measure v check_460a103c8bc2_14.subject = .yes) ∧
    review check_460a103c8bc2_14 {e with outcome := f} = ((review check_460a103c8bc2_14 e).1, f check_460a103c8bc2_14.subject) :=
  ⟨recorded_iff check_460a103c8bc2_14 e, outcome_independent check_460a103c8bc2_14 e f⟩
example : tests check_460a103c8bc2_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十八条（节选）　鼓励建设老年宜居社区，引导开发老年宜居住宅，鼓励家庭成员与老年人共同生活或者就近居住。
工作措施与目标分列核对
-/
def check_829fc067c267_58 : Rule :=
  ⟨"", ["鼓励"], "建设老年宜居社区，引导开发老年宜居住宅，鼓励家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_829fc067c267_58 (e : Evidence) (f : String → Fact) :
    ((review check_829fc067c267_58 e).1 = .recorded ↔
      check_829fc067c267_58.verbs ≠ [] ∧ e.scope check_829fc067c267_58.context = .yes ∧
      e.sameSubject check_829fc067c267_58.subject = .yes ∧
      ∀ v ∈ check_829fc067c267_58.verbs, e.measure v check_829fc067c267_58.subject = .yes) ∧
    review check_829fc067c267_58 {e with outcome := f} = ((review check_829fc067c267_58 e).1, f check_829fc067c267_58.subject) :=
  ⟨recorded_iff check_829fc067c267_58 e, outcome_independent check_829fc067c267_58 e f⟩
example : tests check_829fc067c267_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第五条（节选）　工会组织代表和维护职工权益，对职工权益保障工作依法进行监督。
工作措施与目标分列核对
-/
def check_a8a6f7291199_5 : Rule :=
  ⟨"工会", ["组织"], "代表和维护职工权益，对职工权益保障工作依法进行监督"⟩
theorem rule_a8a6f7291199_5 (e : Evidence) (f : String → Fact) :
    ((review check_a8a6f7291199_5 e).1 = .recorded ↔
      check_a8a6f7291199_5.verbs ≠ [] ∧ e.scope check_a8a6f7291199_5.context = .yes ∧
      e.sameSubject check_a8a6f7291199_5.subject = .yes ∧
      ∀ v ∈ check_a8a6f7291199_5.verbs, e.measure v check_a8a6f7291199_5.subject = .yes) ∧
    review check_a8a6f7291199_5 {e with outcome := f} = ((review check_a8a6f7291199_5 e).1, f check_a8a6f7291199_5.subject) :=
  ⟨recorded_iff check_a8a6f7291199_5 e, outcome_independent check_a8a6f7291199_5 e f⟩
example : tests check_a8a6f7291199_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第二十九条（节选）　本市推动发展能源管理智慧化，推进物联网、大数据等技术与能源生产、传输、存储、消费以及能源市场深度融合，提高能源生产和利用效率。
工作措施与目标分列核对
-/
def check_e23e4cd68bef_29 : Rule :=
  ⟨"本市", ["推动"], "发展能源管理智慧化，推进物联网、大数据等技术与能源生产、传输、存储、消费以及能源市场深度融合，提高能源生产和利用效率"⟩
theorem rule_e23e4cd68bef_29 (e : Evidence) (f : String → Fact) :
    ((review check_e23e4cd68bef_29 e).1 = .recorded ↔
      check_e23e4cd68bef_29.verbs ≠ [] ∧ e.scope check_e23e4cd68bef_29.context = .yes ∧
      e.sameSubject check_e23e4cd68bef_29.subject = .yes ∧
      ∀ v ∈ check_e23e4cd68bef_29.verbs, e.measure v check_e23e4cd68bef_29.subject = .yes) ∧
    review check_e23e4cd68bef_29 {e with outcome := f} = ((review check_e23e4cd68bef_29 e).1, f check_e23e4cd68bef_29.subject) :=
  ⟨recorded_iff check_e23e4cd68bef_29 e, outcome_independent check_e23e4cd68bef_29 e f⟩
example : tests check_e23e4cd68bef_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十三条（节选）　鼓励、引导金融机构通过创新信贷产品、发展绿色信贷、拓宽担保范围等多种途径增加对节能项目的信贷支持，为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目提供优惠贷款。
两项措施逐项核对
-/
def check_e23e4cd68bef_33 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构通过创新信贷产品、发展绿色信贷、拓宽担保范围等多种途径增加对节能项目的信贷支持，为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目提供优惠贷款"⟩
theorem rule_e23e4cd68bef_33 (e : Evidence) (f : String → Fact) :
    ((review check_e23e4cd68bef_33 e).1 = .recorded ↔
      check_e23e4cd68bef_33.verbs ≠ [] ∧ e.scope check_e23e4cd68bef_33.context = .yes ∧
      e.sameSubject check_e23e4cd68bef_33.subject = .yes ∧
      ∀ v ∈ check_e23e4cd68bef_33.verbs, e.measure v check_e23e4cd68bef_33.subject = .yes) ∧
    review check_e23e4cd68bef_33 {e with outcome := f} = ((review check_e23e4cd68bef_33 e).1, f check_e23e4cd68bef_33.subject) :=
  ⟨recorded_iff check_e23e4cd68bef_33 e, outcome_independent check_e23e4cd68bef_33 e f⟩
example : tests check_e23e4cd68bef_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第十五条（节选）　国家推行多种造林形式，鼓励单位和个人承包、租赁、购买宜林荒山的使用权造林。
工作措施与目标分列核对
-/
def check_57f5748c07d4_15 : Rule :=
  ⟨"国家", ["推行"], "多种造林形式，鼓励单位和个人承包、租赁、购买宜林荒山的使用权造林"⟩
theorem rule_57f5748c07d4_15 (e : Evidence) (f : String → Fact) :
    ((review check_57f5748c07d4_15 e).1 = .recorded ↔
      check_57f5748c07d4_15.verbs ≠ [] ∧ e.scope check_57f5748c07d4_15.context = .yes ∧
      e.sameSubject check_57f5748c07d4_15.subject = .yes ∧
      ∀ v ∈ check_57f5748c07d4_15.verbs, e.measure v check_57f5748c07d4_15.subject = .yes) ∧
    review check_57f5748c07d4_15 {e with outcome := f} = ((review check_57f5748c07d4_15 e).1, f check_57f5748c07d4_15.subject) :=
  ⟨recorded_iff check_57f5748c07d4_15 e, outcome_independent check_57f5748c07d4_15 e f⟩
example : tests check_57f5748c07d4_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二十四条（节选）　国家保护林地、林木所有者和使用者的合法权益。
工作措施与目标分列核对
-/
def check_57f5748c07d4_24 : Rule :=
  ⟨"国家", ["保护"], "林地、林木所有者和使用者的合法权益"⟩
theorem rule_57f5748c07d4_24 (e : Evidence) (f : String → Fact) :
    ((review check_57f5748c07d4_24 e).1 = .recorded ↔
      check_57f5748c07d4_24.verbs ≠ [] ∧ e.scope check_57f5748c07d4_24.context = .yes ∧
      e.sameSubject check_57f5748c07d4_24.subject = .yes ∧
      ∀ v ∈ check_57f5748c07d4_24.verbs, e.measure v check_57f5748c07d4_24.subject = .yes) ∧
    review check_57f5748c07d4_24 {e with outcome := f} = ((review check_57f5748c07d4_24 e).1, f check_57f5748c07d4_24.subject) :=
  ⟨recorded_iff check_57f5748c07d4_24 e, outcome_independent check_57f5748c07d4_24 e f⟩
example : tests check_57f5748c07d4_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
