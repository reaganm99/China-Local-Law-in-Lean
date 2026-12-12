import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第八条（节选）　市、县（区）人民政府应当统筹使用就业创业专项资金、高技能人才队伍建设经费等财政资金，支持产业工人服务工作。
并列两项任务
-/
def check_9dd47e6b6c41_8 : Rule := ⟨"市、县（区）人民政府", "统筹使用就业创业专项资金、高技能人才队伍建设经费等财政资金", "支持产业工人服务工作", []⟩
theorem rule_9dd47e6b6c41_8 (x : Record) :
    review check_9dd47e6b6c41_8 x = .missing ↔ gap check_9dd47e6b6c41_8 x :=
  missing_iff check_9dd47e6b6c41_8 x
example : tests check_9dd47e6b6c41_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四十三条（节选）　市、县物业管理行政主管部门应当建立物业服务质量考评制度，实施对物业服务企业的动态监管。
并列两项任务
-/
def check_9df7081475d8_43 : Rule := ⟨"市、县物业管理行政主管部门", "建立物业服务质量考评制度", "实施对物业服务企业的动态监管", []⟩
theorem rule_9df7081475d8_43 (x : Record) :
    review check_9df7081475d8_43 x = .missing ↔ gap check_9df7081475d8_43 x :=
  missing_iff check_9df7081475d8_43 x
example : tests check_9df7081475d8_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第六十六条（节选）　物业服务企业应当加强对业主住宅装饰装修活动的巡查，及时制止违规装修行为；
并列两项任务
-/
def check_9df7081475d8_66 : Rule := ⟨"物业服务企业", "加强对业主住宅装饰装修活动的巡查", "及时制止违规装修行为", []⟩
theorem rule_9df7081475d8_66 (x : Record) :
    review check_9df7081475d8_66 x = .missing ↔ gap check_9df7081475d8_66 x :=
  missing_iff check_9df7081475d8_66 x
example : tests check_9df7081475d8_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第三十七条（节选）　市、县（区）人民政府应当制定相关政策措施，扶持农村公路运营。
并列两项任务
-/
def check_0bdce701464a_37 : Rule := ⟨"市、县（区）人民政府", "制定相关政策措施", "扶持农村公路运营", []⟩
theorem rule_0bdce701464a_37 (x : Record) :
    review check_0bdce701464a_37 x = .missing ↔ gap check_0bdce701464a_37 x :=
  missing_iff check_0bdce701464a_37 x
example : tests check_0bdce701464a_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第五条（节选）　市、县（区）人民政府应当加强对农村水体管护工作的组织领导，推进农村水体管护跨部门协作，统筹解决农村水体管护工作中的重大问题。
并列三项任务
-/
def check_29418b13b1a1_5 : Rule := ⟨"市、县（区）人民政府", "加强对农村水体管护工作的组织领导", "推进农村水体管护跨部门协作", ["统筹解决农村水体管护工作中的重大问题"]⟩
theorem rule_29418b13b1a1_5 (x : Record) :
    review check_29418b13b1a1_5 x = .missing ↔ gap check_29418b13b1a1_5 x :=
  missing_iff check_29418b13b1a1_5 x
example : tests check_29418b13b1a1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第七条（节选）　市人民政府应当制定农村水体管护资金保障办法，明确各级财政的投入责任、资金使用范围和监督管理机制等内容。
并列两项任务
-/
def check_29418b13b1a1_7 : Rule := ⟨"市人民政府", "制定农村水体管护资金保障办法", "明确各级财政的投入责任、资金使用范围和监督管理机制等内容", []⟩
theorem rule_29418b13b1a1_7 (x : Record) :
    review check_29418b13b1a1_7 x = .missing ↔ gap check_29418b13b1a1_7 x :=
  missing_iff check_29418b13b1a1_7 x
example : tests check_29418b13b1a1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第二十条（节选）　水行政主管部门、农业农村部门应当加强农村水体小型水闸、泵站等基础设施建设，保障生态用水和水体管护需要。
并列两项任务
-/
def check_29418b13b1a1_20 : Rule := ⟨"水行政主管部门、农业农村部门", "加强农村水体小型水闸、泵站等基础设施建设", "保障生态用水和水体管护需要", []⟩
theorem rule_29418b13b1a1_20 (x : Record) :
    review check_29418b13b1a1_20 x = .missing ↔ gap check_29418b13b1a1_20 x :=
  missing_iff check_29418b13b1a1_20 x
