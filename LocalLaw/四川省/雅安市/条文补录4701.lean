import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文节选
第五条（节选）　市、县（区）人民政府应当支持机关、团体、企业、事业等单位，向社会开放电动车充电设施，缓解老旧小区电动车充电设施不足，降低消防安全风险。
层级履行核对
-/
def check_8a7b007d5b76_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "支持机关、团体、企业、事业等单位，向社会开放电动车充电设施，缓解老旧小区电动车充电设施不足，降低消防安全风险"⟩
theorem rule_8a7b007d5b76_5 (e : Evidence) :
    review check_8a7b007d5b76_5 e = .differentLevel ↔
    (e check_8a7b007d5b76_5).area = .yes ∧ ∃ k, (e check_8a7b007d5b76_5).category = some k ∧
      k ∉ check_8a7b007d5b76_5.named := other_level_iff check_8a7b007d5b76_5 e
example : tests check_8a7b007d5b76_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第十二条（节选）　市、县（区）人民政府文化主管部门应当对符合条件的蒙顶山茶文化资源，按照程序组织评审、推荐各级非物质文化遗产代表性项目和代表性传承人。
层级履行核对
-/
def check_38cd5cd7c107_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "文化主管部门"), false, .duty, "对符合条件的蒙顶山茶文化资源，按照程序组织评审、推荐各级非物质文化遗产代表性项目和代表性传承人"⟩
theorem rule_38cd5cd7c107_12 (e : Evidence) :
    review check_38cd5cd7c107_12 e = .differentLevel ↔
    (e check_38cd5cd7c107_12).area = .yes ∧ ∃ k, (e check_38cd5cd7c107_12).category = some k ∧
      k ∉ check_38cd5cd7c107_12.named := other_level_iff check_38cd5cd7c107_12 e
example : tests check_38cd5cd7c107_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第十五条（节选）　县（区）人民政府应当对具有一定历史、文化、观赏和科研价值或者纪念意义的茶树组织登记建档，划定保护范围，设置保护标志，确定茶树养护责任人和养护责任，制定保护措施。
层级履行核对
-/
def check_38cd5cd7c107_15 : Rule :=
  ⟨"县（区）人民政府", [.county, .district], none, false, .duty, "对具有一定历史、文化、观赏和科研价值或者纪念意义的茶树组织登记建档，划定保护范围，设置保护标志，确定茶树养护责任人和养护责任，制定保护措施"⟩
theorem rule_38cd5cd7c107_15 (e : Evidence) :
    review check_38cd5cd7c107_15 e = .differentLevel ↔
    (e check_38cd5cd7c107_15).area = .yes ∧ ∃ k, (e check_38cd5cd7c107_15).category = some k ∧
      k ∉ check_38cd5cd7c107_15.named := other_level_iff check_38cd5cd7c107_15 e
example : tests check_38cd5cd7c107_15 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二十二条（节选）　市、县（区）人民政府应当转变经济发展方式，推进循环经济和清洁生产，科学合理规划工业布局，推动新建工业项目进入工业园区，实施转型升级，从源头上加强对工业废水的控制。
层级履行核对
-/
def check_8eb83104e554_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "转变经济发展方式，推进循环经济和清洁生产，科学合理规划工业布局，推动新建工业项目进入工业园区，实施转型升级，从源头上加强对工业废水的控制"⟩
theorem rule_8eb83104e554_22 (e : Evidence) :
    review check_8eb83104e554_22 e = .differentLevel ↔
    (e check_8eb83104e554_22).area = .yes ∧ ∃ k, (e check_8eb83104e554_22).category = some k ∧
      k ∉ check_8eb83104e554_22.named := other_level_iff check_8eb83104e554_22 e
example : tests check_8eb83104e554_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第三十六条（节选）　市、县（区）人民政府生态环境主管部门负责畜禽养殖污染防治的统一监督管理，其他相关部门按照各自职责做好畜禽养殖污染防治工作。
层级职责核对
-/
def check_8eb83104e554_36 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "生态环境主管部门"), false, .assignment, "畜禽养殖污染防治的统一监督管理，其他相关部门按照各自职责做好畜禽养殖污染防治工作"⟩
theorem rule_8eb83104e554_36 (e : Evidence) :
    review check_8eb83104e554_36 e = .differentLevel ↔
    (e check_8eb83104e554_36).area = .yes ∧ ∃ k, (e check_8eb83104e554_36).category = some k ∧
      k ∉ check_8eb83104e554_36.named := other_level_iff check_8eb83104e554_36 e
example : tests check_8eb83104e554_36 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第五十四条（节选）　市、县（区）人民政府生态环境和水行政主管部门应当依据各自职责，在政府网站、报刊、广播、电视等媒体向社会公开青衣江干流、一级支流水质和水量状况、出境断面水质、重大水污染事故的调查处理情况等重大信息。
层级履行核对
-/
def check_8eb83104e554_54 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "生态环境和水行政主管部门"), false, .duty, "依据各自职责，在政府网站、报刊、广播、电视等媒体向社会公开青衣江干流、一级支流水质和水量状况、出境断面水质、重大水污染事故的调查处理情况等重大信息"⟩
theorem rule_8eb83104e554_54 (e : Evidence) :
    review check_8eb83104e554_54 e = .differentLevel ↔
    (e check_8eb83104e554_54).area = .yes ∧ ∃ k, (e check_8eb83104e554_54).category = some k ∧
      k ∉ check_8eb83104e554_54.named := other_level_iff check_8eb83104e554_54 e
example : tests check_8eb83104e554_54 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
