import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第九条（节选）　停车场专项规划应当确定城市停车总体发展战略，统筹地上地下空间，合理布局停车场，明确控制目标和建设时序，并将停车场与城市交通枢纽、城市轨道交通换乘站紧密衔接。
适用语境与履行义务
-/
def check_afc6089e8fc8_9 : Rule :=
  ⟨"停车场专项规划", "停车场专项规划", "", "确定城市停车总体发展战略，统筹地上地下空间，合理布局停车场，明确控制目标和建设时序，并将停车场与城市交通枢纽、城市轨道交通换乘站紧密衔接", .duty⟩
theorem rule_afc6089e8fc8_9 (e : Evidence) :
    review check_afc6089e8fc8_9 e = outcome check_afc6089e8fc8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_afc6089e8fc8_9.context = .yes ∧ e.party check_afc6089e8fc8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afc6089e8fc8_9.action = .yes ∧ qualification check_afc6089e8fc8_9 e = .yes :=
  review_iff check_afc6089e8fc8_9 e
example : tests check_afc6089e8fc8_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十九条（节选）　未取得建设工程规划许可证的建设项目，有关部门不得办理施工许可、商品房预售或者销售许可等手续。
适用语境与禁止行为
-/
def check_759c76a728db_29 : Rule :=
  ⟨"未取得建设工程规划许可证的建设项目", "有关部门", "", "办理施工许可、商品房预售或者销售许可等手续", .ban⟩
theorem rule_759c76a728db_29 (e : Evidence) :
    review check_759c76a728db_29 e = outcome check_759c76a728db_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_759c76a728db_29.context = .yes ∧ e.party check_759c76a728db_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_759c76a728db_29.action = .yes ∧ qualification check_759c76a728db_29 e = .yes :=
  review_iff check_759c76a728db_29 e
example : tests check_759c76a728db_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十条（节选）　经批准挖掘的道路，应当在规定期限内恢复路面。
适用语境与履行义务
-/
def check_17f102269b67_10 : Rule :=
  ⟨"经批准挖掘的道路", "经批准挖掘的道路", "", "在规定期限内恢复路面", .duty⟩
theorem rule_17f102269b67_10 (e : Evidence) :
    review check_17f102269b67_10 e = outcome check_17f102269b67_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_17f102269b67_10.context = .yes ∧ e.party check_17f102269b67_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17f102269b67_10.action = .yes ∧ qualification check_17f102269b67_10 e = .yes :=
  review_iff check_17f102269b67_10 e
example : tests check_17f102269b67_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十六条（节选）　机动车辆应当在停车场整齐停放。
适用语境与履行义务
-/
def check_17f102269b67_16 : Rule :=
  ⟨"机动车辆", "机动车辆", "", "在停车场整齐停放", .duty⟩
theorem rule_17f102269b67_16 (e : Evidence) :
    review check_17f102269b67_16 e = outcome check_17f102269b67_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_17f102269b67_16.context = .yes ∧ e.party check_17f102269b67_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17f102269b67_16.action = .yes ∧ qualification check_17f102269b67_16 e = .yes :=
  review_iff check_17f102269b67_16 e
example : tests check_17f102269b67_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十七条（节选）　中小学（幼儿园）应当根据中小学学科课程标准和儿童学习与发展指南，制定实施教学计划，优化教学环节和教学方式，深化课堂教学改革，实施基于核心素养培育的课堂教学范式，面向全体学生，引导学生主动思考、积极提问、自主探究，实施差异化教学和个别化指导。
适用语境与履行义务
-/
def check_66676db82969_27 : Rule :=
  ⟨"中小学（幼儿园）", "中小学（幼儿园）", "", "根据中小学学科课程标准和儿童学习与发展指南，制定实施教学计划，优化教学环节和教学方式，深化课堂教学改革，实施基于核心素养培育的课堂教学范式，面向全体学生，引导学生主动思考、积极提问、自主探究，实施差异化教学和个别化指导", .duty⟩
theorem rule_66676db82969_27 (e : Evidence) :
    review check_66676db82969_27 e = outcome check_66676db82969_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_66676db82969_27.context = .yes ∧ e.party check_66676db82969_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66676db82969_27.action = .yes ∧ qualification check_66676db82969_27 e = .yes :=
  review_iff check_66676db82969_27 e
example : tests check_66676db82969_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第十三条（节选）　安全总监或者其他专职安全生产分管负责人应当具有工程师以上相关专业的技术职称或者取得相关专业的注册安全工程师资格，熟悉安全生产法律、法规、标准和规范。
适用语境与履行义务
-/
def check_5de143724a26_13 : Rule :=
  ⟨"安全总监或者其他专职安全生产分管负责人", "安全总监或者其他专职安全生产分管负责人", "", "具有工程师以上相关专业的技术职称或者取得相关专业的注册安全工程师资格，熟悉安全生产法律、法规、标准和规范", .duty⟩
theorem rule_5de143724a26_13 (e : Evidence) :
    review check_5de143724a26_13 e = outcome check_5de143724a26_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5de143724a26_13.context = .yes ∧ e.party check_5de143724a26_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5de143724a26_13.action = .yes ∧ qualification check_5de143724a26_13 e = .yes :=
  review_iff check_5de143724a26_13 e
example : tests check_5de143724a26_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第三十七条（节选）　任何单位和个人对扬尘污染违法行为，有权进行劝阻、投诉和举报。
适用语境与行使权利
-/
def check_daf7360b461e_37 : Rule :=
  ⟨"任何单位和个人对扬尘污染违法行为", "任何单位和个人对扬尘污染违法行为", "", "进行劝阻、投诉和举报", .right⟩
theorem rule_daf7360b461e_37 (e : Evidence) :
    review check_daf7360b461e_37 e = outcome check_daf7360b461e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_daf7360b461e_37.context = .yes ∧ e.party check_daf7360b461e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daf7360b461e_37.action = .yes ∧ qualification check_daf7360b461e_37 e = .yes :=
  review_iff check_daf7360b461e_37 e
example : tests check_daf7360b461e_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当对在献血工作中作出显著成绩的单位和个人给予表彰奖励。
适用语境与履行义务
-/
def check_5990905d99be_27 : Rule :=
  ⟨"市、县（市）、区人民政府", "市、县（市）、区人民政府", "", "对在献血工作中作出显著成绩的单位和个人给予表彰奖励", .duty⟩
theorem rule_5990905d99be_27 (e : Evidence) :
    review check_5990905d99be_27 e = outcome check_5990905d99be_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5990905d99be_27.context = .yes ∧ e.party check_5990905d99be_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5990905d99be_27.action = .yes ∧ qualification check_5990905d99be_27 e = .yes :=
  review_iff check_5990905d99be_27 e
example : tests check_5990905d99be_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