example : tests check_29418b13b1a1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第五条（节选）　市、县（区）人民政府应当制定扶持政策，促进农贸市场的建设、管理和发展。
并列两项任务
-/
def check_713f456be461_5 : Rule := ⟨"市、县（区）人民政府", "制定扶持政策", "促进农贸市场的建设、管理和发展", []⟩
theorem rule_713f456be461_5 (x : Record) :
    review check_713f456be461_5 x = .missing ↔ gap check_713f456be461_5 x :=
  missing_iff check_713f456be461_5 x
example : tests check_713f456be461_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第二十五条（节选）　市、有关县（区）人民政府应当建立古黄河、马陵河、西民便河水环境保护的部门联动和执法协作机制，组织开展专项执法行动。
并列两项任务
-/
def check_5dc8c9ed18b2_25 : Rule := ⟨"市、有关县（区）人民政府", "建立古黄河、马陵河、西民便河水环境保护的部门联动和执法协作机制", "组织开展专项执法行动", []⟩
theorem rule_5dc8c9ed18b2_25 (x : Record) :
    review check_5dc8c9ed18b2_25 x = .missing ↔ gap check_5dc8c9ed18b2_25 x :=
  missing_iff check_5dc8c9ed18b2_25 x
example : tests check_5dc8c9ed18b2_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第四条（节选）　市、县（区）人民政府应当加强对管线管理工作的领导，建立综合协调机制，统筹解决管线管理工作中的重大问题。
并列三项任务
-/
def check_2321b96cf4fd_4 : Rule := ⟨"市、县（区）人民政府", "加强对管线管理工作的领导", "建立综合协调机制", ["统筹解决管线管理工作中的重大问题"]⟩
theorem rule_2321b96cf4fd_4 (x : Record) :
    review check_2321b96cf4fd_4 x = .missing ↔ gap check_2321b96cf4fd_4 x :=
  missing_iff check_2321b96cf4fd_4 x
example : tests check_2321b96cf4fd_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第六条（节选）　管线行业主管部门应当加强对管线产权单位、管理单位的行业监管，组织实施管线安全专项检查和日常督查工作。
并列两项任务
-/
def check_2321b96cf4fd_6 : Rule := ⟨"管线行业主管部门", "加强对管线产权单位、管理单位的行业监管", "组织实施管线安全专项检查和日常督查工作", []⟩
theorem rule_2321b96cf4fd_6 (x : Record) :
    review check_2321b96cf4fd_6 x = .missing ↔ gap check_2321b96cf4fd_6 x :=
  missing_iff check_2321b96cf4fd_6 x
example : tests check_2321b96cf4fd_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三十二条（节选）　市、县（区）人民政府应当编制和组织实施管线安全应急处置综合预案，组织相关部门开展管线安全执法检查和专项整治。
并列两项任务
-/
def check_2321b96cf4fd_32 : Rule := ⟨"市、县（区）人民政府", "编制和组织实施管线安全应急处置综合预案", "组织相关部门开展管线安全执法检查和专项整治", []⟩
theorem rule_2321b96cf4fd_32 (x : Record) :
    review check_2321b96cf4fd_32 x = .missing ↔ gap check_2321b96cf4fd_32 x :=
  missing_iff check_2321b96cf4fd_32 x
example : tests check_2321b96cf4fd_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三十七条（节选）　综合管廊运营管理单位应当统筹安排管线产权单位、管理单位日常维护管理，配合和协助管线产权单位、管理单位开展巡查、养护、更换和专业维修。
并列两项任务
-/
def check_2321b96cf4fd_37 : Rule := ⟨"综合管廊运营管理单位", "统筹安排管线产权单位、管理单位日常维护管理", "配合和协助管线产权单位、管理单位开展巡查、养护、更换和专业维修", []⟩
theorem rule_2321b96cf4fd_37 (x : Record) :
    review check_2321b96cf4fd_37 x = .missing ↔ gap check_2321b96cf4fd_37 x :=
  missing_iff check_2321b96cf4fd_37 x
