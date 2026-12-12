import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第九条（节选）　市、县（市）、区人民政府应当规范中药材种植（养殖）管理，推广普及中药材种植栽培技术，支持培育新型经营主体，提升中药材种植（养殖）水平。
并列四项任务
-/
def check_2c20fe55a4cf_9 : Rule := ⟨"市、县（市）、区人民政府", "规范中药材种植（养殖）管理", "推广普及中药材种植栽培技术", ["支持培育新型经营主体", "提升中药材种植（养殖）水平"]⟩
theorem rule_2c20fe55a4cf_9 (x : Record) :
    review check_2c20fe55a4cf_9 x = .missing ↔ gap check_2c20fe55a4cf_9 x :=
  missing_iff check_2c20fe55a4cf_9 x
example : tests check_2c20fe55a4cf_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第十三条（节选）　市、县（市）、区人民政府应当建立完善中药材质量追溯体系，规范中药材种植（养殖）及生产流通过程管理，鼓励、引导中药材种植、生产、流通企业利用中药材质量追溯体系实现对中药材种植（养殖）、加工、流通等环节的全程追溯。
并列三项任务
-/
def check_2c20fe55a4cf_13 : Rule := ⟨"市、县（市）、区人民政府", "建立完善中药材质量追溯体系", "规范中药材种植（养殖）及生产流通过程管理", ["鼓励、引导中药材种植、生产、流通企业利用中药材质量追溯体系实现对中药材种植（养殖）、加工、流通等环节的全程追溯"]⟩
theorem rule_2c20fe55a4cf_13 (x : Record) :
    review check_2c20fe55a4cf_13 x = .missing ↔ gap check_2c20fe55a4cf_13 x :=
  missing_iff check_2c20fe55a4cf_13 x
example : tests check_2c20fe55a4cf_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第十四条（节选）　市、县（市）、区人民政府应当制定中医药产业发展规划，发挥道地中药材资源优势，推动中医药资源整合和产业集聚，提高中医药产业的整体竞争力。
并列四项任务
-/
def check_2c20fe55a4cf_14 : Rule := ⟨"市、县（市）、区人民政府", "制定中医药产业发展规划", "发挥道地中药材资源优势", ["推动中医药资源整合和产业集聚", "提高中医药产业的整体竞争力"]⟩
theorem rule_2c20fe55a4cf_14 (x : Record) :
    review check_2c20fe55a4cf_14 x = .missing ↔ gap check_2c20fe55a4cf_14 x :=
  missing_iff check_2c20fe55a4cf_14 x
example : tests check_2c20fe55a4cf_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第十五条（节选）　市、县（市）、区人民政府应当完善中医药产业统计制度，促进中医药、农业农村、林业、工业和信息化等部门中医药产业数据的互通共享，加强中药材生产信息搜集、质量监测、价格动态分析和预测预警。
并列三项任务
-/
def check_2c20fe55a4cf_15 : Rule := ⟨"市、县（市）、区人民政府", "完善中医药产业统计制度", "促进中医药、农业农村、林业、工业和信息化等部门中医药产业数据的互通共享", ["加强中药材生产信息搜集、质量监测、价格动态分析和预测预警"]⟩
theorem rule_2c20fe55a4cf_15 (x : Record) :
    review check_2c20fe55a4cf_15 x = .missing ↔ gap check_2c20fe55a4cf_15 x :=
  missing_iff check_2c20fe55a4cf_15 x
example : tests check_2c20fe55a4cf_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第二十条（节选）　市、县（市）、区人民政府应当建立中西医协同机制，发挥中医药在预防保健、疾病治疗和康复中的重要作用，拓展中医医疗服务覆盖面。
并列三项任务
-/
def check_2c20fe55a4cf_20 : Rule := ⟨"市、县（市）、区人民政府", "建立中西医协同机制", "发挥中医药在预防保健、疾病治疗和康复中的重要作用", ["拓展中医医疗服务覆盖面"]⟩
theorem rule_2c20fe55a4cf_20 (x : Record) :
    review check_2c20fe55a4cf_20 x = .missing ↔ gap check_2c20fe55a4cf_20 x :=
  missing_iff check_2c20fe55a4cf_20 x
