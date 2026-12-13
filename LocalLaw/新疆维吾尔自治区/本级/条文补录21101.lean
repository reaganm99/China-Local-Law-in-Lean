import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十一条（节选）　各片区所在州、市（地）人民政府（行政公署）承担片区建设与发展的主体责任，将片区的发展纳入国民经济和社会发展规划，制定片区发展规划和政策措施，保障片区发展所需的资金、用地、人才等，支持片区改革创新，推进各类园区、开放平台协同发展。
地方治理明确措施的记录
-/
def check_c8ed213a6287_11 : Rule :=
  ⟨"各片区所在州、市（地）人民政府（行政公署）承担片区建设与发展的主体责任，将片区的发展纳入国民经济和社会发展规划，", ["制定"], "片区发展规划和政策措施"⟩
theorem rule_c8ed213a6287_11 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_11 e).1 = .recorded ↔
      check_c8ed213a6287_11.verbs ≠ [] ∧ e.scope check_c8ed213a6287_11.context = .yes ∧
      e.sameSubject check_c8ed213a6287_11.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_11.verbs, e.measure v check_c8ed213a6287_11.subject = .yes) ∧
    review check_c8ed213a6287_11 {e with outcome := f} = ((review check_c8ed213a6287_11 e).1, f check_c8ed213a6287_11.subject) :=
  ⟨recorded_iff check_c8ed213a6287_11 e, outcome_independent check_c8ed213a6287_11 e f⟩
example : tests check_c8ed213a6287_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十五条（节选）　开发区管委会按照国家、自治区批准的规划和目标，组织实施开发建设工作。
地方治理明确措施的记录
-/
def check_71aceb39468a_15 : Rule :=
  ⟨"开发区管委会按照国家、自治区批准的规划和目标，", ["组织实施"], "开发建设工作"⟩
theorem rule_71aceb39468a_15 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_15 e).1 = .recorded ↔
      check_71aceb39468a_15.verbs ≠ [] ∧ e.scope check_71aceb39468a_15.context = .yes ∧
      e.sameSubject check_71aceb39468a_15.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_15.verbs, e.measure v check_71aceb39468a_15.subject = .yes) ∧
    review check_71aceb39468a_15 {e with outcome := f} = ((review check_71aceb39468a_15 e).1, f check_71aceb39468a_15.subject) :=
  ⟨recorded_iff check_71aceb39468a_15 e, outcome_independent check_71aceb39468a_15 e f⟩
example : tests check_71aceb39468a_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十六条（节选）　开发区通过国家科技型中小企业创新基金，建立科技企业孵化器，支持科技型中小企业发展。
地方治理明确措施的记录
-/
def check_71aceb39468a_36 : Rule :=
  ⟨"开发区通过国家科技型中小企业创新基金，", ["建立"], "科技企业孵化器"⟩
theorem rule_71aceb39468a_36 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_36 e).1 = .recorded ↔
      check_71aceb39468a_36.verbs ≠ [] ∧ e.scope check_71aceb39468a_36.context = .yes ∧
      e.sameSubject check_71aceb39468a_36.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_36.verbs, e.measure v check_71aceb39468a_36.subject = .yes) ∧
    review check_71aceb39468a_36 {e with outcome := f} = ((review check_71aceb39468a_36 e).1, f check_71aceb39468a_36.subject) :=
  ⟨recorded_iff check_71aceb39468a_36 e, outcome_independent check_71aceb39468a_36 e f⟩
example : tests check_71aceb39468a_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十五条（节选）　生产、销售企业应贯彻“质量第一”的方针，加强质量管理，严格产品质量检查制度，保证生产、销售产品的质量。
方针原则的适用记录
-/
def check_8cdc854803cc_15 : Rule :=
  ⟨"生产、销售企业应", ["贯彻"], "“质量第一”的方针"⟩
theorem rule_8cdc854803cc_15 (e : Evidence) (f : String → Fact) :
    ((review check_8cdc854803cc_15 e).1 = .recorded ↔
      check_8cdc854803cc_15.verbs ≠ [] ∧ e.scope check_8cdc854803cc_15.context = .yes ∧
      e.sameSubject check_8cdc854803cc_15.subject = .yes ∧
      ∀ v ∈ check_8cdc854803cc_15.verbs, e.measure v check_8cdc854803cc_15.subject = .yes) ∧
    review check_8cdc854803cc_15 {e with outcome := f} = ((review check_8cdc854803cc_15 e).1, f check_8cdc854803cc_15.subject) :=
  ⟨recorded_iff check_8cdc854803cc_15 e, outcome_independent check_8cdc854803cc_15 e f⟩
example : tests check_8cdc854803cc_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三条（节选）　自治区人民代表大会行使职权，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确贯彻新时代党的治疆方略，坚持党的领导、人民当家作主、依法治国有机统一。
方针原则的适用记录
-/
def check_f8fbae7d799a_3 : Rule :=
  ⟨"自治区人民代表大会行使职权，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确贯彻新时代党的治疆方略，", ["坚持"], "党的领导、人民当家作主、依法治国有机统一"⟩
theorem rule_f8fbae7d799a_3 (e : Evidence) (f : String → Fact) :
    ((review check_f8fbae7d799a_3 e).1 = .recorded ↔
      check_f8fbae7d799a_3.verbs ≠ [] ∧ e.scope check_f8fbae7d799a_3.context = .yes ∧
      e.sameSubject check_f8fbae7d799a_3.subject = .yes ∧
      ∀ v ∈ check_f8fbae7d799a_3.verbs, e.measure v check_f8fbae7d799a_3.subject = .yes) ∧
    review check_f8fbae7d799a_3 {e with outcome := f} = ((review check_f8fbae7d799a_3 e).1, f check_f8fbae7d799a_3.subject) :=
  ⟨recorded_iff check_f8fbae7d799a_3 e, outcome_independent check_f8fbae7d799a_3 e f⟩
