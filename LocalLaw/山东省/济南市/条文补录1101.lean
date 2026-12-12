import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十二条（节选）　市、区县人民政府以及人民法院应当健全常态化企业破产府院联动机制，统筹协调解决企业破产处置工作中的重大问题。
并列两项任务
-/
def check_3f81740941e3_22 : Rule := ⟨"市、区县人民政府以及人民法院", "健全常态化企业破产府院联动机制", "统筹协调解决企业破产处置工作中的重大问题", []⟩
theorem rule_3f81740941e3_22 (x : Record) :
    review check_3f81740941e3_22 x = .missing ↔ gap check_3f81740941e3_22 x :=
  missing_iff check_3f81740941e3_22 x
example : tests check_3f81740941e3_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十六条（节选）　市、区县人民政府及其有关部门应当推进政务服务标准化，推进同一事项无差别受理、同标准办理。
并列两项任务
-/
def check_3f81740941e3_26 : Rule := ⟨"市、区县人民政府及其有关部门", "推进政务服务标准化", "推进同一事项无差别受理、同标准办理", []⟩
theorem rule_3f81740941e3_26 (x : Record) :
    review check_3f81740941e3_26 x = .missing ↔ gap check_3f81740941e3_26 x :=
  missing_iff check_3f81740941e3_26 x
example : tests check_3f81740941e3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十二条（节选）　口岸管理部门应当加强口岸收费目录清单管理，完善目录清单动态管理机制。
并列两项任务
-/
def check_3f81740941e3_32 : Rule := ⟨"口岸管理部门", "加强口岸收费目录清单管理", "完善目录清单动态管理机制", []⟩
theorem rule_3f81740941e3_32 (x : Record) :
    review check_3f81740941e3_32 x = .missing ↔ gap check_3f81740941e3_32 x :=
  missing_iff check_3f81740941e3_32 x
example : tests check_3f81740941e3_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十三条（节选）　不动产登记机构、住房城乡建设、税务等部门应当加强协作，实行不动产登记、交易、缴税一窗受理和并行办理。
并列两项任务
-/
def check_3f81740941e3_33 : Rule := ⟨"不动产登记机构、住房城乡建设、税务等部门", "加强协作", "实行不动产登记、交易、缴税一窗受理和并行办理", []⟩
theorem rule_3f81740941e3_33 (x : Record) :
    review check_3f81740941e3_33 x = .missing ↔ gap check_3f81740941e3_33 x :=
  missing_iff check_3f81740941e3_33 x
example : tests check_3f81740941e3_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四十八条（节选）　市、区县司法行政部门应当整合公共法律服务资源，推动现代科技与法律服务深度融合，健全覆盖城乡的公共法律服务网络，构建高效普惠的现代公共法律服务体系。
并列四项任务
-/
def check_3f81740941e3_48 : Rule := ⟨"市、区县司法行政部门", "整合公共法律服务资源", "推动现代科技与法律服务深度融合", ["健全覆盖城乡的公共法律服务网络", "构建高效普惠的现代公共法律服务体系"]⟩
theorem rule_3f81740941e3_48 (x : Record) :
    review check_3f81740941e3_48 x = .missing ↔ gap check_3f81740941e3_48 x :=
  missing_iff check_3f81740941e3_48 x
example : tests check_3f81740941e3_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十二条（节选）　市、区县人民政府应当加强生态文明建设，加大生态环境整治、修复和保护力度，改善生态环境质量，建设生态宜居典范城市。
并列四项任务
-/
def check_3f81740941e3_52 : Rule := ⟨"市、区县人民政府", "加强生态文明建设", "加大生态环境整治、修复和保护力度", ["改善生态环境质量", "建设生态宜居典范城市"]⟩
theorem rule_3f81740941e3_52 (x : Record) :
    review check_3f81740941e3_52 x = .missing ↔ gap check_3f81740941e3_52 x :=
  missing_iff check_3f81740941e3_52 x
example : tests check_3f81740941e3_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十四条（节选）　市、区县人民政府应当健全完善高层次引进人才配偶就业、子女入学保障制度，建立快速安置通道。
并列两项任务
-/
def check_3f81740941e3_54 : Rule := ⟨"市、区县人民政府", "健全完善高层次引进人才配偶就业、子女入学保障制度", "建立快速安置通道", []⟩
theorem rule_3f81740941e3_54 (x : Record) :
    review check_3f81740941e3_54 x = .missing ↔ gap check_3f81740941e3_54 x :=
  missing_iff check_3f81740941e3_54 x
example : tests check_3f81740941e3_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第五十六条（节选）　市、区县人民政府应当完善交通基础设施布局，推动区域交通一体化，构建外联内畅、立体便捷、智慧绿色的交通网络，提高道路通行能力，优化城市交通出行结构，推动绿色交通发展。
并列六项任务
-/
def check_3f81740941e3_56 : Rule := ⟨"市、区县人民政府", "完善交通基础设施布局", "推动区域交通一体化", ["构建外联内畅、立体便捷、智慧绿色的交通网络", "提高道路通行能力", "优化城市交通出行结构", "推动绿色交通发展"]⟩
theorem rule_3f81740941e3_56 (x : Record) :
    review check_3f81740941e3_56 x = .missing ↔ gap check_3f81740941e3_56 x :=
  missing_iff check_3f81740941e3_56 x
example : tests check_3f81740941e3_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十一条（节选）　市、区县人民政府应当鼓励企业增加研究开发和技术创新的投入，支持企业研究开发具有自主知识产权的新技术、新工艺、新产品，支持企业对引进技术进行消化、吸收和再创新。
并列三项任务
-/
def check_0a7fa5f7b162_11 : Rule := ⟨"市、区县人民政府", "鼓励企业增加研究开发和技术创新的投入", "支持企业研究开发具有自主知识产权的新技术、新工艺、新产品", ["支持企业对引进技术进行消化、吸收和再创新"]⟩
theorem rule_0a7fa5f7b162_11 (x : Record) :
    review check_0a7fa5f7b162_11 x = .missing ↔ gap check_0a7fa5f7b162_11 x :=
  missing_iff check_0a7fa5f7b162_11 x
example : tests check_0a7fa5f7b162_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十三条（节选）　市、区县人民政府应当组织有关部门根据国家产业政策，推动企业限期淘汰能耗高、污染严重、技术水平落后的产品、工艺和装备，引导企业开发和应用新技术、新工艺、新材料、新产品、新装备。
并列三项任务
-/
def check_0a7fa5f7b162_13 : Rule := ⟨"市、区县人民政府", "组织有关部门根据国家产业政策", "推动企业限期淘汰能耗高、污染严重、技术水平落后的产品、工艺和装备", ["引导企业开发和应用新技术、新工艺、新材料、新产品、新装备"]⟩
theorem rule_0a7fa5f7b162_13 (x : Record) :
    review check_0a7fa5f7b162_13 x = .missing ↔ gap check_0a7fa5f7b162_13 x :=
  missing_iff check_0a7fa5f7b162_13 x
example : tests check_0a7fa5f7b162_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十五条（节选）　市、区县工业和信息化部门应当建立技术改造重点项目库并实施动态管理和跟踪服务机制，引导土地、资本、技术、数据等要素投向，协调解决项目推进中遇到的困难和问题，推动企业加快实施技术改造。
并列四项任务
-/
def check_0a7fa5f7b162_15 : Rule := ⟨"市、区县工业和信息化部门", "建立技术改造重点项目库并实施动态管理和跟踪服务机制", "引导土地、资本、技术、数据等要素投向", ["协调解决项目推进中遇到的困难和问题", "推动企业加快实施技术改造"]⟩
theorem rule_0a7fa5f7b162_15 (x : Record) :
    review check_0a7fa5f7b162_15 x = .missing ↔ gap check_0a7fa5f7b162_15 x :=
  missing_iff check_0a7fa5f7b162_15 x
