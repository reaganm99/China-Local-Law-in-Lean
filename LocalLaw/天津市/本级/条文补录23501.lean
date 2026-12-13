import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十九条（节选）　（四）违法行为构成犯罪的，应当移送司法机关。
同一事项的主体范围与履行义务
-/
def check_fdd56c4e47df_19 : Rule :=
  ⟨"（四）违法行为构成犯罪的", "依原条核实的行为主体或事项", "", "移送司法机关", .duty⟩
theorem rule_fdd56c4e47df_19 (e : Evidence) :
    review check_fdd56c4e47df_19 e = outcome check_fdd56c4e47df_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdd56c4e47df_19.context = .yes ∧ e.party check_fdd56c4e47df_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdd56c4e47df_19.action = .yes ∧ qualification check_fdd56c4e47df_19 e = .yes :=
  review_iff check_fdd56c4e47df_19 e
example : tests check_fdd56c4e47df_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第四条（节选）　对见义勇为人员的奖励和保护，应当坚持公开、公平、公正、及时，坚持政府主导和社会参与相结合，精神鼓励和物质奖励相结合，抚恤优待和社会保障相结合的原则。
同一事项的主体范围与履行义务
-/
def check_43572fc1f7f1_4 : Rule :=
  ⟨"对见义勇为人员的奖励和保护", "依原条核实的行为主体或事项", "", "坚持公开、公平、公正、及时，坚持政府主导和社会参与相结合，精神鼓励和物质奖励相结合，抚恤优待和社会保障相结合的原则", .duty⟩
theorem rule_43572fc1f7f1_4 (e : Evidence) :
    review check_43572fc1f7f1_4 e = outcome check_43572fc1f7f1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_43572fc1f7f1_4.context = .yes ∧ e.party check_43572fc1f7f1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43572fc1f7f1_4.action = .yes ∧ qualification check_43572fc1f7f1_4 e = .yes :=
  review_iff check_43572fc1f7f1_4 e
example : tests check_43572fc1f7f1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十七条（节选）　新安装和自行改装的计量器具，必须经计量检定机构检定合格后，方准使用。
同一事项的主体范围与履行义务
-/
def check_7a93d9ae69e7_17 : Rule :=
  ⟨"新安装和自行改装的计量器具", "依原条核实的行为主体或事项", "", "经计量检定机构检定合格后，方准使用", .duty⟩
theorem rule_7a93d9ae69e7_17 (e : Evidence) :
    review check_7a93d9ae69e7_17 e = outcome check_7a93d9ae69e7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a93d9ae69e7_17.context = .yes ∧ e.party check_7a93d9ae69e7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a93d9ae69e7_17.action = .yes ∧ qualification check_7a93d9ae69e7_17 e = .yes :=
  review_iff check_7a93d9ae69e7_17 e
example : tests check_7a93d9ae69e7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十四条（节选）　禁止违法猎捕、杀害野生动物。
同一事项的主体范围与禁止行为
-/
def check_898ca07b41fa_24 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "违法猎捕、杀害野生动物", .ban⟩
theorem rule_898ca07b41fa_24 (e : Evidence) :
    review check_898ca07b41fa_24 e = outcome check_898ca07b41fa_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_898ca07b41fa_24.context = .yes ∧ e.party check_898ca07b41fa_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898ca07b41fa_24.action = .yes ∧ qualification check_898ca07b41fa_24 e = .yes :=
  review_iff check_898ca07b41fa_24 e
example : tests check_898ca07b41fa_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十八条（节选）　人工繁育野生动物的，应当采取安全措施，防止其伤人和逃逸。
同一事项的主体范围与履行义务
-/
def check_898ca07b41fa_28 : Rule :=
  ⟨"人工繁育野生动物的", "依原条核实的行为主体或事项", "", "采取安全措施，防止其伤人和逃逸", .duty⟩
theorem rule_898ca07b41fa_28 (e : Evidence) :
    review check_898ca07b41fa_28 e = outcome check_898ca07b41fa_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_898ca07b41fa_28.context = .yes ∧ e.party check_898ca07b41fa_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_898ca07b41fa_28.action = .yes ∧ qualification check_898ca07b41fa_28 e = .yes :=
  review_iff check_898ca07b41fa_28 e
example : tests check_898ca07b41fa_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
