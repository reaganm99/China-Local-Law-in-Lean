import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十九条（节选）　区、县（市）人民政府应当依托城市社区，根据公共资源配置、人口数量、人口结构、治理能力等情况，按照住宅小区三百户左右为一个单元的标准划定网格，将公安、信访、应急、民政、城市管理行政执法、房产、卫生健康和公用服务企业等力量下沉到网格，进行管理和服务。
明示主体的整句履行义务
-/
def check_d4a0d6f40023_19 : Rule :=
  ⟨"区、县（市）人民政府", "区、县（市）人民政府", "", "依托城市社区，根据公共资源配置、人口数量、人口结构、治理能力等情况，按照住宅小区三百户左右为一个单元的标准划定网格，将公安、信访、应急、民政、城市管理行政执法、房产、卫生健康和公用服务企业等力量下沉到网格，进行管理和服务", .duty⟩
theorem rule_d4a0d6f40023_19 (e : Evidence) :
    review check_d4a0d6f40023_19 e = outcome check_d4a0d6f40023_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4a0d6f40023_19.context = .yes ∧ e.party check_d4a0d6f40023_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4a0d6f40023_19.action = .yes ∧ qualification check_d4a0d6f40023_19 e = .yes :=
  review_iff check_d4a0d6f40023_19 e
example : tests check_d4a0d6f40023_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十九条（节选）　市和区、县（市）卫生健康主管部门应当完善基层医疗卫生服务网络。
明示主体的整句履行义务
-/
def check_cc39fc899056_19 : Rule :=
  ⟨"市和区、县（市）卫生健康主管部门", "市和区、县（市）卫生健康主管部门", "", "完善基层医疗卫生服务网络", .duty⟩
theorem rule_cc39fc899056_19 (e : Evidence) :
    review check_cc39fc899056_19 e = outcome check_cc39fc899056_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc39fc899056_19.context = .yes ∧ e.party check_cc39fc899056_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc39fc899056_19.action = .yes ∧ qualification check_cc39fc899056_19 e = .yes :=
  review_iff check_cc39fc899056_19 e
example : tests check_cc39fc899056_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十二条（节选）　市和区、县（市）人民政府应当利用新一代信息技术，推动交通、能源、市政、物流、医疗、教育、文化、自然资源、农业农村、水利、生态环境、应急等领域的传统基础设施数字化改造和智能升级，提升传统基础设施数字化、智能化水平。
明示主体的整句履行义务
-/
def check_290cf068bc0e_12 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "利用新一代信息技术，推动交通、能源、市政、物流、医疗、教育、文化、自然资源、农业农村、水利、生态环境、应急等领域的传统基础设施数字化改造和智能升级，提升传统基础设施数字化、智能化水平", .duty⟩
theorem rule_290cf068bc0e_12 (e : Evidence) :
    review check_290cf068bc0e_12 e = outcome check_290cf068bc0e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_290cf068bc0e_12.context = .yes ∧ e.party check_290cf068bc0e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_290cf068bc0e_12.action = .yes ∧ qualification check_290cf068bc0e_12 e = .yes :=
  review_iff check_290cf068bc0e_12 e
example : tests check_290cf068bc0e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第二十三条（节选）　公安、交通运输主管部门应当根据市或者区、县（市）气象主管机构对城市道路、高速公路和城市轨道交通沿线的天气实况监测和预报预警信息，按照各自职责及时调整交通疏导和管制措施。
明示主体的整句履行义务
-/
def check_2fdd046dfc54_23 : Rule :=
  ⟨"公安、交通运输主管部门", "公安、交通运输主管部门", "", "根据市或者区、县（市）气象主管机构对城市道路、高速公路和城市轨道交通沿线的天气实况监测和预报预警信息，按照各自职责及时调整交通疏导和管制措施", .duty⟩
theorem rule_2fdd046dfc54_23 (e : Evidence) :
    review check_2fdd046dfc54_23 e = outcome check_2fdd046dfc54_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fdd046dfc54_23.context = .yes ∧ e.party check_2fdd046dfc54_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fdd046dfc54_23.action = .yes ∧ qualification check_2fdd046dfc54_23 e = .yes :=
  review_iff check_2fdd046dfc54_23 e
example : tests check_2fdd046dfc54_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十五条（节选）　市和区、县（市）人民政府以及有关部门应当根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，及时调整气象灾害应急响应级别或者作出解除气象灾害应急响应的决定。
明示主体的整句履行义务
-/
def check_2fdd046dfc54_35 : Rule :=
  ⟨"市和区、县（市）人民政府以及有关部门", "市和区、县（市）人民政府以及有关部门", "", "根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，及时调整气象灾害应急响应级别或者作出解除气象灾害应急响应的决定", .duty⟩
theorem rule_2fdd046dfc54_35 (e : Evidence) :
    review check_2fdd046dfc54_35 e = outcome check_2fdd046dfc54_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fdd046dfc54_35.context = .yes ∧ e.party check_2fdd046dfc54_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fdd046dfc54_35.action = .yes ∧ qualification check_2fdd046dfc54_35 e = .yes :=
  review_iff check_2fdd046dfc54_35 e
example : tests check_2fdd046dfc54_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三十五条（节选）　社会信用主体有权知晓其社会信用信息的归集、采集、加工、使用和共享等情况，以及其社会信用报告载明的信息来源和变动理由。
明示主体的整句行使权利
-/
def check_7964b1f8de6f_35 : Rule :=
  ⟨"社会信用主体", "社会信用主体", "", "知晓其社会信用信息的归集、采集、加工、使用和共享等情况，以及其社会信用报告载明的信息来源和变动理由", .right⟩
theorem rule_7964b1f8de6f_35 (e : Evidence) :
    review check_7964b1f8de6f_35 e = outcome check_7964b1f8de6f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7964b1f8de6f_35.context = .yes ∧ e.party check_7964b1f8de6f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7964b1f8de6f_35.action = .yes ∧ qualification check_7964b1f8de6f_35 e = .yes :=
  review_iff check_7964b1f8de6f_35 e
example : tests check_7964b1f8de6f_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
