import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六条（节选）　积极推进省会经济圈一体化发展，融入和服务黄河流域生态保护和高质量发展战略，发挥黄河流域中心城市作用，加强与相关城市的协同驱动，推动市场规则衔接和政务服务体系协作，提升整体营商环境水平。
地方行动与政策成效分开记录
-/
def check_3f81740941e3_6 : Rule :=
  ⟨"积极", ["推进"], "省会经济圈一体化发展，融入和服务黄河流域生态保护和高质量发展战略，发挥黄河流域中心城市作用，加强与相关城市的协同驱动，推动市场规则衔接和政务服务体系协作，提升整体营商环境水平"⟩
theorem rule_3f81740941e3_6 (e : Evidence) (f : String → Fact) :
    ((review check_3f81740941e3_6 e).1 = .recorded ↔
      check_3f81740941e3_6.verbs ≠ [] ∧ e.scope check_3f81740941e3_6.context = .yes ∧
      e.sameSubject check_3f81740941e3_6.subject = .yes ∧
      ∀ v ∈ check_3f81740941e3_6.verbs, e.measure v check_3f81740941e3_6.subject = .yes) ∧
    review check_3f81740941e3_6 {e with outcome := f} = ((review check_3f81740941e3_6 e).1, f check_3f81740941e3_6.subject) :=
  ⟨recorded_iff check_3f81740941e3_6 e, outcome_independent check_3f81740941e3_6 e f⟩
example : tests check_3f81740941e3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十九条（节选）　深化科技体制改革，优化创新创业环境，激发创新创业活力。
地方行动与政策成效分开记录
-/
def check_3f81740941e3_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "科技体制改革，优化创新创业环境，激发创新创业活力"⟩
theorem rule_3f81740941e3_19 (e : Evidence) (f : String → Fact) :
    ((review check_3f81740941e3_19 e).1 = .recorded ↔
      check_3f81740941e3_19.verbs ≠ [] ∧ e.scope check_3f81740941e3_19.context = .yes ∧
      e.sameSubject check_3f81740941e3_19.subject = .yes ∧
      ∀ v ∈ check_3f81740941e3_19.verbs, e.measure v check_3f81740941e3_19.subject = .yes) ∧
    review check_3f81740941e3_19 {e with outcome := f} = ((review check_3f81740941e3_19 e).1, f check_3f81740941e3_19.subject) :=
  ⟨recorded_iff check_3f81740941e3_19 e, outcome_independent check_3f81740941e3_19 e f⟩
example : tests check_3f81740941e3_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十条（节选）　推动分阶段整合规划、土地、房产、交通、绿化、人防等测绘测量事项，全面推行分阶段施工许可，优化工程建设项目竣工联合验收实施方式。
地方行动与政策成效分开记录
-/
def check_3f81740941e3_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "分阶段整合规划、土地、房产、交通、绿化、人防等测绘测量事项，全面推行分阶段施工许可，优化工程建设项目竣工联合验收实施方式"⟩
theorem rule_3f81740941e3_30 (e : Evidence) (f : String → Fact) :
    ((review check_3f81740941e3_30 e).1 = .recorded ↔
      check_3f81740941e3_30.verbs ≠ [] ∧ e.scope check_3f81740941e3_30.context = .yes ∧
      e.sameSubject check_3f81740941e3_30.subject = .yes ∧
      ∀ v ∈ check_3f81740941e3_30.verbs, e.measure v check_3f81740941e3_30.subject = .yes) ∧
    review check_3f81740941e3_30 {e with outcome := f} = ((review check_3f81740941e3_30 e).1, f check_3f81740941e3_30.subject) :=
  ⟨recorded_iff check_3f81740941e3_30 e, outcome_independent check_3f81740941e3_30 e f⟩
