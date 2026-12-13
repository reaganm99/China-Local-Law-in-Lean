import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第三十条（节选）　允许携带犬类等动物进入的综合公园、规模较大的社区公园等，有条件的，应当划定动物集中活动区域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad63e44c3c02_30 : Rule :=
  ⟨"允许携带犬类等动物进入的综合公园、规模较大的社区公园等，有条件的，", "本分句依上下文确定的适用主体", "", "划定动物集中活动区域", .duty⟩
theorem rule_ad63e44c3c02_30 (e : Evidence) :
    review check_ad63e44c3c02_30 e = outcome check_ad63e44c3c02_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad63e44c3c02_30.context = .yes ∧ e.party check_ad63e44c3c02_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad63e44c3c02_30.action = .yes ∧ qualification check_ad63e44c3c02_30 e = .yes :=
  review_iff check_ad63e44c3c02_30 e
example : tests check_ad63e44c3c02_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二十三条（节选）　城镇绿化的养护管理责任人应当按照国家、省、市绿化养护技术规范和标准进行养护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f22c159645e_23 : Rule :=
  ⟨"城镇绿化的养护管理责任人", "城镇绿化的养护管理责任人", "", "按照国家、省、市绿化养护技术规范和标准进行养护", .duty⟩
theorem rule_1f22c159645e_23 (e : Evidence) :
    review check_1f22c159645e_23 e = outcome check_1f22c159645e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f22c159645e_23.context = .yes ∧ e.party check_1f22c159645e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f22c159645e_23.action = .yes ∧ qualification check_1f22c159645e_23 e = .yes :=
  review_iff check_1f22c159645e_23 e
example : tests check_1f22c159645e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第九条（节选）　公民应当维护宪法和法律权威，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_144c768c5c3d_9 : Rule :=
  ⟨"公民", "公民", "", "维护宪法和法律权威，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德", .duty⟩
theorem rule_144c768c5c3d_9 (e : Evidence) :
    review check_144c768c5c3d_9 e = outcome check_144c768c5c3d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_144c768c5c3d_9.context = .yes ∧ e.party check_144c768c5c3d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_144c768c5c3d_9.action = .yes ∧ qualification check_144c768c5c3d_9 e = .yes :=
  review_iff check_144c768c5c3d_9 e
example : tests check_144c768c5c3d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十三条（节选）　市、县（区）人民政府及有关部门制定文明行为促进工作相关的就业、就学、住房、医疗、社会保障等经济社会公共政策，应当符合社会文明进步要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_144c768c5c3d_23 : Rule :=
  ⟨"市、县（区）人民政府及有关部门制定文明行为促进工作相关的就业、就学、住房、医疗、社会保障等经济社会公共政策，", "本分句依上下文确定的适用主体", "", "符合社会文明进步要求", .duty⟩
theorem rule_144c768c5c3d_23 (e : Evidence) :
    review check_144c768c5c3d_23 e = outcome check_144c768c5c3d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_144c768c5c3d_23.context = .yes ∧ e.party check_144c768c5c3d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_144c768c5c3d_23.action = .yes ∧ qualification check_144c768c5c3d_23 e = .yes :=
  review_iff check_144c768c5c3d_23 e
example : tests check_144c768c5c3d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第十三条（节选）　市、砀山县气象主管机构应当加强气象灾害监测，及时发布气象灾害预报预警，并会同农业农村部门指导砀山酥梨生产者做好气象灾害防御工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0b3d5aa808d_13 : Rule :=
  ⟨"市、砀山县气象主管机构", "市、砀山县气象主管机构", "", "加强气象灾害监测，及时发布气象灾害预报预警，并会同农业农村部门指导砀山酥梨生产者做好气象灾害防御工作", .duty⟩
theorem rule_e0b3d5aa808d_13 (e : Evidence) :
    review check_e0b3d5aa808d_13 e = outcome check_e0b3d5aa808d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0b3d5aa808d_13.context = .yes ∧ e.party check_e0b3d5aa808d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0b3d5aa808d_13.action = .yes ∧ qualification check_e0b3d5aa808d_13 e = .yes :=
  review_iff check_e0b3d5aa808d_13 e
example : tests check_e0b3d5aa808d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第十条（节选）　对濒危的、活态传承较为困难的代表性项目，市、县（区）人民政府及其文化和旅游部门应当通过记录、整理其内容、表演形式、技艺流程，编印图书，制作影音资料，建立档案，收集、收藏和修缮相关实物、资料、场所等方式，进行抢救性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84a1fb93c52a_10 : Rule :=
  ⟨"对濒危的、活态传承较为困难的代表性项目", "市、县（区）人民政府及其文化和旅游部门", "", "通过记录、整理其内容、表演形式、技艺流程，编印图书，制作影音资料，建立档案，收集、收藏和修缮相关实物、资料、场所等方式，进行抢救性保护", .duty⟩
theorem rule_84a1fb93c52a_10 (e : Evidence) :
    review check_84a1fb93c52a_10 e = outcome check_84a1fb93c52a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a1fb93c52a_10.context = .yes ∧ e.party check_84a1fb93c52a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a1fb93c52a_10.action = .yes ∧ qualification check_84a1fb93c52a_10 e = .yes :=
  review_iff check_84a1fb93c52a_10 e
example : tests check_84a1fb93c52a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
