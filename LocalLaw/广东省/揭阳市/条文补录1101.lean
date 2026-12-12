import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第四十六条（节选）　物业服务人应当遵守安全生产、公共卫生、消防、治安、防灾等有关公共安全法律法规的规定，制定物业管理区域安全防范应急预案，做好物业管理区域的安全管理工作，并接受有关部门的指导。
并列四项任务
-/
def check_a0526a89e243_46 : Rule := ⟨"物业服务人", "遵守安全生产、公共卫生、消防、治安、防灾等有关公共安全法律法规的规定", "制定物业管理区域安全防范应急预案", ["做好物业管理区域的安全管理工作", "并接受有关部门的指导"]⟩
theorem rule_a0526a89e243_46 (x : Record) :
    review check_a0526a89e243_46 x = .missing ↔ gap check_a0526a89e243_46 x :=
  missing_iff check_a0526a89e243_46 x
example : tests check_a0526a89e243_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第九条（节选）　市、县（市、区）人民政府新闻出版、文广旅游体育、自然资源、住房和城乡建设、教育、财政等主管部门应当采取各种方式，扶持实体书店、城市书房发展。
并列两项任务
-/
def check_83cae6f57241_9 : Rule := ⟨"市、县（市、区）人民政府新闻出版、文广旅游体育、自然资源、住房和城乡建设、教育、财政等主管部门", "采取各种方式", "扶持实体书店、城市书房发展", []⟩
theorem rule_83cae6f57241_9 (x : Record) :
    review check_83cae6f57241_9 x = .missing ↔ gap check_83cae6f57241_9 x :=
  missing_iff check_83cae6f57241_9 x
example : tests check_83cae6f57241_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十一条（节选）　市、县（市、区）精神文明建设工作机构应当加强对文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动的规划指导、协调督促，发挥道德模范、文明单位等在文明行为促进工作的示范作用。
并列两项任务
-/
def check_649e66a8f6c7_11 : Rule := ⟨"市、县（市、区）精神文明建设工作机构", "加强对文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动的规划指导、协调督促", "发挥道德模范、文明单位等在文明行为促进工作的示范作用", []⟩
theorem rule_649e66a8f6c7_11 (x : Record) :
    review check_649e66a8f6c7_11 x = .missing ↔ gap check_649e66a8f6c7_11 x :=
  missing_iff check_649e66a8f6c7_11 x
example : tests check_649e66a8f6c7_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十二条（节选）　市、县（市、区）人民政府及有关部门应当加强城市规划建设管理，完善城市文明建设基础设施，加强对城市人行道、盲道、护栏、井盖、公共厕所、垃圾收集设施、公交站台、文体场馆等设施的设置和日常维护管理。
并列三项任务
-/
def check_649e66a8f6c7_12 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强城市规划建设管理", "完善城市文明建设基础设施", ["加强对城市人行道、盲道、护栏、井盖、公共厕所、垃圾收集设施、公交站台、文体场馆等设施的设置和日常维护管理"]⟩
theorem rule_649e66a8f6c7_12 (x : Record) :
    review check_649e66a8f6c7_12 x = .missing ↔ gap check_649e66a8f6c7_12 x :=
  missing_iff check_649e66a8f6c7_12 x
example : tests check_649e66a8f6c7_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立健全由环境卫生、农业农村、生态环境、住房城乡建设、商务等有关部门参加的联席会议制度，协调解决本行政区域生活垃圾管理工作中的重大问题。
并列两项任务
-/
def check_f77949ce1559_6 : Rule := ⟨"市、县（市、区）人民政府", "建立健全由环境卫生、农业农村、生态环境、住房城乡建设、商务等有关部门参加的联席会议制度", "协调解决本行政区域生活垃圾管理工作中的重大问题", []⟩
theorem rule_f77949ce1559_6 (x : Record) :
    review check_f77949ce1559_6 x = .missing ↔ gap check_f77949ce1559_6 x :=
  missing_iff check_f77949ce1559_6 x
example : tests check_f77949ce1559_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十条（节选）　物业服务企业应当开展生活垃圾分类知识宣传，引导居民分类投放，指导、督促保洁人员做好生活垃圾分类工作。
并列三项任务
-/
def check_f77949ce1559_10 : Rule := ⟨"物业服务企业", "开展生活垃圾分类知识宣传", "引导居民分类投放", ["指导、督促保洁人员做好生活垃圾分类工作"]⟩
theorem rule_f77949ce1559_10 (x : Record) :
    review check_f77949ce1559_10 x = .missing ↔ gap check_f77949ce1559_10 x :=
  missing_iff check_f77949ce1559_10 x
example : tests check_f77949ce1559_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加大对生活垃圾清扫保洁机械化设备设施的资金投入，提高城市道路机械化清扫保洁水平。
并列两项任务
-/
def check_f77949ce1559_22 : Rule := ⟨"市、县（市、区）人民政府", "加大对生活垃圾清扫保洁机械化设备设施的资金投入", "提高城市道路机械化清扫保洁水平", []⟩
theorem rule_f77949ce1559_22 (x : Record) :
    review check_f77949ce1559_22 x = .missing ↔ gap check_f77949ce1559_22 x :=
  missing_iff check_f77949ce1559_22 x
example : tests check_f77949ce1559_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当统筹安排、同步推进本行政区域城乡生活垃圾分类投放、收集、运输和处理等设备设施的规划与建设，促进城市和农村生活垃圾管理工作的均衡化发展。
并列两项任务
-/
def check_f77949ce1559_31 : Rule := ⟨"市、县（市、区）人民政府", "统筹安排、同步推进本行政区域城乡生活垃圾分类投放、收集、运输和处理等设备设施的规划与建设", "促进城市和农村生活垃圾管理工作的均衡化发展", []⟩
theorem rule_f77949ce1559_31 (x : Record) :
    review check_f77949ce1559_31 x = .missing ↔ gap check_f77949ce1559_31 x :=
  missing_iff check_f77949ce1559_31 x
example : tests check_f77949ce1559_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第二十条（节选）　档案馆、博物馆、纪念馆等收藏单位应当提升保护利用水平，加强可移动红色资源的预防性保护和数字化保护利用。
并列两项任务
-/
def check_07b05795941d_20 : Rule := ⟨"档案馆、博物馆、纪念馆等收藏单位", "提升保护利用水平", "加强可移动红色资源的预防性保护和数字化保护利用", []⟩
theorem rule_07b05795941d_20 (x : Record) :
    review check_07b05795941d_20 x = .missing ↔ gap check_07b05795941d_20 x :=
  missing_iff check_07b05795941d_20 x
example : tests check_07b05795941d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
