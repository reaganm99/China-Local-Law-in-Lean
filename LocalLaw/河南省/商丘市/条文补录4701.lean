import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第十四条（节选）　市、区人民政府应当按照城区河道综合治理专项规划，依托现有水利工程设施，推进河道连通工程建设，实现城区水系互联互通，增强水系抵御旱涝灾害和调蓄水资源的能力。
层级履行核对
-/
def check_dc52aa856450_14 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照城区河道综合治理专项规划，依托现有水利工程设施，推进河道连通工程建设，实现城区水系互联互通，增强水系抵御旱涝灾害和调蓄水资源的能力"⟩
theorem rule_dc52aa856450_14 (e : Evidence) :
    review check_dc52aa856450_14 e = .differentLevel ↔
    (e check_dc52aa856450_14).area = .yes ∧ ∃ k, (e check_dc52aa856450_14).category = some k ∧
      k ∉ check_dc52aa856450_14.named := other_level_iff check_dc52aa856450_14 e
example : tests check_dc52aa856450_14 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门应当深化审批制度改革，坚持政务公开透明，创新政务服务方式，为市场主体提供规范、便利、高效的政务服务。
层级履行核对
-/
def check_fb1d9cc573bc_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "深化审批制度改革，坚持政务公开透明，创新政务服务方式，为市场主体提供规范、便利、高效的政务服务"⟩
theorem rule_fb1d9cc573bc_5 (e : Evidence) :
    review check_fb1d9cc573bc_5 e = .differentLevel ↔
    (e check_fb1d9cc573bc_5).area = .yes ∧ ∃ k, (e check_fb1d9cc573bc_5).category = some k ∧
      k ∉ check_fb1d9cc573bc_5.named := other_level_iff check_fb1d9cc573bc_5 e
example : tests check_fb1d9cc573bc_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当促进和保障各类市场主体依法依规平等使用资金、技术、人力资源、土地使用权及其他自然资源等各类生产要素和公共服务资源。
层级履行核对
-/
def check_fb1d9cc573bc_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "促进和保障各类市场主体依法依规平等使用资金、技术、人力资源、土地使用权及其他自然资源等各类生产要素和公共服务资源"⟩
theorem rule_fb1d9cc573bc_15 (e : Evidence) :
    review check_fb1d9cc573bc_15 e = .differentLevel ↔
    (e check_fb1d9cc573bc_15).area = .yes ∧ ∃ k, (e check_fb1d9cc573bc_15).category = some k ∧
      k ∉ check_fb1d9cc573bc_15.named := other_level_iff check_fb1d9cc573bc_15 e
example : tests check_fb1d9cc573bc_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当对接国家统一的在线监督系统平台，推动监管信息共享，实现监管事项全覆盖。
层级履行核对
-/
def check_fb1d9cc573bc_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对接国家统一的在线监督系统平台，推动监管信息共享，实现监管事项全覆盖"⟩
theorem rule_fb1d9cc573bc_29 (e : Evidence) :
    review check_fb1d9cc573bc_29 e = .differentLevel ↔
    (e check_fb1d9cc573bc_29).area = .yes ∧ ∃ k, (e check_fb1d9cc573bc_29).category = some k ∧
      k ∉ check_fb1d9cc573bc_29.named := other_level_iff check_fb1d9cc573bc_29 e
example : tests check_fb1d9cc573bc_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当依托信用信息共享平台，创新和完善信用监管机制，加强信用信息征集、披露、使用和管理，强化对市场监管、交通运输、生态环境等重点行业信用监管的支撑保障。
层级履行核对
-/
def check_fb1d9cc573bc_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依托信用信息共享平台，创新和完善信用监管机制，加强信用信息征集、披露、使用和管理，强化对市场监管、交通运输、生态环境等重点行业信用监管的支撑保障"⟩
theorem rule_fb1d9cc573bc_31 (e : Evidence) :
    review check_fb1d9cc573bc_31 e = .differentLevel ↔
    (e check_fb1d9cc573bc_31).area = .yes ∧ ∃ k, (e check_fb1d9cc573bc_31).category = some k ∧
      k ∉ check_fb1d9cc573bc_31.named := other_level_iff check_fb1d9cc573bc_31 e
example : tests check_fb1d9cc573bc_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十八条（节选）　市、县（市）、区人民政府及其有关部门应当根据气象灾害防御规划，结合气象灾害的特点和可能造成的危害，组织制定本行政区域和本部门气象灾害应急预案，依法备案，向社会公布，并按照应急预案开展气象灾害应急演练，提高应急救援能力。
层级履行核对
-/
def check_ee5e55183f5b_18 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "根据气象灾害防御规划，结合气象灾害的特点和可能造成的危害，组织制定本行政区域和本部门气象灾害应急预案，依法备案，向社会公布，并按照应急预案开展气象灾害应急演练，提高应急救援能力"⟩
theorem rule_ee5e55183f5b_18 (e : Evidence) :
    review check_ee5e55183f5b_18 e = .differentLevel ↔
    (e check_ee5e55183f5b_18).area = .yes ∧ ∃ k, (e check_ee5e55183f5b_18).category = some k ∧
      k ∉ check_ee5e55183f5b_18.named := other_level_iff check_ee5e55183f5b_18 e
example : tests check_ee5e55183f5b_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第二十二条（节选）　市、县（市）、区人民政府应当根据气象主管机构提供的灾害性天气发生、发展趋势等情况，及时调整气象灾害应急响应级别或者作出解除气象灾害应急措施的决定，向社会公布，并报告上一级人民政府。
层级履行核对
-/
def check_ee5e55183f5b_22 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据气象主管机构提供的灾害性天气发生、发展趋势等情况，及时调整气象灾害应急响应级别或者作出解除气象灾害应急措施的决定，向社会公布，并报告上一级人民政府"⟩
theorem rule_ee5e55183f5b_22 (e : Evidence) :
    review check_ee5e55183f5b_22 e = .differentLevel ↔
    (e check_ee5e55183f5b_22).area = .yes ∧ ∃ k, (e check_ee5e55183f5b_22).category = some k ∧
      k ∉ check_ee5e55183f5b_22.named := other_level_iff check_ee5e55183f5b_22 e
example : tests check_ee5e55183f5b_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当将淮海战役红色资源传承弘扬融入文化旅游活动，利用广场、车站以及行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地。
层级履行核对
-/
def check_797cf8e6ff6f_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "将淮海战役红色资源传承弘扬融入文化旅游活动，利用广场、车站以及行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地"⟩
theorem rule_797cf8e6ff6f_26 (e : Evidence) :
    review check_797cf8e6ff6f_26 e = .differentLevel ↔
    (e check_797cf8e6ff6f_26).area = .yes ∧ ∃ k, (e check_797cf8e6ff6f_26).category = some k ∧
      k ∉ check_797cf8e6ff6f_26.named := other_level_iff check_797cf8e6ff6f_26 e
example : tests check_797cf8e6ff6f_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