example : tests check_3f81740941e3_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十六条（节选）　实行涉企政策集成服务模式，统筹政策制定、集成公开、落实兑现、监督保障和效能评估工作。
地方行动与政策成效分开记录
-/
def check_3f81740941e3_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "涉企政策集成服务模式，统筹政策制定、集成公开、落实兑现、监督保障和效能评估工作"⟩
theorem rule_3f81740941e3_36 (e : Evidence) (f : String → Fact) :
    ((review check_3f81740941e3_36 e).1 = .recorded ↔
      check_3f81740941e3_36.verbs ≠ [] ∧ e.scope check_3f81740941e3_36.context = .yes ∧
      e.sameSubject check_3f81740941e3_36.subject = .yes ∧
      ∀ v ∈ check_3f81740941e3_36.verbs, e.measure v check_3f81740941e3_36.subject = .yes) ∧
    review check_3f81740941e3_36 {e with outcome := f} = ((review check_3f81740941e3_36 e).1, f check_3f81740941e3_36.subject) :=
  ⟨recorded_iff check_3f81740941e3_36 e, outcome_independent check_3f81740941e3_36 e f⟩
example : tests check_3f81740941e3_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四十七条（节选）　推进知识产权全链条高水平保护，探索加强新技术、新产业、新业态、新模式的知识产权保护，完善知识产权快速协同保护体系。
地方行动与政策成效分开记录
-/
def check_3f81740941e3_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "知识产权全链条高水平保护，探索加强新技术、新产业、新业态、新模式的知识产权保护，完善知识产权快速协同保护体系"⟩
theorem rule_3f81740941e3_47 (e : Evidence) (f : String → Fact) :
    ((review check_3f81740941e3_47 e).1 = .recorded ↔
      check_3f81740941e3_47.verbs ≠ [] ∧ e.scope check_3f81740941e3_47.context = .yes ∧
      e.sameSubject check_3f81740941e3_47.subject = .yes ∧
      ∀ v ∈ check_3f81740941e3_47.verbs, e.measure v check_3f81740941e3_47.subject = .yes) ∧
    review check_3f81740941e3_47 {e with outcome := f} = ((review check_3f81740941e3_47 e).1, f check_3f81740941e3_47.subject) :=
  ⟨recorded_iff check_3f81740941e3_47 e, outcome_independent check_3f81740941e3_47 e f⟩
example : tests check_3f81740941e3_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第十六条（节选）　本市实行网格化环境监管制度，建立市、区县、镇（街道）管理网络，科学划分网格单元，明确网格管理对象、管理标准和责任人，实施大气污染防治常态化、精细化、制度化管理。
地方行动与政策成效分开记录
-/
def check_c779bbecc27a_16 : Rule :=
  ⟨"本市", ["实行"], "网格化环境监管制度，建立市、区县、镇（街道）管理网络，科学划分网格单元，明确网格管理对象、管理标准和责任人，实施大气污染防治常态化、精细化、制度化管理"⟩
theorem rule_c779bbecc27a_16 (e : Evidence) (f : String → Fact) :
    ((review check_c779bbecc27a_16 e).1 = .recorded ↔
      check_c779bbecc27a_16.verbs ≠ [] ∧ e.scope check_c779bbecc27a_16.context = .yes ∧
      e.sameSubject check_c779bbecc27a_16.subject = .yes ∧
      ∀ v ∈ check_c779bbecc27a_16.verbs, e.measure v check_c779bbecc27a_16.subject = .yes) ∧
    review check_c779bbecc27a_16 {e with outcome := f} = ((review check_c779bbecc27a_16 e).1, f check_c779bbecc27a_16.subject) :=
  ⟨recorded_iff check_c779bbecc27a_16 e, outcome_independent check_c779bbecc27a_16 e f⟩
example : tests check_c779bbecc27a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十六条（节选）　企业依法设立劳动争议调解委员会，主任由工会代表担任，主持本单位劳动争议调解委员会的日常工作。
地方行动与政策成效分开记录
-/
def check_8565113714bb_26 : Rule :=
  ⟨"企业依法", ["设立"], "劳动争议调解委员会，主任由工会代表担任，主持本单位劳动争议调解委员会的日常工作"⟩