example : tests check_0a7fa5f7b162_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十二条（节选）　市、区县人民政府及其有关部门应当支持工业园区循环化改造，推动重点行业节能降碳。
并列两项任务
-/
def check_0a7fa5f7b162_22 : Rule := ⟨"市、区县人民政府及其有关部门", "支持工业园区循环化改造", "推动重点行业节能降碳", []⟩
theorem rule_0a7fa5f7b162_22 (x : Record) :
    review check_0a7fa5f7b162_22 x = .missing ↔ gap check_0a7fa5f7b162_22 x :=
  missing_iff check_0a7fa5f7b162_22 x
example : tests check_0a7fa5f7b162_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第十一条（节选）　残疾人康复行业组织应当加强行业自律和专业指导，规范服务行为，提高服务质量。
并列三项任务
-/
def check_1f90cda263ef_11 : Rule := ⟨"残疾人康复行业组织", "加强行业自律和专业指导", "规范服务行为", ["提高服务质量"]⟩
theorem rule_1f90cda263ef_11 (x : Record) :
    review check_1f90cda263ef_11 x = .missing ↔ gap check_1f90cda263ef_11 x :=
  missing_iff check_1f90cda263ef_11 x
example : tests check_1f90cda263ef_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第二十七条（节选）　市、区县人民政府应当完善残疾人法律救助工作机制，组织、协调残疾人法律救助工作。
并列两项任务
-/
def check_1f90cda263ef_27 : Rule := ⟨"市、区县人民政府", "完善残疾人法律救助工作机制", "组织、协调残疾人法律救助工作", []⟩
theorem rule_1f90cda263ef_27 (x : Record) :
    review check_1f90cda263ef_27 x = .missing ↔ gap check_1f90cda263ef_27 x :=
  missing_iff check_1f90cda263ef_27 x
example : tests check_1f90cda263ef_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第六条（节选）　行业主管部门和市场监督管理部门应当加强预付卡消费知识和相关法律、法规的宣传普及，提高消费者依法、理性维权的意识和能力；
并列两项任务
-/
def check_d69e5555fb81_6 : Rule := ⟨"行业主管部门和市场监督管理部门", "加强预付卡消费知识和相关法律、法规的宣传普及", "提高消费者依法、理性维权的意识和能力", []⟩
theorem rule_d69e5555fb81_6 (x : Record) :
    review check_d69e5555fb81_6 x = .missing ↔ gap check_d69e5555fb81_6 x :=
  missing_iff check_d69e5555fb81_6 x
example : tests check_d69e5555fb81_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第八条（节选）　行业协会、商会等组织应当加强行业自律，引导、督促经营者落实预付卡管理相关规定，配合行业主管部门依法处理消费纠纷，维护行业秩序与消费者合法权益。
并列四项任务
-/
def check_d69e5555fb81_8 : Rule := ⟨"行业协会、商会等组织", "加强行业自律", "引导、督促经营者落实预付卡管理相关规定", ["配合行业主管部门依法处理消费纠纷", "维护行业秩序与消费者合法权益"]⟩
theorem rule_d69e5555fb81_8 (x : Record) :
    review check_d69e5555fb81_8 x = .missing ↔ gap check_d69e5555fb81_8 x :=
  missing_iff check_d69e5555fb81_8 x
example : tests check_d69e5555fb81_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第五十一条（节选）　市、县（区）人民政府应当组织、鼓励、倡导对济南历史文化进行全方位、多层次的学术研究，宣传、推介济南历史文化名城丰富多彩的文化特色。
并列两项任务
-/
def check_bf198918c95b_51 : Rule := ⟨"市、县（区）人民政府", "组织、鼓励、倡导对济南历史文化进行全方位、多层次的学术研究", "宣传、推介济南历史文化名城丰富多彩的文化特色", []⟩
theorem rule_bf198918c95b_51 (x : Record) :
    review check_bf198918c95b_51 x = .missing ↔ gap check_bf198918c95b_51 x :=
  missing_iff check_bf198918c95b_51 x
example : tests check_bf198918c95b_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第十六条（节选）　市、有关区县名泉保护主管部门应当调查名泉分布情况，组织设立名泉标志；
并列两项任务
-/
def check_c423a8a4710f_16 : Rule := ⟨"市、有关区县名泉保护主管部门", "调查名泉分布情况", "组织设立名泉标志", []⟩
theorem rule_c423a8a4710f_16 (x : Record) :
    review check_c423a8a4710f_16 x = .missing ↔ gap check_c423a8a4710f_16 x :=
  missing_iff check_c423a8a4710f_16 x
example : tests check_c423a8a4710f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十八条（节选）　市、县人民政府应当加强对有关部门、单位和下级人民政府城乡规划执行工作的领导、协调、监督和考核，建立城乡规划执行责任制，促进城乡规划实施。
并列三项任务
-/
def check_e171b07aa5df_28 : Rule := ⟨"市、县人民政府", "加强对有关部门、单位和下级人民政府城乡规划执行工作的领导、协调、监督和考核", "建立城乡规划执行责任制", ["促进城乡规划实施"]⟩
theorem rule_e171b07aa5df_28 (x : Record) :
    review check_e171b07aa5df_28 x = .missing ↔ gap check_e171b07aa5df_28 x :=
  missing_iff check_e171b07aa5df_28 x
example : tests check_e171b07aa5df_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第二十二条（节选）　市和县、区人民政府应当建立城市供水安全和应急管理协调机制，保障城市供水安全。
并列两项任务
-/
def check_9af1d8333214_22 : Rule := ⟨"市和县、区人民政府", "建立城市供水安全和应急管理协调机制", "保障城市供水安全", []⟩
theorem rule_9af1d8333214_22 (x : Record) :
    review check_9af1d8333214_22 x = .missing ↔ gap check_9af1d8333214_22 x :=
  missing_iff check_9af1d8333214_22 x
example : tests check_9af1d8333214_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第五十二条（节选）　街道办事处、镇人民政府应当加强对本辖区城市市容维护工作的协调、检查，督促有关责任人履行维护城市市容责任。
并列两项任务
-/
def check_62465ef20e47_52 : Rule := ⟨"街道办事处、镇人民政府", "加强对本辖区城市市容维护工作的协调、检查", "督促有关责任人履行维护城市市容责任", []⟩
theorem rule_62465ef20e47_52 (x : Record) :
    review check_62465ef20e47_52 x = .missing ↔ gap check_62465ef20e47_52 x :=
  missing_iff check_62465ef20e47_52 x
example : tests check_62465ef20e47_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第八条（节选）　市、区县人民政府应当建立城市体检评估制度，完善城市体检评估指标体系，定期组织开展城市体检评估工作。
并列三项任务
-/
def check_ee104240cedd_8 : Rule := ⟨"市、区县人民政府", "建立城市体检评估制度", "完善城市体检评估指标体系", ["定期组织开展城市体检评估工作"]⟩
theorem rule_ee104240cedd_8 (x : Record) :
    review check_ee104240cedd_8 x = .missing ↔ gap check_ee104240cedd_8 x :=
  missing_iff check_ee104240cedd_8 x
example : tests check_ee104240cedd_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第十一条（节选）　市、区县人民政府应当建立城市更新项目库，实行常态申报、项目入库和动态调整。
并列两项任务
-/
def check_ee104240cedd_11 : Rule := ⟨"市、区县人民政府", "建立城市更新项目库", "实行常态申报、项目入库和动态调整", []⟩
theorem rule_ee104240cedd_11 (x : Record) :
    review check_ee104240cedd_11 x = .missing ↔ gap check_ee104240cedd_11 x :=
  missing_iff check_ee104240cedd_11 x
example : tests check_ee104240cedd_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十三条（节选）　市人民政府应当明确低效用地的认定标准，建立低效用地再开发激励、约束机制。
并列两项任务
-/
def check_ee104240cedd_33 : Rule := ⟨"市人民政府", "明确低效用地的认定标准", "建立低效用地再开发激励、约束机制", []⟩
theorem rule_ee104240cedd_33 (x : Record) :
    review check_ee104240cedd_33 x = .missing ↔ gap check_ee104240cedd_33 x :=
  missing_iff check_ee104240cedd_33 x