example : tests check_f8fbae7d799a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十二条（节选）　自治区人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
地方治理明确措施的记录
-/
def check_f8fbae7d799a_22 : Rule :=
  ⟨"自治区人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化"⟩
theorem rule_f8fbae7d799a_22 (e : Evidence) (f : String → Fact) :
    ((review check_f8fbae7d799a_22 e).1 = .recorded ↔
      check_f8fbae7d799a_22.verbs ≠ [] ∧ e.scope check_f8fbae7d799a_22.context = .yes ∧
      e.sameSubject check_f8fbae7d799a_22.subject = .yes ∧
      ∀ v ∈ check_f8fbae7d799a_22.verbs, e.measure v check_f8fbae7d799a_22.subject = .yes) ∧
    review check_f8fbae7d799a_22 {e with outcome := f} = ((review check_f8fbae7d799a_22 e).1, f check_f8fbae7d799a_22.subject) :=
  ⟨recorded_iff check_f8fbae7d799a_22 e, outcome_independent check_f8fbae7d799a_22 e f⟩
example : tests check_f8fbae7d799a_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第四十条（节选）　保密协会等行业组织接受保密行政管理部门的业务指导和监督管理，依照法律、行政法规及其章程的规定开展相关工作，推动行业自律，促进行业健康发展。
地方治理明确措施的记录
-/
def check_9e7a6b658a8c_40 : Rule :=
  ⟨"保密协会等行业组织接受保密行政管理部门的业务指导和监督管理，依照法律、行政法规及其章程的规定开展相关工作，", ["推动"], "行业自律"⟩
theorem rule_9e7a6b658a8c_40 (e : Evidence) (f : String → Fact) :
    ((review check_9e7a6b658a8c_40 e).1 = .recorded ↔
      check_9e7a6b658a8c_40.verbs ≠ [] ∧ e.scope check_9e7a6b658a8c_40.context = .yes ∧
      e.sameSubject check_9e7a6b658a8c_40.subject = .yes ∧
      ∀ v ∈ check_9e7a6b658a8c_40.verbs, e.measure v check_9e7a6b658a8c_40.subject = .yes) ∧
    review check_9e7a6b658a8c_40 {e with outcome := f} = ((review check_9e7a6b658a8c_40 e).1, f check_9e7a6b658a8c_40.subject) :=
  ⟨recorded_iff check_9e7a6b658a8c_40 e, outcome_independent check_9e7a6b658a8c_40 e f⟩
example : tests check_9e7a6b658a8c_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十条（节选）　自治区公共图书馆承担全区的文献信息保障、地方文献信息收藏、古籍保护利用，开展相关学术研究、业务指导和培训、行业协作协调、对外交流与合作、科技运用与信息化推广等业务，推动全民阅读。
地方治理明确措施的记录
-/
def check_31c23086a215_10 : Rule :=
  ⟨"自治区公共图书馆承担全区的文献信息保障、地方文献信息收藏、古籍保护利用，", ["开展"], "相关学术研究、业务指导和培训、行业协作协调、对外交流与合作、科技运用与信息化推广等业务"⟩
theorem rule_31c23086a215_10 (e : Evidence) (f : String → Fact) :
    ((review check_31c23086a215_10 e).1 = .recorded ↔
      check_31c23086a215_10.verbs ≠ [] ∧ e.scope check_31c23086a215_10.context = .yes ∧
      e.sameSubject check_31c23086a215_10.subject = .yes ∧
      ∀ v ∈ check_31c23086a215_10.verbs, e.measure v check_31c23086a215_10.subject = .yes) ∧
    review check_31c23086a215_10 {e with outcome := f} = ((review check_31c23086a215_10 e).1, f check_31c23086a215_10.subject) :=
  ⟨recorded_iff check_31c23086a215_10 e, outcome_independent check_31c23086a215_10 e f⟩
example : tests check_31c23086a215_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十一条（节选）　州（市、地）公共图书馆负责本行政区域内公共图书馆业务的指导和协调，组织实施统一的业务规范和服务规范，推进信息化管理系统和图书馆数字化、网络化、智能化建设，组织专业化培训。
地方治理明确措施的记录
-/
def check_31c23086a215_11 : Rule :=
  ⟨"州（市、地）公共图书馆负责本行政区域内公共图书馆业务的指导和协调，", ["组织实施"], "统一的业务规范和服务规范"⟩
theorem rule_31c23086a215_11 (e : Evidence) (f : String → Fact) :
    ((review check_31c23086a215_11 e).1 = .recorded ↔
      check_31c23086a215_11.verbs ≠ [] ∧ e.scope check_31c23086a215_11.context = .yes ∧
      e.sameSubject check_31c23086a215_11.subject = .yes ∧
      ∀ v ∈ check_31c23086a215_11.verbs, e.measure v check_31c23086a215_11.subject = .yes) ∧
    review check_31c23086a215_11 {e with outcome := f} = ((review check_31c23086a215_11 e).1, f check_31c23086a215_11.subject) :=
  ⟨recorded_iff check_31c23086a215_11 e, outcome_independent check_31c23086a215_11 e f⟩
