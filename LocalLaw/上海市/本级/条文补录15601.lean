import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三条（节选）　本市坚持中西医并重，推动中医西医相互学习、相互补充、协调发展，促进中西医结合。
地方行动与政策成效分开记录
-/
def check_081afdb5775d_3 : Rule :=
  ⟨"本市", ["坚持"], "中西医并重，推动中医西医相互学习、相互补充、协调发展，促进中西医结合"⟩
theorem rule_081afdb5775d_3 (e : Evidence) (f : String → Fact) :
    ((review check_081afdb5775d_3 e).1 = .recorded ↔
      check_081afdb5775d_3.verbs ≠ [] ∧ e.scope check_081afdb5775d_3.context = .yes ∧
      e.sameSubject check_081afdb5775d_3.subject = .yes ∧
      ∀ v ∈ check_081afdb5775d_3.verbs, e.measure v check_081afdb5775d_3.subject = .yes) ∧
    review check_081afdb5775d_3 {e with outcome := f} = ((review check_081afdb5775d_3 e).1, f check_081afdb5775d_3.subject) :=
  ⟨recorded_iff check_081afdb5775d_3 e, outcome_independent check_081afdb5775d_3 e f⟩
example : tests check_081afdb5775d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第九条（节选）　本市推动建立长三角中医药协同发展机制，加强区域中医药合作，搭建中医药传承创新发展平台，推进中医药服务、教育、科研、产业等共建发展。
地方行动与政策成效分开记录
-/
def check_081afdb5775d_9 : Rule :=
  ⟨"本市", ["推动"], "建立长三角中医药协同发展机制，加强区域中医药合作，搭建中医药传承创新发展平台，推进中医药服务、教育、科研、产业等共建发展"⟩
theorem rule_081afdb5775d_9 (e : Evidence) (f : String → Fact) :
    ((review check_081afdb5775d_9 e).1 = .recorded ↔
      check_081afdb5775d_9.verbs ≠ [] ∧ e.scope check_081afdb5775d_9.context = .yes ∧
      e.sameSubject check_081afdb5775d_9.subject = .yes ∧
      ∀ v ∈ check_081afdb5775d_9.verbs, e.measure v check_081afdb5775d_9.subject = .yes) ∧
    review check_081afdb5775d_9 {e with outcome := f} = ((review check_081afdb5775d_9 e).1, f check_081afdb5775d_9.subject) :=
  ⟨recorded_iff check_081afdb5775d_9 e, outcome_independent check_081afdb5775d_9 e f⟩
example : tests check_081afdb5775d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第十一条（节选）　本市支持社会力量投资中医药事业，鼓励组织和个人捐赠、资助中医药事业。
地方行动与政策成效分开记录
-/
def check_081afdb5775d_11 : Rule :=
  ⟨"本市", ["支持"], "社会力量投资中医药事业，鼓励组织和个人捐赠、资助中医药事业"⟩
theorem rule_081afdb5775d_11 (e : Evidence) (f : String → Fact) :
    ((review check_081afdb5775d_11 e).1 = .recorded ↔
      check_081afdb5775d_11.verbs ≠ [] ∧ e.scope check_081afdb5775d_11.context = .yes ∧
      e.sameSubject check_081afdb5775d_11.subject = .yes ∧
      ∀ v ∈ check_081afdb5775d_11.verbs, e.measure v check_081afdb5775d_11.subject = .yes) ∧
    review check_081afdb5775d_11 {e with outcome := f} = ((review check_081afdb5775d_11 e).1, f check_081afdb5775d_11.subject) :=
  ⟨recorded_iff check_081afdb5775d_11 e, outcome_independent check_081afdb5775d_11 e f⟩
example : tests check_081afdb5775d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六条（节选）　本市落实最严格的耕地保护制度，建立市、区、乡镇三级耕地保护责任机制，完善耕地保护责任目标考核，实施耕地用途管制，严守耕地和永久基本农田保护红线，严格实行占用耕地补偿，健全耕地数量和质量监测监管机制。
地方行动与政策成效分开记录
-/
def check_94f4eb59eabd_6 : Rule :=
  ⟨"本市", ["落实"], "最严格的耕地保护制度，建立市、区、乡镇三级耕地保护责任机制，完善耕地保护责任目标考核，实施耕地用途管制，严守耕地和永久基本农田保护红线，严格实行占用耕地补偿，健全耕地数量和质量监测监管机制"⟩
theorem rule_94f4eb59eabd_6 (e : Evidence) (f : String → Fact) :
    ((review check_94f4eb59eabd_6 e).1 = .recorded ↔
      check_94f4eb59eabd_6.verbs ≠ [] ∧ e.scope check_94f4eb59eabd_6.context = .yes ∧
      e.sameSubject check_94f4eb59eabd_6.subject = .yes ∧
      ∀ v ∈ check_94f4eb59eabd_6.verbs, e.measure v check_94f4eb59eabd_6.subject = .yes) ∧
    review check_94f4eb59eabd_6 {e with outcome := f} = ((review check_94f4eb59eabd_6 e).1, f check_94f4eb59eabd_6.subject) :=
  ⟨recorded_iff check_94f4eb59eabd_6 e, outcome_independent check_94f4eb59eabd_6 e f⟩
example : tests check_94f4eb59eabd_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十八条（节选）　本市依法加强农业、乡村的年度统计工作，健全科学统计指标体系，改进统计调查方法，提高统计科学性，准确、及时反映乡村振兴战略实施情况，为制定乡村振兴政策提供支撑。
地方行动与政策成效分开记录
-/
def check_94f4eb59eabd_68 : Rule :=
  ⟨"本市依法", ["加强"], "农业、乡村的年度统计工作，健全科学统计指标体系，改进统计调查方法，提高统计科学性，准确、及时反映乡村振兴战略实施情况，为制定乡村振兴政策提供支撑"⟩
theorem rule_94f4eb59eabd_68 (e : Evidence) (f : String → Fact) :
    ((review check_94f4eb59eabd_68 e).1 = .recorded ↔
      check_94f4eb59eabd_68.verbs ≠ [] ∧ e.scope check_94f4eb59eabd_68.context = .yes ∧
      e.sameSubject check_94f4eb59eabd_68.subject = .yes ∧
      ∀ v ∈ check_94f4eb59eabd_68.verbs, e.measure v check_94f4eb59eabd_68.subject = .yes) ∧
    review check_94f4eb59eabd_68 {e with outcome := f} = ((review check_94f4eb59eabd_68 e).1, f check_94f4eb59eabd_68.subject) :=
  ⟨recorded_iff check_94f4eb59eabd_68 e, outcome_independent check_94f4eb59eabd_68 e f⟩
example : tests check_94f4eb59eabd_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第十一条（节选）　建立代表提出建议、批评和意见前沟通机制。
地方行动与政策成效分开记录
-/
def check_51bcb0cf8e0a_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "代表提出建议、批评和意见前沟通机制"⟩
theorem rule_51bcb0cf8e0a_11 (e : Evidence) (f : String → Fact) :
    ((review check_51bcb0cf8e0a_11 e).1 = .recorded ↔
      check_51bcb0cf8e0a_11.verbs ≠ [] ∧ e.scope check_51bcb0cf8e0a_11.context = .yes ∧
      e.sameSubject check_51bcb0cf8e0a_11.subject = .yes ∧
      ∀ v ∈ check_51bcb0cf8e0a_11.verbs, e.measure v check_51bcb0cf8e0a_11.subject = .yes) ∧
    review check_51bcb0cf8e0a_11 {e with outcome := f} = ((review check_51bcb0cf8e0a_11 e).1, f check_51bcb0cf8e0a_11.subject) :=
  ⟨recorded_iff check_51bcb0cf8e0a_11 e, outcome_independent check_51bcb0cf8e0a_11 e f⟩
example : tests check_51bcb0cf8e0a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_7de648ef3620_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_7de648ef3620_3 (e : Evidence) (f : String → Fact) :
    ((review check_7de648ef3620_3 e).1 = .recorded ↔
      check_7de648ef3620_3.verbs ≠ [] ∧ e.scope check_7de648ef3620_3.context = .yes ∧
      e.sameSubject check_7de648ef3620_3.subject = .yes ∧
      ∀ v ∈ check_7de648ef3620_3.verbs, e.measure v check_7de648ef3620_3.subject = .yes) ∧
    review check_7de648ef3620_3 {e with outcome := f} = ((review check_7de648ef3620_3 e).1, f check_7de648ef3620_3.subject) :=
  ⟨recorded_iff check_7de648ef3620_3 e, outcome_independent check_7de648ef3620_3 e f⟩
example : tests check_7de648ef3620_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第四条（节选）　本市建立市、区两级人民建议征集办公室，负责组织推动、协调落实本市人民建议征集工作，研究拟定人民建议征集工作规划、计划，研究解决人民建议征集工作中的突出难题，指导督促各级人民建议征集工作机构开展人民建议征集工作。
地方行动与政策成效分开记录
-/
def check_0235666387e4_4 : Rule :=
  ⟨"本市", ["建立"], "市、区两级人民建议征集办公室，负责组织推动、协调落实本市人民建议征集工作，研究拟定人民建议征集工作规划、计划，研究解决人民建议征集工作中的突出难题，指导督促各级人民建议征集工作机构开展人民建议征集工作"⟩
theorem rule_0235666387e4_4 (e : Evidence) (f : String → Fact) :
    ((review check_0235666387e4_4 e).1 = .recorded ↔
      check_0235666387e4_4.verbs ≠ [] ∧ e.scope check_0235666387e4_4.context = .yes ∧
      e.sameSubject check_0235666387e4_4.subject = .yes ∧
      ∀ v ∈ check_0235666387e4_4.verbs, e.measure v check_0235666387e4_4.subject = .yes) ∧
    review check_0235666387e4_4 {e with outcome := f} = ((review check_0235666387e4_4 e).1, f check_0235666387e4_4.subject) :=
  ⟨recorded_iff check_0235666387e4_4 e, outcome_independent check_0235666387e4_4 e f⟩
example : tests check_0235666387e4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十三条（节选）　本市探索在生态环境和资源保护、食品药品安全、公共卫生安全等领域建立内部举报人制度，发挥社会监督作用，对举报严重违法、违规行为和重大风险隐患的有功人员予以奖励，并对其实行严格保护。
地方行动与政策成效分开记录
-/
def check_9f983cac7d49_93 : Rule :=
  ⟨"本市", ["探索"], "在生态环境和资源保护、食品药品安全、公共卫生安全等领域建立内部举报人制度，发挥社会监督作用，对举报严重违法、违规行为和重大风险隐患的有功人员予以奖励，并对其实行严格保护"⟩
theorem rule_9f983cac7d49_93 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_93 e).1 = .recorded ↔
      check_9f983cac7d49_93.verbs ≠ [] ∧ e.scope check_9f983cac7d49_93.context = .yes ∧
      e.sameSubject check_9f983cac7d49_93.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_93.verbs, e.measure v check_9f983cac7d49_93.subject = .yes) ∧
    review check_9f983cac7d49_93 {e with outcome := f} = ((review check_9f983cac7d49_93 e).1, f check_9f983cac7d49_93.subject) :=
  ⟨recorded_iff check_9f983cac7d49_93 e, outcome_independent check_9f983cac7d49_93 e f⟩
example : tests check_9f983cac7d49_93 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四条（节选）　本市建立健全住房租赁市区统筹、条块结合、街镇（乡）负责、居村协助、行业自律的治理机制，将住房租赁活动纳入基层治理范畴。
地方行动与政策成效分开记录
-/
def check_c9246deba8e8_4 : Rule :=
  ⟨"本市", ["建立健全"], "住房租赁市区统筹、条块结合、街镇（乡）负责、居村协助、行业自律的治理机制，将住房租赁活动纳入基层治理范畴"⟩
theorem rule_c9246deba8e8_4 (e : Evidence) (f : String → Fact) :
    ((review check_c9246deba8e8_4 e).1 = .recorded ↔
      check_c9246deba8e8_4.verbs ≠ [] ∧ e.scope check_c9246deba8e8_4.context = .yes ∧
      e.sameSubject check_c9246deba8e8_4.subject = .yes ∧
      ∀ v ∈ check_c9246deba8e8_4.verbs, e.measure v check_c9246deba8e8_4.subject = .yes) ∧
    review check_c9246deba8e8_4 {e with outcome := f} = ((review check_c9246deba8e8_4 e).1, f check_c9246deba8e8_4.subject) :=
  ⟨recorded_iff check_c9246deba8e8_4 e, outcome_independent check_c9246deba8e8_4 e f⟩
example : tests check_c9246deba8e8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十八条（节选）　本市加强对体育产业发展的金融支持，完善融资扶持措施，鼓励金融机构开发、提供符合国家金融监管要求的金融产品和服务，满足产业发展融资需求；
地方行动与政策成效分开记录
-/
def check_5ebc768aea75_38 : Rule :=
  ⟨"本市", ["加强"], "对体育产业发展的金融支持，完善融资扶持措施，鼓励金融机构开发、提供符合国家金融监管要求的金融产品和服务，满足产业发展融资需求"⟩
theorem rule_5ebc768aea75_38 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_38 e).1 = .recorded ↔
      check_5ebc768aea75_38.verbs ≠ [] ∧ e.scope check_5ebc768aea75_38.context = .yes ∧
      e.sameSubject check_5ebc768aea75_38.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_38.verbs, e.measure v check_5ebc768aea75_38.subject = .yes) ∧
    review check_5ebc768aea75_38 {e with outcome := f} = ((review check_5ebc768aea75_38 e).1, f check_5ebc768aea75_38.subject) :=
  ⟨recorded_iff check_5ebc768aea75_38 e, outcome_independent check_5ebc768aea75_38 e f⟩
example : tests check_5ebc768aea75_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第六条（节选）　鼓励和支持供用电领域的科技创新，发展智能电网，推广应用新技术、新材料、新装置，鼓励使用节能技术和节能产品，推动电力行业发展方式转变和能源结构优化，提高电网发展的现代化水平和电能节约利用水平。
同一事项的两项地方行动记录
-/
def check_bcdf40d25b74_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "供用电领域的科技创新，发展智能电网，推广应用新技术、新材料、新装置，鼓励使用节能技术和节能产品，推动电力行业发展方式转变和能源结构优化，提高电网发展的现代化水平和电能节约利用水平"⟩
theorem rule_bcdf40d25b74_6 (e : Evidence) (f : String → Fact) :
    ((review check_bcdf40d25b74_6 e).1 = .recorded ↔
      check_bcdf40d25b74_6.verbs ≠ [] ∧ e.scope check_bcdf40d25b74_6.context = .yes ∧
      e.sameSubject check_bcdf40d25b74_6.subject = .yes ∧
      ∀ v ∈ check_bcdf40d25b74_6.verbs, e.measure v check_bcdf40d25b74_6.subject = .yes) ∧
    review check_bcdf40d25b74_6 {e with outcome := f} = ((review check_bcdf40d25b74_6 e).1, f check_bcdf40d25b74_6.subject) :=
  ⟨recorded_iff check_bcdf40d25b74_6 e, outcome_independent check_bcdf40d25b74_6 e f⟩
example : tests check_bcdf40d25b74_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十一条（节选）　本市探索建立由行政复议机关主导，相关部门、专家学者参与的行政复议委员会，为重大、复杂、疑难以及新类型的行政复议案件提供咨询意见，提升行政复议办案质量和公信力。
地方行动与政策成效分开记录
-/
def check_6fc2556db1f8_41 : Rule :=
  ⟨"本市", ["探索"], "建立由行政复议机关主导，相关部门、专家学者参与的行政复议委员会，为重大、复杂、疑难以及新类型的行政复议案件提供咨询意见，提升行政复议办案质量和公信力"⟩