example : tests check_ee104240cedd_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十八条（节选）　市、区县人民政府应当加大财政投入，推进相关资金整合和统筹使用。
并列两项任务
-/
def check_ee104240cedd_38 : Rule := ⟨"市、区县人民政府", "加大财政投入", "推进相关资金整合和统筹使用", []⟩
theorem rule_ee104240cedd_38 (x : Record) :
    review check_ee104240cedd_38 x = .missing ↔ gap check_ee104240cedd_38 x :=
  missing_iff check_ee104240cedd_38 x
example : tests check_ee104240cedd_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第十八条（节选）　园林和林业绿化部门应当加强城乡绿化工作，提高森林覆盖率、绿化覆盖率，采取措施做好防尘防沙工作。
并列三项任务
-/
def check_c779bbecc27a_18 : Rule := ⟨"园林和林业绿化部门", "加强城乡绿化工作", "提高森林覆盖率、绿化覆盖率", ["采取措施做好防尘防沙工作"]⟩
theorem rule_c779bbecc27a_18 (x : Record) :
    review check_c779bbecc27a_18 x = .missing ↔ gap check_c779bbecc27a_18 x :=
  missing_iff check_c779bbecc27a_18 x
example : tests check_c779bbecc27a_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第二十五条（节选）　园林和林业绿化、水行政、自然资源和规划部门应当实施荒山造林、退耕还林、山体绿化、城区绿色通道建设、水系生态绿化、破损山体修复等生态防尘工程，提高城市扬尘防治能力。
并列两项任务
-/
def check_c779bbecc27a_25 : Rule := ⟨"园林和林业绿化、水行政、自然资源和规划部门", "实施荒山造林、退耕还林、山体绿化、城区绿色通道建设、水系生态绿化、破损山体修复等生态防尘工程", "提高城市扬尘防治能力", []⟩
theorem rule_c779bbecc27a_25 (x : Record) :
    review check_c779bbecc27a_25 x = .missing ↔ gap check_c779bbecc27a_25 x :=
  missing_iff check_c779bbecc27a_25 x
example : tests check_c779bbecc27a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第六条（节选）　各级人民政府应当加强宗教工作，建立健全宗教工作机制，保障宗教工作力量和必要的工作条件；
并列三项任务
-/
def check_4ffb1ac4cf33_6 : Rule := ⟨"各级人民政府", "加强宗教工作", "建立健全宗教工作机制", ["保障宗教工作力量和必要的工作条件"]⟩
theorem rule_4ffb1ac4cf33_6 (x : Record) :
    review check_4ffb1ac4cf33_6 x = .missing ↔ gap check_4ffb1ac4cf33_6 x :=
  missing_iff check_4ffb1ac4cf33_6 x
example : tests check_4ffb1ac4cf33_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十三条（节选）　宗教事务、自然资源和规划、生态环境、文化旅游、园林绿化等部门应当加强沟通协调，及时处理景区和宗教活动场所遇到的问题，维护景区秩序，保护正常的宗教活动。
并列四项任务
-/
def check_4ffb1ac4cf33_13 : Rule := ⟨"宗教事务、自然资源和规划、生态环境、文化旅游、园林绿化等部门", "加强沟通协调", "及时处理景区和宗教活动场所遇到的问题", ["维护景区秩序", "保护正常的宗教活动"]⟩
theorem rule_4ffb1ac4cf33_13 (x : Record) :
    review check_4ffb1ac4cf33_13 x = .missing ↔ gap check_4ffb1ac4cf33_13 x :=
  missing_iff check_4ffb1ac4cf33_13 x
example : tests check_4ffb1ac4cf33_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十六条（节选）　市、县（市）人民政府应当统筹安排建设城市污水集中处理设施及配套管网，提高城市污水收集率和处理率。
并列两项任务
-/
def check_1d68ba7b3e30_56 : Rule := ⟨"市、县（市）人民政府", "统筹安排建设城市污水集中处理设施及配套管网", "提高城市污水收集率和处理率", []⟩
theorem rule_1d68ba7b3e30_56 (x : Record) :
    review check_1d68ba7b3e30_56 x = .missing ↔ gap check_1d68ba7b3e30_56 x :=
  missing_iff check_1d68ba7b3e30_56 x
example : tests check_1d68ba7b3e30_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位及其他组织应当鼓励和支持志愿服务活动，宣传志愿服务精神，维护志愿者和志愿服务组织的合法权益。
并列三项任务
-/
def check_11dc18d790f9_7 : Rule := ⟨"国家机关、社会团体、企业事业单位及其他组织", "鼓励和支持志愿服务活动", "宣传志愿服务精神", ["维护志愿者和志愿服务组织的合法权益"]⟩
theorem rule_11dc18d790f9_7 (x : Record) :
    review check_11dc18d790f9_7 x = .missing ↔ gap check_11dc18d790f9_7 x :=
  missing_iff check_11dc18d790f9_7 x
example : tests check_11dc18d790f9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对教育督导工作的领导，保障教育督导工作的必要经费和工作条件。
并列两项任务
-/
def check_193bb6ef1ee3_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对教育督导工作的领导", "保障教育督导工作的必要经费和工作条件", []⟩
theorem rule_193bb6ef1ee3_3 (x : Record) :
    review check_193bb6ef1ee3_3 x = .missing ↔ gap check_193bb6ef1ee3_3 x :=
  missing_iff check_193bb6ef1ee3_3 x
example : tests check_193bb6ef1ee3_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第六条（节选）　市、区县人民政府应当加强数字经济跨区域交流合作，推进济南都市圈数字经济协同发展。
并列两项任务
-/
def check_bc4d8377eac5_6 : Rule := ⟨"市、区县人民政府", "加强数字经济跨区域交流合作", "推进济南都市圈数字经济协同发展", []⟩
theorem rule_bc4d8377eac5_6 (x : Record) :
    review check_bc4d8377eac5_6 x = .missing ↔ gap check_bc4d8377eac5_6 x :=
  missing_iff check_bc4d8377eac5_6 x
example : tests check_bc4d8377eac5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第十九条（节选）　工业和信息化、科学技术等部门应当推动先进计算产业发展，支持关键技术攻关，促进产业链、供应链、创新链协同发展，提升相关零部件配套能力，构建高性能计算机产业体系。
并列五项任务
-/
def check_bc4d8377eac5_19 : Rule := ⟨"工业和信息化、科学技术等部门", "推动先进计算产业发展", "支持关键技术攻关", ["促进产业链、供应链、创新链协同发展", "提升相关零部件配套能力", "构建高性能计算机产业体系"]⟩
theorem rule_bc4d8377eac5_19 (x : Record) :
    review check_bc4d8377eac5_19 x = .missing ↔ gap check_bc4d8377eac5_19 x :=
  missing_iff check_bc4d8377eac5_19 x
example : tests check_bc4d8377eac5_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第二十三条（节选）　市、区县人民政府应当培育建立产业数字化转型支撑服务体系，推动实体经济与数字经济深度融合，引导企业稳步推进设备更新，推动企业、产业园区和产业集群数字化转型。
并列四项任务
-/
def check_bc4d8377eac5_23 : Rule := ⟨"市、区县人民政府", "培育建立产业数字化转型支撑服务体系", "推动实体经济与数字经济深度融合", ["引导企业稳步推进设备更新", "推动企业、产业园区和产业集群数字化转型"]⟩
theorem rule_bc4d8377eac5_23 (x : Record) :
    review check_bc4d8377eac5_23 x = .missing ↔ gap check_bc4d8377eac5_23 x :=
  missing_iff check_bc4d8377eac5_23 x
