import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第九条（节选）　市、县级人民政府应当组织开展乡村旅游资源普查和发展状况调查，编制乡村旅游发展规划。
并列两项任务
-/
def check_3a90b009dca9_9 : Rule := ⟨"市、县级人民政府", "组织开展乡村旅游资源普查和发展状况调查", "编制乡村旅游发展规划", []⟩
theorem rule_3a90b009dca9_9 (x : Record) :
    review check_3a90b009dca9_9 x = .missing ↔ gap check_3a90b009dca9_9 x :=
  missing_iff check_3a90b009dca9_9 x
example : tests check_3a90b009dca9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十一条（节选）　市、县级人民政府应当支持本行政区域内的全国、省、市乡村旅游重点村镇发展，统筹推进生态环境、道路、通信、水电等乡村旅游基础设施建设，完善集散中心、服务驿站、加油站、厕所、停车场、公交车、充电桩、公共消防设施、指示标识等乡村旅游配套服务及设施。
并列三项任务
-/
def check_3a90b009dca9_11 : Rule := ⟨"市、县级人民政府", "支持本行政区域内的全国、省、市乡村旅游重点村镇发展", "统筹推进生态环境、道路、通信、水电等乡村旅游基础设施建设", ["完善集散中心、服务驿站、加油站、厕所、停车场、公交车、充电桩、公共消防设施、指示标识等乡村旅游配套服务及设施"]⟩
theorem rule_3a90b009dca9_11 (x : Record) :
    review check_3a90b009dca9_11 x = .missing ↔ gap check_3a90b009dca9_11 x :=
  missing_iff check_3a90b009dca9_11 x
example : tests check_3a90b009dca9_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十七条（节选）　市、县级旅游和文化主管部门应当制定民宿管理制度，开展民宿等级评定，建立准入、退出机制，推动民宿健康发展。
并列四项任务
-/
def check_3a90b009dca9_17 : Rule := ⟨"市、县级旅游和文化主管部门", "制定民宿管理制度", "开展民宿等级评定", ["建立准入、退出机制", "推动民宿健康发展"]⟩
theorem rule_3a90b009dca9_17 (x : Record) :
    review check_3a90b009dca9_17 x = .missing ↔ gap check_3a90b009dca9_17 x :=
  missing_iff check_3a90b009dca9_17 x
example : tests check_3a90b009dca9_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十条（节选）　市、县级人民政府旅游和文化主管部门应当鼓励和引导旅行社把乡村旅游纳入旅游线路，加大对乡村旅游从业人员的培训力度。
并列两项任务
-/
def check_3a90b009dca9_30 : Rule := ⟨"市、县级人民政府旅游和文化主管部门", "鼓励和引导旅行社把乡村旅游纳入旅游线路", "加大对乡村旅游从业人员的培训力度", []⟩
theorem rule_3a90b009dca9_30 (x : Record) :
    review check_3a90b009dca9_30 x = .missing ↔ gap check_3a90b009dca9_30 x :=
  missing_iff check_3a90b009dca9_30 x
example : tests check_3a90b009dca9_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十一条（节选）　市、县级人民政府应当加强对本行政区域乡村旅游业监督管理的统筹协调，建立健全旅游综合协调、案件联合查办、投诉统一受理等综合监督管理机制，统筹乡村旅游市场秩序整治工作。
并列三项任务
-/
def check_3a90b009dca9_31 : Rule := ⟨"市、县级人民政府", "加强对本行政区域乡村旅游业监督管理的统筹协调", "建立健全旅游综合协调、案件联合查办、投诉统一受理等综合监督管理机制", ["统筹乡村旅游市场秩序整治工作"]⟩
theorem rule_3a90b009dca9_31 (x : Record) :
    review check_3a90b009dca9_31 x = .missing ↔ gap check_3a90b009dca9_31 x :=
  missing_iff check_3a90b009dca9_31 x
example : tests check_3a90b009dca9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十二条（节选）　市、县级人民政府旅游和文化主管部门应当加强乡村旅游市场诚信体系建设，建立和完善乡村旅游相关企业、从业人员的诚信记录及违法信息共享机制。
并列两项任务
-/
def check_3a90b009dca9_32 : Rule := ⟨"市、县级人民政府旅游和文化主管部门", "加强乡村旅游市场诚信体系建设", "建立和完善乡村旅游相关企业、从业人员的诚信记录及违法信息共享机制", []⟩
theorem rule_3a90b009dca9_32 (x : Record) :
    review check_3a90b009dca9_32 x = .missing ↔ gap check_3a90b009dca9_32 x :=
  missing_iff check_3a90b009dca9_32 x