theorem rule_8565113714bb_26 (e : Evidence) (f : String → Fact) :
    ((review check_8565113714bb_26 e).1 = .recorded ↔
      check_8565113714bb_26.verbs ≠ [] ∧ e.scope check_8565113714bb_26.context = .yes ∧
      e.sameSubject check_8565113714bb_26.subject = .yes ∧
      ∀ v ∈ check_8565113714bb_26.verbs, e.measure v check_8565113714bb_26.subject = .yes) ∧
    review check_8565113714bb_26 {e with outcome := f} = ((review check_8565113714bb_26 e).1, f check_8565113714bb_26.subject) :=
  ⟨recorded_iff check_8565113714bb_26 e, outcome_independent check_8565113714bb_26 e f⟩
example : tests check_8565113714bb_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第五条（节选）　本市全面实行河湖长制，落实河湖管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复，维护河湖生态健康和公共安全，提升河湖综合功能。
地方行动与政策成效分开记录
-/
def check_6699a2a37f4b_5 : Rule :=
  ⟨"本市全面", ["实行"], "河湖长制，落实河湖管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复，维护河湖生态健康和公共安全，提升河湖综合功能"⟩
theorem rule_6699a2a37f4b_5 (e : Evidence) (f : String → Fact) :
    ((review check_6699a2a37f4b_5 e).1 = .recorded ↔
      check_6699a2a37f4b_5.verbs ≠ [] ∧ e.scope check_6699a2a37f4b_5.context = .yes ∧
      e.sameSubject check_6699a2a37f4b_5.subject = .yes ∧
      ∀ v ∈ check_6699a2a37f4b_5.verbs, e.measure v check_6699a2a37f4b_5.subject = .yes) ∧
    review check_6699a2a37f4b_5 {e with outcome := f} = ((review check_6699a2a37f4b_5 e).1, f check_6699a2a37f4b_5.subject) :=
  ⟨recorded_iff check_6699a2a37f4b_5 e, outcome_independent check_6699a2a37f4b_5 e f⟩
example : tests check_6699a2a37f4b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第二十五条（节选）　建立生活垃圾分类投放督导员制度，引导、督促居民按照要求分类投放生活垃圾。
地方行动与政策成效分开记录
-/
def check_5792722dfe78_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "生活垃圾分类投放督导员制度，引导、督促居民按照要求分类投放生活垃圾"⟩
theorem rule_5792722dfe78_25 (e : Evidence) (f : String → Fact) :
    ((review check_5792722dfe78_25 e).1 = .recorded ↔
      check_5792722dfe78_25.verbs ≠ [] ∧ e.scope check_5792722dfe78_25.context = .yes ∧
      e.sameSubject check_5792722dfe78_25.subject = .yes ∧
      ∀ v ∈ check_5792722dfe78_25.verbs, e.measure v check_5792722dfe78_25.subject = .yes) ∧
    review check_5792722dfe78_25 {e with outcome := f} = ((review check_5792722dfe78_25 e).1, f check_5792722dfe78_25.subject) :=
  ⟨recorded_iff check_5792722dfe78_25 e, outcome_independent check_5792722dfe78_25 e f⟩
example : tests check_5792722dfe78_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三十八条（节选）　建立生活垃圾跨区域统筹处置和环境补偿机制，促进生活垃圾处理设施跨行政区域共建共享。
地方行动与政策成效分开记录
-/
def check_5792722dfe78_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "生活垃圾跨区域统筹处置和环境补偿机制，促进生活垃圾处理设施跨行政区域共建共享"⟩
theorem rule_5792722dfe78_38 (e : Evidence) (f : String → Fact) :
    ((review check_5792722dfe78_38 e).1 = .recorded ↔
      check_5792722dfe78_38.verbs ≠ [] ∧ e.scope check_5792722dfe78_38.context = .yes ∧
      e.sameSubject check_5792722dfe78_38.subject = .yes ∧
      ∀ v ∈ check_5792722dfe78_38.verbs, e.measure v check_5792722dfe78_38.subject = .yes) ∧
    review check_5792722dfe78_38 {e with outcome := f} = ((review check_5792722dfe78_38 e).1, f check_5792722dfe78_38.subject) :=
  ⟨recorded_iff check_5792722dfe78_38 e, outcome_independent check_5792722dfe78_38 e f⟩