example : tests check_bc4d8377eac5_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第二十七条（节选）　文化和旅游部门应当推动博物馆、文化馆、美术馆、图书馆等场馆的数字化改造，推进文化资源数字化开发和转化，支持电竞游戏、数字演艺、数字创意、数字艺术、数字娱乐等新型文化产业发展，鼓励创作具有泉城特色的优质数字文化产品。
并列四项任务
-/
def check_bc4d8377eac5_27 : Rule := ⟨"文化和旅游部门", "推动博物馆、文化馆、美术馆、图书馆等场馆的数字化改造", "推进文化资源数字化开发和转化", ["支持电竞游戏、数字演艺、数字创意、数字艺术、数字娱乐等新型文化产业发展", "鼓励创作具有泉城特色的优质数字文化产品"]⟩
theorem rule_bc4d8377eac5_27 (x : Record) :
    review check_bc4d8377eac5_27 x = .missing ↔ gap check_bc4d8377eac5_27 x :=
  missing_iff check_bc4d8377eac5_27 x
example : tests check_bc4d8377eac5_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第二十八条（节选）　金融、科学技术、工业和信息化等部门应当完善数字金融产业链条，推进大数据、区块链、智能金融等数字金融企业集聚发展，建设数字金融培育孵化载体，拓宽数字人民币应用场景，发展数字普惠金融，提升数字金融服务经济社会能力。
并列六项任务
-/
def check_bc4d8377eac5_28 : Rule := ⟨"金融、科学技术、工业和信息化等部门", "完善数字金融产业链条", "推进大数据、区块链、智能金融等数字金融企业集聚发展", ["建设数字金融培育孵化载体", "拓宽数字人民币应用场景", "发展数字普惠金融", "提升数字金融服务经济社会能力"]⟩
theorem rule_bc4d8377eac5_28 (x : Record) :
    review check_bc4d8377eac5_28 x = .missing ↔ gap check_bc4d8377eac5_28 x :=
  missing_iff check_bc4d8377eac5_28 x
example : tests check_bc4d8377eac5_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第三十条（节选）　市、区县人民政府应当推进智慧社区综合信息服务平台和应用终端建设，构建居家养老、儿童关爱、家政服务、文体活动、社区电商、社区医疗服务等数字化创新应用场景，推动公共服务、便民服务、商业服务等社区服务功能数字化。
并列三项任务
-/
def check_bc4d8377eac5_30 : Rule := ⟨"市、区县人民政府", "推进智慧社区综合信息服务平台和应用终端建设", "构建居家养老、儿童关爱、家政服务、文体活动、社区电商、社区医疗服务等数字化创新应用场景", ["推动公共服务、便民服务、商业服务等社区服务功能数字化"]⟩
theorem rule_bc4d8377eac5_30 (x : Record) :
    review check_bc4d8377eac5_30 x = .missing ↔ gap check_bc4d8377eac5_30 x :=
  missing_iff check_bc4d8377eac5_30 x
example : tests check_bc4d8377eac5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第三十二条（节选）　卫生健康、医疗保障等部门应当推进医疗卫生机构数字化建设，支持互联网医院等新服务模式发展。
并列两项任务
-/
def check_bc4d8377eac5_32 : Rule := ⟨"卫生健康、医疗保障等部门", "推进医疗卫生机构数字化建设", "支持互联网医院等新服务模式发展", []⟩
theorem rule_bc4d8377eac5_32 (x : Record) :
    review check_bc4d8377eac5_32 x = .missing ↔ gap check_bc4d8377eac5_32 x :=
  missing_iff check_bc4d8377eac5_32 x
example : tests check_bc4d8377eac5_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十三条（节选）　市、区县人民政府应当鼓励科研机构、行业协会、产业联盟、企业等承接国家、省重大科学技术研发专项，参与制定数字经济相关国际标准、国家标准、行业标准和地方标准，支持制定数字经济相关企业标准、团体标准。
并列三项任务
-/
def check_bc4d8377eac5_53 : Rule := ⟨"市、区县人民政府", "鼓励科研机构、行业协会、产业联盟、企业等承接国家、省重大科学技术研发专项", "参与制定数字经济相关国际标准、国家标准、行业标准和地方标准", ["支持制定数字经济相关企业标准、团体标准"]⟩
theorem rule_bc4d8377eac5_53 (x : Record) :
    review check_bc4d8377eac5_53 x = .missing ↔ gap check_bc4d8377eac5_53 x :=
  missing_iff check_bc4d8377eac5_53 x
example : tests check_bc4d8377eac5_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十四条（节选）　发展改革、市场监管、网信等部门应当建立健全平台经济治理规则和监管方式，依法查处不正当竞争行为，保障平台从业人员、中小企业和消费者合法权益。
并列三项任务
-/
def check_bc4d8377eac5_54 : Rule := ⟨"发展改革、市场监管、网信等部门", "建立健全平台经济治理规则和监管方式", "依法查处不正当竞争行为", ["保障平台从业人员、中小企业和消费者合法权益"]⟩
theorem rule_bc4d8377eac5_54 (x : Record) :
    review check_bc4d8377eac5_54 x = .missing ↔ gap check_bc4d8377eac5_54 x :=
  missing_iff check_bc4d8377eac5_54 x
example : tests check_bc4d8377eac5_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十五条（节选）　市、区县人民政府相关部门应当加强数字经济法律法规、政策和知识的宣传教育，加强数字技能培训，提升全民数字素养。
并列三项任务
-/
def check_bc4d8377eac5_55 : Rule := ⟨"市、区县人民政府相关部门", "加强数字经济法律法规、政策和知识的宣传教育", "加强数字技能培训", ["提升全民数字素养"]⟩
theorem rule_bc4d8377eac5_55 (x : Record) :
    review check_bc4d8377eac5_55 x = .missing ↔ gap check_bc4d8377eac5_55 x :=
  missing_iff check_bc4d8377eac5_55 x
example : tests check_bc4d8377eac5_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第七条（节选）　养犬行业协会、宠物协会、动物保护组织、志愿服务组织等社会团体和组织应当制定行业规范，教育会员遵守养犬法规，普及养犬知识，协助有关部门做好养犬管理工作。
并列四项任务
-/
def check_d8558067ceb3_7 : Rule := ⟨"养犬行业协会、宠物协会、动物保护组织、志愿服务组织等社会团体和组织", "制定行业规范", "教育会员遵守养犬法规", ["普及养犬知识", "协助有关部门做好养犬管理工作"]⟩
theorem rule_d8558067ceb3_7 (x : Record) :
    review check_d8558067ceb3_7 x = .missing ↔ gap check_d8558067ceb3_7 x :=
  missing_iff check_d8558067ceb3_7 x
example : tests check_d8558067ceb3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第三十条（节选）　物业服务企业应当履行好公用设施、公共绿化的维护义务，保障服务区域内设施设备完好。
并列两项任务
-/
def check_4a785150e67e_30 : Rule := ⟨"物业服务企业", "履行好公用设施、公共绿化的维护义务", "保障服务区域内设施设备完好", []⟩
theorem rule_4a785150e67e_30 (x : Record) :
    review check_4a785150e67e_30 x = .missing ↔ gap check_4a785150e67e_30 x :=
  missing_iff check_4a785150e67e_30 x
example : tests check_4a785150e67e_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第三十条（节选）　文物行政管理部门应当建立举报奖励制度，公布举报电话。
并列两项任务
-/
def check_6c4074b13540_30 : Rule := ⟨"文物行政管理部门", "建立举报奖励制度", "公布举报电话", []⟩
theorem rule_6c4074b13540_30 (x : Record) :
    review check_6c4074b13540_30 x = .missing ↔ gap check_6c4074b13540_30 x :=
  missing_iff check_6c4074b13540_30 x
