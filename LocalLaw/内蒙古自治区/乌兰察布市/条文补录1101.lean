import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十六条（节选）　市、旗县级人民政府农牧、生态环境、市场监督管理、工业和信息化、公安、统计等部门应当强化工作衔接配合，加强信息化建设，建立常态化联合推进机制，落实农用薄膜全程监管责任。
并列四项任务
-/
def check_011a6b502191_16 : Rule := ⟨"市、旗县级人民政府农牧、生态环境、市场监督管理、工业和信息化、公安、统计等部门", "强化工作衔接配合", "加强信息化建设", ["建立常态化联合推进机制", "落实农用薄膜全程监管责任"]⟩
theorem rule_011a6b502191_16 (x : Record) :
    review check_011a6b502191_16 x = .missing ↔ gap check_011a6b502191_16 x :=
  missing_iff check_011a6b502191_16 x
example : tests check_011a6b502191_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十条（节选）　市、旗县人民政府应当加强基础地理信息数据库建设，促进各有关部门之间基础地理信息数据共享，保障城乡规划的科学制定和有效实施。
并列三项任务
-/
def check_4e29d5ce8ad7_10 : Rule := ⟨"市、旗县人民政府", "加强基础地理信息数据库建设", "促进各有关部门之间基础地理信息数据共享", ["保障城乡规划的科学制定和有效实施"]⟩
theorem rule_4e29d5ce8ad7_10 (x : Record) :
    review check_4e29d5ce8ad7_10 x = .missing ↔ gap check_4e29d5ce8ad7_10 x :=
  missing_iff check_4e29d5ce8ad7_10 x
example : tests check_4e29d5ce8ad7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第五条（节选）　市、旗县级人民政府应当加强城市园林绿化管理工作，建立园林绿化规划、建设、保护、管理的协调联动工作机制。
并列两项任务
-/
def check_3b4c1bf9b062_5 : Rule := ⟨"市、旗县级人民政府", "加强城市园林绿化管理工作", "建立园林绿化规划、建设、保护、管理的协调联动工作机制", []⟩
theorem rule_3b4c1bf9b062_5 (x : Record) :
    review check_3b4c1bf9b062_5 x = .missing ↔ gap check_3b4c1bf9b062_5 x :=
  missing_iff check_3b4c1bf9b062_5 x
example : tests check_3b4c1bf9b062_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三十条（节选）　市、旗县级人民政府城市园林绿化主管部门应当加强古树名木保护的技术指导，制定养护办法及技术措施，建立档案、设置标志。
并列三项任务
-/
def check_3b4c1bf9b062_30 : Rule := ⟨"市、旗县级人民政府城市园林绿化主管部门", "加强古树名木保护的技术指导", "制定养护办法及技术措施", ["建立档案、设置标志"]⟩
theorem rule_3b4c1bf9b062_30 (x : Record) :
    review check_3b4c1bf9b062_30 x = .missing ↔ gap check_3b4c1bf9b062_30 x :=
  missing_iff check_3b4c1bf9b062_30 x
example : tests check_3b4c1bf9b062_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第十一条（节选）　市、旗县级人民政府应当统筹建设生活垃圾分类收集、运输、处理和资源化利用设施，建立和完善分类收集和资源化利用体系，提高生活垃圾的综合利用和无害化处理水平。
并列三项任务
-/
def check_233a3a071395_11 : Rule := ⟨"市、旗县级人民政府", "统筹建设生活垃圾分类收集、运输、处理和资源化利用设施", "建立和完善分类收集和资源化利用体系", ["提高生活垃圾的综合利用和无害化处理水平"]⟩
theorem rule_233a3a071395_11 (x : Record) :
    review check_233a3a071395_11 x = .missing ↔ gap check_233a3a071395_11 x :=
  missing_iff check_233a3a071395_11 x
example : tests check_233a3a071395_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第十五条（节选）　市、旗县级人民政府应当建立健全生活垃圾源头减量工作机制和激励机制，明确生活垃圾源头减量工作目标，落实生活垃圾源头减量和资源化利用措施。
并列三项任务
-/
def check_233a3a071395_15 : Rule := ⟨"市、旗县级人民政府", "建立健全生活垃圾源头减量工作机制和激励机制", "明确生活垃圾源头减量工作目标", ["落实生活垃圾源头减量和资源化利用措施"]⟩
theorem rule_233a3a071395_15 (x : Record) :
    review check_233a3a071395_15 x = .missing ↔ gap check_233a3a071395_15 x :=
  missing_iff check_233a3a071395_15 x
example : tests check_233a3a071395_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第八条（节选）　市、旗县级人民政府及相关部门应当加强治理货物运输车辆超限超载宣传教育，普及治理货物运输车辆超限超载法律、法规及相关知识，引导货物运输源头单位、货物运输经营者、货物运输车辆驾驶人合法装载、规范经营、安全运输。
并列三项任务
-/
def check_bdf1d6c99213_8 : Rule := ⟨"市、旗县级人民政府及相关部门", "加强治理货物运输车辆超限超载宣传教育", "普及治理货物运输车辆超限超载法律、法规及相关知识", ["引导货物运输源头单位、货物运输经营者、货物运输车辆驾驶人合法装载、规范经营、安全运输"]⟩
theorem rule_bdf1d6c99213_8 (x : Record) :
    review check_bdf1d6c99213_8 x = .missing ↔ gap check_bdf1d6c99213_8 x :=
  missing_iff check_bdf1d6c99213_8 x
example : tests check_bdf1d6c99213_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第十六条（节选）　市、旗县级见义勇为工作主管部门应当建立健全对见义勇为人员的回访制度和长期跟踪服务制度，协调有关部门落实见义勇为人员的各项待遇。
并列两项任务
-/
def check_9905b1f4c055_16 : Rule := ⟨"市、旗县级见义勇为工作主管部门", "建立健全对见义勇为人员的回访制度和长期跟踪服务制度", "协调有关部门落实见义勇为人员的各项待遇", []⟩
theorem rule_9905b1f4c055_16 (x : Record) :
    review check_9905b1f4c055_16 x = .missing ↔ gap check_9905b1f4c055_16 x :=
  missing_iff check_9905b1f4c055_16 x
example : tests check_9905b1f4c055_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第十四条（节选）　市人民政府以及察右中旗、察右后旗、卓资县人民政府应当加强环保厕所、垃圾转运站等草原环境保护设施建设，建立草原环境卫生责任制。
并列两项任务
-/
def check_7453f5508b8e_14 : Rule := ⟨"市人民政府以及察右中旗、察右后旗、卓资县人民政府", "加强环保厕所、垃圾转运站等草原环境保护设施建设", "建立草原环境卫生责任制", []⟩
theorem rule_7453f5508b8e_14 (x : Record) :
    review check_7453f5508b8e_14 x = .missing ↔ gap check_7453f5508b8e_14 x :=
  missing_iff check_7453f5508b8e_14 x
example : tests check_7453f5508b8e_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