theorem rule_6fc2556db1f8_41 (e : Evidence) (f : String → Fact) :
    ((review check_6fc2556db1f8_41 e).1 = .recorded ↔
      check_6fc2556db1f8_41.verbs ≠ [] ∧ e.scope check_6fc2556db1f8_41.context = .yes ∧
      e.sameSubject check_6fc2556db1f8_41.subject = .yes ∧
      ∀ v ∈ check_6fc2556db1f8_41.verbs, e.measure v check_6fc2556db1f8_41.subject = .yes) ∧
    review check_6fc2556db1f8_41 {e with outcome := f} = ((review check_6fc2556db1f8_41 e).1, f check_6fc2556db1f8_41.subject) :=
  ⟨recorded_iff check_6fc2556db1f8_41 e, outcome_independent check_6fc2556db1f8_41 e f⟩
example : tests check_6fc2556db1f8_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十九条（节选）　本市推动基层人民法院依法对家事纠纷、相邻关系纠纷、小额债务纠纷、消费纠纷、交通事故纠纷、劳动争议等适宜调解的案件，探索实行调解程序前置。
地方行动与政策成效分开记录
-/
def check_6fc2556db1f8_49 : Rule :=
  ⟨"本市", ["推动"], "基层人民法院依法对家事纠纷、相邻关系纠纷、小额债务纠纷、消费纠纷、交通事故纠纷、劳动争议等适宜调解的案件，探索实行调解程序前置"⟩
theorem rule_6fc2556db1f8_49 (e : Evidence) (f : String → Fact) :
    ((review check_6fc2556db1f8_49 e).1 = .recorded ↔
      check_6fc2556db1f8_49.verbs ≠ [] ∧ e.scope check_6fc2556db1f8_49.context = .yes ∧
      e.sameSubject check_6fc2556db1f8_49.subject = .yes ∧
      ∀ v ∈ check_6fc2556db1f8_49.verbs, e.measure v check_6fc2556db1f8_49.subject = .yes) ∧
    review check_6fc2556db1f8_49 {e with outcome := f} = ((review check_6fc2556db1f8_49 e).1, f check_6fc2556db1f8_49.subject) :=
  ⟨recorded_iff check_6fc2556db1f8_49 e, outcome_independent check_6fc2556db1f8_49 e f⟩
example : tests check_6fc2556db1f8_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十一条（节选）　本市支持商务区拓展贸易功能，创新发展新型国际贸易，集聚高能级贸易平台和主体，促进金融与贸易深度融合，强化国际贸易产业支撑，构建国际贸易中心新平台。
地方行动与政策成效分开记录
-/
def check_303415c401bf_31 : Rule :=
  ⟨"本市", ["支持"], "商务区拓展贸易功能，创新发展新型国际贸易，集聚高能级贸易平台和主体，促进金融与贸易深度融合，强化国际贸易产业支撑，构建国际贸易中心新平台"⟩
theorem rule_303415c401bf_31 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_31 e).1 = .recorded ↔
      check_303415c401bf_31.verbs ≠ [] ∧ e.scope check_303415c401bf_31.context = .yes ∧
      e.sameSubject check_303415c401bf_31.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_31.verbs, e.measure v check_303415c401bf_31.subject = .yes) ∧
    review check_303415c401bf_31 {e with outcome := f} = ((review check_303415c401bf_31 e).1, f check_303415c401bf_31.subject) :=
  ⟨recorded_iff check_303415c401bf_31 e, outcome_independent check_303415c401bf_31 e f⟩
example : tests check_303415c401bf_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三十三条（节选）　推动进口博览会期间的展品税收支持、通关监管、资金结算、投资便利、人员出入境等政策依法转化为常态化制度安排，提升贸易自由化、便利化水平，畅通完善进口博览会商品的集散链路，形成辐射亚太的进出口商品集散地，持续发挥进口博览会综合效应。
地方行动与政策成效分开记录
-/
def check_303415c401bf_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "进口博览会期间的展品税收支持、通关监管、资金结算、投资便利、人员出入境等政策依法转化为常态化制度安排，提升贸易自由化、便利化水平，畅通完善进口博览会商品的集散链路，形成辐射亚太的进出口商品集散地，持续发挥进口博览会综合效应"⟩
theorem rule_303415c401bf_33 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_33 e).1 = .recorded ↔
      check_303415c401bf_33.verbs ≠ [] ∧ e.scope check_303415c401bf_33.context = .yes ∧
      e.sameSubject check_303415c401bf_33.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_33.verbs, e.measure v check_303415c401bf_33.subject = .yes) ∧
    review check_303415c401bf_33 {e with outcome := f} = ((review check_303415c401bf_33 e).1, f check_303415c401bf_33.subject) :=
  ⟨recorded_iff check_303415c401bf_33 e, outcome_independent check_303415c401bf_33 e f⟩
example : tests check_303415c401bf_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十条（节选）　本市全面强化虹桥综合交通枢纽核心功能，提升上海国际航空枢纽核心地位。
地方行动与政策成效分开记录
-/
def check_303415c401bf_40 : Rule :=
  ⟨"本市全面", ["强化"], "虹桥综合交通枢纽核心功能，提升上海国际航空枢纽核心地位"⟩
theorem rule_303415c401bf_40 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_40 e).1 = .recorded ↔
      check_303415c401bf_40.verbs ≠ [] ∧ e.scope check_303415c401bf_40.context = .yes ∧
      e.sameSubject check_303415c401bf_40.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_40.verbs, e.measure v check_303415c401bf_40.subject = .yes) ∧
    review check_303415c401bf_40 {e with outcome := f} = ((review check_303415c401bf_40 e).1, f check_303415c401bf_40.subject) :=
  ⟨recorded_iff check_303415c401bf_40 e, outcome_independent check_303415c401bf_40 e f⟩
example : tests check_303415c401bf_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十二条（节选）　优化拓展虹桥国际机场国际航运服务功能，促进优化联通国际主要航空枢纽的精品航线。
地方行动与政策成效分开记录
-/
def check_303415c401bf_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "拓展虹桥国际机场国际航运服务功能，促进优化联通国际主要航空枢纽的精品航线"⟩
theorem rule_303415c401bf_42 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_42 e).1 = .recorded ↔
      check_303415c401bf_42.verbs ≠ [] ∧ e.scope check_303415c401bf_42.context = .yes ∧
      e.sameSubject check_303415c401bf_42.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_42.verbs, e.measure v check_303415c401bf_42.subject = .yes) ∧
    review check_303415c401bf_42 {e with outcome := f} = ((review check_303415c401bf_42 e).1, f check_303415c401bf_42.subject) :=
  ⟨recorded_iff check_303415c401bf_42 e, outcome_independent check_303415c401bf_42 e f⟩
example : tests check_303415c401bf_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第十一条（节选）　本市支持长三角生态绿色一体化发展示范区以及其他有条件的地区先行拓展长三角政务服务“一网通办”服务范围，创新服务模式，打造政务服务跨省（市）通办最佳体验地。
地方行动与政策成效分开记录
-/
def check_a03b36f81274_11 : Rule :=
  ⟨"本市", ["支持"], "长三角生态绿色一体化发展示范区以及其他有条件的地区先行拓展长三角政务服务“一网通办”服务范围，创新服务模式，打造政务服务跨省（市）通办最佳体验地"⟩
theorem rule_a03b36f81274_11 (e : Evidence) (f : String → Fact) :
    ((review check_a03b36f81274_11 e).1 = .recorded ↔
      check_a03b36f81274_11.verbs ≠ [] ∧ e.scope check_a03b36f81274_11.context = .yes ∧
      e.sameSubject check_a03b36f81274_11.subject = .yes ∧
      ∀ v ∈ check_a03b36f81274_11.verbs, e.measure v check_a03b36f81274_11.subject = .yes) ∧
    review check_a03b36f81274_11 {e with outcome := f} = ((review check_a03b36f81274_11 e).1, f check_a03b36f81274_11.subject) :=
  ⟨recorded_iff check_a03b36f81274_11 e, outcome_independent check_a03b36f81274_11 e f⟩
example : tests check_a03b36f81274_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第十二条（节选）　市政府办公厅与江苏省、浙江省、安徽省政务服务主管部门加强长三角政务服务“一网通办”运行效能监测，持续提升服务质效。
地方行动与政策成效分开记录
-/
def check_a03b36f81274_12 : Rule :=
  ⟨"市政府办公厅与江苏省、浙江省、安徽省政务服务主管部门", ["加强"], "长三角政务服务“一网通办”运行效能监测，持续提升服务质效"⟩
theorem rule_a03b36f81274_12 (e : Evidence) (f : String → Fact) :
    ((review check_a03b36f81274_12 e).1 = .recorded ↔
      check_a03b36f81274_12.verbs ≠ [] ∧ e.scope check_a03b36f81274_12.context = .yes ∧
      e.sameSubject check_a03b36f81274_12.subject = .yes ∧
      ∀ v ∈ check_a03b36f81274_12.verbs, e.measure v check_a03b36f81274_12.subject = .yes) ∧
    review check_a03b36f81274_12 {e with outcome := f} = ((review check_a03b36f81274_12 e).1, f check_a03b36f81274_12.subject) :=
  ⟨recorded_iff check_a03b36f81274_12 e, outcome_independent check_a03b36f81274_12 e f⟩
example : tests check_a03b36f81274_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第十四条（节选）　市政府办公厅与江苏省、浙江省、安徽省政务服务主管部门加强定期交流，开展联合培训；
地方行动与政策成效分开记录
-/
def check_a03b36f81274_14 : Rule :=
  ⟨"市政府办公厅与江苏省、浙江省、安徽省政务服务主管部门", ["加强"], "定期交流，开展联合培训"⟩
theorem rule_a03b36f81274_14 (e : Evidence) (f : String → Fact) :
    ((review check_a03b36f81274_14 e).1 = .recorded ↔
      check_a03b36f81274_14.verbs ≠ [] ∧ e.scope check_a03b36f81274_14.context = .yes ∧
      e.sameSubject check_a03b36f81274_14.subject = .yes ∧
      ∀ v ∈ check_a03b36f81274_14.verbs, e.measure v check_a03b36f81274_14.subject = .yes) ∧
    review check_a03b36f81274_14 {e with outcome := f} = ((review check_a03b36f81274_14 e).1, f check_a03b36f81274_14.subject) :=
  ⟨recorded_iff check_a03b36f81274_14 e, outcome_independent check_a03b36f81274_14 e f⟩
example : tests check_a03b36f81274_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第三十九条（节选）　支持青浦区与吴江区、嘉善县以“一区多园”模式建设跨区域高新技术产业开发区，创建国家高新技术产业开发区。
地方行动与政策成效分开记录
-/
def check_5179785fa92b_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "青浦区与吴江区、嘉善县以“一区多园”模式建设跨区域高新技术产业开发区，创建国家高新技术产业开发区"⟩
theorem rule_5179785fa92b_39 (e : Evidence) (f : String → Fact) :
    ((review check_5179785fa92b_39 e).1 = .recorded ↔
      check_5179785fa92b_39.verbs ≠ [] ∧ e.scope check_5179785fa92b_39.context = .yes ∧
      e.sameSubject check_5179785fa92b_39.subject = .yes ∧
      ∀ v ∈ check_5179785fa92b_39.verbs, e.measure v check_5179785fa92b_39.subject = .yes) ∧
    review check_5179785fa92b_39 {e with outcome := f} = ((review check_5179785fa92b_39 e).1, f check_5179785fa92b_39.subject) :=
  ⟨recorded_iff check_5179785fa92b_39 e, outcome_independent check_5179785fa92b_39 e f⟩
example : tests check_5179785fa92b_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十二条（节选）　本市健全公共卫生应急指挥体系，完善相应工作机制，建设市、区公共卫生应急指挥中心，加强卫生健康部门与应急管理等部门的协同联动，构建统一领导、权威高效的公共卫生大应急管理格局。
地方行动与政策成效分开记录
-/
def check_ebc060a6c84f_22 : Rule :=
  ⟨"本市", ["健全"], "公共卫生应急指挥体系，完善相应工作机制，建设市、区公共卫生应急指挥中心，加强卫生健康部门与应急管理等部门的协同联动，构建统一领导、权威高效的公共卫生大应急管理格局"⟩
theorem rule_ebc060a6c84f_22 (e : Evidence) (f : String → Fact) :
    ((review check_ebc060a6c84f_22 e).1 = .recorded ↔
      check_ebc060a6c84f_22.verbs ≠ [] ∧ e.scope check_ebc060a6c84f_22.context = .yes ∧
      e.sameSubject check_ebc060a6c84f_22.subject = .yes ∧
      ∀ v ∈ check_ebc060a6c84f_22.verbs, e.measure v check_ebc060a6c84f_22.subject = .yes) ∧
    review check_ebc060a6c84f_22 {e with outcome := f} = ((review check_ebc060a6c84f_22 e).1, f check_ebc060a6c84f_22.subject) :=
  ⟨recorded_iff check_ebc060a6c84f_22 e, outcome_independent check_ebc060a6c84f_22 e f⟩
example : tests check_ebc060a6c84f_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十四条（节选）　本市健全公共卫生监测预警体系，建立综合监测平台，构建包括医疗机构，药店，学校，托幼机构，养老服务机构，食用农产品批发交易市场，进口冷链食品储运、加工、销售企业，交通枢纽等单位和场所的监测哨点布局，依托市级公共卫生应急指挥信息系统，建立智慧化预警多点触发机制，明确不同类型公共卫生事件的触发标准，汇集、储存、分析、共享相关部门的监测信息，增强早期监测预警能力。
地方行动与政策成效分开记录
-/
def check_ebc060a6c84f_34 : Rule :=
  ⟨"本市", ["健全"], "公共卫生监测预警体系，建立综合监测平台，构建包括医疗机构，药店，学校，托幼机构，养老服务机构，食用农产品批发交易市场，进口冷链食品储运、加工、销售企业，交通枢纽等单位和场所的监测哨点布局，依托市级公共卫生应急指挥信息系统，建立智慧化预警多点触发机制，明确不同类型公共卫生事件的触发标准，汇集、储存、分析、共享相关部门的监测信息，增强早期监测预警能力"⟩
theorem rule_ebc060a6c84f_34 (e : Evidence) (f : String → Fact) :
    ((review check_ebc060a6c84f_34 e).1 = .recorded ↔
      check_ebc060a6c84f_34.verbs ≠ [] ∧ e.scope check_ebc060a6c84f_34.context = .yes ∧
      e.sameSubject check_ebc060a6c84f_34.subject = .yes ∧
      ∀ v ∈ check_ebc060a6c84f_34.verbs, e.measure v check_ebc060a6c84f_34.subject = .yes) ∧
    review check_ebc060a6c84f_34 {e with outcome := f} = ((review check_ebc060a6c84f_34 e).1, f check_ebc060a6c84f_34.subject) :=
  ⟨recorded_iff check_ebc060a6c84f_34 e, outcome_independent check_ebc060a6c84f_34 e f⟩