example : tests check_3a90b009dca9_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十三条（节选）　市、县级人民政府相关部门应当加强旅游安全工作，依法履行旅游安全监管职责。
并列两项任务
-/
def check_3a90b009dca9_33 : Rule := ⟨"市、县级人民政府相关部门", "加强旅游安全工作", "依法履行旅游安全监管职责", []⟩
theorem rule_3a90b009dca9_33 (x : Record) :
    review check_3a90b009dca9_33 x = .missing ↔ gap check_3a90b009dca9_33 x :=
  missing_iff check_3a90b009dca9_33 x
example : tests check_3a90b009dca9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第十七条（节选）　市、县级人民政府农业农村部门、林业和草原部门应当开展农用地土壤污染防治宣传和技术培训，指导农业生产者合理使用农业投入品，推广测土配方施肥和农用薄膜减量措施，提高耕地质量，保护和改善土壤环境。
并列五项任务
-/
def check_4d5eaad957ba_17 : Rule := ⟨"市、县级人民政府农业农村部门、林业和草原部门", "开展农用地土壤污染防治宣传和技术培训", "指导农业生产者合理使用农业投入品", ["推广测土配方施肥和农用薄膜减量措施", "提高耕地质量", "保护和改善土壤环境"]⟩
theorem rule_4d5eaad957ba_17 (x : Record) :
    review check_4d5eaad957ba_17 x = .missing ↔ gap check_4d5eaad957ba_17 x :=
  missing_iff check_4d5eaad957ba_17 x
example : tests check_4d5eaad957ba_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十八条（节选）　市、县级人民政府及其有关部门应当支持土壤污染防治科学技术研究开发、成果转化和推广应用，鼓励土壤污染监测、风险识别、风险管控和修复等方面先进生态环境技术的引进与应用。
并列两项任务
-/
def check_4d5eaad957ba_28 : Rule := ⟨"市、县级人民政府及其有关部门", "支持土壤污染防治科学技术研究开发、成果转化和推广应用", "鼓励土壤污染监测、风险识别、风险管控和修复等方面先进生态环境技术的引进与应用", []⟩
theorem rule_4d5eaad957ba_28 (x : Record) :
    review check_4d5eaad957ba_28 x = .missing ↔ gap check_4d5eaad957ba_28 x :=
  missing_iff check_4d5eaad957ba_28 x
example : tests check_4d5eaad957ba_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第六条（节选）　市、县(市、区)人民政府应当组织编制本行政区域的供热应急预案，健全组织指挥系统和应急保障机制。
并列两项任务
-/
def check_8bd86154a2e1_6 : Rule := ⟨"市、县(市、区)人民政府", "组织编制本行政区域的供热应急预案", "健全组织指挥系统和应急保障机制", []⟩
theorem rule_8bd86154a2e1_6 (x : Record) :
    review check_8bd86154a2e1_6 x = .missing ↔ gap check_8bd86154a2e1_6 x :=
  missing_iff check_8bd86154a2e1_6 x
example : tests check_8bd86154a2e1_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十五条（节选）　人民检察院应当建立健全检调对接、检察听证制度，完善参与化解基层矛盾纠纷工作机制。
并列两项任务
-/
def check_c6a337a87b6d_25 : Rule := ⟨"人民检察院", "建立健全检调对接、检察听证制度", "完善参与化解基层矛盾纠纷工作机制", []⟩
theorem rule_c6a337a87b6d_25 (x : Record) :
    review check_c6a337a87b6d_25 x = .missing ↔ gap check_c6a337a87b6d_25 x :=
  missing_iff check_c6a337a87b6d_25 x
example : tests check_c6a337a87b6d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第三十四条（节选）　市、县级人民政府及其相关部门、人民法院、公安机关应当加强人民法庭、公安派出所、司法所以及人民调解组织、法官服务站点、社区警务室等建设，完善一村一法官、一村一民警、一村一法律顾问等工作机制，充分发挥在基层矛盾纠纷排查化解中的作用。
并列三项任务
-/
def check_c6a337a87b6d_34 : Rule := ⟨"市、县级人民政府及其相关部门、人民法院、公安机关", "加强人民法庭、公安派出所、司法所以及人民调解组织、法官服务站点、社区警务室等建设", "完善一村一法官、一村一民警、一村一法律顾问等工作机制", ["充分发挥在基层矛盾纠纷排查化解中的作用"]⟩
theorem rule_c6a337a87b6d_34 (x : Record) :
    review check_c6a337a87b6d_34 x = .missing ↔ gap check_c6a337a87b6d_34 x :=
  missing_iff check_c6a337a87b6d_34 x
