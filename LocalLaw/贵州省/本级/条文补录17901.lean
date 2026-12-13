import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第八条（节选）　用户、消费者以及消费者协会、用户委员会、行业协会、个体劳动者协会等社会团体和新闻舆论机构，对产品质量实行社会监督。
制度和政策行动的记录与成效分核
-/
def check_aa7ebbb6ff91_8 : Rule :=
  ⟨"用户、消费者以及消费者协会、用户委员会、行业协会、个体劳动者协会等社会团体和新闻舆论机构，对产品质量", ["实行"], "社会监督"⟩
theorem rule_aa7ebbb6ff91_8 (e : Evidence) (f : String → Fact) :
    ((review check_aa7ebbb6ff91_8 e).1 = .recorded ↔
      check_aa7ebbb6ff91_8.verbs ≠ [] ∧ e.scope check_aa7ebbb6ff91_8.context = .yes ∧
      e.sameSubject check_aa7ebbb6ff91_8.subject = .yes ∧
      ∀ v ∈ check_aa7ebbb6ff91_8.verbs, e.measure v check_aa7ebbb6ff91_8.subject = .yes) ∧
    review check_aa7ebbb6ff91_8 {e with outcome := f} = ((review check_aa7ebbb6ff91_8 e).1, f check_aa7ebbb6ff91_8.subject) :=
  ⟨recorded_iff check_aa7ebbb6ff91_8 e, outcome_independent check_aa7ebbb6ff91_8 e f⟩
example : tests check_aa7ebbb6ff91_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十三条（节选）　对流通领域中可能导致严重后果的种子、农药、农膜、化肥等重要生产资料实行必要的监督管理措施。
制度和政策行动的记录与成效分核
-/
def check_aa7ebbb6ff91_13 : Rule :=
  ⟨"对流通领域中可能导致严重后果的种子、农药、农膜、化肥等重要生产资料", ["实行"], "必要的监督管理措施"⟩
theorem rule_aa7ebbb6ff91_13 (e : Evidence) (f : String → Fact) :
    ((review check_aa7ebbb6ff91_13 e).1 = .recorded ↔
      check_aa7ebbb6ff91_13.verbs ≠ [] ∧ e.scope check_aa7ebbb6ff91_13.context = .yes ∧
      e.sameSubject check_aa7ebbb6ff91_13.subject = .yes ∧
      ∀ v ∈ check_aa7ebbb6ff91_13.verbs, e.measure v check_aa7ebbb6ff91_13.subject = .yes) ∧
    review check_aa7ebbb6ff91_13 {e with outcome := f} = ((review check_aa7ebbb6ff91_13 e).1, f check_aa7ebbb6ff91_13.subject) :=
  ⟨recorded_iff check_aa7ebbb6ff91_13 e, outcome_independent check_aa7ebbb6ff91_13 e f⟩
example : tests check_aa7ebbb6ff91_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二条（节选）　代表议案和建议工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持以人民为中心的发展思想，坚持和发展全过程人民民主，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题。
制度和政策行动的记录与成效分核
-/
def check_50fde4d989b9_2 : Rule :=
  ⟨"代表议案和建议工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持以人民为中心的发展思想，坚持和发展全过程人民民主，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题"⟩
theorem rule_50fde4d989b9_2 (e : Evidence) (f : String → Fact) :
    ((review check_50fde4d989b9_2 e).1 = .recorded ↔
      check_50fde4d989b9_2.verbs ≠ [] ∧ e.scope check_50fde4d989b9_2.context = .yes ∧
      e.sameSubject check_50fde4d989b9_2.subject = .yes ∧
      ∀ v ∈ check_50fde4d989b9_2.verbs, e.measure v check_50fde4d989b9_2.subject = .yes) ∧
    review check_50fde4d989b9_2 {e with outcome := f} = ((review check_50fde4d989b9_2 e).1, f check_50fde4d989b9_2.subject) :=
  ⟨recorded_iff check_50fde4d989b9_2 e, outcome_independent check_50fde4d989b9_2 e f⟩
example : tests check_50fde4d989b9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十六条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_8e9648ee3ad4_16 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_8e9648ee3ad4_16 (e : Evidence) (f : String → Fact) :
    ((review check_8e9648ee3ad4_16 e).1 = .recorded ↔
      check_8e9648ee3ad4_16.verbs ≠ [] ∧ e.scope check_8e9648ee3ad4_16.context = .yes ∧
      e.sameSubject check_8e9648ee3ad4_16.subject = .yes ∧
      ∀ v ∈ check_8e9648ee3ad4_16.verbs, e.measure v check_8e9648ee3ad4_16.subject = .yes) ∧
    review check_8e9648ee3ad4_16 {e with outcome := f} = ((review check_8e9648ee3ad4_16 e).1, f check_8e9648ee3ad4_16.subject) :=
  ⟨recorded_iff check_8e9648ee3ad4_16 e, outcome_independent check_8e9648ee3ad4_16 e f⟩
example : tests check_8e9648ee3ad4_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十八条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_98c09cfc92aa_28 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_98c09cfc92aa_28 (e : Evidence) (f : String → Fact) :
    ((review check_98c09cfc92aa_28 e).1 = .recorded ↔
      check_98c09cfc92aa_28.verbs ≠ [] ∧ e.scope check_98c09cfc92aa_28.context = .yes ∧
      e.sameSubject check_98c09cfc92aa_28.subject = .yes ∧
      ∀ v ∈ check_98c09cfc92aa_28.verbs, e.measure v check_98c09cfc92aa_28.subject = .yes) ∧
    review check_98c09cfc92aa_28 {e with outcome := f} = ((review check_98c09cfc92aa_28 e).1, f check_98c09cfc92aa_28.subject) :=
  ⟨recorded_iff check_98c09cfc92aa_28 e, outcome_independent check_98c09cfc92aa_28 e f⟩
example : tests check_98c09cfc92aa_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第八条（节选）　政府指导价、政府定价的服务收费实行《收费许可证》管理和年度审验制度。
制度和政策行动的记录与成效分核
-/
def check_8eee5ecba6a4_8 : Rule :=
  ⟨"政府指导价、政府定价的服务收费", ["实行"], "《收费许可证》管理和年度审验制度"⟩
theorem rule_8eee5ecba6a4_8 (e : Evidence) (f : String → Fact) :
    ((review check_8eee5ecba6a4_8 e).1 = .recorded ↔
      check_8eee5ecba6a4_8.verbs ≠ [] ∧ e.scope check_8eee5ecba6a4_8.context = .yes ∧
      e.sameSubject check_8eee5ecba6a4_8.subject = .yes ∧
      ∀ v ∈ check_8eee5ecba6a4_8.verbs, e.measure v check_8eee5ecba6a4_8.subject = .yes) ∧
    review check_8eee5ecba6a4_8 {e with outcome := f} = ((review check_8eee5ecba6a4_8 e).1, f check_8eee5ecba6a4_8.subject) :=
  ⟨recorded_iff check_8eee5ecba6a4_8 e, outcome_independent check_8eee5ecba6a4_8 e f⟩
example : tests check_8eee5ecba6a4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第三条（节选）　传统村落保护和发展，坚持保护优先、突出特色、科学规划，活态传承、合理利用，政府主导、村民自治、社会参与的原则，体现铸牢中华民族共同体意识和促进民族团结进步的要求。
制度和政策行动的记录与成效分核
-/
def check_bc7c48a1e45f_3 : Rule :=
  ⟨"传统村落保护和发展，", ["坚持"], "保护优先、突出特色、科学规划，活态传承、合理利用，政府主导、村民自治、社会参与的原则，体现铸牢中华民族共同体意识和促进民族团结进步的要求"⟩