example : tests check_ebc060a6c84f_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六十七条（节选）　鼓励医学院校加强公共卫生学科建设，重点加强预防医学、健康促进等专业建设。
地方行动与政策成效分开记录
-/
def check_ebc060a6c84f_67 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "医学院校加强公共卫生学科建设，重点加强预防医学、健康促进等专业建设"⟩
theorem rule_ebc060a6c84f_67 (e : Evidence) (f : String → Fact) :
    ((review check_ebc060a6c84f_67 e).1 = .recorded ↔
      check_ebc060a6c84f_67.verbs ≠ [] ∧ e.scope check_ebc060a6c84f_67.context = .yes ∧
      e.sameSubject check_ebc060a6c84f_67.subject = .yes ∧
      ∀ v ∈ check_ebc060a6c84f_67.verbs, e.measure v check_ebc060a6c84f_67.subject = .yes) ∧
    review check_ebc060a6c84f_67 {e with outcome := f} = ((review check_ebc060a6c84f_67 e).1, f check_ebc060a6c84f_67.subject) :=
  ⟨recorded_iff check_ebc060a6c84f_67 e, outcome_independent check_ebc060a6c84f_67 e f⟩
example : tests check_ebc060a6c84f_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三条（节选）　本市坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，遵循政府主导、社会参与，系统谋划、统筹发展，服务均等、优质高效的原则，推进公共图书馆事业发展。
地方行动与政策成效分开记录
-/
def check_c502f98652d6_3 : Rule :=
  ⟨"本市", ["坚持"], "社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，遵循政府主导、社会参与，系统谋划、统筹发展，服务均等、优质高效的原则，推进公共图书馆事业发展"⟩
theorem rule_c502f98652d6_3 (e : Evidence) (f : String → Fact) :
    ((review check_c502f98652d6_3 e).1 = .recorded ↔
      check_c502f98652d6_3.verbs ≠ [] ∧ e.scope check_c502f98652d6_3.context = .yes ∧
      e.sameSubject check_c502f98652d6_3.subject = .yes ∧
      ∀ v ∈ check_c502f98652d6_3.verbs, e.measure v check_c502f98652d6_3.subject = .yes) ∧
    review check_c502f98652d6_3 {e with outcome := f} = ((review check_c502f98652d6_3 e).1, f check_c502f98652d6_3.subject) :=
  ⟨recorded_iff check_c502f98652d6_3 e, outcome_independent check_c502f98652d6_3 e f⟩
example : tests check_c502f98652d6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十八条（节选）　本市鼓励和支持依法成立公共文化服务领域行业组织，制定行业规范，推动行业自律，加强行业服务，维护会员合法权益，指导、监督会员的业务活动，提高公共文化服务质量。
同一事项的两项地方行动记录
-/
def check_59b5edb871ff_58 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "依法成立公共文化服务领域行业组织，制定行业规范，推动行业自律，加强行业服务，维护会员合法权益，指导、监督会员的业务活动，提高公共文化服务质量"⟩
theorem rule_59b5edb871ff_58 (e : Evidence) (f : String → Fact) :
    ((review check_59b5edb871ff_58 e).1 = .recorded ↔
      check_59b5edb871ff_58.verbs ≠ [] ∧ e.scope check_59b5edb871ff_58.context = .yes ∧
      e.sameSubject check_59b5edb871ff_58.subject = .yes ∧
      ∀ v ∈ check_59b5edb871ff_58.verbs, e.measure v check_59b5edb871ff_58.subject = .yes) ∧
    review check_59b5edb871ff_58 {e with outcome := f} = ((review check_59b5edb871ff_58 e).1, f check_59b5edb871ff_58.subject) :=
  ⟨recorded_iff check_59b5edb871ff_58 e, outcome_independent check_59b5edb871ff_58 e f⟩
example : tests check_59b5edb871ff_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第九条（节选）　本市推进医疗保障事业数字化转型，加强医疗保障数据资源开发利用，赋能医疗保障及相关领域的管理和服务。
地方行动与政策成效分开记录
-/
def check_ce5b2d44e722_9 : Rule :=
  ⟨"本市", ["推进"], "医疗保障事业数字化转型，加强医疗保障数据资源开发利用，赋能医疗保障及相关领域的管理和服务"⟩
