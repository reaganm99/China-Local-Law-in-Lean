import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第四条（节选）　岩溶泉域水资源保护应当遵循统筹规划、分级管理、全面保护、合理开发、节水优先、系统治理、可持续利用的原则。
适用语境与履行义务
-/
def check_d0f08edf5771_4 : Rule :=
  ⟨"岩溶泉域水资源保护", "岩溶泉域水资源保护", "", "遵循统筹规划、分级管理、全面保护、合理开发、节水优先、系统治理、可持续利用的原则", .duty⟩
theorem rule_d0f08edf5771_4 (e : Evidence) :
    review check_d0f08edf5771_4 e = outcome check_d0f08edf5771_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0f08edf5771_4.context = .yes ∧ e.party check_d0f08edf5771_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0f08edf5771_4.action = .yes ∧ qualification check_d0f08edf5771_4 e = .yes :=
  review_iff check_d0f08edf5771_4 e
example : tests check_d0f08edf5771_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第六条（节选）　市、县（市、区）人民政府发展和改革、生态环境、规划和自然资源、工业和信息化、能源、住房和城乡建设、交通运输、农业农村、行政审批、城市管理、文化和旅游等主管部门应当按照各自职责做好岩溶泉域水资源保护相关工作。
适用语境与履行义务
-/
def check_d0f08edf5771_6 : Rule :=
  ⟨"市、县（市、区）人民政府发展和改革、生态环境、规划和自然资源、工业和信息化、能源、住房和城乡建设、交通运输、农业农村、行政审批、城市管理、文化和旅游等主管部门", "市、县（市、区）人民政府发展和改革、生态环境、规划和自然资源、工业和信息化、能源、住房和城乡建设、交通运输、农业农村、行政审批、城市管理、文化和旅游等主管部门", "", "按照各自职责做好岩溶泉域水资源保护相关工作", .duty⟩
theorem rule_d0f08edf5771_6 (e : Evidence) :
    review check_d0f08edf5771_6 e = outcome check_d0f08edf5771_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0f08edf5771_6.context = .yes ∧ e.party check_d0f08edf5771_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0f08edf5771_6.action = .yes ∧ qualification check_d0f08edf5771_6 e = .yes :=
  review_iff check_d0f08edf5771_6 e
example : tests check_d0f08edf5771_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第二十条（节选）　市、县（市、区）人民政府水行政主管部门应当会同自然资源、生态环境、住房和城乡建设等有关部门，完善岩溶泉域水资源监测体系，做好岩溶泉域水资源监测工作。
适用语境与履行义务
-/
def check_d0f08edf5771_20 : Rule :=
  ⟨"市、县（市、区）人民政府水行政主管部门", "市、县（市、区）人民政府水行政主管部门", "", "会同自然资源、生态环境、住房和城乡建设等有关部门，完善岩溶泉域水资源监测体系，做好岩溶泉域水资源监测工作", .duty⟩
theorem rule_d0f08edf5771_20 (e : Evidence) :
    review check_d0f08edf5771_20 e = outcome check_d0f08edf5771_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0f08edf5771_20.context = .yes ∧ e.party check_d0f08edf5771_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0f08edf5771_20.action = .yes ∧ qualification check_d0f08edf5771_20 e = .yes :=
  review_iff check_d0f08edf5771_20 e
example : tests check_d0f08edf5771_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第九条（节选）　老旧城区海绵城市建设应当统一规划、分步实施、有序推进，加强区域整体治理，提高雨水自然积存和蓄滞能力，减少河流污染。
适用语境与履行义务
-/
def check_8fd637efd0d6_9 : Rule :=
  ⟨"老旧城区海绵城市建设", "老旧城区海绵城市建设", "", "统一规划、分步实施、有序推进，加强区域整体治理，提高雨水自然积存和蓄滞能力，减少河流污染", .duty⟩
theorem rule_8fd637efd0d6_9 (e : Evidence) :
    review check_8fd637efd0d6_9 e = outcome check_8fd637efd0d6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fd637efd0d6_9.context = .yes ∧ e.party check_8fd637efd0d6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fd637efd0d6_9.action = .yes ∧ qualification check_8fd637efd0d6_9 e = .yes :=
  review_iff check_8fd637efd0d6_9 e
example : tests check_8fd637efd0d6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第十一条（节选）　海绵城市规划、建设、运营、维护应当符合国家、省、市相关技术标准要求。
适用语境与履行义务
-/
def check_8fd637efd0d6_11 : Rule :=
  ⟨"海绵城市规划、建设、运营、维护", "海绵城市规划、建设、运营、维护", "", "符合国家、省、市相关技术标准要求", .duty⟩
theorem rule_8fd637efd0d6_11 (e : Evidence) :
    review check_8fd637efd0d6_11 e = outcome check_8fd637efd0d6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fd637efd0d6_11.context = .yes ∧ e.party check_8fd637efd0d6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fd637efd0d6_11.action = .yes ∧ qualification check_8fd637efd0d6_11 e = .yes :=
  review_iff check_8fd637efd0d6_11 e
example : tests check_8fd637efd0d6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第十三条（节选）　建设项目的项目建议书、环评报告、可行性研究报告、初步设计、设计招标文件应当按照海绵城市规划条件明确海绵城市建设内容和指标要求。
适用语境与履行义务
-/
def check_8fd637efd0d6_13 : Rule :=
  ⟨"建设项目的项目建议书、环评报告、可行性研究报告、初步设计、设计招标文件", "建设项目的项目建议书、环评报告、可行性研究报告、初步设计、设计招标文件", "", "按照海绵城市规划条件明确海绵城市建设内容和指标要求", .duty⟩
theorem rule_8fd637efd0d6_13 (e : Evidence) :
    review check_8fd637efd0d6_13 e = outcome check_8fd637efd0d6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fd637efd0d6_13.context = .yes ∧ e.party check_8fd637efd0d6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fd637efd0d6_13.action = .yes ∧ qualification check_8fd637efd0d6_13 e = .yes :=
  review_iff check_8fd637efd0d6_13 e
example : tests check_8fd637efd0d6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