theorem rule_bc7c48a1e45f_3 (e : Evidence) (f : String → Fact) :
    ((review check_bc7c48a1e45f_3 e).1 = .recorded ↔
      check_bc7c48a1e45f_3.verbs ≠ [] ∧ e.scope check_bc7c48a1e45f_3.context = .yes ∧
      e.sameSubject check_bc7c48a1e45f_3.subject = .yes ∧
      ∀ v ∈ check_bc7c48a1e45f_3.verbs, e.measure v check_bc7c48a1e45f_3.subject = .yes) ∧
    review check_bc7c48a1e45f_3 {e with outcome := f} = ((review check_bc7c48a1e45f_3 e).1, f check_bc7c48a1e45f_3.subject) :=
  ⟨recorded_iff check_bc7c48a1e45f_3 e, outcome_independent check_bc7c48a1e45f_3 e f⟩
example : tests check_bc7c48a1e45f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第四十条（节选）　在保持传统风貌和建筑形式不变的前提下，引导传统村落村民改善传统建筑通风采光、节能保温、给排水、环境卫生等生活设施，提升村民居住品质。
制度和政策行动的记录与成效分核
-/
def check_bc7c48a1e45f_40 : Rule :=
  ⟨"在保持传统风貌和建筑形式不变的前提下，", ["引导"], "传统村落村民改善传统建筑通风采光、节能保温、给排水、环境卫生等生活设施，提升村民居住品质"⟩
theorem rule_bc7c48a1e45f_40 (e : Evidence) (f : String → Fact) :
    ((review check_bc7c48a1e45f_40 e).1 = .recorded ↔
      check_bc7c48a1e45f_40.verbs ≠ [] ∧ e.scope check_bc7c48a1e45f_40.context = .yes ∧
      e.sameSubject check_bc7c48a1e45f_40.subject = .yes ∧
      ∀ v ∈ check_bc7c48a1e45f_40.verbs, e.measure v check_bc7c48a1e45f_40.subject = .yes) ∧
    review check_bc7c48a1e45f_40 {e with outcome := f} = ((review check_bc7c48a1e45f_40 e).1, f check_bc7c48a1e45f_40.subject) :=
  ⟨recorded_iff check_bc7c48a1e45f_40 e, outcome_independent check_bc7c48a1e45f_40 e f⟩
example : tests check_bc7c48a1e45f_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第二条（节选）　体育工作坚持中国共产党的领导，坚持以人民为中心，弘扬社会主义核心价值观，以全民健身为基础，普及与提高相结合，推动体育事业均衡、充分发展，促进竞技体育和体育产业高质量发展，推进山地民族特色体育强省和健康贵州建设。
制度和政策行动的记录与成效分核
-/
def check_c455b91e5b79_2 : Rule :=
  ⟨"体育工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，弘扬社会主义核心价值观，以全民健身为基础，普及与提高相结合，推动体育事业均衡、充分发展，促进竞技体育和体育产业高质量发展，推进山地民族特色体育强省和健康贵州建设"⟩
theorem rule_c455b91e5b79_2 (e : Evidence) (f : String → Fact) :
    ((review check_c455b91e5b79_2 e).1 = .recorded ↔
      check_c455b91e5b79_2.verbs ≠ [] ∧ e.scope check_c455b91e5b79_2.context = .yes ∧
      e.sameSubject check_c455b91e5b79_2.subject = .yes ∧
      ∀ v ∈ check_c455b91e5b79_2.verbs, e.measure v check_c455b91e5b79_2.subject = .yes) ∧
    review check_c455b91e5b79_2 {e with outcome := f} = ((review check_c455b91e5b79_2 e).1, f check_c455b91e5b79_2.subject) :=
  ⟨recorded_iff check_c455b91e5b79_2 e, outcome_independent check_c455b91e5b79_2 e f⟩
example : tests check_c455b91e5b79_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第三条（节选）　公共文化服务坚持正确导向、政府主导、社会参与、共建共享、改革创新的原则，体现公共文化服务的公益性、基本性、均等性、便利性。
制度和政策行动的记录与成效分核
-/
def check_9e8339ab0789_3 : Rule :=
  ⟨"公共文化服务", ["坚持"], "正确导向、政府主导、社会参与、共建共享、改革创新的原则，体现公共文化服务的公益性、基本性、均等性、便利性"⟩
theorem rule_9e8339ab0789_3 (e : Evidence) (f : String → Fact) :
    ((review check_9e8339ab0789_3 e).1 = .recorded ↔
      check_9e8339ab0789_3.verbs ≠ [] ∧ e.scope check_9e8339ab0789_3.context = .yes ∧
      e.sameSubject check_9e8339ab0789_3.subject = .yes ∧
      ∀ v ∈ check_9e8339ab0789_3.verbs, e.measure v check_9e8339ab0789_3.subject = .yes) ∧
    review check_9e8339ab0789_3 {e with outcome := f} = ((review check_9e8339ab0789_3 e).1, f check_9e8339ab0789_3.subject) :=
  ⟨recorded_iff check_9e8339ab0789_3 e, outcome_independent check_9e8339ab0789_3 e f⟩
example : tests check_9e8339ab0789_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十六条（节选）　辅警招聘遵循公开、平等、竞争、择优的原则，统一招聘条件和程序，明确招聘岗位。
制度和政策行动的记录与成效分核
-/
def check_0eed7c43ff5b_16 : Rule :=
  ⟨"辅警招聘", ["遵循"], "公开、平等、竞争、择优的原则，统一招聘条件和程序，明确招聘岗位"⟩
theorem rule_0eed7c43ff5b_16 (e : Evidence) (f : String → Fact) :
    ((review check_0eed7c43ff5b_16 e).1 = .recorded ↔
      check_0eed7c43ff5b_16.verbs ≠ [] ∧ e.scope check_0eed7c43ff5b_16.context = .yes ∧
      e.sameSubject check_0eed7c43ff5b_16.subject = .yes ∧
      ∀ v ∈ check_0eed7c43ff5b_16.verbs, e.measure v check_0eed7c43ff5b_16.subject = .yes) ∧
    review check_0eed7c43ff5b_16 {e with outcome := f} = ((review check_0eed7c43ff5b_16 e).1, f check_0eed7c43ff5b_16.subject) :=
  ⟨recorded_iff check_0eed7c43ff5b_16 e, outcome_independent check_0eed7c43ff5b_16 e f⟩
example : tests check_0eed7c43ff5b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第三条（节选）　农村供水坚持政府主导、社会参与、因地制宜、安全卫生、节约用水的原则，推行规模化发展、标准化建设、市场化运营、便民化服务。
制度和政策行动的记录与成效分核
-/
def check_3d1bfafba0a0_3 : Rule :=
  ⟨"农村供水", ["坚持"], "政府主导、社会参与、因地制宜、安全卫生、节约用水的原则，推行规模化发展、标准化建设、市场化运营、便民化服务"⟩
theorem rule_3d1bfafba0a0_3 (e : Evidence) (f : String → Fact) :
    ((review check_3d1bfafba0a0_3 e).1 = .recorded ↔
      check_3d1bfafba0a0_3.verbs ≠ [] ∧ e.scope check_3d1bfafba0a0_3.context = .yes ∧
      e.sameSubject check_3d1bfafba0a0_3.subject = .yes ∧
      ∀ v ∈ check_3d1bfafba0a0_3.verbs, e.measure v check_3d1bfafba0a0_3.subject = .yes) ∧
    review check_3d1bfafba0a0_3 {e with outcome := f} = ((review check_3d1bfafba0a0_3 e).1, f check_3d1bfafba0a0_3.subject) :=
  ⟨recorded_iff check_3d1bfafba0a0_3 e, outcome_independent check_3d1bfafba0a0_3 e f⟩
