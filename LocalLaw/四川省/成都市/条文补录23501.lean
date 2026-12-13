import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第十五条（节选）　公厕的建设单位或者管理单位应当设立明显的，且符合国家、四川省和本市有关标准、规范的公厕标志，确保安全牢固、完好整洁，并公布开放时间、管理标准、管理单位和监督电话等。
同一事项的主体范围与履行义务
-/
def check_a88d2e34a41d_15 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公厕的建设单位或者管理单位", "", "设立明显的，且符合国家、四川省和本市有关标准、规范的公厕标志，确保安全牢固、完好整洁，并公布开放时间、管理标准、管理单位和监督电话等", .duty⟩
theorem rule_a88d2e34a41d_15 (e : Evidence) :
    review check_a88d2e34a41d_15 e = outcome check_a88d2e34a41d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a88d2e34a41d_15.context = .yes ∧ e.party check_a88d2e34a41d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a88d2e34a41d_15.action = .yes ∧ qualification check_a88d2e34a41d_15 e = .yes :=
  review_iff check_a88d2e34a41d_15 e
example : tests check_a88d2e34a41d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第四十七条（节选）　（三）车辆号牌应当清晰、完好；
同一事项的主体范围与履行义务
-/
def check_113683b3c590_47 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（三）车辆号牌", "", "清晰、完好", .duty⟩
theorem rule_113683b3c590_47 (e : Evidence) :
    review check_113683b3c590_47 e = outcome check_113683b3c590_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_113683b3c590_47.context = .yes ∧ e.party check_113683b3c590_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_113683b3c590_47.action = .yes ∧ qualification check_113683b3c590_47 e = .yes :=
  review_iff check_113683b3c590_47 e
example : tests check_113683b3c590_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十四条（节选）　（二）保护患者隐私，不得泄露患者及其家属个人信息；
同一事项的主体范围与禁止行为
-/
def check_fb6b8ec3676f_24 : Rule :=
  ⟨"（二）保护患者隐私", "依原条核实的行为主体或事项", "", "泄露患者及其家属个人信息", .ban⟩
theorem rule_fb6b8ec3676f_24 (e : Evidence) :
    review check_fb6b8ec3676f_24 e = outcome check_fb6b8ec3676f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb6b8ec3676f_24.context = .yes ∧ e.party check_fb6b8ec3676f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb6b8ec3676f_24.action = .yes ∧ qualification check_fb6b8ec3676f_24 e = .yes :=
  review_iff check_fb6b8ec3676f_24 e
example : tests check_fb6b8ec3676f_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三十三条（节选）　单位、家庭和个人产生的废旧家具等体积大、整体性强，或者需要拆分再处理的大件生活垃圾，应当预约再生资源回收企业、生活垃圾分类服务单位等上门回收，或者投放至管理责任人指定的地点，由管理责任人交付给再生资源回收企业、生活垃圾分类服务单位等。
同一事项的主体范围与履行义务
-/
def check_2a90d6335968_33 : Rule :=
  ⟨"单位、家庭和个人产生的废旧家具等体积大、整体性强，或者需要拆分再处理的大件生活垃圾", "依原条核实的行为主体或事项", "", "预约再生资源回收企业、生活垃圾分类服务单位等上门回收，或者投放至管理责任人指定的地点，由管理责任人交付给再生资源回收企业、生活垃圾分类服务单位等", .duty⟩
theorem rule_2a90d6335968_33 (e : Evidence) :
    review check_2a90d6335968_33 e = outcome check_2a90d6335968_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a90d6335968_33.context = .yes ∧ e.party check_2a90d6335968_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a90d6335968_33.action = .yes ∧ qualification check_2a90d6335968_33 e = .yes :=
  review_iff check_2a90d6335968_33 e
example : tests check_2a90d6335968_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
