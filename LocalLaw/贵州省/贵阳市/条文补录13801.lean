import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十九条（节选）　在公园、绿化广场开展社会公益活动，应当经过管理单位同意。
适用语境与履行义务
-/
def check_6ed1ba1ef240_19 : Rule :=
  ⟨"在公园、绿化广场开展社会公益活动", "在公园、绿化广场开展社会公益活动", "", "经过管理单位同意", .duty⟩
theorem rule_6ed1ba1ef240_19 (e : Evidence) :
    review check_6ed1ba1ef240_19 e = outcome check_6ed1ba1ef240_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ed1ba1ef240_19.context = .yes ∧ e.party check_6ed1ba1ef240_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ed1ba1ef240_19.action = .yes ∧ qualification check_6ed1ba1ef240_19 e = .yes :=
  review_iff check_6ed1ba1ef240_19 e
example : tests check_6ed1ba1ef240_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第二十六条（节选）　实行政府投资重点项目公示制度，发展和改革行政主管部门应当将项目的确定、实施及其执行的主要情况向社会公布。
适用语境与履行义务
-/
def check_de214a59729b_26 : Rule :=
  ⟨"实行政府投资重点项目公示制度", "发展和改革行政主管部门", "", "将项目的确定、实施及其执行的主要情况向社会公布", .duty⟩
theorem rule_de214a59729b_26 (e : Evidence) :
    review check_de214a59729b_26 e = outcome check_de214a59729b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_de214a59729b_26.context = .yes ∧ e.party check_de214a59729b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de214a59729b_26.action = .yes ∧ qualification check_de214a59729b_26 e = .yes :=
  review_iff check_de214a59729b_26 e
example : tests check_de214a59729b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第五条（节选）　任何单位和个人未依照法律、法规规定批准，不得开展胎儿性别鉴定和人工终止妊娠手术。
适用语境与禁止行为
-/
def check_4eca6855f486_5 : Rule :=
  ⟨"任何单位和个人未依照法律、法规规定批准", "任何单位和个人未依照法律、法规规定批准", "", "开展胎儿性别鉴定和人工终止妊娠手术", .ban⟩
theorem rule_4eca6855f486_5 (e : Evidence) :
    review check_4eca6855f486_5 e = outcome check_4eca6855f486_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eca6855f486_5.context = .yes ∧ e.party check_4eca6855f486_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eca6855f486_5.action = .yes ∧ qualification check_4eca6855f486_5 e = .yes :=
  review_iff check_4eca6855f486_5 e
example : tests check_4eca6855f486_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第二十一条（节选）　未经依法许可生产或者不符合机动车、非机动车国家安全技术标准的电动自行车、摩托车、电动三轮车、电动四轮车和残疾人机动轮椅车，不得在本市销售和登记。
适用语境与禁止行为
-/
def check_ff29260a9f8b_21 : Rule :=
  ⟨"未经依法许可生产或者不符合机动车、非机动车国家安全技术标准的电动自行车、摩托车、电动三轮车、电动四轮车和残疾人机动轮椅车", "未经依法许可生产或者不符合机动车、非机动车国家安全技术标准的电动自行车、摩托车、电动三轮车、电动四轮车和残疾人机动轮椅车", "", "在本市销售和登记", .ban⟩
theorem rule_ff29260a9f8b_21 (e : Evidence) :
    review check_ff29260a9f8b_21 e = outcome check_ff29260a9f8b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_21.context = .yes ∧ e.party check_ff29260a9f8b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_21.action = .yes ∧ qualification check_ff29260a9f8b_21 e = .yes :=
  review_iff check_ff29260a9f8b_21 e
example : tests check_ff29260a9f8b_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第四十二条（节选）　有关主管部门、单位和个人应当配合深度调查。
适用语境与履行义务
-/
def check_ff29260a9f8b_42 : Rule :=
  ⟨"有关主管部门、单位和个人", "有关主管部门、单位和个人", "", "配合深度调查", .duty⟩
theorem rule_ff29260a9f8b_42 (e : Evidence) :
    review check_ff29260a9f8b_42 e = outcome check_ff29260a9f8b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_42.context = .yes ∧ e.party check_ff29260a9f8b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_42.action = .yes ∧ qualification check_ff29260a9f8b_42 e = .yes :=
  review_iff check_ff29260a9f8b_42 e
example : tests check_ff29260a9f8b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第六条（节选）　非公有制经济组织的工会主席、副主席、委员及组织员依照《中国工会章程》民主选举产生，选举结果必须报上一级工会批准。
适用语境与履行义务
-/
def check_ff41234132fb_6 : Rule :=
  ⟨"非公有制经济组织的工会主席、副主席、委员及组织员依照《中国工会章程》民主选举产生", "选举结果", "", "报上一级工会批准", .duty⟩
theorem rule_ff41234132fb_6 (e : Evidence) :
    review check_ff41234132fb_6 e = outcome check_ff41234132fb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff41234132fb_6.context = .yes ∧ e.party check_ff41234132fb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff41234132fb_6.action = .yes ∧ qualification check_ff41234132fb_6 e = .yes :=
  review_iff check_ff41234132fb_6 e
example : tests check_ff41234132fb_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