example : tests check_31c23086a215_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三条（节选）　县级以下人民代表大会代表的直接选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事，保障人民民主权利，贯彻落实新时代党的治疆方略，加强基层政权，促进社会稳定和长治久安。
方针原则的适用记录
-/
def check_2661f2031802_3 : Rule :=
  ⟨"县级以下人民代表大会代表的直接选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_2661f2031802_3 (e : Evidence) (f : String → Fact) :
    ((review check_2661f2031802_3 e).1 = .recorded ↔
      check_2661f2031802_3.verbs ≠ [] ∧ e.scope check_2661f2031802_3.context = .yes ∧
      e.sameSubject check_2661f2031802_3.subject = .yes ∧
      ∀ v ∈ check_2661f2031802_3.verbs, e.measure v check_2661f2031802_3.subject = .yes) ∧
    review check_2661f2031802_3 {e with outcome := f} = ((review check_2661f2031802_3 e).1, f check_2661f2031802_3.subject) :=
  ⟨recorded_iff check_2661f2031802_3 e, outcome_independent check_2661f2031802_3 e f⟩
example : tests check_2661f2031802_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六条（节选）　自治区，州、市（地）人民政府（行政公署）司法行政部门会同办案机关以及相关行政管理部门建立司法鉴定工作协调机制，开展信息交流和情况通报，推动信息共享和数据互联互通，规范和保障司法鉴定活动。
地方治理明确措施的记录
-/
def check_4a59f2d6ac94_6 : Rule :=
  ⟨"自治区，州、市（地）人民政府（行政公署）司法行政部门会同办案机关以及相关行政管理部门", ["建立"], "司法鉴定工作协调机制"⟩
theorem rule_4a59f2d6ac94_6 (e : Evidence) (f : String → Fact) :
    ((review check_4a59f2d6ac94_6 e).1 = .recorded ↔
      check_4a59f2d6ac94_6.verbs ≠ [] ∧ e.scope check_4a59f2d6ac94_6.context = .yes ∧
      e.sameSubject check_4a59f2d6ac94_6.subject = .yes ∧
      ∀ v ∈ check_4a59f2d6ac94_6.verbs, e.measure v check_4a59f2d6ac94_6.subject = .yes) ∧
    review check_4a59f2d6ac94_6 {e with outcome := f} = ((review check_4a59f2d6ac94_6 e).1, f check_4a59f2d6ac94_6.subject) :=
  ⟨recorded_iff check_4a59f2d6ac94_6 e, outcome_independent check_4a59f2d6ac94_6 e f⟩
example : tests check_4a59f2d6ac94_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十一条（节选）　各级人民政府及工商行政管理部门，对建设发展商品交易市场，维护市场秩序，检举揭发或协助查处违法行为成绩突出的单位和个人给予表彰和奖励。
地方治理明确措施的记录
-/
def check_d1a373923578_41 : Rule :=
  ⟨"各级人民政府及工商行政管理部门，对建设发展商品交易市场，", ["维护"], "市场秩序"⟩
theorem rule_d1a373923578_41 (e : Evidence) (f : String → Fact) :
    ((review check_d1a373923578_41 e).1 = .recorded ↔
      check_d1a373923578_41.verbs ≠ [] ∧ e.scope check_d1a373923578_41.context = .yes ∧
      e.sameSubject check_d1a373923578_41.subject = .yes ∧
      ∀ v ∈ check_d1a373923578_41.verbs, e.measure v check_d1a373923578_41.subject = .yes) ∧
    review check_d1a373923578_41 {e with outcome := f} = ((review check_d1a373923578_41 e).1, f check_d1a373923578_41.subject) :=
  ⟨recorded_iff check_d1a373923578_41 e, outcome_independent check_d1a373923578_41 e f⟩
example : tests check_d1a373923578_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十七条（节选）　自治区人民政府自然资源主管部门依照生态环境损害赔偿制度，健全地质环境损害赔偿工作机制，依法做好生态环境损害调查、鉴定评估和修复方案编制、修复效果评估等工作。
地方治理明确措施的记录
-/
def check_5338eb723ebe_27 : Rule :=
  ⟨"自治区人民政府自然资源主管部门依照生态环境损害赔偿制度，", ["健全"], "地质环境损害赔偿工作机制"⟩
theorem rule_5338eb723ebe_27 (e : Evidence) (f : String → Fact) :
    ((review check_5338eb723ebe_27 e).1 = .recorded ↔
      check_5338eb723ebe_27.verbs ≠ [] ∧ e.scope check_5338eb723ebe_27.context = .yes ∧
      e.sameSubject check_5338eb723ebe_27.subject = .yes ∧
      ∀ v ∈ check_5338eb723ebe_27.verbs, e.measure v check_5338eb723ebe_27.subject = .yes) ∧
    review check_5338eb723ebe_27 {e with outcome := f} = ((review check_5338eb723ebe_27 e).1, f check_5338eb723ebe_27.subject) :=
  ⟨recorded_iff check_5338eb723ebe_27 e, outcome_independent check_5338eb723ebe_27 e f⟩
example : tests check_5338eb723ebe_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四条（节选）　自治区严格落实国家促进中小企业长期发展战略，严格落实帮助中小企业纾困解难的各项政策措施，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是其中的小型微型企业积极扶持、加强引导、完善服务、依法规范、保障权益。
地方治理明确措施的记录
-/
def check_161f631e2ab9_4 : Rule :=
  ⟨"自治区严格", ["落实"], "国家促进中小企业长期发展战略"⟩
theorem rule_161f631e2ab9_4 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_4 e).1 = .recorded ↔
      check_161f631e2ab9_4.verbs ≠ [] ∧ e.scope check_161f631e2ab9_4.context = .yes ∧
      e.sameSubject check_161f631e2ab9_4.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_4.verbs, e.measure v check_161f631e2ab9_4.subject = .yes) ∧
    review check_161f631e2ab9_4 {e with outcome := f} = ((review check_161f631e2ab9_4 e).1, f check_161f631e2ab9_4.subject) :=
  ⟨recorded_iff check_161f631e2ab9_4 e, outcome_independent check_161f631e2ab9_4 e f⟩
