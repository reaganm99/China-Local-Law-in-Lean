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
第六条（节选）　本市加强中医药服务体系建设，完善相关规划，合理配置中医药服务资源，健全中医药服务网络，建立以市级中医医疗机构为龙头，区级中医医疗机构和其他医疗机构中医科室为骨干，社区卫生服务机构为基础，社会力量举办的中医医疗机构为有机组成部分，融预防保健、疾病治疗和康复为一体的中医药服务体系，提供覆盖全民和全生命周期的中医药服务。
制度和政策行动的记录与成效分核
-/
def check_081afdb5775d_6 : Rule :=
  ⟨"本市", ["加强"], "中医药服务体系建设，完善相关规划，合理配置中医药服务资源，健全中医药服务网络，建立以市级中医医疗机构为龙头，区级中医医疗机构和其他医疗机构中医科室为骨干，社区卫生服务机构为基础，社会力量举办的中医医疗机构为有机组成部分，融预防保健、疾病治疗和康复为一体的中医药服务体系，提供覆盖全民和全生命周期的中医药服务"⟩
theorem rule_081afdb5775d_6 (e : Evidence) (f : String → Fact) :
    ((review check_081afdb5775d_6 e).1 = .recorded ↔
      check_081afdb5775d_6.verbs ≠ [] ∧ e.scope check_081afdb5775d_6.context = .yes ∧
      e.sameSubject check_081afdb5775d_6.subject = .yes ∧
      ∀ v ∈ check_081afdb5775d_6.verbs, e.measure v check_081afdb5775d_6.subject = .yes) ∧
    review check_081afdb5775d_6 {e with outcome := f} = ((review check_081afdb5775d_6 e).1, f check_081afdb5775d_6.subject) :=
  ⟨recorded_iff check_081afdb5775d_6 e, outcome_independent check_081afdb5775d_6 e f⟩
example : tests check_081afdb5775d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第七条（节选）　本市根据中医药事业发展需要，建立中医药院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终，规模适宜、专业和结构合理的中医药人才培养体系。
制度和政策行动的记录与成效分核
-/
def check_081afdb5775d_7 : Rule :=
  ⟨"本市根据中医药事业发展需要，", ["建立"], "中医药院校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终，规模适宜、专业和结构合理的中医药人才培养体系"⟩
theorem rule_081afdb5775d_7 (e : Evidence) (f : String → Fact) :
    ((review check_081afdb5775d_7 e).1 = .recorded ↔
      check_081afdb5775d_7.verbs ≠ [] ∧ e.scope check_081afdb5775d_7.context = .yes ∧
      e.sameSubject check_081afdb5775d_7.subject = .yes ∧
      ∀ v ∈ check_081afdb5775d_7.verbs, e.measure v check_081afdb5775d_7.subject = .yes) ∧
    review check_081afdb5775d_7 {e with outcome := f} = ((review check_081afdb5775d_7 e).1, f check_081afdb5775d_7.subject) :=
  ⟨recorded_iff check_081afdb5775d_7 e, outcome_independent check_081afdb5775d_7 e f⟩
example : tests check_081afdb5775d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十七条（节选）　广播电台、电视台、报刊和互联网站等媒体对产品质量实行社会监督，向消费者介绍产品质量知识，宣传有关产品质量监督管理的法律、法规，揭露和批评产品生产、销售、检验中的违法行为。
制度和政策行动的记录与成效分核
-/
def check_2515c7d45b79_37 : Rule :=
  ⟨"广播电台、电视台、报刊和互联网站等媒体对产品质量", ["实行"], "社会监督，向消费者介绍产品质量知识，宣传有关产品质量监督管理的法律、法规，揭露和批评产品生产、销售、检验中的违法行为"⟩
theorem rule_2515c7d45b79_37 (e : Evidence) (f : String → Fact) :
    ((review check_2515c7d45b79_37 e).1 = .recorded ↔
      check_2515c7d45b79_37.verbs ≠ [] ∧ e.scope check_2515c7d45b79_37.context = .yes ∧
      e.sameSubject check_2515c7d45b79_37.subject = .yes ∧
      ∀ v ∈ check_2515c7d45b79_37.verbs, e.measure v check_2515c7d45b79_37.subject = .yes) ∧
    review check_2515c7d45b79_37 {e with outcome := f} = ((review check_2515c7d45b79_37 e).1, f check_2515c7d45b79_37.subject) :=
  ⟨recorded_iff check_2515c7d45b79_37 e, outcome_independent check_2515c7d45b79_37 e f⟩
example : tests check_2515c7d45b79_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第三十二条（节选）　公民实行计划生育手术，享受国家规定的休假及其待遇。
制度和政策行动的记录与成效分核
-/
def check_638d23623fa4_32 : Rule :=
  ⟨"公民", ["实行"], "计划生育手术，享受国家规定的休假及其待遇"⟩
theorem rule_638d23623fa4_32 (e : Evidence) (f : String → Fact) :
    ((review check_638d23623fa4_32 e).1 = .recorded ↔
      check_638d23623fa4_32.verbs ≠ [] ∧ e.scope check_638d23623fa4_32.context = .yes ∧
      e.sameSubject check_638d23623fa4_32.subject = .yes ∧
      ∀ v ∈ check_638d23623fa4_32.verbs, e.measure v check_638d23623fa4_32.subject = .yes) ∧
    review check_638d23623fa4_32 {e with outcome := f} = ((review check_638d23623fa4_32 e).1, f check_638d23623fa4_32.subject) :=
  ⟨recorded_iff check_638d23623fa4_32 e, outcome_independent check_638d23623fa4_32 e f⟩
example : tests check_638d23623fa4_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第三十三条（节选）　实行计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务。
制度和政策行动的记录与成效分核
-/
def check_638d23623fa4_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务"⟩
theorem rule_638d23623fa4_33 (e : Evidence) (f : String → Fact) :
    ((review check_638d23623fa4_33 e).1 = .recorded ↔
      check_638d23623fa4_33.verbs ≠ [] ∧ e.scope check_638d23623fa4_33.context = .yes ∧
      e.sameSubject check_638d23623fa4_33.subject = .yes ∧
      ∀ v ∈ check_638d23623fa4_33.verbs, e.measure v check_638d23623fa4_33.subject = .yes) ∧
    review check_638d23623fa4_33 {e with outcome := f} = ((review check_638d23623fa4_33 e).1, f check_638d23623fa4_33.subject) :=
  ⟨recorded_iff check_638d23623fa4_33 e, outcome_independent check_638d23623fa4_33 e f⟩
example : tests check_638d23623fa4_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第三条（节选）　主任会议坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，依照法定职责和法定程序举行会议、开展工作。
制度和政策行动的记录与成效分核
-/
def check_b6d160302ee2_3 : Rule :=
  ⟨"主任会议", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，依照法定职责和法定程序举行会议、开展工作"⟩
theorem rule_b6d160302ee2_3 (e : Evidence) (f : String → Fact) :
    ((review check_b6d160302ee2_3 e).1 = .recorded ↔
      check_b6d160302ee2_3.verbs ≠ [] ∧ e.scope check_b6d160302ee2_3.context = .yes ∧
      e.sameSubject check_b6d160302ee2_3.subject = .yes ∧
      ∀ v ∈ check_b6d160302ee2_3.verbs, e.measure v check_b6d160302ee2_3.subject = .yes) ∧
    review check_b6d160302ee2_3 {e with outcome := f} = ((review check_b6d160302ee2_3 e).1, f check_b6d160302ee2_3.subject) :=
  ⟨recorded_iff check_b6d160302ee2_3 e, outcome_independent check_b6d160302ee2_3 e f⟩
example : tests check_b6d160302ee2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十六条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员提供安全便利的服务保障。
制度和政策行动的记录与成效分核
-/
def check_38835c5162f5_16 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员提供安全便利的服务保障"⟩
theorem rule_38835c5162f5_16 (e : Evidence) (f : String → Fact) :
    ((review check_38835c5162f5_16 e).1 = .recorded ↔
      check_38835c5162f5_16.verbs ≠ [] ∧ e.scope check_38835c5162f5_16.context = .yes ∧
      e.sameSubject check_38835c5162f5_16.subject = .yes ∧
      ∀ v ∈ check_38835c5162f5_16.verbs, e.measure v check_38835c5162f5_16.subject = .yes) ∧
    review check_38835c5162f5_16 {e with outcome := f} = ((review check_38835c5162f5_16 e).1, f check_38835c5162f5_16.subject) :=
  ⟨recorded_iff check_38835c5162f5_16 e, outcome_independent check_38835c5162f5_16 e f⟩
example : tests check_38835c5162f5_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十七条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_7de648ef3620_27 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_7de648ef3620_27 (e : Evidence) (f : String → Fact) :
    ((review check_7de648ef3620_27 e).1 = .recorded ↔
      check_7de648ef3620_27.verbs ≠ [] ∧ e.scope check_7de648ef3620_27.context = .yes ∧
      e.sameSubject check_7de648ef3620_27.subject = .yes ∧
      ∀ v ∈ check_7de648ef3620_27.verbs, e.measure v check_7de648ef3620_27.subject = .yes) ∧
    review check_7de648ef3620_27 {e with outcome := f} = ((review check_7de648ef3620_27 e).1, f check_7de648ef3620_27.subject) :=
  ⟨recorded_iff check_7de648ef3620_27 e, outcome_independent check_7de648ef3620_27 e f⟩
example : tests check_7de648ef3620_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三条（节选）　价格管理实行间接管理为主，直接管理为辅，促进公开、公平、合法、正当的价格竞争，建立在政府调控下的主要由市场形成价格的机制。
制度和政策行动的记录与成效分核
-/
def check_af5ba4684db7_3 : Rule :=
  ⟨"价格管理", ["实行"], "间接管理为主，直接管理为辅，促进公开、公平、合法、正当的价格竞争，建立在政府调控下的主要由市场形成价格的机制"⟩
theorem rule_af5ba4684db7_3 (e : Evidence) (f : String → Fact) :
    ((review check_af5ba4684db7_3 e).1 = .recorded ↔
      check_af5ba4684db7_3.verbs ≠ [] ∧ e.scope check_af5ba4684db7_3.context = .yes ∧
      e.sameSubject check_af5ba4684db7_3.subject = .yes ∧
      ∀ v ∈ check_af5ba4684db7_3.verbs, e.measure v check_af5ba4684db7_3.subject = .yes) ∧
    review check_af5ba4684db7_3 {e with outcome := f} = ((review check_af5ba4684db7_3 e).1, f check_af5ba4684db7_3.subject) :=
  ⟨recorded_iff check_af5ba4684db7_3 e, outcome_independent check_af5ba4684db7_3 e f⟩
example : tests check_af5ba4684db7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第六条（节选）　推进政务服务“跨省通办”，优化事项业务规则和办事流程，加强数据资源共享和电子证照互认，推动“一件事”集成服务，提升长江三角洲区域整体营商环境水平。
制度和政策行动的记录与成效分核
-/
def check_9f983cac7d49_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "政务服务“跨省通办”，优化事项业务规则和办事流程，加强数据资源共享和电子证照互认，推动“一件事”集成服务，提升长江三角洲区域整体营商环境水平"⟩
theorem rule_9f983cac7d49_6 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_6 e).1 = .recorded ↔
      check_9f983cac7d49_6.verbs ≠ [] ∧ e.scope check_9f983cac7d49_6.context = .yes ∧
      e.sameSubject check_9f983cac7d49_6.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_6.verbs, e.measure v check_9f983cac7d49_6.subject = .yes) ∧
    review check_9f983cac7d49_6 {e with outcome := f} = ((review check_9f983cac7d49_6 e).1, f check_9f983cac7d49_6.subject) :=
  ⟨recorded_iff check_9f983cac7d49_6 e, outcome_independent check_9f983cac7d49_6 e f⟩
example : tests check_9f983cac7d49_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十四条（节选）　发生突发事件的，市、区人民政府根据遭受突发事件影响的企业等经营主体损失情况，制定救助、补偿、补贴、减免或者安置等工作计划并组织实施。
制度和政策行动的记录与成效分核
-/
def check_9f983cac7d49_24 : Rule :=
  ⟨"发生突发事件的，市、区人民政府根据遭受突发事件影响的企业等经营主体损失情况，", ["制定"], "救助、补偿、补贴、减免或者安置等工作计划并组织实施"⟩
theorem rule_9f983cac7d49_24 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_24 e).1 = .recorded ↔
      check_9f983cac7d49_24.verbs ≠ [] ∧ e.scope check_9f983cac7d49_24.context = .yes ∧
      e.sameSubject check_9f983cac7d49_24.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_24.verbs, e.measure v check_9f983cac7d49_24.subject = .yes) ∧
    review check_9f983cac7d49_24 {e with outcome := f} = ((review check_9f983cac7d49_24 e).1, f check_9f983cac7d49_24.subject) :=
  ⟨recorded_iff check_9f983cac7d49_24 e, outcome_independent check_9f983cac7d49_24 e f⟩
example : tests check_9f983cac7d49_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三条（节选）　本市践行人民城市重要理念，坚持房子是用来住的、不是用来炒的定位，培育和发展住房租赁市场，推动形成管理有序、服务规范、租赁关系稳定的住房租赁体系，加快建立多主体供给、多渠道保障、租购并举的住房制度，满足居民多层次的居住需求。
制度和政策行动的记录与成效分核
-/
def check_c9246deba8e8_3 : Rule :=
  ⟨"本市践行人民城市重要理念，", ["坚持"], "房子是用来住的、不是用来炒的定位，培育和发展住房租赁市场，推动形成管理有序、服务规范、租赁关系稳定的住房租赁体系，加快建立多主体供给、多渠道保障、租购并举的住房制度，满足居民多层次的居住需求"⟩
theorem rule_c9246deba8e8_3 (e : Evidence) (f : String → Fact) :
    ((review check_c9246deba8e8_3 e).1 = .recorded ↔
      check_c9246deba8e8_3.verbs ≠ [] ∧ e.scope check_c9246deba8e8_3.context = .yes ∧
      e.sameSubject check_c9246deba8e8_3.subject = .yes ∧
      ∀ v ∈ check_c9246deba8e8_3.verbs, e.measure v check_c9246deba8e8_3.subject = .yes) ∧
    review check_c9246deba8e8_3 {e with outcome := f} = ((review check_c9246deba8e8_3 e).1, f check_c9246deba8e8_3.subject) :=
  ⟨recorded_iff check_c9246deba8e8_3 e, outcome_independent check_c9246deba8e8_3 e f⟩
