import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第五条（节选）　市、县（市、区）人民政府应当制定怀化国际陆港建设的支持政策，建立健全市县联动发展、制度体制创新、绩效考核等工作机制，统筹协调推动各类要素和资源向怀化国际陆港集聚。
并列三项任务
-/
def check_c32f4876f2f3_5 : Rule := ⟨"市、县（市、区）人民政府", "制定怀化国际陆港建设的支持政策", "建立健全市县联动发展、制度体制创新、绩效考核等工作机制", ["统筹协调推动各类要素和资源向怀化国际陆港集聚"]⟩
theorem rule_c32f4876f2f3_5 (x : Record) :
    review check_c32f4876f2f3_5 x = .missing ↔ gap check_c32f4876f2f3_5 x :=
  missing_iff check_c32f4876f2f3_5 x
example : tests check_c32f4876f2f3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加快医疗卫生、教育、城市公共事业等领域改革，鼓励社会资本投资，推动建设更加完善的社会公共服务体系。
并列三项任务
-/
def check_c32f4876f2f3_18 : Rule := ⟨"市、县（市、区）人民政府", "加快医疗卫生、教育、城市公共事业等领域改革", "鼓励社会资本投资", ["推动建设更加完善的社会公共服务体系"]⟩
theorem rule_c32f4876f2f3_18 (x : Record) :
    review check_c32f4876f2f3_18 x = .missing ↔ gap check_c32f4876f2f3_18 x :=
  missing_iff check_c32f4876f2f3_18 x
example : tests check_c32f4876f2f3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文节选
第二条（节选）　住房和城乡建设主管部门应当制定并组织实施物业服务企业分级分类监管办法，落实信用管理措施。
并列两项任务
-/
def check_6ec543ecdfa1_2 : Rule := ⟨"住房和城乡建设主管部门", "制定并组织实施物业服务企业分级分类监管办法", "落实信用管理措施", []⟩
theorem rule_6ec543ecdfa1_2 (x : Record) :
    review check_6ec543ecdfa1_2 x = .missing ↔ gap check_6ec543ecdfa1_2 x :=
  missing_iff check_6ec543ecdfa1_2 x
example : tests check_6ec543ecdfa1_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文节选
第六条（节选）　物业服务人应当加强车辆停放管理，提高公共停车泊位使用效率。
并列两项任务
-/
def check_6ec543ecdfa1_6 : Rule := ⟨"物业服务人", "加强车辆停放管理", "提高公共停车泊位使用效率", []⟩
theorem rule_6ec543ecdfa1_6 (x : Record) :
    review check_6ec543ecdfa1_6 x = .missing ↔ gap check_6ec543ecdfa1_6 x :=
  missing_iff check_6ec543ecdfa1_6 x
example : tests check_6ec543ecdfa1_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第六条（节选）　市、柑橘主产区人民政府应当支持柑橘生产经营者通过土地租赁、股份合作等土地经营权流转方式，建设现代化高标准种植基地，加快水、电、路、网、水肥一体化、低空装备等基础设施建设和农机设备的完善更新。
并列三项任务
-/
def check_a863abc8dabb_6 : Rule := ⟨"市、柑橘主产区人民政府", "支持柑橘生产经营者通过土地租赁、股份合作等土地经营权流转方式", "建设现代化高标准种植基地", ["加快水、电、路、网、水肥一体化、低空装备等基础设施建设和农机设备的完善更新"]⟩
theorem rule_a863abc8dabb_6 (x : Record) :
    review check_a863abc8dabb_6 x = .missing ↔ gap check_a863abc8dabb_6 x :=
  missing_iff check_a863abc8dabb_6 x