example : tests check_161f631e2ab9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十一条（节选）　县级以上人民政府及其有关部门综合运用政策激励、资金支持、政府购买服务、人才培养等措施，支持研究开发机构、高等院校、企业、社会力量依法创办科技服务机构。
鼓励和支持措施的记录
-/
def check_949a73e321a1_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门综合运用政策激励、资金支持、政府购买服务、人才培养等措施，", ["支持"], "研究开发机构、高等院校、企业、社会力量依法创办科技服务机构"⟩
theorem rule_949a73e321a1_11 (e : Evidence) (f : String → Fact) :
    ((review check_949a73e321a1_11 e).1 = .recorded ↔
      check_949a73e321a1_11.verbs ≠ [] ∧ e.scope check_949a73e321a1_11.context = .yes ∧
      e.sameSubject check_949a73e321a1_11.subject = .yes ∧
      ∀ v ∈ check_949a73e321a1_11.verbs, e.measure v check_949a73e321a1_11.subject = .yes) ∧
    review check_949a73e321a1_11 {e with outcome := f} = ((review check_949a73e321a1_11 e).1, f check_949a73e321a1_11.subject) :=
  ⟨recorded_iff check_949a73e321a1_11 e, outcome_independent check_949a73e321a1_11 e f⟩
example : tests check_949a73e321a1_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第四条（节选）　县级以上人民政府对本行政区域的农产品质量安全工作负责，统一领导、组织、协调本行政区域的农产品质量安全工作，将农产品质量安全工作纳入本级国民经济和社会发展规划，建立健全农产品质量安全监管体系、检验检测体系、技术推广服务体系，保障农产品质量安全，并由本级财政给予经费保障。
地方治理明确措施的记录
-/
def check_45f2a7fda67e_4 : Rule :=
  ⟨"县级以上人民政府对本行政区域的农产品质量安全工作负责，统一领导、组织、协调本行政区域的农产品质量安全工作，将农产品质量安全工作纳入本级国民经济和社会发展规划，", ["建立"], "健全农产品质量安全监管体系、检验检测体系、技术推广服务体系"⟩
theorem rule_45f2a7fda67e_4 (e : Evidence) (f : String → Fact) :
    ((review check_45f2a7fda67e_4 e).1 = .recorded ↔
      check_45f2a7fda67e_4.verbs ≠ [] ∧ e.scope check_45f2a7fda67e_4.context = .yes ∧
      e.sameSubject check_45f2a7fda67e_4.subject = .yes ∧
      ∀ v ∈ check_45f2a7fda67e_4.verbs, e.measure v check_45f2a7fda67e_4.subject = .yes) ∧
    review check_45f2a7fda67e_4 {e with outcome := f} = ((review check_45f2a7fda67e_4 e).1, f check_45f2a7fda67e_4.subject) :=
  ⟨recorded_iff check_45f2a7fda67e_4 e, outcome_independent check_45f2a7fda67e_4 e f⟩
example : tests check_45f2a7fda67e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十四条（节选）　农民专业合作社从事种植、养殖以及农产品初加工，执行农业生产电价标准。
地方治理明确措施的记录
-/
def check_1bb28c7ffae0_34 : Rule :=
  ⟨"农民专业合作社从事种植、养殖以及农产品初加工，", ["执行"], "农业生产电价标准"⟩
theorem rule_1bb28c7ffae0_34 (e : Evidence) (f : String → Fact) :
    ((review check_1bb28c7ffae0_34 e).1 = .recorded ↔
      check_1bb28c7ffae0_34.verbs ≠ [] ∧ e.scope check_1bb28c7ffae0_34.context = .yes ∧
      e.sameSubject check_1bb28c7ffae0_34.subject = .yes ∧
      ∀ v ∈ check_1bb28c7ffae0_34.verbs, e.measure v check_1bb28c7ffae0_34.subject = .yes) ∧
    review check_1bb28c7ffae0_34 {e with outcome := f} = ((review check_1bb28c7ffae0_34 e).1, f check_1bb28c7ffae0_34.subject) :=
  ⟨recorded_iff check_1bb28c7ffae0_34 e, outcome_independent check_1bb28c7ffae0_34 e f⟩
example : tests check_1bb28c7ffae0_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七条（节选）　常务委员会运用现代信息技术开展监督工作，推进人大监督数字化应用，推动数据互联和信息共享，提高监督效能。
地方治理明确措施的记录
-/
def check_6b08f83b555a_7 : Rule :=
  ⟨"常务委员会运用现代信息技术开展监督工作，", ["推进"], "人大监督数字化应用"⟩
theorem rule_6b08f83b555a_7 (e : Evidence) (f : String → Fact) :
    ((review check_6b08f83b555a_7 e).1 = .recorded ↔
      check_6b08f83b555a_7.verbs ≠ [] ∧ e.scope check_6b08f83b555a_7.context = .yes ∧
      e.sameSubject check_6b08f83b555a_7.subject = .yes ∧
      ∀ v ∈ check_6b08f83b555a_7.verbs, e.measure v check_6b08f83b555a_7.subject = .yes) ∧
    review check_6b08f83b555a_7 {e with outcome := f} = ((review check_6b08f83b555a_7 e).1, f check_6b08f83b555a_7.subject) :=
  ⟨recorded_iff check_6b08f83b555a_7 e, outcome_independent check_6b08f83b555a_7 e f⟩
example : tests check_6b08f83b555a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十二条（节选）　自治区坚持和完善民族区域自治制度，以铸牢中华民族共同体意识为主线，深入开展民族团结进步宣传教育和创建工作，促进各民族交往交流交融。
地方治理明确措施的记录
-/
def check_3eae60db6476_22 : Rule :=
  ⟨"自治区坚持和完善民族区域自治制度，以铸牢中华民族共同体意识为主线，深入开展民族团结进步宣传教育和创建工作，", ["促进"], "各民族交往交流交融"⟩