theorem rule_ce5b2d44e722_9 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_9 e).1 = .recorded ↔
      check_ce5b2d44e722_9.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_9.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_9.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_9.verbs, e.measure v check_ce5b2d44e722_9.subject = .yes) ∧
    review check_ce5b2d44e722_9 {e with outcome := f} = ((review check_ce5b2d44e722_9 e).1, f check_ce5b2d44e722_9.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_9 e, outcome_independent check_ce5b2d44e722_9 e f⟩
example : tests check_ce5b2d44e722_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十一条（节选）　本市建立以基本医疗保险为主体，医疗救助为托底，补充医疗保险、医疗互助、商业健康保险、慈善帮扶等共同发展的多层次医疗保障制度体系。
地方行动与政策成效分开记录
-/
def check_ce5b2d44e722_11 : Rule :=
  ⟨"本市", ["建立"], "以基本医疗保险为主体，医疗救助为托底，补充医疗保险、医疗互助、商业健康保险、慈善帮扶等共同发展的多层次医疗保障制度体系"⟩
theorem rule_ce5b2d44e722_11 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_11 e).1 = .recorded ↔
      check_ce5b2d44e722_11.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_11.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_11.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_11.verbs, e.measure v check_ce5b2d44e722_11.subject = .yes) ∧
    review check_ce5b2d44e722_11 {e with outcome := f} = ((review check_ce5b2d44e722_11 e).1, f check_ce5b2d44e722_11.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_11 e, outcome_independent check_ce5b2d44e722_11 e f⟩
example : tests check_ce5b2d44e722_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三十八条（节选）　本市采取措施，加大对创新药品和医疗器械、创新医疗服务项目的医保支付支持力度。
地方行动与政策成效分开记录
-/
def check_ce5b2d44e722_38 : Rule :=
  ⟨"本市", ["采取"], "措施，加大对创新药品和医疗器械、创新医疗服务项目的医保支付支持力度"⟩
theorem rule_ce5b2d44e722_38 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_38 e).1 = .recorded ↔
      check_ce5b2d44e722_38.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_38.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_38.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_38.verbs, e.measure v check_ce5b2d44e722_38.subject = .yes) ∧
    review check_ce5b2d44e722_38 {e with outcome := f} = ((review check_ce5b2d44e722_38 e).1, f check_ce5b2d44e722_38.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_38 e, outcome_independent check_ce5b2d44e722_38 e f⟩
example : tests check_ce5b2d44e722_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十一条（节选）　本市支持医疗服务市场对外开放，增加国际化、高质量的医疗服务供给，支持符合条件的医疗机构引进海外创新药品和医疗器械。
地方行动与政策成效分开记录
-/
def check_ce5b2d44e722_41 : Rule :=
  ⟨"本市", ["支持"], "医疗服务市场对外开放，增加国际化、高质量的医疗服务供给，支持符合条件的医疗机构引进海外创新药品和医疗器械"⟩
theorem rule_ce5b2d44e722_41 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_41 e).1 = .recorded ↔
      check_ce5b2d44e722_41.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_41.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_41.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_41.verbs, e.measure v check_ce5b2d44e722_41.subject = .yes) ∧
    review check_ce5b2d44e722_41 {e with outcome := f} = ((review check_ce5b2d44e722_41 e).1, f check_ce5b2d44e722_41.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_41 e, outcome_independent check_ce5b2d44e722_41 e f⟩
example : tests check_ce5b2d44e722_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十二条（节选）　本市实行不同级别医疗机构的差异化医保支付政策并适当向基层医疗卫生机构倾斜，引导患者分级就诊、有序转诊。
地方行动与政策成效分开记录
-/
def check_ce5b2d44e722_42 : Rule :=
  ⟨"本市", ["实行"], "不同级别医疗机构的差异化医保支付政策并适当向基层医疗卫生机构倾斜，引导患者分级就诊、有序转诊"⟩
theorem rule_ce5b2d44e722_42 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_42 e).1 = .recorded ↔
      check_ce5b2d44e722_42.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_42.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_42.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_42.verbs, e.measure v check_ce5b2d44e722_42.subject = .yes) ∧
    review check_ce5b2d44e722_42 {e with outcome := f} = ((review check_ce5b2d44e722_42 e).1, f check_ce5b2d44e722_42.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_42 e, outcome_independent check_ce5b2d44e722_42 e f⟩
example : tests check_ce5b2d44e722_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第二十五条（节选）　支持历史文化名镇提升旅游业态，完善旅游服务设施，开发民间民俗文化旅游产品，促进历史文化名镇旅游与红色旅游、乡村旅游、生态旅游、研学旅游、科技旅游等业态相融合，推动文化休闲和旅游资源的联动发展，打造高品质文化休闲旅游目的地。
地方行动与政策成效分开记录
-/
def check_7bb476508a3b_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "历史文化名镇提升旅游业态，完善旅游服务设施，开发民间民俗文化旅游产品，促进历史文化名镇旅游与红色旅游、乡村旅游、生态旅游、研学旅游、科技旅游等业态相融合，推动文化休闲和旅游资源的联动发展，打造高品质文化休闲旅游目的地"⟩
theorem rule_7bb476508a3b_25 (e : Evidence) (f : String → Fact) :
    ((review check_7bb476508a3b_25 e).1 = .recorded ↔
      check_7bb476508a3b_25.verbs ≠ [] ∧ e.scope check_7bb476508a3b_25.context = .yes ∧
      e.sameSubject check_7bb476508a3b_25.subject = .yes ∧
      ∀ v ∈ check_7bb476508a3b_25.verbs, e.measure v check_7bb476508a3b_25.subject = .yes) ∧
    review check_7bb476508a3b_25 {e with outcome := f} = ((review check_7bb476508a3b_25 e).1, f check_7bb476508a3b_25.subject) :=
  ⟨recorded_iff check_7bb476508a3b_25 e, outcome_independent check_7bb476508a3b_25 e f⟩
example : tests check_7bb476508a3b_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三条（节选）　本市坚持生态优先、节约集约、创新驱动、协同增效的原则推动发展方式绿色转型，建立政府引导、市场主导、社会协同、全民参与的多元共治机制，形成能源资源高效率利用、生态环境高水平保护和经济社会高质量发展相互协调促进的制度体系，实现向资源节约、环境友好、生态平衡的绿色低碳模式转变。
地方行动与政策成效分开记录
-/
def check_0805a830aefd_3 : Rule :=
  ⟨"本市", ["坚持"], "生态优先、节约集约、创新驱动、协同增效的原则推动发展方式绿色转型，建立政府引导、市场主导、社会协同、全民参与的多元共治机制，形成能源资源高效率利用、生态环境高水平保护和经济社会高质量发展相互协调促进的制度体系，实现向资源节约、环境友好、生态平衡的绿色低碳模式转变"⟩
theorem rule_0805a830aefd_3 (e : Evidence) (f : String → Fact) :
    ((review check_0805a830aefd_3 e).1 = .recorded ↔
      check_0805a830aefd_3.verbs ≠ [] ∧ e.scope check_0805a830aefd_3.context = .yes ∧
      e.sameSubject check_0805a830aefd_3.subject = .yes ∧
      ∀ v ∈ check_0805a830aefd_3.verbs, e.measure v check_0805a830aefd_3.subject = .yes) ∧
    review check_0805a830aefd_3 {e with outcome := f} = ((review check_0805a830aefd_3 e).1, f check_0805a830aefd_3.subject) :=
  ⟨recorded_iff check_0805a830aefd_3 e, outcome_independent check_0805a830aefd_3 e f⟩
example : tests check_0805a830aefd_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第四十一条（节选）　市司法行政部门建立司法鉴定信息化管理平台，对司法鉴定案件实行统一赋码管理，实现司法鉴定案件实施程序、鉴定材料保管、检验检测数据保存、鉴定意见书形成等全流程监管。
地方行动与政策成效分开记录
-/
def check_48d2c42b3aa9_41 : Rule :=
  ⟨"市司法行政部门", ["建立"], "司法鉴定信息化管理平台，对司法鉴定案件实行统一赋码管理，实现司法鉴定案件实施程序、鉴定材料保管、检验检测数据保存、鉴定意见书形成等全流程监管"⟩
theorem rule_48d2c42b3aa9_41 (e : Evidence) (f : String → Fact) :
    ((review check_48d2c42b3aa9_41 e).1 = .recorded ↔
      check_48d2c42b3aa9_41.verbs ≠ [] ∧ e.scope check_48d2c42b3aa9_41.context = .yes ∧
      e.sameSubject check_48d2c42b3aa9_41.subject = .yes ∧
      ∀ v ∈ check_48d2c42b3aa9_41.verbs, e.measure v check_48d2c42b3aa9_41.subject = .yes) ∧
    review check_48d2c42b3aa9_41 {e with outcome := f} = ((review check_48d2c42b3aa9_41 e).1, f check_48d2c42b3aa9_41.subject) :=
  ⟨recorded_iff check_48d2c42b3aa9_41 e, outcome_independent check_48d2c42b3aa9_41 e f⟩
example : tests check_48d2c42b3aa9_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十四条（节选）　本市探索建立社区规划师制度，发挥社区规划师在城市更新活动中的技术咨询服务、公众沟通协调等作用，推动多方协商、共建共治。
地方行动与政策成效分开记录
-/
def check_6b4826a0ef79_44 : Rule :=
  ⟨"本市", ["探索"], "建立社区规划师制度，发挥社区规划师在城市更新活动中的技术咨询服务、公众沟通协调等作用，推动多方协商、共建共治"⟩
theorem rule_6b4826a0ef79_44 (e : Evidence) (f : String → Fact) :
    ((review check_6b4826a0ef79_44 e).1 = .recorded ↔
      check_6b4826a0ef79_44.verbs ≠ [] ∧ e.scope check_6b4826a0ef79_44.context = .yes ∧
      e.sameSubject check_6b4826a0ef79_44.subject = .yes ∧
      ∀ v ∈ check_6b4826a0ef79_44.verbs, e.measure v check_6b4826a0ef79_44.subject = .yes) ∧
    review check_6b4826a0ef79_44 {e with outcome := f} = ((review check_6b4826a0ef79_44 e).1, f check_6b4826a0ef79_44.subject) :=
  ⟨recorded_iff check_6b4826a0ef79_44 e, outcome_independent check_6b4826a0ef79_44 e f⟩
example : tests check_6b4826a0ef79_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第十二条（节选）　推动完善统一的长三角生态绿色一体化发展示范区政府核准的投资项目目录，对目录以外的外商投资项目实行备案。
地方行动与政策成效分开记录
-/
def check_c9d2e14e3855_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "完善统一的长三角生态绿色一体化发展示范区政府核准的投资项目目录，对目录以外的外商投资项目实行备案"⟩
theorem rule_c9d2e14e3855_12 (e : Evidence) (f : String → Fact) :
    ((review check_c9d2e14e3855_12 e).1 = .recorded ↔
      check_c9d2e14e3855_12.verbs ≠ [] ∧ e.scope check_c9d2e14e3855_12.context = .yes ∧
      e.sameSubject check_c9d2e14e3855_12.subject = .yes ∧
      ∀ v ∈ check_c9d2e14e3855_12.verbs, e.measure v check_c9d2e14e3855_12.subject = .yes) ∧
    review check_c9d2e14e3855_12 {e with outcome := f} = ((review check_c9d2e14e3855_12 e).1, f check_c9d2e14e3855_12.subject) :=
  ⟨recorded_iff check_c9d2e14e3855_12 e, outcome_independent check_c9d2e14e3855_12 e f⟩
example : tests check_c9d2e14e3855_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十一条（节选）　本市鼓励并依法保障外国投资者、外商投资企业基于自愿原则和商业规则，与本市各类市场主体、科研主体开展技术合作。
地方行动与政策成效分开记录
-/
def check_c9d2e14e3855_31 : Rule :=
  ⟨"本市", ["鼓励"], "并依法保障外国投资者、外商投资企业基于自愿原则和商业规则，与本市各类市场主体、科研主体开展技术合作"⟩
theorem rule_c9d2e14e3855_31 (e : Evidence) (f : String → Fact) :
    ((review check_c9d2e14e3855_31 e).1 = .recorded ↔
      check_c9d2e14e3855_31.verbs ≠ [] ∧ e.scope check_c9d2e14e3855_31.context = .yes ∧
      e.sameSubject check_c9d2e14e3855_31.subject = .yes ∧
      ∀ v ∈ check_c9d2e14e3855_31.verbs, e.measure v check_c9d2e14e3855_31.subject = .yes) ∧
    review check_c9d2e14e3855_31 {e with outcome := f} = ((review check_c9d2e14e3855_31 e).1, f check_c9d2e14e3855_31.subject) :=
  ⟨recorded_iff check_c9d2e14e3855_31 e, outcome_independent check_c9d2e14e3855_31 e f⟩
example : tests check_c9d2e14e3855_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十三条（节选）　本市加强土地管理数字化建设，依托“一网通办”“一网统管”，建立健全全市统一的国土空间基础信息平台，整合规划和自然资源、生态环境、经济社会等相关空间数据，实现土地管理全流程数字化和国土空间整体智慧治理。
地方行动与政策成效分开记录
-/
def check_0a5e96b40015_33 : Rule :=
  ⟨"本市", ["加强"], "土地管理数字化建设，依托“一网通办”“一网统管”，建立健全全市统一的国土空间基础信息平台，整合规划和自然资源、生态环境、经济社会等相关空间数据，实现土地管理全流程数字化和国土空间整体智慧治理"⟩
theorem rule_0a5e96b40015_33 (e : Evidence) (f : String → Fact) :
    ((review check_0a5e96b40015_33 e).1 = .recorded ↔
      check_0a5e96b40015_33.verbs ≠ [] ∧ e.scope check_0a5e96b40015_33.context = .yes ∧
      e.sameSubject check_0a5e96b40015_33.subject = .yes ∧
      ∀ v ∈ check_0a5e96b40015_33.verbs, e.measure v check_0a5e96b40015_33.subject = .yes) ∧
    review check_0a5e96b40015_33 {e with outcome := f} = ((review check_0a5e96b40015_33 e).1, f check_0a5e96b40015_33.subject) :=
  ⟨recorded_iff check_0a5e96b40015_33 e, outcome_independent check_0a5e96b40015_33 e f⟩
example : tests check_0a5e96b40015_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第六条（节选）　市人民政府设立上海市应急联动中心（以下简称市应急联动中心），受理本市突发事件的报警，组织开展应急联动处置工作。
地方行动与政策成效分开记录
-/
def check_65cd11a7a5ee_6 : Rule :=
  ⟨"市人民政府", ["设立"], "上海市应急联动中心（以下简称市应急联动中心），受理本市突发事件的报警，组织开展应急联动处置工作"⟩
theorem rule_65cd11a7a5ee_6 (e : Evidence) (f : String → Fact) :
    ((review check_65cd11a7a5ee_6 e).1 = .recorded ↔
      check_65cd11a7a5ee_6.verbs ≠ [] ∧ e.scope check_65cd11a7a5ee_6.context = .yes ∧
      e.sameSubject check_65cd11a7a5ee_6.subject = .yes ∧
      ∀ v ∈ check_65cd11a7a5ee_6.verbs, e.measure v check_65cd11a7a5ee_6.subject = .yes) ∧
    review check_65cd11a7a5ee_6 {e with outcome := f} = ((review check_65cd11a7a5ee_6 e).1, f check_65cd11a7a5ee_6.subject) :=
  ⟨recorded_iff check_65cd11a7a5ee_6 e, outcome_independent check_65cd11a7a5ee_6 e f⟩
example : tests check_65cd11a7a5ee_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三条（节选）　本市坚持就业是最基本的民生，把扩大就业放在经济社会发展的突出位置，深化实施就业优先战略，强化就业优先政策，健全就业公共服务体系，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业带动就业的方针，多渠道扩大就业，提升就业质量。
地方行动与政策成效分开记录
-/
def check_cec54cbf2876_3 : Rule :=
  ⟨"本市", ["坚持"], "就业是最基本的民生，把扩大就业放在经济社会发展的突出位置，深化实施就业优先战略，强化就业优先政策，健全就业公共服务体系，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业带动就业的方针，多渠道扩大就业，提升就业质量"⟩
theorem rule_cec54cbf2876_3 (e : Evidence) (f : String → Fact) :
    ((review check_cec54cbf2876_3 e).1 = .recorded ↔
      check_cec54cbf2876_3.verbs ≠ [] ∧ e.scope check_cec54cbf2876_3.context = .yes ∧
      e.sameSubject check_cec54cbf2876_3.subject = .yes ∧
      ∀ v ∈ check_cec54cbf2876_3.verbs, e.measure v check_cec54cbf2876_3.subject = .yes) ∧
    review check_cec54cbf2876_3 {e with outcome := f} = ((review check_cec54cbf2876_3 e).1, f check_cec54cbf2876_3.subject) :=
  ⟨recorded_iff check_cec54cbf2876_3 e, outcome_independent check_cec54cbf2876_3 e f⟩
example : tests check_cec54cbf2876_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第七条（节选）　工会推动产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，主动适应城市数字化转型、创新型产业和战略性新兴产业发展等需要，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍。
地方行动与政策成效分开记录
-/
def check_104aa92e6ec7_7 : Rule :=
  ⟨"工会", ["推动"], "产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，主动适应城市数字化转型、创新型产业和战略性新兴产业发展等需要，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍"⟩
theorem rule_104aa92e6ec7_7 (e : Evidence) (f : String → Fact) :
    ((review check_104aa92e6ec7_7 e).1 = .recorded ↔
      check_104aa92e6ec7_7.verbs ≠ [] ∧ e.scope check_104aa92e6ec7_7.context = .yes ∧
      e.sameSubject check_104aa92e6ec7_7.subject = .yes ∧
      ∀ v ∈ check_104aa92e6ec7_7.verbs, e.measure v check_104aa92e6ec7_7.subject = .yes) ∧
    review check_104aa92e6ec7_7 {e with outcome := f} = ((review check_104aa92e6ec7_7 e).1, f check_104aa92e6ec7_7.subject) :=
  ⟨recorded_iff check_104aa92e6ec7_7 e, outcome_independent check_104aa92e6ec7_7 e f⟩
example : tests check_104aa92e6ec7_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十四条（节选）　鼓励建设工程设计单位在设计中优先选用推广应用的新型建设工程材料，并按照其配套应用的技术标准进行设计。
地方行动与政策成效分开记录
-/
def check_c911e051243c_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "建设工程设计单位在设计中优先选用推广应用的新型建设工程材料，并按照其配套应用的技术标准进行设计"⟩
theorem rule_c911e051243c_14 (e : Evidence) (f : String → Fact) :
    ((review check_c911e051243c_14 e).1 = .recorded ↔
      check_c911e051243c_14.verbs ≠ [] ∧ e.scope check_c911e051243c_14.context = .yes ∧
      e.sameSubject check_c911e051243c_14.subject = .yes ∧
      ∀ v ∈ check_c911e051243c_14.verbs, e.measure v check_c911e051243c_14.subject = .yes) ∧
    review check_c911e051243c_14 {e with outcome := f} = ((review check_c911e051243c_14 e).1, f check_c911e051243c_14.subject) :=
  ⟨recorded_iff check_c911e051243c_14 e, outcome_independent check_c911e051243c_14 e f⟩
example : tests check_c911e051243c_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第八条（节选）　市、区精神文明建设委员会加强统一领导，建立和完善由精神文明建设委员会办公室（以下简称精神文明办）牵头、有关部门和单位参加的协调机制，统筹规划本行政区域的志愿服务工作发展，协调指导有关部门和单位、社会力量协同开展志愿服务，督促检查工作情况，总结推广工作经验和宣传表彰先进典型。
地方行动与政策成效分开记录
-/
def check_bfa4b7a34e12_8 : Rule :=
  ⟨"市、区精神文明建设委员会", ["加强"], "统一领导，建立和完善由精神文明建设委员会办公室（以下简称精神文明办）牵头、有关部门和单位参加的协调机制，统筹规划本行政区域的志愿服务工作发展，协调指导有关部门和单位、社会力量协同开展志愿服务，督促检查工作情况，总结推广工作经验和宣传表彰先进典型"⟩
theorem rule_bfa4b7a34e12_8 (e : Evidence) (f : String → Fact) :
    ((review check_bfa4b7a34e12_8 e).1 = .recorded ↔
      check_bfa4b7a34e12_8.verbs ≠ [] ∧ e.scope check_bfa4b7a34e12_8.context = .yes ∧
      e.sameSubject check_bfa4b7a34e12_8.subject = .yes ∧
      ∀ v ∈ check_bfa4b7a34e12_8.verbs, e.measure v check_bfa4b7a34e12_8.subject = .yes) ∧
    review check_bfa4b7a34e12_8 {e with outcome := f} = ((review check_bfa4b7a34e12_8 e).1, f check_bfa4b7a34e12_8.subject) :=
  ⟨recorded_iff check_bfa4b7a34e12_8 e, outcome_independent check_bfa4b7a34e12_8 e f⟩
example : tests check_bfa4b7a34e12_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十九条（节选）　本市支持设立社区基金会，或者在依法设立的基金会下设社区专项基金，募集慈善款物，组织开展或者资助开展社区公益慈善活动和项目，发展社区公益事业，参与社区治理。
地方行动与政策成效分开记录
-/
def check_c72788648042_39 : Rule :=
  ⟨"本市", ["支持"], "设立社区基金会，或者在依法设立的基金会下设社区专项基金，募集慈善款物，组织开展或者资助开展社区公益慈善活动和项目，发展社区公益事业，参与社区治理"⟩
theorem rule_c72788648042_39 (e : Evidence) (f : String → Fact) :
    ((review check_c72788648042_39 e).1 = .recorded ↔
      check_c72788648042_39.verbs ≠ [] ∧ e.scope check_c72788648042_39.context = .yes ∧
      e.sameSubject check_c72788648042_39.subject = .yes ∧
      ∀ v ∈ check_c72788648042_39.verbs, e.measure v check_c72788648042_39.subject = .yes) ∧
    review check_c72788648042_39 {e with outcome := f} = ((review check_c72788648042_39 e).1, f check_c72788648042_39.subject) :=
  ⟨recorded_iff check_c72788648042_39 e, outcome_independent check_c72788648042_39 e f⟩
example : tests check_c72788648042_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二条（节选）　本市优化仲裁发展环境，推动仲裁业务对外开放，培育国际一流仲裁机构，打响上海仲裁品牌，提高上海仲裁的公信力、影响力和国际市场竞争力，加快打造仲裁制度接轨国际、仲裁资源高度集聚、仲裁服务功能健全的面向全球的亚太仲裁中心。
地方行动与政策成效分开记录
-/
def check_901fbde0c448_2 : Rule :=
  ⟨"本市", ["优化"], "仲裁发展环境，推动仲裁业务对外开放，培育国际一流仲裁机构，打响上海仲裁品牌，提高上海仲裁的公信力、影响力和国际市场竞争力，加快打造仲裁制度接轨国际、仲裁资源高度集聚、仲裁服务功能健全的面向全球的亚太仲裁中心"⟩
theorem rule_901fbde0c448_2 (e : Evidence) (f : String → Fact) :
    ((review check_901fbde0c448_2 e).1 = .recorded ↔
      check_901fbde0c448_2.verbs ≠ [] ∧ e.scope check_901fbde0c448_2.context = .yes ∧
      e.sameSubject check_901fbde0c448_2.subject = .yes ∧
      ∀ v ∈ check_901fbde0c448_2.verbs, e.measure v check_901fbde0c448_2.subject = .yes) ∧
    review check_901fbde0c448_2 {e with outcome := f} = ((review check_901fbde0c448_2 e).1, f check_901fbde0c448_2.subject) :=
  ⟨recorded_iff check_901fbde0c448_2 e, outcome_independent check_901fbde0c448_2 e f⟩
example : tests check_901fbde0c448_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第九条（节选）　鼓励本市仲裁机构运用大数据、云计算、区块链、人工智能等新兴信息技术，在符合数据安全法律规定和仲裁保密原则的前提下，加强智慧仲裁、绿色仲裁建设，完善仲裁案件信息化管理系统，优化线上仲裁程序和工作流程，实现线上仲裁与线下仲裁协同发展，提供优质、高效、便捷的商事争议解决服务。
地方行动与政策成效分开记录
-/
def check_901fbde0c448_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "本市仲裁机构运用大数据、云计算、区块链、人工智能等新兴信息技术，在符合数据安全法律规定和仲裁保密原则的前提下，加强智慧仲裁、绿色仲裁建设，完善仲裁案件信息化管理系统，优化线上仲裁程序和工作流程，实现线上仲裁与线下仲裁协同发展，提供优质、高效、便捷的商事争议解决服务"⟩
theorem rule_901fbde0c448_9 (e : Evidence) (f : String → Fact) :
    ((review check_901fbde0c448_9 e).1 = .recorded ↔
      check_901fbde0c448_9.verbs ≠ [] ∧ e.scope check_901fbde0c448_9.context = .yes ∧
      e.sameSubject check_901fbde0c448_9.subject = .yes ∧
      ∀ v ∈ check_901fbde0c448_9.verbs, e.measure v check_901fbde0c448_9.subject = .yes) ∧
    review check_901fbde0c448_9 {e with outcome := f} = ((review check_901fbde0c448_9 e).1, f check_901fbde0c448_9.subject) :=
  ⟨recorded_iff check_901fbde0c448_9 e, outcome_independent check_901fbde0c448_9 e f⟩
example : tests check_901fbde0c448_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十六条（节选）　本市加大对仲裁紧缺人才、涉外复合型人才、青年后备人才的培养力度。
地方行动与政策成效分开记录
-/
def check_901fbde0c448_36 : Rule :=
  ⟨"本市", ["加大"], "对仲裁紧缺人才、涉外复合型人才、青年后备人才的培养力度"⟩
theorem rule_901fbde0c448_36 (e : Evidence) (f : String → Fact) :
    ((review check_901fbde0c448_36 e).1 = .recorded ↔
      check_901fbde0c448_36.verbs ≠ [] ∧ e.scope check_901fbde0c448_36.context = .yes ∧
      e.sameSubject check_901fbde0c448_36.subject = .yes ∧
      ∀ v ∈ check_901fbde0c448_36.verbs, e.measure v check_901fbde0c448_36.subject = .yes) ∧
    review check_901fbde0c448_36 {e with outcome := f} = ((review check_901fbde0c448_36 e).1, f check_901fbde0c448_36.subject) :=
  ⟨recorded_iff check_901fbde0c448_36 e, outcome_independent check_901fbde0c448_36 e f⟩
example : tests check_901fbde0c448_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第七条（节选）　本市设立上海国际航运中心建设发展资金，纳入财政预算，并发挥其他相关专项资金作用，为推进上海国际航运中心建设提供资金支持。
地方行动与政策成效分开记录
-/
def check_508530a13f21_7 : Rule :=
  ⟨"本市", ["设立"], "上海国际航运中心建设发展资金，纳入财政预算，并发挥其他相关专项资金作用，为推进上海国际航运中心建设提供资金支持"⟩
theorem rule_508530a13f21_7 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_7 e).1 = .recorded ↔
      check_508530a13f21_7.verbs ≠ [] ∧ e.scope check_508530a13f21_7.context = .yes ∧
      e.sameSubject check_508530a13f21_7.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_7.verbs, e.measure v check_508530a13f21_7.subject = .yes) ∧
    review check_508530a13f21_7 {e with outcome := f} = ((review check_508530a13f21_7 e).1, f check_508530a13f21_7.subject) :=
  ⟨recorded_iff check_508530a13f21_7 e, outcome_independent check_508530a13f21_7 e f⟩