example : tests check_2321b96cf4fd_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第四十二条（节选）　市自然资源和规划主管部门应当制定统一的管线数据信息标准，建立管线信息共建共享、动态更新机制。
并列两项任务
-/
def check_2321b96cf4fd_42 : Rule := ⟨"市自然资源和规划主管部门", "制定统一的管线数据信息标准", "建立管线信息共建共享、动态更新机制", []⟩
theorem rule_2321b96cf4fd_42 (x : Record) :
    review check_2321b96cf4fd_42 x = .missing ↔ gap check_2321b96cf4fd_42 x :=
  missing_iff check_2321b96cf4fd_42 x
example : tests check_2321b96cf4fd_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第十九条（节选）　自然资源和规划、水利、交通运输、住房和城乡建设等部门应当加强大运河岸线管理，完善大运河沿线环境基础设施建设，改善和提升大运河水环境。
并列三项任务
-/
def check_d5a0f0e57234_19 : Rule := ⟨"自然资源和规划、水利、交通运输、住房和城乡建设等部门", "加强大运河岸线管理", "完善大运河沿线环境基础设施建设", ["改善和提升大运河水环境"]⟩
theorem rule_d5a0f0e57234_19 (x : Record) :
    review check_d5a0f0e57234_19 x = .missing ↔ gap check_d5a0f0e57234_19 x :=
  missing_iff check_d5a0f0e57234_19 x
example : tests check_d5a0f0e57234_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第三十条（节选）　市、县（区）人民政府应当加大对大运河文化遗产保护的资金投入，统筹利用各类财政资金、政府基金，创新投融资体制，支持开展符合规划导向和产业政策的传承和利用项目。
并列四项任务
-/
def check_d5a0f0e57234_30 : Rule := ⟨"市、县（区）人民政府", "加大对大运河文化遗产保护的资金投入", "统筹利用各类财政资金、政府基金", ["创新投融资体制", "支持开展符合规划导向和产业政策的传承和利用项目"]⟩
theorem rule_d5a0f0e57234_30 (x : Record) :
    review check_d5a0f0e57234_30 x = .missing ↔ gap check_d5a0f0e57234_30 x :=
  missing_iff check_d5a0f0e57234_30 x
example : tests check_d5a0f0e57234_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二十四条（节选）　保险机构应当建立生产安全事故预防服务制度，指导生产经营单位开展安全风险辨识评估、事故隐患排查、安全管理培训等事故预防工作，建立事故快速理赔及预赔付等机制。
并列三项任务
-/
def check_e7605cb52c4c_24 : Rule := ⟨"保险机构", "建立生产安全事故预防服务制度", "指导生产经营单位开展安全风险辨识评估、事故隐患排查、安全管理培训等事故预防工作", ["建立事故快速理赔及预赔付等机制"]⟩
theorem rule_e7605cb52c4c_24 (x : Record) :
    review check_e7605cb52c4c_24 x = .missing ↔ gap check_e7605cb52c4c_24 x :=
  missing_iff check_e7605cb52c4c_24 x
example : tests check_e7605cb52c4c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四十三条（节选）　市、县（区）人民政府应当统筹推进安全生产信息化建设，建立健全安全生产监督管理信息系统，实行在线监管、远程监管、移动监管和智能预警等非现场监管。
并列三项任务
-/
def check_e7605cb52c4c_43 : Rule := ⟨"市、县（区）人民政府", "统筹推进安全生产信息化建设", "建立健全安全生产监督管理信息系统", ["实行在线监管、远程监管、移动监管和智能预警等非现场监管"]⟩
theorem rule_e7605cb52c4c_43 (x : Record) :
    review check_e7605cb52c4c_43 x = .missing ↔ gap check_e7605cb52c4c_43 x :=
  missing_iff check_e7605cb52c4c_43 x