theorem rule_3eae60db6476_22 (e : Evidence) (f : String → Fact) :
    ((review check_3eae60db6476_22 e).1 = .recorded ↔
      check_3eae60db6476_22.verbs ≠ [] ∧ e.scope check_3eae60db6476_22.context = .yes ∧
      e.sameSubject check_3eae60db6476_22.subject = .yes ∧
      ∀ v ∈ check_3eae60db6476_22.verbs, e.measure v check_3eae60db6476_22.subject = .yes) ∧
    review check_3eae60db6476_22 {e with outcome := f} = ((review check_3eae60db6476_22 e).1, f check_3eae60db6476_22.subject) :=
  ⟨recorded_iff check_3eae60db6476_22 e, outcome_independent check_3eae60db6476_22 e f⟩
example : tests check_3eae60db6476_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三条（节选）　自治区严格落实十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持节约集约用地，实行土地用途管制制度，优化土地资源配置，促进社会经济可持续发展。
地方治理明确措施的记录
-/
def check_07312b78c923_3 : Rule :=
  ⟨"自治区严格", ["落实"], "十分珍惜、合理利用土地和切实保护耕地的基本国策"⟩
theorem rule_07312b78c923_3 (e : Evidence) (f : String → Fact) :
    ((review check_07312b78c923_3 e).1 = .recorded ↔
      check_07312b78c923_3.verbs ≠ [] ∧ e.scope check_07312b78c923_3.context = .yes ∧
      e.sameSubject check_07312b78c923_3.subject = .yes ∧
      ∀ v ∈ check_07312b78c923_3.verbs, e.measure v check_07312b78c923_3.subject = .yes) ∧
    review check_07312b78c923_3 {e with outcome := f} = ((review check_07312b78c923_3 e).1, f check_07312b78c923_3.subject) :=
  ⟨recorded_iff check_07312b78c923_3 e, outcome_independent check_07312b78c923_3 e f⟩
example : tests check_07312b78c923_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十条（节选）　各级工会设女职工委员会，女职工不足２５人的基层工会设女职工委员，依法维护女职工的合法权益，保护女职工的特殊利益。
地方治理明确措施的记录
-/
def check_f78c1d920c4d_10 : Rule :=
  ⟨"各级工会设女职工委员会，女职工不足２５人的基层工会设女职工委员，依法", ["维护"], "女职工的合法权益"⟩
theorem rule_f78c1d920c4d_10 (e : Evidence) (f : String → Fact) :
    ((review check_f78c1d920c4d_10 e).1 = .recorded ↔
      check_f78c1d920c4d_10.verbs ≠ [] ∧ e.scope check_f78c1d920c4d_10.context = .yes ∧
      e.sameSubject check_f78c1d920c4d_10.subject = .yes ∧
      ∀ v ∈ check_f78c1d920c4d_10.verbs, e.measure v check_f78c1d920c4d_10.subject = .yes) ∧
    review check_f78c1d920c4d_10 {e with outcome := f} = ((review check_f78c1d920c4d_10 e).1, f check_f78c1d920c4d_10.subject) :=
  ⟨recorded_iff check_f78c1d920c4d_10 e, outcome_independent check_f78c1d920c4d_10 e f⟩
example : tests check_f78c1d920c4d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第三条（节选）　家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，弘扬中华民族优秀传统文化、革命文化、社会主义先进文化，坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进未成年人健康成长。
地方治理明确措施的记录
-/
def check_fc88c3d63b66_3 : Rule :=
  ⟨"家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，", ["弘扬"], "中华民族优秀传统文化、革命文化、社会主义先进文化"⟩
theorem rule_fc88c3d63b66_3 (e : Evidence) (f : String → Fact) :
    ((review check_fc88c3d63b66_3 e).1 = .recorded ↔
      check_fc88c3d63b66_3.verbs ≠ [] ∧ e.scope check_fc88c3d63b66_3.context = .yes ∧
      e.sameSubject check_fc88c3d63b66_3.subject = .yes ∧
      ∀ v ∈ check_fc88c3d63b66_3.verbs, e.measure v check_fc88c3d63b66_3.subject = .yes) ∧
    review check_fc88c3d63b66_3 {e with outcome := f} = ((review check_fc88c3d63b66_3 e).1, f check_fc88c3d63b66_3.subject) :=
  ⟨recorded_iff check_fc88c3d63b66_3 e, outcome_independent check_fc88c3d63b66_3 e f⟩
example : tests check_fc88c3d63b66_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十二条（节选）　外商独资、外国政府赠款、国际金融组织贷款和外商有特殊要求的中外合资、合作工程项目，依法采取国际惯例招标发包，也可按本条例有关规定实行招标发包。
地方治理明确措施的记录
-/
def check_3ed6fe051900_12 : Rule :=
  ⟨"外商独资、外国政府赠款、国际金融组织贷款和外商有特殊要求的中外合资、合作工程项目，依法", ["采取"], "国际惯例招标发包"⟩
theorem rule_3ed6fe051900_12 (e : Evidence) (f : String → Fact) :
    ((review check_3ed6fe051900_12 e).1 = .recorded ↔
      check_3ed6fe051900_12.verbs ≠ [] ∧ e.scope check_3ed6fe051900_12.context = .yes ∧
      e.sameSubject check_3ed6fe051900_12.subject = .yes ∧
      ∀ v ∈ check_3ed6fe051900_12.verbs, e.measure v check_3ed6fe051900_12.subject = .yes) ∧
    review check_3ed6fe051900_12 {e with outcome := f} = ((review check_3ed6fe051900_12 e).1, f check_3ed6fe051900_12.subject) :=
  ⟨recorded_iff check_3ed6fe051900_12 e, outcome_independent check_3ed6fe051900_12 e f⟩
