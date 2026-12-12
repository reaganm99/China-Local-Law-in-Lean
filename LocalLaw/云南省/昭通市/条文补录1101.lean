import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第九条（节选）　市、县（市、区）人民政府应当制定和完善扶持政策，鼓励社会力量参与养老服务工作，采取合资合作、公建民营等方式，推进养老服务发展。
并列四项任务
-/
def check_0acd04453aeb_9 : Rule := ⟨"市、县（市、区）人民政府", "制定和完善扶持政策", "鼓励社会力量参与养老服务工作", ["采取合资合作、公建民营等方式", "推进养老服务发展"]⟩
theorem rule_0acd04453aeb_9 (x : Record) :
    review check_0acd04453aeb_9 x = .missing ↔ gap check_0acd04453aeb_9 x :=
  missing_iff check_0acd04453aeb_9 x
example : tests check_0acd04453aeb_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当整合医疗、养老、文化、旅游等资源，建立健全医养康养结合机制，促进医疗卫生和养老服务融合发展。
并列三项任务
-/
def check_0acd04453aeb_32 : Rule := ⟨"市、县（市、区）人民政府", "整合医疗、养老、文化、旅游等资源", "建立健全医养康养结合机制", ["促进医疗卫生和养老服务融合发展"]⟩
theorem rule_0acd04453aeb_32 (x : Record) :
    review check_0acd04453aeb_32 x = .missing ↔ gap check_0acd04453aeb_32 x :=
  missing_iff check_0acd04453aeb_32 x
example : tests check_0acd04453aeb_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建立健全养老服务人才培养、评价、激励体系，建立养老护理员入职补贴制度。
并列两项任务
-/
def check_0acd04453aeb_41 : Rule := ⟨"市、县（市、区）人民政府", "建立健全养老服务人才培养、评价、激励体系", "建立养老护理员入职补贴制度", []⟩
theorem rule_0acd04453aeb_41 (x : Record) :
    review check_0acd04453aeb_41 x = .missing ↔ gap check_0acd04453aeb_41 x :=
  missing_iff check_0acd04453aeb_41 x
example : tests check_0acd04453aeb_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十七条（节选）　发展改革、民政、自然资源和规划、住房城乡建设、商务、卫生健康、应急、市场监管、医保等部门应当依法履行监督管理职责，加强信息共享和执法协作。
并列两项任务
-/
def check_0acd04453aeb_47 : Rule := ⟨"发展改革、民政、自然资源和规划、住房城乡建设、商务、卫生健康、应急、市场监管、医保等部门", "依法履行监督管理职责", "加强信息共享和执法协作", []⟩
theorem rule_0acd04453aeb_47 (x : Record) :
    review check_0acd04453aeb_47 x = .missing ↔ gap check_0acd04453aeb_47 x :=
  missing_iff check_0acd04453aeb_47 x
example : tests check_0acd04453aeb_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第八条（节选）　城市管理综合执法部门应当建立完善投诉、举报、奖励、处置、反馈、回访制度，并公布处理情况；
并列两项任务
-/
def check_92702e30a3cb_8 : Rule := ⟨"城市管理综合执法部门", "建立完善投诉、举报、奖励、处置、反馈、回访制度", "并公布处理情况", []⟩
theorem rule_92702e30a3cb_8 (x : Record) :
    review check_92702e30a3cb_8 x = .missing ↔ gap check_92702e30a3cb_8 x :=
  missing_iff check_92702e30a3cb_8 x
example : tests check_92702e30a3cb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第十二条（节选）　县（市、区）住房和城乡建设部门应当加强城市河道管理和保护范围内的排污管网建设和改造，建设污水集中处理设施。
并列两项任务
-/
def check_92702e30a3cb_12 : Rule := ⟨"县（市、区）住房和城乡建设部门", "加强城市河道管理和保护范围内的排污管网建设和改造", "建设污水集中处理设施", []⟩
theorem rule_92702e30a3cb_12 (x : Record) :
    review check_92702e30a3cb_12 x = .missing ↔ gap check_92702e30a3cb_12 x :=
  missing_iff check_92702e30a3cb_12 x
example : tests check_92702e30a3cb_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第三十一条（节选）　市、县两级人民政府应当建立并整合公共设施信息和公共基础服务平台，完善市民投诉、举报处置后及时反馈与回访机制。
并列两项任务
-/
def check_7e1e9b627027_31 : Rule := ⟨"市、县两级人民政府", "建立并整合公共设施信息和公共基础服务平台", "完善市民投诉、举报处置后及时反馈与回访机制", []⟩
theorem rule_7e1e9b627027_31 (x : Record) :
    review check_7e1e9b627027_31 x = .missing ↔ gap check_7e1e9b627027_31 x :=
  missing_iff check_7e1e9b627027_31 x
example : tests check_7e1e9b627027_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当组织制定市民文明公约，指导、支持行业协会、窗口单位、村（居）民委员会、住宅小区等依法制定行业章程、服务规范、村规民约、居民公约、业主公约等自治规范。
并列两项任务
-/
def check_dadf61f4a22f_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "组织制定市民文明公约", "指导、支持行业协会、窗口单位、村（居）民委员会、住宅小区等依法制定行业章程、服务规范、村规民约、居民公约、业主公约等自治规范", []⟩
theorem rule_dadf61f4a22f_25 (x : Record) :
    review check_dadf61f4a22f_25 x = .missing ↔ gap check_dadf61f4a22f_25 x :=
  missing_iff check_dadf61f4a22f_25 x
example : tests check_dadf61f4a22f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第二十八条（节选）　市、县（市、区）人民政府及其有关部门应当制定重点治理方案和清单，建立健全执法联动、奖惩工作机制。
并列两项任务
-/
def check_dadf61f4a22f_28 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "制定重点治理方案和清单", "建立健全执法联动、奖惩工作机制", []⟩
theorem rule_dadf61f4a22f_28 (x : Record) :
    review check_dadf61f4a22f_28 x = .missing ↔ gap check_dadf61f4a22f_28 x :=
  missing_iff check_dadf61f4a22f_28 x
example : tests check_dadf61f4a22f_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