example : tests check_e7605cb52c4c_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四十七条（节选）　市、县（区）人民政府应当建立健全生产安全事故应急救援体系，组织有关部门制定应急救援预案，完善应急救援机制，保障应急救援工作经费和应急救援物资、装备的足额储备。
并列四项任务
-/
def check_e7605cb52c4c_47 : Rule := ⟨"市、县（区）人民政府", "建立健全生产安全事故应急救援体系", "组织有关部门制定应急救援预案", ["完善应急救援机制", "保障应急救援工作经费和应急救援物资、装备的足额储备"]⟩
theorem rule_e7605cb52c4c_47 (x : Record) :
    review check_e7605cb52c4c_47 x = .missing ↔ gap check_e7605cb52c4c_47 x :=
  missing_iff check_e7605cb52c4c_47 x
example : tests check_e7605cb52c4c_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第三十条（节选）　市、县（区）人民政府应当支持工业固体废物综合利用项目建设，促进工业固体废物综合利用产业园区化、规模化。
并列两项任务
-/
def check_ba91a7143633_30 : Rule := ⟨"市、县（区）人民政府", "支持工业固体废物综合利用项目建设", "促进工业固体废物综合利用产业园区化、规模化", []⟩
theorem rule_ba91a7143633_30 (x : Record) :
    review check_ba91a7143633_30 x = .missing ↔ gap check_ba91a7143633_30 x :=
  missing_iff check_ba91a7143633_30 x
example : tests check_ba91a7143633_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第二十三条（节选）　生态环境主管部门应当建立扬尘污染监控网络，定期公布扬尘污染防治信息；
并列两项任务
-/
def check_b1c05b6a9296_23 : Rule := ⟨"生态环境主管部门", "建立扬尘污染监控网络", "定期公布扬尘污染防治信息", []⟩
theorem rule_b1c05b6a9296_23 (x : Record) :
    review check_b1c05b6a9296_23 x = .missing ↔ gap check_b1c05b6a9296_23 x :=
  missing_iff check_b1c05b6a9296_23 x
example : tests check_b1c05b6a9296_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第四条（节选）　市、县（区）人民政府应当建立并实行旅游联席会议制度，统筹解决旅游业发展中的重大问题。
并列两项任务
-/
def check_7bd1d74e24e6_4 : Rule := ⟨"市、县（区）人民政府", "建立并实行旅游联席会议制度", "统筹解决旅游业发展中的重大问题", []⟩
theorem rule_7bd1d74e24e6_4 (x : Record) :
    review check_7bd1d74e24e6_4 x = .missing ↔ gap check_7bd1d74e24e6_4 x :=
  missing_iff check_7bd1d74e24e6_4 x
example : tests check_7bd1d74e24e6_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十七条（节选）　市、县（区）人民政府应当统筹使用相关涉农财政资金，培育发展休闲农业和乡村旅游，支持提升村容村貌，改善乡村旅游重点村道路、停车场、厕所、生活垃圾和污水处理等基础服务设施。
并列四项任务
-/
def check_7bd1d74e24e6_17 : Rule := ⟨"市、县（区）人民政府", "统筹使用相关涉农财政资金", "培育发展休闲农业和乡村旅游", ["支持提升村容村貌", "改善乡村旅游重点村道路、停车场、厕所、生活垃圾和污水处理等基础服务设施"]⟩
theorem rule_7bd1d74e24e6_17 (x : Record) :
    review check_7bd1d74e24e6_17 x = .missing ↔ gap check_7bd1d74e24e6_17 x :=
  missing_iff check_7bd1d74e24e6_17 x
example : tests check_7bd1d74e24e6_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立区域旅游合作机制，加强区域性客源互送、宣传推广、信息共享，推进区域旅游一体化。
并列三项任务
-/
def check_7bd1d74e24e6_22 : Rule := ⟨"市、县（区）人民政府", "建立区域旅游合作机制", "加强区域性客源互送、宣传推广、信息共享", ["推进区域旅游一体化"]⟩
theorem rule_7bd1d74e24e6_22 (x : Record) :
    review check_7bd1d74e24e6_22 x = .missing ↔ gap check_7bd1d74e24e6_22 x :=
  missing_iff check_7bd1d74e24e6_22 x