example : tests check_3ed6fe051900_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十二条（节选）　在制定地方标准、团体标准、企业标准过程中，鼓励对照国际标准和国外先进标准，构建与国际接轨的先进标准体系；
鼓励和支持措施的记录
-/
def check_6faa9a96f8e2_42 : Rule :=
  ⟨"在制定地方标准、团体标准、企业标准过程中，", ["鼓励"], "对照国际标准和国外先进标准"⟩
theorem rule_6faa9a96f8e2_42 (e : Evidence) (f : String → Fact) :
    ((review check_6faa9a96f8e2_42 e).1 = .recorded ↔
      check_6faa9a96f8e2_42.verbs ≠ [] ∧ e.scope check_6faa9a96f8e2_42.context = .yes ∧
      e.sameSubject check_6faa9a96f8e2_42.subject = .yes ∧
      ∀ v ∈ check_6faa9a96f8e2_42.verbs, e.measure v check_6faa9a96f8e2_42.subject = .yes) ∧
    review check_6faa9a96f8e2_42 {e with outcome := f} = ((review check_6faa9a96f8e2_42 e).1, f check_6faa9a96f8e2_42.subject) :=
  ⟨recorded_iff check_6faa9a96f8e2_42 e, outcome_independent check_6faa9a96f8e2_42 e f⟩
example : tests check_6faa9a96f8e2_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第七条（节选）　在全社会大力倡导各民族尊重差异、包容多样、相互信任、相互欣赏，创造各族群众共居、共学、共事、共乐的社会环境，加强交往交流交融，为促进民族团结进步事业，建设团结和谐、繁荣富裕、文明进步、安居乐业的社会主义新疆贡献力量。
鼓励和支持措施的记录
-/
def check_8a20a2d4bd7c_7 : Rule :=
  ⟨"在全社会大力", ["倡导"], "各民族尊重差异、包容多样、相互信任、相互欣赏"⟩
theorem rule_8a20a2d4bd7c_7 (e : Evidence) (f : String → Fact) :
    ((review check_8a20a2d4bd7c_7 e).1 = .recorded ↔
      check_8a20a2d4bd7c_7.verbs ≠ [] ∧ e.scope check_8a20a2d4bd7c_7.context = .yes ∧
      e.sameSubject check_8a20a2d4bd7c_7.subject = .yes ∧
      ∀ v ∈ check_8a20a2d4bd7c_7.verbs, e.measure v check_8a20a2d4bd7c_7.subject = .yes) ∧
    review check_8a20a2d4bd7c_7 {e with outcome := f} = ((review check_8a20a2d4bd7c_7 e).1, f check_8a20a2d4bd7c_7.subject) :=
  ⟨recorded_iff check_8a20a2d4bd7c_7 e, outcome_independent check_8a20a2d4bd7c_7 e f⟩
example : tests check_8a20a2d4bd7c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第八条（节选）　民族团结进步工作实行党委统一领导、政府全面负责、民族事务部门指导协调、各部门配合实施、社会各界广泛参与的工作格局。
地方治理明确措施的记录
-/
def check_8a20a2d4bd7c_8 : Rule :=
  ⟨"民族团结进步工作实行党委统一领导、政府全面负责、民族事务部门", ["指导"], "协调、各部门配合实施、社会各界广泛参与的工作格局"⟩
theorem rule_8a20a2d4bd7c_8 (e : Evidence) (f : String → Fact) :
    ((review check_8a20a2d4bd7c_8 e).1 = .recorded ↔
      check_8a20a2d4bd7c_8.verbs ≠ [] ∧ e.scope check_8a20a2d4bd7c_8.context = .yes ∧
      e.sameSubject check_8a20a2d4bd7c_8.subject = .yes ∧
      ∀ v ∈ check_8a20a2d4bd7c_8.verbs, e.measure v check_8a20a2d4bd7c_8.subject = .yes) ∧
    review check_8a20a2d4bd7c_8 {e with outcome := f} = ((review check_8a20a2d4bd7c_8 e).1, f check_8a20a2d4bd7c_8.subject) :=
  ⟨recorded_iff check_8a20a2d4bd7c_8 e, outcome_independent check_8a20a2d4bd7c_8 e f⟩
example : tests check_8a20a2d4bd7c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第七条（节选）　民族团结进步模范区创建工作，应当团结一切可以团结的力量，调动一切可以调动的积极因素，坚持和完善党委领导、人大监督、政府负责、部门协作、社会参与、兵地联动的工作机制，实行科学规划、统筹实施、模范引领、全面推进。
地方治理明确措施的记录
-/
def check_4959a571f2ad_7 : Rule :=
  ⟨"民族团结进步模范区创建工作，应当团结一切可以团结的力量，调动一切可以调动的积极因素，坚持和完善党委领导、人大监督、政府负责、部门协作、社会参与、兵地联动的工作机制，", ["实行"], "科学规划、统筹实施、模范引领、全面推进"⟩
theorem rule_4959a571f2ad_7 (e : Evidence) (f : String → Fact) :
    ((review check_4959a571f2ad_7 e).1 = .recorded ↔
      check_4959a571f2ad_7.verbs ≠ [] ∧ e.scope check_4959a571f2ad_7.context = .yes ∧
      e.sameSubject check_4959a571f2ad_7.subject = .yes ∧
      ∀ v ∈ check_4959a571f2ad_7.verbs, e.measure v check_4959a571f2ad_7.subject = .yes) ∧
    review check_4959a571f2ad_7 {e with outcome := f} = ((review check_4959a571f2ad_7 e).1, f check_4959a571f2ad_7.subject) :=
  ⟨recorded_iff check_4959a571f2ad_7 e, outcome_independent check_4959a571f2ad_7 e f⟩