example : tests check_3d1bfafba0a0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第四条（节选）　古树名木大树保护坚持政府主导、属地管理、社会参与、保护优先、科学管护、文化传承的原则。
制度和政策行动的记录与成效分核
-/
def check_e79eae5b1b8a_4 : Rule :=
  ⟨"古树名木大树保护", ["坚持"], "政府主导、属地管理、社会参与、保护优先、科学管护、文化传承的原则"⟩
theorem rule_e79eae5b1b8a_4 (e : Evidence) (f : String → Fact) :
    ((review check_e79eae5b1b8a_4 e).1 = .recorded ↔
      check_e79eae5b1b8a_4.verbs ≠ [] ∧ e.scope check_e79eae5b1b8a_4.context = .yes ∧
      e.sameSubject check_e79eae5b1b8a_4.subject = .yes ∧
      ∀ v ∈ check_e79eae5b1b8a_4.verbs, e.measure v check_e79eae5b1b8a_4.subject = .yes) ∧
    review check_e79eae5b1b8a_4 {e with outcome := f} = ((review check_e79eae5b1b8a_4 e).1, f check_e79eae5b1b8a_4.subject) :=
  ⟨recorded_iff check_e79eae5b1b8a_4 e, outcome_independent check_e79eae5b1b8a_4 e f⟩
example : tests check_e79eae5b1b8a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三条（节选）　固体废物污染环境的防治，坚持源头防治优先，实行减少固体废物产生量、提高固体废物资源化利用率和无害化处置率以及污染担责的原则，加强产生、收集、贮存、运输、利用、处置等全过程管控。
制度和政策行动的记录与成效分核
-/
def check_8be41f09ca4b_3 : Rule :=
  ⟨"固体废物污染环境的防治，", ["坚持"], "源头防治优先，实行减少固体废物产生量、提高固体废物资源化利用率和无害化处置率以及污染担责的原则，加强产生、收集、贮存、运输、利用、处置等全过程管控"⟩
theorem rule_8be41f09ca4b_3 (e : Evidence) (f : String → Fact) :
    ((review check_8be41f09ca4b_3 e).1 = .recorded ↔
      check_8be41f09ca4b_3.verbs ≠ [] ∧ e.scope check_8be41f09ca4b_3.context = .yes ∧
      e.sameSubject check_8be41f09ca4b_3.subject = .yes ∧
      ∀ v ∈ check_8be41f09ca4b_3.verbs, e.measure v check_8be41f09ca4b_3.subject = .yes) ∧
    review check_8be41f09ca4b_3 {e with outcome := f} = ((review check_8be41f09ca4b_3 e).1, f check_8be41f09ca4b_3.subject) :=
  ⟨recorded_iff check_8be41f09ca4b_3 e, outcome_independent check_8be41f09ca4b_3 e f⟩
example : tests check_8be41f09ca4b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十一条（节选）　划定的基本农田保护区，由县级人民政府设立保护标志，予以公告；
制度和政策行动的记录与成效分核
-/
def check_a5f4787c5811_11 : Rule :=
  ⟨"划定的基本农田保护区，由县级人民政府", ["设立"], "保护标志，予以公告"⟩
theorem rule_a5f4787c5811_11 (e : Evidence) (f : String → Fact) :
    ((review check_a5f4787c5811_11 e).1 = .recorded ↔
      check_a5f4787c5811_11.verbs ≠ [] ∧ e.scope check_a5f4787c5811_11.context = .yes ∧
      e.sameSubject check_a5f4787c5811_11.subject = .yes ∧
      ∀ v ∈ check_a5f4787c5811_11.verbs, e.measure v check_a5f4787c5811_11.subject = .yes) ∧
    review check_a5f4787c5811_11 {e with outcome := f} = ((review check_a5f4787c5811_11 e).1, f check_a5f4787c5811_11.subject) :=
  ⟨recorded_iff check_a5f4787c5811_11 e, outcome_independent check_a5f4787c5811_11 e f⟩
example : tests check_a5f4787c5811_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第六十四条（节选）　对本省行政区域内武陵山区、乌蒙山区、滇桂黔石漠化地区和麻山、瑶山、月亮山等集中连片特殊困难地区以及革命老区、少数民族地区和人口数量较少民族实行重点帮扶，扶贫项目和资金优先予以保障，推进规模化、区域性、产业化连片开发。
制度和政策行动的记录与成效分核
-/
def check_fbfe4831ebdb_64 : Rule :=
  ⟨"对本省行政区域内武陵山区、乌蒙山区、滇桂黔石漠化地区和麻山、瑶山、月亮山等集中连片特殊困难地区以及革命老区、少数民族地区和人口数量较少民族", ["实行"], "重点帮扶，扶贫项目和资金优先予以保障，推进规模化、区域性、产业化连片开发"⟩
theorem rule_fbfe4831ebdb_64 (e : Evidence) (f : String → Fact) :
    ((review check_fbfe4831ebdb_64 e).1 = .recorded ↔
      check_fbfe4831ebdb_64.verbs ≠ [] ∧ e.scope check_fbfe4831ebdb_64.context = .yes ∧
      e.sameSubject check_fbfe4831ebdb_64.subject = .yes ∧
      ∀ v ∈ check_fbfe4831ebdb_64.verbs, e.measure v check_fbfe4831ebdb_64.subject = .yes) ∧
    review check_fbfe4831ebdb_64 {e with outcome := f} = ((review check_fbfe4831ebdb_64 e).1, f check_fbfe4831ebdb_64.subject) :=
  ⟨recorded_iff check_fbfe4831ebdb_64 e, outcome_independent check_fbfe4831ebdb_64 e f⟩
example : tests check_fbfe4831ebdb_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十二条（节选）　利用中国国际大数据产业博览会等平台，加强大数据相关企业、产品、服务品牌宣传推广，促进对外交流合作。
制度和政策行动的记录与成效分核
-/
def check_825fbb2010b8_42 : Rule :=
  ⟨"利用中国国际大数据产业博览会等平台，", ["加强"], "大数据相关企业、产品、服务品牌宣传推广，促进对外交流合作"⟩
theorem rule_825fbb2010b8_42 (e : Evidence) (f : String → Fact) :
    ((review check_825fbb2010b8_42 e).1 = .recorded ↔
      check_825fbb2010b8_42.verbs ≠ [] ∧ e.scope check_825fbb2010b8_42.context = .yes ∧
      e.sameSubject check_825fbb2010b8_42.subject = .yes ∧
      ∀ v ∈ check_825fbb2010b8_42.verbs, e.measure v check_825fbb2010b8_42.subject = .yes) ∧
    review check_825fbb2010b8_42 {e with outcome := f} = ((review check_825fbb2010b8_42 e).1, f check_825fbb2010b8_42.subject) :=
  ⟨recorded_iff check_825fbb2010b8_42 e, outcome_independent check_825fbb2010b8_42 e f⟩
example : tests check_825fbb2010b8_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第三条（节选）　大气污染防治坚持保护优先、预防为主、防治结合、政府主导、公众参与、协同控制、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_af8aece8f9ad_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "保护优先、预防为主、防治结合、政府主导、公众参与、协同控制、损害担责的原则"⟩
theorem rule_af8aece8f9ad_3 (e : Evidence) (f : String → Fact) :
    ((review check_af8aece8f9ad_3 e).1 = .recorded ↔
      check_af8aece8f9ad_3.verbs ≠ [] ∧ e.scope check_af8aece8f9ad_3.context = .yes ∧
      e.sameSubject check_af8aece8f9ad_3.subject = .yes ∧
      ∀ v ∈ check_af8aece8f9ad_3.verbs, e.measure v check_af8aece8f9ad_3.subject = .yes) ∧
    review check_af8aece8f9ad_3 {e with outcome := f} = ((review check_af8aece8f9ad_3 e).1, f check_af8aece8f9ad_3.subject) :=
  ⟨recorded_iff check_af8aece8f9ad_3 e, outcome_independent check_af8aece8f9ad_3 e f⟩