example : tests check_6c4074b13540_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十五条（节选）　市、区县人民政府应当推进千佛山、鹊山、华山等山体旅游景区服务设施建设完善，加强山体自然资源、名胜古迹、历史建筑的保护利用，鼓励挖掘历史、民俗等文化开发旅游项目和产品。
并列三项任务
-/
def check_ea6bed7598ef_15 : Rule := ⟨"市、区县人民政府", "推进千佛山、鹊山、华山等山体旅游景区服务设施建设完善", "加强山体自然资源、名胜古迹、历史建筑的保护利用", ["鼓励挖掘历史、民俗等文化开发旅游项目和产品"]⟩
theorem rule_ea6bed7598ef_15 (x : Record) :
    review check_ea6bed7598ef_15 x = .missing ↔ gap check_ea6bed7598ef_15 x :=
  missing_iff check_ea6bed7598ef_15 x
example : tests check_ea6bed7598ef_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十六条（节选）　市、区县人民政府应当加强泉水和泉群景观风貌区建设保护，完善提升泉水旅游基础设施。
并列两项任务
-/
def check_ea6bed7598ef_16 : Rule := ⟨"市、区县人民政府", "加强泉水和泉群景观风貌区建设保护", "完善提升泉水旅游基础设施", []⟩
theorem rule_ea6bed7598ef_16 (x : Record) :
    review check_ea6bed7598ef_16 x = .missing ↔ gap check_ea6bed7598ef_16 x :=
  missing_iff check_ea6bed7598ef_16 x
example : tests check_ea6bed7598ef_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十二条（节选）　市、区县人民政府应当推动游客运载、旅游观光、游乐、演艺、沉浸式体验等旅游设施设备及时更新完善，加强设施设备安全运营监督管理。
并列两项任务
-/
def check_ea6bed7598ef_22 : Rule := ⟨"市、区县人民政府", "推动游客运载、旅游观光、游乐、演艺、沉浸式体验等旅游设施设备及时更新完善", "加强设施设备安全运营监督管理", []⟩
theorem rule_ea6bed7598ef_22 (x : Record) :
    review check_ea6bed7598ef_22 x = .missing ↔ gap check_ea6bed7598ef_22 x :=
  missing_iff check_ea6bed7598ef_22 x
example : tests check_ea6bed7598ef_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十七条（节选）　市、区县人民政府应当引导社会资本加大旅游业投资，鼓励民营企业参与旅游基础设施建设和运营，促进旅游市场主体多元化。
并列三项任务
-/
def check_ea6bed7598ef_27 : Rule := ⟨"市、区县人民政府", "引导社会资本加大旅游业投资", "鼓励民营企业参与旅游基础设施建设和运营", ["促进旅游市场主体多元化"]⟩
theorem rule_ea6bed7598ef_27 (x : Record) :
    review check_ea6bed7598ef_27 x = .missing ↔ gap check_ea6bed7598ef_27 x :=
  missing_iff check_ea6bed7598ef_27 x
example : tests check_ea6bed7598ef_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十九条（节选）　市、区县人民政府应当建立政府、行业、企业、学校协作的人才培养模式，加快旅游管理、企业运营、乡村旅游、研学旅游、导游等专业人才培养，加强旅游从业人员职业技能培训，推进旅游智库建设。
并列四项任务
-/
def check_ea6bed7598ef_29 : Rule := ⟨"市、区县人民政府", "建立政府、行业、企业、学校协作的人才培养模式", "加快旅游管理、企业运营、乡村旅游、研学旅游、导游等专业人才培养", ["加强旅游从业人员职业技能培训", "推进旅游智库建设"]⟩
theorem rule_ea6bed7598ef_29 (x : Record) :
    review check_ea6bed7598ef_29 x = .missing ↔ gap check_ea6bed7598ef_29 x :=
  missing_iff check_ea6bed7598ef_29 x
example : tests check_ea6bed7598ef_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三十一条（节选）　版权管理、市场监督管理、文化和旅游等部门应当加强旅游领域的知识产权保护，建立健全保护机制，支持文化旅游品牌的创造、运用、保护和管理。
并列三项任务
-/
def check_ea6bed7598ef_31 : Rule := ⟨"版权管理、市场监督管理、文化和旅游等部门", "加强旅游领域的知识产权保护", "建立健全保护机制", ["支持文化旅游品牌的创造、运用、保护和管理"]⟩
theorem rule_ea6bed7598ef_31 (x : Record) :
    review check_ea6bed7598ef_31 x = .missing ↔ gap check_ea6bed7598ef_31 x :=
  missing_iff check_ea6bed7598ef_31 x
example : tests check_ea6bed7598ef_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三十三条（节选）　市、区县人民政府应当推动农业、工业、商务、体育、科技、文化、教育、卫生健康等领域与旅游深度融合，培育旅游新产品、新业态。
并列两项任务
-/
def check_ea6bed7598ef_33 : Rule := ⟨"市、区县人民政府", "推动农业、工业、商务、体育、科技、文化、教育、卫生健康等领域与旅游深度融合", "培育旅游新产品、新业态", []⟩
theorem rule_ea6bed7598ef_33 (x : Record) :
    review check_ea6bed7598ef_33 x = .missing ↔ gap check_ea6bed7598ef_33 x :=
  missing_iff check_ea6bed7598ef_33 x
example : tests check_ea6bed7598ef_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三十八条（节选）　市、区县人民政府应当加强文化旅游资源数字化建设，推进数字化旅游体验产品研发、数字技术展示和运用，提升旅游数字化水平。
并列三项任务
-/
def check_ea6bed7598ef_38 : Rule := ⟨"市、区县人民政府", "加强文化旅游资源数字化建设", "推进数字化旅游体验产品研发、数字技术展示和运用", ["提升旅游数字化水平"]⟩
theorem rule_ea6bed7598ef_38 (x : Record) :
    review check_ea6bed7598ef_38 x = .missing ↔ gap check_ea6bed7598ef_38 x :=
  missing_iff check_ea6bed7598ef_38 x
example : tests check_ea6bed7598ef_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第四十条（节选）　市、区县人民政府应当制定激励政策，鼓励旅游者来本市开展各类主题研学旅游活动。
并列两项任务
-/
def check_ea6bed7598ef_40 : Rule := ⟨"市、区县人民政府", "制定激励政策", "鼓励旅游者来本市开展各类主题研学旅游活动", []⟩
theorem rule_ea6bed7598ef_40 (x : Record) :
    review check_ea6bed7598ef_40 x = .missing ↔ gap check_ea6bed7598ef_40 x :=
  missing_iff check_ea6bed7598ef_40 x
example : tests check_ea6bed7598ef_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第四十八条（节选）　市、区县人民政府应当加强旅游停车设施规划建设，鼓励配套建设新能源汽车充电基础设施。
并列两项任务
-/
def check_ea6bed7598ef_48 : Rule := ⟨"市、区县人民政府", "加强旅游停车设施规划建设", "鼓励配套建设新能源汽车充电基础设施", []⟩
theorem rule_ea6bed7598ef_48 (x : Record) :
    review check_ea6bed7598ef_48 x = .missing ↔ gap check_ea6bed7598ef_48 x :=
  missing_iff check_ea6bed7598ef_48 x
example : tests check_ea6bed7598ef_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第四条（节选）　市、县（市、区）人民政府应当制定林业发展规划和年度计划，采取多种方式，增加森林资源，提高森林覆盖率。
并列四项任务
-/
def check_600cb1eb0c98_4 : Rule := ⟨"市、县（市、区）人民政府", "制定林业发展规划和年度计划", "采取多种方式", ["增加森林资源", "提高森林覆盖率"]⟩
theorem rule_600cb1eb0c98_4 (x : Record) :
    review check_600cb1eb0c98_4 x = .missing ↔ gap check_600cb1eb0c98_4 x :=
  missing_iff check_600cb1eb0c98_4 x