example : tests check_a863abc8dabb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文节选
第二条（节选）　国家机关、人民团体、企事业单位、社会组织、村（居）民委员会应当加强殡葬改革宣传教育，引导群众积极开展移风易俗活动。
并列两项任务
-/
def check_433680f31ddc_2 : Rule := ⟨"国家机关、人民团体、企事业单位、社会组织、村（居）民委员会", "加强殡葬改革宣传教育", "引导群众积极开展移风易俗活动", []⟩
theorem rule_433680f31ddc_2 (x : Record) :
    review check_433680f31ddc_2 x = .missing ↔ gap check_433680f31ddc_2 x :=
  missing_iff check_433680f31ddc_2 x
example : tests check_433680f31ddc_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文节选
第六条（节选）　县（市、区）人民政府应当加强农村公益性墓地的建设管理，引导村民规范有序相对集中建坟。
并列两项任务
-/
def check_433680f31ddc_6 : Rule := ⟨"县（市、区）人民政府", "加强农村公益性墓地的建设管理", "引导村民规范有序相对集中建坟", []⟩
theorem rule_433680f31ddc_6 (x : Record) :
    review check_433680f31ddc_6 x = .missing ↔ gap check_433680f31ddc_6 x :=
  missing_iff check_433680f31ddc_6 x
example : tests check_433680f31ddc_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第五条（节选）　市、县（市、区）人民政府应当组织有关主管部门对辖区内民族民间医药资源进行定期普查和动态监测，建立民族民间医药资源数据库，建立健全濒危野生药用动植物保护利用机制。
并列三项任务
-/
def check_64dc73caf45f_5 : Rule := ⟨"市、县（市、区）人民政府", "组织有关主管部门对辖区内民族民间医药资源进行定期普查和动态监测", "建立民族民间医药资源数据库", ["建立健全濒危野生药用动植物保护利用机制"]⟩
theorem rule_64dc73caf45f_5 (x : Record) :
    review check_64dc73caf45f_5 x = .missing ↔ gap check_64dc73caf45f_5 x :=
  missing_iff check_64dc73caf45f_5 x
example : tests check_64dc73caf45f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第七条（节选）　市、县（市、区）人民政府应当培育、保护、推广道地民族民间药材，支持申报地理标志。
并列两项任务
-/
def check_64dc73caf45f_7 : Rule := ⟨"市、县（市、区）人民政府", "培育、保护、推广道地民族民间药材", "支持申报地理标志", []⟩
theorem rule_64dc73caf45f_7 (x : Record) :
    review check_64dc73caf45f_7 x = .missing ↔ gap check_64dc73caf45f_7 x :=
  missing_iff check_64dc73caf45f_7 x
example : tests check_64dc73caf45f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十七条（节选）　市、县（市、区）人民政府应当制定政策，支持民族民间医药项目申报，强化要素保障，优化发展环境，推动产业发展。
并列五项任务
-/
def check_64dc73caf45f_17 : Rule := ⟨"市、县（市、区）人民政府", "制定政策", "支持民族民间医药项目申报", ["强化要素保障", "优化发展环境", "推动产业发展"]⟩
theorem rule_64dc73caf45f_17 (x : Record) :
    review check_64dc73caf45f_17 x = .missing ↔ gap check_64dc73caf45f_17 x :=
  missing_iff check_64dc73caf45f_17 x
example : tests check_64dc73caf45f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文节选
第三条（节选）　市人民政府应当建立规划区域内控制性详细规划、重大建设项目修建性详细规划提级审查机制，强化区域相关专项规划编制协同管控工作。
并列两项任务
-/
def check_fc8c8d485acb_3 : Rule := ⟨"市人民政府", "建立规划区域内控制性详细规划、重大建设项目修建性详细规划提级审查机制", "强化区域相关专项规划编制协同管控工作", []⟩
theorem rule_fc8c8d485acb_3 (x : Record) :
    review check_fc8c8d485acb_3 x = .missing ↔ gap check_fc8c8d485acb_3 x :=
  missing_iff check_fc8c8d485acb_3 x
example : tests check_fc8c8d485acb_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
