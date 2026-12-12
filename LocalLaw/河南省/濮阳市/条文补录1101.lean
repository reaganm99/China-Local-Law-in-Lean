import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第四条（节选）　市人民政府应当建立健全卫河保护工作联席会议制度，统筹解决卫河保护工作中的重大事项。
并列两项任务
-/
def check_ade3587b5d82_4 : Rule := ⟨"市人民政府", "建立健全卫河保护工作联席会议制度", "统筹解决卫河保护工作中的重大事项", []⟩
theorem rule_ade3587b5d82_4 (x : Record) :
    review check_ade3587b5d82_4 x = .missing ↔ gap check_ade3587b5d82_4 x :=
  missing_iff check_ade3587b5d82_4 x
example : tests check_ade3587b5d82_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第三十八条（节选）　市、卫河流域县人民政府应当统筹卫河流域文化、旅游、体育、生态、水景观等资源，培育卫河流域文化标志性的旅游目的地和文化旅游精品线路，推动文化旅游高质量发展。
并列三项任务
-/
def check_ade3587b5d82_38 : Rule := ⟨"市、卫河流域县人民政府", "统筹卫河流域文化、旅游、体育、生态、水景观等资源", "培育卫河流域文化标志性的旅游目的地和文化旅游精品线路", ["推动文化旅游高质量发展"]⟩
theorem rule_ade3587b5d82_38 (x : Record) :
    review check_ade3587b5d82_38 x = .missing ↔ gap check_ade3587b5d82_38 x :=
  missing_iff check_ade3587b5d82_38 x
example : tests check_ade3587b5d82_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十七条（节选）　市、县、区基层网格化服务管理机构应当规范网格服务管理事项办理流程，建立完善网格化服务管理事项的信息收集、问题发现、任务分办、协同处置、结果反馈等全流程闭环工作机制。
并列两项任务
-/
def check_049aef27d1f1_17 : Rule := ⟨"市、县、区基层网格化服务管理机构", "规范网格服务管理事项办理流程", "建立完善网格化服务管理事项的信息收集、问题发现、任务分办、协同处置、结果反馈等全流程闭环工作机制", []⟩
theorem rule_049aef27d1f1_17 (x : Record) :
    review check_049aef27d1f1_17 x = .missing ↔ gap check_049aef27d1f1_17 x :=
  missing_iff check_049aef27d1f1_17 x
example : tests check_049aef27d1f1_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第五条（节选）　相关行业协会应当加强业内自律管理，协助监督管理部门做好散煤污染防治工作。
并列两项任务
-/
def check_e4025a4eb01d_5 : Rule := ⟨"相关行业协会", "加强业内自律管理", "协助监督管理部门做好散煤污染防治工作", []⟩
theorem rule_e4025a4eb01d_5 (x : Record) :
    review check_e4025a4eb01d_5 x = .missing ↔ gap check_e4025a4eb01d_5 x :=
  missing_iff check_e4025a4eb01d_5 x
example : tests check_e4025a4eb01d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第二十三条（节选）　市、县（区）精神文明建设指导委员会及其办事机构应当建立文明行为评估指数体系，定期组织开展文明指数测评。
并列两项任务
-/
def check_1c24497c05ff_23 : Rule := ⟨"市、县（区）精神文明建设指导委员会及其办事机构", "建立文明行为评估指数体系", "定期组织开展文明指数测评", []⟩
theorem rule_1c24497c05ff_23 (x : Record) :
    review check_1c24497c05ff_23 x = .missing ↔ gap check_1c24497c05ff_23 x :=
  missing_iff check_1c24497c05ff_23 x
example : tests check_1c24497c05ff_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