example : tests check_c9246deba8e8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第十一条（节选）　本市依托“一网通办”“一网统管”平台，按照服务与管理相结合的原则，建立健全全市统一的住房租赁公共服务平台（以下简称住房租赁平台），充分运用信息化手段，推进数据共享，创新服务方式，提升管理效能。
制度和政策行动的记录与成效分核
-/
def check_c9246deba8e8_11 : Rule :=
  ⟨"本市依托“一网通办”“一网统管”平台，按照服务与管理相结合的原则，", ["建立健全"], "全市统一的住房租赁公共服务平台（以下简称住房租赁平台），充分运用信息化手段，推进数据共享，创新服务方式，提升管理效能"⟩
theorem rule_c9246deba8e8_11 (e : Evidence) (f : String → Fact) :
    ((review check_c9246deba8e8_11 e).1 = .recorded ↔
      check_c9246deba8e8_11.verbs ≠ [] ∧ e.scope check_c9246deba8e8_11.context = .yes ∧
      e.sameSubject check_c9246deba8e8_11.subject = .yes ∧
      ∀ v ∈ check_c9246deba8e8_11.verbs, e.measure v check_c9246deba8e8_11.subject = .yes) ∧
    review check_c9246deba8e8_11 {e with outcome := f} = ((review check_c9246deba8e8_11 e).1, f check_c9246deba8e8_11.subject) :=
  ⟨recorded_iff check_c9246deba8e8_11 e, outcome_independent check_c9246deba8e8_11 e f⟩
example : tests check_c9246deba8e8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三十四条（节选）　保障性租赁住房实行全装修，配备必要的基本生活设施，并充分考虑承租人需求特点，合理配置公共服务和商业服务设施，适当增加公共活动和共享空间。
制度和政策行动的记录与成效分核
-/
def check_c9246deba8e8_34 : Rule :=
  ⟨"保障性租赁住房", ["实行"], "全装修，配备必要的基本生活设施，并充分考虑承租人需求特点，合理配置公共服务和商业服务设施，适当增加公共活动和共享空间"⟩
theorem rule_c9246deba8e8_34 (e : Evidence) (f : String → Fact) :
    ((review check_c9246deba8e8_34 e).1 = .recorded ↔
      check_c9246deba8e8_34.verbs ≠ [] ∧ e.scope check_c9246deba8e8_34.context = .yes ∧
      e.sameSubject check_c9246deba8e8_34.subject = .yes ∧
      ∀ v ∈ check_c9246deba8e8_34.verbs, e.measure v check_c9246deba8e8_34.subject = .yes) ∧
    review check_c9246deba8e8_34 {e with outcome := f} = ((review check_c9246deba8e8_34 e).1, f check_c9246deba8e8_34.subject) :=
  ⟨recorded_iff check_c9246deba8e8_34 e, outcome_independent check_c9246deba8e8_34 e f⟩
example : tests check_c9246deba8e8_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二条（节选）　本市体育工作坚持中国共产党的领导，践行“人民城市”重要理念，落实全民健身战略，优先发展青少年和学校体育，促进竞技体育、体育赛事和体育产业高质量发展，提升市民身体素养和健康水平，增强体育综合实力和国际影响力，建设全球著名体育城市。
制度和政策行动的记录与成效分核
-/
def check_5ebc768aea75_2 : Rule :=
  ⟨"本市体育工作", ["坚持"], "中国共产党的领导，践行“人民城市”重要理念，落实全民健身战略，优先发展青少年和学校体育，促进竞技体育、体育赛事和体育产业高质量发展，提升市民身体素养和健康水平，增强体育综合实力和国际影响力，建设全球著名体育城市"⟩
theorem rule_5ebc768aea75_2 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_2 e).1 = .recorded ↔
      check_5ebc768aea75_2.verbs ≠ [] ∧ e.scope check_5ebc768aea75_2.context = .yes ∧
      e.sameSubject check_5ebc768aea75_2.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_2.verbs, e.measure v check_5ebc768aea75_2.subject = .yes) ∧
    review check_5ebc768aea75_2 {e with outcome := f} = ((review check_5ebc768aea75_2 e).1, f check_5ebc768aea75_2.subject) :=
  ⟨recorded_iff check_5ebc768aea75_2 e, outcome_independent check_5ebc768aea75_2 e f⟩
example : tests check_5ebc768aea75_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五十二条（节选）　本市根据需要合理预留体育公园建设空间，因地制宜发展体育公园，推动体育公园免费开放，满足市民体育健身需求。
制度和政策行动的记录与成效分核
-/
def check_5ebc768aea75_52 : Rule :=
  ⟨"本市根据需要合理预留体育公园建设空间，因地制宜发展体育公园，", ["推动"], "体育公园免费开放，满足市民体育健身需求"⟩
theorem rule_5ebc768aea75_52 (e : Evidence) (f : String → Fact) :
    ((review check_5ebc768aea75_52 e).1 = .recorded ↔
      check_5ebc768aea75_52.verbs ≠ [] ∧ e.scope check_5ebc768aea75_52.context = .yes ∧
      e.sameSubject check_5ebc768aea75_52.subject = .yes ∧
      ∀ v ∈ check_5ebc768aea75_52.verbs, e.measure v check_5ebc768aea75_52.subject = .yes) ∧
    review check_5ebc768aea75_52 {e with outcome := f} = ((review check_5ebc768aea75_52 e).1, f check_5ebc768aea75_52.subject) :=
  ⟨recorded_iff check_5ebc768aea75_52 e, outcome_independent check_5ebc768aea75_52 e f⟩
example : tests check_5ebc768aea75_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第六条（节选）　本市供水工作实行开发水源与计划用水、节约用水相结合，保障供水与确保水质相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_40a5d7374c2c_6 : Rule :=
  ⟨"本市供水工作", ["实行"], "开发水源与计划用水、节约用水相结合，保障供水与确保水质相结合的原则"⟩
theorem rule_40a5d7374c2c_6 (e : Evidence) (f : String → Fact) :
    ((review check_40a5d7374c2c_6 e).1 = .recorded ↔
      check_40a5d7374c2c_6.verbs ≠ [] ∧ e.scope check_40a5d7374c2c_6.context = .yes ∧
      e.sameSubject check_40a5d7374c2c_6.subject = .yes ∧
      ∀ v ∈ check_40a5d7374c2c_6.verbs, e.measure v check_40a5d7374c2c_6.subject = .yes) ∧
    review check_40a5d7374c2c_6 {e with outcome := f} = ((review check_40a5d7374c2c_6 e).1, f check_40a5d7374c2c_6.subject) :=
  ⟨recorded_iff check_40a5d7374c2c_6 e, outcome_independent check_40a5d7374c2c_6 e f⟩
example : tests check_40a5d7374c2c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十五条（节选）　本市各区设立医患纠纷、家事纠纷、消费纠纷、物业纠纷、交通事故纠纷、知识产权纠纷、劳动争议等专业人民调解组织，在区司法行政部门和有关行业主管部门的指导下，调解相关领域的矛盾纠纷。
制度和政策行动的记录与成效分核
-/
def check_6fc2556db1f8_15 : Rule :=
  ⟨"本市各区", ["设立"], "医患纠纷、家事纠纷、消费纠纷、物业纠纷、交通事故纠纷、知识产权纠纷、劳动争议等专业人民调解组织，在区司法行政部门和有关行业主管部门的指导下，调解相关领域的矛盾纠纷"⟩
theorem rule_6fc2556db1f8_15 (e : Evidence) (f : String → Fact) :
    ((review check_6fc2556db1f8_15 e).1 = .recorded ↔
      check_6fc2556db1f8_15.verbs ≠ [] ∧ e.scope check_6fc2556db1f8_15.context = .yes ∧
      e.sameSubject check_6fc2556db1f8_15.subject = .yes ∧
      ∀ v ∈ check_6fc2556db1f8_15.verbs, e.measure v check_6fc2556db1f8_15.subject = .yes) ∧
    review check_6fc2556db1f8_15 {e with outcome := f} = ((review check_6fc2556db1f8_15 e).1, f check_6fc2556db1f8_15.subject) :=
  ⟨recorded_iff check_6fc2556db1f8_15 e, outcome_independent check_6fc2556db1f8_15 e f⟩
example : tests check_6fc2556db1f8_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十六条（节选）　本市以重大科研基础设施共建共享为依托，推动长三角区域省市联合实施国家重大科研项目，共同开展核心技术攻关，提升重大创新策源能力。
制度和政策行动的记录与成效分核
-/
def check_3530722c2e52_26 : Rule :=
  ⟨"本市以重大科研基础设施共建共享为依托，", ["推动"], "长三角区域省市联合实施国家重大科研项目，共同开展核心技术攻关，提升重大创新策源能力"⟩
theorem rule_3530722c2e52_26 (e : Evidence) (f : String → Fact) :
    ((review check_3530722c2e52_26 e).1 = .recorded ↔
      check_3530722c2e52_26.verbs ≠ [] ∧ e.scope check_3530722c2e52_26.context = .yes ∧
      e.sameSubject check_3530722c2e52_26.subject = .yes ∧
      ∀ v ∈ check_3530722c2e52_26.verbs, e.measure v check_3530722c2e52_26.subject = .yes) ∧
    review check_3530722c2e52_26 {e with outcome := f} = ((review check_3530722c2e52_26 e).1, f check_3530722c2e52_26.subject) :=
  ⟨recorded_iff check_3530722c2e52_26 e, outcome_independent check_3530722c2e52_26 e f⟩
example : tests check_3530722c2e52_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第三条（节选）　商务区立足于构建国内国际双循环相互促进的新发展格局，推进国际化中央商务区、国际贸易中心新平台和综合交通枢纽等功能建设，充分发挥全球资源配置、科技创新策源、高端产业引领、开放枢纽门户等功能，成为上海提升城市能级和核心竞争力的重要增长极、引领长三角一体化的重要动力源、落实国家战略的重要承载区，打造新时代改革开放的标志性区域。
制度和政策行动的记录与成效分核
-/
def check_303415c401bf_3 : Rule :=
  ⟨"商务区立足于构建国内国际双循环相互促进的新发展格局，", ["推进"], "国际化中央商务区、国际贸易中心新平台和综合交通枢纽等功能建设，充分发挥全球资源配置、科技创新策源、高端产业引领、开放枢纽门户等功能，成为上海提升城市能级和核心竞争力的重要增长极、引领长三角一体化的重要动力源、落实国家战略的重要承载区，打造新时代改革开放的标志性区域"⟩
theorem rule_303415c401bf_3 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_3 e).1 = .recorded ↔
      check_303415c401bf_3.verbs ≠ [] ∧ e.scope check_303415c401bf_3.context = .yes ∧
      e.sameSubject check_303415c401bf_3.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_3.verbs, e.measure v check_303415c401bf_3.subject = .yes) ∧
    review check_303415c401bf_3 {e with outcome := f} = ((review check_303415c401bf_3 e).1, f check_303415c401bf_3.subject) :=
  ⟨recorded_iff check_303415c401bf_3 e, outcome_independent check_303415c401bf_3 e f⟩
example : tests check_303415c401bf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十五条（节选）　商务区管委会会同市人民政府相关部门和管理单位以及四区人民政府围绕创新型产业，打造高能级总部经济、高端化服务经济、高流量贸易经济、高溢出会展经济，结合国家和本市有关产业结构调整的指导目录和相关政策，制定并公布商务区产业发展规划。
制度和政策行动的记录与成效分核
-/
def check_303415c401bf_15 : Rule :=
  ⟨"商务区管委会会同市人民政府相关部门和管理单位以及四区人民政府围绕创新型产业，打造高能级总部经济、高端化服务经济、高流量贸易经济、高溢出会展经济，结合国家和本市有关产业结构调整的指导目录和相关政策，", ["制定"], "并公布商务区产业发展规划"⟩
theorem rule_303415c401bf_15 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_15 e).1 = .recorded ↔
      check_303415c401bf_15.verbs ≠ [] ∧ e.scope check_303415c401bf_15.context = .yes ∧
      e.sameSubject check_303415c401bf_15.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_15.verbs, e.measure v check_303415c401bf_15.subject = .yes) ∧
    review check_303415c401bf_15 {e with outcome := f} = ((review check_303415c401bf_15 e).1, f check_303415c401bf_15.subject) :=
  ⟨recorded_iff check_303415c401bf_15 e, outcome_independent check_303415c401bf_15 e f⟩
example : tests check_303415c401bf_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十八条（节选）　本市围绕大交通、大商务、大会展功能，聚焦重点产业领域和核心发展指标，建立符合国际化中央商务区定位的统计指标体系。
制度和政策行动的记录与成效分核
-/
def check_303415c401bf_18 : Rule :=
  ⟨"本市围绕大交通、大商务、大会展功能，聚焦重点产业领域和核心发展指标，", ["建立"], "符合国际化中央商务区定位的统计指标体系"⟩
theorem rule_303415c401bf_18 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_18 e).1 = .recorded ↔
      check_303415c401bf_18.verbs ≠ [] ∧ e.scope check_303415c401bf_18.context = .yes ∧
      e.sameSubject check_303415c401bf_18.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_18.verbs, e.measure v check_303415c401bf_18.subject = .yes) ∧
    review check_303415c401bf_18 {e with outcome := f} = ((review check_303415c401bf_18 e).1, f check_303415c401bf_18.subject) :=
  ⟨recorded_iff check_303415c401bf_18 e, outcome_independent check_303415c401bf_18 e f⟩
example : tests check_303415c401bf_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第五十五条（节选）　商务区管委会协调商务区内长三角合作事项，依托贸易展示等功能性平台，推进长三角优质品牌在商务区集聚。
制度和政策行动的记录与成效分核
-/
def check_303415c401bf_55 : Rule :=
  ⟨"商务区管委会协调商务区内长三角合作事项，依托贸易展示等功能性平台，", ["推进"], "长三角优质品牌在商务区集聚"⟩
theorem rule_303415c401bf_55 (e : Evidence) (f : String → Fact) :
    ((review check_303415c401bf_55 e).1 = .recorded ↔
      check_303415c401bf_55.verbs ≠ [] ∧ e.scope check_303415c401bf_55.context = .yes ∧
      e.sameSubject check_303415c401bf_55.subject = .yes ∧
      ∀ v ∈ check_303415c401bf_55.verbs, e.measure v check_303415c401bf_55.subject = .yes) ∧
    review check_303415c401bf_55 {e with outcome := f} = ((review check_303415c401bf_55 e).1, f check_303415c401bf_55.subject) :=
  ⟨recorded_iff check_303415c401bf_55 e, outcome_independent check_303415c401bf_55 e f⟩