example : tests check_2c20fe55a4cf_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第二十一条（节选）　市、县（市）、区人民政府及其有关部门应当推进中医药与养生保健产业融合发展，支持开展医养结合服务。
并列两项任务
-/
def check_2c20fe55a4cf_21 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", "推进中医药与养生保健产业融合发展", "支持开展医养结合服务", []⟩
theorem rule_2c20fe55a4cf_21 (x : Record) :
    review check_2c20fe55a4cf_21 x = .missing ↔ gap check_2c20fe55a4cf_21 x :=
  missing_iff check_2c20fe55a4cf_21 x
example : tests check_2c20fe55a4cf_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第二十五条（节选）　市、县（市）、区人民政府应当促进中医药国际贸易便利化，鼓励发展中医药服务贸易，支持参与中医药国际合作交流。
并列三项任务
-/
def check_2c20fe55a4cf_25 : Rule := ⟨"市、县（市）、区人民政府", "促进中医药国际贸易便利化", "鼓励发展中医药服务贸易", ["支持参与中医药国际合作交流"]⟩
theorem rule_2c20fe55a4cf_25 (x : Record) :
    review check_2c20fe55a4cf_25 x = .missing ↔ gap check_2c20fe55a4cf_25 x :=
  missing_iff check_2c20fe55a4cf_25 x
example : tests check_2c20fe55a4cf_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第二十九条（节选）　市、县（市）、区人民政府应当开展中医药知识产权保护等宣传工作，提升科研创新主体的中医药知识产权保护意识和侵权风险应对能力。
并列两项任务
-/
def check_2c20fe55a4cf_29 : Rule := ⟨"市、县（市）、区人民政府", "开展中医药知识产权保护等宣传工作", "提升科研创新主体的中医药知识产权保护意识和侵权风险应对能力", []⟩
theorem rule_2c20fe55a4cf_29 (x : Record) :
    review check_2c20fe55a4cf_29 x = .missing ↔ gap check_2c20fe55a4cf_29 x :=
  missing_iff check_2c20fe55a4cf_29 x
example : tests check_2c20fe55a4cf_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第三十二条（节选）　市场监管、农业农村、中医药等有关部门应当加强对中药材、中药饮片和中药制品的质量检验，依法查处假冒伪劣中药材、中药饮片、中药制品，保障中药质量安全。
并列三项任务
-/
def check_2c20fe55a4cf_32 : Rule := ⟨"市场监管、农业农村、中医药等有关部门", "加强对中药材、中药饮片和中药制品的质量检验", "依法查处假冒伪劣中药材、中药饮片、中药制品", ["保障中药质量安全"]⟩
theorem rule_2c20fe55a4cf_32 (x : Record) :
    review check_2c20fe55a4cf_32 x = .missing ↔ gap check_2c20fe55a4cf_32 x :=
  missing_iff check_2c20fe55a4cf_32 x
example : tests check_2c20fe55a4cf_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当制定相关政策，鼓励支持社会组织及个人捐资助学、投资建学、依法建设民办中小学校。
并列两项任务
-/
def check_190ef75e96d2_21 : Rule := ⟨"市、县（市、区）人民政府", "制定相关政策", "鼓励支持社会组织及个人捐资助学、投资建学、依法建设民办中小学校", []⟩
theorem rule_190ef75e96d2_21 (x : Record) :
    review check_190ef75e96d2_21 x = .missing ↔ gap check_190ef75e96d2_21 x :=
  missing_iff check_190ef75e96d2_21 x
