import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第六条（节选）　停车设施、道路停车泊位的使用情况，公安机关交通管理部门或者停车泊位管理者应当采用合理方式即时予以提示，提升停车管理、服务信息化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8e95ad0b481_6 : Rule :=
  ⟨"停车设施、道路停车泊位的使用情况，公安机关交通管理部门或者停车泊位管理者", "本分句依上下文确定的适用主体", "", "采用合理方式即时予以提示，提升停车管理、服务信息化水平", .duty⟩
theorem rule_f8e95ad0b481_6 (e : Evidence) :
    review check_f8e95ad0b481_6 e = outcome check_f8e95ad0b481_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8e95ad0b481_6.context = .yes ∧ e.party check_f8e95ad0b481_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8e95ad0b481_6.action = .yes ∧ qualification check_f8e95ad0b481_6 e = .yes :=
  review_iff check_f8e95ad0b481_6 e
example : tests check_f8e95ad0b481_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第二十七条（节选）　驾驶人在同一地点多次违法停车行为，应当记入交通出行领域信用信息数据库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f8e95ad0b481_27 : Rule :=
  ⟨"驾驶人在同一地点多次违法停车行为，", "本分句依上下文确定的适用主体", "", "记入交通出行领域信用信息数据库", .duty⟩
theorem rule_f8e95ad0b481_27 (e : Evidence) :
    review check_f8e95ad0b481_27 e = outcome check_f8e95ad0b481_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8e95ad0b481_27.context = .yes ∧ e.party check_f8e95ad0b481_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8e95ad0b481_27.action = .yes ∧ qualification check_f8e95ad0b481_27 e = .yes :=
  review_iff check_f8e95ad0b481_27 e
example : tests check_f8e95ad0b481_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第四条（节选）　坚持“谁排放谁治理，谁开发谁保护”，产生、收集、贮存、运输、利用、处置煤矸石的单位和个人，应当采取措施，促进煤矸石的综合利用，防止或减少煤矸石对环境的污染，对所造成的环境污染依法承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9de4df9ca9e_4 : Rule :=
  ⟨"坚持“谁排放谁治理，谁开发谁保护”，产生、收集、贮存、运输、利用、处置煤矸石的单位和个人，", "本分句依上下文确定的适用主体", "", "采取措施，促进煤矸石的综合利用，防止或减少煤矸石对环境的污染，对所造成的环境污染依法承担责任", .duty⟩
theorem rule_b9de4df9ca9e_4 (e : Evidence) :
    review check_b9de4df9ca9e_4 e = outcome check_b9de4df9ca9e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9de4df9ca9e_4.context = .yes ∧ e.party check_b9de4df9ca9e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9de4df9ca9e_4.action = .yes ∧ qualification check_b9de4df9ca9e_4 e = .yes :=
  review_iff check_b9de4df9ca9e_4 e
example : tests check_b9de4df9ca9e_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