example : tests check_af8aece8f9ad_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十五条（节选）　加强对父母或者其他监护人外出务工的农村未成年学生的安全教育、生活关爱、心理疏导、情感沟通等；
制度和政策行动的记录与成效分核
-/
def check_df810be7c986_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对父母或者其他监护人外出务工的农村未成年学生的安全教育、生活关爱、心理疏导、情感沟通等"⟩
theorem rule_df810be7c986_15 (e : Evidence) (f : String → Fact) :
    ((review check_df810be7c986_15 e).1 = .recorded ↔
      check_df810be7c986_15.verbs ≠ [] ∧ e.scope check_df810be7c986_15.context = .yes ∧
      e.sameSubject check_df810be7c986_15.subject = .yes ∧
      ∀ v ∈ check_df810be7c986_15.verbs, e.measure v check_df810be7c986_15.subject = .yes) ∧
    review check_df810be7c986_15 {e with outcome := f} = ((review check_df810be7c986_15 e).1, f check_df810be7c986_15.subject) :=
  ⟨recorded_iff check_df810be7c986_15 e, outcome_independent check_df810be7c986_15 e f⟩
example : tests check_df810be7c986_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十四条（节选）　安顺屯堡非物质文化遗产代表性项目的代表性传承人依法开展传艺、讲学、艺术创作、学术研究、交流等活动；
制度和政策行动的记录与成效分核
-/
def check_f0a9db752601_24 : Rule :=
  ⟨"安顺屯堡非物质文化遗产代表性项目的代表性传承人依法", ["开展"], "传艺、讲学、艺术创作、学术研究、交流等活动"⟩
theorem rule_f0a9db752601_24 (e : Evidence) (f : String → Fact) :
    ((review check_f0a9db752601_24 e).1 = .recorded ↔
      check_f0a9db752601_24.verbs ≠ [] ∧ e.scope check_f0a9db752601_24.context = .yes ∧
      e.sameSubject check_f0a9db752601_24.subject = .yes ∧
      ∀ v ∈ check_f0a9db752601_24.verbs, e.measure v check_f0a9db752601_24.subject = .yes) ∧
    review check_f0a9db752601_24 {e with outcome := f} = ((review check_f0a9db752601_24 e).1, f check_f0a9db752601_24.subject) :=
  ⟨recorded_iff check_f0a9db752601_24 e, outcome_independent check_f0a9db752601_24 e f⟩
example : tests check_f0a9db752601_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第四条（节选）　居民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_39e9a4982da2_4 : Rule :=
  ⟨"居民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_39e9a4982da2_4 (e : Evidence) (f : String → Fact) :
    ((review check_39e9a4982da2_4 e).1 = .recorded ↔
      check_39e9a4982da2_4.verbs ≠ [] ∧ e.scope check_39e9a4982da2_4.context = .yes ∧
      e.sameSubject check_39e9a4982da2_4.subject = .yes ∧
      ∀ v ∈ check_39e9a4982da2_4.verbs, e.measure v check_39e9a4982da2_4.subject = .yes) ∧
    review check_39e9a4982da2_4 {e with outcome := f} = ((review check_39e9a4982da2_4 e).1, f check_39e9a4982da2_4.subject) :=
  ⟨recorded_iff check_39e9a4982da2_4 e, outcome_independent check_39e9a4982da2_4 e f⟩
example : tests check_39e9a4982da2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第四条（节选）　村民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_9c33de8baf07_4 : Rule :=
  ⟨"村民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_9c33de8baf07_4 (e : Evidence) (f : String → Fact) :
    ((review check_9c33de8baf07_4 e).1 = .recorded ↔
      check_9c33de8baf07_4.verbs ≠ [] ∧ e.scope check_9c33de8baf07_4.context = .yes ∧
      e.sameSubject check_9c33de8baf07_4.subject = .yes ∧
      ∀ v ∈ check_9c33de8baf07_4.verbs, e.measure v check_9c33de8baf07_4.subject = .yes) ∧
    review check_9c33de8baf07_4 {e with outcome := f} = ((review check_9c33de8baf07_4 e).1, f check_9c33de8baf07_4.subject) :=
  ⟨recorded_iff check_9c33de8baf07_4 e, outcome_independent check_9c33de8baf07_4 e f⟩
example : tests check_9c33de8baf07_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二条（节选）　坚持为人民服务、为社会主义服务的方向；
制度和政策行动的记录与成效分核
-/
def check_375899f30040_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "为人民服务、为社会主义服务的方向"⟩
theorem rule_375899f30040_2 (e : Evidence) (f : String → Fact) :
    ((review check_375899f30040_2 e).1 = .recorded ↔
      check_375899f30040_2.verbs ≠ [] ∧ e.scope check_375899f30040_2.context = .yes ∧
      e.sameSubject check_375899f30040_2.subject = .yes ∧
      ∀ v ∈ check_375899f30040_2.verbs, e.measure v check_375899f30040_2.subject = .yes) ∧
    review check_375899f30040_2 {e with outcome := f} = ((review check_375899f30040_2 e).1, f check_375899f30040_2.subject) :=
  ⟨recorded_iff check_375899f30040_2 e, outcome_independent check_375899f30040_2 e f⟩
example : tests check_375899f30040_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第六条（节选）　发展广播电视事业，实行统一规划，合理布局，分级建设，分级管理的原则。
制度和政策行动的记录与成效分核
-/
def check_375899f30040_6 : Rule :=
  ⟨"发展广播电视事业，", ["实行"], "统一规划，合理布局，分级建设，分级管理的原则"⟩
theorem rule_375899f30040_6 (e : Evidence) (f : String → Fact) :
    ((review check_375899f30040_6 e).1 = .recorded ↔
      check_375899f30040_6.verbs ≠ [] ∧ e.scope check_375899f30040_6.context = .yes ∧
      e.sameSubject check_375899f30040_6.subject = .yes ∧
      ∀ v ∈ check_375899f30040_6.verbs, e.measure v check_375899f30040_6.subject = .yes) ∧
    review check_375899f30040_6 {e with outcome := f} = ((review check_375899f30040_6 e).1, f check_375899f30040_6.subject) :=
  ⟨recorded_iff check_375899f30040_6 e, outcome_independent check_375899f30040_6 e f⟩
example : tests check_375899f30040_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十六条（节选）　创新技术手段，推动个人信息匿名化处理，保障使用个人信息数据的信息安全和个人隐私。
制度和政策行动的记录与成效分核
-/
def check_10153274ecca_16 : Rule :=
  ⟨"创新技术手段，", ["推动"], "个人信息匿名化处理，保障使用个人信息数据的信息安全和个人隐私"⟩
theorem rule_10153274ecca_16 (e : Evidence) (f : String → Fact) :
    ((review check_10153274ecca_16 e).1 = .recorded ↔
      check_10153274ecca_16.verbs ≠ [] ∧ e.scope check_10153274ecca_16.context = .yes ∧
      e.sameSubject check_10153274ecca_16.subject = .yes ∧
      ∀ v ∈ check_10153274ecca_16.verbs, e.measure v check_10153274ecca_16.subject = .yes) ∧
    review check_10153274ecca_16 {e with outcome := f} = ((review check_10153274ecca_16 e).1, f check_10153274ecca_16.subject) :=
  ⟨recorded_iff check_10153274ecca_16 e, outcome_independent check_10153274ecca_16 e f⟩
