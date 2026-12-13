import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二十一条（节选）　在人行道上施划道路停车泊位，应当书面征求城市管理综合行政执法部门意见。
限定方式与履行义务
-/
def check_b966712276a8_21 : Rule :=
  ⟨"在人行道上施划道路停车泊位", "在人行道上施划道路停车泊位", "书面", "征求城市管理综合行政执法部门意见", .duty⟩
theorem rule_b966712276a8_21 (e : Evidence) :
    review check_b966712276a8_21 e = outcome check_b966712276a8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b966712276a8_21.context = .yes ∧ e.party check_b966712276a8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b966712276a8_21.action = .yes ∧ qualification check_b966712276a8_21 e = .yes :=
  review_iff check_b966712276a8_21 e
example : tests check_b966712276a8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第十五条（节选）　县级以上人民政府、人民法院、人民检察院认为本级人大常委会负责备案审查的规范性文件存在本条例第十一条所列情形之一的，可以向其提出审查要求。
适用语境与选择办理
-/
def check_70986d3f0121_15 : Rule :=
  ⟨"县级以上人民政府、人民法院、人民检察院认为本级人大常委会负责备案审查的规范性文件存在本条例第十一条所列情形之一的", "县级以上人民政府、人民法院、人民检察院认为本级人大常委会负责备案审查的规范性文件存在本条例第十一条所列情形之一的", "", "向其提出审查要求", .choice⟩
theorem rule_70986d3f0121_15 (e : Evidence) :
    review check_70986d3f0121_15 e = outcome check_70986d3f0121_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_70986d3f0121_15.context = .yes ∧ e.party check_70986d3f0121_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70986d3f0121_15.action = .yes ∧ qualification check_70986d3f0121_15 e = .yes :=
  review_iff check_70986d3f0121_15 e
example : tests check_70986d3f0121_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
