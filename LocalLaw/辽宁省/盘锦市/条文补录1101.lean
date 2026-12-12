import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第二十二条（节选）　市、县（区）人民政府应当制定清洁能源价格优惠政策，推广使用电、天然气、液化石油气、工业余热、太阳能等清洁能源。
并列两项任务
-/
def check_cd7a6bbd4b11_22 : Rule := ⟨"市、县（区）人民政府", "制定清洁能源价格优惠政策", "推广使用电、天然气、液化石油气、工业余热、太阳能等清洁能源", []⟩
theorem rule_cd7a6bbd4b11_22 (x : Record) :
    review check_cd7a6bbd4b11_22 x = .missing ↔ gap check_cd7a6bbd4b11_22 x :=
  missing_iff check_cd7a6bbd4b11_22 x
example : tests check_cd7a6bbd4b11_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第二十九条（节选）　市、县（区）人民政府应当建立机动车排污监管平台，实施车辆登记、检测、报废全程管理。
并列两项任务
-/
def check_cd7a6bbd4b11_29 : Rule := ⟨"市、县（区）人民政府", "建立机动车排污监管平台", "实施车辆登记、检测、报废全程管理", []⟩
theorem rule_cd7a6bbd4b11_29 (x : Record) :
    review check_cd7a6bbd4b11_29 x = .missing ↔ gap check_cd7a6bbd4b11_29 x :=
  missing_iff check_cd7a6bbd4b11_29 x
example : tests check_cd7a6bbd4b11_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十六条（节选）　发展改革、市场监管、金融监管、税务等主管部门应当加强社会信用体系建设，参与建立全市统一的信用信息共享机制。
并列两项任务
-/
def check_94ed7415319b_16 : Rule := ⟨"发展改革、市场监管、金融监管、税务等主管部门", "加强社会信用体系建设", "参与建立全市统一的信用信息共享机制", []⟩
theorem rule_94ed7415319b_16 (x : Record) :
    review check_94ed7415319b_16 x = .missing ↔ gap check_94ed7415319b_16 x :=
  missing_iff check_94ed7415319b_16 x
example : tests check_94ed7415319b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第六条（节选）　市、县（区）人民政府应当加强人口死亡信息登记管理工作，建立部门之间人口死亡信息共享机制，推进殡葬信息管理服务平台建设。
并列三项任务
-/
def check_dad7e0fe9aa0_6 : Rule := ⟨"市、县（区）人民政府", "加强人口死亡信息登记管理工作", "建立部门之间人口死亡信息共享机制", ["推进殡葬信息管理服务平台建设"]⟩
theorem rule_dad7e0fe9aa0_6 (x : Record) :
    review check_dad7e0fe9aa0_6 x = .missing ↔ gap check_dad7e0fe9aa0_6 x :=
  missing_iff check_dad7e0fe9aa0_6 x
example : tests check_dad7e0fe9aa0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十七条（节选）　市、县（区）人民政府、有关部门应当加强港口、航线、锚地、海上钢制固定平台、临港工业区、渔业养殖区等海洋气象监测站点建设，强化涉海预警信息发布渠道和接收设施建设，健全行业气象灾害监测、预报、预警和服务系统。
并列三项任务
-/
def check_5f91d40d7d95_17 : Rule := ⟨"市、县（区）人民政府、有关部门", "加强港口、航线、锚地、海上钢制固定平台、临港工业区、渔业养殖区等海洋气象监测站点建设", "强化涉海预警信息发布渠道和接收设施建设", ["健全行业气象灾害监测、预报、预警和服务系统"]⟩
theorem rule_5f91d40d7d95_17 (x : Record) :
    review check_5f91d40d7d95_17 x = .missing ↔ gap check_5f91d40d7d95_17 x :=
  missing_iff check_5f91d40d7d95_17 x
example : tests check_5f91d40d7d95_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第二十九条（节选）　工会、共青团、妇联等人民团体应当发挥各自优势，组织开展宣传，推动全社会共同参与生活垃圾分类工作。
并列三项任务
-/
def check_89320eefb500_29 : Rule := ⟨"工会、共青团、妇联等人民团体", "发挥各自优势", "组织开展宣传", ["推动全社会共同参与生活垃圾分类工作"]⟩
theorem rule_89320eefb500_29 (x : Record) :
    review check_89320eefb500_29 x = .missing ↔ gap check_89320eefb500_29 x :=
  missing_iff check_89320eefb500_29 x
example : tests check_89320eefb500_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
