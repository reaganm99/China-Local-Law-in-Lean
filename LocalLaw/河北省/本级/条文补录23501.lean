import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第七条（节选）　任何单位和个人进入塞罕坝机械林场以及周边区域,均有预防火灾、保护防火设施设备、报告火情的义务，严禁从事可能造成火灾后果的行为，不得将各类火源火种带入林区。
同一事项的主体范围与禁止行为
-/
def check_53829ec33b70_7 : Rule :=
  ⟨"任何单位和个人进入塞罕坝机械林场以及周边区域,均有预防火灾、保护防火设施设备、报告火情的义务，严禁从事可能造成火灾后果的行为", "依原条核实的行为主体或事项", "", "将各类火源火种带入林区", .ban⟩
theorem rule_53829ec33b70_7 (e : Evidence) :
    review check_53829ec33b70_7 e = outcome check_53829ec33b70_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_7.context = .yes ∧ e.party check_53829ec33b70_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_7.action = .yes ∧ qualification check_53829ec33b70_7 e = .yes :=
  review_iff check_53829ec33b70_7 e
example : tests check_53829ec33b70_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四十三条（节选）　（三）铁路、公路、管道、电力、水利、通信等跨行政区域的建设项目，应当在有关的城市、县人民政府城乡规划主管部门提出初审意见后，向共同的上一级人民政府城乡规划主管部门申请核发选址意见书；
同一事项的主体范围与履行义务
-/
def check_0713ee63705a_43 : Rule :=
  ⟨"（三）铁路、公路、管道、电力、水利、通信等跨行政区域的建设项目", "依原条核实的行为主体或事项", "", "在有关的城市、县人民政府城乡规划主管部门提出初审意见后，向共同的上一级人民政府城乡规划主管部门申请核发选址意见书", .duty⟩
theorem rule_0713ee63705a_43 (e : Evidence) :
    review check_0713ee63705a_43 e = outcome check_0713ee63705a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0713ee63705a_43.context = .yes ∧ e.party check_0713ee63705a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0713ee63705a_43.action = .yes ∧ qualification check_0713ee63705a_43 e = .yes :=
  review_iff check_0713ee63705a_43 e
example : tests check_0713ee63705a_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五十三条（节选）　在学校及其周边进行施工作业等活动的单位或者个人，应当根据学校及其周边道路、环境等情况采取安全防护措施，保障学生、教职工安全。
同一事项的主体范围与履行义务
-/
def check_e731cc5329d4_53 : Rule :=
  ⟨"在学校及其周边进行施工作业等活动的单位或者个人", "依原条核实的行为主体或事项", "", "根据学校及其周边道路、环境等情况采取安全防护措施，保障学生、教职工安全", .duty⟩
theorem rule_e731cc5329d4_53 (e : Evidence) :
    review check_e731cc5329d4_53 e = outcome check_e731cc5329d4_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_e731cc5329d4_53.context = .yes ∧ e.party check_e731cc5329d4_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e731cc5329d4_53.action = .yes ∧ qualification check_e731cc5329d4_53 e = .yes :=
  review_iff check_e731cc5329d4_53 e
example : tests check_e731cc5329d4_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第二十四条（节选）　建筑物的使用单位或者管理单位应当对建筑物的自动消防设施定期实施维护保养，每年至少进行一次全面检测，检测记录存档备查。
同一事项的主体范围与履行义务
-/
def check_7f6d626aee9b_24 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "建筑物的使用单位或者管理单位", "", "对建筑物的自动消防设施定期实施维护保养，每年至少进行一次全面检测，检测记录存档备查", .duty⟩
theorem rule_7f6d626aee9b_24 (e : Evidence) :
    review check_7f6d626aee9b_24 e = outcome check_7f6d626aee9b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f6d626aee9b_24.context = .yes ∧ e.party check_7f6d626aee9b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f6d626aee9b_24.action = .yes ∧ qualification check_7f6d626aee9b_24 e = .yes :=
  review_iff check_7f6d626aee9b_24 e
example : tests check_7f6d626aee9b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第十三条（节选）　突发事件应急预案应当根据法律、法规等有关规定，结合本地区、本单位实际，具体规定突发事件应对工作的组织指挥体系与职责，以及突发事件的预防与预警机制、应急处置程序、应急保障措施和事后恢复与重建等内容。
同一事项的主体范围与履行义务
-/
def check_1479882e7e1d_13 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "突发事件应急预案", "", "根据法律、法规等有关规定，结合本地区、本单位实际，具体规定突发事件应对工作的组织指挥体系与职责，以及突发事件的预防与预警机制、应急处置程序、应急保障措施和事后恢复与重建等内容", .duty⟩
theorem rule_1479882e7e1d_13 (e : Evidence) :
    review check_1479882e7e1d_13 e = outcome check_1479882e7e1d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1479882e7e1d_13.context = .yes ∧ e.party check_1479882e7e1d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1479882e7e1d_13.action = .yes ∧ qualification check_1479882e7e1d_13 e = .yes :=
  review_iff check_1479882e7e1d_13 e
example : tests check_1479882e7e1d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
