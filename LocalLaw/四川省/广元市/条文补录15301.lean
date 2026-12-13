import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6c931c2d55c_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_b6c931c2d55c_7 (e : Evidence) :
    review check_b6c931c2d55c_7 e = outcome check_b6c931c2d55c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6c931c2d55c_7.context = .yes ∧ e.party check_b6c931c2d55c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6c931c2d55c_7.action = .yes ∧ qualification check_b6c931c2d55c_7 e = .yes :=
  review_iff check_b6c931c2d55c_7 e
example : tests check_b6c931c2d55c_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十八条（节选）　市、县（区）人民政府及其有关部门应当依托现代信息技术应用，推动政务服务更多事项更多环节网上办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8e580e6f49d_28 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "依托现代信息技术应用，推动政务服务更多事项更多环节网上办理", .duty⟩
theorem rule_d8e580e6f49d_28 (e : Evidence) :
    review check_d8e580e6f49d_28 e = outcome check_d8e580e6f49d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8e580e6f49d_28.context = .yes ∧ e.party check_d8e580e6f49d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8e580e6f49d_28.action = .yes ∧ qualification check_d8e580e6f49d_28 e = .yes :=
  review_iff check_d8e580e6f49d_28 e
example : tests check_d8e580e6f49d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第十七条（节选）　确需穿越的，应当进行安全风险评估，并依法履行报批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d683bfa29475_17 : Rule :=
  ⟨"确需穿越的，", "本分句依上下文确定的适用主体", "", "进行安全风险评估，并依法履行报批手续", .duty⟩
theorem rule_d683bfa29475_17 (e : Evidence) :
    review check_d683bfa29475_17 e = outcome check_d683bfa29475_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d683bfa29475_17.context = .yes ∧ e.party check_d683bfa29475_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d683bfa29475_17.action = .yes ∧ qualification check_d683bfa29475_17 e = .yes :=
  review_iff check_d683bfa29475_17 e
example : tests check_d683bfa29475_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十九条（节选）　市、县（区）人民政府及有关部门应当公布投诉举报电话、邮箱等，受理不文明行为的投诉、举报，依法及时处理，并为投诉人、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4f5e94db980_29 : Rule :=
  ⟨"市、县（区）人民政府及有关部门", "市、县（区）人民政府及有关部门", "", "公布投诉举报电话、邮箱等，受理不文明行为的投诉、举报，依法及时处理，并为投诉人、举报人保密", .duty⟩
theorem rule_b4f5e94db980_29 (e : Evidence) :
    review check_b4f5e94db980_29 e = outcome check_b4f5e94db980_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f5e94db980_29.context = .yes ∧ e.party check_b4f5e94db980_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f5e94db980_29.action = .yes ∧ qualification check_b4f5e94db980_29 e = .yes :=
  review_iff check_b4f5e94db980_29 e
example : tests check_b4f5e94db980_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第二十一条（节选）　建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c754e6bd564d_21 : Rule :=
  ⟨"建设控制地带内进行建设工程，", "本分句依上下文确定的适用主体", "", "破坏文物保护单位的历史风貌", .ban⟩
theorem rule_c754e6bd564d_21 (e : Evidence) :
    review check_c754e6bd564d_21 e = outcome check_c754e6bd564d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c754e6bd564d_21.context = .yes ∧ e.party check_c754e6bd564d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c754e6bd564d_21.action = .yes ∧ qualification check_c754e6bd564d_21 e = .yes :=
  review_iff check_c754e6bd564d_21 e
example : tests check_c754e6bd564d_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第二十一条（节选）　市、县区人民政府应当依法组织饮用水水源一级保护区内的常住人口搬迁，原有宅基地复垦后用于生态涵养林建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c227f46cd81_21 : Rule :=
  ⟨"市、县区人民政府", "市、县区人民政府", "依法", "组织饮用水水源一级保护区内的常住人口搬迁，原有宅基地复垦后用于生态涵养林建设", .duty⟩
theorem rule_8c227f46cd81_21 (e : Evidence) :
    review check_8c227f46cd81_21 e = outcome check_8c227f46cd81_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c227f46cd81_21.context = .yes ∧ e.party check_8c227f46cd81_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c227f46cd81_21.action = .yes ∧ qualification check_8c227f46cd81_21 e = .yes :=
  review_iff check_8c227f46cd81_21 e
example : tests check_8c227f46cd81_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