example : tests check_4959a571f2ad_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第九条（节选）　自治区在每年四月全国爱国卫生月期间，集中开展爱国卫生运动。
地方治理明确措施的记录
-/
def check_a50b22545b23_9 : Rule :=
  ⟨"自治区在每年四月全国爱国卫生月期间，集中", ["开展"], "爱国卫生运动"⟩
theorem rule_a50b22545b23_9 (e : Evidence) (f : String → Fact) :
    ((review check_a50b22545b23_9 e).1 = .recorded ↔
      check_a50b22545b23_9.verbs ≠ [] ∧ e.scope check_a50b22545b23_9.context = .yes ∧
      e.sameSubject check_a50b22545b23_9.subject = .yes ∧
      ∀ v ∈ check_a50b22545b23_9.verbs, e.measure v check_a50b22545b23_9.subject = .yes) ∧
    review check_a50b22545b23_9 {e with outcome := f} = ((review check_a50b22545b23_9 e).1, f check_a50b22545b23_9.subject) :=
  ⟨recorded_iff check_a50b22545b23_9 e, outcome_independent check_a50b22545b23_9 e f⟩
example : tests check_a50b22545b23_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第五条（节选）　玛纳斯非物质文化遗产保护实行党委领导、政府负责、部门协同、社会参与、长远规划、分步实施的机制，坚持人民群众的主体地位，共同推进玛纳斯非物质文化遗产的保护。
方针原则的适用记录
-/
def check_f1681b35eb3d_5 : Rule :=
  ⟨"玛纳斯非物质文化遗产保护实行党委领导、政府负责、部门协同、社会参与、长远规划、分步实施的机制，", ["坚持"], "人民群众的主体地位"⟩
theorem rule_f1681b35eb3d_5 (e : Evidence) (f : String → Fact) :
    ((review check_f1681b35eb3d_5 e).1 = .recorded ↔
      check_f1681b35eb3d_5.verbs ≠ [] ∧ e.scope check_f1681b35eb3d_5.context = .yes ∧
      e.sameSubject check_f1681b35eb3d_5.subject = .yes ∧
      ∀ v ∈ check_f1681b35eb3d_5.verbs, e.measure v check_f1681b35eb3d_5.subject = .yes) ∧
    review check_f1681b35eb3d_5 {e with outcome := f} = ((review check_f1681b35eb3d_5 e).1, f check_f1681b35eb3d_5.subject) :=
  ⟨recorded_iff check_f1681b35eb3d_5 e, outcome_independent check_f1681b35eb3d_5 e f⟩
example : tests check_f1681b35eb3d_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十一条（节选）　自治区人民政府农业农村主管部门根据国家畜禽屠宰质量安全风险监测计划，结合实际情况，制定自治区畜禽屠宰质量安全风险监测方案并组织实施，同时报国务院农业农村主管部门备案。
地方治理明确措施的记录
-/
def check_fa1568400a61_31 : Rule :=
  ⟨"自治区人民政府农业农村主管部门根据国家畜禽屠宰质量安全风险监测计划，结合实际情况，", ["制定"], "自治区畜禽屠宰质量安全风险监测方案并组织实施"⟩
theorem rule_fa1568400a61_31 (e : Evidence) (f : String → Fact) :
    ((review check_fa1568400a61_31 e).1 = .recorded ↔
      check_fa1568400a61_31.verbs ≠ [] ∧ e.scope check_fa1568400a61_31.context = .yes ∧
      e.sameSubject check_fa1568400a61_31.subject = .yes ∧
      ∀ v ∈ check_fa1568400a61_31.verbs, e.measure v check_fa1568400a61_31.subject = .yes) ∧
    review check_fa1568400a61_31 {e with outcome := f} = ((review check_fa1568400a61_31 e).1, f check_fa1568400a61_31.subject) :=
  ⟨recorded_iff check_fa1568400a61_31 e, outcome_independent check_fa1568400a61_31 e f⟩
example : tests check_fa1568400a61_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三条（节选）　预防未成年人犯罪工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，优化未成年人成长环境，教育、引导未成年人树立正确的世界观、人生观、价值观，增进对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同。
地方治理明确措施的记录
-/
def check_6ebf0ceac28a_3 : Rule :=
  ⟨"预防未成年人犯罪工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", ["优化"], "未成年人成长环境"⟩
theorem rule_6ebf0ceac28a_3 (e : Evidence) (f : String → Fact) :
    ((review check_6ebf0ceac28a_3 e).1 = .recorded ↔
      check_6ebf0ceac28a_3.verbs ≠ [] ∧ e.scope check_6ebf0ceac28a_3.context = .yes ∧
      e.sameSubject check_6ebf0ceac28a_3.subject = .yes ∧
      ∀ v ∈ check_6ebf0ceac28a_3.verbs, e.measure v check_6ebf0ceac28a_3.subject = .yes) ∧
    review check_6ebf0ceac28a_3 {e with outcome := f} = ((review check_6ebf0ceac28a_3 e).1, f check_6ebf0ceac28a_3.subject) :=
  ⟨recorded_iff check_6ebf0ceac28a_3 e, outcome_independent check_6ebf0ceac28a_3 e f⟩
example : tests check_6ebf0ceac28a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第四条（节选）　开发区按照社会主义市场经济规律的要求，不断完善集中精简、灵活高效、亲商务实的管理体制和运行机制。
地方治理明确措施的记录
-/
def check_a07bc7351f03_4 : Rule :=
  ⟨"开发区按照社会主义市场经济规律的要求，不断", ["完善"], "集中精简、灵活高效、亲商务实的管理体制和运行机制"⟩