example : tests check_190ef75e96d2_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第二十八条（节选）　自然资源和规划、住房城乡建设等部门应当优化工程建设项目审批流程，推动全市工程建设项目审批实现全流程网上办理和立项用地规划许可、工程建设许可、施工许可、竣工验收各阶段实现一窗受理、一网通办、限时办结。
并列两项任务
-/
def check_17ce3eecf48b_28 : Rule := ⟨"自然资源和规划、住房城乡建设等部门", "优化工程建设项目审批流程", "推动全市工程建设项目审批实现全流程网上办理和立项用地规划许可、工程建设许可、施工许可、竣工验收各阶段实现一窗受理、一网通办、限时办结", []⟩
theorem rule_17ce3eecf48b_28 (x : Record) :
    review check_17ce3eecf48b_28 x = .missing ↔ gap check_17ce3eecf48b_28 x :=
  missing_iff check_17ce3eecf48b_28 x
example : tests check_17ce3eecf48b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第十二条（节选）　市、县（市、区）人民政府应当推广地下综合管廊建设，建立地下管线综合信息管理系统。
并列两项任务
-/
def check_3e99cd823179_12 : Rule := ⟨"市、县（市、区）人民政府", "推广地下综合管廊建设", "建立地下管线综合信息管理系统", []⟩
theorem rule_3e99cd823179_12 (x : Record) :
    review check_3e99cd823179_12 x = .missing ↔ gap check_3e99cd823179_12 x :=
  missing_iff check_3e99cd823179_12 x
example : tests check_3e99cd823179_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第二十条（节选）　共享类交通工具经营单位应当加强所属共享类交通工具的停放管理，及时纠正随意停放及其他影响市容市貌的行为。
并列两项任务
-/
def check_3e99cd823179_20 : Rule := ⟨"共享类交通工具经营单位", "加强所属共享类交通工具的停放管理", "及时纠正随意停放及其他影响市容市貌的行为", []⟩
theorem rule_3e99cd823179_20 (x : Record) :
    review check_3e99cd823179_20 x = .missing ↔ gap check_3e99cd823179_20 x :=
  missing_iff check_3e99cd823179_20 x
example : tests check_3e99cd823179_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第二十六条（节选）　城市市容环境卫生行政主管部门应当加强对城市公厕的管理，完善图形标识、指引牌，提高城市公厕服务品质。
并列三项任务
-/
def check_3e99cd823179_26 : Rule := ⟨"城市市容环境卫生行政主管部门", "加强对城市公厕的管理", "完善图形标识、指引牌", ["提高城市公厕服务品质"]⟩
theorem rule_3e99cd823179_26 (x : Record) :
    review check_3e99cd823179_26 x = .missing ↔ gap check_3e99cd823179_26 x :=
  missing_iff check_3e99cd823179_26 x
example : tests check_3e99cd823179_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立完善城市垃圾分类管理制度和相关基础设施，组织实施城市垃圾减量化、资源化、无害化处理。
并列两项任务
-/
def check_3e99cd823179_29 : Rule := ⟨"市、县（市、区）人民政府", "建立完善城市垃圾分类管理制度和相关基础设施", "组织实施城市垃圾减量化、资源化、无害化处理", []⟩
theorem rule_3e99cd823179_29 (x : Record) :
    review check_3e99cd823179_29 x = .missing ↔ gap check_3e99cd823179_29 x :=
  missing_iff check_3e99cd823179_29 x
example : tests check_3e99cd823179_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立健全城市管理综合执法协调机制，协调解决城市管理综合执法工作中的重大事项。
并列两项任务
-/
def check_510eb21a9bfa_26 : Rule := ⟨"市、县（市、区）人民政府", "建立健全城市管理综合执法协调机制", "协调解决城市管理综合执法工作中的重大事项", []⟩
theorem rule_510eb21a9bfa_26 (x : Record) :
    review check_510eb21a9bfa_26 x = .missing ↔ gap check_510eb21a9bfa_26 x :=
  missing_iff check_510eb21a9bfa_26 x
example : tests check_510eb21a9bfa_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当鼓励、支持制造和使用以清洁能源为动力的机动车，推进配套设施建设。
并列两项任务
-/
def check_3c1549533e0f_23 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持制造和使用以清洁能源为动力的机动车", "推进配套设施建设", []⟩
theorem rule_3c1549533e0f_23 (x : Record) :
    review check_3c1549533e0f_23 x = .missing ↔ gap check_3c1549533e0f_23 x :=
  missing_iff check_3c1549533e0f_23 x