example : tests check_303415c401bf_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十五条（节选）　本市与江苏省、浙江省共同推进示范区基础设施互联互通，加强示范区电力、水利、燃气、供排水、交通、通信网络等基础设施建设，建立跨区域一体化基础设施网络体系。
制度和政策行动的记录与成效分核
-/
def check_5179785fa92b_25 : Rule :=
  ⟨"本市与江苏省、浙江省共同", ["推进"], "示范区基础设施互联互通，加强示范区电力、水利、燃气、供排水、交通、通信网络等基础设施建设，建立跨区域一体化基础设施网络体系"⟩
theorem rule_5179785fa92b_25 (e : Evidence) (f : String → Fact) :
    ((review check_5179785fa92b_25 e).1 = .recorded ↔
      check_5179785fa92b_25.verbs ≠ [] ∧ e.scope check_5179785fa92b_25.context = .yes ∧
      e.sameSubject check_5179785fa92b_25.subject = .yes ∧
      ∀ v ∈ check_5179785fa92b_25.verbs, e.measure v check_5179785fa92b_25.subject = .yes) ∧
    review check_5179785fa92b_25 {e with outcome := f} = ((review check_5179785fa92b_25 e).1, f check_5179785fa92b_25.subject) :=
  ⟨recorded_iff check_5179785fa92b_25 e, outcome_independent check_5179785fa92b_25 e f⟩
example : tests check_5179785fa92b_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第十一条（节选）　本市积极参与全球公共卫生治理，依法加强公共卫生领域的信息共享、人员技术交流等国际交流合作，共同防范公共卫生安全风险。
制度和政策行动的记录与成效分核
-/
def check_ebc060a6c84f_11 : Rule :=
  ⟨"本市积极参与全球公共卫生治理，依法", ["加强"], "公共卫生领域的信息共享、人员技术交流等国际交流合作，共同防范公共卫生安全风险"⟩
theorem rule_ebc060a6c84f_11 (e : Evidence) (f : String → Fact) :
    ((review check_ebc060a6c84f_11 e).1 = .recorded ↔
      check_ebc060a6c84f_11.verbs ≠ [] ∧ e.scope check_ebc060a6c84f_11.context = .yes ∧
      e.sameSubject check_ebc060a6c84f_11.subject = .yes ∧
      ∀ v ∈ check_ebc060a6c84f_11.verbs, e.measure v check_ebc060a6c84f_11.subject = .yes) ∧
    review check_ebc060a6c84f_11 {e with outcome := f} = ((review check_ebc060a6c84f_11 e).1, f check_ebc060a6c84f_11.subject) :=
  ⟨recorded_iff check_ebc060a6c84f_11 e, outcome_independent check_ebc060a6c84f_11 e f⟩
example : tests check_ebc060a6c84f_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第三条（节选）　养犬管理实行政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_bd4abe27c286_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_bd4abe27c286_3 (e : Evidence) (f : String → Fact) :
    ((review check_bd4abe27c286_3 e).1 = .recorded ↔
      check_bd4abe27c286_3.verbs ≠ [] ∧ e.scope check_bd4abe27c286_3.context = .yes ∧
      e.sameSubject check_bd4abe27c286_3.subject = .yes ∧
      ∀ v ∈ check_bd4abe27c286_3.verbs, e.measure v check_bd4abe27c286_3.subject = .yes) ∧
    review check_bd4abe27c286_3 {e with outcome := f} = ((review check_bd4abe27c286_3 e).1, f check_bd4abe27c286_3.subject) :=
  ⟨recorded_iff check_bd4abe27c286_3 e, outcome_independent check_bd4abe27c286_3 e f⟩
example : tests check_bd4abe27c286_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第三条（节选）　本市养老服务坚持以人民为中心的发展思想，按照“人民城市建设”的要求，遵循政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则，与本市经济社会发展相协调，实现高质量发展。
制度和政策行动的记录与成效分核
-/
def check_47edc0560861_3 : Rule :=
  ⟨"本市养老服务", ["坚持"], "以人民为中心的发展思想，按照“人民城市建设”的要求，遵循政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则，与本市经济社会发展相协调，实现高质量发展"⟩
theorem rule_47edc0560861_3 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_3 e).1 = .recorded ↔
      check_47edc0560861_3.verbs ≠ [] ∧ e.scope check_47edc0560861_3.context = .yes ∧
      e.sameSubject check_47edc0560861_3.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_3.verbs, e.measure v check_47edc0560861_3.subject = .yes) ∧
    review check_47edc0560861_3 {e with outcome := f} = ((review check_47edc0560861_3 e).1, f check_47edc0560861_3.subject) :=
  ⟨recorded_iff check_47edc0560861_3 e, outcome_independent check_47edc0560861_3 e f⟩
example : tests check_47edc0560861_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四条（节选）　本市积极应对人口老龄化，健全符合超大城市特点的居家为基础，社区为依托，机构充分发展，居家社区机构相协调、医养康养相结合的养老服务体系，完善基本养老服务，发展公益性养老服务，促进市场化养老服务，培育养老新兴业态，推动养老事业和养老产业协调发展，满足多层次、多样化的养老服务需求，实现老有颐养。
制度和政策行动的记录与成效分核
-/
def check_47edc0560861_4 : Rule :=
  ⟨"本市积极应对人口老龄化，", ["健全"], "符合超大城市特点的居家为基础，社区为依托，机构充分发展，居家社区机构相协调、医养康养相结合的养老服务体系，完善基本养老服务，发展公益性养老服务，促进市场化养老服务，培育养老新兴业态，推动养老事业和养老产业协调发展，满足多层次、多样化的养老服务需求，实现老有颐养"⟩
theorem rule_47edc0560861_4 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_4 e).1 = .recorded ↔
      check_47edc0560861_4.verbs ≠ [] ∧ e.scope check_47edc0560861_4.context = .yes ∧
      e.sameSubject check_47edc0560861_4.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_4.verbs, e.measure v check_47edc0560861_4.subject = .yes) ∧
    review check_47edc0560861_4 {e with outcome := f} = ((review check_47edc0560861_4 e).1, f check_47edc0560861_4.subject) :=
  ⟨recorded_iff check_47edc0560861_4 e, outcome_independent check_47edc0560861_4 e f⟩
example : tests check_47edc0560861_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十三条（节选）　本市依托养老服务机构以及其他社会专业机构，推广老年人健康生活理念和方式，开展老年疾病防治、认知障碍干预、意外伤害预防、心理健康与关怀等健康促进活动，提供健身辅导、身体机能训练、运动干预等体养结合服务。
制度和政策行动的记录与成效分核
-/
def check_47edc0560861_53 : Rule :=
  ⟨"本市依托养老服务机构以及其他社会专业机构，", ["推广"], "老年人健康生活理念和方式，开展老年疾病防治、认知障碍干预、意外伤害预防、心理健康与关怀等健康促进活动，提供健身辅导、身体机能训练、运动干预等体养结合服务"⟩
theorem rule_47edc0560861_53 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_53 e).1 = .recorded ↔
      check_47edc0560861_53.verbs ≠ [] ∧ e.scope check_47edc0560861_53.context = .yes ∧
      e.sameSubject check_47edc0560861_53.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_53.verbs, e.measure v check_47edc0560861_53.subject = .yes) ∧
    review check_47edc0560861_53 {e with outcome := f} = ((review check_47edc0560861_53 e).1, f check_47edc0560861_53.subject) :=
  ⟨recorded_iff check_47edc0560861_53 e, outcome_independent check_47edc0560861_53 e f⟩
example : tests check_47edc0560861_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第八十五条（节选）　本市依托长江三角洲区域合作机制，加强养老产业规划协同和项目协调，促进产业链上下游对接和功能互补；
制度和政策行动的记录与成效分核
-/
def check_47edc0560861_85 : Rule :=
  ⟨"本市依托长江三角洲区域合作机制，", ["加强"], "养老产业规划协同和项目协调，促进产业链上下游对接和功能互补"⟩
theorem rule_47edc0560861_85 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_85 e).1 = .recorded ↔
      check_47edc0560861_85.verbs ≠ [] ∧ e.scope check_47edc0560861_85.context = .yes ∧
      e.sameSubject check_47edc0560861_85.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_85.verbs, e.measure v check_47edc0560861_85.subject = .yes) ∧
    review check_47edc0560861_85 {e with outcome := f} = ((review check_47edc0560861_85 e).1, f check_47edc0560861_85.subject) :=
  ⟨recorded_iff check_47edc0560861_85 e, outcome_independent check_47edc0560861_85 e f⟩
example : tests check_47edc0560861_85 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释、编纂等多种形式，发挥地方立法实施性、补充性、试验性作用。
制度和政策行动的记录与成效分核
-/
def check_46784262d050_66 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["坚持"], "科学立法、民主立法、依法立法，通过制定、修改、废止、解释、编纂等多种形式，发挥地方立法实施性、补充性、试验性作用"⟩
theorem rule_46784262d050_66 (e : Evidence) (f : String → Fact) :
    ((review check_46784262d050_66 e).1 = .recorded ↔
      check_46784262d050_66.verbs ≠ [] ∧ e.scope check_46784262d050_66.context = .yes ∧
      e.sameSubject check_46784262d050_66.subject = .yes ∧
      ∀ v ∈ check_46784262d050_66.verbs, e.measure v check_46784262d050_66.subject = .yes) ∧
    review check_46784262d050_66 {e with outcome := f} = ((review check_46784262d050_66 e).1, f check_46784262d050_66.subject) :=
  ⟨recorded_iff check_46784262d050_66 e, outcome_independent check_46784262d050_66 e f⟩
example : tests check_46784262d050_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三十四条（节选）　本市依托政务服务“一网通办”、城市运行“一网统管”和大数据资源平台，加强住房城乡建设管理、文物管理、规划资源部门与文化旅游、房屋管理、生态环境、水务、交通、绿化市容、市场监管、城管执法、消防救援等部门和机构的数据共享，优化政务服务，促进业务协同，推动智慧管理，提高历史文化名镇保护水平。
制度和政策行动的记录与成效分核
-/
def check_7bb476508a3b_34 : Rule :=
  ⟨"本市依托政务服务“一网通办”、城市运行“一网统管”和大数据资源平台，", ["加强"], "住房城乡建设管理、文物管理、规划资源部门与文化旅游、房屋管理、生态环境、水务、交通、绿化市容、市场监管、城管执法、消防救援等部门和机构的数据共享，优化政务服务，促进业务协同，推动智慧管理，提高历史文化名镇保护水平"⟩
theorem rule_7bb476508a3b_34 (e : Evidence) (f : String → Fact) :
    ((review check_7bb476508a3b_34 e).1 = .recorded ↔
      check_7bb476508a3b_34.verbs ≠ [] ∧ e.scope check_7bb476508a3b_34.context = .yes ∧
      e.sameSubject check_7bb476508a3b_34.subject = .yes ∧
      ∀ v ∈ check_7bb476508a3b_34.verbs, e.measure v check_7bb476508a3b_34.subject = .yes) ∧
    review check_7bb476508a3b_34 {e with outcome := f} = ((review check_7bb476508a3b_34 e).1, f check_7bb476508a3b_34.subject) :=
  ⟨recorded_iff check_7bb476508a3b_34 e, outcome_independent check_7bb476508a3b_34 e f⟩
example : tests check_7bb476508a3b_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第九条（节选）　本市构建以市场为导向的绿色技术创新体系，发挥国际科技创新中心和国际金融中心建设的联动优势，推动绿色技术创新链、产业链、资金链、人才链融合发展。
制度和政策行动的记录与成效分核
-/
def check_0805a830aefd_9 : Rule :=
  ⟨"本市构建以市场为导向的绿色技术创新体系，发挥国际科技创新中心和国际金融中心建设的联动优势，", ["推动"], "绿色技术创新链、产业链、资金链、人才链融合发展"⟩
theorem rule_0805a830aefd_9 (e : Evidence) (f : String → Fact) :
    ((review check_0805a830aefd_9 e).1 = .recorded ↔
      check_0805a830aefd_9.verbs ≠ [] ∧ e.scope check_0805a830aefd_9.context = .yes ∧
      e.sameSubject check_0805a830aefd_9.subject = .yes ∧
      ∀ v ∈ check_0805a830aefd_9.verbs, e.measure v check_0805a830aefd_9.subject = .yes) ∧
    review check_0805a830aefd_9 {e with outcome := f} = ((review check_0805a830aefd_9 e).1, f check_0805a830aefd_9.subject) :=
  ⟨recorded_iff check_0805a830aefd_9 e, outcome_independent check_0805a830aefd_9 e f⟩
example : tests check_0805a830aefd_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十一条（节选）　本市构建清洁低碳安全高效的新型能源体系，推进化石能源清洁低碳高效利用和新能源高质量发展，实现能源产供储销各环节协调互动，为绿色转型提供安全、稳定的能源保障。
制度和政策行动的记录与成效分核
-/
def check_0805a830aefd_21 : Rule :=
  ⟨"本市构建清洁低碳安全高效的新型能源体系，", ["推进"], "化石能源清洁低碳高效利用和新能源高质量发展，实现能源产供储销各环节协调互动，为绿色转型提供安全、稳定的能源保障"⟩
theorem rule_0805a830aefd_21 (e : Evidence) (f : String → Fact) :
    ((review check_0805a830aefd_21 e).1 = .recorded ↔
      check_0805a830aefd_21.verbs ≠ [] ∧ e.scope check_0805a830aefd_21.context = .yes ∧
      e.sameSubject check_0805a830aefd_21.subject = .yes ∧
      ∀ v ∈ check_0805a830aefd_21.verbs, e.measure v check_0805a830aefd_21.subject = .yes) ∧
    review check_0805a830aefd_21 {e with outcome := f} = ((review check_0805a830aefd_21 e).1, f check_0805a830aefd_21.subject) :=
  ⟨recorded_iff check_0805a830aefd_21 e, outcome_independent check_0805a830aefd_21 e f⟩
example : tests check_0805a830aefd_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第六条（节选）　本市综合运用大数据、人工智能、云计算、区块链等现代信息技术，推动规划编制和实施的数字化应用。
制度和政策行动的记录与成效分核
-/
def check_0cdb7b1f3301_6 : Rule :=
  ⟨"本市综合运用大数据、人工智能、云计算、区块链等现代信息技术，", ["推动"], "规划编制和实施的数字化应用"⟩
