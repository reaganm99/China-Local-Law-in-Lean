import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第十三条（节选）　古茶树的所有权人和实际经营权人的合法权益受法律保护，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_c1244ccf90f3_13 : Rule :=
  ⟨"古茶树的所有权人和实际经营权人的合法权益受法律保护", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_c1244ccf90f3_13 (e : Evidence) :
    review check_c1244ccf90f3_13 e = outcome check_c1244ccf90f3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1244ccf90f3_13.context = .yes ∧ e.party check_c1244ccf90f3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1244ccf90f3_13.action = .yes ∧ qualification check_c1244ccf90f3_13 e = .yes :=
  review_iff check_c1244ccf90f3_13 e
example : tests check_c1244ccf90f3_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四十五条（节选）　经营者应当做好经营摊点的清扫保洁。
适用语境与履行义务
-/
def check_33d3ab6c70fc_45 : Rule :=
  ⟨"经营者", "经营者", "", "做好经营摊点的清扫保洁", .duty⟩
theorem rule_33d3ab6c70fc_45 (e : Evidence) :
    review check_33d3ab6c70fc_45 e = outcome check_33d3ab6c70fc_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_33d3ab6c70fc_45.context = .yes ∧ e.party check_33d3ab6c70fc_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33d3ab6c70fc_45.action = .yes ∧ qualification check_33d3ab6c70fc_45 e = .yes :=
  review_iff check_33d3ab6c70fc_45 e
example : tests check_33d3ab6c70fc_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第四十四条（节选）　市、县（区）文化和旅游主管部门应当依托全国文化和旅游监管服务平台，通过旅游团队电子合同监管及其他措施，加强对旅游市场的监督、管理和服务。
适用语境与履行义务
-/
def check_2b4f352f131a_44 : Rule :=
  ⟨"市、县（区）文化和旅游主管部门", "市、县（区）文化和旅游主管部门", "", "依托全国文化和旅游监管服务平台，通过旅游团队电子合同监管及其他措施，加强对旅游市场的监督、管理和服务", .duty⟩
theorem rule_2b4f352f131a_44 (e : Evidence) :
    review check_2b4f352f131a_44 e = outcome check_2b4f352f131a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4f352f131a_44.context = .yes ∧ e.party check_2b4f352f131a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4f352f131a_44.action = .yes ∧ qualification check_2b4f352f131a_44 e = .yes :=
  review_iff check_2b4f352f131a_44 e
example : tests check_2b4f352f131a_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第十九条（节选）　市人民政府教育主管部门应当积极开展潮州菜文化进校园、宣传推广潮州菜文化的活动，将潮州菜文化列入中小学校教学计划，增强学生对潮州菜文化的了解。
适用语境与履行义务
-/
def check_1958b54b07d0_19 : Rule :=
  ⟨"市人民政府教育主管部门", "市人民政府教育主管部门", "", "积极开展潮州菜文化进校园、宣传推广潮州菜文化的活动，将潮州菜文化列入中小学校教学计划，增强学生对潮州菜文化的了解", .duty⟩
theorem rule_1958b54b07d0_19 (e : Evidence) :
    review check_1958b54b07d0_19 e = outcome check_1958b54b07d0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1958b54b07d0_19.context = .yes ∧ e.party check_1958b54b07d0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1958b54b07d0_19.action = .yes ∧ qualification check_1958b54b07d0_19 e = .yes :=
  review_iff check_1958b54b07d0_19 e
example : tests check_1958b54b07d0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第五十二条（节选）　排污单位违反法律法规规定排放污染物，造成或者可能造成严重水污染的，饶平县生态环境主管部门和负有环境保护监督管理职责的相关部门，可以依法查封、扣押造成污染物排放的设施、设备。
适用语境与选择办理
-/
def check_e2c06bf84c40_52 : Rule :=
  ⟨"排污单位违反法律法规规定排放污染物，造成或者可能造成严重水污染的，饶平县生态环境主管部门和负有环境保护监督管理职责的相关部门", "排污单位违反法律法规规定排放污染物，造成或者可能造成严重水污染的，饶平县生态环境主管部门和负有环境保护监督管理职责的相关部门", "", "依法查封、扣押造成污染物排放的设施、设备", .choice⟩
theorem rule_e2c06bf84c40_52 (e : Evidence) :
    review check_e2c06bf84c40_52 e = outcome check_e2c06bf84c40_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2c06bf84c40_52.context = .yes ∧ e.party check_e2c06bf84c40_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2c06bf84c40_52.action = .yes ∧ qualification check_e2c06bf84c40_52 e = .yes :=
  review_iff check_e2c06bf84c40_52 e
example : tests check_e2c06bf84c40_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