example : tests check_3c1549533e0f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第二十条（节选）　业主大会、业主委员会应当组织、督促业主、物业使用人、物业服务人履行消防安全管理规定，落实防火安全公约和物业服务合同约定的消防安全事项；
并列两项任务
-/
def check_70fb1203820c_20 : Rule := ⟨"业主大会、业主委员会", "组织、督促业主、物业使用人、物业服务人履行消防安全管理规定", "落实防火安全公约和物业服务合同约定的消防安全事项", []⟩
theorem rule_70fb1203820c_20 (x : Record) :
    review check_70fb1203820c_20 x = .missing ↔ gap check_70fb1203820c_20 x :=
  missing_iff check_70fb1203820c_20 x
example : tests check_70fb1203820c_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第三十二条（节选）　市、县（市、区）精神文明建设指导委员会应当倡导传承、发展乡村优秀传统文化，提升村民精神风貌，培育文明乡风、良好家风、淳朴民风，提高乡村社会文明程度。
并列四项任务
-/
def check_8f3d0a0a6e65_32 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会", "倡导传承、发展乡村优秀传统文化", "提升村民精神风貌", ["培育文明乡风、良好家风、淳朴民风", "提高乡村社会文明程度"]⟩
theorem rule_8f3d0a0a6e65_32 (x : Record) :
    review check_8f3d0a0a6e65_32 x = .missing ↔ gap check_8f3d0a0a6e65_32 x :=
  missing_iff check_8f3d0a0a6e65_32 x
example : tests check_8f3d0a0a6e65_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第三十八条（节选）　市、县（市、区）人民政府有关部门应当建立流浪宠物救助体系，加强对失养、失散宠物的救助和管理。
并列两项任务
-/
def check_8f3d0a0a6e65_38 : Rule := ⟨"市、县（市、区）人民政府有关部门", "建立流浪宠物救助体系", "加强对失养、失散宠物的救助和管理", []⟩
theorem rule_8f3d0a0a6e65_38 (x : Record) :
    review check_8f3d0a0a6e65_38 x = .missing ↔ gap check_8f3d0a0a6e65_38 x :=
  missing_iff check_8f3d0a0a6e65_38 x
example : tests check_8f3d0a0a6e65_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立由文物、公安、应急管理、市场监管、海关等行政部门组成的联动工作机制，加强文物保护工作。
并列两项任务
-/
def check_c1b4f83ac9bc_5 : Rule := ⟨"市、县（市、区）人民政府", "建立由文物、公安、应急管理、市场监管、海关等行政部门组成的联动工作机制", "加强文物保护工作", []⟩
theorem rule_c1b4f83ac9bc_5 (x : Record) :
    review check_c1b4f83ac9bc_5 x = .missing ↔ gap check_c1b4f83ac9bc_5 x :=
  missing_iff check_c1b4f83ac9bc_5 x
example : tests check_c1b4f83ac9bc_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十四条（节选）　市、县（市）、区人民政府应当加强月季主产区、月季产业园区基础设施建设，鼓励生产经营主体进入月季主产区、月季产业园区集聚发展。
并列两项任务
-/
def check_16e515d3cf45_14 : Rule := ⟨"市、县（市）、区人民政府", "加强月季主产区、月季产业园区基础设施建设", "鼓励生产经营主体进入月季主产区、月季产业园区集聚发展", []⟩
theorem rule_16e515d3cf45_14 (x : Record) :
    review check_16e515d3cf45_14 x = .missing ↔ gap check_16e515d3cf45_14 x :=
  missing_iff check_16e515d3cf45_14 x
example : tests check_16e515d3cf45_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十五条（节选）　市、县（市）、区人民政府应当完善月季市场体系建设，推动综合型花卉集中交易市场、电子交易平台的建设和运用，改善月季交易条件。
并列三项任务
-/
def check_16e515d3cf45_15 : Rule := ⟨"市、县（市）、区人民政府", "完善月季市场体系建设", "推动综合型花卉集中交易市场、电子交易平台的建设和运用", ["改善月季交易条件"]⟩
theorem rule_16e515d3cf45_15 (x : Record) :
    review check_16e515d3cf45_15 x = .missing ↔ gap check_16e515d3cf45_15 x :=
  missing_iff check_16e515d3cf45_15 x
