import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第五条（节选）　基本养老保险基金的所有权，属于全体参加基本养老保险的从业人员和离退休人员。
同一事项的主体范围与行使权利
-/
def check_b22d08aeb300_5 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "基本养老保险基金的所", "", "，属于全体参加基本养老保险的从业人员和离退休人员", .right⟩
theorem rule_b22d08aeb300_5 (e : Evidence) :
    review check_b22d08aeb300_5 e = outcome check_b22d08aeb300_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b22d08aeb300_5.context = .yes ∧ e.party check_b22d08aeb300_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b22d08aeb300_5.action = .yes ∧ qualification check_b22d08aeb300_5 e = .yes :=
  review_iff check_b22d08aeb300_5 e
example : tests check_b22d08aeb300_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第三十三条（节选）　（三）对无民事行为能力、限制民事行为能力的受害人，应当安排专人陪护并提供适合其年龄、智力、心理的照顾；
同一事项的主体范围与履行义务
-/
def check_169c35ea7c19_33 : Rule :=
  ⟨"（三）对无民事行为能力、限制民事行为能力的受害人", "依原条核实的行为主体或事项", "", "安排专人陪护并提供适合其年龄、智力、心理的照顾", .duty⟩
theorem rule_169c35ea7c19_33 (e : Evidence) :
    review check_169c35ea7c19_33 e = outcome check_169c35ea7c19_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_169c35ea7c19_33.context = .yes ∧ e.party check_169c35ea7c19_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_169c35ea7c19_33.action = .yes ∧ qualification check_169c35ea7c19_33 e = .yes :=
  review_iff check_169c35ea7c19_33 e
example : tests check_169c35ea7c19_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第三十六条（节选）　无线电管理机构对无线电发射设备和辐射无线电波的非无线电设施、设备的使用情况进行检查时，被检查的单位和个人应当予以配合，如实陈述情况，提供相关资料和数据。
同一事项的主体范围与履行义务
-/
def check_7de1530649c5_36 : Rule :=
  ⟨"无线电管理机构对无线电发射设备和辐射无线电波的非无线电设施、设备的使用情况进行检查时", "被检查的单位和个人", "", "予以配合，如实陈述情况，提供相关资料和数据", .duty⟩
theorem rule_7de1530649c5_36 (e : Evidence) :
    review check_7de1530649c5_36 e = outcome check_7de1530649c5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de1530649c5_36.context = .yes ∧ e.party check_7de1530649c5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de1530649c5_36.action = .yes ∧ qualification check_7de1530649c5_36 e = .yes :=
  review_iff check_7de1530649c5_36 e
example : tests check_7de1530649c5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十一条（节选）　单位和个人可以委托具备从业条件的技术服务机构对自动消防设施、机械防烟排烟系统和火灾危险性较大的场所的电气系统进行维护保养，每年至少进行一次检测，确保系统正常使用。
同一事项的主体范围与选择办理
-/
def check_0495550ab552_21 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "单位和个人", "", "委托具备从业条件的技术服务机构对自动消防设施、机械防烟排烟系统和火灾危险性较大的场所的电气系统进行维护保养，每年至少进行一次检测，确保系统正常使用", .choice⟩
theorem rule_0495550ab552_21 (e : Evidence) :
    review check_0495550ab552_21 e = outcome check_0495550ab552_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0495550ab552_21.context = .yes ∧ e.party check_0495550ab552_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0495550ab552_21.action = .yes ∧ qualification check_0495550ab552_21 e = .yes :=
  review_iff check_0495550ab552_21 e
example : tests check_0495550ab552_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