example : tests check_10153274ecca_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十条（节选）　依法保护数据来源者合法权益，推动基于知情同意或者存在法定事由的数据流通使用模式，保障数据来源者享有获取或者复制转移由其促成产生数据的权益。
制度和政策行动的记录与成效分核
-/
def check_10153274ecca_20 : Rule :=
  ⟨"依法保护数据来源者合法权益，", ["推动"], "基于知情同意或者存在法定事由的数据流通使用模式，保障数据来源者享有获取或者复制转移由其促成产生数据的权益"⟩
theorem rule_10153274ecca_20 (e : Evidence) (f : String → Fact) :
    ((review check_10153274ecca_20 e).1 = .recorded ↔
      check_10153274ecca_20.verbs ≠ [] ∧ e.scope check_10153274ecca_20.context = .yes ∧
      e.sameSubject check_10153274ecca_20.subject = .yes ∧
      ∀ v ∈ check_10153274ecca_20.verbs, e.measure v check_10153274ecca_20.subject = .yes) ∧
    review check_10153274ecca_20 {e with outcome := f} = ((review check_10153274ecca_20 e).1, f check_10153274ecca_20.subject) :=
  ⟨recorded_iff check_10153274ecca_20 e, outcome_independent check_10153274ecca_20 e f⟩
example : tests check_10153274ecca_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向。
制度和政策行动的记录与成效分核
-/
def check_8717252db81a_3 : Rule :=
  ⟨"促进民营经济发展工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向"⟩
theorem rule_8717252db81a_3 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_3 e).1 = .recorded ↔
      check_8717252db81a_3.verbs ≠ [] ∧ e.scope check_8717252db81a_3.context = .yes ∧
      e.sameSubject check_8717252db81a_3.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_3.verbs, e.measure v check_8717252db81a_3.subject = .yes) ∧
    review check_8717252db81a_3 {e with outcome := f} = ((review check_8717252db81a_3 e).1, f check_8717252db81a_3.subject) :=
  ⟨recorded_iff check_8717252db81a_3 e, outcome_independent check_8717252db81a_3 e f⟩
example : tests check_8717252db81a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四条（节选）　坚持平等对待、公平竞争、同等保护、共同发展的原则，依法鼓励、支持、引导民营经济持续、健康、高质量发展。
制度和政策行动的记录与成效分核
-/
def check_8717252db81a_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "平等对待、公平竞争、同等保护、共同发展的原则，依法鼓励、支持、引导民营经济持续、健康、高质量发展"⟩
theorem rule_8717252db81a_4 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_4 e).1 = .recorded ↔
      check_8717252db81a_4.verbs ≠ [] ∧ e.scope check_8717252db81a_4.context = .yes ∧
      e.sameSubject check_8717252db81a_4.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_4.verbs, e.measure v check_8717252db81a_4.subject = .yes) ∧
    review check_8717252db81a_4 {e with outcome := f} = ((review check_8717252db81a_4 e).1, f check_8717252db81a_4.subject) :=
  ⟨recorded_iff check_8717252db81a_4 e, outcome_independent check_8717252db81a_4 e f⟩
example : tests check_8717252db81a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十五条（节选）　依托全省大数据综合金融服务平台（地方征信平台），依法推动公共信用信息和市场信用信息融合运用，为民营经济组织融资提供多元化征信产品和服务。
制度和政策行动的记录与成效分核
-/
def check_8717252db81a_25 : Rule :=
  ⟨"依托全省大数据综合金融服务平台（地方征信平台），依法", ["推动"], "公共信用信息和市场信用信息融合运用，为民营经济组织融资提供多元化征信产品和服务"⟩
theorem rule_8717252db81a_25 (e : Evidence) (f : String → Fact) :
    ((review check_8717252db81a_25 e).1 = .recorded ↔
      check_8717252db81a_25.verbs ≠ [] ∧ e.scope check_8717252db81a_25.context = .yes ∧
      e.sameSubject check_8717252db81a_25.subject = .yes ∧
      ∀ v ∈ check_8717252db81a_25.verbs, e.measure v check_8717252db81a_25.subject = .yes) ∧
    review check_8717252db81a_25 {e with outcome := f} = ((review check_8717252db81a_25 e).1, f check_8717252db81a_25.subject) :=
  ⟨recorded_iff check_8717252db81a_25 e, outcome_independent check_8717252db81a_25 e f⟩
example : tests check_8717252db81a_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三条（节选）　水污染防治坚持保护优先、预防为主、防治结合、综合治理、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_065fd24002b8_3 : Rule :=
  ⟨"水污染防治", ["坚持"], "保护优先、预防为主、防治结合、综合治理、公众参与、损害担责的原则"⟩
theorem rule_065fd24002b8_3 (e : Evidence) (f : String → Fact) :
    ((review check_065fd24002b8_3 e).1 = .recorded ↔
      check_065fd24002b8_3.verbs ≠ [] ∧ e.scope check_065fd24002b8_3.context = .yes ∧
      e.sameSubject check_065fd24002b8_3.subject = .yes ∧
      ∀ v ∈ check_065fd24002b8_3.verbs, e.measure v check_065fd24002b8_3.subject = .yes) ∧
    review check_065fd24002b8_3 {e with outcome := f} = ((review check_065fd24002b8_3 e).1, f check_065fd24002b8_3.subject) :=
  ⟨recorded_iff check_065fd24002b8_3 e, outcome_independent check_065fd24002b8_3 e f⟩
example : tests check_065fd24002b8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第十六条（节选）　采取综合措施，开展除四害（老鼠、苍蝇、蚊子和蟑螂）活动，减轻危害。
制度和政策行动的记录与成效分核
-/
def check_75633743746a_16 : Rule :=
  ⟨"采取综合措施，", ["开展"], "除四害（老鼠、苍蝇、蚊子和蟑螂）活动，减轻危害"⟩
theorem rule_75633743746a_16 (e : Evidence) (f : String → Fact) :
    ((review check_75633743746a_16 e).1 = .recorded ↔
      check_75633743746a_16.verbs ≠ [] ∧ e.scope check_75633743746a_16.context = .yes ∧
      e.sameSubject check_75633743746a_16.subject = .yes ∧
      ∀ v ∈ check_75633743746a_16.verbs, e.measure v check_75633743746a_16.subject = .yes) ∧
    review check_75633743746a_16 {e with outcome := f} = ((review check_75633743746a_16 e).1, f check_75633743746a_16.subject) :=
  ⟨recorded_iff check_75633743746a_16 e, outcome_independent check_75633743746a_16 e f⟩
example : tests check_75633743746a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第三条（节选）　物业管理坚持党建引领、业主自治、政府监管、多方参与、协商共建、科技支撑，建立健全街道（乡镇）、社区（村）党组织领导下居（村）民委员会、业主委员会或者物业管理委员会、物业服务人等共同参与的协调运行机制。
制度和政策行动的记录与成效分核
-/
def check_6294190bf7d2_3 : Rule :=
  ⟨"物业管理", ["坚持"], "党建引领、业主自治、政府监管、多方参与、协商共建、科技支撑，建立健全街道（乡镇）、社区（村）党组织领导下居（村）民委员会、业主委员会或者物业管理委员会、物业服务人等共同参与的协调运行机制"⟩
