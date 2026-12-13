import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第二十四条（节选）　公安机关应当加强中小学校校园周边“护学岗”或者警务室建设，把中小学校校园周边区域作为重点治安巡逻区域，完善高峰勤务机制，维护学校周边治安秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b7ebb80b7b3_24 : Rule :=
  ⟨"公安机关", "公安机关", "", "加强中小学校校园周边“护学岗”或者警务室建设，把中小学校校园周边区域作为重点治安巡逻区域，完善高峰勤务机制，维护学校周边治安秩序", .duty⟩
theorem rule_3b7ebb80b7b3_24 (e : Evidence) :
    review check_3b7ebb80b7b3_24 e = outcome check_3b7ebb80b7b3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b7ebb80b7b3_24.context = .yes ∧ e.party check_3b7ebb80b7b3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b7ebb80b7b3_24.action = .yes ∧ qualification check_3b7ebb80b7b3_24 e = .yes :=
  review_iff check_3b7ebb80b7b3_24 e
example : tests check_3b7ebb80b7b3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第二十八条（节选）　城市公园所在地公安机关可以根据城市公园规模及容量设置警务室或者流动警务站（车），负责城市公园治安管理工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1337683b5ad_28 : Rule :=
  ⟨"城市公园所在地公安机关", "城市公园所在地公安机关", "", "根据城市公园规模及容量设置警务室或者流动警务站（车），负责城市公园治安管理工作", .choice⟩
theorem rule_e1337683b5ad_28 (e : Evidence) :
    review check_e1337683b5ad_28 e = outcome check_e1337683b5ad_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1337683b5ad_28.context = .yes ∧ e.party check_e1337683b5ad_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1337683b5ad_28.action = .yes ∧ qualification check_e1337683b5ad_28 e = .yes :=
  review_iff check_e1337683b5ad_28 e
example : tests check_e1337683b5ad_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十七条（节选）　在设置的停车设施连续停放二十日以上且影响城市市容和环境卫生的废旧车辆，公安交警部门可以按照法定职权责令车辆所有人或者管理人在三日内移离；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_210b5451dcb0_17 : Rule :=
  ⟨"在设置的停车设施连续停放二十日以上且影响城市市容和环境卫生的废旧车辆", "公安交警部门", "", "按照法定职权责令车辆所有人或者管理人在三日内移离", .choice⟩
theorem rule_210b5451dcb0_17 (e : Evidence) :
    review check_210b5451dcb0_17 e = outcome check_210b5451dcb0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_210b5451dcb0_17.context = .yes ∧ e.party check_210b5451dcb0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_210b5451dcb0_17.action = .yes ∧ qualification check_210b5451dcb0_17 e = .yes :=
  review_iff check_210b5451dcb0_17 e
example : tests check_210b5451dcb0_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第四十一条（节选）　被扣押或者弃留现场的物品易腐烂变质的，市容环境主管部门或者其他有关行政管理部门应当通知当事人三日内到达指定地点接受处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_210b5451dcb0_41 : Rule :=
  ⟨"被扣押或者弃留现场的物品易腐烂变质的", "市容环境主管部门或者其他有关行政管理部门", "", "通知当事人三日内到达指定地点接受处理", .duty⟩
theorem rule_210b5451dcb0_41 (e : Evidence) :
    review check_210b5451dcb0_41 e = outcome check_210b5451dcb0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_210b5451dcb0_41.context = .yes ∧ e.party check_210b5451dcb0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_210b5451dcb0_41.action = .yes ∧ qualification check_210b5451dcb0_41 e = .yes :=
  review_iff check_210b5451dcb0_41 e
example : tests check_210b5451dcb0_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第十二条（节选）　新建城市客运交通枢纽、中小学校、医院及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccd3b0747a7a_12 : Rule :=
  ⟨"新建城市客运交通枢纽、中小学校、医院及其他客流集中的公共场所，", "本分句依上下文确定的适用主体", "", "在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用", .duty⟩
theorem rule_ccd3b0747a7a_12 (e : Evidence) :
    review check_ccd3b0747a7a_12 e = outcome check_ccd3b0747a7a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccd3b0747a7a_12.context = .yes ∧ e.party check_ccd3b0747a7a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccd3b0747a7a_12.action = .yes ∧ qualification check_ccd3b0747a7a_12 e = .yes :=
  review_iff check_ccd3b0747a7a_12 e
example : tests check_ccd3b0747a7a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第二十一条（节选）　举办大型群众性活动时，承办者应当协调活动举办场所及周边的停车设施，提供停车服务，并向公安机关交通管理部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccd3b0747a7a_21 : Rule :=
  ⟨"举办大型群众性活动时，承办者", "本分句依上下文确定的适用主体", "", "协调活动举办场所及周边的停车设施，提供停车服务，并向公安机关交通管理部门报告", .duty⟩
theorem rule_ccd3b0747a7a_21 (e : Evidence) :
    review check_ccd3b0747a7a_21 e = outcome check_ccd3b0747a7a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccd3b0747a7a_21.context = .yes ∧ e.party check_ccd3b0747a7a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccd3b0747a7a_21.action = .yes ∧ qualification check_ccd3b0747a7a_21 e = .yes :=
  review_iff check_ccd3b0747a7a_21 e
example : tests check_ccd3b0747a7a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