example : tests check_c6a337a87b6d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十八条（节选）　市、县（市、区）人民政府应当统筹规划城市建设，鼓励推行清洁取暖方式。
并列两项任务
-/
def check_6aecc2db863b_18 : Rule := ⟨"市、县（市、区）人民政府", "统筹规划城市建设", "鼓励推行清洁取暖方式", []⟩
theorem rule_6aecc2db863b_18 (x : Record) :
    review check_6aecc2db863b_18 x = .missing ↔ gap check_6aecc2db863b_18 x :=
  missing_iff check_6aecc2db863b_18 x
example : tests check_6aecc2db863b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第五条（节选）　市邮政管理机构应当制定快递业发展规划，促进快递业健康发展。
并列两项任务
-/
def check_ac6330a8d3fd_5 : Rule := ⟨"市邮政管理机构", "制定快递业发展规划", "促进快递业健康发展", []⟩
theorem rule_ac6330a8d3fd_5 (x : Record) :
    review check_ac6330a8d3fd_5 x = .missing ↔ gap check_ac6330a8d3fd_5 x :=
  missing_iff check_ac6330a8d3fd_5 x
example : tests check_ac6330a8d3fd_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第十条（节选）　市、县级人民政府应当落实和完善综合性支持政策，推进快递包装绿色化、减量化、可循环。
并列两项任务
-/
def check_ac6330a8d3fd_10 : Rule := ⟨"市、县级人民政府", "落实和完善综合性支持政策", "推进快递包装绿色化、减量化、可循环", []⟩
theorem rule_ac6330a8d3fd_10 (x : Record) :
    review check_ac6330a8d3fd_10 x = .missing ↔ gap check_ac6330a8d3fd_10 x :=
  missing_iff check_ac6330a8d3fd_10 x
example : tests check_ac6330a8d3fd_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第四条（节选）　各村民委员会、居民委员会应当加强文明行为的宣传引导，协助做好文明行为促进工作。
并列两项任务
-/
def check_f63ef00251ed_4 : Rule := ⟨"各村民委员会、居民委员会", "加强文明行为的宣传引导", "协助做好文明行为促进工作", []⟩
theorem rule_f63ef00251ed_4 (x : Record) :
    review check_f63ef00251ed_4 x = .missing ↔ gap check_f63ef00251ed_4 x :=
  missing_iff check_f63ef00251ed_4 x
example : tests check_f63ef00251ed_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第二十二条（节选）　市、县（市、区）人民政府及有关部门应当加强诚信体系建设，引导经营者文明经营。
并列两项任务
-/
def check_f63ef00251ed_22 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强诚信体系建设", "引导经营者文明经营", []⟩
theorem rule_f63ef00251ed_22 (x : Record) :
    review check_f63ef00251ed_22 x = .missing ↔ gap check_f63ef00251ed_22 x :=
  missing_iff check_f63ef00251ed_22 x
example : tests check_f63ef00251ed_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第七条（节选）　旅游者、旅游经营者、旅游从业人员和为旅游者提供服务人员应当遵守文明旅游行为规范，保护旅游资源、爱护生态环境、维护旅游秩序。
并列两项任务
-/
def check_6c421be4ed2c_7 : Rule := ⟨"旅游者、旅游经营者、旅游从业人员和为旅游者提供服务人员", "遵守文明旅游行为规范", "保护旅游资源、爱护生态环境、维护旅游秩序", []⟩
theorem rule_6c421be4ed2c_7 (x : Record) :
    review check_6c421be4ed2c_7 x = .missing ↔ gap check_6c421be4ed2c_7 x :=
  missing_iff check_6c421be4ed2c_7 x
example : tests check_6c421be4ed2c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第三十条（节选）　旅游经营者应当定期检查维护设施设备，制定突发事件应急预案并组织演练。
并列两项任务
-/
def check_6c421be4ed2c_30 : Rule := ⟨"旅游经营者", "定期检查维护设施设备", "制定突发事件应急预案并组织演练", []⟩
theorem rule_6c421be4ed2c_30 (x : Record) :
    review check_6c421be4ed2c_30 x = .missing ↔ gap check_6c421be4ed2c_30 x :=
  missing_iff check_6c421be4ed2c_30 x
example : tests check_6c421be4ed2c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加大对公共停车场建设的投入，鼓励社会资本投资建设、经营停车场。
并列两项任务
-/
def check_7715a93d7ca0_14 : Rule := ⟨"市、县（市、区）人民政府", "加大对公共停车场建设的投入", "鼓励社会资本投资建设、经营停车场", []⟩
theorem rule_7715a93d7ca0_14 (x : Record) :
    review check_7715a93d7ca0_14 x = .missing ↔ gap check_7715a93d7ca0_14 x :=
  missing_iff check_7715a93d7ca0_14 x