example : tests check_7bd1d74e24e6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十四条（节选）　市、县（区）人民政府应当制定优惠政策，促进宾馆、饭店、旅行社等旅游服务业的发展。
并列两项任务
-/
def check_7bd1d74e24e6_24 : Rule := ⟨"市、县（区）人民政府", "制定优惠政策", "促进宾馆、饭店、旅行社等旅游服务业的发展", []⟩
theorem rule_7bd1d74e24e6_24 (x : Record) :
    review check_7bd1d74e24e6_24 x = .missing ↔ gap check_7bd1d74e24e6_24 x :=
  missing_iff check_7bd1d74e24e6_24 x
example : tests check_7bd1d74e24e6_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立健全交通、信息、救援等旅游公共服务体系，完善旅游公共服务设施，提升旅游公共服务的质量和水平。
并列三项任务
-/
def check_7bd1d74e24e6_31 : Rule := ⟨"市、县（区）人民政府", "建立健全交通、信息、救援等旅游公共服务体系", "完善旅游公共服务设施", ["提升旅游公共服务的质量和水平"]⟩
theorem rule_7bd1d74e24e6_31 (x : Record) :
    review check_7bd1d74e24e6_31 x = .missing ↔ gap check_7bd1d74e24e6_31 x :=
  missing_iff check_7bd1d74e24e6_31 x
example : tests check_7bd1d74e24e6_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第三十四条（节选）　市、县（区）人民政府应当建立旅游信息共享与服务机制，完善旅游基础信息大数据平台，推进智慧旅游发展。
并列三项任务
-/
def check_7bd1d74e24e6_34 : Rule := ⟨"市、县（区）人民政府", "建立旅游信息共享与服务机制", "完善旅游基础信息大数据平台", ["推进智慧旅游发展"]⟩
theorem rule_7bd1d74e24e6_34 (x : Record) :
    review check_7bd1d74e24e6_34 x = .missing ↔ gap check_7bd1d74e24e6_34 x :=
  missing_iff check_7bd1d74e24e6_34 x
example : tests check_7bd1d74e24e6_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第四十四条（节选）　市旅游主管部门应当落实旅游惠民有关政策，设立多景区（点）通用旅游年卡，鼓励各景区（点）加入旅游年卡系统。
并列三项任务
-/
def check_7bd1d74e24e6_44 : Rule := ⟨"市旅游主管部门", "落实旅游惠民有关政策", "设立多景区（点）通用旅游年卡", ["鼓励各景区（点）加入旅游年卡系统"]⟩
theorem rule_7bd1d74e24e6_44 (x : Record) :
    review check_7bd1d74e24e6_44 x = .missing ↔ gap check_7bd1d74e24e6_44 x :=
  missing_iff check_7bd1d74e24e6_44 x
example : tests check_7bd1d74e24e6_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第三十四条（节选）　县（区）人民政府应当定期组织市场监管、消防监管、城市管理等部门开展联合执法，依法查处非法改装、违规充电等违法行为。
并列两项任务
-/
def check_f98c956b8467_34 : Rule := ⟨"县（区）人民政府", "定期组织市场监管、消防监管、城市管理等部门开展联合执法", "依法查处非法改装、违规充电等违法行为", []⟩
theorem rule_f98c956b8467_34 (x : Record) :
    review check_f98c956b8467_34 x = .missing ↔ gap check_f98c956b8467_34 x :=
  missing_iff check_f98c956b8467_34 x
example : tests check_f98c956b8467_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第十六条（节选）　市、县（区）人民政府应当建立生活垃圾源头减量工作机制，落实生活垃圾源头减量和资源化利用措施。
并列两项任务
-/
def check_3d363891cc18_16 : Rule := ⟨"市、县（区）人民政府", "建立生活垃圾源头减量工作机制", "落实生活垃圾源头减量和资源化利用措施", []⟩
theorem rule_3d363891cc18_16 (x : Record) :
    review check_3d363891cc18_16 x = .missing ↔ gap check_3d363891cc18_16 x :=
  missing_iff check_3d363891cc18_16 x
example : tests check_3d363891cc18_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当提升电子商务产业公共服务水平，支持中小微企业、个体工商户和个人应用电子商务、拓展业务领域，定期组织电子商务经营者参加业务培训、经验分享等活动。
并列三项任务
-/
def check_6b46de890ed9_10 : Rule := ⟨"市、县（区）人民政府及其有关部门", "提升电子商务产业公共服务水平", "支持中小微企业、个体工商户和个人应用电子商务、拓展业务领域", ["定期组织电子商务经营者参加业务培训、经验分享等活动"]⟩
theorem rule_6b46de890ed9_10 (x : Record) :
    review check_6b46de890ed9_10 x = .missing ↔ gap check_6b46de890ed9_10 x :=
  missing_iff check_6b46de890ed9_10 x
