import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十三条（节选）　城乡规划确定的铁路、公路、机场、道路、广场、绿地、公共交通、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、湿地、防汛通道、消防通道及设施、人防工程、垃圾填埋场及焚烧厂、污水处理厂和教育、文化、体育、医疗卫生等公共服务设施的用地以及其他需要依法保护的用地，禁止擅自改变用途。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4bcc27febdad_33 : Rule :=
  ⟨"城乡规划确定的铁路、公路、机场、道路、广场、绿地、公共交通、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、湿地、防汛通道、消防通道及设施、人防工程、垃圾填埋场及焚烧厂、污水处理厂和教育、文化、体育、医疗卫生等公共服务设施的用地以及其他需要依法保护的用地，", "本分句依上下文确定的适用主体", "", "擅自改变用途", .ban⟩
theorem rule_4bcc27febdad_33 (e : Evidence) :
    review check_4bcc27febdad_33 e = outcome check_4bcc27febdad_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcc27febdad_33.context = .yes ∧ e.party check_4bcc27febdad_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcc27febdad_33.action = .yes ∧ qualification check_4bcc27febdad_33 e = .yes :=
  review_iff check_4bcc27febdad_33 e
example : tests check_4bcc27febdad_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三条（节选）　未成年人保护工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循尊重人格尊严、平等对待，适应未成年人身心发展规律和特点，教育与保护、预防与矫治相结合的原则。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_99d6c6655cee_3 : Rule :=
  ⟨"未成年人保护工作，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循尊重人格尊严、平等对待，适应未成年人身心发展规律和特点，教育与保护、预防与矫治相结合的原则", .duty⟩
theorem rule_99d6c6655cee_3 (e : Evidence) :
    review check_99d6c6655cee_3 e = outcome check_99d6c6655cee_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_99d6c6655cee_3.context = .yes ∧ e.party check_99d6c6655cee_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99d6c6655cee_3.action = .yes ∧ qualification check_99d6c6655cee_3 e = .yes :=
  review_iff check_99d6c6655cee_3 e
example : tests check_99d6c6655cee_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第二十五条（节选）　按照湿地保护规划利用湿地资源，应当维护湿地资源的可持续利用，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a11f916d54c_25 : Rule :=
  ⟨"按照湿地保护规划利用湿地资源，", "本分句依上下文确定的适用主体", "", "维护湿地资源的可持续利用", .duty⟩
theorem rule_3a11f916d54c_25 (e : Evidence) :
    review check_3a11f916d54c_25 e = outcome check_3a11f916d54c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a11f916d54c_25.context = .yes ∧ e.party check_3a11f916d54c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a11f916d54c_25.action = .yes ∧ qualification check_3a11f916d54c_25 e = .yes :=
  review_iff check_3a11f916d54c_25 e
example : tests check_3a11f916d54c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第十条（节选）　对重点建设项目、科研项目以及城市基础设施建设所需资金，应当予以保障。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5fef78e1f209_10 : Rule :=
  ⟨"对重点建设项目、科研项目以及城市基础设施建设所需资金，", "本分句依上下文确定的适用主体", "", "予以保障", .duty⟩
theorem rule_5fef78e1f209_10 (e : Evidence) :
    review check_5fef78e1f209_10 e = outcome check_5fef78e1f209_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fef78e1f209_10.context = .yes ∧ e.party check_5fef78e1f209_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fef78e1f209_10.action = .yes ∧ qualification check_5fef78e1f209_10 e = .yes :=
  review_iff check_5fef78e1f209_10 e
example : tests check_5fef78e1f209_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