theorem rule_0cdb7b1f3301_6 (e : Evidence) (f : String → Fact) :
    ((review check_0cdb7b1f3301_6 e).1 = .recorded ↔
      check_0cdb7b1f3301_6.verbs ≠ [] ∧ e.scope check_0cdb7b1f3301_6.context = .yes ∧
      e.sameSubject check_0cdb7b1f3301_6.subject = .yes ∧
      ∀ v ∈ check_0cdb7b1f3301_6.verbs, e.measure v check_0cdb7b1f3301_6.subject = .yes) ∧
    review check_0cdb7b1f3301_6 {e with outcome := f} = ((review check_0cdb7b1f3301_6 e).1, f check_0cdb7b1f3301_6.subject) :=
  ⟨recorded_iff check_0cdb7b1f3301_6 e, outcome_independent check_0cdb7b1f3301_6 e f⟩
example : tests check_0cdb7b1f3301_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第四条（节选）　本市对台湾同胞投资权益保护，遵循平等、公正、透明的原则。
制度和政策行动的记录与成效分核
-/
def check_be7c0a20b66a_4 : Rule :=
  ⟨"本市对台湾同胞投资权益保护，", ["遵循"], "平等、公正、透明的原则"⟩
theorem rule_be7c0a20b66a_4 (e : Evidence) (f : String → Fact) :
    ((review check_be7c0a20b66a_4 e).1 = .recorded ↔
      check_be7c0a20b66a_4.verbs ≠ [] ∧ e.scope check_be7c0a20b66a_4.context = .yes ∧
      e.sameSubject check_be7c0a20b66a_4.subject = .yes ∧
      ∀ v ∈ check_be7c0a20b66a_4.verbs, e.measure v check_be7c0a20b66a_4.subject = .yes) ∧
    review check_be7c0a20b66a_4 {e with outcome := f} = ((review check_be7c0a20b66a_4 e).1, f check_be7c0a20b66a_4.subject) :=
  ⟨recorded_iff check_be7c0a20b66a_4 e, outcome_independent check_be7c0a20b66a_4 e f⟩
example : tests check_be7c0a20b66a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十四条（节选）　在中国（上海）自由贸易试验区内鼓励台湾同胞投资金融服务、航运服务、商贸服务、专业服务、文化服务、社会服务以及先进制造业等领域。
制度和政策行动的记录与成效分核
-/
def check_be7c0a20b66a_14 : Rule :=
  ⟨"在中国（上海）自由贸易试验区内", ["鼓励"], "台湾同胞投资金融服务、航运服务、商贸服务、专业服务、文化服务、社会服务以及先进制造业等领域"⟩
theorem rule_be7c0a20b66a_14 (e : Evidence) (f : String → Fact) :
    ((review check_be7c0a20b66a_14 e).1 = .recorded ↔
      check_be7c0a20b66a_14.verbs ≠ [] ∧ e.scope check_be7c0a20b66a_14.context = .yes ∧
      e.sameSubject check_be7c0a20b66a_14.subject = .yes ∧
      ∀ v ∈ check_be7c0a20b66a_14.verbs, e.measure v check_be7c0a20b66a_14.subject = .yes) ∧
    review check_be7c0a20b66a_14 {e with outcome := f} = ((review check_be7c0a20b66a_14 e).1, f check_be7c0a20b66a_14.subject) :=
  ⟨recorded_iff check_be7c0a20b66a_14 e, outcome_independent check_be7c0a20b66a_14 e f⟩
example : tests check_be7c0a20b66a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三条（节选）　常务委员会行使监督职权坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
制度和政策行动的记录与成效分核
-/
def check_c63def2813fc_3 : Rule :=
  ⟨"常务委员会行使监督职权", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使"⟩
theorem rule_c63def2813fc_3 (e : Evidence) (f : String → Fact) :
    ((review check_c63def2813fc_3 e).1 = .recorded ↔
      check_c63def2813fc_3.verbs ≠ [] ∧ e.scope check_c63def2813fc_3.context = .yes ∧
      e.sameSubject check_c63def2813fc_3.subject = .yes ∧
      ∀ v ∈ check_c63def2813fc_3.verbs, e.measure v check_c63def2813fc_3.subject = .yes) ∧
    review check_c63def2813fc_3 {e with outcome := f} = ((review check_c63def2813fc_3 e).1, f check_c63def2813fc_3.subject) :=
  ⟨recorded_iff check_c63def2813fc_3 e, outcome_independent check_c63def2813fc_3 e f⟩
example : tests check_c63def2813fc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十一条（节选）　常务委员会运用大数据、人工智能等现代信息技术，建立健全信息共享和工作协同机制，推进数字人大建设，推动人大监督提质增效。
制度和政策行动的记录与成效分核
-/
def check_c63def2813fc_11 : Rule :=
  ⟨"常务委员会运用大数据、人工智能等现代信息技术，", ["建立健全"], "信息共享和工作协同机制，推进数字人大建设，推动人大监督提质增效"⟩
theorem rule_c63def2813fc_11 (e : Evidence) (f : String → Fact) :
    ((review check_c63def2813fc_11 e).1 = .recorded ↔
      check_c63def2813fc_11.verbs ≠ [] ∧ e.scope check_c63def2813fc_11.context = .yes ∧
      e.sameSubject check_c63def2813fc_11.subject = .yes ∧
      ∀ v ∈ check_c63def2813fc_11.verbs, e.measure v check_c63def2813fc_11.subject = .yes) ∧
    review check_c63def2813fc_11 {e with outcome := f} = ((review check_c63def2813fc_11 e).1, f check_c63def2813fc_11.subject) :=
  ⟨recorded_iff check_c63def2813fc_11 e, outcome_independent check_c63def2813fc_11 e f⟩
example : tests check_c63def2813fc_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第三条（节选）　包装物减量坚持企业自我约束，政府管理引导，行业规范自律，社会共同监督的原则。
制度和政策行动的记录与成效分核
-/
def check_53a8a738416f_3 : Rule :=
  ⟨"包装物减量", ["坚持"], "企业自我约束，政府管理引导，行业规范自律，社会共同监督的原则"⟩
theorem rule_53a8a738416f_3 (e : Evidence) (f : String → Fact) :
    ((review check_53a8a738416f_3 e).1 = .recorded ↔
      check_53a8a738416f_3.verbs ≠ [] ∧ e.scope check_53a8a738416f_3.context = .yes ∧
      e.sameSubject check_53a8a738416f_3.subject = .yes ∧
      ∀ v ∈ check_53a8a738416f_3.verbs, e.measure v check_53a8a738416f_3.subject = .yes) ∧
    review check_53a8a738416f_3 {e with outcome := f} = ((review check_53a8a738416f_3 e).1, f check_53a8a738416f_3.subject) :=
  ⟨recorded_iff check_53a8a738416f_3 e, outcome_independent check_53a8a738416f_3 e f⟩
example : tests check_53a8a738416f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第八条（节选）　本市依托政务服务“一网通办”、城市运行“一网统管”平台，建立全市统一的土壤污染防治综合监管平台，加强土壤环境监管信息的归集、共享和利用，实现土壤污染防治全过程、全覆盖监管。
制度和政策行动的记录与成效分核
-/
def check_8b94bdea824c_8 : Rule :=
  ⟨"本市依托政务服务“一网通办”、城市运行“一网统管”平台，", ["建立"], "全市统一的土壤污染防治综合监管平台，加强土壤环境监管信息的归集、共享和利用，实现土壤污染防治全过程、全覆盖监管"⟩
theorem rule_8b94bdea824c_8 (e : Evidence) (f : String → Fact) :
    ((review check_8b94bdea824c_8 e).1 = .recorded ↔
      check_8b94bdea824c_8.verbs ≠ [] ∧ e.scope check_8b94bdea824c_8.context = .yes ∧
      e.sameSubject check_8b94bdea824c_8.subject = .yes ∧
      ∀ v ∈ check_8b94bdea824c_8.verbs, e.measure v check_8b94bdea824c_8.subject = .yes) ∧
    review check_8b94bdea824c_8 {e with outcome := f} = ((review check_8b94bdea824c_8 e).1, f check_8b94bdea824c_8.subject) :=
  ⟨recorded_iff check_8b94bdea824c_8 e, outcome_independent check_8b94bdea824c_8 e f⟩
example : tests check_8b94bdea824c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第七条（节选）　本市设立城市更新中心，按照规定职责，参与相关规划编制、政策制定、旧区改造、旧住房更新、产业转型以及承担市、区人民政府确定的其他城市更新相关工作。
制度和政策行动的记录与成效分核
-/
def check_6b4826a0ef79_7 : Rule :=
  ⟨"本市", ["设立"], "城市更新中心，按照规定职责，参与相关规划编制、政策制定、旧区改造、旧住房更新、产业转型以及承担市、区人民政府确定的其他城市更新相关工作"⟩
theorem rule_6b4826a0ef79_7 (e : Evidence) (f : String → Fact) :
    ((review check_6b4826a0ef79_7 e).1 = .recorded ↔
      check_6b4826a0ef79_7.verbs ≠ [] ∧ e.scope check_6b4826a0ef79_7.context = .yes ∧
      e.sameSubject check_6b4826a0ef79_7.subject = .yes ∧
      ∀ v ∈ check_6b4826a0ef79_7.verbs, e.measure v check_6b4826a0ef79_7.subject = .yes) ∧
    review check_6b4826a0ef79_7 {e with outcome := f} = ((review check_6b4826a0ef79_7 e).1, f check_6b4826a0ef79_7.subject) :=
  ⟨recorded_iff check_6b4826a0ef79_7 e, outcome_independent check_6b4826a0ef79_7 e f⟩
example : tests check_6b4826a0ef79_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十九条（节选）　浦东新区探索将建筑结构差、年久失修、建造标准低、基础设施薄弱等居住环境差的房屋，纳入旧区改造范围。
制度和政策行动的记录与成效分核
-/
def check_6b4826a0ef79_59 : Rule :=
  ⟨"浦东新区", ["探索"], "将建筑结构差、年久失修、建造标准低、基础设施薄弱等居住环境差的房屋，纳入旧区改造范围"⟩
theorem rule_6b4826a0ef79_59 (e : Evidence) (f : String → Fact) :
    ((review check_6b4826a0ef79_59 e).1 = .recorded ↔
      check_6b4826a0ef79_59.verbs ≠ [] ∧ e.scope check_6b4826a0ef79_59.context = .yes ∧
      e.sameSubject check_6b4826a0ef79_59.subject = .yes ∧
      ∀ v ∈ check_6b4826a0ef79_59.verbs, e.measure v check_6b4826a0ef79_59.subject = .yes) ∧
    review check_6b4826a0ef79_59 {e with outcome := f} = ((review check_6b4826a0ef79_59 e).1, f check_6b4826a0ef79_59.subject) :=
  ⟨recorded_iff check_6b4826a0ef79_59 e, outcome_independent check_6b4826a0ef79_59 e f⟩
example : tests check_6b4826a0ef79_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第八条（节选）　本市强化开放枢纽门户功能，按照国家对外开放总体部署，实施高标准国际投资贸易通行规则，推进从商品和要素流动型开放向规则、规制、管理、标准等制度型开放拓展，在更深层次、更宽领域，以更大力度推动全方位高水平开放。
制度和政策行动的记录与成效分核
-/
def check_c9d2e14e3855_8 : Rule :=
  ⟨"本市", ["强化"], "开放枢纽门户功能，按照国家对外开放总体部署，实施高标准国际投资贸易通行规则，推进从商品和要素流动型开放向规则、规制、管理、标准等制度型开放拓展，在更深层次、更宽领域，以更大力度推动全方位高水平开放"⟩
theorem rule_c9d2e14e3855_8 (e : Evidence) (f : String → Fact) :
    ((review check_c9d2e14e3855_8 e).1 = .recorded ↔
      check_c9d2e14e3855_8.verbs ≠ [] ∧ e.scope check_c9d2e14e3855_8.context = .yes ∧
      e.sameSubject check_c9d2e14e3855_8.subject = .yes ∧
      ∀ v ∈ check_c9d2e14e3855_8.verbs, e.measure v check_c9d2e14e3855_8.subject = .yes) ∧
    review check_c9d2e14e3855_8 {e with outcome := f} = ((review check_c9d2e14e3855_8 e).1, f check_c9d2e14e3855_8.subject) :=
  ⟨recorded_iff check_c9d2e14e3855_8 e, outcome_independent check_c9d2e14e3855_8 e f⟩
example : tests check_c9d2e14e3855_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第九条（节选）　本市根据国家有关服务业领域对外开放的部署，推动落实银行、证券、保险、期货、信托投资、资产管理、信用评级等金融领域率先开放，有序推进电信、互联网、医疗、交通运输、文化、教育等领域扩大开放，并主动争取国家其他服务业扩大开放政策措施在本市先行先试。
制度和政策行动的记录与成效分核
-/
def check_c9d2e14e3855_9 : Rule :=
  ⟨"本市根据国家有关服务业领域对外开放的部署，", ["推动"], "落实银行、证券、保险、期货、信托投资、资产管理、信用评级等金融领域率先开放，有序推进电信、互联网、医疗、交通运输、文化、教育等领域扩大开放，并主动争取国家其他服务业扩大开放政策措施在本市先行先试"⟩
theorem rule_c9d2e14e3855_9 (e : Evidence) (f : String → Fact) :
    ((review check_c9d2e14e3855_9 e).1 = .recorded ↔
      check_c9d2e14e3855_9.verbs ≠ [] ∧ e.scope check_c9d2e14e3855_9.context = .yes ∧
      e.sameSubject check_c9d2e14e3855_9.subject = .yes ∧
      ∀ v ∈ check_c9d2e14e3855_9.verbs, e.measure v check_c9d2e14e3855_9.subject = .yes) ∧
    review check_c9d2e14e3855_9 {e with outcome := f} = ((review check_c9d2e14e3855_9 e).1, f check_c9d2e14e3855_9.subject) :=
  ⟨recorded_iff check_c9d2e14e3855_9 e, outcome_independent check_c9d2e14e3855_9 e f⟩
example : tests check_c9d2e14e3855_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第七条（节选）　残疾评定遵循自愿申请的原则。
制度和政策行动的记录与成效分核
-/
def check_017a46b6a220_7 : Rule :=
  ⟨"残疾评定", ["遵循"], "自愿申请的原则"⟩
theorem rule_017a46b6a220_7 (e : Evidence) (f : String → Fact) :
    ((review check_017a46b6a220_7 e).1 = .recorded ↔
      check_017a46b6a220_7.verbs ≠ [] ∧ e.scope check_017a46b6a220_7.context = .yes ∧
      e.sameSubject check_017a46b6a220_7.subject = .yes ∧
      ∀ v ∈ check_017a46b6a220_7.verbs, e.measure v check_017a46b6a220_7.subject = .yes) ∧
    review check_017a46b6a220_7 {e with outcome := f} = ((review check_017a46b6a220_7 e).1, f check_017a46b6a220_7.subject) :=
  ⟨recorded_iff check_017a46b6a220_7 e, outcome_independent check_017a46b6a220_7 e f⟩
