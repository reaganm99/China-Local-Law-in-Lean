import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第三条（节选）　出租房屋居住安全管理遵循源头预防、部门协同、属地管理、综合治理、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_04ff206d1311_3 : Rule :=
  ⟨"出租房屋居住安全管理", ["遵循"], "源头预防、部门协同、属地管理、综合治理、公众参与的原则"⟩
theorem rule_04ff206d1311_3 (e : Evidence) (f : String → Fact) :
    ((review check_04ff206d1311_3 e).1 = .recorded ↔
      check_04ff206d1311_3.verbs ≠ [] ∧ e.scope check_04ff206d1311_3.context = .yes ∧
      e.sameSubject check_04ff206d1311_3.subject = .yes ∧
      ∀ v ∈ check_04ff206d1311_3.verbs, e.measure v check_04ff206d1311_3.subject = .yes) ∧
    review check_04ff206d1311_3 {e with outcome := f} = ((review check_04ff206d1311_3 e).1, f check_04ff206d1311_3.subject) :=
  ⟨recorded_iff check_04ff206d1311_3 e, outcome_independent check_04ff206d1311_3 e f⟩
example : tests check_04ff206d1311_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三条（节选）　基层法治建设坚持中国共产党的领导，坚持以人民为中心，坚持改革创新，坚持系统观念，坚持运用法治思维和法治方式促进提升基层治理体系和治理能力现代化水平。
制度和政策行动的记录与成效分核
-/
def check_e1b40d7d1d8a_3 : Rule :=
  ⟨"基层法治建设", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持改革创新，坚持系统观念，坚持运用法治思维和法治方式促进提升基层治理体系和治理能力现代化水平"⟩
theorem rule_e1b40d7d1d8a_3 (e : Evidence) (f : String → Fact) :
    ((review check_e1b40d7d1d8a_3 e).1 = .recorded ↔
      check_e1b40d7d1d8a_3.verbs ≠ [] ∧ e.scope check_e1b40d7d1d8a_3.context = .yes ∧
      e.sameSubject check_e1b40d7d1d8a_3.subject = .yes ∧
      ∀ v ∈ check_e1b40d7d1d8a_3.verbs, e.measure v check_e1b40d7d1d8a_3.subject = .yes) ∧
    review check_e1b40d7d1d8a_3 {e with outcome := f} = ((review check_e1b40d7d1d8a_3 e).1, f check_e1b40d7d1d8a_3.subject) :=
  ⟨recorded_iff check_e1b40d7d1d8a_3 e, outcome_independent check_e1b40d7d1d8a_3 e f⟩
example : tests check_e1b40d7d1d8a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三条（节选）　平安建设坚持中国共产党的领导，坚持以人民为中心，贯彻落实总体国家安全观，坚持系统治理、依法治理、综合治理、源头治理，建设更高水平的平安苏州。
制度和政策行动的记录与成效分核
-/
def check_9dab65973c46_3 : Rule :=
  ⟨"平安建设", ["坚持"], "中国共产党的领导，坚持以人民为中心，贯彻落实总体国家安全观，坚持系统治理、依法治理、综合治理、源头治理，建设更高水平的平安苏州"⟩
theorem rule_9dab65973c46_3 (e : Evidence) (f : String → Fact) :
    ((review check_9dab65973c46_3 e).1 = .recorded ↔
      check_9dab65973c46_3.verbs ≠ [] ∧ e.scope check_9dab65973c46_3.context = .yes ∧
      e.sameSubject check_9dab65973c46_3.subject = .yes ∧
      ∀ v ∈ check_9dab65973c46_3.verbs, e.measure v check_9dab65973c46_3.subject = .yes) ∧
    review check_9dab65973c46_3 {e with outcome := f} = ((review check_9dab65973c46_3 e).1, f check_9dab65973c46_3.subject) :=
  ⟨recorded_iff check_9dab65973c46_3 e, outcome_independent check_9dab65973c46_3 e f⟩
example : tests check_9dab65973c46_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第七条（节选）　在融入和服务长三角一体化发展，推进苏南国家自主创新示范区、中国（江苏）自由贸易试验区苏州片区等建设进程中，鼓励开展数据标准化体系、数据安全流动技术、数字认证体系、数据处理机制等的对接，支持数据区域合作、跨域协同。
制度和政策行动的记录与成效分核
-/
def check_d4fabcc0b2f3_7 : Rule :=
  ⟨"在融入和服务长三角一体化发展，", ["推进"], "苏南国家自主创新示范区、中国（江苏）自由贸易试验区苏州片区等建设进程中，鼓励开展数据标准化体系、数据安全流动技术、数字认证体系、数据处理机制等的对接，支持数据区域合作、跨域协同"⟩