example : tests check_16e515d3cf45_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十九条（节选）　市、县（市）、区人民政府应当加强对月季产业政策、土地、资金、项目等扶持，加大招商引资力度，培育特色产业集群，促进月季产业高质量发展。
并列四项任务
-/
def check_16e515d3cf45_19 : Rule := ⟨"市、县（市）、区人民政府", "加强对月季产业政策、土地、资金、项目等扶持", "加大招商引资力度", ["培育特色产业集群", "促进月季产业高质量发展"]⟩
theorem rule_16e515d3cf45_19 (x : Record) :
    review check_16e515d3cf45_19 x = .missing ↔ gap check_16e515d3cf45_19 x :=
  missing_iff check_16e515d3cf45_19 x
example : tests check_16e515d3cf45_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十条（节选）　市、县（市）、区市场监督管理等有关部门应当加强对月季注册商标、专利等的保护，依法查处侵犯月季知识产权、制售假冒伪劣月季产品等违法行为，维护市场秩序，保护消费者和月季生产经营主体的合法权益。
并列四项任务
-/
def check_16e515d3cf45_20 : Rule := ⟨"市、县（市）、区市场监督管理等有关部门", "加强对月季注册商标、专利等的保护", "依法查处侵犯月季知识产权、制售假冒伪劣月季产品等违法行为", ["维护市场秩序", "保护消费者和月季生产经营主体的合法权益"]⟩
theorem rule_16e515d3cf45_20 (x : Record) :
    review check_16e515d3cf45_20 x = .missing ↔ gap check_16e515d3cf45_20 x :=
  missing_iff check_16e515d3cf45_20 x
example : tests check_16e515d3cf45_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当加强月季产业专业人才队伍建设，完善月季产业人才培养、引进、激励政策，建立月季专家库。
并列三项任务
-/
def check_16e515d3cf45_21 : Rule := ⟨"市、县（市）、区人民政府", "加强月季产业专业人才队伍建设", "完善月季产业人才培养、引进、激励政策", ["建立月季专家库"]⟩
theorem rule_16e515d3cf45_21 (x : Record) :
    review check_16e515d3cf45_21 x = .missing ↔ gap check_16e515d3cf45_21 x :=
  missing_iff check_16e515d3cf45_21 x
example : tests check_16e515d3cf45_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十九条（节选）　市、县（市）、区人民政府应当组织水行政、林业、农业农村、生态环境、城市管理等部门依法采取补植增绿、岸坡整治、引水补源等措施，保护修复水生态系统。
并列两项任务
-/
def check_3ecf2e2ebba4_19 : Rule := ⟨"市、县（市）、区人民政府", "组织水行政、林业、农业农村、生态环境、城市管理等部门依法采取补植增绿、岸坡整治、引水补源等措施", "保护修复水生态系统", []⟩
theorem rule_3ecf2e2ebba4_19 (x : Record) :
    review check_3ecf2e2ebba4_19 x = .missing ↔ gap check_3ecf2e2ebba4_19 x :=
  missing_iff check_3ecf2e2ebba4_19 x
example : tests check_3ecf2e2ebba4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当加强对湿地、消落区的生态环境保护和修复，加强水土保持和地质灾害防治，采取水系连通、水源涵养与水土保持等治理修复措施，保障湿地、消落区的良好生态功能。
并列四项任务
-/
def check_3ecf2e2ebba4_21 : Rule := ⟨"市、县（市）、区人民政府", "加强对湿地、消落区的生态环境保护和修复", "加强水土保持和地质灾害防治", ["采取水系连通、水源涵养与水土保持等治理修复措施", "保障湿地、消落区的良好生态功能"]⟩
theorem rule_3ecf2e2ebba4_21 (x : Record) :
    review check_3ecf2e2ebba4_21 x = .missing ↔ gap check_3ecf2e2ebba4_21 x :=
  missing_iff check_3ecf2e2ebba4_21 x
