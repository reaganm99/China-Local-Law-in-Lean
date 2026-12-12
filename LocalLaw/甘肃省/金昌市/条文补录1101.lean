import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第五条（节选）　市、县（区）人民政府应当引进、推广先进适用的垃圾和污水处理以及废弃物综合利用等乡村清洁技术，促进乡村清洁技术水平的提高。
并列两项任务
-/
def check_5a0cacbf064b_5 : Rule := ⟨"市、县（区）人民政府", "引进、推广先进适用的垃圾和污水处理以及废弃物综合利用等乡村清洁技术", "促进乡村清洁技术水平的提高", []⟩
theorem rule_5a0cacbf064b_5 (x : Record) :
    review check_5a0cacbf064b_5 x = .missing ↔ gap check_5a0cacbf064b_5 x :=
  missing_iff check_5a0cacbf064b_5 x
example : tests check_5a0cacbf064b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第十条（节选）　市、县（区）人民政府应当指导乡（镇）人民政府做好村庄规划编制和实施，建设、配备生活污水、生活垃圾、厕所粪污、畜禽粪污、农业废弃物等的收集、清运、贮存、处理的场所以及设施、设备。
并列两项任务
-/
def check_5a0cacbf064b_10 : Rule := ⟨"市、县（区）人民政府", "指导乡（镇）人民政府做好村庄规划编制和实施", "建设、配备生活污水、生活垃圾、厕所粪污、畜禽粪污、农业废弃物等的收集、清运、贮存、处理的场所以及设施、设备", []⟩
theorem rule_5a0cacbf064b_10 (x : Record) :
    review check_5a0cacbf064b_10 x = .missing ↔ gap check_5a0cacbf064b_10 x :=
  missing_iff check_5a0cacbf064b_10 x
example : tests check_5a0cacbf064b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第二十四条（节选）　市、县（区）人民政府农业农村主管部门应当推广生态环保、清洁安全的农业生产技术，采取各种科技措施，提高农作物秸秆综合利用水平。
并列三项任务
-/
def check_5a0cacbf064b_24 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "推广生态环保、清洁安全的农业生产技术", "采取各种科技措施", ["提高农作物秸秆综合利用水平"]⟩
theorem rule_5a0cacbf064b_24 (x : Record) :
    review check_5a0cacbf064b_24 x = .missing ↔ gap check_5a0cacbf064b_24 x :=
  missing_iff check_5a0cacbf064b_24 x
example : tests check_5a0cacbf064b_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十三条（节选）　市、县（区）人民政府及其相关部门应当建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制，做好生活垃圾源头减量和分类的宣传动员，鼓励单位和个人在生产、生活中减少生活垃圾的产生。
并列三项任务
-/
def check_640436e9e365_23 : Rule := ⟨"市、县（区）人民政府及其相关部门", "建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制", "做好生活垃圾源头减量和分类的宣传动员", ["鼓励单位和个人在生产、生活中减少生活垃圾的产生"]⟩
theorem rule_640436e9e365_23 (x : Record) :
    review check_640436e9e365_23 x = .missing ↔ gap check_640436e9e365_23 x :=
  missing_iff check_640436e9e365_23 x
example : tests check_640436e9e365_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十七条（节选）　再生资源回收利用、物业管理、住宿、餐饮、旅游、物流等相关行业协会应当制定本行业生活垃圾源头减量和分类的自律规范，督促会员单位落实相关要求。
并列两项任务
-/
def check_640436e9e365_27 : Rule := ⟨"再生资源回收利用、物业管理、住宿、餐饮、旅游、物流等相关行业协会", "制定本行业生活垃圾源头减量和分类的自律规范", "督促会员单位落实相关要求", []⟩
theorem rule_640436e9e365_27 (x : Record) :
    review check_640436e9e365_27 x = .missing ↔ gap check_640436e9e365_27 x :=
  missing_iff check_640436e9e365_27 x
example : tests check_640436e9e365_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第八条（节选）　市、县（区）人民政府应当鼓励科研机构加强对市政公用设施建设、管理的科学研究工作，提高市政公用设施的管理利用水平。
并列两项任务
-/
def check_cf855e6c3864_8 : Rule := ⟨"市、县（区）人民政府", "鼓励科研机构加强对市政公用设施建设、管理的科学研究工作", "提高市政公用设施的管理利用水平", []⟩
theorem rule_cf855e6c3864_8 (x : Record) :
    review check_cf855e6c3864_8 x = .missing ↔ gap check_cf855e6c3864_8 x :=
  missing_iff check_cf855e6c3864_8 x
example : tests check_cf855e6c3864_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