theorem rule_d4fabcc0b2f3_7 (e : Evidence) (f : String → Fact) :
    ((review check_d4fabcc0b2f3_7 e).1 = .recorded ↔
      check_d4fabcc0b2f3_7.verbs ≠ [] ∧ e.scope check_d4fabcc0b2f3_7.context = .yes ∧
      e.sameSubject check_d4fabcc0b2f3_7.subject = .yes ∧
      ∀ v ∈ check_d4fabcc0b2f3_7.verbs, e.measure v check_d4fabcc0b2f3_7.subject = .yes) ∧
    review check_d4fabcc0b2f3_7 {e with outcome := f} = ((review check_d4fabcc0b2f3_7 e).1, f check_d4fabcc0b2f3_7.subject) :=
  ⟨recorded_iff check_d4fabcc0b2f3_7 e, outcome_independent check_d4fabcc0b2f3_7 e f⟩
example : tests check_d4fabcc0b2f3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第九条（节选）　全面实行河长制，落实河道管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水污染防治、水资源保护、水域空间管控、水环境提升、水生态修复等工作，维护河道健康生命和河道公共安全，提升河道综合功能。
制度和政策行动的记录与成效分核
-/
def check_11feb2690c8f_9 : Rule :=
  ⟨"全面", ["实行"], "河长制，落实河道管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水污染防治、水资源保护、水域空间管控、水环境提升、水生态修复等工作，维护河道健康生命和河道公共安全，提升河道综合功能"⟩
theorem rule_11feb2690c8f_9 (e : Evidence) (f : String → Fact) :
    ((review check_11feb2690c8f_9 e).1 = .recorded ↔
      check_11feb2690c8f_9.verbs ≠ [] ∧ e.scope check_11feb2690c8f_9.context = .yes ∧
      e.sameSubject check_11feb2690c8f_9.subject = .yes ∧
      ∀ v ∈ check_11feb2690c8f_9.verbs, e.measure v check_11feb2690c8f_9.subject = .yes) ∧
    review check_11feb2690c8f_9 {e with outcome := f} = ((review check_11feb2690c8f_9 e).1, f check_11feb2690c8f_9.subject) :=
  ⟨recorded_iff check_11feb2690c8f_9 e, outcome_independent check_11feb2690c8f_9 e f⟩
example : tests check_11feb2690c8f_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第三条（节选）　本市精神卫生工作坚持预防为主、防治结合、广泛覆盖、重点干预、依法管理的方针，建立政府主导、部门合作、社会参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_d5bf01dbb330_3 : Rule :=
  ⟨"本市精神卫生工作", ["坚持"], "预防为主、防治结合、广泛覆盖、重点干预、依法管理的方针，建立政府主导、部门合作、社会参与的工作机制"⟩
theorem rule_d5bf01dbb330_3 (e : Evidence) (f : String → Fact) :
    ((review check_d5bf01dbb330_3 e).1 = .recorded ↔
      check_d5bf01dbb330_3.verbs ≠ [] ∧ e.scope check_d5bf01dbb330_3.context = .yes ∧
      e.sameSubject check_d5bf01dbb330_3.subject = .yes ∧
      ∀ v ∈ check_d5bf01dbb330_3.verbs, e.measure v check_d5bf01dbb330_3.subject = .yes) ∧
    review check_d5bf01dbb330_3 {e with outcome := f} = ((review check_d5bf01dbb330_3 e).1, f check_d5bf01dbb330_3.subject) :=
  ⟨recorded_iff check_d5bf01dbb330_3 e, outcome_independent check_d5bf01dbb330_3 e f⟩
example : tests check_d5bf01dbb330_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第四条（节选）　防洪工程实行专业管理和统一管理与分级管理相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_0f3546ea7ea9_4 : Rule :=
  ⟨"防洪工程", ["实行"], "专业管理和统一管理与分级管理相结合的原则"⟩
theorem rule_0f3546ea7ea9_4 (e : Evidence) (f : String → Fact) :
    ((review check_0f3546ea7ea9_4 e).1 = .recorded ↔
      check_0f3546ea7ea9_4.verbs ≠ [] ∧ e.scope check_0f3546ea7ea9_4.context = .yes ∧
      e.sameSubject check_0f3546ea7ea9_4.subject = .yes ∧
      ∀ v ∈ check_0f3546ea7ea9_4.verbs, e.measure v check_0f3546ea7ea9_4.subject = .yes) ∧
    review check_0f3546ea7ea9_4 {e with outcome := f} = ((review check_0f3546ea7ea9_4 e).1, f check_0f3546ea7ea9_4.subject) :=
  ⟨recorded_iff check_0f3546ea7ea9_4 e, outcome_independent check_0f3546ea7ea9_4 e f⟩
example : tests check_0f3546ea7ea9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