example : tests check_017a46b6a220_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三十五条（节选）　本市依托政务服务“一网通办”平台，推进公共就业服务便利化，优化办理流程，简化办理环节，减少申请材料，缩短办理时限，为劳动者就业创业提供便利。
制度和政策行动的记录与成效分核
-/
def check_cec54cbf2876_35 : Rule :=
  ⟨"本市依托政务服务“一网通办”平台，", ["推进"], "公共就业服务便利化，优化办理流程，简化办理环节，减少申请材料，缩短办理时限，为劳动者就业创业提供便利"⟩
theorem rule_cec54cbf2876_35 (e : Evidence) (f : String → Fact) :
    ((review check_cec54cbf2876_35 e).1 = .recorded ↔
      check_cec54cbf2876_35.verbs ≠ [] ∧ e.scope check_cec54cbf2876_35.context = .yes ∧
      e.sameSubject check_cec54cbf2876_35.subject = .yes ∧
      ∀ v ∈ check_cec54cbf2876_35.verbs, e.measure v check_cec54cbf2876_35.subject = .yes) ∧
    review check_cec54cbf2876_35 {e with outcome := f} = ((review check_cec54cbf2876_35 e).1, f check_cec54cbf2876_35.subject) :=
  ⟨recorded_iff check_cec54cbf2876_35 e, outcome_independent check_cec54cbf2876_35 e f⟩
example : tests check_cec54cbf2876_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三条（节选）　本市贯彻落实国家战略，共建辐射全球的航运枢纽，提升高端航运服务水平，深化智慧绿色航运合作发展，营造国际一流航运发展环境，建设全球领先的国际航运中心。
制度和政策行动的记录与成效分核
-/
def check_508530a13f21_3 : Rule :=
  ⟨"本市", ["贯彻"], "落实国家战略，共建辐射全球的航运枢纽，提升高端航运服务水平，深化智慧绿色航运合作发展，营造国际一流航运发展环境，建设全球领先的国际航运中心"⟩
theorem rule_508530a13f21_3 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_3 e).1 = .recorded ↔
      check_508530a13f21_3.verbs ≠ [] ∧ e.scope check_508530a13f21_3.context = .yes ∧
      e.sameSubject check_508530a13f21_3.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_3.verbs, e.measure v check_508530a13f21_3.subject = .yes) ∧
    review check_508530a13f21_3 {e with outcome := f} = ((review check_508530a13f21_3 e).1, f check_508530a13f21_3.subject) :=
  ⟨recorded_iff check_508530a13f21_3 e, outcome_independent check_508530a13f21_3 e f⟩
example : tests check_508530a13f21_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第八条（节选）　相关区人民政府结合区位优势和产业基础，加强航运服务功能集聚区建设，发挥要素汇集和辐射带动作用。
制度和政策行动的记录与成效分核
-/
def check_508530a13f21_8 : Rule :=
  ⟨"相关区人民政府结合区位优势和产业基础，", ["加强"], "航运服务功能集聚区建设，发挥要素汇集和辐射带动作用"⟩
theorem rule_508530a13f21_8 (e : Evidence) (f : String → Fact) :
    ((review check_508530a13f21_8 e).1 = .recorded ↔
      check_508530a13f21_8.verbs ≠ [] ∧ e.scope check_508530a13f21_8.context = .yes ∧
      e.sameSubject check_508530a13f21_8.subject = .yes ∧
      ∀ v ∈ check_508530a13f21_8.verbs, e.measure v check_508530a13f21_8.subject = .yes) ∧
    review check_508530a13f21_8 {e with outcome := f} = ((review check_508530a13f21_8 e).1, f check_508530a13f21_8.subject) :=
  ⟨recorded_iff check_508530a13f21_8 e, outcome_independent check_508530a13f21_8 e f⟩
example : tests check_508530a13f21_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十五条（节选）　市地方金融监管、商务等部门鼓励商业银行依托人民币跨境支付系统等基础设施，落实跨境人民币结算便利化举措，鼓励跨境贸易优先使用人民币结算，扩大数字人民币在对外贸易中的应用。
制度和政策行动的记录与成效分核
-/
def check_3fad0a1087d9_45 : Rule :=
  ⟨"市地方金融监管、商务等部门", ["鼓励"], "商业银行依托人民币跨境支付系统等基础设施，落实跨境人民币结算便利化举措，鼓励跨境贸易优先使用人民币结算，扩大数字人民币在对外贸易中的应用"⟩
theorem rule_3fad0a1087d9_45 (e : Evidence) (f : String → Fact) :
    ((review check_3fad0a1087d9_45 e).1 = .recorded ↔
      check_3fad0a1087d9_45.verbs ≠ [] ∧ e.scope check_3fad0a1087d9_45.context = .yes ∧
      e.sameSubject check_3fad0a1087d9_45.subject = .yes ∧
      ∀ v ∈ check_3fad0a1087d9_45.verbs, e.measure v check_3fad0a1087d9_45.subject = .yes) ∧
    review check_3fad0a1087d9_45 {e with outcome := f} = ((review check_3fad0a1087d9_45 e).1, f check_3fad0a1087d9_45.subject) :=
  ⟨recorded_iff check_3fad0a1087d9_45 e, outcome_independent check_3fad0a1087d9_45 e f⟩
example : tests check_3fad0a1087d9_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第十一条（节选）　本市按照国家部署，推动完善金融服务长三角一体化发展体制机制，加大金融对长江经济带等区域协调发展战略的支持。
制度和政策行动的记录与成效分核
-/
def check_7d11432b70f0_11 : Rule :=
  ⟨"本市按照国家部署，", ["推动"], "完善金融服务长三角一体化发展体制机制，加大金融对长江经济带等区域协调发展战略的支持"⟩
theorem rule_7d11432b70f0_11 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_11 e).1 = .recorded ↔
      check_7d11432b70f0_11.verbs ≠ [] ∧ e.scope check_7d11432b70f0_11.context = .yes ∧
      e.sameSubject check_7d11432b70f0_11.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_11.verbs, e.measure v check_7d11432b70f0_11.subject = .yes) ∧
    review check_7d11432b70f0_11 {e with outcome := f} = ((review check_7d11432b70f0_11 e).1, f check_7d11432b70f0_11.subject) :=
  ⟨recorded_iff check_7d11432b70f0_11 e, outcome_independent check_7d11432b70f0_11 e f⟩
example : tests check_7d11432b70f0_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十八条（节选）　本市根据国家部署，推进国际数据港建设，聚焦中国（上海）自由贸易试验区临港新片区（以下简称临港新片区），构建国际互联网数据专用通道、功能型数据中心等新型基础设施，打造全球数据汇聚流转枢纽平台。
制度和政策行动的记录与成效分核
-/
def check_73ae098bb7c2_68 : Rule :=
  ⟨"本市根据国家部署，", ["推进"], "国际数据港建设，聚焦中国（上海）自由贸易试验区临港新片区（以下简称临港新片区），构建国际互联网数据专用通道、功能型数据中心等新型基础设施，打造全球数据汇聚流转枢纽平台"⟩
theorem rule_73ae098bb7c2_68 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_68 e).1 = .recorded ↔
      check_73ae098bb7c2_68.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_68.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_68.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_68.verbs, e.measure v check_73ae098bb7c2_68.subject = .yes) ∧
    review check_73ae098bb7c2_68 {e with outcome := f} = ((review check_73ae098bb7c2_68 e).1, f check_73ae098bb7c2_68.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_68 e, outcome_independent check_73ae098bb7c2_68 e f⟩
example : tests check_73ae098bb7c2_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十二条（节选）　本市按照国家部署，协同长三角区域其他省建设全国一体化大数据中心体系长三角国家枢纽节点，优化数据中心和存算资源布局，引导数据中心集约化、规模化、绿色化发展，推动算力、数据、应用资源集约化和服务化创新，全面支撑长三角区域各行业数字化升级和产业数字化转型。
制度和政策行动的记录与成效分核
-/
def check_73ae098bb7c2_72 : Rule :=
  ⟨"本市按照国家部署，协同长三角区域其他省建设全国一体化大数据中心体系长三角国家枢纽节点，", ["优化"], "数据中心和存算资源布局，引导数据中心集约化、规模化、绿色化发展，推动算力、数据、应用资源集约化和服务化创新，全面支撑长三角区域各行业数字化升级和产业数字化转型"⟩
theorem rule_73ae098bb7c2_72 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_72 e).1 = .recorded ↔
      check_73ae098bb7c2_72.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_72.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_72.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_72.verbs, e.measure v check_73ae098bb7c2_72.subject = .yes) ∧
    review check_73ae098bb7c2_72 {e with outcome := f} = ((review check_73ae098bb7c2_72 e).1, f check_73ae098bb7c2_72.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_72 e, outcome_independent check_73ae098bb7c2_72 e f⟩
example : tests check_73ae098bb7c2_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十四条（节选）　本市依托全国一体化政务服务平台建设长三角数据共享交换平台，支撑长三角区域数据共享共用、业务协同和场景应用建设，推动数据有效流动和开发利用。
制度和政策行动的记录与成效分核
-/
def check_73ae098bb7c2_74 : Rule :=
  ⟨"本市依托全国一体化政务服务平台建设长三角数据共享交换平台，支撑长三角区域数据共享共用、业务协同和场景应用建设，", ["推动"], "数据有效流动和开发利用"⟩
theorem rule_73ae098bb7c2_74 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_74 e).1 = .recorded ↔
      check_73ae098bb7c2_74.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_74.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_74.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_74.verbs, e.measure v check_73ae098bb7c2_74.subject = .yes) ∧
    review check_73ae098bb7c2_74 {e with outcome := f} = ((review check_73ae098bb7c2_74 e).1, f check_73ae098bb7c2_74.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_74 e, outcome_independent check_73ae098bb7c2_74 e f⟩
example : tests check_73ae098bb7c2_74 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十五条（节选）　本市与长三角区域其他省共同推动建立跨区域数据异议核实与处理、数据对账机制，确保各省级行政区域提供的数据与长三角数据共享交换平台数据的一致性，实现数据可对账、可校验、可稽核，问题可追溯、可处理。
制度和政策行动的记录与成效分核
-/
def check_73ae098bb7c2_75 : Rule :=
  ⟨"本市与长三角区域其他省共同", ["推动"], "建立跨区域数据异议核实与处理、数据对账机制，确保各省级行政区域提供的数据与长三角数据共享交换平台数据的一致性，实现数据可对账、可校验、可稽核，问题可追溯、可处理"⟩
theorem rule_73ae098bb7c2_75 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_75 e).1 = .recorded ↔
      check_73ae098bb7c2_75.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_75.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_75.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_75.verbs, e.measure v check_73ae098bb7c2_75.subject = .yes) ∧
    review check_73ae098bb7c2_75 {e with outcome := f} = ((review check_73ae098bb7c2_75 e).1, f check_73ae098bb7c2_75.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_75 e, outcome_independent check_73ae098bb7c2_75 e f⟩
example : tests check_73ae098bb7c2_75 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十七条（节选）　本市与长三角区域其他省共同推动区块链、隐私计算等数据安全流通技术的利用，建立跨区域的数据融合开发利用机制，发挥数据在跨区域协同发展中的创新驱动作用。
制度和政策行动的记录与成效分核
-/
def check_73ae098bb7c2_77 : Rule :=
  ⟨"本市与长三角区域其他省共同", ["推动"], "区块链、隐私计算等数据安全流通技术的利用，建立跨区域的数据融合开发利用机制，发挥数据在跨区域协同发展中的创新驱动作用"⟩
theorem rule_73ae098bb7c2_77 (e : Evidence) (f : String → Fact) :
    ((review check_73ae098bb7c2_77 e).1 = .recorded ↔
      check_73ae098bb7c2_77.verbs ≠ [] ∧ e.scope check_73ae098bb7c2_77.context = .yes ∧
      e.sameSubject check_73ae098bb7c2_77.subject = .yes ∧
      ∀ v ∈ check_73ae098bb7c2_77.verbs, e.measure v check_73ae098bb7c2_77.subject = .yes) ∧
    review check_73ae098bb7c2_77 {e with outcome := f} = ((review check_73ae098bb7c2_77 e).1, f check_73ae098bb7c2_77.subject) :=
  ⟨recorded_iff check_73ae098bb7c2_77 e, outcome_independent check_73ae098bb7c2_77 e f⟩
example : tests check_73ae098bb7c2_77 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三条（节选）　无废城市建设工作坚持政府主导、社会参与，统筹谋划、系统治理，协同推进、分步实施的原则。
制度和政策行动的记录与成效分核
-/
def check_041a6a6c507b_3 : Rule :=
  ⟨"无废城市建设工作", ["坚持"], "政府主导、社会参与，统筹谋划、系统治理，协同推进、分步实施的原则"⟩
theorem rule_041a6a6c507b_3 (e : Evidence) (f : String → Fact) :
    ((review check_041a6a6c507b_3 e).1 = .recorded ↔
      check_041a6a6c507b_3.verbs ≠ [] ∧ e.scope check_041a6a6c507b_3.context = .yes ∧
      e.sameSubject check_041a6a6c507b_3.subject = .yes ∧
      ∀ v ∈ check_041a6a6c507b_3.verbs, e.measure v check_041a6a6c507b_3.subject = .yes) ∧
    review check_041a6a6c507b_3 {e with outcome := f} = ((review check_041a6a6c507b_3 e).1, f check_041a6a6c507b_3.subject) :=
  ⟨recorded_iff check_041a6a6c507b_3 e, outcome_independent check_041a6a6c507b_3 e f⟩
example : tests check_041a6a6c507b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第二十六条（节选）　充分发挥市场的作用，推进标准实施，提升产品和服务质量。
制度和政策行动的记录与成效分核
-/
def check_d4b3f4024383_26 : Rule :=
  ⟨"充分发挥市场的作用，", ["推进"], "标准实施，提升产品和服务质量"⟩
theorem rule_d4b3f4024383_26 (e : Evidence) (f : String → Fact) :
    ((review check_d4b3f4024383_26 e).1 = .recorded ↔
      check_d4b3f4024383_26.verbs ≠ [] ∧ e.scope check_d4b3f4024383_26.context = .yes ∧
      e.sameSubject check_d4b3f4024383_26.subject = .yes ∧
      ∀ v ∈ check_d4b3f4024383_26.verbs, e.measure v check_d4b3f4024383_26.subject = .yes) ∧
    review check_d4b3f4024383_26 {e with outcome := f} = ((review check_d4b3f4024383_26 e).1, f check_d4b3f4024383_26.subject) :=
  ⟨recorded_iff check_d4b3f4024383_26 e, outcome_independent check_d4b3f4024383_26 e f⟩
example : tests check_d4b3f4024383_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三条（节选）　母婴保健工作实行以保健为主，保健与医疗相结合的方针。
制度和政策行动的记录与成效分核
-/
def check_014077948906_3 : Rule :=
  ⟨"母婴保健工作", ["实行"], "以保健为主，保健与医疗相结合的方针"⟩
theorem rule_014077948906_3 (e : Evidence) (f : String → Fact) :
    ((review check_014077948906_3 e).1 = .recorded ↔
      check_014077948906_3.verbs ≠ [] ∧ e.scope check_014077948906_3.context = .yes ∧
      e.sameSubject check_014077948906_3.subject = .yes ∧
      ∀ v ∈ check_014077948906_3.verbs, e.measure v check_014077948906_3.subject = .yes) ∧
    review check_014077948906_3 {e with outcome := f} = ((review check_014077948906_3 e).1, f check_014077948906_3.subject) :=
  ⟨recorded_iff check_014077948906_3 e, outcome_independent check_014077948906_3 e f⟩
example : tests check_014077948906_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十四条（节选）　本市实行孕产妇死亡、婴儿死亡和新生儿出生缺陷、伤残儿首次诊断等报告制度。
制度和政策行动的记录与成效分核
-/
def check_014077948906_14 : Rule :=
  ⟨"本市", ["实行"], "孕产妇死亡、婴儿死亡和新生儿出生缺陷、伤残儿首次诊断等报告制度"⟩
theorem rule_014077948906_14 (e : Evidence) (f : String → Fact) :
    ((review check_014077948906_14 e).1 = .recorded ↔
      check_014077948906_14.verbs ≠ [] ∧ e.scope check_014077948906_14.context = .yes ∧
      e.sameSubject check_014077948906_14.subject = .yes ∧
      ∀ v ∈ check_014077948906_14.verbs, e.measure v check_014077948906_14.subject = .yes) ∧
    review check_014077948906_14 {e with outcome := f} = ((review check_014077948906_14 e).1, f check_014077948906_14.subject) :=
  ⟨recorded_iff check_014077948906_14 e, outcome_independent check_014077948906_14 e f⟩
example : tests check_014077948906_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向。
制度和政策行动的记录与成效分核
-/
def check_c452535b2b0c_2 : Rule :=
  ⟨"促进民营经济发展工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向"⟩
theorem rule_c452535b2b0c_2 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_2 e).1 = .recorded ↔
      check_c452535b2b0c_2.verbs ≠ [] ∧ e.scope check_c452535b2b0c_2.context = .yes ∧
      e.sameSubject check_c452535b2b0c_2.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_2.verbs, e.measure v check_c452535b2b0c_2.subject = .yes) ∧
    review check_c452535b2b0c_2 {e with outcome := f} = ((review check_c452535b2b0c_2 e).1, f check_c452535b2b0c_2.subject) :=
  ⟨recorded_iff check_c452535b2b0c_2 e, outcome_independent check_c452535b2b0c_2 e f⟩