example : tests check_7715a93d7ca0_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当鼓励和支持林草资源、河湖管理保护的科学研究、技术创新，推动科技成果转化，提高管理保护效能。
并列三项任务
-/
def check_b1d9a93b99b6_7 : Rule := ⟨"市、县级人民政府及其有关部门", "鼓励和支持林草资源、河湖管理保护的科学研究、技术创新", "推动科技成果转化", ["提高管理保护效能"]⟩
theorem rule_b1d9a93b99b6_7 (x : Record) :
    review check_b1d9a93b99b6_7 x = .missing ↔ gap check_b1d9a93b99b6_7 x :=
  missing_iff check_b1d9a93b99b6_7 x
example : tests check_b1d9a93b99b6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十七条（节选）　市、县级人民政府应当制定和完善促进节约用水的政策措施，推广节水技术、工艺、设备和产品，提高水的重复利用率，鼓励开发利用再生水。
并列四项任务
-/
def check_29d50d881d55_17 : Rule := ⟨"市、县级人民政府", "制定和完善促进节约用水的政策措施", "推广节水技术、工艺、设备和产品", ["提高水的重复利用率", "鼓励开发利用再生水"]⟩
theorem rule_29d50d881d55_17 (x : Record) :
    review check_29d50d881d55_17 x = .missing ↔ gap check_29d50d881d55_17 x :=
  missing_iff check_29d50d881d55_17 x
example : tests check_29d50d881d55_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位和其他组织应当健全卫生管理制度，完善有关卫生设施，落实门前包卫生、包绿化、包秩序和门内卫生达标责任制，开展经常性的爱国卫生活动。
并列四项任务
-/
def check_aab4eb1745e5_13 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "健全卫生管理制度", "完善有关卫生设施", ["落实门前包卫生、包绿化、包秩序和门内卫生达标责任制", "开展经常性的爱国卫生活动"]⟩
theorem rule_aab4eb1745e5_13 (x : Record) :
    review check_aab4eb1745e5_13 x = .missing ↔ gap check_aab4eb1745e5_13 x :=
  missing_iff check_aab4eb1745e5_13 x
example : tests check_aab4eb1745e5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第二十一条（节选）　市社会信用主管部门应当制定并公布公共信用信息查询服务规范，明确信息查询权限和程序以及登记管理制度。
并列两项任务
-/
def check_c9bfc578c8ab_21 : Rule := ⟨"市社会信用主管部门", "制定并公布公共信用信息查询服务规范", "明确信息查询权限和程序以及登记管理制度", []⟩
theorem rule_c9bfc578c8ab_21 (x : Record) :
    review check_c9bfc578c8ab_21 x = .missing ↔ gap check_c9bfc578c8ab_21 x :=
  missing_iff check_c9bfc578c8ab_21 x
example : tests check_c9bfc578c8ab_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第二十二条（节选）　市、县级人民政府应当统筹规划、建设污水利用基础设施，促进污水资源化利用。
并列两项任务
-/
def check_3a026e843f07_22 : Rule := ⟨"市、县级人民政府", "统筹规划、建设污水利用基础设施", "促进污水资源化利用", []⟩
theorem rule_3a026e843f07_22 (x : Record) :
    review check_3a026e843f07_22 x = .missing ↔ gap check_3a026e843f07_22 x :=
  missing_iff check_3a026e843f07_22 x
example : tests check_3a026e843f07_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当加强非物质文化遗产的宣传、展示、演示工作，提高全社会保护非物质文化遗产的意识。
并列两项任务
-/
def check_e1996166b936_7 : Rule := ⟨"市、县级人民政府及其有关部门", "加强非物质文化遗产的宣传、展示、演示工作", "提高全社会保护非物质文化遗产的意识", []⟩
theorem rule_e1996166b936_7 (x : Record) :
    review check_e1996166b936_7 x = .missing ↔ gap check_e1996166b936_7 x :=
  missing_iff check_e1996166b936_7 x
example : tests check_e1996166b936_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第十四条（节选）　市、县级人民政府旅游和文化主管部门应当加强非物质文化遗产保护与利用工作队伍建设，引进和培养非物质文化遗产保护、研究、传承等专门人才。
并列两项任务
-/
def check_e1996166b936_14 : Rule := ⟨"市、县级人民政府旅游和文化主管部门", "加强非物质文化遗产保护与利用工作队伍建设", "引进和培养非物质文化遗产保护、研究、传承等专门人才", []⟩
theorem rule_e1996166b936_14 (x : Record) :
    review check_e1996166b936_14 x = .missing ↔ gap check_e1996166b936_14 x :=
  missing_iff check_e1996166b936_14 x
example : tests check_e1996166b936_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