example : tests check_508530a13f21_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十二条（节选）　本市加大航运文化培育力度，挖掘航运文化遗产内涵和时代特色，建设航运文化基地，促进航运与文化、休闲、旅游业融合，加强航运文化国内外交流与合作，提升上海航运文化的国际影响力。
地方行动与政策成效分开记录
-/
def check_508530a13f21_12 : Rule :=
  ⟨"本市", ["加大"], "航运文化培育力度，挖掘航运文化遗产内涵和时代特色，建设航运文化基地，促进航运与文化、休闲、旅游业融合，加强航运文化国内外交流与合作，提升上海航运文化的国际影响力"⟩
theorem rule_508530a13f21_12 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_12 e).1 = .recorded ↔
      check_508530a13f21_12.verbs ≠ [] ∧ e.scope check_508530a13f21_12.context = .yes ∧
      e.sameSubject check_508530a13f21_12.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_12.verbs, e.measure v check_508530a13f21_12.subject = .yes) ∧
    review check_508530a13f21_12 {e with outcome := f} = ((review check_508530a13f21_12 e).1, f check_508530a13f21_12.subject) :=
  ⟨recorded_iff check_508530a13f21_12 e, outcome_independent check_508530a13f21_12 e f⟩
example : tests check_508530a13f21_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十九条（节选）　本市支持航运领域的基础研究，围绕数字化、智能化、绿色化转型，以及高端装备制造、新能源、新材料等领域，加强关键技术攻关，促进航运科技创新成果推广应用，完善相关技术标准体系。
地方行动与政策成效分开记录
-/
def check_508530a13f21_29 : Rule :=
  ⟨"本市", ["支持"], "航运领域的基础研究，围绕数字化、智能化、绿色化转型，以及高端装备制造、新能源、新材料等领域，加强关键技术攻关，促进航运科技创新成果推广应用，完善相关技术标准体系"⟩
theorem rule_508530a13f21_29 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_29 e).1 = .recorded ↔
      check_508530a13f21_29.verbs ≠ [] ∧ e.scope check_508530a13f21_29.context = .yes ∧
      e.sameSubject check_508530a13f21_29.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_29.verbs, e.measure v check_508530a13f21_29.subject = .yes) ∧
    review check_508530a13f21_29 {e with outcome := f} = ((review check_508530a13f21_29 e).1, f check_508530a13f21_29.subject) :=
  ⟨recorded_iff check_508530a13f21_29 e, outcome_independent check_508530a13f21_29 e f⟩
example : tests check_508530a13f21_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十二条（节选）　市交通、经济信息化、科技、数据等部门推动航运智能化发展，提升航运基础设施的信息化智能化水平，推进智能化服务、智慧化运营和智能装备创新应用，建设智慧港口、智慧航道、智慧机场。
地方行动与政策成效分开记录
-/
def check_508530a13f21_32 : Rule :=
  ⟨"市交通、经济信息化、科技、数据等部门", ["推动"], "航运智能化发展，提升航运基础设施的信息化智能化水平，推进智能化服务、智慧化运营和智能装备创新应用，建设智慧港口、智慧航道、智慧机场"⟩
theorem rule_508530a13f21_32 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_32 e).1 = .recorded ↔
      check_508530a13f21_32.verbs ≠ [] ∧ e.scope check_508530a13f21_32.context = .yes ∧
      e.sameSubject check_508530a13f21_32.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_32.verbs, e.measure v check_508530a13f21_32.subject = .yes) ∧
    review check_508530a13f21_32 {e with outcome := f} = ((review check_508530a13f21_32 e).1, f check_508530a13f21_32.subject) :=
  ⟨recorded_iff check_508530a13f21_32 e, outcome_independent check_508530a13f21_32 e f⟩
example : tests check_508530a13f21_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第六条（节选）　本市坚持贸易可持续发展理念，坚持生态优先、绿色低碳发展，建立绿色低碳贸易标准和认证体系，加强绿色低碳供应链管理应用，支持开展绿色低碳领域国际合作，促进贸易绿色化转型。
地方行动与政策成效分开记录
-/
def check_3fad0a1087d9_6 : Rule :=
  ⟨"本市", ["坚持"], "贸易可持续发展理念，坚持生态优先、绿色低碳发展，建立绿色低碳贸易标准和认证体系，加强绿色低碳供应链管理应用，支持开展绿色低碳领域国际合作，促进贸易绿色化转型"⟩
theorem rule_3fad0a1087d9_6 (e : Evidence) (f : String → Fact) :
    ((review check_3fad0a1087d9_6 e).1 = .recorded ↔
      check_3fad0a1087d9_6.verbs ≠ [] ∧ e.scope check_3fad0a1087d9_6.context = .yes ∧
      e.sameSubject check_3fad0a1087d9_6.subject = .yes ∧
      ∀ v ∈ check_3fad0a1087d9_6.verbs, e.measure v check_3fad0a1087d9_6.subject = .yes) ∧
    review check_3fad0a1087d9_6 {e with outcome := f} = ((review check_3fad0a1087d9_6 e).1, f check_3fad0a1087d9_6.subject) :=
  ⟨recorded_iff check_3fad0a1087d9_6 e, outcome_independent check_3fad0a1087d9_6 e f⟩
example : tests check_3fad0a1087d9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第十条（节选）　本市培育中国特色金融文化，引导金融行业坚持守正创新，弘扬诚信文化和契约精神，树立正确的经营观、业绩观和风险观，依法合规审慎稳健经营，履行社会责任。
地方行动与政策成效分开记录
-/
def check_7d11432b70f0_10 : Rule :=
  ⟨"本市", ["培育"], "中国特色金融文化，引导金融行业坚持守正创新，弘扬诚信文化和契约精神，树立正确的经营观、业绩观和风险观，依法合规审慎稳健经营，履行社会责任"⟩
theorem rule_7d11432b70f0_10 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_10 e).1 = .recorded ↔
      check_7d11432b70f0_10.verbs ≠ [] ∧ e.scope check_7d11432b70f0_10.context = .yes ∧
      e.sameSubject check_7d11432b70f0_10.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_10.verbs, e.measure v check_7d11432b70f0_10.subject = .yes) ∧
    review check_7d11432b70f0_10 {e with outcome := f} = ((review check_7d11432b70f0_10 e).1, f check_7d11432b70f0_10.subject) :=
  ⟨recorded_iff check_7d11432b70f0_10 e, outcome_independent check_7d11432b70f0_10 e f⟩
example : tests check_7d11432b70f0_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十六条（节选）　支持企业建立制造业创新中心、企业技术中心等产业创新平台。
地方行动与政策成效分开记录
-/
def check_4201e9beaee2_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业建立制造业创新中心、企业技术中心等产业创新平台"⟩
theorem rule_4201e9beaee2_26 (e : Evidence) (f : String → Fact) :
    ((review check_4201e9beaee2_26 e).1 = .recorded ↔
      check_4201e9beaee2_26.verbs ≠ [] ∧ e.scope check_4201e9beaee2_26.context = .yes ∧
      e.sameSubject check_4201e9beaee2_26.subject = .yes ∧
      ∀ v ∈ check_4201e9beaee2_26.verbs, e.measure v check_4201e9beaee2_26.subject = .yes) ∧
    review check_4201e9beaee2_26 {e with outcome := f} = ((review check_4201e9beaee2_26 e).1, f check_4201e9beaee2_26.subject) :=
  ⟨recorded_iff check_4201e9beaee2_26 e, outcome_independent check_4201e9beaee2_26 e f⟩
example : tests check_4201e9beaee2_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十条（节选）　本市推进科技创新中心与国际金融中心联动建设，健全科技金融服务体系，完善科技金融生态，推进科技金融创新，优化科技金融产品和服务，发挥金融对科技创新的促进作用。
地方行动与政策成效分开记录
-/
def check_4201e9beaee2_40 : Rule :=
  ⟨"本市", ["推进"], "科技创新中心与国际金融中心联动建设，健全科技金融服务体系，完善科技金融生态，推进科技金融创新，优化科技金融产品和服务，发挥金融对科技创新的促进作用"⟩
theorem rule_4201e9beaee2_40 (e : Evidence) (f : String → Fact) :
    ((review check_4201e9beaee2_40 e).1 = .recorded ↔
      check_4201e9beaee2_40.verbs ≠ [] ∧ e.scope check_4201e9beaee2_40.context = .yes ∧
      e.sameSubject check_4201e9beaee2_40.subject = .yes ∧
      ∀ v ∈ check_4201e9beaee2_40.verbs, e.measure v check_4201e9beaee2_40.subject = .yes) ∧
    review check_4201e9beaee2_40 {e with outcome := f} = ((review check_4201e9beaee2_40 e).1, f check_4201e9beaee2_40.subject) :=
  ⟨recorded_iff check_4201e9beaee2_40 e, outcome_independent check_4201e9beaee2_40 e f⟩
example : tests check_4201e9beaee2_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四十八条（节选）　本市加强知识产权司法保护，完善知识产权诉讼案件审理机制，依法实施惩罚性赔偿制度，加大侵权损害赔偿力度。
地方行动与政策成效分开记录
-/
def check_4201e9beaee2_48 : Rule :=
  ⟨"本市", ["加强"], "知识产权司法保护，完善知识产权诉讼案件审理机制，依法实施惩罚性赔偿制度，加大侵权损害赔偿力度"⟩
theorem rule_4201e9beaee2_48 (e : Evidence) (f : String → Fact) :
    ((review check_4201e9beaee2_48 e).1 = .recorded ↔
      check_4201e9beaee2_48.verbs ≠ [] ∧ e.scope check_4201e9beaee2_48.context = .yes ∧
      e.sameSubject check_4201e9beaee2_48.subject = .yes ∧
      ∀ v ∈ check_4201e9beaee2_48.verbs, e.measure v check_4201e9beaee2_48.subject = .yes) ∧
    review check_4201e9beaee2_48 {e with outcome := f} = ((review check_4201e9beaee2_48 e).1, f check_4201e9beaee2_48.subject) :=
  ⟨recorded_iff check_4201e9beaee2_48 e, outcome_independent check_4201e9beaee2_48 e f⟩
example : tests check_4201e9beaee2_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十三条（节选）　本市鼓励加大应用场景开放力度，支持在公共安全、公共交通、医疗健康、文化教育、生态环境、综合能源利用等领域应用新技术、新模式、新产品，提升城市治理的科学化、精细化、智能化水平，积极发挥科技创新在经济建设、社会发展、民生改善中的作用。
地方行动与政策成效分开记录
-/
def check_4201e9beaee2_53 : Rule :=
  ⟨"本市", ["鼓励"], "加大应用场景开放力度，支持在公共安全、公共交通、医疗健康、文化教育、生态环境、综合能源利用等领域应用新技术、新模式、新产品，提升城市治理的科学化、精细化、智能化水平，积极发挥科技创新在经济建设、社会发展、民生改善中的作用"⟩
theorem rule_4201e9beaee2_53 (e : Evidence) (f : String → Fact) :
    ((review check_4201e9beaee2_53 e).1 = .recorded ↔
      check_4201e9beaee2_53.verbs ≠ [] ∧ e.scope check_4201e9beaee2_53.context = .yes ∧
      e.sameSubject check_4201e9beaee2_53.subject = .yes ∧
      ∀ v ∈ check_4201e9beaee2_53.verbs, e.measure v check_4201e9beaee2_53.subject = .yes) ∧
    review check_4201e9beaee2_53 {e with outcome := f} = ((review check_4201e9beaee2_53 e).1, f check_4201e9beaee2_53.subject) :=
  ⟨recorded_iff check_4201e9beaee2_53 e, outcome_independent check_4201e9beaee2_53 e f⟩
example : tests check_4201e9beaee2_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三条（节选）　本市坚持促进发展和监管规范并举，统筹推进数据权益保护、数据流通利用、数据安全管理，完善支持数字经济发展的体制机制，充分发挥数据在实现治理体系和治理能力现代化、推动经济社会发展中的作用。
地方行动与政策成效分开记录
-/
def check_73ae098bb7c2_3 : Rule :=
  ⟨"本市", ["坚持"], "促进发展和监管规范并举，统筹推进数据权益保护、数据流通利用、数据安全管理，完善支持数字经济发展的体制机制，充分发挥数据在实现治理体系和治理能力现代化、推动经济社会发展中的作用"⟩