example : tests check_c452535b2b0c_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五条（节选）　工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，发挥桥梁纽带和助手作用，加强民营经济组织经营者思想政治建设，加强对民营经济的服务，畅通和规范民营经济组织和民营经济人士诉求表达通道，引导民营经济组织和民营经济人士依法经营，更好维护民营经济组织和民营经济人士的合法权益。
制度和政策行动的记录与成效分核
-/
def check_c452535b2b0c_5 : Rule :=
  ⟨"工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，发挥桥梁纽带和助手作用，", ["加强"], "民营经济组织经营者思想政治建设，加强对民营经济的服务，畅通和规范民营经济组织和民营经济人士诉求表达通道，引导民营经济组织和民营经济人士依法经营，更好维护民营经济组织和民营经济人士的合法权益"⟩
theorem rule_c452535b2b0c_5 (e : Evidence) (f : String → Fact) :
    ((review check_c452535b2b0c_5 e).1 = .recorded ↔
      check_c452535b2b0c_5.verbs ≠ [] ∧ e.scope check_c452535b2b0c_5.context = .yes ∧
      e.sameSubject check_c452535b2b0c_5.subject = .yes ∧
      ∀ v ∈ check_c452535b2b0c_5.verbs, e.measure v check_c452535b2b0c_5.subject = .yes) ∧
    review check_c452535b2b0c_5 {e with outcome := f} = ((review check_c452535b2b0c_5 e).1, f check_c452535b2b0c_5.subject) :=
  ⟨recorded_iff check_c452535b2b0c_5 e, outcome_independent check_c452535b2b0c_5 e f⟩
example : tests check_c452535b2b0c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十六条（节选）　国内水路货物运输的运价，实行市场调节价。
制度和政策行动的记录与成效分核
-/
def check_8e8be50d9280_26 : Rule :=
  ⟨"国内水路货物运输的运价，", ["实行"], "市场调节价"⟩
theorem rule_8e8be50d9280_26 (e : Evidence) (f : String → Fact) :
    ((review check_8e8be50d9280_26 e).1 = .recorded ↔
      check_8e8be50d9280_26.verbs ≠ [] ∧ e.scope check_8e8be50d9280_26.context = .yes ∧
      e.sameSubject check_8e8be50d9280_26.subject = .yes ∧
      ∀ v ∈ check_8e8be50d9280_26.verbs, e.measure v check_8e8be50d9280_26.subject = .yes) ∧
    review check_8e8be50d9280_26 {e with outcome := f} = ((review check_8e8be50d9280_26 e).1, f check_8e8be50d9280_26.subject) :=
  ⟨recorded_iff check_8e8be50d9280_26 e, outcome_independent check_8e8be50d9280_26 e f⟩
example : tests check_8e8be50d9280_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十八条（节选）　国际水路货物运输提单格式实行报送备案制度。
制度和政策行动的记录与成效分核
-/
def check_8e8be50d9280_28 : Rule :=
  ⟨"国际水路货物运输提单格式", ["实行"], "报送备案制度"⟩
theorem rule_8e8be50d9280_28 (e : Evidence) (f : String → Fact) :
    ((review check_8e8be50d9280_28 e).1 = .recorded ↔
      check_8e8be50d9280_28.verbs ≠ [] ∧ e.scope check_8e8be50d9280_28.context = .yes ∧
      e.sameSubject check_8e8be50d9280_28.subject = .yes ∧
      ∀ v ∈ check_8e8be50d9280_28.verbs, e.measure v check_8e8be50d9280_28.subject = .yes) ∧
    review check_8e8be50d9280_28 {e with outcome := f} = ((review check_8e8be50d9280_28 e).1, f check_8e8be50d9280_28.subject) :=
  ⟨recorded_iff check_8e8be50d9280_28 e, outcome_independent check_8e8be50d9280_28 e f⟩
example : tests check_8e8be50d9280_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十八条（节选）　本市着力创造高品质商品和服务供给，对新型消费业态实行包容审慎监管，吸引更多国际国内知名商业主体和消费品牌集聚，引导和鼓励经营者创新消费模式和业态，引领带动消费升级，不断满足消费者新的需求。
制度和政策行动的记录与成效分核
-/
def check_f4f5dee5a30b_68 : Rule :=
  ⟨"本市着力创造高品质商品和服务供给，对新型消费业态", ["实行"], "包容审慎监管，吸引更多国际国内知名商业主体和消费品牌集聚，引导和鼓励经营者创新消费模式和业态，引领带动消费升级，不断满足消费者新的需求"⟩
theorem rule_f4f5dee5a30b_68 (e : Evidence) (f : String → Fact) :
    ((review check_f4f5dee5a30b_68 e).1 = .recorded ↔
      check_f4f5dee5a30b_68.verbs ≠ [] ∧ e.scope check_f4f5dee5a30b_68.context = .yes ∧
      e.sameSubject check_f4f5dee5a30b_68.subject = .yes ∧
      ∀ v ∈ check_f4f5dee5a30b_68.verbs, e.measure v check_f4f5dee5a30b_68.subject = .yes) ∧
    review check_f4f5dee5a30b_68 {e with outcome := f} = ((review check_f4f5dee5a30b_68 e).1, f check_f4f5dee5a30b_68.subject) :=
  ⟨recorded_iff check_f4f5dee5a30b_68 e, outcome_independent check_f4f5dee5a30b_68 e f⟩
example : tests check_f4f5dee5a30b_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第九条（节选）　开发区总公司可根据经营业务需要在开发区内建立有关专业公司。
制度和政策行动的记录与成效分核
-/
def check_572b20767c6d_9 : Rule :=
  ⟨"开发区总公司可根据经营业务需要在开发区内", ["建立"], "有关专业公司"⟩
theorem rule_572b20767c6d_9 (e : Evidence) (f : String → Fact) :
    ((review check_572b20767c6d_9 e).1 = .recorded ↔
      check_572b20767c6d_9.verbs ≠ [] ∧ e.scope check_572b20767c6d_9.context = .yes ∧
      e.sameSubject check_572b20767c6d_9.subject = .yes ∧
      ∀ v ∈ check_572b20767c6d_9.verbs, e.measure v check_572b20767c6d_9.subject = .yes) ∧
    review check_572b20767c6d_9 {e with outcome := f} = ((review check_572b20767c6d_9 e).1, f check_572b20767c6d_9.subject) :=
  ⟨recorded_iff check_572b20767c6d_9 e, outcome_independent check_572b20767c6d_9 e f⟩
example : tests check_572b20767c6d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十九条（节选）　开发区内建立培训基地，有计划地培训发展新兴技术产业所需要的中、高级的研究、开发、中试、生产、经营和管理人才以及技术工人。
制度和政策行动的记录与成效分核
-/
def check_572b20767c6d_19 : Rule :=
  ⟨"开发区内", ["建立"], "培训基地，有计划地培训发展新兴技术产业所需要的中、高级的研究、开发、中试、生产、经营和管理人才以及技术工人"⟩
theorem rule_572b20767c6d_19 (e : Evidence) (f : String → Fact) :
    ((review check_572b20767c6d_19 e).1 = .recorded ↔
      check_572b20767c6d_19.verbs ≠ [] ∧ e.scope check_572b20767c6d_19.context = .yes ∧
      e.sameSubject check_572b20767c6d_19.subject = .yes ∧
      ∀ v ∈ check_572b20767c6d_19.verbs, e.measure v check_572b20767c6d_19.subject = .yes) ∧
    review check_572b20767c6d_19 {e with outcome := f} = ((review check_572b20767c6d_19 e).1, f check_572b20767c6d_19.subject) :=
  ⟨recorded_iff check_572b20767c6d_19 e, outcome_independent check_572b20767c6d_19 e f⟩
example : tests check_572b20767c6d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十条（节选）　鼓励其投保相关的责任保险。
制度和政策行动的记录与成效分核
-/
def check_0ff6f9b14ffd_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "其投保相关的责任保险"⟩
theorem rule_0ff6f9b14ffd_10 (e : Evidence) (f : String → Fact) :
    ((review check_0ff6f9b14ffd_10 e).1 = .recorded ↔
      check_0ff6f9b14ffd_10.verbs ≠ [] ∧ e.scope check_0ff6f9b14ffd_10.context = .yes ∧
      e.sameSubject check_0ff6f9b14ffd_10.subject = .yes ∧
      ∀ v ∈ check_0ff6f9b14ffd_10.verbs, e.measure v check_0ff6f9b14ffd_10.subject = .yes) ∧
    review check_0ff6f9b14ffd_10 {e with outcome := f} = ((review check_0ff6f9b14ffd_10 e).1, f check_0ff6f9b14ffd_10.subject) :=
  ⟨recorded_iff check_0ff6f9b14ffd_10 e, outcome_independent check_0ff6f9b14ffd_10 e f⟩
example : tests check_0ff6f9b14ffd_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第十条（节选）　本市积极参与全球健康治理，加强健康促进领域的国际交流合作，开展人员、技术等交流活动，提升城市健康治理能力和水平。
制度和政策行动的记录与成效分核
-/
def check_998b11a0c8b4_10 : Rule :=
  ⟨"本市积极参与全球健康治理，", ["加强"], "健康促进领域的国际交流合作，开展人员、技术等交流活动，提升城市健康治理能力和水平"⟩
theorem rule_998b11a0c8b4_10 (e : Evidence) (f : String → Fact) :
    ((review check_998b11a0c8b4_10 e).1 = .recorded ↔
      check_998b11a0c8b4_10.verbs ≠ [] ∧ e.scope check_998b11a0c8b4_10.context = .yes ∧
      e.sameSubject check_998b11a0c8b4_10.subject = .yes ∧
      ∀ v ∈ check_998b11a0c8b4_10.verbs, e.measure v check_998b11a0c8b4_10.subject = .yes) ∧
    review check_998b11a0c8b4_10 {e with outcome := f} = ((review check_998b11a0c8b4_10 e).1, f check_998b11a0c8b4_10.subject) :=
  ⟨recorded_iff check_998b11a0c8b4_10 e, outcome_independent check_998b11a0c8b4_10 e f⟩
example : tests check_998b11a0c8b4_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十六条（节选）　本市完善中医药健康服务体系，拓展中医药公共卫生服务项目，将中医药适宜技术纳入常见病、多发病、慢性病防治，加强中医药健康养生文化的推广与传播，充分发挥中医药对提升市民健康素养的作用。
制度和政策行动的记录与成效分核
-/
def check_998b11a0c8b4_36 : Rule :=
  ⟨"本市", ["完善"], "中医药健康服务体系，拓展中医药公共卫生服务项目，将中医药适宜技术纳入常见病、多发病、慢性病防治，加强中医药健康养生文化的推广与传播，充分发挥中医药对提升市民健康素养的作用"⟩
theorem rule_998b11a0c8b4_36 (e : Evidence) (f : String → Fact) :
    ((review check_998b11a0c8b4_36 e).1 = .recorded ↔
      check_998b11a0c8b4_36.verbs ≠ [] ∧ e.scope check_998b11a0c8b4_36.context = .yes ∧
      e.sameSubject check_998b11a0c8b4_36.subject = .yes ∧
      ∀ v ∈ check_998b11a0c8b4_36.verbs, e.measure v check_998b11a0c8b4_36.subject = .yes) ∧
    review check_998b11a0c8b4_36 {e with outcome := f} = ((review check_998b11a0c8b4_36 e).1, f check_998b11a0c8b4_36.subject) :=
  ⟨recorded_iff check_998b11a0c8b4_36 e, outcome_independent check_998b11a0c8b4_36 e f⟩