example : tests check_5792722dfe78_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四条（节选）　本市全面实行林长制，落实生态资源保护发展地方主体责任，实行长效工作机制，统筹推进资源保护、生态修复、产业发展、灾害防控等工作，提升生态系统综合功能。
地方行动与政策成效分开记录
-/
def check_d875caf8823f_4 : Rule :=
  ⟨"本市全面", ["实行"], "林长制，落实生态资源保护发展地方主体责任，实行长效工作机制，统筹推进资源保护、生态修复、产业发展、灾害防控等工作，提升生态系统综合功能"⟩
theorem rule_d875caf8823f_4 (e : Evidence) (f : String → Fact) :
    ((review check_d875caf8823f_4 e).1 = .recorded ↔
      check_d875caf8823f_4.verbs ≠ [] ∧ e.scope check_d875caf8823f_4.context = .yes ∧
      e.sameSubject check_d875caf8823f_4.subject = .yes ∧
      ∀ v ∈ check_d875caf8823f_4.verbs, e.measure v check_d875caf8823f_4.subject = .yes) ∧
    review check_d875caf8823f_4 {e with outcome := f} = ((review check_d875caf8823f_4 e).1, f check_d875caf8823f_4.subject) :=
  ⟨recorded_iff check_d875caf8823f_4 e, outcome_independent check_d875caf8823f_4 e f⟩
example : tests check_d875caf8823f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十条（节选）　推进建筑信息模型技术深度应用，有效整合市场需求、科技创新、产品开发、设计服务、材料供应、生产能力和安装计划等大数据。
地方行动与政策成效分开记录
-/
def check_f3f9f3acdb3d_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "建筑信息模型技术深度应用，有效整合市场需求、科技创新、产品开发、设计服务、材料供应、生产能力和安装计划等大数据"⟩
theorem rule_f3f9f3acdb3d_10 (e : Evidence) (f : String → Fact) :
    ((review check_f3f9f3acdb3d_10 e).1 = .recorded ↔
      check_f3f9f3acdb3d_10.verbs ≠ [] ∧ e.scope check_f3f9f3acdb3d_10.context = .yes ∧
      e.sameSubject check_f3f9f3acdb3d_10.subject = .yes ∧
      ∀ v ∈ check_f3f9f3acdb3d_10.verbs, e.measure v check_f3f9f3acdb3d_10.subject = .yes) ∧
    review check_f3f9f3acdb3d_10 {e with outcome := f} = ((review check_f3f9f3acdb3d_10 e).1, f check_f3f9f3acdb3d_10.subject) :=
  ⟨recorded_iff check_f3f9f3acdb3d_10 e, outcome_independent check_f3f9f3acdb3d_10 e f⟩
example : tests check_f3f9f3acdb3d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十一条（节选）　加快钢结构产业系统化标准体系建设，推进建筑与结构技术、节能与新能源利用技术、厨卫技术、管线技术、环境与保障技术、智能化技术及施工建筑技术等技术体系的关联兼容。
地方行动与政策成效分开记录
-/
def check_f3f9f3acdb3d_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "钢结构产业系统化标准体系建设，推进建筑与结构技术、节能与新能源利用技术、厨卫技术、管线技术、环境与保障技术、智能化技术及施工建筑技术等技术体系的关联兼容"⟩
theorem rule_f3f9f3acdb3d_11 (e : Evidence) (f : String → Fact) :
    ((review check_f3f9f3acdb3d_11 e).1 = .recorded ↔
      check_f3f9f3acdb3d_11.verbs ≠ [] ∧ e.scope check_f3f9f3acdb3d_11.context = .yes ∧
      e.sameSubject check_f3f9f3acdb3d_11.subject = .yes ∧
      ∀ v ∈ check_f3f9f3acdb3d_11.verbs, e.measure v check_f3f9f3acdb3d_11.subject = .yes) ∧
    review check_f3f9f3acdb3d_11 {e with outcome := f} = ((review check_f3f9f3acdb3d_11 e).1, f check_f3f9f3acdb3d_11.subject) :=
  ⟨recorded_iff check_f3f9f3acdb3d_11 e, outcome_independent check_f3f9f3acdb3d_11 e f⟩
example : tests check_f3f9f3acdb3d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
