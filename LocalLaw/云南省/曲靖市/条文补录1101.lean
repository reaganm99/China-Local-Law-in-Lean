import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第十八条（节选）　万峰湖保护范围内县级人民政府应当加强万峰湖交通安全管理，鼓励船舶使用清洁能源，推广使用纯电动船舶和天然气船舶；
并列三项任务
-/
def check_4495c8815c41_18 : Rule := ⟨"万峰湖保护范围内县级人民政府", "加强万峰湖交通安全管理", "鼓励船舶使用清洁能源", ["推广使用纯电动船舶和天然气船舶"]⟩
theorem rule_4495c8815c41_18 (x : Record) :
    review check_4495c8815c41_18 x = .missing ↔ gap check_4495c8815c41_18 x :=
  missing_iff check_4495c8815c41_18 x
example : tests check_4495c8815c41_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当完善养老服务综合监督管理机制，统筹协调相关职能部门和乡（镇）人民政府、街道办事处，加强对养老服务机构的综合监督管理。
并列三项任务
-/
def check_05e5cb713eb2_42 : Rule := ⟨"市、县（市、区）人民政府", "完善养老服务综合监督管理机制", "统筹协调相关职能部门和乡（镇）人民政府、街道办事处", ["加强对养老服务机构的综合监督管理"]⟩
theorem rule_05e5cb713eb2_42 (x : Record) :
    review check_05e5cb713eb2_42 x = .missing ↔ gap check_05e5cb713eb2_42 x :=
  missing_iff check_05e5cb713eb2_42 x
example : tests check_05e5cb713eb2_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十六条（节选）　民政、卫生健康等部门应当建立养老服务举报投诉机制，公布举报电话、信箱、电子邮箱等，受理有关养老服务的投诉和举报。
并列三项任务
-/
def check_05e5cb713eb2_46 : Rule := ⟨"民政、卫生健康等部门", "建立养老服务举报投诉机制", "公布举报电话、信箱、电子邮箱等", ["受理有关养老服务的投诉和举报"]⟩
theorem rule_05e5cb713eb2_46 (x : Record) :
    review check_05e5cb713eb2_46 x = .missing ↔ gap check_05e5cb713eb2_46 x :=
  missing_iff check_05e5cb713eb2_46 x
example : tests check_05e5cb713eb2_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立城市管理综合行政执法联席会议制度，加强城市综合管理部门和相关行政主管部门之间的协作。
并列两项任务
-/
def check_41f9608dc501_26 : Rule := ⟨"市、县（市、区）人民政府", "建立城市管理综合行政执法联席会议制度", "加强城市综合管理部门和相关行政主管部门之间的协作", []⟩
theorem rule_41f9608dc501_26 (x : Record) :
    review check_41f9608dc501_26 x = .missing ↔ gap check_41f9608dc501_26 x :=
  missing_iff check_41f9608dc501_26 x
example : tests check_41f9608dc501_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第九条（节选）　人民检察院应当依法履行法律监督职责，健全公益诉讼、检调对接、检察听证、司法救助等制度，完善参与化解纠纷工作机制。
并列三项任务
-/
def check_4a84919ae7a7_9 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "健全公益诉讼、检调对接、检察听证、司法救助等制度", ["完善参与化解纠纷工作机制"]⟩
theorem rule_4a84919ae7a7_9 (x : Record) :
    review check_4a84919ae7a7_9 x = .missing ↔ gap check_4a84919ae7a7_9 x :=
  missing_iff check_4a84919ae7a7_9 x
example : tests check_4a84919ae7a7_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十三条（节选）　司法行政部门、有关行业主管部门应当建立健全调解组织和调解员名册管理制度，公开调解组织和调解员名册。
并列两项任务
-/
def check_4a84919ae7a7_43 : Rule := ⟨"司法行政部门、有关行业主管部门", "建立健全调解组织和调解员名册管理制度", "公开调解组织和调解员名册", []⟩
theorem rule_4a84919ae7a7_43 (x : Record) :
    review check_4a84919ae7a7_43 x = .missing ↔ gap check_4a84919ae7a7_43 x :=
  missing_iff check_4a84919ae7a7_43 x
