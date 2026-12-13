import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，贯彻新发展理念，倡导和弘扬社会主义核心价值观，依照宪法法律赋予的职权，深入推进法治石嘴山建设，保障在法治轨道上推进全市高质量发展。
适用语境与履行义务
-/
def check_0230585ca992_3 : Rule :=
  ⟨"地方立法", "地方立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，贯彻新发展理念，倡导和弘扬社会主义核心价值观，依照宪法法律赋予的职权，深入推进法治石嘴山建设，保障在法治轨道上推进全市高质量发展", .duty⟩
theorem rule_0230585ca992_3 (e : Evidence) :
    review check_0230585ca992_3 e = outcome check_0230585ca992_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0230585ca992_3.context = .yes ∧ e.party check_0230585ca992_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0230585ca992_3.action = .yes ∧ qualification check_0230585ca992_3 e = .yes :=
  review_iff check_0230585ca992_3 e
example : tests check_0230585ca992_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第九条（节选）　城市建成区内每户限养犬一只，城市建成区外每户饲养犬不得超过两只。
适用语境与禁止行为
-/
def check_cd3283d9c163_9 : Rule :=
  ⟨"城市建成区内每户限养犬一只", "城市建成区外每户饲养犬", "", "超过两只", .ban⟩
theorem rule_cd3283d9c163_9 (e : Evidence) :
    review check_cd3283d9c163_9 e = outcome check_cd3283d9c163_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd3283d9c163_9.context = .yes ∧ e.party check_cd3283d9c163_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd3283d9c163_9.action = .yes ∧ qualification check_cd3283d9c163_9 e = .yes :=
  review_iff check_cd3283d9c163_9 e
example : tests check_cd3283d9c163_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第十三条（节选）　市、县（区）人民政府应当充分考虑湿地生态功能需要，引导、扶持单位和个人依法、科学利用湿地周边资源，推动湿地周边地区绿色发展。
适用语境与履行义务
-/
def check_01a1ca8ec1fb_13 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "充分考虑湿地生态功能需要，引导、扶持单位和个人依法、科学利用湿地周边资源，推动湿地周边地区绿色发展", .duty⟩
theorem rule_01a1ca8ec1fb_13 (e : Evidence) :
    review check_01a1ca8ec1fb_13 e = outcome check_01a1ca8ec1fb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a1ca8ec1fb_13.context = .yes ∧ e.party check_01a1ca8ec1fb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a1ca8ec1fb_13.action = .yes ∧ qualification check_01a1ca8ec1fb_13 e = .yes :=
  review_iff check_01a1ca8ec1fb_13 e
example : tests check_01a1ca8ec1fb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第六条（节选）　饮用水水源受法律保护，任何单位和个人都有权对污染、危害水源安全的行为进行举报。
适用语境与行使权利
-/
def check_ee218804171f_6 : Rule :=
  ⟨"饮用水水源受法律保护", "任何单位和个人都", "", "对污染、危害水源安全的行为进行举报", .right⟩
theorem rule_ee218804171f_6 (e : Evidence) :
    review check_ee218804171f_6 e = outcome check_ee218804171f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee218804171f_6.context = .yes ∧ e.party check_ee218804171f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee218804171f_6.action = .yes ∧ qualification check_ee218804171f_6 e = .yes :=
  review_iff check_ee218804171f_6 e
example : tests check_ee218804171f_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