example : tests check_998b11a0c8b4_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十一条（节选）　本市将碳达峰、碳中和工作纳入经济社会发展全局，推动经济社会发展全面绿色转型，加快形成节约资源和保护环境的产业结构、生产方式、生活方式、空间格局，实现生态优先、绿色低碳的高质量发展。
制度和政策行动的记录与成效分核
-/
def check_5065a928fc91_21 : Rule :=
  ⟨"本市将碳达峰、碳中和工作纳入经济社会发展全局，", ["推动"], "经济社会发展全面绿色转型，加快形成节约资源和保护环境的产业结构、生产方式、生活方式、空间格局，实现生态优先、绿色低碳的高质量发展"⟩
theorem rule_5065a928fc91_21 (e : Evidence) (f : String → Fact) :
    ((review check_5065a928fc91_21 e).1 = .recorded ↔
      check_5065a928fc91_21.verbs ≠ [] ∧ e.scope check_5065a928fc91_21.context = .yes ∧
      e.sameSubject check_5065a928fc91_21.subject = .yes ∧
      ∀ v ∈ check_5065a928fc91_21.verbs, e.measure v check_5065a928fc91_21.subject = .yes) ∧
    review check_5065a928fc91_21 {e with outcome := f} = ((review check_5065a928fc91_21 e).1, f check_5065a928fc91_21.subject) :=
  ⟨recorded_iff check_5065a928fc91_21 e, outcome_independent check_5065a928fc91_21 e f⟩
example : tests check_5065a928fc91_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第七十一条（节选）　本市推动石油、化工、钢铁、涉重金属排放、垃圾处置等重点排污单位定期向公众介绍企业的排污情况和污染防治情况，主动接受公众的监督。
制度和政策行动的记录与成效分核
-/
def check_5065a928fc91_71 : Rule :=
  ⟨"本市", ["推动"], "石油、化工、钢铁、涉重金属排放、垃圾处置等重点排污单位定期向公众介绍企业的排污情况和污染防治情况，主动接受公众的监督"⟩
theorem rule_5065a928fc91_71 (e : Evidence) (f : String → Fact) :
    ((review check_5065a928fc91_71 e).1 = .recorded ↔
      check_5065a928fc91_71.verbs ≠ [] ∧ e.scope check_5065a928fc91_71.context = .yes ∧
      e.sameSubject check_5065a928fc91_71.subject = .yes ∧
      ∀ v ∈ check_5065a928fc91_71.verbs, e.measure v check_5065a928fc91_71.subject = .yes) ∧
    review check_5065a928fc91_71 {e with outcome := f} = ((review check_5065a928fc91_71 e).1, f check_5065a928fc91_71.subject) :=
  ⟨recorded_iff check_5065a928fc91_71 e, outcome_independent check_5065a928fc91_71 e f⟩
example : tests check_5065a928fc91_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三条（节选）　本市以实现生活垃圾减量化、资源化、无害化为目标，建立健全生活垃圾分类投放、分类收集、分类运输、分类处置的全程分类体系，积极推进生活垃圾源头减量和资源循环利用。
制度和政策行动的记录与成效分核
-/
def check_247de5fb2342_3 : Rule :=
  ⟨"本市以实现生活垃圾减量化、资源化、无害化为目标，", ["建立健全"], "生活垃圾分类投放、分类收集、分类运输、分类处置的全程分类体系，积极推进生活垃圾源头减量和资源循环利用"⟩
theorem rule_247de5fb2342_3 (e : Evidence) (f : String → Fact) :
    ((review check_247de5fb2342_3 e).1 = .recorded ↔
      check_247de5fb2342_3.verbs ≠ [] ∧ e.scope check_247de5fb2342_3.context = .yes ∧
      e.sameSubject check_247de5fb2342_3.subject = .yes ∧
      ∀ v ∈ check_247de5fb2342_3.verbs, e.measure v check_247de5fb2342_3.subject = .yes) ∧
    review check_247de5fb2342_3 {e with outcome := f} = ((review check_247de5fb2342_3 e).1, f check_247de5fb2342_3.subject) :=
  ⟨recorded_iff check_247de5fb2342_3 e, outcome_independent check_247de5fb2342_3 e f⟩
example : tests check_247de5fb2342_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第六条（节选）　社会治安综合治理实行目标管理责任制。
制度和政策行动的记录与成效分核
-/
def check_b665fd80fd95_6 : Rule :=
  ⟨"社会治安综合治理", ["实行"], "目标管理责任制"⟩
theorem rule_b665fd80fd95_6 (e : Evidence) (f : String → Fact) :
    ((review check_b665fd80fd95_6 e).1 = .recorded ↔
      check_b665fd80fd95_6.verbs ≠ [] ∧ e.scope check_b665fd80fd95_6.context = .yes ∧
      e.sameSubject check_b665fd80fd95_6.subject = .yes ∧
      ∀ v ∈ check_b665fd80fd95_6.verbs, e.measure v check_b665fd80fd95_6.subject = .yes) ∧
    review check_b665fd80fd95_6 {e with outcome := f} = ((review check_b665fd80fd95_6 e).1, f check_b665fd80fd95_6.subject) :=
  ⟨recorded_iff check_b665fd80fd95_6 e, outcome_independent check_b665fd80fd95_6 e f⟩
example : tests check_b665fd80fd95_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第三条（节选）　社区公共文化服务坚持政府主导、社会参与、均衡发展、方便群众的原则，坚持把发展公益性文化事业作为保障人民基本文化权益的主要途径。
制度和政策行动的记录与成效分核
-/
def check_4634fbdddd88_3 : Rule :=
  ⟨"社区公共文化服务", ["坚持"], "政府主导、社会参与、均衡发展、方便群众的原则，坚持把发展公益性文化事业作为保障人民基本文化权益的主要途径"⟩
theorem rule_4634fbdddd88_3 (e : Evidence) (f : String → Fact) :
    ((review check_4634fbdddd88_3 e).1 = .recorded ↔
      check_4634fbdddd88_3.verbs ≠ [] ∧ e.scope check_4634fbdddd88_3.context = .yes ∧
      e.sameSubject check_4634fbdddd88_3.subject = .yes ∧
      ∀ v ∈ check_4634fbdddd88_3.verbs, e.measure v check_4634fbdddd88_3.subject = .yes) ∧
    review check_4634fbdddd88_3 {e with outcome := f} = ((review check_4634fbdddd88_3 e).1, f check_4634fbdddd88_3.subject) :=
  ⟨recorded_iff check_4634fbdddd88_3 e, outcome_independent check_4634fbdddd88_3 e f⟩
example : tests check_4634fbdddd88_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第九条（节选）　在国家有关部门指导下，开展禁毒执法、禁毒科研、禁毒教育等国际和地区合作交流。
制度和政策行动的记录与成效分核
-/
def check_65323869b786_9 : Rule :=
  ⟨"在国家有关部门指导下，", ["开展"], "禁毒执法、禁毒科研、禁毒教育等国际和地区合作交流"⟩
theorem rule_65323869b786_9 (e : Evidence) (f : String → Fact) :
    ((review check_65323869b786_9 e).1 = .recorded ↔
      check_65323869b786_9.verbs ≠ [] ∧ e.scope check_65323869b786_9.context = .yes ∧
      e.sameSubject check_65323869b786_9.subject = .yes ∧
      ∀ v ∈ check_65323869b786_9.verbs, e.measure v check_65323869b786_9.subject = .yes) ∧
    review check_65323869b786_9 {e with outcome := f} = ((review check_65323869b786_9 e).1, f check_65323869b786_9.subject) :=
  ⟨recorded_iff check_65323869b786_9 e, outcome_independent check_65323869b786_9 e f⟩
example : tests check_65323869b786_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十四条（节选）　鼓励吸毒人员自行到戒毒医疗机构、强制隔离戒毒等场所接受戒毒治疗。
制度和政策行动的记录与成效分核
-/
def check_65323869b786_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "吸毒人员自行到戒毒医疗机构、强制隔离戒毒等场所接受戒毒治疗"⟩
theorem rule_65323869b786_34 (e : Evidence) (f : String → Fact) :
    ((review check_65323869b786_34 e).1 = .recorded ↔
      check_65323869b786_34.verbs ≠ [] ∧ e.scope check_65323869b786_34.context = .yes ∧
      e.sameSubject check_65323869b786_34.subject = .yes ∧
      ∀ v ∈ check_65323869b786_34.verbs, e.measure v check_65323869b786_34.subject = .yes) ∧
    review check_65323869b786_34 {e with outcome := f} = ((review check_65323869b786_34 e).1, f check_65323869b786_34.subject) :=
  ⟨recorded_iff check_65323869b786_34 e, outcome_independent check_65323869b786_34 e f⟩
example : tests check_65323869b786_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十七条（节选）　根据戒毒治疗的不同阶段和戒毒人员的表现，实行逐步适应社会的分级和分期管理。
制度和政策行动的记录与成效分核
-/
def check_65323869b786_37 : Rule :=
  ⟨"根据戒毒治疗的不同阶段和戒毒人员的表现，", ["实行"], "逐步适应社会的分级和分期管理"⟩
theorem rule_65323869b786_37 (e : Evidence) (f : String → Fact) :
    ((review check_65323869b786_37 e).1 = .recorded ↔
      check_65323869b786_37.verbs ≠ [] ∧ e.scope check_65323869b786_37.context = .yes ∧
      e.sameSubject check_65323869b786_37.subject = .yes ∧
      ∀ v ∈ check_65323869b786_37.verbs, e.measure v check_65323869b786_37.subject = .yes) ∧
    review check_65323869b786_37 {e with outcome := f} = ((review check_65323869b786_37 e).1, f check_65323869b786_37.subject) :=
  ⟨recorded_iff check_65323869b786_37 e, outcome_independent check_65323869b786_37 e f⟩
example : tests check_65323869b786_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第十五条（节选）　本市对红色资源名录实行动态调整。
制度和政策行动的记录与成效分核
-/
def check_37432314a98e_15 : Rule :=
  ⟨"本市对红色资源名录", ["实行"], "动态调整"⟩
theorem rule_37432314a98e_15 (e : Evidence) (f : String → Fact) :
    ((review check_37432314a98e_15 e).1 = .recorded ↔
      check_37432314a98e_15.verbs ≠ [] ∧ e.scope check_37432314a98e_15.context = .yes ∧
      e.sameSubject check_37432314a98e_15.subject = .yes ∧
      ∀ v ∈ check_37432314a98e_15.verbs, e.measure v check_37432314a98e_15.subject = .yes) ∧
    review check_37432314a98e_15 {e with outcome := f} = ((review check_37432314a98e_15 e).1, f check_37432314a98e_15.subject) :=
  ⟨recorded_iff check_37432314a98e_15 e, outcome_independent check_37432314a98e_15 e f⟩
example : tests check_37432314a98e_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二条（节选）　本市罢免和补选各级人民代表大会代表，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
制度和政策行动的记录与成效分核
-/
def check_a0cea540447a_2 : Rule :=
  ⟨"本市罢免和补选各级人民代表大会代表，", ["坚持"], "中国共产党的领导，坚持充分发扬民主，坚持严格依法办事"⟩
theorem rule_a0cea540447a_2 (e : Evidence) (f : String → Fact) :
    ((review check_a0cea540447a_2 e).1 = .recorded ↔
      check_a0cea540447a_2.verbs ≠ [] ∧ e.scope check_a0cea540447a_2.context = .yes ∧
      e.sameSubject check_a0cea540447a_2.subject = .yes ∧
      ∀ v ∈ check_a0cea540447a_2.verbs, e.measure v check_a0cea540447a_2.subject = .yes) ∧
    review check_a0cea540447a_2 {e with outcome := f} = ((review check_a0cea540447a_2 e).1, f check_a0cea540447a_2.subject) :=
  ⟨recorded_iff check_a0cea540447a_2 e, outcome_independent check_a0cea540447a_2 e f⟩
example : tests check_a0cea540447a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第九条（节选）　本市与长江三角洲区域相关省市加强节水领域的合作，推动信息共享、相关标准规范协调统一、技术联合攻关，促进节水领域高质量协同发展。
制度和政策行动的记录与成效分核
-/
def check_00e95d6e8d64_9 : Rule :=
  ⟨"本市与长江三角洲区域相关省市", ["加强"], "节水领域的合作，推动信息共享、相关标准规范协调统一、技术联合攻关，促进节水领域高质量协同发展"⟩
theorem rule_00e95d6e8d64_9 (e : Evidence) (f : String → Fact) :
    ((review check_00e95d6e8d64_9 e).1 = .recorded ↔
      check_00e95d6e8d64_9.verbs ≠ [] ∧ e.scope check_00e95d6e8d64_9.context = .yes ∧
      e.sameSubject check_00e95d6e8d64_9.subject = .yes ∧
      ∀ v ∈ check_00e95d6e8d64_9.verbs, e.measure v check_00e95d6e8d64_9.subject = .yes) ∧
    review check_00e95d6e8d64_9 {e with outcome := f} = ((review check_00e95d6e8d64_9 e).1, f check_00e95d6e8d64_9.subject) :=
  ⟨recorded_iff check_00e95d6e8d64_9 e, outcome_independent check_00e95d6e8d64_9 e f⟩
example : tests check_00e95d6e8d64_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十三条（节选）　用水实行计量收费。
制度和政策行动的记录与成效分核
-/
def check_00e95d6e8d64_13 : Rule :=
  ⟨"用水", ["实行"], "计量收费"⟩
theorem rule_00e95d6e8d64_13 (e : Evidence) (f : String → Fact) :
    ((review check_00e95d6e8d64_13 e).1 = .recorded ↔
      check_00e95d6e8d64_13.verbs ≠ [] ∧ e.scope check_00e95d6e8d64_13.context = .yes ∧
      e.sameSubject check_00e95d6e8d64_13.subject = .yes ∧
      ∀ v ∈ check_00e95d6e8d64_13.verbs, e.measure v check_00e95d6e8d64_13.subject = .yes) ∧
    review check_00e95d6e8d64_13 {e with outcome := f} = ((review check_00e95d6e8d64_13 e).1, f check_00e95d6e8d64_13.subject) :=
  ⟨recorded_iff check_00e95d6e8d64_13 e, outcome_independent check_00e95d6e8d64_13 e f⟩