example : tests check_3ecf2e2ebba4_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十九条（节选）　市、区城市管理部门应当做好中心城区河湖的环境卫生管理工作，加强对中心城区河湖管理范围内摆摊设点等经营活动和公共设施的管理。
并列两项任务
-/
def check_3ecf2e2ebba4_29 : Rule := ⟨"市、区城市管理部门", "做好中心城区河湖的环境卫生管理工作", "加强对中心城区河湖管理范围内摆摊设点等经营活动和公共设施的管理", []⟩
theorem rule_3ecf2e2ebba4_29 (x : Record) :
    review check_3ecf2e2ebba4_29 x = .missing ↔ gap check_3ecf2e2ebba4_29 x :=
  missing_iff check_3ecf2e2ebba4_29 x
example : tests check_3ecf2e2ebba4_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十九条（节选）　市、县（市、区）人民政府应当编制重点流域、河流、水库的水污染防治及水土保持规划，实施白河、唐河、淮河、湍河、赵河、灌河、潦河等流域及丹江、鸭河口等水库的综合整治。
并列两项任务
-/
def check_1626f539fee1_19 : Rule := ⟨"市、县（市、区）人民政府", "编制重点流域、河流、水库的水污染防治及水土保持规划", "实施白河、唐河、淮河、湍河、赵河、灌河、潦河等流域及丹江、鸭河口等水库的综合整治", []⟩
theorem rule_1626f539fee1_19 (x : Record) :
    review check_1626f539fee1_19 x = .missing ↔ gap check_1626f539fee1_19 x :=
  missing_iff check_1626f539fee1_19 x
example : tests check_1626f539fee1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强湿地保护与建设，开展退耕还湿、退养还滩、扩水增湿、生态补水等工作，改善湿地生态质量，维护湿地生态系统的完整性和稳定性，提升湿地生态系统功能。
并列五项任务
-/
def check_1626f539fee1_26 : Rule := ⟨"市、县（市、区）人民政府", "加强湿地保护与建设", "开展退耕还湿、退养还滩、扩水增湿、生态补水等工作", ["改善湿地生态质量", "维护湿地生态系统的完整性和稳定性", "提升湿地生态系统功能"]⟩
theorem rule_1626f539fee1_26 (x : Record) :
    review check_1626f539fee1_26 x = .missing ↔ gap check_1626f539fee1_26 x :=
  missing_iff check_1626f539fee1_26 x
example : tests check_1626f539fee1_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加强对本市生物多样性的调查和监测，建立生物多样性数据库，完善外来物种风险评价和应急处理制度。
并列三项任务
-/
def check_1626f539fee1_29 : Rule := ⟨"市、县（市、区）人民政府", "加强对本市生物多样性的调查和监测", "建立生物多样性数据库", ["完善外来物种风险评价和应急处理制度"]⟩
theorem rule_1626f539fee1_29 (x : Record) :
    review check_1626f539fee1_29 x = .missing ↔ gap check_1626f539fee1_29 x :=
  missing_iff check_1626f539fee1_29 x
example : tests check_1626f539fee1_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强城乡人居环境综合治理工作，完善公共服务设施，提高城乡人居环境质量。
并列三项任务
-/
def check_1626f539fee1_30 : Rule := ⟨"市、县（市、区）人民政府", "加强城乡人居环境综合治理工作", "完善公共服务设施", ["提高城乡人居环境质量"]⟩
theorem rule_1626f539fee1_30 (x : Record) :
    review check_1626f539fee1_30 x = .missing ↔ gap check_1626f539fee1_30 x :=
  missing_iff check_1626f539fee1_30 x
example : tests check_1626f539fee1_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强固体废物污染防治工作，加强固体废物分类收集、综合利用和无害化处理体系建设，鼓励多渠道投资建设固体废物综合处理系统。
并列三项任务
-/
def check_1626f539fee1_31 : Rule := ⟨"市、县（市、区）人民政府", "加强固体废物污染防治工作", "加强固体废物分类收集、综合利用和无害化处理体系建设", ["鼓励多渠道投资建设固体废物综合处理系统"]⟩
theorem rule_1626f539fee1_31 (x : Record) :
    review check_1626f539fee1_31 x = .missing ↔ gap check_1626f539fee1_31 x :=
  missing_iff check_1626f539fee1_31 x