example : tests check_6b46de890ed9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门应当加强电子商务服务体系建设，支持软件服务、培育孵化、代运营、营销推广、数据服务、信息咨询、教育培训、知识产权、税务、会计、法律等专业化电子商务服务机构发展。
并列两项任务
-/
def check_6b46de890ed9_12 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强电子商务服务体系建设", "支持软件服务、培育孵化、代运营、营销推广、数据服务、信息咨询、教育培训、知识产权、税务、会计、法律等专业化电子商务服务机构发展", []⟩
theorem rule_6b46de890ed9_12 (x : Record) :
    review check_6b46de890ed9_12 x = .missing ↔ gap check_6b46de890ed9_12 x :=
  missing_iff check_6b46de890ed9_12 x
example : tests check_6b46de890ed9_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十四条（节选）　市、县（区）人民政府应当发挥产业投资引导基金作用，引导和鼓励创业投资机构、私募股权投资基金等依法投资电子商务产业。
并列两项任务
-/
def check_6b46de890ed9_14 : Rule := ⟨"市、县（区）人民政府", "发挥产业投资引导基金作用", "引导和鼓励创业投资机构、私募股权投资基金等依法投资电子商务产业", []⟩
theorem rule_6b46de890ed9_14 (x : Record) :
    review check_6b46de890ed9_14 x = .missing ↔ gap check_6b46de890ed9_14 x :=
  missing_iff check_6b46de890ed9_14 x
example : tests check_6b46de890ed9_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十六条（节选）　市、县（区）人民政府及其人力资源社会保障、教育、商务等部门应当加强电子商务人才队伍建设，完善人才培养、引进、使用、评价和激励机制。
并列两项任务
-/
def check_6b46de890ed9_16 : Rule := ⟨"市、县（区）人民政府及其人力资源社会保障、教育、商务等部门", "加强电子商务人才队伍建设", "完善人才培养、引进、使用、评价和激励机制", []⟩
theorem rule_6b46de890ed9_16 (x : Record) :
    review check_6b46de890ed9_16 x = .missing ↔ gap check_6b46de890ed9_16 x :=
  missing_iff check_6b46de890ed9_16 x
example : tests check_6b46de890ed9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当引导电子商务经营者开展绿色包装、仓储、运输，促进电子商务绿色发展。
并列两项任务
-/
def check_6b46de890ed9_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", "引导电子商务经营者开展绿色包装、仓储、运输", "促进电子商务绿色发展", []⟩
theorem rule_6b46de890ed9_18 (x : Record) :
    review check_6b46de890ed9_18 x = .missing ↔ gap check_6b46de890ed9_18 x :=
  missing_iff check_6b46de890ed9_18 x
example : tests check_6b46de890ed9_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第二十条（节选）　网信、公安、数据管理等部门应当加强对电子商务交易安全的技术保障，引导电子商务经营者建立健全网络和数据安全管理制度，采取必要的技术措施保障网络和数据安全。
并列三项任务
-/
def check_6b46de890ed9_20 : Rule := ⟨"网信、公安、数据管理等部门", "加强对电子商务交易安全的技术保障", "引导电子商务经营者建立健全网络和数据安全管理制度", ["采取必要的技术措施保障网络和数据安全"]⟩
theorem rule_6b46de890ed9_20 (x : Record) :
    review check_6b46de890ed9_20 x = .missing ↔ gap check_6b46de890ed9_20 x :=
  missing_iff check_6b46de890ed9_20 x
