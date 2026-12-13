import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第十六条（节选）　在道路免费公共停车泊位持续停放超过三十日的车辆，公安机关交通管理部门、综合行政执法部门应当根据职责分工，责令车辆所有人或者使用人限期驶离；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_772446791586_16 : Rule :=
  ⟨"在道路免费公共停车泊位持续停放超过三十日的车辆", "公安机关交通管理部门、综合行政执法部门", "", "根据职责分工，责令车辆所有人或者使用人限期驶离", .duty⟩
theorem rule_772446791586_16 (e : Evidence) :
    review check_772446791586_16 e = outcome check_772446791586_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_772446791586_16.context = .yes ∧ e.party check_772446791586_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_772446791586_16.action = .yes ∧ qualification check_772446791586_16 e = .yes :=
  review_iff check_772446791586_16 e
example : tests check_772446791586_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十五条（节选）　市、县（区）人民政府应当设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e82a6e792077_25 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "设立投诉举报平台，受理不文明行为的投诉举报，并及时查处、反馈结果，为投诉人、举报人保密", .duty⟩
theorem rule_e82a6e792077_25 (e : Evidence) :
    review check_e82a6e792077_25 e = outcome check_e82a6e792077_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e82a6e792077_25.context = .yes ∧ e.party check_e82a6e792077_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e82a6e792077_25.action = .yes ∧ qualification check_e82a6e792077_25 e = .yes :=
  review_iff check_e82a6e792077_25 e
example : tests check_e82a6e792077_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第九条（节选）　湖笔应当经过择料、水盆、结头、装套、蒲墩、镶嵌、择笔、刻字等主要工序制作而成，笔头原材料以山羊等动物毛毫为主，秉承“精、纯、美”准则，体现“尖、齐、圆、健”特性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c360b4b296aa_9 : Rule :=
  ⟨"湖笔", "本分句依上下文确定的适用主体", "", "经过择料、水盆、结头、装套、蒲墩、镶嵌、择笔、刻字等主要工序制作而成，笔头原材料以山羊等动物毛毫为主，秉承“精、纯、美”准则，体现“尖、齐、圆、健”特性", .duty⟩
theorem rule_c360b4b296aa_9 (e : Evidence) :
    review check_c360b4b296aa_9 e = outcome check_c360b4b296aa_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c360b4b296aa_9.context = .yes ∧ e.party check_c360b4b296aa_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c360b4b296aa_9.action = .yes ∧ qualification check_c360b4b296aa_9 e = .yes :=
  review_iff check_c360b4b296aa_9 e
example : tests check_c360b4b296aa_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十三条（节选）　生态环境、自然资源和规划、农业农村等部门应当制定并实施本地标志性物种和种群保护恢复方案、野生动物放归和增殖放流计划、替代生境研究和示范建设方案，参与建立外来物种入侵风险评估制度和监测预警体系，防治福寿螺、松材线虫、加拿大一枝黄花、水葫芦等外来物种侵害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e345b48dcf6_33 : Rule :=
  ⟨"生态环境、自然资源和规划、农业农村等部门", "生态环境、自然资源和规划、农业农村等部门", "", "制定并实施本地标志性物种和种群保护恢复方案、野生动物放归和增殖放流计划、替代生境研究和示范建设方案，参与建立外来物种入侵风险评估制度和监测预警体系，防治福寿螺、松材线虫、加拿大一枝黄花、水葫芦等外来物种侵害", .duty⟩
theorem rule_8e345b48dcf6_33 (e : Evidence) :
    review check_8e345b48dcf6_33 e = outcome check_8e345b48dcf6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e345b48dcf6_33.context = .yes ∧ e.party check_8e345b48dcf6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e345b48dcf6_33.action = .yes ∧ qualification check_8e345b48dcf6_33 e = .yes :=
  review_iff check_8e345b48dcf6_33 e
example : tests check_8e345b48dcf6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文节选
第十五条（节选）　公安部门、应急管理部门应当受理并及时查处；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a146a120946_15 : Rule :=
  ⟨"公安部门、应急管理部门", "公安部门、应急管理部门", "", "受理并及时查处", .duty⟩
theorem rule_9a146a120946_15 (e : Evidence) :
    review check_9a146a120946_15 e = outcome check_9a146a120946_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a146a120946_15.context = .yes ∧ e.party check_9a146a120946_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a146a120946_15.action = .yes ∧ qualification check_9a146a120946_15 e = .yes :=
  review_iff check_9a146a120946_15 e
example : tests check_9a146a120946_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三十九条（节选）　市、区县人民政府应当建立金融风险防范和化解工作机制,加强风险预警监测,强化宣传引导,依法打击非法金融活动,取缔非法金融组织,稳妥处置金融风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27125dec9468_39 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "建立金融风险防范和化解工作机制,加强风险预警监测,强化宣传引导,依法打击非法金融活动,取缔非法金融组织,稳妥处置金融风险", .duty⟩
theorem rule_27125dec9468_39 (e : Evidence) :
    review check_27125dec9468_39 e = outcome check_27125dec9468_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_27125dec9468_39.context = .yes ∧ e.party check_27125dec9468_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27125dec9468_39.action = .yes ∧ qualification check_27125dec9468_39 e = .yes :=
  review_iff check_27125dec9468_39 e
example : tests check_27125dec9468_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第十九条（节选）　设置非机动车停放泊位，不得占用盲道、消防车通道、疏散通道、安全出口等公共设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_613df14624c2_19 : Rule :=
  ⟨"设置非机动车停放泊位，", "本分句依上下文确定的适用主体", "", "占用盲道、消防车通道、疏散通道、安全出口等公共设施", .ban⟩
theorem rule_613df14624c2_19 (e : Evidence) :
    review check_613df14624c2_19 e = outcome check_613df14624c2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_613df14624c2_19.context = .yes ∧ e.party check_613df14624c2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_613df14624c2_19.action = .yes ∧ qualification check_613df14624c2_19 e = .yes :=
  review_iff check_613df14624c2_19 e
example : tests check_613df14624c2_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