theorem rule_73ae098bb7c2_3 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_3 e).1 = .recorded ↔
      check_73ae098bb7c2_3.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_3.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_3.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_3.verbs, e.measure v check_73ae098bb7c2_3.subject = .yes) ∧
    review check_73ae098bb7c2_3 {e with outcome := f} = ((review check_73ae098bb7c2_3 e).1, f check_73ae098bb7c2_3.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_3 e, outcome_independent check_73ae098bb7c2_3 e f⟩
example : tests check_73ae098bb7c2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十三条（节选）　本市制定相关政策，组织开展公共数据开放和开发利用的创新试点，鼓励自然人、法人和非法人组织对公共数据进行深度加工和增值使用。
地方行动与政策成效分开记录
-/
def check_73ae098bb7c2_43 : Rule :=
  ⟨"本市", ["制定"], "相关政策，组织开展公共数据开放和开发利用的创新试点，鼓励自然人、法人和非法人组织对公共数据进行深度加工和增值使用"⟩
theorem rule_73ae098bb7c2_43 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_43 e).1 = .recorded ↔
      check_73ae098bb7c2_43.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_43.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_43.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_43.verbs, e.measure v check_73ae098bb7c2_43.subject = .yes) ∧
    review check_73ae098bb7c2_43 {e with outcome := f} = ((review check_73ae098bb7c2_43 e).1, f check_73ae098bb7c2_43.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_43 e, outcome_independent check_73ae098bb7c2_43 e f⟩
example : tests check_73ae098bb7c2_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五十条（节选）　本市探索构建数据资产评估指标体系，建立数据资产评估制度，开展数据资产凭证试点，反映数据要素的资产价值。
地方行动与政策成效分开记录
-/
def check_73ae098bb7c2_50 : Rule :=
  ⟨"本市", ["探索"], "构建数据资产评估指标体系，建立数据资产评估制度，开展数据资产凭证试点，反映数据要素的资产价值"⟩
theorem rule_73ae098bb7c2_50 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_50 e).1 = .recorded ↔
      check_73ae098bb7c2_50.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_50.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_50.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_50.verbs, e.measure v check_73ae098bb7c2_50.subject = .yes) ∧
    review check_73ae098bb7c2_50 {e with outcome := f} = ((review check_73ae098bb7c2_50 e).1, f check_73ae098bb7c2_50.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_50 e, outcome_independent check_73ae098bb7c2_50 e f⟩
example : tests check_73ae098bb7c2_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十三条（节选）　本市鼓励重点领域产业大数据枢纽建设，融合数据、算法、算力，建设综合性创新平台和行业数据中心。
地方行动与政策成效分开记录
-/
def check_73ae098bb7c2_63 : Rule :=
  ⟨"本市", ["鼓励"], "重点领域产业大数据枢纽建设，融合数据、算法、算力，建设综合性创新平台和行业数据中心"⟩
theorem rule_73ae098bb7c2_63 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_63 e).1 = .recorded ↔
      check_73ae098bb7c2_63.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_63.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_63.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_63.verbs, e.measure v check_73ae098bb7c2_63.subject = .yes) ∧
    review check_73ae098bb7c2_63 {e with outcome := f} = ((review check_73ae098bb7c2_63 e).1, f check_73ae098bb7c2_63.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_63 e, outcome_independent check_73ae098bb7c2_63 e f⟩
example : tests check_73ae098bb7c2_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十四条（节选）　本市设立由无障碍环境建设相关领域专业人士组成的无障碍环境建设专家委员会，为推进无障碍环境建设提供专业支撑。
地方行动与政策成效分开记录
-/
def check_8ffd735b1987_14 : Rule :=
  ⟨"本市", ["设立"], "由无障碍环境建设相关领域专业人士组成的无障碍环境建设专家委员会，为推进无障碍环境建设提供专业支撑"⟩
theorem rule_8ffd735b1987_14 (e : Evidence) (f : String → Fact) :
    ((review check_8ffd735b1987_14 e).1 = .recorded ↔
      check_8ffd735b1987_14.verbs ≠ [] ∧ e.scope check_8ffd735b1987_14.context = .yes ∧
      e.sameSubject check_8ffd735b1987_14.subject = .yes ∧
      ∀ v ∈ check_8ffd735b1987_14.verbs, e.measure v check_8ffd735b1987_14.subject = .yes) ∧
    review check_8ffd735b1987_14 {e with outcome := f} = ((review check_8ffd735b1987_14 e).1, f check_8ffd735b1987_14.subject) :=
  ⟨recorded_iff check_8ffd735b1987_14 e, outcome_independent check_8ffd735b1987_14 e f⟩
example : tests check_8ffd735b1987_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十七条（节选）　本市推进阳光助残工程，促进老年友好社区创建，支持儿童友好城市建设，共同营造无障碍友好环境。
地方行动与政策成效分开记录
-/
def check_8ffd735b1987_57 : Rule :=
  ⟨"本市", ["推进"], "阳光助残工程，促进老年友好社区创建，支持儿童友好城市建设，共同营造无障碍友好环境"⟩
theorem rule_8ffd735b1987_57 (e : Evidence) (f : String → Fact) :
    ((review check_8ffd735b1987_57 e).1 = .recorded ↔
      check_8ffd735b1987_57.verbs ≠ [] ∧ e.scope check_8ffd735b1987_57.context = .yes ∧
      e.sameSubject check_8ffd735b1987_57.subject = .yes ∧
      ∀ v ∈ check_8ffd735b1987_57.verbs, e.measure v check_8ffd735b1987_57.subject = .yes) ∧
    review check_8ffd735b1987_57 {e with outcome := f} = ((review check_8ffd735b1987_57 e).1, f check_8ffd735b1987_57.subject) :=
  ⟨recorded_iff check_8ffd735b1987_57 e, outcome_independent check_8ffd735b1987_57 e f⟩
example : tests check_8ffd735b1987_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第二条（节选）　本市坚持最有利于未成年人的原则，探索建立儿童优先评估机制，依法保障未成年人的生存权、发展权、受保护权、参与权等权利。
地方行动与政策成效分开记录
-/
def check_c997d5bb5253_2 : Rule :=
  ⟨"本市", ["坚持"], "最有利于未成年人的原则，探索建立儿童优先评估机制，依法保障未成年人的生存权、发展权、受保护权、参与权等权利"⟩
theorem rule_c997d5bb5253_2 (e : Evidence) (f : String → Fact) :
    ((review check_c997d5bb5253_2 e).1 = .recorded ↔
      check_c997d5bb5253_2.verbs ≠ [] ∧ e.scope check_c997d5bb5253_2.context = .yes ∧
      e.sameSubject check_c997d5bb5253_2.subject = .yes ∧
      ∀ v ∈ check_c997d5bb5253_2.verbs, e.measure v check_c997d5bb5253_2.subject = .yes) ∧
    review check_c997d5bb5253_2 {e with outcome := f} = ((review check_c997d5bb5253_2 e).1, f check_c997d5bb5253_2.subject) :=
  ⟨recorded_iff check_c997d5bb5253_2 e, outcome_independent check_c997d5bb5253_2 e f⟩
example : tests check_c997d5bb5253_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第五条（节选）　本市持续深化标准化工作改革创新，优化标准化工作机制，提升标准化公共服务水平。
地方行动与政策成效分开记录
-/
def check_d4b3f4024383_5 : Rule :=
  ⟨"本市持续", ["深化"], "标准化工作改革创新，优化标准化工作机制，提升标准化公共服务水平"⟩
theorem rule_d4b3f4024383_5 (e : Evidence) (f : String → Fact) :
    ((review check_d4b3f4024383_5 e).1 = .recorded ↔
      check_d4b3f4024383_5.verbs ≠ [] ∧ e.scope check_d4b3f4024383_5.context = .yes ∧
      e.sameSubject check_d4b3f4024383_5.subject = .yes ∧
      ∀ v ∈ check_d4b3f4024383_5.verbs, e.measure v check_d4b3f4024383_5.subject = .yes) ∧
    review check_d4b3f4024383_5 {e with outcome := f} = ((review check_d4b3f4024383_5 e).1, f check_d4b3f4024383_5.subject) :=
  ⟨recorded_iff check_d4b3f4024383_5 e, outcome_independent check_d4b3f4024383_5 e f⟩
example : tests check_d4b3f4024383_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第八条（节选）　鼓励检验检测机构开展技术研发，创新管理服务模式，参与标准制定。
地方行动与政策成效分开记录
-/
def check_7efc45a17005_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "检验检测机构开展技术研发，创新管理服务模式，参与标准制定"⟩
theorem rule_7efc45a17005_8 (e : Evidence) (f : String → Fact) :
    ((review check_7efc45a17005_8 e).1 = .recorded ↔
      check_7efc45a17005_8.verbs ≠ [] ∧ e.scope check_7efc45a17005_8.context = .yes ∧
      e.sameSubject check_7efc45a17005_8.subject = .yes ∧
      ∀ v ∈ check_7efc45a17005_8.verbs, e.measure v check_7efc45a17005_8.subject = .yes) ∧
    review check_7efc45a17005_8 {e with outcome := f} = ((review check_7efc45a17005_8 e).1, f check_7efc45a17005_8.subject) :=
  ⟨recorded_iff check_7efc45a17005_8 e, outcome_independent check_7efc45a17005_8 e f⟩
example : tests check_7efc45a17005_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三十四条（节选）　本市实行新生儿疾病筛查制度。
地方行动与政策成效分开记录
-/
def check_014077948906_34 : Rule :=
  ⟨"本市", ["实行"], "新生儿疾病筛查制度"⟩
theorem rule_014077948906_34 (e : Evidence) (f : String → Fact) :
    ((review check_014077948906_34 e).1 = .recorded ↔
      check_014077948906_34.verbs ≠ [] ∧ e.scope check_014077948906_34.context = .yes ∧
      e.sameSubject check_014077948906_34.subject = .yes ∧
      ∀ v ∈ check_014077948906_34.verbs, e.measure v check_014077948906_34.subject = .yes) ∧
    review check_014077948906_34 {e with outcome := f} = ((review check_014077948906_34 e).1, f check_014077948906_34.subject) :=
  ⟨recorded_iff check_014077948906_34 e, outcome_independent check_014077948906_34 e f⟩
example : tests check_014077948906_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十八条（节选）　本市完善科技服务业支持政策，推动专业化科技服务平台建设，鼓励各类科技服务机构创新服务模式，为民营经济组织科技创新和产业发展提供研究开发、检验检测、科技咨询、技术转移转化、概念验证与创业孵化、科技金融、知识产权、科技数据与信息、科技人才培训等服务。
地方行动与政策成效分开记录
-/
def check_c452535b2b0c_38 : Rule :=
  ⟨"本市", ["完善"], "科技服务业支持政策，推动专业化科技服务平台建设，鼓励各类科技服务机构创新服务模式，为民营经济组织科技创新和产业发展提供研究开发、检验检测、科技咨询、技术转移转化、概念验证与创业孵化、科技金融、知识产权、科技数据与信息、科技人才培训等服务"⟩
theorem rule_c452535b2b0c_38 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_38 e).1 = .recorded ↔
      check_c452535b2b0c_38.verbs ≠ [] ∧ e.scope check_c452535b2b0c_38.context = .yes ∧
      e.sameSubject check_c452535b2b0c_38.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_38.verbs, e.measure v check_c452535b2b0c_38.subject = .yes) ∧
    review check_c452535b2b0c_38 {e with outcome := f} = ((review check_c452535b2b0c_38 e).1, f check_c452535b2b0c_38.subject) :=
  ⟨recorded_iff check_c452535b2b0c_38 e, outcome_independent check_c452535b2b0c_38 e f⟩
example : tests check_c452535b2b0c_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三条（节选）　本市坚持气象事业科技型、基础性、先导性社会公益事业的定位，适应濒江临海和超大城市的特点，推进气象现代化建设，构建科技领先、监测精密、预报精准、服务精细、人民满意的现代气象体系。
地方行动与政策成效分开记录
-/
def check_3d1bc764b829_3 : Rule :=
  ⟨"本市", ["坚持"], "气象事业科技型、基础性、先导性社会公益事业的定位，适应濒江临海和超大城市的特点，推进气象现代化建设，构建科技领先、监测精密、预报精准、服务精细、人民满意的现代气象体系"⟩
theorem rule_3d1bc764b829_3 (e : Evidence) (f : String → Fact) :
    ((review check_3d1bc764b829_3 e).1 = .recorded ↔
      check_3d1bc764b829_3.verbs ≠ [] ∧ e.scope check_3d1bc764b829_3.context = .yes ∧
      e.sameSubject check_3d1bc764b829_3.subject = .yes ∧
      ∀ v ∈ check_3d1bc764b829_3.verbs, e.measure v check_3d1bc764b829_3.subject = .yes) ∧
    review check_3d1bc764b829_3 {e with outcome := f} = ((review check_3d1bc764b829_3 e).1, f check_3d1bc764b829_3.subject) :=
  ⟨recorded_iff check_3d1bc764b829_3 e, outcome_independent check_3d1bc764b829_3 e f⟩
example : tests check_3d1bc764b829_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第九条（节选）　本市推动长江三角洲（以下简称长三角）区域消费者权益保护工作协作，开展满意消费长三角行动，探索异地异店退换货，对重大消费事件开展联合调查，联合公布侵害消费者合法权益典型案例，促进长三角区域消费者权益保护重大政策协调和消费环境优化。
地方行动与政策成效分开记录
-/
def check_f4f5dee5a30b_9 : Rule :=
  ⟨"本市", ["推动"], "长江三角洲（以下简称长三角）区域消费者权益保护工作协作，开展满意消费长三角行动，探索异地异店退换货，对重大消费事件开展联合调查，联合公布侵害消费者合法权益典型案例，促进长三角区域消费者权益保护重大政策协调和消费环境优化"⟩
theorem rule_f4f5dee5a30b_9 (e : Evidence) (f : String → Fact) :
    ((review check_f4f5dee5a30b_9 e).1 = .recorded ↔
      check_f4f5dee5a30b_9.verbs ≠ [] ∧ e.scope check_f4f5dee5a30b_9.context = .yes ∧
      e.sameSubject check_f4f5dee5a30b_9.subject = .yes ∧
      ∀ v ∈ check_f4f5dee5a30b_9.verbs, e.measure v check_f4f5dee5a30b_9.subject = .yes) ∧
    review check_f4f5dee5a30b_9 {e with outcome := f} = ((review check_f4f5dee5a30b_9 e).1, f check_f4f5dee5a30b_9.subject) :=
  ⟨recorded_iff check_f4f5dee5a30b_9 e, outcome_independent check_f4f5dee5a30b_9 e f⟩
example : tests check_f4f5dee5a30b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十七条（节选）　本市坚持政府引导、市场主导、社会参与，营造安全放心的消费环境，全面提升消费繁荣度、活跃度和便利度，增强消费对经济发展的基础性作用，建设具有全球影响力、竞争力、美誉度的国际消费中心城市。
地方行动与政策成效分开记录
-/
def check_f4f5dee5a30b_67 : Rule :=
  ⟨"本市", ["坚持"], "政府引导、市场主导、社会参与，营造安全放心的消费环境，全面提升消费繁荣度、活跃度和便利度，增强消费对经济发展的基础性作用，建设具有全球影响力、竞争力、美誉度的国际消费中心城市"⟩
theorem rule_f4f5dee5a30b_67 (e : Evidence) (f : String → Fact) :
    ((review check_f4f5dee5a30b_67 e).1 = .recorded ↔
      check_f4f5dee5a30b_67.verbs ≠ [] ∧ e.scope check_f4f5dee5a30b_67.context = .yes ∧
      e.sameSubject check_f4f5dee5a30b_67.subject = .yes ∧
      ∀ v ∈ check_f4f5dee5a30b_67.verbs, e.measure v check_f4f5dee5a30b_67.subject = .yes) ∧
    review check_f4f5dee5a30b_67 {e with outcome := f} = ((review check_f4f5dee5a30b_67 e).1, f check_f4f5dee5a30b_67.subject) :=
  ⟨recorded_iff check_f4f5dee5a30b_67 e, outcome_independent check_f4f5dee5a30b_67 e f⟩
example : tests check_f4f5dee5a30b_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三条（节选）　本市坚持以人民健康为中心，把人民健康放在优先发展的战略地位，将健康理念融入各项政策，构建大卫生、大健康治理格局；
地方行动与政策成效分开记录
-/
def check_998b11a0c8b4_3 : Rule :=
  ⟨"本市", ["坚持"], "以人民健康为中心，把人民健康放在优先发展的战略地位，将健康理念融入各项政策，构建大卫生、大健康治理格局"⟩
theorem rule_998b11a0c8b4_3 (e : Evidence) (f : String → Fact) :
    ((review check_998b11a0c8b4_3 e).1 = .recorded ↔
      check_998b11a0c8b4_3.verbs ≠ [] ∧ e.scope check_998b11a0c8b4_3.context = .yes ∧
      e.sameSubject check_998b11a0c8b4_3.subject = .yes ∧
      ∀ v ∈ check_998b11a0c8b4_3.verbs, e.measure v check_998b11a0c8b4_3.subject = .yes) ∧
    review check_998b11a0c8b4_3 {e with outcome := f} = ((review check_998b11a0c8b4_3 e).1, f check_998b11a0c8b4_3.subject) :=
  ⟨recorded_iff check_998b11a0c8b4_3 e, outcome_independent check_998b11a0c8b4_3 e f⟩
example : tests check_998b11a0c8b4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第五十二条（节选）　本市探索建立环境污染责任保险制度，鼓励石油、化工、钢铁、电力、冶金等相关企业投保环境污染责任险。
地方行动与政策成效分开记录
-/
def check_5065a928fc91_52 : Rule :=
  ⟨"本市", ["探索"], "建立环境污染责任保险制度，鼓励石油、化工、钢铁、电力、冶金等相关企业投保环境污染责任险"⟩