theorem rule_6294190bf7d2_3 (e : Evidence) (f : String → Fact) :
    ((review check_6294190bf7d2_3 e).1 = .recorded ↔
      check_6294190bf7d2_3.verbs ≠ [] ∧ e.scope check_6294190bf7d2_3.context = .yes ∧
      e.sameSubject check_6294190bf7d2_3.subject = .yes ∧
      ∀ v ∈ check_6294190bf7d2_3.verbs, e.measure v check_6294190bf7d2_3.subject = .yes) ∧
    review check_6294190bf7d2_3 {e with outcome := f} = ((review check_6294190bf7d2_3 e).1, f check_6294190bf7d2_3.subject) :=
  ⟨recorded_iff check_6294190bf7d2_3 e, outcome_independent check_6294190bf7d2_3 e f⟩
example : tests check_6294190bf7d2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五十一条（节选）　健全科技成果转化机制，促进节能环保、循环经济等先进技术推广应用。
制度和政策行动的记录与成效分核
-/
def check_7dcdcdea39ef_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "科技成果转化机制，促进节能环保、循环经济等先进技术推广应用"⟩
theorem rule_7dcdcdea39ef_51 (e : Evidence) (f : String → Fact) :
    ((review check_7dcdcdea39ef_51 e).1 = .recorded ↔
      check_7dcdcdea39ef_51.verbs ≠ [] ∧ e.scope check_7dcdcdea39ef_51.context = .yes ∧
      e.sameSubject check_7dcdcdea39ef_51.subject = .yes ∧
      ∀ v ∈ check_7dcdcdea39ef_51.verbs, e.measure v check_7dcdcdea39ef_51.subject = .yes) ∧
    review check_7dcdcdea39ef_51 {e with outcome := f} = ((review check_7dcdcdea39ef_51 e).1, f check_7dcdcdea39ef_51.subject) :=
  ⟨recorded_iff check_7dcdcdea39ef_51 e, outcome_independent check_7dcdcdea39ef_51 e f⟩
example : tests check_7dcdcdea39ef_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第三条（节选）　生态环境保护坚持中国共产党的领导，贯彻习近平生态文明思想，树立尊重自然、顺应自然、保护自然的生态文明理念，坚持良好生态环境是最普惠的民生福祉，完善落实绿水青山就是金山银山理念的体制机制，坚持用最严格制度最严密法治保护生态环境。
制度和政策行动的记录与成效分核
-/
def check_99ecb89ee271_3 : Rule :=
  ⟨"生态环境保护", ["坚持"], "中国共产党的领导，贯彻习近平生态文明思想，树立尊重自然、顺应自然、保护自然的生态文明理念，坚持良好生态环境是最普惠的民生福祉，完善落实绿水青山就是金山银山理念的体制机制，坚持用最严格制度最严密法治保护生态环境"⟩
theorem rule_99ecb89ee271_3 (e : Evidence) (f : String → Fact) :
    ((review check_99ecb89ee271_3 e).1 = .recorded ↔
      check_99ecb89ee271_3.verbs ≠ [] ∧ e.scope check_99ecb89ee271_3.context = .yes ∧
      e.sameSubject check_99ecb89ee271_3.subject = .yes ∧
      ∀ v ∈ check_99ecb89ee271_3.verbs, e.measure v check_99ecb89ee271_3.subject = .yes) ∧
    review check_99ecb89ee271_3 {e with outcome := f} = ((review check_99ecb89ee271_3 e).1, f check_99ecb89ee271_3.subject) :=
  ⟨recorded_iff check_99ecb89ee271_3 e, outcome_independent check_99ecb89ee271_3 e f⟩
example : tests check_99ecb89ee271_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第六条（节选）　鼓励引导畜禽养殖、屠宰、加工、配送、销售一体化发展，推行标准化屠宰、信息化溯源管理，支持建设冷链流通和配送体系。
制度和政策行动的记录与成效分核
-/
def check_a05095de9da9_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "引导畜禽养殖、屠宰、加工、配送、销售一体化发展，推行标准化屠宰、信息化溯源管理，支持建设冷链流通和配送体系"⟩
theorem rule_a05095de9da9_6 (e : Evidence) (f : String → Fact) :
    ((review check_a05095de9da9_6 e).1 = .recorded ↔
      check_a05095de9da9_6.verbs ≠ [] ∧ e.scope check_a05095de9da9_6.context = .yes ∧
      e.sameSubject check_a05095de9da9_6.subject = .yes ∧
      ∀ v ∈ check_a05095de9da9_6.verbs, e.measure v check_a05095de9da9_6.subject = .yes) ∧
    review check_a05095de9da9_6 {e with outcome := f} = ((review check_a05095de9da9_6 e).1, f check_a05095de9da9_6.subject) :=
  ⟨recorded_iff check_a05095de9da9_6 e, outcome_independent check_a05095de9da9_6 e f⟩
example : tests check_a05095de9da9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三条（节选）　禁毒是全社会的共同责任，实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_e776f1680922_3 : Rule :=
  ⟨"禁毒是全社会的共同责任，", ["实行"], "政府统一领导，有关部门各负其责，社会广泛参与的工作机制"⟩
theorem rule_e776f1680922_3 (e : Evidence) (f : String → Fact) :
    ((review check_e776f1680922_3 e).1 = .recorded ↔
      check_e776f1680922_3.verbs ≠ [] ∧ e.scope check_e776f1680922_3.context = .yes ∧
      e.sameSubject check_e776f1680922_3.subject = .yes ∧
      ∀ v ∈ check_e776f1680922_3.verbs, e.measure v check_e776f1680922_3.subject = .yes) ∧
    review check_e776f1680922_3 {e with outcome := f} = ((review check_e776f1680922_3 e).1, f check_e776f1680922_3.subject) :=
  ⟨recorded_iff check_e776f1680922_3 e, outcome_independent check_e776f1680922_3 e f⟩
example : tests check_e776f1680922_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第三条（节选）　精神卫生工作坚持预防为主的方针，遵循预防、治疗、照护和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理制度。
制度和政策行动的记录与成效分核
-/
def check_5022c4c628c6_3 : Rule :=
  ⟨"精神卫生工作", ["坚持"], "预防为主的方针，遵循预防、治疗、照护和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理制度"⟩
theorem rule_5022c4c628c6_3 (e : Evidence) (f : String → Fact) :
    ((review check_5022c4c628c6_3 e).1 = .recorded ↔
      check_5022c4c628c6_3.verbs ≠ [] ∧ e.scope check_5022c4c628c6_3.context = .yes ∧
      e.sameSubject check_5022c4c628c6_3.subject = .yes ∧
      ∀ v ∈ check_5022c4c628c6_3.verbs, e.measure v check_5022c4c628c6_3.subject = .yes) ∧
    review check_5022c4c628c6_3 {e with outcome := f} = ((review check_5022c4c628c6_3 e).1, f check_5022c4c628c6_3.subject) :=
  ⟨recorded_iff check_5022c4c628c6_3 e, outcome_independent check_5022c4c628c6_3 e f⟩
example : tests check_5022c4c628c6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第五条（节选）　加强同香港、澳门特别行政区红十字会和台湾地区红十字组织之间的往来。
制度和政策行动的记录与成效分核
-/
def check_3f23b75b7416_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "同香港、澳门特别行政区红十字会和台湾地区红十字组织之间的往来"⟩
theorem rule_3f23b75b7416_5 (e : Evidence) (f : String → Fact) :
    ((review check_3f23b75b7416_5 e).1 = .recorded ↔
      check_3f23b75b7416_5.verbs ≠ [] ∧ e.scope check_3f23b75b7416_5.context = .yes ∧
      e.sameSubject check_3f23b75b7416_5.subject = .yes ∧
      ∀ v ∈ check_3f23b75b7416_5.verbs, e.measure v check_3f23b75b7416_5.subject = .yes) ∧
    review check_3f23b75b7416_5 {e with outcome := f} = ((review check_3f23b75b7416_5 e).1, f check_3f23b75b7416_5.subject) :=
  ⟨recorded_iff check_3f23b75b7416_5 e, outcome_independent check_3f23b75b7416_5 e f⟩