example : tests check_600cb1eb0c98_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十二条（节选）　市、区县人民政府应当组织气象、应急管理、水行政、自然资源和规划、农业农村等部门开展气象灾害普查，建立完善气象灾害动态数据库，开展气象灾害风险评估，划定气象灾害风险区域，编制本行政区域气象灾害防御规划。
并列五项任务
-/
def check_556720ee47d8_12 : Rule := ⟨"市、区县人民政府", "组织气象、应急管理、水行政、自然资源和规划、农业农村等部门开展气象灾害普查", "建立完善气象灾害动态数据库", ["开展气象灾害风险评估", "划定气象灾害风险区域", "编制本行政区域气象灾害防御规划"]⟩
theorem rule_556720ee47d8_12 (x : Record) :
    review check_556720ee47d8_12 x = .missing ↔ gap check_556720ee47d8_12 x :=
  missing_iff check_556720ee47d8_12 x
example : tests check_556720ee47d8_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十八条（节选）　市、区县人民政府以及有关部门应当推进老旧城区、低洼易涝片区排水管网和防洪排涝设施更新改造、清淤疏通，优化管网下游排水通道，提升区域排水承载能力。
并列三项任务
-/
def check_556720ee47d8_18 : Rule := ⟨"市、区县人民政府以及有关部门", "推进老旧城区、低洼易涝片区排水管网和防洪排涝设施更新改造、清淤疏通", "优化管网下游排水通道", ["提升区域排水承载能力"]⟩
theorem rule_556720ee47d8_18 (x : Record) :
    review check_556720ee47d8_18 x = .missing ↔ gap check_556720ee47d8_18 x :=
  missing_iff check_556720ee47d8_18 x
example : tests check_556720ee47d8_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第二十五条（节选）　市、区县人民政府应当组织气象主管机构和相关部门统一规划气象监测站网建设，整合完善气象灾害监测信息网络，建立健全气象信息共享和统筹机制。
并列三项任务
-/
def check_556720ee47d8_25 : Rule := ⟨"市、区县人民政府", "组织气象主管机构和相关部门统一规划气象监测站网建设", "整合完善气象灾害监测信息网络", ["建立健全气象信息共享和统筹机制"]⟩
theorem rule_556720ee47d8_25 (x : Record) :
    review check_556720ee47d8_25 x = .missing ↔ gap check_556720ee47d8_25 x :=
  missing_iff check_556720ee47d8_25 x
example : tests check_556720ee47d8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立水土保持联席会议制度，协调解决水土保持工作中的重大问题。
并列两项任务
-/
def check_3c9b7394c1ce_4 : Rule := ⟨"市、县（市、区）人民政府", "建立水土保持联席会议制度", "协调解决水土保持工作中的重大问题", []⟩
theorem rule_3c9b7394c1ce_4 (x : Record) :
    review check_3c9b7394c1ce_4 x = .missing ↔ gap check_3c9b7394c1ce_4 x :=
  missing_iff check_3c9b7394c1ce_4 x
example : tests check_3c9b7394c1ce_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当组织开展水土保持宣传教育活动，普及相关科学知识，提高公众的水土保持意识。
并列三项任务
-/
def check_3c9b7394c1ce_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "组织开展水土保持宣传教育活动", "普及相关科学知识", ["提高公众的水土保持意识"]⟩
theorem rule_3c9b7394c1ce_9 (x : Record) :
    review check_3c9b7394c1ce_9 x = .missing ↔ gap check_3c9b7394c1ce_9 x :=
  missing_iff check_3c9b7394c1ce_9 x
example : tests check_3c9b7394c1ce_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加大投入，加强水土流失重点预防区和重点治理区的水土流失治理重点工程建设。
并列两项任务
-/
def check_3c9b7394c1ce_21 : Rule := ⟨"市、县（市、区）人民政府", "加大投入", "加强水土流失重点预防区和重点治理区的水土流失治理重点工程建设", []⟩
theorem rule_3c9b7394c1ce_21 (x : Record) :
    review check_3c9b7394c1ce_21 x = .missing ↔ gap check_3c9b7394c1ce_21 x :=
  missing_iff check_3c9b7394c1ce_21 x
example : tests check_3c9b7394c1ce_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当采取财政补贴、以奖代补、技术培训等方式，鼓励、支持单位和个人按照水土保持规划参与水土流失预防和治理。
并列两项任务
-/
def check_3c9b7394c1ce_22 : Rule := ⟨"市、县（市、区）人民政府", "采取财政补贴、以奖代补、技术培训等方式", "鼓励、支持单位和个人按照水土保持规划参与水土流失预防和治理", []⟩
theorem rule_3c9b7394c1ce_22 (x : Record) :
    review check_3c9b7394c1ce_22 x = .missing ↔ gap check_3c9b7394c1ce_22 x :=
  missing_iff check_3c9b7394c1ce_22 x
example : tests check_3c9b7394c1ce_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第七条（节选）　市、区县人民政府应当加强宣传教育，提高全社会保护水资源意识、节约用水意识，推进节水型社会的建设。
并列三项任务
-/
def check_c2dd07cbd482_7 : Rule := ⟨"市、区县人民政府", "加强宣传教育", "提高全社会保护水资源意识、节约用水意识", ["推进节水型社会的建设"]⟩
theorem rule_c2dd07cbd482_7 (x : Record) :
    review check_c2dd07cbd482_7 x = .missing ↔ gap check_c2dd07cbd482_7 x :=
  missing_iff check_c2dd07cbd482_7 x
example : tests check_c2dd07cbd482_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十三条（节选）　市、区县人民政府应当提高农业用水效率，推广节水灌溉技术。
并列两项任务
-/
def check_c2dd07cbd482_13 : Rule := ⟨"市、区县人民政府", "提高农业用水效率", "推广节水灌溉技术", []⟩
theorem rule_c2dd07cbd482_13 (x : Record) :
    review check_c2dd07cbd482_13 x = .missing ↔ gap check_c2dd07cbd482_13 x :=
  missing_iff check_c2dd07cbd482_13 x
example : tests check_c2dd07cbd482_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第五条（节选）　市、县（市、区）人民政府有关部门应当建立健全安全监督管理制度，宣传普及燃气法律、法规和安全知识，提高公民的燃气安全意识。
并列三项任务
-/
def check_828f9557fba9_5 : Rule := ⟨"市、县（市、区）人民政府有关部门", "建立健全安全监督管理制度", "宣传普及燃气法律、法规和安全知识", ["提高公民的燃气安全意识"]⟩
theorem rule_828f9557fba9_5 (x : Record) :
    review check_828f9557fba9_5 x = .missing ↔ gap check_828f9557fba9_5 x :=
  missing_iff check_828f9557fba9_5 x
example : tests check_828f9557fba9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第三条（节选）　市、区县人民政府应当加强对物业管理工作的组织领导，建立物业管理综合协调机制，研究解决物业管理重大问题，统筹推进物业管理工作。
并列四项任务
-/
def check_6a0924ef5b6d_3 : Rule := ⟨"市、区县人民政府", "加强对物业管理工作的组织领导", "建立物业管理综合协调机制", ["研究解决物业管理重大问题", "统筹推进物业管理工作"]⟩
theorem rule_6a0924ef5b6d_3 (x : Record) :
    review check_6a0924ef5b6d_3 x = .missing ↔ gap check_6a0924ef5b6d_3 x :=
  missing_iff check_6a0924ef5b6d_3 x
example : tests check_6a0924ef5b6d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第五十三条（节选）　业主应当制定自行管理方案，明确管理期限、收费标准、信息公开、公共收入管理和财务管理等重大事项。
并列两项任务
-/
def check_6a0924ef5b6d_53 : Rule := ⟨"业主", "制定自行管理方案", "明确管理期限、收费标准、信息公开、公共收入管理和财务管理等重大事项", []⟩
theorem rule_6a0924ef5b6d_53 (x : Record) :
    review check_6a0924ef5b6d_53 x = .missing ↔ gap check_6a0924ef5b6d_53 x :=
  missing_iff check_6a0924ef5b6d_53 x