example : tests check_6b46de890ed9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第二十九条（节选）　市、县（区）人民政府及其农业农村、市场监督管理等部门应当推进本市地理标志产品技术标准体系建设，培育农村电子商务特色品牌，支持利用电子商务平台宣传和销售地理标志产品，促进农产品销售。
并列四项任务
-/
def check_6b46de890ed9_29 : Rule := ⟨"市、县（区）人民政府及其农业农村、市场监督管理等部门", "推进本市地理标志产品技术标准体系建设", "培育农村电子商务特色品牌", ["支持利用电子商务平台宣传和销售地理标志产品", "促进农产品销售"]⟩
theorem rule_6b46de890ed9_29 (x : Record) :
    review check_6b46de890ed9_29 x = .missing ↔ gap check_6b46de890ed9_29 x :=
  missing_iff check_6b46de890ed9_29 x
example : tests check_6b46de890ed9_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第三十条（节选）　市、县（区）人民政府及其工业和信息化、科技、商务等部门应当加强工业电子商务应用，推动智能化改造、数字化转型，促进制造企业与互联网平台、商贸流通企业产销对接。
并列三项任务
-/
def check_6b46de890ed9_30 : Rule := ⟨"市、县（区）人民政府及其工业和信息化、科技、商务等部门", "加强工业电子商务应用", "推动智能化改造、数字化转型", ["促进制造企业与互联网平台、商贸流通企业产销对接"]⟩
theorem rule_6b46de890ed9_30 (x : Record) :
    review check_6b46de890ed9_30 x = .missing ↔ gap check_6b46de890ed9_30 x :=
  missing_iff check_6b46de890ed9_30 x
example : tests check_6b46de890ed9_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第三十八条（节选）　电子商务经营者应当建立健全消费者投诉和举报机制，及时处理消费者反映的问题；
并列两项任务
-/
def check_6b46de890ed9_38 : Rule := ⟨"电子商务经营者", "建立健全消费者投诉和举报机制", "及时处理消费者反映的问题", []⟩
theorem rule_6b46de890ed9_38 (x : Record) :
    review check_6b46de890ed9_38 x = .missing ↔ gap check_6b46de890ed9_38 x :=
  missing_iff check_6b46de890ed9_38 x
example : tests check_6b46de890ed9_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第四十二条（节选）　市、县（区）人民政府及其有关部门、行业组织应当完善电子商务纠纷多元化解机制，推进矛盾纠纷多元化解平台建设，引导当事人通过和解、调解等方式化解纠纷。
并列三项任务
-/
def check_6b46de890ed9_42 : Rule := ⟨"市、县（区）人民政府及其有关部门、行业组织", "完善电子商务纠纷多元化解机制", "推进矛盾纠纷多元化解平台建设", ["引导当事人通过和解、调解等方式化解纠纷"]⟩
theorem rule_6b46de890ed9_42 (x : Record) :
    review check_6b46de890ed9_42 x = .missing ↔ gap check_6b46de890ed9_42 x :=
  missing_iff check_6b46de890ed9_42 x
example : tests check_6b46de890ed9_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第四条（节选）　市、县（区）人民政府应当加强对窨井盖安全管理工作的领导，推进窨井盖安全管理跨部门协作，统筹解决窨井盖安全管理工作中的重大问题。
并列三项任务
-/
def check_80136d626bf8_4 : Rule := ⟨"市、县（区）人民政府", "加强对窨井盖安全管理工作的领导", "推进窨井盖安全管理跨部门协作", ["统筹解决窨井盖安全管理工作中的重大问题"]⟩
theorem rule_80136d626bf8_4 (x : Record) :
    review check_80136d626bf8_4 x = .missing ↔ gap check_80136d626bf8_4 x :=
  missing_iff check_80136d626bf8_4 x
example : tests check_80136d626bf8_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第八条（节选）　市人民政府及其相关部门、相关开发区管理机构应当加强骆马湖水环境保护相关法律、法规和保护措施的宣传教育，引导公众参与骆马湖水环境保护。
并列两项任务
-/
def check_2c8c98e524ed_8 : Rule := ⟨"市人民政府及其相关部门、相关开发区管理机构", "加强骆马湖水环境保护相关法律、法规和保护措施的宣传教育", "引导公众参与骆马湖水环境保护", []⟩
theorem rule_2c8c98e524ed_8 (x : Record) :
    review check_2c8c98e524ed_8 x = .missing ↔ gap check_2c8c98e524ed_8 x :=
  missing_iff check_2c8c98e524ed_8 x
example : tests check_2c8c98e524ed_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