theorem rule_5065a928fc91_52 (e : Evidence) (f : String → Fact) :
    ((review check_5065a928fc91_52 e).1 = .recorded ↔
      check_5065a928fc91_52.verbs ≠ [] ∧ e.scope check_5065a928fc91_52.context = .yes ∧
      e.sameSubject check_5065a928fc91_52.subject = .yes ∧
      ∀ v ∈ check_5065a928fc91_52.verbs, e.measure v check_5065a928fc91_52.subject = .yes) ∧
    review check_5065a928fc91_52 {e with outcome := f} = ((review check_5065a928fc91_52 e).1, f check_5065a928fc91_52.subject) :=
  ⟨recorded_iff check_5065a928fc91_52 e, outcome_independent check_5065a928fc91_52 e f⟩
example : tests check_5065a928fc91_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三条（节选）　本市开展知识产权保护工作，遵循“严保护、大保护、快保护、同保护”的原则，坚持行政保护、司法保护与社会共治相结合，深化知识产权保护工作体制机制改革，构建制度完备、体系健全、环境优越的国际知识产权保护高地。
地方行动与政策成效分开记录
-/
def check_e20ebd3c05f8_3 : Rule :=
  ⟨"本市", ["开展"], "知识产权保护工作，遵循“严保护、大保护、快保护、同保护”的原则，坚持行政保护、司法保护与社会共治相结合，深化知识产权保护工作体制机制改革，构建制度完备、体系健全、环境优越的国际知识产权保护高地"⟩
theorem rule_e20ebd3c05f8_3 (e : Evidence) (f : String → Fact) :
    ((review check_e20ebd3c05f8_3 e).1 = .recorded ↔
      check_e20ebd3c05f8_3.verbs ≠ [] ∧ e.scope check_e20ebd3c05f8_3.context = .yes ∧
      e.sameSubject check_e20ebd3c05f8_3.subject = .yes ∧
      ∀ v ∈ check_e20ebd3c05f8_3.verbs, e.measure v check_e20ebd3c05f8_3.subject = .yes) ∧
    review check_e20ebd3c05f8_3 {e with outcome := f} = ((review check_e20ebd3c05f8_3 e).1, f check_e20ebd3c05f8_3.subject) :=
  ⟨recorded_iff check_e20ebd3c05f8_3 e, outcome_independent check_e20ebd3c05f8_3 e f⟩
example : tests check_e20ebd3c05f8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第七条（节选）　本市推进长江三角洲区域知识产权保护会商和信息共享，建立区域知识产权快速维权机制，完善立案协助、调查取证、证据互认及应急联动等工作机制，实施重大知识产权违法行为联合信用惩戒，实现知识产权执法互助、监管互动、信息互通、经验互鉴。
地方行动与政策成效分开记录
-/
def check_e20ebd3c05f8_7 : Rule :=
  ⟨"本市", ["推进"], "长江三角洲区域知识产权保护会商和信息共享，建立区域知识产权快速维权机制，完善立案协助、调查取证、证据互认及应急联动等工作机制，实施重大知识产权违法行为联合信用惩戒，实现知识产权执法互助、监管互动、信息互通、经验互鉴"⟩
theorem rule_e20ebd3c05f8_7 (e : Evidence) (f : String → Fact) :
    ((review check_e20ebd3c05f8_7 e).1 = .recorded ↔
      check_e20ebd3c05f8_7.verbs ≠ [] ∧ e.scope check_e20ebd3c05f8_7.context = .yes ∧
      e.sameSubject check_e20ebd3c05f8_7.subject = .yes ∧
      ∀ v ∈ check_e20ebd3c05f8_7.verbs, e.measure v check_e20ebd3c05f8_7.subject = .yes) ∧
    review check_e20ebd3c05f8_7 {e with outcome := f} = ((review check_e20ebd3c05f8_7 e).1, f check_e20ebd3c05f8_7.subject) :=
  ⟨recorded_iff check_e20ebd3c05f8_7 e, outcome_independent check_e20ebd3c05f8_7 e f⟩
example : tests check_e20ebd3c05f8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十条（节选）　本市加大知识产权侵权赔偿力度，对情节严重的故意侵权行为，依法判令其承担惩罚性赔偿责任。
地方行动与政策成效分开记录
-/
def check_e20ebd3c05f8_30 : Rule :=
  ⟨"本市", ["加大"], "知识产权侵权赔偿力度，对情节严重的故意侵权行为，依法判令其承担惩罚性赔偿责任"⟩
theorem rule_e20ebd3c05f8_30 (e : Evidence) (f : String → Fact) :
    ((review check_e20ebd3c05f8_30 e).1 = .recorded ↔
      check_e20ebd3c05f8_30.verbs ≠ [] ∧ e.scope check_e20ebd3c05f8_30.context = .yes ∧
      e.sameSubject check_e20ebd3c05f8_30.subject = .yes ∧
      ∀ v ∈ check_e20ebd3c05f8_30.verbs, e.measure v check_e20ebd3c05f8_30.subject = .yes) ∧
    review check_e20ebd3c05f8_30 {e with outcome := f} = ((review check_e20ebd3c05f8_30 e).1, f check_e20ebd3c05f8_30.subject) :=
  ⟨recorded_iff check_e20ebd3c05f8_30 e, outcome_independent check_e20ebd3c05f8_30 e f⟩
example : tests check_e20ebd3c05f8_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十二条（节选）　本市鼓励种子企业利用公益性研究成果，培育具有自主知识产权的优良品种，开展种业关键共性技术研发，以种业创新带动产业链上下游协同发展。
地方行动与政策成效分开记录
-/
def check_9e25e61ea8fc_22 : Rule :=
  ⟨"本市", ["鼓励"], "种子企业利用公益性研究成果，培育具有自主知识产权的优良品种，开展种业关键共性技术研发，以种业创新带动产业链上下游协同发展"⟩
theorem rule_9e25e61ea8fc_22 (e : Evidence) (f : String → Fact) :
    ((review check_9e25e61ea8fc_22 e).1 = .recorded ↔
      check_9e25e61ea8fc_22.verbs ≠ [] ∧ e.scope check_9e25e61ea8fc_22.context = .yes ∧
      e.sameSubject check_9e25e61ea8fc_22.subject = .yes ∧
      ∀ v ∈ check_9e25e61ea8fc_22.verbs, e.measure v check_9e25e61ea8fc_22.subject = .yes) ∧
    review check_9e25e61ea8fc_22 {e with outcome := f} = ((review check_9e25e61ea8fc_22 e).1, f check_9e25e61ea8fc_22.subject) :=
  ⟨recorded_iff check_9e25e61ea8fc_22 e, outcome_independent check_9e25e61ea8fc_22 e f⟩
example : tests check_9e25e61ea8fc_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十九条（节选）　鼓励企业利用自身技术、设施和服务优势制作相关科普产品和内容，创办科普场馆或者线上科普平台，向公众展示科技成果，传播科技知识。
地方行动与政策成效分开记录
-/
def check_0001d21d3106_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业利用自身技术、设施和服务优势制作相关科普产品和内容，创办科普场馆或者线上科普平台，向公众展示科技成果，传播科技知识"⟩
theorem rule_0001d21d3106_29 (e : Evidence) (f : String → Fact) :
    ((review check_0001d21d3106_29 e).1 = .recorded ↔
      check_0001d21d3106_29.verbs ≠ [] ∧ e.scope check_0001d21d3106_29.context = .yes ∧
      e.sameSubject check_0001d21d3106_29.subject = .yes ∧
      ∀ v ∈ check_0001d21d3106_29.verbs, e.measure v check_0001d21d3106_29.subject = .yes) ∧
    review check_0001d21d3106_29 {e with outcome := f} = ((review check_0001d21d3106_29 e).1, f check_0001d21d3106_29.subject) :=
  ⟨recorded_iff check_0001d21d3106_29 e, outcome_independent check_0001d21d3106_29 e f⟩
example : tests check_0001d21d3106_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二条（节选）　本市坚持科技创新在现代化建设全局中的核心地位，坚持推进高水平科技自立自强，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持发挥市场配置创新资源的决定性作用、更好发挥政府作用。
地方行动与政策成效分开记录
-/
def check_c4b09f2502ad_2 : Rule :=
  ⟨"本市", ["坚持"], "科技创新在现代化建设全局中的核心地位，坚持推进高水平科技自立自强，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持发挥市场配置创新资源的决定性作用、更好发挥政府作用"⟩