example : tests check_6a0924ef5b6d_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第十条（节选）　市、区县人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，引导单位和个人减少生活垃圾的产生。
并列两项任务
-/
def check_5792722dfe78_10 : Rule := ⟨"市、区县人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制", "引导单位和个人减少生活垃圾的产生", []⟩
theorem rule_5792722dfe78_10 (x : Record) :
    review check_5792722dfe78_10 x = .missing ↔ gap check_5792722dfe78_10 x :=
  missing_iff check_5792722dfe78_10 x
example : tests check_5792722dfe78_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十六条（节选）　再生资源、环境卫生、环境保护、物业服务、酒店、餐饮、快递、物流等行业协会应当制定行业自律规范，引导、督促会员单位参与生活垃圾源头减量和分类活动。
并列两项任务
-/
def check_5792722dfe78_46 : Rule := ⟨"再生资源、环境卫生、环境保护、物业服务、酒店、餐饮、快递、物流等行业协会", "制定行业自律规范", "引导、督促会员单位参与生活垃圾源头减量和分类活动", []⟩
theorem rule_5792722dfe78_46 (x : Record) :
    review check_5792722dfe78_46 x = .missing ↔ gap check_5792722dfe78_46 x :=
  missing_iff check_5792722dfe78_46 x
example : tests check_5792722dfe78_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十八条（节选）　市、区县人民政府及其有关部门应当建立生活垃圾处理收费、信用引导、可兑换积分奖励制度，促进生活垃圾源头减量与全程分类管理。
并列两项任务
-/
def check_5792722dfe78_48 : Rule := ⟨"市、区县人民政府及其有关部门", "建立生活垃圾处理收费、信用引导、可兑换积分奖励制度", "促进生活垃圾源头减量与全程分类管理", []⟩
theorem rule_5792722dfe78_48 (x : Record) :
    review check_5792722dfe78_48 x = .missing ↔ gap check_5792722dfe78_48 x :=
  missing_iff check_5792722dfe78_48 x
example : tests check_5792722dfe78_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第二十三条（节选）　电力行政主管部门应当建立健全安全、有序、高效的运行机制，组织实施电力需求侧管理，定期开展用电管理评价工作。
并列三项任务
-/
def check_65a54c721f6f_23 : Rule := ⟨"电力行政主管部门", "建立健全安全、有序、高效的运行机制", "组织实施电力需求侧管理", ["定期开展用电管理评价工作"]⟩
theorem rule_65a54c721f6f_23 (x : Record) :
    review check_65a54c721f6f_23 x = .missing ↔ gap check_65a54c721f6f_23 x :=
  missing_iff check_65a54c721f6f_23 x
example : tests check_65a54c721f6f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第十九条（节选）　市、区县人民政府及其部门应当加强矛盾纠纷多元化解能力建设，统筹调解、行政裁决、行政复议、仲裁、诉讼、公证、司法鉴定、法律援助、司法救助等资源，促进矛盾纠纷的实质性化解。
并列三项任务
-/
def check_dab875d950e5_19 : Rule := ⟨"市、区县人民政府及其部门", "加强矛盾纠纷多元化解能力建设", "统筹调解、行政裁决、行政复议、仲裁、诉讼、公证、司法鉴定、法律援助、司法救助等资源", ["促进矛盾纠纷的实质性化解"]⟩
theorem rule_dab875d950e5_19 (x : Record) :
    review check_dab875d950e5_19 x = .missing ↔ gap check_dab875d950e5_19 x :=
  missing_iff check_dab875d950e5_19 x
example : tests check_dab875d950e5_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十四条（节选）　人民法院应当优化诉讼与非诉讼衔接的矛盾纠纷化解机制，加强与行政机关、仲裁机构、公证机构和调解组织等单位的协调配合，推动司法确认、公证债权文书与法院强制执行等方面的有机衔接。
并列三项任务
-/
def check_dab875d950e5_34 : Rule := ⟨"人民法院", "优化诉讼与非诉讼衔接的矛盾纠纷化解机制", "加强与行政机关、仲裁机构、公证机构和调解组织等单位的协调配合", ["推动司法确认、公证债权文书与法院强制执行等方面的有机衔接"]⟩
theorem rule_dab875d950e5_34 (x : Record) :
    review check_dab875d950e5_34 x = .missing ↔ gap check_dab875d950e5_34 x :=
  missing_iff check_dab875d950e5_34 x
example : tests check_dab875d950e5_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十六条（节选）　人民检察院应当加强与人民法院、公安机关和行政机关的联动配合，加强与人民调解的衔接联动，完善参与化解矛盾纠纷工作机制。
并列三项任务
-/
def check_dab875d950e5_36 : Rule := ⟨"人民检察院", "加强与人民法院、公安机关和行政机关的联动配合", "加强与人民调解的衔接联动", ["完善参与化解矛盾纠纷工作机制"]⟩
theorem rule_dab875d950e5_36 (x : Record) :
    review check_dab875d950e5_36 x = .missing ↔ gap check_dab875d950e5_36 x :=
  missing_iff check_dab875d950e5_36 x
example : tests check_dab875d950e5_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十一条（节选）　市、县（市、区）人民政府应当鼓励、支持高等院校、科研单位、企业集团建立各种形式的科技成果试验基地、推广中心和生产力促进中心，协调解决资金、场地、人员等实际问题。
并列两项任务
-/
def check_a73b39daba73_11 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持高等院校、科研单位、企业集团建立各种形式的科技成果试验基地、推广中心和生产力促进中心", "协调解决资金、场地、人员等实际问题", []⟩
theorem rule_a73b39daba73_11 (x : Record) :
    review check_a73b39daba73_11 x = .missing ↔ gap check_a73b39daba73_11 x :=
  missing_iff check_a73b39daba73_11 x
example : tests check_a73b39daba73_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第九条（节选）　市、区县人民政府应当优化绿地布局，提升绿化景观品质，提高绿化覆盖率，推进城市生态系统改善，优化城市人居环境。
并列五项任务
-/
def check_d875caf8823f_9 : Rule := ⟨"市、区县人民政府", "优化绿地布局", "提升绿化景观品质", ["提高绿化覆盖率", "推进城市生态系统改善", "优化城市人居环境"]⟩
theorem rule_d875caf8823f_9 (x : Record) :
    review check_d875caf8823f_9 x = .missing ↔ gap check_d875caf8823f_9 x :=
  missing_iff check_d875caf8823f_9 x
example : tests check_d875caf8823f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十条（节选）　绿化主管部门和其他有关部门应当加快推进公路、铁路、河渠、堤坝等廊道绿化，提高生态功能和景观效果；
并列两项任务
-/
def check_d875caf8823f_20 : Rule := ⟨"绿化主管部门和其他有关部门", "加快推进公路、铁路、河渠、堤坝等廊道绿化", "提高生态功能和景观效果", []⟩
theorem rule_d875caf8823f_20 (x : Record) :
    review check_d875caf8823f_20 x = .missing ↔ gap check_d875caf8823f_20 x :=
  missing_iff check_d875caf8823f_20 x
example : tests check_d875caf8823f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十三条（节选）　市、区县人民政府应当开展大规模国土绿化行动，加快植树造林，实施生态修复，促进乡村振兴，建设生态宜居美丽乡村。
并列五项任务
-/
def check_d875caf8823f_23 : Rule := ⟨"市、区县人民政府", "开展大规模国土绿化行动", "加快植树造林", ["实施生态修复", "促进乡村振兴", "建设生态宜居美丽乡村"]⟩
theorem rule_d875caf8823f_23 (x : Record) :
    review check_d875caf8823f_23 x = .missing ↔ gap check_d875caf8823f_23 x :=
  missing_iff check_d875caf8823f_23 x
