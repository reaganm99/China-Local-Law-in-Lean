import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十四条（节选）　市、区县人民政府应当加强三苏遗址遗迹保护区域内的生态建设和环境保护，维护三苏遗址遗迹自然风貌。
并列两项任务
-/
def check_75ab04cb9e41_14 : Rule := ⟨"市、区县人民政府", "加强三苏遗址遗迹保护区域内的生态建设和环境保护", "维护三苏遗址遗迹自然风貌", []⟩
theorem rule_75ab04cb9e41_14 (x : Record) :
    review check_75ab04cb9e41_14 x = .missing ↔ gap check_75ab04cb9e41_14 x :=
  missing_iff check_75ab04cb9e41_14 x
example : tests check_75ab04cb9e41_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二十二条（节选）　市、区县人民政府应当建立三苏遗址遗迹保护有关专业人才引进、培养机制，组织开展三苏遗址遗迹保护有关专业培训。
并列两项任务
-/
def check_75ab04cb9e41_22 : Rule := ⟨"市、区县人民政府", "建立三苏遗址遗迹保护有关专业人才引进、培养机制", "组织开展三苏遗址遗迹保护有关专业培训", []⟩
theorem rule_75ab04cb9e41_22 (x : Record) :
    review check_75ab04cb9e41_22 x = .missing ↔ gap check_75ab04cb9e41_22 x :=
  missing_iff check_75ab04cb9e41_22 x
example : tests check_75ab04cb9e41_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第三十三条（节选）　市、区县人民政府应当充分发挥三苏文化的桥梁纽带作用，加强与眉山市行政区域外的三苏遗址遗迹所在地的交流与合作。
并列两项任务
-/
def check_75ab04cb9e41_33 : Rule := ⟨"市、区县人民政府", "充分发挥三苏文化的桥梁纽带作用", "加强与眉山市行政区域外的三苏遗址遗迹所在地的交流与合作", []⟩
theorem rule_75ab04cb9e41_33 (x : Record) :
    review check_75ab04cb9e41_33 x = .missing ↔ gap check_75ab04cb9e41_33 x :=
  missing_iff check_75ab04cb9e41_33 x
example : tests check_75ab04cb9e41_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当构建统一开放、竞争有序的人力资源市场，完善人力资源管理、培训、服务机制，加强人才引进、流动、评价、培养、激励、保障等服务，优化人力资源流动配置，保障市场主体用工稳定。
并列五项任务
-/
def check_3d593e3ad18e_17 : Rule := ⟨"市、县（区）人民政府及其有关部门", "构建统一开放、竞争有序的人力资源市场", "完善人力资源管理、培训、服务机制", ["加强人才引进、流动、评价、培养、激励、保障等服务", "优化人力资源流动配置", "保障市场主体用工稳定"]⟩
theorem rule_3d593e3ad18e_17 (x : Record) :
    review check_3d593e3ad18e_17 x = .missing ↔ gap check_3d593e3ad18e_17 x :=
  missing_iff check_3d593e3ad18e_17 x
example : tests check_3d593e3ad18e_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当完善创新资金投入机制，支持企业开展科技创新；
并列两项任务
-/
def check_3d593e3ad18e_24 : Rule := ⟨"市、县（区）人民政府及其有关部门", "完善创新资金投入机制", "支持企业开展科技创新", []⟩
theorem rule_3d593e3ad18e_24 (x : Record) :
    review check_3d593e3ad18e_24 x = .missing ↔ gap check_3d593e3ad18e_24 x :=
  missing_iff check_3d593e3ad18e_24 x
example : tests check_3d593e3ad18e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关部门应当支持综合保税区、保税物流中心等口岸开放平台设立和建设，促进跨境贸易自由化、便利化。
并列两项任务
-/
def check_3d593e3ad18e_26 : Rule := ⟨"市、县（区）人民政府及其有关部门", "支持综合保税区、保税物流中心等口岸开放平台设立和建设", "促进跨境贸易自由化、便利化", []⟩
theorem rule_3d593e3ad18e_26 (x : Record) :
    review check_3d593e3ad18e_26 x = .missing ↔ gap check_3d593e3ad18e_26 x :=
  missing_iff check_3d593e3ad18e_26 x
example : tests check_3d593e3ad18e_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第四条（节选）　市人民政府应当建立工作统筹协调机制，指导解决农村人居环境治理工作中的重大问题。
并列两项任务
-/
def check_e94d9ca5beb4_4 : Rule := ⟨"市人民政府", "建立工作统筹协调机制", "指导解决农村人居环境治理工作中的重大问题", []⟩
theorem rule_e94d9ca5beb4_4 (x : Record) :
    review check_e94d9ca5beb4_4 x = .missing ↔ gap check_e94d9ca5beb4_4 x :=
  missing_iff check_e94d9ca5beb4_4 x
example : tests check_e94d9ca5beb4_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十二条（节选）　市、区县人民政府农业农村主管部门应当指导乡镇人民政府、街道办事处按照就地、就近原则建设秸秆收储点，完善秸秆收储运全覆盖服务体系。
并列两项任务
-/
def check_e94d9ca5beb4_52 : Rule := ⟨"市、区县人民政府农业农村主管部门", "指导乡镇人民政府、街道办事处按照就地、就近原则建设秸秆收储点", "完善秸秆收储运全覆盖服务体系", []⟩
theorem rule_e94d9ca5beb4_52 (x : Record) :
    review check_e94d9ca5beb4_52 x = .missing ↔ gap check_e94d9ca5beb4_52 x :=
  missing_iff check_e94d9ca5beb4_52 x
example : tests check_e94d9ca5beb4_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十条（节选）　市、县（区）、镇、乡城乡规划监督委员会应当加强对城乡规划委员会（城乡规划执行委员会）议定事项执行情况的监督检查，监督检查意见交本级人民政府处理。
并列两项任务
-/
def check_adfa622165bf_50 : Rule := ⟨"市、县（区）、镇、乡城乡规划监督委员会", "加强对城乡规划委员会（城乡规划执行委员会）议定事项执行情况的监督检查", "监督检查意见交本级人民政府处理", []⟩
theorem rule_adfa622165bf_50 (x : Record) :
    review check_adfa622165bf_50 x = .missing ↔ gap check_adfa622165bf_50 x :=
  missing_iff check_adfa622165bf_50 x
example : tests check_adfa622165bf_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第九条（节选）　市、区县人民政府应当建立完善公众举报平台，保护举报人信息安全，及时处理并回复结果。
并列三项任务
-/
def check_004236776583_9 : Rule := ⟨"市、区县人民政府", "建立完善公众举报平台", "保护举报人信息安全", ["及时处理并回复结果"]⟩
theorem rule_004236776583_9 (x : Record) :
    review check_004236776583_9 x = .missing ↔ gap check_004236776583_9 x :=
  missing_iff check_004236776583_9 x
example : tests check_004236776583_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第二十九条（节选）　市、区县人民政府应当建立集中式饮用水水源水质监测预警预报系统和应急处置机制，配备相应的应急救援物资，并定期开展演练。
并列三项任务
-/
def check_004236776583_29 : Rule := ⟨"市、区县人民政府", "建立集中式饮用水水源水质监测预警预报系统和应急处置机制", "配备相应的应急救援物资", ["并定期开展演练"]⟩
theorem rule_004236776583_29 (x : Record) :
    review check_004236776583_29 x = .missing ↔ gap check_004236776583_29 x :=
  missing_iff check_004236776583_29 x
example : tests check_004236776583_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
