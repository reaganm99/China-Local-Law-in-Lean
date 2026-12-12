import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第三条（节选）　市、县（区）人民政府应当加强与长三角区域城市交流合作，推进优化营商环境工作机制和改革举措等高对接，推动政务服务相互协作，构建高效规范、公平竞争的统一开放市场。
并列四项任务
-/
def check_48e94eece620_3 : Rule := ⟨"市、县（区）人民政府", "加强与长三角区域城市交流合作", "推进优化营商环境工作机制和改革举措等高对接", ["推动政务服务相互协作", "构建高效规范、公平竞争的统一开放市场"]⟩
theorem rule_48e94eece620_3 (x : Record) :
    review check_48e94eece620_3 x = .missing ↔ gap check_48e94eece620_3 x :=
  missing_iff check_48e94eece620_3 x
example : tests check_48e94eece620_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第七条（节选）　公安、城市管理、农业农村、市场监督管理等部门应当公布举报、投诉方式，及时处理举报、投诉，并告知处理结果。
并列三项任务
-/
def check_eca105f5abf1_7 : Rule := ⟨"公安、城市管理、农业农村、市场监督管理等部门", "公布举报、投诉方式", "及时处理举报、投诉", ["并告知处理结果"]⟩
theorem rule_eca105f5abf1_7 (x : Record) :
    review check_eca105f5abf1_7 x = .missing ↔ gap check_eca105f5abf1_7 x :=
  missing_iff check_eca105f5abf1_7 x
example : tests check_eca105f5abf1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第三十一条（节选）　城市管理行政执法部门应当建立健全执法监督机制，实行执法检查、评议考核、督办督察、责任追究等监督制度，监督城市管理执法人员依法履行职责。
并列三项任务
-/
def check_dd412df72c76_31 : Rule := ⟨"城市管理行政执法部门", "建立健全执法监督机制", "实行执法检查、评议考核、督办督察、责任追究等监督制度", ["监督城市管理执法人员依法履行职责"]⟩
theorem rule_dd412df72c76_31 (x : Record) :
    review check_dd412df72c76_31 x = .missing ↔ gap check_dd412df72c76_31 x :=
  missing_iff check_dd412df72c76_31 x
example : tests check_dd412df72c76_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第七条（节选）　工会、共青团、妇联等群团组织应当发挥各自职能作用，组织开展具有自身特色的文明行为促进活动。
并列两项任务
-/
def check_31e7b31fb763_7 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自职能作用", "组织开展具有自身特色的文明行为促进活动", []⟩
theorem rule_31e7b31fb763_7 (x : Record) :
    review check_31e7b31fb763_7 x = .missing ↔ gap check_31e7b31fb763_7 x :=
  missing_iff check_31e7b31fb763_7 x
example : tests check_31e7b31fb763_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第六条（节选）　市、县（区）人民政府应当建立多元化海绵城市建设投融资机制，鼓励吸引社会资本参与海绵城市建设和管理。
并列两项任务
-/
def check_f5a665315370_6 : Rule := ⟨"市、县（区）人民政府", "建立多元化海绵城市建设投融资机制", "鼓励吸引社会资本参与海绵城市建设和管理", []⟩
theorem rule_f5a665315370_6 (x : Record) :
    review check_f5a665315370_6 x = .missing ↔ gap check_f5a665315370_6 x :=
  missing_iff check_f5a665315370_6 x
example : tests check_f5a665315370_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第七条（节选）　市、县（区）人民政府及有关部门应当鼓励支持海绵城市科技研发投入和成果转化，推广应用先进适用的海绵城市技术、工艺、设备和材料；
并列两项任务
-/
def check_f5a665315370_7 : Rule := ⟨"市、县（区）人民政府及有关部门", "鼓励支持海绵城市科技研发投入和成果转化", "推广应用先进适用的海绵城市技术、工艺、设备和材料", []⟩
theorem rule_f5a665315370_7 (x : Record) :
    review check_f5a665315370_7 x = .missing ↔ gap check_f5a665315370_7 x :=
  missing_iff check_f5a665315370_7 x
example : tests check_f5a665315370_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第五条（节选）　工会、共青团、妇联等人民团体和志愿者组织、行业协会等社会组织应当发挥各自优势，组织开展生活垃圾分类宣传，推动全社会共同参与生活垃圾分类。
并列三项任务
-/
def check_fd6373e643ed_5 : Rule := ⟨"工会、共青团、妇联等人民团体和志愿者组织、行业协会等社会组织", "发挥各自优势", "组织开展生活垃圾分类宣传", ["推动全社会共同参与生活垃圾分类"]⟩
theorem rule_fd6373e643ed_5 (x : Record) :
    review check_fd6373e643ed_5 x = .missing ↔ gap check_fd6373e643ed_5 x :=
  missing_iff check_fd6373e643ed_5 x
example : tests check_fd6373e643ed_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第七条（节选）　工会、共青团、妇联等群团组织应当发挥各自优势，组织开展革命遗址遗迹保护相关工作。
并列两项任务
-/
def check_11cf1ac2f1c6_7 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自优势", "组织开展革命遗址遗迹保护相关工作", []⟩
theorem rule_11cf1ac2f1c6_7 (x : Record) :
    review check_11cf1ac2f1c6_7 x = .missing ↔ gap check_11cf1ac2f1c6_7 x :=
  missing_iff check_11cf1ac2f1c6_7 x
example : tests check_11cf1ac2f1c6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十一条（节选）　市、县（区）人民政府应当组织开展革命遗址遗迹专项调查、抢救保护，建立保护名录数据库，及时更新并向社会公布。
并列三项任务
-/
def check_11cf1ac2f1c6_11 : Rule := ⟨"市、县（区）人民政府", "组织开展革命遗址遗迹专项调查、抢救保护", "建立保护名录数据库", ["及时更新并向社会公布"]⟩
theorem rule_11cf1ac2f1c6_11 (x : Record) :
    review check_11cf1ac2f1c6_11 x = .missing ↔ gap check_11cf1ac2f1c6_11 x :=
  missing_iff check_11cf1ac2f1c6_11 x
example : tests check_11cf1ac2f1c6_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第二十三条（节选）　市、县级人民政府应当组织制定本行政区域饮用水安全突发事件应急预案，配备应急救援设施设备和物资，建立应急救援队伍。
并列三项任务
-/
def check_6db625576631_23 : Rule := ⟨"市、县级人民政府", "组织制定本行政区域饮用水安全突发事件应急预案", "配备应急救援设施设备和物资", ["建立应急救援队伍"]⟩
theorem rule_6db625576631_23 (x : Record) :
    review check_6db625576631_23 x = .missing ↔ gap check_6db625576631_23 x :=
  missing_iff check_6db625576631_23 x
example : tests check_6db625576631_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