example : tests check_1626f539fee1_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立健全餐厨垃圾资源化利用和无害化处理制度，实行餐厨垃圾统一收集、集中定点处理。
并列两项任务
-/
def check_1626f539fee1_32 : Rule := ⟨"市、县（市、区）人民政府", "建立健全餐厨垃圾资源化利用和无害化处理制度", "实行餐厨垃圾统一收集、集中定点处理", []⟩
theorem rule_1626f539fee1_32 (x : Record) :
    review check_1626f539fee1_32 x = .missing ↔ gap check_1626f539fee1_32 x :=
  missing_iff check_1626f539fee1_32 x
example : tests check_1626f539fee1_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当完善城乡建筑垃圾治理体系的建设，加强建筑垃圾再生资源的回收利用和无害化处置。
并列两项任务
-/
def check_1626f539fee1_33 : Rule := ⟨"市、县（市、区）人民政府", "完善城乡建筑垃圾治理体系的建设", "加强建筑垃圾再生资源的回收利用和无害化处置", []⟩
theorem rule_1626f539fee1_33 (x : Record) :
    review check_1626f539fee1_33 x = .missing ↔ gap check_1626f539fee1_33 x :=
  missing_iff check_1626f539fee1_33 x
example : tests check_1626f539fee1_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当建立生态环境风险防范体系和生态环境突发事件应急机制，制定生态环境突发事件应急预案，完善应急处置措施。
并列三项任务
-/
def check_1626f539fee1_36 : Rule := ⟨"市、县（市、区）人民政府", "建立生态环境风险防范体系和生态环境突发事件应急机制", "制定生态环境突发事件应急预案", ["完善应急处置措施"]⟩
theorem rule_1626f539fee1_36 (x : Record) :
    review check_1626f539fee1_36 x = .missing ↔ gap check_1626f539fee1_36 x :=
  missing_iff check_1626f539fee1_36 x
example : tests check_1626f539fee1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建立清洁生产信息通报机制，落实清洁生产审核，推广先进适用的清洁生产技术、工艺和装备。
并列三项任务
-/
def check_1626f539fee1_41 : Rule := ⟨"市、县（市、区）人民政府", "建立清洁生产信息通报机制", "落实清洁生产审核", ["推广先进适用的清洁生产技术、工艺和装备"]⟩
theorem rule_1626f539fee1_41 (x : Record) :
    review check_1626f539fee1_41 x = .missing ↔ gap check_1626f539fee1_41 x :=
  missing_iff check_1626f539fee1_41 x
example : tests check_1626f539fee1_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当优化运输结构，建设现代化综合交通运输体系，鼓励和支持铁路、水路运输，完善综合运输网络，提高运输组织水平。
并列五项任务
-/
def check_1626f539fee1_42 : Rule := ⟨"市、县（市、区）人民政府", "优化运输结构", "建设现代化综合交通运输体系", ["鼓励和支持铁路、水路运输", "完善综合运输网络", "提高运输组织水平"]⟩
theorem rule_1626f539fee1_42 (x : Record) :
    review check_1626f539fee1_42 x = .missing ↔ gap check_1626f539fee1_42 x :=
  missing_iff check_1626f539fee1_42 x
example : tests check_1626f539fee1_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当探索利用市场化机制推进生态环境保护，培育发展环境治理和生态保护市场主体，建立第三方治理机制；
并列三项任务
-/
def check_1626f539fee1_43 : Rule := ⟨"市、县（市、区）人民政府", "探索利用市场化机制推进生态环境保护", "培育发展环境治理和生态保护市场主体", ["建立第三方治理机制"]⟩
theorem rule_1626f539fee1_43 (x : Record) :
    review check_1626f539fee1_43 x = .missing ↔ gap check_1626f539fee1_43 x :=
  missing_iff check_1626f539fee1_43 x
