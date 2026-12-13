import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二十二条（节选）　公安机关应当自受理家庭暴力报案之日起七十二小时内出具告诫书。
整句前提与履行义务
-/
def check_ac0b4c0a419e_22 : Rule :=
  ⟨"公安机关", "公安机关", "", "自受理家庭暴力报案之日起七十二小时内出具告诫书", .duty⟩
theorem rule_ac0b4c0a419e_22 (e : Evidence) :
    review check_ac0b4c0a419e_22 e = outcome check_ac0b4c0a419e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac0b4c0a419e_22.context = .yes ∧ e.party check_ac0b4c0a419e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac0b4c0a419e_22.action = .yes ∧ qualification check_ac0b4c0a419e_22 e = .yes :=
  review_iff check_ac0b4c0a419e_22 e
example : tests check_ac0b4c0a419e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第四十六条（节选）　旗县级以上人民政府文化和旅游、退役军人事务、广播电视等部门应当组织编纂、出版、制作文物题材的文化知识读本、理论书籍、影视作品、美术作品、音乐作品以及网络出版物等。
整句前提与履行义务
-/
def check_7a8372014cb8_46 : Rule :=
  ⟨"旗县级以上人民政府文化和旅游、退役军人事务、广播电视等部门", "旗县级以上人民政府文化和旅游、退役军人事务、广播电视等部门", "", "组织编纂、出版、制作文物题材的文化知识读本、理论书籍、影视作品、美术作品、音乐作品以及网络出版物等", .duty⟩
theorem rule_7a8372014cb8_46 (e : Evidence) :
    review check_7a8372014cb8_46 e = outcome check_7a8372014cb8_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a8372014cb8_46.context = .yes ∧ e.party check_7a8372014cb8_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a8372014cb8_46.action = .yes ∧ qualification check_7a8372014cb8_46 e = .yes :=
  review_iff check_7a8372014cb8_46 e
example : tests check_7a8372014cb8_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第十六条（节选）　旗县级以上红十字会应当做好造血干细胞捐献的宣传招募、血样采集、信息录入、联系确认、捐献随访、人文关怀等工作。
整句前提与履行义务
-/
def check_6d56e5c5938b_16 : Rule :=
  ⟨"旗县级以上红十字会", "旗县级以上红十字会", "", "做好造血干细胞捐献的宣传招募、血样采集、信息录入、联系确认、捐献随访、人文关怀等工作", .duty⟩
theorem rule_6d56e5c5938b_16 (e : Evidence) :
    review check_6d56e5c5938b_16 e = outcome check_6d56e5c5938b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d56e5c5938b_16.context = .yes ∧ e.party check_6d56e5c5938b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d56e5c5938b_16.action = .yes ∧ qualification check_6d56e5c5938b_16 e = .yes :=
  review_iff check_6d56e5c5938b_16 e
example : tests check_6d56e5c5938b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十条（节选）　获得国家无偿献血奖，无偿捐献造血干细胞奉献奖的个人可以凭相关证件在自治区内免费游览利用公共资源建设的景区；
整句前提与选择办理
-/
def check_6d56e5c5938b_30 : Rule :=
  ⟨"获得国家无偿献血奖", "无偿捐献造血干细胞奉献奖的个人", "", "凭相关证件在自治区内免费游览利用公共资源建设的景区", .choice⟩
theorem rule_6d56e5c5938b_30 (e : Evidence) :
    review check_6d56e5c5938b_30 e = outcome check_6d56e5c5938b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d56e5c5938b_30.context = .yes ∧ e.party check_6d56e5c5938b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d56e5c5938b_30.action = .yes ∧ qualification check_6d56e5c5938b_30 e = .yes :=
  review_iff check_6d56e5c5938b_30 e
example : tests check_6d56e5c5938b_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第七条（节选）　公安机关、出入境边防检查机关和边境管理、海关、外事部门应当按照职责权限健全边境管理情况通报、联防联管、应急处置机制，配合解放军边防部队和内蒙古军区系统开展边防防卫管控。
整句前提与履行义务
-/
def check_bb974b80623e_7 : Rule :=
  ⟨"公安机关、出入境边防检查机关和边境管理、海关、外事部门", "公安机关、出入境边防检查机关和边境管理、海关、外事部门", "", "按照职责权限健全边境管理情况通报、联防联管、应急处置机制，配合解放军边防部队和内蒙古军区系统开展边防防卫管控", .duty⟩
theorem rule_bb974b80623e_7 (e : Evidence) :
    review check_bb974b80623e_7 e = outcome check_bb974b80623e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb974b80623e_7.context = .yes ∧ e.party check_bb974b80623e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb974b80623e_7.action = .yes ∧ qualification check_bb974b80623e_7 e = .yes :=
  review_iff check_bb974b80623e_7 e
example : tests check_bb974b80623e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
