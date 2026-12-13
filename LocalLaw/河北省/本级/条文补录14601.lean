import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第三十二条（节选）　新闻单位可以对司法、行政执法机关实行错案和执法过错责任追究的情况进行舆论监督，选择有错不纠、拒绝接受监督的典型案例，予以公开报道，并及时宣传主动纠正和预防违法行为的典型。
适用语境与选择办理
-/
def check_cf68aa3299a4_32 : Rule :=
  ⟨"新闻单位", "新闻单位", "", "对司法、行政执法机关实行错案和执法过错责任追究的情况进行舆论监督，选择有错不纠、拒绝接受监督的典型案例，予以公开报道，并及时宣传主动纠正和预防违法行为的典型", .choice⟩
theorem rule_cf68aa3299a4_32 (e : Evidence) :
    review check_cf68aa3299a4_32 e = outcome check_cf68aa3299a4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf68aa3299a4_32.context = .yes ∧ e.party check_cf68aa3299a4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf68aa3299a4_32.action = .yes ∧ qualification check_cf68aa3299a4_32 e = .yes :=
  review_iff check_cf68aa3299a4_32 e
example : tests check_cf68aa3299a4_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五十一条（节选）　人民法院应当依法审理涉及未成年人犯罪的案件，加强少年法庭建设，贯彻宽严相济的刑事政策，采用适合未成年人的方式审理案件。
适用语境与履行义务
-/
def check_b7359f663cf3_51 : Rule :=
  ⟨"人民法院", "人民法院", "", "依法审理涉及未成年人犯罪的案件，加强少年法庭建设，贯彻宽严相济的刑事政策，采用适合未成年人的方式审理案件", .duty⟩
theorem rule_b7359f663cf3_51 (e : Evidence) :
    review check_b7359f663cf3_51 e = outcome check_b7359f663cf3_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7359f663cf3_51.context = .yes ∧ e.party check_b7359f663cf3_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7359f663cf3_51.action = .yes ∧ qualification check_b7359f663cf3_51 e = .yes :=
  review_iff check_b7359f663cf3_51 e
example : tests check_b7359f663cf3_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第十四条（节选）　接触直接入口食品的从业人员应当每年进行健康检查，取得健康证明后方可从事食品生产经营活动。
适用语境与履行义务
-/
def check_aa22771d1c87_14 : Rule :=
  ⟨"接触直接入口食品的从业人员", "接触直接入口食品的从业人员", "", "每年进行健康检查，取得健康证明后方可从事食品生产经营活动", .duty⟩
theorem rule_aa22771d1c87_14 (e : Evidence) :
    review check_aa22771d1c87_14 e = outcome check_aa22771d1c87_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa22771d1c87_14.context = .yes ∧ e.party check_aa22771d1c87_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa22771d1c87_14.action = .yes ∧ qualification check_aa22771d1c87_14 e = .yes :=
  review_iff check_aa22771d1c87_14 e
example : tests check_aa22771d1c87_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