example : tests check_1626f539fee1_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当推动绿色建筑发展和建造方式创新，鼓励和支持城镇新建建筑按照绿色建筑标准规划、设计、建设和使用；
并列两项任务
-/
def check_1626f539fee1_47 : Rule := ⟨"市、县（市、区）人民政府", "推动绿色建筑发展和建造方式创新", "鼓励和支持城镇新建建筑按照绿色建筑标准规划、设计、建设和使用", []⟩
theorem rule_1626f539fee1_47 (x : Record) :
    review check_1626f539fee1_47 x = .missing ↔ gap check_1626f539fee1_47 x :=
  missing_iff check_1626f539fee1_47 x
example : tests check_1626f539fee1_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当加强生态文明宣传，普及生态文明知识，倡导生态文明行为，提高全社会生态文明意识。
并列四项任务
-/
def check_1626f539fee1_49 : Rule := ⟨"市、县（市、区）人民政府", "加强生态文明宣传", "普及生态文明知识", ["倡导生态文明行为", "提高全社会生态文明意识"]⟩
theorem rule_1626f539fee1_49 (x : Record) :
    review check_1626f539fee1_49 x = .missing ↔ gap check_1626f539fee1_49 x :=
  missing_iff check_1626f539fee1_49 x
example : tests check_1626f539fee1_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当建立健全生态文明建设组织协调机制，统筹协调解决生态文明建设中的重大问题和跨部门、跨区域的重要事项。
并列两项任务
-/
def check_1626f539fee1_51 : Rule := ⟨"市、县（市、区）人民政府", "建立健全生态文明建设组织协调机制", "统筹协调解决生态文明建设中的重大问题和跨部门、跨区域的重要事项", []⟩
theorem rule_1626f539fee1_51 (x : Record) :
    review check_1626f539fee1_51 x = .missing ↔ gap check_1626f539fee1_51 x :=
  missing_iff check_1626f539fee1_51 x
example : tests check_1626f539fee1_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当建立生态文明建设公众参与制度，保障其知情权、参与权和监督权。
并列两项任务
-/
def check_1626f539fee1_55 : Rule := ⟨"市、县（市、区）人民政府", "建立生态文明建设公众参与制度", "保障其知情权、参与权和监督权", []⟩
theorem rule_1626f539fee1_55 (x : Record) :
    review check_1626f539fee1_55 x = .missing ↔ gap check_1626f539fee1_55 x :=
  missing_iff check_1626f539fee1_55 x
example : tests check_1626f539fee1_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十八条（节选）　监察机关、审判机关、检察机关、公安机关、审计机关、生态环境保护综合行政执法部门应当建立协调联动机制，完善信息共享、案件移送制度，依法查处损害生态环境的违法犯罪行为。
并列三项任务
-/
def check_1626f539fee1_58 : Rule := ⟨"监察机关、审判机关、检察机关、公安机关、审计机关、生态环境保护综合行政执法部门", "建立协调联动机制", "完善信息共享、案件移送制度", ["依法查处损害生态环境的违法犯罪行为"]⟩
theorem rule_1626f539fee1_58 (x : Record) :
    review check_1626f539fee1_58 x = .missing ↔ gap check_1626f539fee1_58 x :=
  missing_iff check_1626f539fee1_58 x
example : tests check_1626f539fee1_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第三十条（节选）　特种设备安全监督主管部门应当制定电梯应急预案，运用全市统一的电梯安全应急处置平台，组织、指挥、协调本市电梯应急救援工作。
并列三项任务
-/
def check_21708708c562_30 : Rule := ⟨"特种设备安全监督主管部门", "制定电梯应急预案", "运用全市统一的电梯安全应急处置平台", ["组织、指挥、协调本市电梯应急救援工作"]⟩
theorem rule_21708708c562_30 (x : Record) :
    review check_21708708c562_30 x = .missing ↔ gap check_21708708c562_30 x :=
  missing_iff check_21708708c562_30 x
example : tests check_21708708c562_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