example : tests check_3f23b75b7416_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第二十四条（节选）　坚持把红色资源作为坚定理想信念的生动教材，开展中共党史学习教育以及新中国史、改革开放史、社会主义发展史和中华民族发展史宣传教育，实施革命文物保护传承利用工程，弘扬伟大建党精神，推动长征精神、遵义会议精神、改革开放精神、脱贫攻坚精神和新时代贵州精神等的研究阐释，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。
制度和政策行动的记录与成效分核
-/
def check_de3c6091d0b1_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "把红色资源作为坚定理想信念的生动教材，开展中共党史学习教育以及新中国史、改革开放史、社会主义发展史和中华民族发展史宣传教育，实施革命文物保护传承利用工程，弘扬伟大建党精神，推动长征精神、遵义会议精神、改革开放精神、脱贫攻坚精神和新时代贵州精神等的研究阐释，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用"⟩
theorem rule_de3c6091d0b1_24 (e : Evidence) (f : String → Fact) :
    ((review check_de3c6091d0b1_24 e).1 = .recorded ↔
      check_de3c6091d0b1_24.verbs ≠ [] ∧ e.scope check_de3c6091d0b1_24.context = .yes ∧
      e.sameSubject check_de3c6091d0b1_24.subject = .yes ∧
      ∀ v ∈ check_de3c6091d0b1_24.verbs, e.measure v check_de3c6091d0b1_24.subject = .yes) ∧
    review check_de3c6091d0b1_24 {e with outcome := f} = ((review check_de3c6091d0b1_24 e).1, f check_de3c6091d0b1_24.subject) :=
  ⟨recorded_iff check_de3c6091d0b1_24 e, outcome_independent check_de3c6091d0b1_24 e f⟩
example : tests check_de3c6091d0b1_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十九条（节选）　园林绿化工程设计和施工单位由省建设行政部门实行资格认证，其资格等级证书由省建设行政部门审批。
制度和政策行动的记录与成效分核
-/
def check_e9f8a6ff89a5_19 : Rule :=
  ⟨"园林绿化工程设计和施工单位由省建设行政部门", ["实行"], "资格认证，其资格等级证书由省建设行政部门审批"⟩
theorem rule_e9f8a6ff89a5_19 (e : Evidence) (f : String → Fact) :
    ((review check_e9f8a6ff89a5_19 e).1 = .recorded ↔
      check_e9f8a6ff89a5_19.verbs ≠ [] ∧ e.scope check_e9f8a6ff89a5_19.context = .yes ∧
      e.sameSubject check_e9f8a6ff89a5_19.subject = .yes ∧
      ∀ v ∈ check_e9f8a6ff89a5_19.verbs, e.measure v check_e9f8a6ff89a5_19.subject = .yes) ∧
    review check_e9f8a6ff89a5_19 {e with outcome := f} = ((review check_e9f8a6ff89a5_19 e).1, f check_e9f8a6ff89a5_19.subject) :=
  ⟨recorded_iff check_e9f8a6ff89a5_19 e, outcome_independent check_e9f8a6ff89a5_19 e f⟩
example : tests check_e9f8a6ff89a5_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第三条（节选）　老年教育坚持党委领导、政府主导、社会参与、开放共享、公益普惠的原则，增进老年人身心健康，提高老年人思想道德素质和科学文化素养。
制度和政策行动的记录与成效分核
-/
def check_ea27cbe79a97_3 : Rule :=
  ⟨"老年教育", ["坚持"], "党委领导、政府主导、社会参与、开放共享、公益普惠的原则，增进老年人身心健康，提高老年人思想道德素质和科学文化素养"⟩
theorem rule_ea27cbe79a97_3 (e : Evidence) (f : String → Fact) :
    ((review check_ea27cbe79a97_3 e).1 = .recorded ↔
      check_ea27cbe79a97_3.verbs ≠ [] ∧ e.scope check_ea27cbe79a97_3.context = .yes ∧
      e.sameSubject check_ea27cbe79a97_3.subject = .yes ∧
      ∀ v ∈ check_ea27cbe79a97_3.verbs, e.measure v check_ea27cbe79a97_3.subject = .yes) ∧
    review check_ea27cbe79a97_3 {e with outcome := f} = ((review check_ea27cbe79a97_3 e).1, f check_ea27cbe79a97_3.subject) :=
  ⟨recorded_iff check_ea27cbe79a97_3 e, outcome_independent check_ea27cbe79a97_3 e f⟩
example : tests check_ea27cbe79a97_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四条（节选）　节能工作遵循统筹兼顾、政府引导、市场调节、技术推进和全社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_ff441e9bcb99_4 : Rule :=
  ⟨"节能工作", ["遵循"], "统筹兼顾、政府引导、市场调节、技术推进和全社会参与的原则"⟩
theorem rule_ff441e9bcb99_4 (e : Evidence) (f : String → Fact) :
    ((review check_ff441e9bcb99_4 e).1 = .recorded ↔
      check_ff441e9bcb99_4.verbs ≠ [] ∧ e.scope check_ff441e9bcb99_4.context = .yes ∧
      e.sameSubject check_ff441e9bcb99_4.subject = .yes ∧
      ∀ v ∈ check_ff441e9bcb99_4.verbs, e.measure v check_ff441e9bcb99_4.subject = .yes) ∧
    review check_ff441e9bcb99_4 {e with outcome := f} = ((review check_ff441e9bcb99_4 e).1, f check_ff441e9bcb99_4.subject) :=
  ⟨recorded_iff check_ff441e9bcb99_4 e, outcome_independent check_ff441e9bcb99_4 e f⟩
example : tests check_ff441e9bcb99_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十七条（节选）　固定资产投资项目节能评估按照项目设计年综合能源消费总量实行分类管理。
制度和政策行动的记录与成效分核
-/
def check_ff441e9bcb99_17 : Rule :=
  ⟨"固定资产投资项目节能评估按照项目设计年综合能源消费总量", ["实行"], "分类管理"⟩
theorem rule_ff441e9bcb99_17 (e : Evidence) (f : String → Fact) :
    ((review check_ff441e9bcb99_17 e).1 = .recorded ↔
      check_ff441e9bcb99_17.verbs ≠ [] ∧ e.scope check_ff441e9bcb99_17.context = .yes ∧
      e.sameSubject check_ff441e9bcb99_17.subject = .yes ∧
      ∀ v ∈ check_ff441e9bcb99_17.verbs, e.measure v check_ff441e9bcb99_17.subject = .yes) ∧
    review check_ff441e9bcb99_17 {e with outcome := f} = ((review check_ff441e9bcb99_17 e).1, f check_ff441e9bcb99_17.subject) :=
  ⟨recorded_iff check_ff441e9bcb99_17 e, outcome_independent check_ff441e9bcb99_17 e f⟩
example : tests check_ff441e9bcb99_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三条（节选）　茶产业发展坚持生态优先、绿色发展，政府推动、企业主体，品牌引领、市场主导，科技支撑、质量保障的原则，实现经济效益、社会效益和生态效益的统一。
制度和政策行动的记录与成效分核
-/
def check_4d625032bfb3_3 : Rule :=
  ⟨"茶产业发展", ["坚持"], "生态优先、绿色发展，政府推动、企业主体，品牌引领、市场主导，科技支撑、质量保障的原则，实现经济效益、社会效益和生态效益的统一"⟩
