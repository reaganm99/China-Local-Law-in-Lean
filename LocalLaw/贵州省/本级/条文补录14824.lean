import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第七条（节选）　职工人数在100人以上的企业，应当建立职工代表大会制度。
适用语境与履行义务
-/
def check_4217b32fbe9f_7 : Rule :=
  ⟨"职工人数在100人以上的企业", "职工人数在100人以上的企业", "", "建立职工代表大会制度", .duty⟩
theorem rule_4217b32fbe9f_7 (e : Evidence) :
    review check_4217b32fbe9f_7 e = outcome check_4217b32fbe9f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4217b32fbe9f_7.context = .yes ∧ e.party check_4217b32fbe9f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4217b32fbe9f_7.action = .yes ∧ qualification check_4217b32fbe9f_7 e = .yes :=
  review_iff check_4217b32fbe9f_7 e
example : tests check_4217b32fbe9f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第八条（节选）　职工（代表）大会每年应当至少召开一次会议。
适用语境与履行义务
-/
def check_4217b32fbe9f_8 : Rule :=
  ⟨"职工（代表）大会每年", "职工（代表）大会每年", "", "至少召开一次会议", .duty⟩
theorem rule_4217b32fbe9f_8 (e : Evidence) :
    review check_4217b32fbe9f_8 e = outcome check_4217b32fbe9f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4217b32fbe9f_8.context = .yes ∧ e.party check_4217b32fbe9f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4217b32fbe9f_8.action = .yes ∧ qualification check_4217b32fbe9f_8 e = .yes :=
  review_iff check_4217b32fbe9f_8 e
example : tests check_4217b32fbe9f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十一条（节选）　职工（代表）大会根据需要可以设立若干专门委员会（小组）。
适用语境与选择办理
-/
def check_4217b32fbe9f_11 : Rule :=
  ⟨"职工（代表）大会根据需要", "职工（代表）大会根据需要", "", "设立若干专门委员会（小组）", .choice⟩
theorem rule_4217b32fbe9f_11 (e : Evidence) :
    review check_4217b32fbe9f_11 e = outcome check_4217b32fbe9f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4217b32fbe9f_11.context = .yes ∧ e.party check_4217b32fbe9f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4217b32fbe9f_11.action = .yes ∧ qualification check_4217b32fbe9f_11 e = .yes :=
  review_iff check_4217b32fbe9f_11 e
example : tests check_4217b32fbe9f_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第十四条（节选）　建设对生态环境有影响的项目，应当依法进行生态环境影响评价。
限定方式与履行义务
-/
def check_99ecb89ee271_14 : Rule :=
  ⟨"建设对生态环境有影响的项目", "建设对生态环境有影响的项目", "依法", "进行生态环境影响评价", .duty⟩
theorem rule_99ecb89ee271_14 (e : Evidence) :
    review check_99ecb89ee271_14 e = outcome check_99ecb89ee271_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_99ecb89ee271_14.context = .yes ∧ e.party check_99ecb89ee271_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99ecb89ee271_14.action = .yes ∧ qualification check_99ecb89ee271_14 e = .yes :=
  review_iff check_99ecb89ee271_14 e
example : tests check_99ecb89ee271_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第三十条（节选）　实施计量监督检查抽取样品时，应当执行国家有关规定，并妥善保管样品。
适用语境与履行义务
-/
def check_ecb8dece76b6_30 : Rule :=
  ⟨"实施计量监督检查抽取样品时", "实施计量监督检查抽取样品时", "", "执行国家有关规定，并妥善保管样品", .duty⟩
theorem rule_ecb8dece76b6_30 (e : Evidence) :
    review check_ecb8dece76b6_30 e = outcome check_ecb8dece76b6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecb8dece76b6_30.context = .yes ∧ e.party check_ecb8dece76b6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecb8dece76b6_30.action = .yes ∧ qualification check_ecb8dece76b6_30 e = .yes :=
  review_iff check_ecb8dece76b6_30 e
example : tests check_ecb8dece76b6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