theorem rule_c4b09f2502ad_2 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_2 e).1 = .recorded ↔
      check_c4b09f2502ad_2.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_2.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_2.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_2.verbs, e.measure v check_c4b09f2502ad_2.subject = .yes) ∧
    review check_c4b09f2502ad_2 {e with outcome := f} = ((review check_c4b09f2502ad_2 e).1, f check_c4b09f2502ad_2.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_2 e, outcome_independent check_c4b09f2502ad_2 e f⟩
example : tests check_c4b09f2502ad_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十六条（节选）　本市建立面向未来的科技创新人才培养机制。
地方行动与政策成效分开记录
-/
def check_c4b09f2502ad_26 : Rule :=
  ⟨"本市", ["建立"], "面向未来的科技创新人才培养机制"⟩
theorem rule_c4b09f2502ad_26 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_26 e).1 = .recorded ↔
      check_c4b09f2502ad_26.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_26.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_26.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_26.verbs, e.measure v check_c4b09f2502ad_26.subject = .yes) ∧
    review check_c4b09f2502ad_26 {e with outcome := f} = ((review check_c4b09f2502ad_26 e).1, f check_c4b09f2502ad_26.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_26 e, outcome_independent check_c4b09f2502ad_26 e f⟩
example : tests check_c4b09f2502ad_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第四十六条（节选）　政府设立的医疗卫生机构开展科研管理、成果转化，参照本条例规定执行。
地方行动与政策成效分开记录
-/
def check_c4b09f2502ad_46 : Rule :=
  ⟨"政府设立的医疗卫生机构", ["开展"], "科研管理、成果转化，参照本条例规定执行"⟩
theorem rule_c4b09f2502ad_46 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_46 e).1 = .recorded ↔
      check_c4b09f2502ad_46.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_46.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_46.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_46.verbs, e.measure v check_c4b09f2502ad_46.subject = .yes) ∧
    review check_c4b09f2502ad_46 {e with outcome := f} = ((review check_c4b09f2502ad_46 e).1, f check_c4b09f2502ad_46.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_46 e, outcome_independent check_c4b09f2502ad_46 e f⟩
example : tests check_c4b09f2502ad_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十八条（节选）　市、区人民政府加强粮食生产防灾减灾救灾能力建设，强化农业农村、粮食物资储备、气象、水务、应急等部门的信息共享，加大防灾减灾救灾科学研究支持力度。
地方行动与政策成效分开记录
-/
def check_184b7bdb6999_18 : Rule :=
  ⟨"市、区人民政府", ["加强"], "粮食生产防灾减灾救灾能力建设，强化农业农村、粮食物资储备、气象、水务、应急等部门的信息共享，加大防灾减灾救灾科学研究支持力度"⟩
theorem rule_184b7bdb6999_18 (e : Evidence) (f : String → Fact) :
    ((review check_184b7bdb6999_18 e).1 = .recorded ↔
      check_184b7bdb6999_18.verbs ≠ [] ∧ e.scope check_184b7bdb6999_18.context = .yes ∧
      e.sameSubject check_184b7bdb6999_18.subject = .yes ∧
      ∀ v ∈ check_184b7bdb6999_18.verbs, e.measure v check_184b7bdb6999_18.subject = .yes) ∧
    review check_184b7bdb6999_18 {e with outcome := f} = ((review check_184b7bdb6999_18 e).1, f check_184b7bdb6999_18.subject) :=
  ⟨recorded_iff check_184b7bdb6999_18 e, outcome_independent check_184b7bdb6999_18 e f⟩
example : tests check_184b7bdb6999_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十九条（节选）　本市加强粮食科技创新能力建设，支持粮食领域基础研究、关键技术研发、工艺改进；
地方行动与政策成效分开记录
-/
def check_184b7bdb6999_39 : Rule :=
  ⟨"本市", ["加强"], "粮食科技创新能力建设，支持粮食领域基础研究、关键技术研发、工艺改进"⟩
theorem rule_184b7bdb6999_39 (e : Evidence) (f : String → Fact) :
    ((review check_184b7bdb6999_39 e).1 = .recorded ↔
      check_184b7bdb6999_39.verbs ≠ [] ∧ e.scope check_184b7bdb6999_39.context = .yes ∧
      e.sameSubject check_184b7bdb6999_39.subject = .yes ∧
      ∀ v ∈ check_184b7bdb6999_39.verbs, e.measure v check_184b7bdb6999_39.subject = .yes) ∧
    review check_184b7bdb6999_39 {e with outcome := f} = ((review check_184b7bdb6999_39 e).1, f check_184b7bdb6999_39.subject) :=
  ⟨recorded_iff check_184b7bdb6999_39 e, outcome_independent check_184b7bdb6999_39 e f⟩
example : tests check_184b7bdb6999_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第九条（节选）　本市建立以精神卫生专科医疗机构和精神疾病预防控制机构为主体，设置精神科门诊或者心理治疗门诊的综合性医疗机构、专门从事心理治疗的医疗机构为辅助，社区卫生服务机构、精神障碍患者社区康复机构、精神障碍患者社区养护机构和心理咨询机构等为依托的精神卫生服务体系。
地方行动与政策成效分开记录
-/
def check_fa1fa3a5574d_9 : Rule :=
  ⟨"本市", ["建立"], "以精神卫生专科医疗机构和精神疾病预防控制机构为主体，设置精神科门诊或者心理治疗门诊的综合性医疗机构、专门从事心理治疗的医疗机构为辅助，社区卫生服务机构、精神障碍患者社区康复机构、精神障碍患者社区养护机构和心理咨询机构等为依托的精神卫生服务体系"⟩
theorem rule_fa1fa3a5574d_9 (e : Evidence) (f : String → Fact) :
    ((review check_fa1fa3a5574d_9 e).1 = .recorded ↔
      check_fa1fa3a5574d_9.verbs ≠ [] ∧ e.scope check_fa1fa3a5574d_9.context = .yes ∧
      e.sameSubject check_fa1fa3a5574d_9.subject = .yes ∧
      ∀ v ∈ check_fa1fa3a5574d_9.verbs, e.measure v check_fa1fa3a5574d_9.subject = .yes) ∧
    review check_fa1fa3a5574d_9 {e with outcome := f} = ((review check_fa1fa3a5574d_9 e).1, f check_fa1fa3a5574d_9.subject) :=
  ⟨recorded_iff check_fa1fa3a5574d_9 e, outcome_independent check_fa1fa3a5574d_9 e f⟩
example : tests check_fa1fa3a5574d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十一条（节选）　本市推动长三角区域宣传、统战、档案等部门和党史研究、社科研究、党校、高校等机构以及红色资源相关管理单位开展各个历史时期红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升长三角区域在全国相关学术研究领域的影响力。
地方行动与政策成效分开记录
-/
def check_37432314a98e_41 : Rule :=
  ⟨"本市", ["推动"], "长三角区域宣传、统战、档案等部门和党史研究、社科研究、党校、高校等机构以及红色资源相关管理单位开展各个历史时期红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升长三角区域在全国相关学术研究领域的影响力"⟩
theorem rule_37432314a98e_41 (e : Evidence) (f : String → Fact) :
    ((review check_37432314a98e_41 e).1 = .recorded ↔
      check_37432314a98e_41.verbs ≠ [] ∧ e.scope check_37432314a98e_41.context = .yes ∧
      e.sameSubject check_37432314a98e_41.subject = .yes ∧
      ∀ v ∈ check_37432314a98e_41.verbs, e.measure v check_37432314a98e_41.subject = .yes) ∧
    review check_37432314a98e_41 {e with outcome := f} = ((review check_37432314a98e_41 e).1, f check_37432314a98e_41.subject) :=
  ⟨recorded_iff check_37432314a98e_41 e, outcome_independent check_37432314a98e_41 e f⟩
example : tests check_37432314a98e_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十条（节选）　本市加强药品和医疗器械国际交流合作，促进研发创新和产业国际化发展。
地方行动与政策成效分开记录
-/
def check_0b9a2e7e1cb4_10 : Rule :=
  ⟨"本市", ["加强"], "药品和医疗器械国际交流合作，促进研发创新和产业国际化发展"⟩
theorem rule_0b9a2e7e1cb4_10 (e : Evidence) (f : String → Fact) :
    ((review check_0b9a2e7e1cb4_10 e).1 = .recorded ↔
      check_0b9a2e7e1cb4_10.verbs ≠ [] ∧ e.scope check_0b9a2e7e1cb4_10.context = .yes ∧
      e.sameSubject check_0b9a2e7e1cb4_10.subject = .yes ∧
      ∀ v ∈ check_0b9a2e7e1cb4_10.verbs, e.measure v check_0b9a2e7e1cb4_10.subject = .yes) ∧
    review check_0b9a2e7e1cb4_10 {e with outcome := f} = ((review check_0b9a2e7e1cb4_10 e).1, f check_0b9a2e7e1cb4_10.subject) :=
  ⟨recorded_iff check_0b9a2e7e1cb4_10 e, outcome_independent check_0b9a2e7e1cb4_10 e f⟩
example : tests check_0b9a2e7e1cb4_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十七条（节选）　本市支持国家药品监督管理局药品审评检查长三角分中心、医疗器械技术审评检查长三角分中心建设，为注册、备案申请人提供指导服务，加快产品注册上市。
地方行动与政策成效分开记录
-/
def check_0b9a2e7e1cb4_17 : Rule :=
  ⟨"本市", ["支持"], "国家药品监督管理局药品审评检查长三角分中心、医疗器械技术审评检查长三角分中心建设，为注册、备案申请人提供指导服务，加快产品注册上市"⟩
theorem rule_0b9a2e7e1cb4_17 (e : Evidence) (f : String → Fact) :
    ((review check_0b9a2e7e1cb4_17 e).1 = .recorded ↔
      check_0b9a2e7e1cb4_17.verbs ≠ [] ∧ e.scope check_0b9a2e7e1cb4_17.context = .yes ∧
      e.sameSubject check_0b9a2e7e1cb4_17.subject = .yes ∧
      ∀ v ∈ check_0b9a2e7e1cb4_17.verbs, e.measure v check_0b9a2e7e1cb4_17.subject = .yes) ∧
    review check_0b9a2e7e1cb4_17 {e with outcome := f} = ((review check_0b9a2e7e1cb4_17 e).1, f check_0b9a2e7e1cb4_17.subject) :=
  ⟨recorded_iff check_0b9a2e7e1cb4_17 e, outcome_independent check_0b9a2e7e1cb4_17 e f⟩
example : tests check_0b9a2e7e1cb4_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十八条（节选）　本市加强药品和医疗器械的知识产权保护，健全创新药品和医疗器械的专利快速审查服务机制，激励药品和医疗器械创新研发。
地方行动与政策成效分开记录
-/
def check_0b9a2e7e1cb4_18 : Rule :=
  ⟨"本市", ["加强"], "药品和医疗器械的知识产权保护，健全创新药品和医疗器械的专利快速审查服务机制，激励药品和医疗器械创新研发"⟩
theorem rule_0b9a2e7e1cb4_18 (e : Evidence) (f : String → Fact) :
    ((review check_0b9a2e7e1cb4_18 e).1 = .recorded ↔
      check_0b9a2e7e1cb4_18.verbs ≠ [] ∧ e.scope check_0b9a2e7e1cb4_18.context = .yes ∧
      e.sameSubject check_0b9a2e7e1cb4_18.subject = .yes ∧
      ∀ v ∈ check_0b9a2e7e1cb4_18.verbs, e.measure v check_0b9a2e7e1cb4_18.subject = .yes) ∧
    review check_0b9a2e7e1cb4_18 {e with outcome := f} = ((review check_0b9a2e7e1cb4_18 e).1, f check_0b9a2e7e1cb4_18.subject) :=
  ⟨recorded_iff check_0b9a2e7e1cb4_18 e, outcome_independent check_0b9a2e7e1cb4_18 e f⟩
example : tests check_0b9a2e7e1cb4_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四十五条（节选）　药品监管部门统筹规范药品和医疗器械监督检查行为，制定同一检查对象的监督检查流程，整合监督检查事项，合理确定检查频次。
地方行动与政策成效分开记录
-/
def check_0b9a2e7e1cb4_45 : Rule :=
  ⟨"药品监管部门", ["统筹"], "规范药品和医疗器械监督检查行为，制定同一检查对象的监督检查流程，整合监督检查事项，合理确定检查频次"⟩
theorem rule_0b9a2e7e1cb4_45 (e : Evidence) (f : String → Fact) :
    ((review check_0b9a2e7e1cb4_45 e).1 = .recorded ↔
      check_0b9a2e7e1cb4_45.verbs ≠ [] ∧ e.scope check_0b9a2e7e1cb4_45.context = .yes ∧
      e.sameSubject check_0b9a2e7e1cb4_45.subject = .yes ∧
      ∀ v ∈ check_0b9a2e7e1cb4_45.verbs, e.measure v check_0b9a2e7e1cb4_45.subject = .yes) ∧
    review check_0b9a2e7e1cb4_45 {e with outcome := f} = ((review check_0b9a2e7e1cb4_45 e).1, f check_0b9a2e7e1cb4_45.subject) :=
  ⟨recorded_iff check_0b9a2e7e1cb4_45 e, outcome_independent check_0b9a2e7e1cb4_45 e f⟩
example : tests check_0b9a2e7e1cb4_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四十七条（节选）　本市支持药品和医疗器械监管科学研究。
地方行动与政策成效分开记录
-/
def check_0b9a2e7e1cb4_47 : Rule :=
  ⟨"本市", ["支持"], "药品和医疗器械监管科学研究"⟩
theorem rule_0b9a2e7e1cb4_47 (e : Evidence) (f : String → Fact) :
    ((review check_0b9a2e7e1cb4_47 e).1 = .recorded ↔
      check_0b9a2e7e1cb4_47.verbs ≠ [] ∧ e.scope check_0b9a2e7e1cb4_47.context = .yes ∧
      e.sameSubject check_0b9a2e7e1cb4_47.subject = .yes ∧
      ∀ v ∈ check_0b9a2e7e1cb4_47.verbs, e.measure v check_0b9a2e7e1cb4_47.subject = .yes) ∧
    review check_0b9a2e7e1cb4_47 {e with outcome := f} = ((review check_0b9a2e7e1cb4_47 e).1, f check_0b9a2e7e1cb4_47.subject) :=
  ⟨recorded_iff check_0b9a2e7e1cb4_47 e, outcome_independent check_0b9a2e7e1cb4_47 e f⟩
example : tests check_0b9a2e7e1cb4_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第八条（节选）　本市建立野生动物保护专家委员会，为有关野生动物及其栖息地名录制定和调整、保护规划和措施制定、安全风险防控等提供咨询意见。
地方行动与政策成效分开记录
-/
def check_60f84f94d5f0_8 : Rule :=
  ⟨"本市", ["建立"], "野生动物保护专家委员会，为有关野生动物及其栖息地名录制定和调整、保护规划和措施制定、安全风险防控等提供咨询意见"⟩
theorem rule_60f84f94d5f0_8 (e : Evidence) (f : String → Fact) :
    ((review check_60f84f94d5f0_8 e).1 = .recorded ↔
      check_60f84f94d5f0_8.verbs ≠ [] ∧ e.scope check_60f84f94d5f0_8.context = .yes ∧
      e.sameSubject check_60f84f94d5f0_8.subject = .yes ∧
      ∀ v ∈ check_60f84f94d5f0_8.verbs, e.measure v check_60f84f94d5f0_8.subject = .yes) ∧
    review check_60f84f94d5f0_8 {e with outcome := f} = ((review check_60f84f94d5f0_8 e).1, f check_60f84f94d5f0_8.subject) :=
  ⟨recorded_iff check_60f84f94d5f0_8 e, outcome_independent check_60f84f94d5f0_8 e f⟩
example : tests check_60f84f94d5f0_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第十一条（节选）　本市加强对野生动物及其栖息地的保护。
地方行动与政策成效分开记录
-/
def check_60f84f94d5f0_11 : Rule :=
  ⟨"本市", ["加强"], "对野生动物及其栖息地的保护"⟩
theorem rule_60f84f94d5f0_11 (e : Evidence) (f : String → Fact) :
    ((review check_60f84f94d5f0_11 e).1 = .recorded ↔
      check_60f84f94d5f0_11.verbs ≠ [] ∧ e.scope check_60f84f94d5f0_11.context = .yes ∧
      e.sameSubject check_60f84f94d5f0_11.subject = .yes ∧
      ∀ v ∈ check_60f84f94d5f0_11.verbs, e.measure v check_60f84f94d5f0_11.subject = .yes) ∧
    review check_60f84f94d5f0_11 {e with outcome := f} = ((review check_60f84f94d5f0_11 e).1, f check_60f84f94d5f0_11.subject) :=
  ⟨recorded_iff check_60f84f94d5f0_11 e, outcome_independent check_60f84f94d5f0_11 e f⟩
example : tests check_60f84f94d5f0_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十九条（节选）　市、区人民政府建立由野生动物保护主管部门和市场监管、公安、交通、规划资源、生态环境、邮政、城管执法等部门组成的野生动物联合执法工作协调机制，定期沟通、研究野生动物保护重大事项，加强线索移交、勘验鉴定、督查督办等方面协同合作，加大对违法猎捕、交易、利用、运输、携带、寄递野生动物及其制品，以及破坏野生动物栖息地等行为的查处力度。
地方行动与政策成效分开记录
-/
def check_60f84f94d5f0_29 : Rule :=
  ⟨"市、区人民政府", ["建立"], "由野生动物保护主管部门和市场监管、公安、交通、规划资源、生态环境、邮政、城管执法等部门组成的野生动物联合执法工作协调机制，定期沟通、研究野生动物保护重大事项，加强线索移交、勘验鉴定、督查督办等方面协同合作，加大对违法猎捕、交易、利用、运输、携带、寄递野生动物及其制品，以及破坏野生动物栖息地等行为的查处力度"⟩
theorem rule_60f84f94d5f0_29 (e : Evidence) (f : String → Fact) :
    ((review check_60f84f94d5f0_29 e).1 = .recorded ↔
      check_60f84f94d5f0_29.verbs ≠ [] ∧ e.scope check_60f84f94d5f0_29.context = .yes ∧
      e.sameSubject check_60f84f94d5f0_29.subject = .yes ∧
      ∀ v ∈ check_60f84f94d5f0_29.verbs, e.measure v check_60f84f94d5f0_29.subject = .yes) ∧
    review check_60f84f94d5f0_29 {e with outcome := f} = ((review check_60f84f94d5f0_29 e).1, f check_60f84f94d5f0_29.subject) :=
  ⟨recorded_iff check_60f84f94d5f0_29 e, outcome_independent check_60f84f94d5f0_29 e f⟩
example : tests check_60f84f94d5f0_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十条（节选）　本市建立健全标准引领、专业保障、基层联动、社会协同、公众参与的预防未成年人犯罪工作支持体系，提高预防未成年人犯罪工作的专业化、社会化、智能化水平。
地方行动与政策成效分开记录
-/
def check_861079669184_10 : Rule :=
  ⟨"本市", ["建立健全"], "标准引领、专业保障、基层联动、社会协同、公众参与的预防未成年人犯罪工作支持体系，提高预防未成年人犯罪工作的专业化、社会化、智能化水平"⟩
theorem rule_861079669184_10 (e : Evidence) (f : String → Fact) :
    ((review check_861079669184_10 e).1 = .recorded ↔
      check_861079669184_10.verbs ≠ [] ∧ e.scope check_861079669184_10.context = .yes ∧
      e.sameSubject check_861079669184_10.subject = .yes ∧
      ∀ v ∈ check_861079669184_10.verbs, e.measure v check_861079669184_10.subject = .yes) ∧
    review check_861079669184_10 {e with outcome := f} = ((review check_861079669184_10 e).1, f check_861079669184_10.subject) :=
  ⟨recorded_iff check_861079669184_10 e, outcome_independent check_861079669184_10 e f⟩
example : tests check_861079669184_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四十六条（节选）　本市鼓励高等学校采取措施支持学生赴境外学习、实习，扩大招收来华留学生规模，提高留学生教育质量。
地方行动与政策成效分开记录
-/
def check_5afeaa5b644d_46 : Rule :=
  ⟨"本市", ["鼓励"], "高等学校采取措施支持学生赴境外学习、实习，扩大招收来华留学生规模，提高留学生教育质量"⟩
theorem rule_5afeaa5b644d_46 (e : Evidence) (f : String → Fact) :
    ((review check_5afeaa5b644d_46 e).1 = .recorded ↔
      check_5afeaa5b644d_46.verbs ≠ [] ∧ e.scope check_5afeaa5b644d_46.context = .yes ∧
      e.sameSubject check_5afeaa5b644d_46.subject = .yes ∧
      ∀ v ∈ check_5afeaa5b644d_46.verbs, e.measure v check_5afeaa5b644d_46.subject = .yes) ∧
    review check_5afeaa5b644d_46 {e with outcome := f} = ((review check_5afeaa5b644d_46 e).1, f check_5afeaa5b644d_46.subject) :=
  ⟨recorded_iff check_5afeaa5b644d_46 e, outcome_independent check_5afeaa5b644d_46 e f⟩
example : tests check_5afeaa5b644d_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第六条（节选）　本市促进临港新片区和长三角其他地区的协同发展，逐步放大临港新片区辐射带动效应。
地方行动与政策成效分开记录
-/
def check_cfdad18b2283_6 : Rule :=
  ⟨"本市", ["促进"], "临港新片区和长三角其他地区的协同发展，逐步放大临港新片区辐射带动效应"⟩
theorem rule_cfdad18b2283_6 (e : Evidence) (f : String → Fact) :
    ((review check_cfdad18b2283_6 e).1 = .recorded ↔
      check_cfdad18b2283_6.verbs ≠ [] ∧ e.scope check_cfdad18b2283_6.context = .yes ∧
      e.sameSubject check_cfdad18b2283_6.subject = .yes ∧
      ∀ v ∈ check_cfdad18b2283_6.verbs, e.measure v check_cfdad18b2283_6.subject = .yes) ∧
    review check_cfdad18b2283_6 {e with outcome := f} = ((review check_cfdad18b2283_6 e).1, f check_cfdad18b2283_6.subject) :=
  ⟨recorded_iff check_cfdad18b2283_6 e, outcome_independent check_cfdad18b2283_6 e f⟩
example : tests check_cfdad18b2283_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