theorem rule_4d625032bfb3_3 (e : Evidence) (f : String → Fact) :
    ((review check_4d625032bfb3_3 e).1 = .recorded ↔
      check_4d625032bfb3_3.verbs ≠ [] ∧ e.scope check_4d625032bfb3_3.context = .yes ∧
      e.sameSubject check_4d625032bfb3_3.subject = .yes ∧
      ∀ v ∈ check_4d625032bfb3_3.verbs, e.measure v check_4d625032bfb3_3.subject = .yes) ∧
    review check_4d625032bfb3_3 {e with outcome := f} = ((review check_4d625032bfb3_3 e).1, f check_4d625032bfb3_3.subject) :=
  ⟨recorded_iff check_4d625032bfb3_3 e, outcome_independent check_4d625032bfb3_3 e f⟩
example : tests check_4d625032bfb3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第三条（节选）　街道人大工委坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，坚持依法履行职责。
制度和政策行动的记录与成效分核
-/
def check_50b3d0a9dc2a_3 : Rule :=
  ⟨"街道人大工委", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，坚持依法履行职责"⟩
theorem rule_50b3d0a9dc2a_3 (e : Evidence) (f : String → Fact) :
    ((review check_50b3d0a9dc2a_3 e).1 = .recorded ↔
      check_50b3d0a9dc2a_3.verbs ≠ [] ∧ e.scope check_50b3d0a9dc2a_3.context = .yes ∧
      e.sameSubject check_50b3d0a9dc2a_3.subject = .yes ∧
      ∀ v ∈ check_50b3d0a9dc2a_3.verbs, e.measure v check_50b3d0a9dc2a_3.subject = .yes) ∧
    review check_50b3d0a9dc2a_3 {e with outcome := f} = ((review check_50b3d0a9dc2a_3 e).1, f check_50b3d0a9dc2a_3.subject) :=
  ⟨recorded_iff check_50b3d0a9dc2a_3 e, outcome_independent check_50b3d0a9dc2a_3 e f⟩
example : tests check_50b3d0a9dc2a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第四条（节选）　对见义勇为人员的奖励和保护，坚持公开、公平和公正，政府主导与社会参与相结合，精神鼓励与物质奖励相结合，抚恤优待与社会保障相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_fd11b7e61055_4 : Rule :=
  ⟨"对见义勇为人员的奖励和保护，", ["坚持"], "公开、公平和公正，政府主导与社会参与相结合，精神鼓励与物质奖励相结合，抚恤优待与社会保障相结合的原则"⟩
theorem rule_fd11b7e61055_4 (e : Evidence) (f : String → Fact) :
    ((review check_fd11b7e61055_4 e).1 = .recorded ↔
      check_fd11b7e61055_4.verbs ≠ [] ∧ e.scope check_fd11b7e61055_4.context = .yes ∧
      e.sameSubject check_fd11b7e61055_4.subject = .yes ∧
      ∀ v ∈ check_fd11b7e61055_4.verbs, e.measure v check_fd11b7e61055_4.subject = .yes) ∧
    review check_fd11b7e61055_4 {e with outcome := f} = ((review check_fd11b7e61055_4 e).1, f check_fd11b7e61055_4.subject) :=
  ⟨recorded_iff check_fd11b7e61055_4 e, outcome_independent check_fd11b7e61055_4 e f⟩
example : tests check_fd11b7e61055_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七条（节选）　赤水河流域依法实行河长制、湖长制，分级分段组织领导本行政区域内江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
制度和政策行动的记录与成效分核
-/
def check_346715be7abf_7 : Rule :=
  ⟨"赤水河流域依法", ["实行"], "河长制、湖长制，分级分段组织领导本行政区域内江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_346715be7abf_7 (e : Evidence) (f : String → Fact) :
    ((review check_346715be7abf_7 e).1 = .recorded ↔
      check_346715be7abf_7.verbs ≠ [] ∧ e.scope check_346715be7abf_7.context = .yes ∧
      e.sameSubject check_346715be7abf_7.subject = .yes ∧
      ∀ v ∈ check_346715be7abf_7.verbs, e.measure v check_346715be7abf_7.subject = .yes) ∧
    review check_346715be7abf_7 {e with outcome := f} = ((review check_346715be7abf_7 e).1, f check_346715be7abf_7.subject) :=
  ⟨recorded_iff check_346715be7abf_7 e, outcome_independent check_346715be7abf_7 e f⟩
example : tests check_346715be7abf_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第五十五条（节选）　赤水河流域旅游资源的开发利用实行政府主导、社会参与、市场运作的原则，鼓励投资开发赤水河流域旅游业；
制度和政策行动的记录与成效分核
-/
def check_346715be7abf_55 : Rule :=
  ⟨"赤水河流域旅游资源的开发利用", ["实行"], "政府主导、社会参与、市场运作的原则，鼓励投资开发赤水河流域旅游业"⟩
theorem rule_346715be7abf_55 (e : Evidence) (f : String → Fact) :
    ((review check_346715be7abf_55 e).1 = .recorded ↔
      check_346715be7abf_55.verbs ≠ [] ∧ e.scope check_346715be7abf_55.context = .yes ∧
      e.sameSubject check_346715be7abf_55.subject = .yes ∧
      ∀ v ∈ check_346715be7abf_55.verbs, e.measure v check_346715be7abf_55.subject = .yes) ∧
    review check_346715be7abf_55 {e with outcome := f} = ((review check_346715be7abf_55 e).1, f check_346715be7abf_55.subject) :=
  ⟨recorded_iff check_346715be7abf_55 e, outcome_independent check_346715be7abf_55 e f⟩
example : tests check_346715be7abf_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第六十九条（节选）　统筹推进城乡生活垃圾、生活污水收集和处理设施建设，提高收集和处理能力；
制度和政策行动的记录与成效分核
-/
def check_346715be7abf_69 : Rule :=
  ⟨"统筹", ["推进"], "城乡生活垃圾、生活污水收集和处理设施建设，提高收集和处理能力"⟩
theorem rule_346715be7abf_69 (e : Evidence) (f : String → Fact) :
    ((review check_346715be7abf_69 e).1 = .recorded ↔
      check_346715be7abf_69.verbs ≠ [] ∧ e.scope check_346715be7abf_69.context = .yes ∧
      e.sameSubject check_346715be7abf_69.subject = .yes ∧
      ∀ v ∈ check_346715be7abf_69.verbs, e.measure v check_346715be7abf_69.subject = .yes) ∧
    review check_346715be7abf_69 {e with outcome := f} = ((review check_346715be7abf_69 e).1, f check_346715be7abf_69.subject) :=
  ⟨recorded_iff check_346715be7abf_69 e, outcome_independent check_346715be7abf_69 e f⟩
example : tests check_346715be7abf_69 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第二十四条（节选）　政府鼓励建立地震灾害救援志愿者队伍。
制度和政策行动的记录与成效分核
-/
def check_b1002372d816_24 : Rule :=
  ⟨"政府", ["鼓励"], "建立地震灾害救援志愿者队伍"⟩
theorem rule_b1002372d816_24 (e : Evidence) (f : String → Fact) :
    ((review check_b1002372d816_24 e).1 = .recorded ↔
      check_b1002372d816_24.verbs ≠ [] ∧ e.scope check_b1002372d816_24.context = .yes ∧
      e.sameSubject check_b1002372d816_24.subject = .yes ∧
      ∀ v ∈ check_b1002372d816_24.verbs, e.measure v check_b1002372d816_24.subject = .yes) ∧
    review check_b1002372d816_24 {e with outcome := f} = ((review check_b1002372d816_24 e).1, f check_b1002372d816_24.subject) :=
  ⟨recorded_iff check_b1002372d816_24 e, outcome_independent check_b1002372d816_24 e f⟩
example : tests check_b1002372d816_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
