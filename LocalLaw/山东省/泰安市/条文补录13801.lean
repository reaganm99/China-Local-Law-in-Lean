import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十九条（节选）　在不影响道路交通安全的前提下，公共厕所附近可以设置临时道路停车泊位。
适用语境与选择办理
-/
def check_7604100afbcc_19 : Rule :=
  ⟨"在不影响道路交通安全的前提下", "公共厕所附近", "", "设置临时道路停车泊位", .choice⟩
theorem rule_7604100afbcc_19 (e : Evidence) :
    review check_7604100afbcc_19 e = outcome check_7604100afbcc_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7604100afbcc_19.context = .yes ∧ e.party check_7604100afbcc_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7604100afbcc_19.action = .yes ∧ qualification check_7604100afbcc_19 e = .yes :=
  review_iff check_7604100afbcc_19 e
example : tests check_7604100afbcc_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第三十条（节选）　其他任何单位或者个人不得设置、撤除、占用、挪用停车泊位，设置停车障碍。
适用语境与禁止行为
-/
def check_7604100afbcc_30 : Rule :=
  ⟨"其他任何单位或者个人", "其他任何单位或者个人", "", "设置、撤除、占用、挪用停车泊位，设置停车障碍", .ban⟩
theorem rule_7604100afbcc_30 (e : Evidence) :
    review check_7604100afbcc_30 e = outcome check_7604100afbcc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7604100afbcc_30.context = .yes ∧ e.party check_7604100afbcc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7604100afbcc_30.action = .yes ∧ qualification check_7604100afbcc_30 e = .yes :=
  review_iff check_7604100afbcc_30 e
example : tests check_7604100afbcc_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治泰安建设。
适用语境与履行义务
-/
def check_deea71102baa_3 : Rule :=
  ⟨"地方立法", "地方立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治市，深入推进法治泰安建设", .duty⟩
theorem rule_deea71102baa_3 (e : Evidence) :
    review check_deea71102baa_3 e = outcome check_deea71102baa_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_deea71102baa_3.context = .yes ∧ e.party check_deea71102baa_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_deea71102baa_3.action = .yes ∧ qualification check_deea71102baa_3 e = .yes :=
  review_iff check_deea71102baa_3 e
example : tests check_deea71102baa_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门可以结合本地实际，组织指导相关行业企业制定并落实差异化错峰生产措施，减少或者停止直接排放大气污染物的生产作业和运输等活动。
适用语境与选择办理
-/
def check_0e8a7e200f7a_20 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "结合本地实际，组织指导相关行业企业制定并落实差异化错峰生产措施，减少或者停止直接排放大气污染物的生产作业和运输等活动", .choice⟩
theorem rule_0e8a7e200f7a_20 (e : Evidence) :
    review check_0e8a7e200f7a_20 e = outcome check_0e8a7e200f7a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e8a7e200f7a_20.context = .yes ∧ e.party check_0e8a7e200f7a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e8a7e200f7a_20.action = .yes ∧ qualification check_0e8a7e200f7a_20 e = .yes :=
  review_iff check_0e8a7e200f7a_20 e
example : tests check_0e8a7e200f7a_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第八条（节选）　市、县（市、区）人民政府应当采取有效措施统筹开展水源涵养和生态保护修复，加大对大汶河、东平湖等重点区域环境综合治理力度，建设大汶河绿色生态廊道，打造绿色生态可持续发展示范区，推动黄河流域区域协同发展。
适用语境与履行义务
-/
def check_f8bb4b746ed3_8 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "采取有效措施统筹开展水源涵养和生态保护修复，加大对大汶河、东平湖等重点区域环境综合治理力度，建设大汶河绿色生态廊道，打造绿色生态可持续发展示范区，推动黄河流域区域协同发展", .duty⟩
theorem rule_f8bb4b746ed3_8 (e : Evidence) :
    review check_f8bb4b746ed3_8 e = outcome check_f8bb4b746ed3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8bb4b746ed3_8.context = .yes ∧ e.party check_f8bb4b746ed3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8bb4b746ed3_8.action = .yes ∧ qualification check_f8bb4b746ed3_8 e = .yes :=
  review_iff check_f8bb4b746ed3_8 e
example : tests check_f8bb4b746ed3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第九条（节选）　市、县（市、区）人民政府应当科学划分河湖岸线功能区，合理划定生产、生活、生态空间管制界限，严格控制开发利用强度，加大河道整治力度，开展河湖健康评估，促进河湖生态系统健康。
适用语境与履行义务
-/
def check_f8bb4b746ed3_9 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "科学划分河湖岸线功能区，合理划定生产、生活、生态空间管制界限，严格控制开发利用强度，加大河道整治力度，开展河湖健康评估，促进河湖生态系统健康", .duty⟩
theorem rule_f8bb4b746ed3_9 (e : Evidence) :
    review check_f8bb4b746ed3_9 e = outcome check_f8bb4b746ed3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8bb4b746ed3_9.context = .yes ∧ e.party check_f8bb4b746ed3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8bb4b746ed3_9.action = .yes ∧ qualification check_f8bb4b746ed3_9 e = .yes :=
  review_iff check_f8bb4b746ed3_9 e
example : tests check_f8bb4b746ed3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
