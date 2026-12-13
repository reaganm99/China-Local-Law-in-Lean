import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十三条（节选）　除安全保卫人员外，其他人员不得在保税区内居住。
整句前提与禁止行为
-/
def check_10d60a1ac5a5_13 : Rule :=
  ⟨"除安全保卫人员外", "其他人员", "", "在保税区内居住", .ban⟩
theorem rule_10d60a1ac5a5_13 (e : Evidence) :
    review check_10d60a1ac5a5_13 e = outcome check_10d60a1ac5a5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_10d60a1ac5a5_13.context = .yes ∧ e.party check_10d60a1ac5a5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10d60a1ac5a5_13.action = .yes ∧ qualification check_10d60a1ac5a5_13 e = .yes :=
  review_iff check_10d60a1ac5a5_13 e
example : tests check_10d60a1ac5a5_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第十一条（节选）　妇女联合会应当发挥在家庭和社区的工作优势，宣传男女平等基本国策，普及反家庭暴力知识，维护平等、和睦、文明的家庭关系。
整句前提与履行义务
-/
def check_ba712d508c39_11 : Rule :=
  ⟨"妇女联合会", "妇女联合会", "", "发挥在家庭和社区的工作优势，宣传男女平等基本国策，普及反家庭暴力知识，维护平等、和睦、文明的家庭关系", .duty⟩
theorem rule_ba712d508c39_11 (e : Evidence) :
    review check_ba712d508c39_11 e = outcome check_ba712d508c39_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba712d508c39_11.context = .yes ∧ e.party check_ba712d508c39_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba712d508c39_11.action = .yes ∧ qualification check_ba712d508c39_11 e = .yes :=
  review_iff check_ba712d508c39_11 e
example : tests check_ba712d508c39_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第八条（节选）　接受专门教育、专门矫治教育、社区矫正、社会观护，被采取戒毒措施，刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利，任何单位和个人不得歧视。
整句前提与禁止行为
-/
def check_f20e1015ece9_8 : Rule :=
  ⟨"接受专门教育、专门矫治教育、社区矫正、社会观护，被采取戒毒措施，刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利", "任何单位和个人", "", "歧视", .ban⟩
theorem rule_f20e1015ece9_8 (e : Evidence) :
    review check_f20e1015ece9_8 e = outcome check_f20e1015ece9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f20e1015ece9_8.context = .yes ∧ e.party check_f20e1015ece9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f20e1015ece9_8.action = .yes ∧ qualification check_f20e1015ece9_8 e = .yes :=
  review_iff check_f20e1015ece9_8 e
example : tests check_f20e1015ece9_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
