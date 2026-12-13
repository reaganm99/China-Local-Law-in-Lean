import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第三十七条（节选）　城乡规划确定的铁路、道路、轨道交通、机场、公园、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、自然保护区、风景名胜保护区、文物保护区、防汛通道、消防通道、公交场站、公厕、垃圾中转站、垃圾填埋场及焚烧厂、污水处理厂和中小学校、幼儿园、文化体育等公共服务设施用地以及其他需要依法保护的用地，不得擅自改变使用性质，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_61601bbe5521_37 : Rule :=
  ⟨"城乡规划确定的铁路、道路、轨道交通、机场、公园、绿地、输配电设施及输电线路走廊、通信设施、广播电视设施、管道设施、河道、水库、水源地、自然保护区、风景名胜保护区、文物保护区、防汛通道、消防通道、公交场站、公厕、垃圾中转站、垃圾填埋场及焚烧厂、污水处理厂和中小学校、幼儿园、文化体育等公共服务设施用地以及其他需要依法保护的用地，", "本分句依上下文确定的适用主体", "擅自", "改变使用性质", .ban⟩
theorem rule_61601bbe5521_37 (e : Evidence) :
    review check_61601bbe5521_37 e = outcome check_61601bbe5521_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_61601bbe5521_37.context = .yes ∧ e.party check_61601bbe5521_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61601bbe5521_37.action = .yes ∧ qualification check_61601bbe5521_37 e = .yes :=
  review_iff check_61601bbe5521_37 e
example : tests check_61601bbe5521_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十四条（节选）　禁止损坏、擅自拆卸城市道路照明设施，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dacd27a390c5_44 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "损坏、擅自拆卸城市道路照明设施", .ban⟩
theorem rule_dacd27a390c5_44 (e : Evidence) :
    review check_dacd27a390c5_44 e = outcome check_dacd27a390c5_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_dacd27a390c5_44.context = .yes ∧ e.party check_dacd27a390c5_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dacd27a390c5_44.action = .yes ∧ qualification check_dacd27a390c5_44 e = .yes :=
  review_iff check_dacd27a390c5_44 e
example : tests check_dacd27a390c5_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十四条（节选）　市政工程管理执法人员应当秉公执法，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dacd27a390c5_54 : Rule :=
  ⟨"本条适用范围与共同条件", "市政工程管理执法人员", "", "秉公执法", .duty⟩
theorem rule_dacd27a390c5_54 (e : Evidence) :
    review check_dacd27a390c5_54 e = outcome check_dacd27a390c5_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_dacd27a390c5_54.context = .yes ∧ e.party check_dacd27a390c5_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dacd27a390c5_54.action = .yes ∧ qualification check_dacd27a390c5_54 e = .yes :=
  review_iff check_dacd27a390c5_54 e
example : tests check_dacd27a390c5_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十一条（节选）　前款规定的设施，管理单位应当加强日常检查，保证设施完好、运行正常、整洁有序。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e743afd45c70_31 : Rule :=
  ⟨"前款规定的设施", "管理单位", "", "加强日常检查，保证设施完好、运行正常、整洁有序", .duty⟩
theorem rule_e743afd45c70_31 (e : Evidence) :
    review check_e743afd45c70_31 e = outcome check_e743afd45c70_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e743afd45c70_31.context = .yes ∧ e.party check_e743afd45c70_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e743afd45c70_31.action = .yes ∧ qualification check_e743afd45c70_31 e = .yes :=
  review_iff check_e743afd45c70_31 e
example : tests check_e743afd45c70_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