theorem rule_a07bc7351f03_4 (e : Evidence) (f : String → Fact) :
    ((review check_a07bc7351f03_4 e).1 = .recorded ↔
      check_a07bc7351f03_4.verbs ≠ [] ∧ e.scope check_a07bc7351f03_4.context = .yes ∧
      e.sameSubject check_a07bc7351f03_4.subject = .yes ∧
      ∀ v ∈ check_a07bc7351f03_4.verbs, e.measure v check_a07bc7351f03_4.subject = .yes) ∧
    review check_a07bc7351f03_4 {e with outcome := f} = ((review check_a07bc7351f03_4 e).1, f check_a07bc7351f03_4.subject) :=
  ⟨recorded_iff check_a07bc7351f03_4 e, outcome_independent check_a07bc7351f03_4 e f⟩
example : tests check_a07bc7351f03_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十四条（节选）　管委会应积极创造条件，培育社会中介机构，为开发区各类经济组织提供优质、全面、高效的服务。
地方治理明确措施的记录
-/
def check_a07bc7351f03_24 : Rule :=
  ⟨"管委会应积极创造条件，", ["培育"], "社会中介机构"⟩
theorem rule_a07bc7351f03_24 (e : Evidence) (f : String → Fact) :
    ((review check_a07bc7351f03_24 e).1 = .recorded ↔
      check_a07bc7351f03_24.verbs ≠ [] ∧ e.scope check_a07bc7351f03_24.context = .yes ∧
      e.sameSubject check_a07bc7351f03_24.subject = .yes ∧
      ∀ v ∈ check_a07bc7351f03_24.verbs, e.measure v check_a07bc7351f03_24.subject = .yes) ∧
    review check_a07bc7351f03_24 {e with outcome := f} = ((review check_a07bc7351f03_24 e).1, f check_a07bc7351f03_24.subject) :=
  ⟨recorded_iff check_a07bc7351f03_24 e, outcome_independent check_a07bc7351f03_24 e f⟩
example : tests check_a07bc7351f03_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第五条（节选）　阿拉尔经济技术开发区管理委员会（以下简称管委会）是阿拉尔市人民政府的派出机构，在规定的职责范围内，行使经济管理权限和行政管理职能，对开发区实行统一领导和管理。
地方治理明确措施的记录
-/
def check_5e04ada246c0_5 : Rule :=
  ⟨"阿拉尔经济技术开发区管理委员会（以下简称管委会）是阿拉尔市人民政府的派出机构，在规定的职责范围内，行使经济管理权限和行政管理职能，对开发区", ["实行"], "统一领导和管理"⟩
theorem rule_5e04ada246c0_5 (e : Evidence) (f : String → Fact) :
    ((review check_5e04ada246c0_5 e).1 = .recorded ↔
      check_5e04ada246c0_5.verbs ≠ [] ∧ e.scope check_5e04ada246c0_5.context = .yes ∧
      e.sameSubject check_5e04ada246c0_5.subject = .yes ∧
      ∀ v ∈ check_5e04ada246c0_5.verbs, e.measure v check_5e04ada246c0_5.subject = .yes) ∧
    review check_5e04ada246c0_5 {e with outcome := f} = ((review check_5e04ada246c0_5 e).1, f check_5e04ada246c0_5.subject) :=
  ⟨recorded_iff check_5e04ada246c0_5 e, outcome_independent check_5e04ada246c0_5 e f⟩
example : tests check_5e04ada246c0_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十一条（节选）　管委会实行政务公开，应当通过电子显示屏、网站或者信息公示栏等方式，公布行政许可事项、收费事项、办事程序、办理时限和服务信息等，对涉及公共利益的重大事项应当举行听证。
地方治理明确措施的记录
-/
def check_5e04ada246c0_11 : Rule :=
  ⟨"管委会", ["实行"], "政务公开"⟩
theorem rule_5e04ada246c0_11 (e : Evidence) (f : String → Fact) :
    ((review check_5e04ada246c0_11 e).1 = .recorded ↔
      check_5e04ada246c0_11.verbs ≠ [] ∧ e.scope check_5e04ada246c0_11.context = .yes ∧
      e.sameSubject check_5e04ada246c0_11.subject = .yes ∧
      ∀ v ∈ check_5e04ada246c0_11.verbs, e.measure v check_5e04ada246c0_11.subject = .yes) ∧
    review check_5e04ada246c0_11 {e with outcome := f} = ((review check_5e04ada246c0_11 e).1, f check_5e04ada246c0_11.subject) :=
  ⟨recorded_iff check_5e04ada246c0_11 e, outcome_independent check_5e04ada246c0_11 e f⟩
example : tests check_5e04ada246c0_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十七条（节选）　开发区管委会对开发区的重大事项，采取一事一议方式解决。
地方治理明确措施的记录
-/
def check_8dbf4e1cf7ea_17 : Rule :=
  ⟨"开发区管委会对开发区的重大事项，", ["采取"], "一事一议方式解决"⟩
theorem rule_8dbf4e1cf7ea_17 (e : Evidence) (f : String → Fact) :
    ((review check_8dbf4e1cf7ea_17 e).1 = .recorded ↔
      check_8dbf4e1cf7ea_17.verbs ≠ [] ∧ e.scope check_8dbf4e1cf7ea_17.context = .yes ∧
      e.sameSubject check_8dbf4e1cf7ea_17.subject = .yes ∧
      ∀ v ∈ check_8dbf4e1cf7ea_17.verbs, e.measure v check_8dbf4e1cf7ea_17.subject = .yes) ∧
    review check_8dbf4e1cf7ea_17 {e with outcome := f} = ((review check_8dbf4e1cf7ea_17 e).1, f check_8dbf4e1cf7ea_17.subject) :=
  ⟨recorded_iff check_8dbf4e1cf7ea_17 e, outcome_independent check_8dbf4e1cf7ea_17 e f⟩
example : tests check_8dbf4e1cf7ea_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
