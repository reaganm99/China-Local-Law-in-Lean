import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第五十条（节选）　对违反本条例规定的行为，市城乡建设行政主管部门，可以依据国家有关规定记入不良信用档案，并向社会公布。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7e4dea7042cf_50 : Rule :=
  ⟨"对违反本条例规定的行为，市城乡建设行政主管部门，", "本分句依上下文确定的适用主体", "", "依据国家有关规定记入不良信用档案，并向社会公布", .choice⟩
theorem rule_7e4dea7042cf_50 (e : Evidence) :
    review check_7e4dea7042cf_50 e = outcome check_7e4dea7042cf_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e4dea7042cf_50.context = .yes ∧ e.party check_7e4dea7042cf_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e4dea7042cf_50.action = .yes ∧ qualification check_7e4dea7042cf_50 e = .yes :=
  review_iff check_7e4dea7042cf_50 e
example : tests check_7e4dea7042cf_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第六条（节选）　公民、法人和其他组织依法享有参与城市管理的权利，有维护市容环境卫生和公共秩序的义务，有权对违反城市管理的行为进行劝阻、举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c30e87c6a164_6 : Rule :=
  ⟨"公民、法人和其他组织依法享有参与城市管理的权利，有维护市容环境卫生和公共秩序的义务，", "本分句依上下文确定的适用主体", "", "对违反城市管理的行为进行劝阻、举报", .right⟩
theorem rule_c30e87c6a164_6 (e : Evidence) :
    review check_c30e87c6a164_6 e = outcome check_c30e87c6a164_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c30e87c6a164_6.context = .yes ∧ e.party check_c30e87c6a164_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c30e87c6a164_6.action = .yes ∧ qualification check_c30e87c6a164_6 e = .yes :=
  review_iff check_c30e87c6a164_6 e
example : tests check_c30e87c6a164_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第二十八条（节选）　在建筑物外立面进行装修、装饰、节能改造和设置广告，应当符合消防技术标准要求，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d236f17a97c9_28 : Rule :=
  ⟨"在建筑物外立面进行装修、装饰、节能改造和设置广告，", "本分句依上下文确定的适用主体", "", "符合消防技术标准要求", .duty⟩
theorem rule_d236f17a97c9_28 (e : Evidence) :
    review check_d236f17a97c9_28 e = outcome check_d236f17a97c9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d236f17a97c9_28.context = .yes ∧ e.party check_d236f17a97c9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d236f17a97c9_28.action = .yes ∧ qualification check_d236f17a97c9_28 e = .yes :=
  review_iff check_d236f17a97c9_28 e
example : tests check_d236f17a97c9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第二十五条（节选）　经批准在环城公园内从事经营活动的单位或个人,应当在指定地点、区域和规定的营业范围内依法经营，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f0ff3d26269a_25 : Rule :=
  ⟨"经批准在环城公园内从事经营活动的单位或个人,", "本分句依上下文确定的适用主体", "", "在指定地点、区域和规定的营业范围内依法经营", .duty⟩
theorem rule_f0ff3d26269a_25 (e : Evidence) :
    review check_f0ff3d26269a_25 e = outcome check_f0ff3d26269a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0ff3d26269a_25.context = .yes ∧ e.party check_f0ff3d26269a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0ff3d26269a_25.action = .yes ∧ qualification check_f0ff3d26269a_25 e = .yes :=
  review_iff check_f0ff3d26269a_25 e
example : tests check_f0ff3d26269a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
