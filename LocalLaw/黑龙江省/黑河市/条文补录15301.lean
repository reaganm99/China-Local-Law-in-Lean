import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十一条（节选）　常务委员会制定除应当由市人民代表大会制定的地方性法规以外的其他地方性法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1e809aaf680_11 : Rule :=
  ⟨"常务委员会制定除", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定的地方性法规以外的其他地方性法规", .duty⟩
theorem rule_d1e809aaf680_11 (e : Evidence) :
    review check_d1e809aaf680_11 e = outcome check_d1e809aaf680_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1e809aaf680_11.context = .yes ∧ e.party check_d1e809aaf680_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1e809aaf680_11.action = .yes ∧ qualification check_d1e809aaf680_11 e = .yes :=
  review_iff check_d1e809aaf680_11 e
example : tests check_d1e809aaf680_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十四条（节选）　必要时，经主任会议决定，可以暂不公开有关议程。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1cd00625b3f_14 : Rule :=
  ⟨"必要时，经主任会议决定，", "本分句依上下文确定的适用主体", "", "暂不公开有关议程", .choice⟩
theorem rule_b1cd00625b3f_14 (e : Evidence) :
    review check_b1cd00625b3f_14 e = outcome check_b1cd00625b3f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1cd00625b3f_14.context = .yes ∧ e.party check_b1cd00625b3f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1cd00625b3f_14.action = .yes ∧ qualification check_b1cd00625b3f_14 e = .yes :=
  review_iff check_b1cd00625b3f_14 e
example : tests check_b1cd00625b3f_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第二十三条（节选）　有关部门应当严格规范涉及寒区试车产业服务的行政执法行为，全面落实包容审慎监管制度，推行告知、提醒、劝导等柔性行政执法方式；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_886aef6abb1e_23 : Rule :=
  ⟨"有关部门", "有关部门", "", "严格规范涉及寒区试车产业服务的行政执法行为，全面落实包容审慎监管制度，推行告知、提醒、劝导等柔性行政执法方式", .duty⟩
theorem rule_886aef6abb1e_23 (e : Evidence) :
    review check_886aef6abb1e_23 e = outcome check_886aef6abb1e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_886aef6abb1e_23.context = .yes ∧ e.party check_886aef6abb1e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_886aef6abb1e_23.action = .yes ∧ qualification check_886aef6abb1e_23 e = .yes :=
  review_iff check_886aef6abb1e_23 e
example : tests check_886aef6abb1e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第十七条（节选）　市、县（市、区）人民政府应当科学指导农业种植活动，推广使用有机肥料和生物农药，减少化肥和化学农药使用量；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a86f8e2c5bfa_17 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "科学指导农业种植活动，推广使用有机肥料和生物农药，减少化肥和化学农药使用量", .duty⟩
theorem rule_a86f8e2c5bfa_17 (e : Evidence) :
    review check_a86f8e2c5bfa_17 e = outcome check_a86f8e2c5bfa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a86f8e2c5bfa_17.context = .yes ∧ e.party check_a86f8e2c5bfa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a86f8e2c5bfa_17.action = .yes ∧ qualification check_a86f8e2c5bfa_17 e = .yes :=
  review_iff check_a86f8e2c5bfa_17 e
example : tests check_a86f8e2c5bfa_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
