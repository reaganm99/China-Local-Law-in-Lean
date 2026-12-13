import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第四条（节选）　再生资源的回收管理坚持政府统筹、市场运作、社会参与的原则，实现社会效益、环境效益和经济效益相统一。
分句明示机构与承办事项
-/
def check_95439ec4bd5f_4 : Rule :=
  ⟨"再生资源的回收管理坚持政府", "统筹、市场运作、社会参与的原则，实现社会效益、环境效益和经济效益相统一", .responsible⟩
theorem rule_95439ec4bd5f_4 (e : Evidence) :
    review check_95439ec4bd5f_4 e = finding check_95439ec4bd5f_4.role true ↔ e.sameCase = true ∧
    e.identity check_95439ec4bd5f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95439ec4bd5f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95439ec4bd5f_4.office check_95439ec4bd5f_4.remit = .yes :=
  seen_iff check_95439ec4bd5f_4 e
example : tests check_95439ec4bd5f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第六条（节选）　市住房城乡建设行政管理部门负责城市轨道交通建设的监督管理工作；
分句明示机构与承办事项
-/
def check_9fe057337e06_6 : Rule :=
  ⟨"市住房城乡建设行政管理部门", "负责城市轨道交通建设的监督管理工作", .responsible⟩
theorem rule_9fe057337e06_6 (e : Evidence) :
    review check_9fe057337e06_6 e = finding check_9fe057337e06_6.role true ↔ e.sameCase = true ∧
    e.identity check_9fe057337e06_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fe057337e06_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fe057337e06_6.office check_9fe057337e06_6.remit = .yes :=
  seen_iff check_9fe057337e06_6 e
example : tests check_9fe057337e06_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第四十五条（节选）　城市轨道交通建设经营单位依法承担城市轨道交通安全生产主体责任，设立安全生产管理机构，配备专职安全生产管理人员，保证安全生产资金投入，完善安全风险分级管控和隐患排查治理双重预防制度，确保城市轨道交通的安全。
分句明示机构与承办事项
-/
def check_9fe057337e06_45 : Rule :=
  ⟨"城市轨道交通建设经营单位", "依法承担城市轨道交通安全生产主体责任，设立安全生产管理机构，配备专职安全生产管理人员，保证安全生产资金投入，完善安全风险分级管控和隐患排查治理双重预防制度，确保城市轨道交通的安全", .responsible⟩
theorem rule_9fe057337e06_45 (e : Evidence) :
    review check_9fe057337e06_45 e = finding check_9fe057337e06_45.role true ↔ e.sameCase = true ∧
    e.identity check_9fe057337e06_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fe057337e06_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fe057337e06_45.office check_9fe057337e06_45.remit = .yes :=
  seen_iff check_9fe057337e06_45 e
example : tests check_9fe057337e06_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第八条（节选）　巡游车运价实行政府定价或者政府指导价，网约车运价实行市场调节价。
分句明示机构与承办事项
-/
def check_b8e5cba23f30_8 : Rule :=
  ⟨"巡游车运价实行政府定价或者政府", "指导价，网约车运价实行市场调节价", .responsible⟩
theorem rule_b8e5cba23f30_8 (e : Evidence) :
    review check_b8e5cba23f30_8 e = finding check_b8e5cba23f30_8.role true ↔ e.sameCase = true ∧
    e.identity check_b8e5cba23f30_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b8e5cba23f30_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b8e5cba23f30_8.office check_b8e5cba23f30_8.remit = .yes :=
  seen_iff check_b8e5cba23f30_8 e
example : tests check_b8e5cba23f30_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第七条（节选）　伊斯兰教协会、清真食品行业协会配合有关行政管理部门做好清真食品监督管理工作。
分句明示机构与承办事项
-/
def check_9134a8b2eaa8_7 : Rule :=
  ⟨"伊斯兰教协会、清真食品行业协会", "配合有关行政管理部门做好清真食品监督管理工作", .responsible⟩
theorem rule_9134a8b2eaa8_7 (e : Evidence) :
    review check_9134a8b2eaa8_7 e = finding check_9134a8b2eaa8_7.role true ↔ e.sameCase = true ∧
    e.identity check_9134a8b2eaa8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9134a8b2eaa8_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9134a8b2eaa8_7.office check_9134a8b2eaa8_7.remit = .yes :=
  seen_iff check_9134a8b2eaa8_7 e
example : tests check_9134a8b2eaa8_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第八条（节选）　发展改革、公安、民政、司法行政、财政、自然资源规划、生态环境、交通运输、卫生健康、应急、审计、市场监管、人防、城市管理、消防等相关部门按照各自职责，依法做好物业管理的相关工作。
分句明示机构与承办事项
-/
def check_d9b6de488bcc_8 : Rule :=
  ⟨"发展改革、公安、民政、司法行政、财政、自然资源规划、生态环境、交通运输、卫生健康、应急、审计、市场监管、人防、城市管理、消防等相关部门", "按照各自职责，依法做好物业管理的相关工作", .responsible⟩
theorem rule_d9b6de488bcc_8 (e : Evidence) :
    review check_d9b6de488bcc_8 e = finding check_d9b6de488bcc_8.role true ↔ e.sameCase = true ∧
    e.identity check_d9b6de488bcc_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d9b6de488bcc_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d9b6de488bcc_8.office check_d9b6de488bcc_8.remit = .yes :=
  seen_iff check_d9b6de488bcc_8 e
example : tests check_d9b6de488bcc_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