example : tests check_d875caf8823f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五十一条（节选）　绿化主管部门应当加强绿化科学研究，推广绿化新技术新成果；
并列两项任务
-/
def check_d875caf8823f_51 : Rule := ⟨"绿化主管部门", "加强绿化科学研究", "推广绿化新技术新成果", []⟩
theorem rule_d875caf8823f_51 (x : Record) :
    review check_d875caf8823f_51 x = .missing ↔ gap check_d875caf8823f_51 x :=
  missing_iff check_d875caf8823f_51 x
example : tests check_d875caf8823f_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第七条（节选）　市、区县人民政府应当加强节约用水宣传和教育，普及节约用水知识，提高全社会节约用水意识。
并列三项任务
-/
def check_284707f7a9b2_7 : Rule := ⟨"市、区县人民政府", "加强节约用水宣传和教育", "普及节约用水知识", ["提高全社会节约用水意识"]⟩
theorem rule_284707f7a9b2_7 (x : Record) :
    review check_284707f7a9b2_7 x = .missing ↔ gap check_284707f7a9b2_7 x :=
  missing_iff check_284707f7a9b2_7 x
example : tests check_284707f7a9b2_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文节选
第四条（节选）　市、区县人民政府应当建立行政审批与监督管理协同联动工作会商机制，研究解决行政审批与监督管理中的重大问题。
并列两项任务
-/
def check_a9954c042f91_4 : Rule := ⟨"市、区县人民政府", "建立行政审批与监督管理协同联动工作会商机制", "研究解决行政审批与监督管理中的重大问题", []⟩
theorem rule_a9954c042f91_4 (x : Record) :
    review check_a9954c042f91_4 x = .missing ↔ gap check_a9954c042f91_4 x :=
  missing_iff check_a9954c042f91_4 x
example : tests check_a9954c042f91_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建立完善道路交通安全隐患排查、治理制度，定期组织开展道路交通安全隐患排查。
并列两项任务
-/
def check_4e3e1f2a03cc_41 : Rule := ⟨"市、县（市、区）人民政府", "建立完善道路交通安全隐患排查、治理制度", "定期组织开展道路交通安全隐患排查", []⟩
theorem rule_4e3e1f2a03cc_41 (x : Record) :
    review check_4e3e1f2a03cc_41 x = .missing ↔ gap check_4e3e1f2a03cc_41 x :=
  missing_iff check_4e3e1f2a03cc_41 x
example : tests check_4e3e1f2a03cc_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当加强道路交通事故应急救援体系建设，建立道路交通事故应急救援专业队伍和专家队伍，健全应急、公安、安监、卫生计生、交通运输、环保等部门联动的交通事故应急救援机制。
并列三项任务
-/
def check_4e3e1f2a03cc_42 : Rule := ⟨"市、县（市、区）人民政府", "加强道路交通事故应急救援体系建设", "建立道路交通事故应急救援专业队伍和专家队伍", ["健全应急、公安、安监、卫生计生、交通运输、环保等部门联动的交通事故应急救援机制"]⟩
theorem rule_4e3e1f2a03cc_42 (x : Record) :
    review check_4e3e1f2a03cc_42 x = .missing ↔ gap check_4e3e1f2a03cc_42 x :=
  missing_iff check_4e3e1f2a03cc_42 x
example : tests check_4e3e1f2a03cc_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当落实道路交通安全责任制，推进交通安全诚信体系建设。
并列两项任务
-/
def check_4e3e1f2a03cc_45 : Rule := ⟨"市、县（市、区）人民政府", "落实道路交通安全责任制", "推进交通安全诚信体系建设", []⟩
theorem rule_4e3e1f2a03cc_45 (x : Record) :
    review check_4e3e1f2a03cc_45 x = .missing ↔ gap check_4e3e1f2a03cc_45 x :=
  missing_iff check_4e3e1f2a03cc_45 x
example : tests check_4e3e1f2a03cc_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四十七条（节选）　公安、交通运输、市政公用、安监、质监等有关部门应当依法履行对道路交通安全工作的监管责任，加强工作协调和沟通，建立信息共享制度。
并列三项任务
-/
def check_4e3e1f2a03cc_47 : Rule := ⟨"公安、交通运输、市政公用、安监、质监等有关部门", "依法履行对道路交通安全工作的监管责任", "加强工作协调和沟通", ["建立信息共享制度"]⟩
theorem rule_4e3e1f2a03cc_47 (x : Record) :
    review check_4e3e1f2a03cc_47 x = .missing ↔ gap check_4e3e1f2a03cc_47 x :=
  missing_iff check_4e3e1f2a03cc_47 x
example : tests check_4e3e1f2a03cc_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第七条（节选）　市、县（市、区）人民政府应当鼓励、支持防震减灾科学技术研究开发，增加防震减灾科技投入，推广防震减灾新技术、新工艺、新材料的应用。
并列三项任务
-/
def check_6130f85cc416_7 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持防震减灾科学技术研究开发", "增加防震减灾科技投入", ["推广防震减灾新技术、新工艺、新材料的应用"]⟩
theorem rule_6130f85cc416_7 (x : Record) :
    review check_6130f85cc416_7 x = .missing ↔ gap check_6130f85cc416_7 x :=
  missing_iff check_6130f85cc416_7 x
example : tests check_6130f85cc416_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当组织对已建成的重大建设工程、可能发生严重次生灾害的建设工程和学校、幼儿园、医院、商场、大型文体活动场馆、高层建筑等建（构）筑物进行震害预测，建立健全震害评估系统和震害预测数据库。
并列两项任务
-/
def check_6130f85cc416_31 : Rule := ⟨"市、县（市、区）人民政府", "组织对已建成的重大建设工程、可能发生严重次生灾害的建设工程和学校、幼儿园、医院、商场、大型文体活动场馆、高层建筑等建（构）筑物进行震害预测", "建立健全震害评估系统和震害预测数据库", []⟩
theorem rule_6130f85cc416_31 (x : Record) :
    review check_6130f85cc416_31 x = .missing ↔ gap check_6130f85cc416_31 x :=
  missing_iff check_6130f85cc416_31 x
example : tests check_6130f85cc416_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当推广采用建（构）筑物隔震装置、减震部件等抗震措施，提高建（构）筑物的防震抗震能力。
并列两项任务
-/
def check_6130f85cc416_32 : Rule := ⟨"市、县（市、区）人民政府", "推广采用建（构）筑物隔震装置、减震部件等抗震措施", "提高建（构）筑物的防震抗震能力", []⟩
theorem rule_6130f85cc416_32 (x : Record) :
    review check_6130f85cc416_32 x = .missing ↔ gap check_6130f85cc416_32 x :=
  missing_iff check_6130f85cc416_32 x
example : tests check_6130f85cc416_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当建设地震应急指挥场所，建立地震应急指挥系统、快速响应系统和基础数据系统，配备地震现场应急指挥、通信、交通等应急装备。
并列三项任务
-/
def check_6130f85cc416_38 : Rule := ⟨"市、县（市、区）人民政府", "建设地震应急指挥场所", "建立地震应急指挥系统、快速响应系统和基础数据系统", ["配备地震现场应急指挥、通信、交通等应急装备"]⟩
theorem rule_6130f85cc416_38 (x : Record) :
    review check_6130f85cc416_38 x = .missing ↔ gap check_6130f85cc416_38 x :=
  missing_iff check_6130f85cc416_38 x
example : tests check_6130f85cc416_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当建立地震应急监督检查制度，组织应急管理、地震、发展改革、城乡建设、民政、安监等有关部门每年定期对各项地震应急工作监督检查。
并列两项任务
-/
def check_6130f85cc416_43 : Rule := ⟨"市、县（市、区）人民政府", "建立地震应急监督检查制度", "组织应急管理、地震、发展改革、城乡建设、民政、安监等有关部门每年定期对各项地震应急工作监督检查", []⟩
theorem rule_6130f85cc416_43 (x : Record) :
    review check_6130f85cc416_43 x = .missing ↔ gap check_6130f85cc416_43 x :=
  missing_iff check_6130f85cc416_43 x
example : tests check_6130f85cc416_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
