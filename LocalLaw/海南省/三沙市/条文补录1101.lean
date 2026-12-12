import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第七条（节选）　市人民政府生态环境、海洋等主管部门应当建立海洋环境、海洋生物资源等信息数据库，推进信息资源共享。
并列两项任务
-/
def check_461eca087b79_7 : Rule := ⟨"市人民政府生态环境、海洋等主管部门", "建立海洋环境、海洋生物资源等信息数据库", "推进信息资源共享", []⟩
theorem rule_461eca087b79_7 (x : Record) :
    review check_461eca087b79_7 x = .missing ↔ gap check_461eca087b79_7 x :=
  missing_iff check_461eca087b79_7 x
example : tests check_461eca087b79_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十二条（节选）　市、区人民政府应当加强海洋垃圾污染防治，建立海洋垃圾监测、清理制度，明确社区责任，健全完善岛长制，建立海洋垃圾监测、拦截、收集、打捞、运输、处理体系。
并列五项任务
-/
def check_461eca087b79_22 : Rule := ⟨"市、区人民政府", "加强海洋垃圾污染防治", "建立海洋垃圾监测、清理制度", ["明确社区责任", "健全完善岛长制", "建立海洋垃圾监测、拦截、收集、打捞、运输、处理体系"]⟩
theorem rule_461eca087b79_22 (x : Record) :
    review check_461eca087b79_22 x = .missing ↔ gap check_461eca087b79_22 x :=
  missing_iff check_461eca087b79_22 x
example : tests check_461eca087b79_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十七条（节选）　市、区人民政府应当采取措施，保护珊瑚礁、海草床、上升流区、冷泉、蓝洞等重要海洋生态系统并开展监测，保护重要物种栖息地。
并列三项任务
-/
def check_461eca087b79_27 : Rule := ⟨"市、区人民政府", "采取措施", "保护珊瑚礁、海草床、上升流区、冷泉、蓝洞等重要海洋生态系统并开展监测", ["保护重要物种栖息地"]⟩
theorem rule_461eca087b79_27 (x : Record) :
    review check_461eca087b79_27 x = .missing ↔ gap check_461eca087b79_27 x :=
  missing_iff check_461eca087b79_27 x
example : tests check_461eca087b79_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第六条（节选）　市人民政府应当组织发动全社会广泛参与爱国卫生活动，鼓励志愿服务组织和志愿者参与爱国卫生工作，运用科技手段，提高爱国卫生信息化、智能化水平。
并列四项任务
-/
def check_42d0ff8b8187_6 : Rule := ⟨"市人民政府", "组织发动全社会广泛参与爱国卫生活动", "鼓励志愿服务组织和志愿者参与爱国卫生工作", ["运用科技手段", "提高爱国卫生信息化、智能化水平"]⟩
theorem rule_42d0ff8b8187_6 (x : Record) :
    review check_42d0ff8b8187_6 x = .missing ↔ gap check_42d0ff8b8187_6 x :=
  missing_iff check_42d0ff8b8187_6 x
example : tests check_42d0ff8b8187_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第五条（节选）　市人民政府及其相关部门、工会、共青团、妇联等组织应当加强生活垃圾分类管理知识的宣传教育，倡导绿色生活方式。
并列两项任务
-/
def check_1ce80707bce2_5 : Rule := ⟨"市人民政府及其相关部门、工会、共青团、妇联等组织", "加强生活垃圾分类管理知识的宣传教育", "倡导绿色生活方式", []⟩
theorem rule_1ce80707bce2_5 (x : Record) :
    review check_1ce80707bce2_5 x = .missing ↔ gap check_1ce80707bce2_5 x :=
  missing_iff check_1ce80707bce2_5 x
example : tests check_1ce80707bce2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