example : tests check_00e95d6e8d64_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三条（节选）　本市节能工作遵循政府引导、市场运作、技术推进和全社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_0ed908e1adff_3 : Rule :=
  ⟨"本市节能工作", ["遵循"], "政府引导、市场运作、技术推进和全社会参与的原则"⟩
theorem rule_0ed908e1adff_3 (e : Evidence) (f : String → Fact) :
    ((review check_0ed908e1adff_3 e).1 = .recorded ↔
      check_0ed908e1adff_3.verbs ≠ [] ∧ e.scope check_0ed908e1adff_3.context = .yes ∧
      e.sameSubject check_0ed908e1adff_3.subject = .yes ∧
      ∀ v ∈ check_0ed908e1adff_3.verbs, e.measure v check_0ed908e1adff_3.subject = .yes) ∧
    review check_0ed908e1adff_3 {e with outcome := f} = ((review check_0ed908e1adff_3 e).1, f check_0ed908e1adff_3.subject) :=
  ⟨recorded_iff check_0ed908e1adff_3 e, outcome_independent check_0ed908e1adff_3 e f⟩
example : tests check_0ed908e1adff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第二十一条（节选）　本市对车辆号牌的发放实行总量调控。
制度和政策行动的记录与成效分核
-/
def check_6554fedcb342_21 : Rule :=
  ⟨"本市对车辆号牌的发放", ["实行"], "总量调控"⟩
theorem rule_6554fedcb342_21 (e : Evidence) (f : String → Fact) :
    ((review check_6554fedcb342_21 e).1 = .recorded ↔
      check_6554fedcb342_21.verbs ≠ [] ∧ e.scope check_6554fedcb342_21.context = .yes ∧
      e.sameSubject check_6554fedcb342_21.subject = .yes ∧
      ∀ v ∈ check_6554fedcb342_21.verbs, e.measure v check_6554fedcb342_21.subject = .yes) ∧
    review check_6554fedcb342_21 {e with outcome := f} = ((review check_6554fedcb342_21 e).1, f check_6554fedcb342_21.subject) :=
  ⟨recorded_iff check_6554fedcb342_21 e, outcome_independent check_6554fedcb342_21 e f⟩
example : tests check_6554fedcb342_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第五十八条（节选）　本市对食品生产加工小作坊生产加工的食品实行品种目录管理；
制度和政策行动的记录与成效分核
-/
def check_aabc3adf7d85_58 : Rule :=
  ⟨"本市对食品生产加工小作坊生产加工的食品", ["实行"], "品种目录管理"⟩
theorem rule_aabc3adf7d85_58 (e : Evidence) (f : String → Fact) :
    ((review check_aabc3adf7d85_58 e).1 = .recorded ↔
      check_aabc3adf7d85_58.verbs ≠ [] ∧ e.scope check_aabc3adf7d85_58.context = .yes ∧
      e.sameSubject check_aabc3adf7d85_58.subject = .yes ∧
      ∀ v ∈ check_aabc3adf7d85_58.verbs, e.measure v check_aabc3adf7d85_58.subject = .yes) ∧
    review check_aabc3adf7d85_58 {e with outcome := f} = ((review check_aabc3adf7d85_58 e).1, f check_aabc3adf7d85_58.subject) :=
  ⟨recorded_iff check_aabc3adf7d85_58 e, outcome_independent check_aabc3adf7d85_58 e f⟩
example : tests check_aabc3adf7d85_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四十五条（节选）　本市积极构建与台湾地区高等教育合作交流平台，支持教育工作者交流教育发展理念，加强学生交流互动，做好招收台湾学生来本市学习、就业工作。
制度和政策行动的记录与成效分核
-/
def check_5afeaa5b644d_45 : Rule :=
  ⟨"本市积极构建与台湾地区高等教育合作交流平台，", ["支持"], "教育工作者交流教育发展理念，加强学生交流互动，做好招收台湾学生来本市学习、就业工作"⟩
theorem rule_5afeaa5b644d_45 (e : Evidence) (f : String → Fact) :
    ((review check_5afeaa5b644d_45 e).1 = .recorded ↔
      check_5afeaa5b644d_45.verbs ≠ [] ∧ e.scope check_5afeaa5b644d_45.context = .yes ∧
      e.sameSubject check_5afeaa5b644d_45.subject = .yes ∧
      ∀ v ∈ check_5afeaa5b644d_45.verbs, e.measure v check_5afeaa5b644d_45.subject = .yes) ∧
    review check_5afeaa5b644d_45 {e with outcome := f} = ((review check_5afeaa5b644d_45 e).1, f check_5afeaa5b644d_45.subject) :=
  ⟨recorded_iff check_5afeaa5b644d_45 e, outcome_independent check_5afeaa5b644d_45 e f⟩
example : tests check_5afeaa5b644d_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十九条（节选）　滨水公共空间推行慢行设施、公共绿地等设施维护养护以及清扫、保洁作业的综合养护，提高维护养护的质量和效率。
制度和政策行动的记录与成效分核
-/
def check_4eb9d9312d05_39 : Rule :=
  ⟨"滨水公共空间", ["推行"], "慢行设施、公共绿地等设施维护养护以及清扫、保洁作业的综合养护，提高维护养护的质量和效率"⟩
theorem rule_4eb9d9312d05_39 (e : Evidence) (f : String → Fact) :
    ((review check_4eb9d9312d05_39 e).1 = .recorded ↔
      check_4eb9d9312d05_39.verbs ≠ [] ∧ e.scope check_4eb9d9312d05_39.context = .yes ∧
      e.sameSubject check_4eb9d9312d05_39.subject = .yes ∧
      ∀ v ∈ check_4eb9d9312d05_39.verbs, e.measure v check_4eb9d9312d05_39.subject = .yes) ∧
    review check_4eb9d9312d05_39 {e with outcome := f} = ((review check_4eb9d9312d05_39 e).1, f check_4eb9d9312d05_39.subject) :=
  ⟨recorded_iff check_4eb9d9312d05_39 e, outcome_independent check_4eb9d9312d05_39 e f⟩
example : tests check_4eb9d9312d05_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第九条（节选）　临港新片区实行市场主体登记确认制。
制度和政策行动的记录与成效分核
-/
def check_cfdad18b2283_9 : Rule :=
  ⟨"临港新片区", ["实行"], "市场主体登记确认制"⟩
theorem rule_cfdad18b2283_9 (e : Evidence) (f : String → Fact) :
    ((review check_cfdad18b2283_9 e).1 = .recorded ↔
      check_cfdad18b2283_9.verbs ≠ [] ∧ e.scope check_cfdad18b2283_9.context = .yes ∧
      e.sameSubject check_cfdad18b2283_9.subject = .yes ∧
      ∀ v ∈ check_cfdad18b2283_9.verbs, e.measure v check_cfdad18b2283_9.subject = .yes) ∧
    review check_cfdad18b2283_9 {e with outcome := f} = ((review check_cfdad18b2283_9 e).1, f check_cfdad18b2283_9.subject) :=
  ⟨recorded_iff check_cfdad18b2283_9 e, outcome_independent check_cfdad18b2283_9 e f⟩
example : tests check_cfdad18b2283_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第三十二条（节选）　本市根据国家部署，以临港新片区为先导，推进国际数据港建设，构建国际互联网数据专用通道、新型互联网交换中心等新型基础设施，打造全球数据汇聚流转枢纽平台。
制度和政策行动的记录与成效分核
-/
def check_cfdad18b2283_32 : Rule :=
  ⟨"本市根据国家部署，以临港新片区为先导，", ["推进"], "国际数据港建设，构建国际互联网数据专用通道、新型互联网交换中心等新型基础设施，打造全球数据汇聚流转枢纽平台"⟩
theorem rule_cfdad18b2283_32 (e : Evidence) (f : String → Fact) :
    ((review check_cfdad18b2283_32 e).1 = .recorded ↔
      check_cfdad18b2283_32.verbs ≠ [] ∧ e.scope check_cfdad18b2283_32.context = .yes ∧
      e.sameSubject check_cfdad18b2283_32.subject = .yes ∧
      ∀ v ∈ check_cfdad18b2283_32.verbs, e.measure v check_cfdad18b2283_32.subject = .yes) ∧
    review check_cfdad18b2283_32 {e with outcome := f} = ((review check_cfdad18b2283_32 e).1, f check_cfdad18b2283_32.subject) :=
  ⟨recorded_iff check_cfdad18b2283_32 e, outcome_independent check_cfdad18b2283_32 e f⟩
example : tests check_cfdad18b2283_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第五十一条（节选）　临港新片区依法保障新就业形态劳动者的基本权利和劳动权益，完善平台型企业劳动用工制度，推进平台就业人员职业伤害保障试点。
制度和政策行动的记录与成效分核
-/
def check_cfdad18b2283_51 : Rule :=
  ⟨"临港新片区依法保障新就业形态劳动者的基本权利和劳动权益，", ["完善"], "平台型企业劳动用工制度，推进平台就业人员职业伤害保障试点"⟩
theorem rule_cfdad18b2283_51 (e : Evidence) (f : String → Fact) :
    ((review check_cfdad18b2283_51 e).1 = .recorded ↔
      check_cfdad18b2283_51.verbs ≠ [] ∧ e.scope check_cfdad18b2283_51.context = .yes ∧
      e.sameSubject check_cfdad18b2283_51.subject = .yes ∧
      ∀ v ∈ check_cfdad18b2283_51.verbs, e.measure v check_cfdad18b2283_51.subject = .yes) ∧
    review check_cfdad18b2283_51 {e with outcome := f} = ((review check_cfdad18b2283_51 e).1, f check_cfdad18b2283_51.subject) :=
  ⟨recorded_iff check_cfdad18b2283_51 e, outcome_independent check_cfdad18b2283_51 e f⟩
example : tests check_cfdad18b2283_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第七条（节选）　本市加强自贸试验区与国内其他自由贸易试验区对接合作，推动自贸试验区建设融入长三角区域一体化高质量发展、长江经济带高质量发展等国家战略，服务共建“一带一路”倡议，形成优势互补、各具特色、共建共享的协同发展格局。
制度和政策行动的记录与成效分核
-/
def check_61edc11408c6_7 : Rule :=
  ⟨"本市", ["加强"], "自贸试验区与国内其他自由贸易试验区对接合作，推动自贸试验区建设融入长三角区域一体化高质量发展、长江经济带高质量发展等国家战略，服务共建“一带一路”倡议，形成优势互补、各具特色、共建共享的协同发展格局"⟩
theorem rule_61edc11408c6_7 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_7 e).1 = .recorded ↔
      check_61edc11408c6_7.verbs ≠ [] ∧ e.scope check_61edc11408c6_7.context = .yes ∧
      e.sameSubject check_61edc11408c6_7.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_7.verbs, e.measure v check_61edc11408c6_7.subject = .yes) ∧
    review check_61edc11408c6_7 {e with outcome := f} = ((review check_61edc11408c6_7 e).1, f check_61edc11408c6_7.subject) :=
  ⟨recorded_iff check_61edc11408c6_7 e, outcome_independent check_61edc11408c6_7 e f⟩
example : tests check_61edc11408c6_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第八条（节选）　中国（上海）自由贸易试验区推进工作领导小组办公室设在市发展改革部门，承担领导小组日常工作。
制度和政策行动的记录与成效分核
-/
def check_61edc11408c6_8 : Rule :=
  ⟨"中国（上海）自由贸易试验区", ["推进"], "工作领导小组办公室设在市发展改革部门，承担领导小组日常工作"⟩
theorem rule_61edc11408c6_8 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_8 e).1 = .recorded ↔
      check_61edc11408c6_8.verbs ≠ [] ∧ e.scope check_61edc11408c6_8.context = .yes ∧
      e.sameSubject check_61edc11408c6_8.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_8.verbs, e.measure v check_61edc11408c6_8.subject = .yes) ∧
    review check_61edc11408c6_8 {e with outcome := f} = ((review check_61edc11408c6_8 e).1, f check_61edc11408c6_8.subject) :=
  ⟨recorded_iff check_61edc11408c6_8 e, outcome_independent check_61edc11408c6_8 e f⟩
example : tests check_61edc11408c6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十九条（节选）　本市构建世界级高端产业集群，加快推进新型工业化，强化全产业链集成创新，培育发展新质生产力，增强经济发展新动能，提升国际竞争新优势。
制度和政策行动的记录与成效分核
-/
def check_61edc11408c6_39 : Rule :=
  ⟨"本市构建世界级高端产业集群，", ["加快"], "推进新型工业化，强化全产业链集成创新，培育发展新质生产力，增强经济发展新动能，提升国际竞争新优势"⟩
theorem rule_61edc11408c6_39 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_39 e).1 = .recorded ↔
      check_61edc11408c6_39.verbs ≠ [] ∧ e.scope check_61edc11408c6_39.context = .yes ∧
      e.sameSubject check_61edc11408c6_39.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_39.verbs, e.measure v check_61edc11408c6_39.subject = .yes) ∧
    review check_61edc11408c6_39 {e with outcome := f} = ((review check_61edc11408c6_39 e).1, f check_61edc11408c6_39.subject) :=
  ⟨recorded_iff check_61edc11408c6_39 e, outcome_independent check_61edc11408c6_39 e f⟩
example : tests check_61edc11408c6_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十二条（节选）　市场监管等部门支持自贸试验区健全商事登记体制机制，在经营项目梯度管理基础上，通过优化登记事项记载方式等途径，深化经营范围登记改革，实现经营主体自主申报、自主展示、自主调整经营范围。
制度和政策行动的记录与成效分核
-/
def check_61edc11408c6_62 : Rule :=
  ⟨"市场监管等部门", ["支持"], "自贸试验区健全商事登记体制机制，在经营项目梯度管理基础上，通过优化登记事项记载方式等途径，深化经营范围登记改革，实现经营主体自主申报、自主展示、自主调整经营范围"⟩
theorem rule_61edc11408c6_62 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_62 e).1 = .recorded ↔
      check_61edc11408c6_62.verbs ≠ [] ∧ e.scope check_61edc11408c6_62.context = .yes ∧
      e.sameSubject check_61edc11408c6_62.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_62.verbs, e.measure v check_61edc11408c6_62.subject = .yes) ∧
    review check_61edc11408c6_62 {e with outcome := f} = ((review check_61edc11408c6_62 e).1, f check_61edc11408c6_62.subject) :=
  ⟨recorded_iff check_61edc11408c6_62 e, outcome_independent check_61edc11408c6_62 e f⟩
example : tests check_61edc11408c6_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