example : tests check_4a84919ae7a7_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第五条（节选）　建设、勘察、设计、施工、监理等单位应当依法履行施工现场管理职责，接受住房城乡建设行政主管部门的监督管理。
并列两项任务
-/
def check_cb872867fa85_5 : Rule := ⟨"建设、勘察、设计、施工、监理等单位", "依法履行施工现场管理职责", "接受住房城乡建设行政主管部门的监督管理", []⟩
theorem rule_cb872867fa85_5 (x : Record) :
    review check_cb872867fa85_5 x = .missing ↔ gap check_cb872867fa85_5 x :=
  missing_iff check_cb872867fa85_5 x
example : tests check_cb872867fa85_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第九条（节选）　市、县（市、区）人民政府及其相关部门应当加强河湖岸线保护管理的宣传教育，鼓励和支持社会力量积极参与河湖岸线保护和监督，组织和引导企事业单位、社会组织、志愿者依法参与河湖岸线保护管理。
并列三项任务
-/
def check_619024c77c1d_9 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "加强河湖岸线保护管理的宣传教育", "鼓励和支持社会力量积极参与河湖岸线保护和监督", ["组织和引导企事业单位、社会组织、志愿者依法参与河湖岸线保护管理"]⟩
theorem rule_619024c77c1d_9 (x : Record) :
    review check_619024c77c1d_9 x = .missing ↔ gap check_619024c77c1d_9 x :=
  missing_iff check_619024c77c1d_9 x
example : tests check_619024c77c1d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当建立监测信息共享机制，整合监测技术和设备，健全实时监测和分析评估制度，加强河湖岸线保护管理智慧化建设。
并列四项任务
-/
def check_619024c77c1d_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立监测信息共享机制", "整合监测技术和设备", ["健全实时监测和分析评估制度", "加强河湖岸线保护管理智慧化建设"]⟩
theorem rule_619024c77c1d_22 (x : Record) :
    review check_619024c77c1d_22 x = .missing ↔ gap check_619024c77c1d_22 x :=
  missing_iff check_619024c77c1d_22 x
example : tests check_619024c77c1d_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十三条（节选）　行政执法机关、司法机关应当建立行政执法和刑事司法衔接机制，完善线索通报、案件移送、资源共享和信息发布等工作制度，加强河湖岸线保护管理执法司法协作。
并列三项任务
-/
def check_619024c77c1d_23 : Rule := ⟨"行政执法机关、司法机关", "建立行政执法和刑事司法衔接机制", "完善线索通报、案件移送、资源共享和信息发布等工作制度", ["加强河湖岸线保护管理执法司法协作"]⟩
theorem rule_619024c77c1d_23 (x : Record) :
    review check_619024c77c1d_23 x = .missing ↔ gap check_619024c77c1d_23 x :=
  missing_iff check_619024c77c1d_23 x
example : tests check_619024c77c1d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第九条（节选）　工会、共青团、妇联等群团组织应当发挥各自优势，组织开展红色资源保护利用相关工作。
并列两项任务
-/
def check_aa0101900a5b_9 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自优势", "组织开展红色资源保护利用相关工作", []⟩
theorem rule_aa0101900a5b_9 (x : Record) :
    review check_aa0101900a5b_9 x = .missing ↔ gap check_aa0101900a5b_9 x :=
  missing_iff check_aa0101900a5b_9 x
example : tests check_aa0101900a5b_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十二条（节选）　史志部门和行政学院、高等院校、社会科学研究机构应当开展红色资源研究阐释，建立红色资源研究成果共享机制。
并列两项任务
-/
def check_aa0101900a5b_22 : Rule := ⟨"史志部门和行政学院、高等院校、社会科学研究机构", "开展红色资源研究阐释", "建立红色资源研究成果共享机制", []⟩
theorem rule_aa0101900a5b_22 (x : Record) :
    review check_aa0101900a5b_22 x = .missing ↔ gap check_aa0101900a5b_22 x :=
  missing_iff check_aa0101900a5b_22 x
example : tests check_aa0101900a5b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
