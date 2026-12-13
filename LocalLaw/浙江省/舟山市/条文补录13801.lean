import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第四十二条（节选）　个人被吊销海钓许可证的，自吊销之日起一年内不得重新申请海钓许可证。
适用语境与禁止行为
-/
def check_8ea69aa23dd1_42 : Rule :=
  ⟨"个人被吊销海钓许可证的", "自吊销之日起一年内", "", "重新申请海钓许可证", .ban⟩
theorem rule_8ea69aa23dd1_42 (e : Evidence) :
    review check_8ea69aa23dd1_42 e = outcome check_8ea69aa23dd1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ea69aa23dd1_42.context = .yes ∧ e.party check_8ea69aa23dd1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ea69aa23dd1_42.action = .yes ∧ qualification check_8ea69aa23dd1_42 e = .yes :=
  review_iff check_8ea69aa23dd1_42 e
example : tests check_8ea69aa23dd1_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第二十条（节选）　市、县（区）人民政府应当合理规划、建设出租汽车综合服务区，为驾驶员提供车辆清洗、充电、就餐、如厕、休息等综合配套服务。
适用语境与履行义务
-/
def check_f6201bbfb285_20 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "合理规划、建设出租汽车综合服务区，为驾驶员提供车辆清洗、充电、就餐、如厕、休息等综合配套服务", .duty⟩
theorem rule_f6201bbfb285_20 (e : Evidence) :
    review check_f6201bbfb285_20 e = outcome check_f6201bbfb285_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6201bbfb285_20.context = .yes ∧ e.party check_f6201bbfb285_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6201bbfb285_20.action = .yes ∧ qualification check_f6201bbfb285_20 e = .yes :=
  review_iff check_f6201bbfb285_20 e
example : tests check_f6201bbfb285_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第二十三条（节选）　本条规定的服务项目与市、县(区)已有的护理补贴项目适用就高、不重复原则,也可以由服务对象自愿选择。
适用语境与选择办理
-/
def check_85b183fcd6e9_23 : Rule :=
  ⟨"本条规定的服务项目与市、县(区)已有的护理补贴项目适用就高、不重复原则,也", "本条规定的服务项目与市、县(区)已有的护理补贴项目适用就高、不重复原则,也", "", "由服务对象自愿选择", .choice⟩
theorem rule_85b183fcd6e9_23 (e : Evidence) :
    review check_85b183fcd6e9_23 e = outcome check_85b183fcd6e9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_85b183fcd6e9_23.context = .yes ∧ e.party check_85b183fcd6e9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85b183fcd6e9_23.action = .yes ∧ qualification check_85b183fcd6e9_23 e = .yes :=
  review_iff check_85b183fcd6e9_23 e
example : tests check_85b183fcd6e9_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第八条（节选）　依法批准的有关风景区保护的国土空间规划是风景区保护、建设和管理等各项活动的依据,任何单位和个人应当遵守。
适用语境与履行义务
-/
def check_c9b5e131215f_8 : Rule :=
  ⟨"依法批准的有关风景区保护的国土空间规划是风景区保护、建设和管理等各项活动的依据,任何单位和个人", "依法批准的有关风景区保护的国土空间规划是风景区保护、建设和管理等各项活动的依据,任何单位和个人", "", "遵守", .duty⟩
theorem rule_c9b5e131215f_8 (e : Evidence) :
    review check_c9b5e131215f_8 e = outcome check_c9b5e131215f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b5e131215f_8.context = .yes ∧ e.party check_c9b5e131215f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b5e131215f_8.action = .yes ∧ qualification check_c9b5e131215f_8 e = .yes :=
  review_iff check_c9b5e131215f_8 e
example : tests check_c9b5e131215f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十三条（节选）　专职网格员可以由村、社区专职工作者担任或者由县(区)网格化工作机构按照规定统一招聘。
适用语境与选择办理
-/
def check_17ccaf099dbb_13 : Rule :=
  ⟨"专职网格员", "专职网格员", "", "由村、社区专职工作者担任或者由县(区)网格化工作机构按照规定统一招聘", .choice⟩
theorem rule_17ccaf099dbb_13 (e : Evidence) :
    review check_17ccaf099dbb_13 e = outcome check_17ccaf099dbb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ccaf099dbb_13.context = .yes ∧ e.party check_17ccaf099dbb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ccaf099dbb_13.action = .yes ∧ qualification check_17ccaf099dbb_13 e = .yes :=
  review_iff check_17ccaf099dbb_13 e
example : tests check_17ccaf099dbb_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
