import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第二十二条（节选）　市人民代表大会专门委员会、常务委员会有关工作机构应当加强与承办单位和相关代表的联系，督促代表建议办理工作的落实。
并列两项任务
-/
def check_03b132b1d4ce_22 : Rule := ⟨"市人民代表大会专门委员会、常务委员会有关工作机构", "加强与承办单位和相关代表的联系", "督促代表建议办理工作的落实", []⟩
theorem rule_03b132b1d4ce_22 (x : Record) :
    review check_03b132b1d4ce_22 x = .missing ↔ gap check_03b132b1d4ce_22 x :=
  missing_iff check_03b132b1d4ce_22 x
example : tests check_03b132b1d4ce_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第四条（节选）　市、区（县）人民政府应当加强对养犬管理工作的领导，建立由公安机关、农业农村、城市管理、市场监督管理、卫生健康、财政、住房保障和房屋管理等部门参加的养犬管理工作协调机制，组织、指导、监督和保障养犬管理工作。
并列三项任务
-/
def check_9526c430861e_4 : Rule := ⟨"市、区（县）人民政府", "加强对养犬管理工作的领导", "建立由公安机关、农业农村、城市管理、市场监督管理、卫生健康、财政、住房保障和房屋管理等部门参加的养犬管理工作协调机制", ["组织、指导、监督和保障养犬管理工作"]⟩
theorem rule_9526c430861e_4 (x : Record) :
    review check_9526c430861e_4 x = .missing ↔ gap check_9526c430861e_4 x :=
  missing_iff check_9526c430861e_4 x
example : tests check_9526c430861e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十一条（节选）　市人民代表大会及其常务委员会应当加强专门委员会和常务委员会工作机构的立法能力建设，推进立法人才队伍正规化、专业化、职业化。
并列两项任务
-/
def check_4fb05441b184_11 : Rule := ⟨"市人民代表大会及其常务委员会", "加强专门委员会和常务委员会工作机构的立法能力建设", "推进立法人才队伍正规化、专业化、职业化", []⟩
theorem rule_4fb05441b184_11 (x : Record) :
    review check_4fb05441b184_11 x = .missing ↔ gap check_4fb05441b184_11 x :=
  missing_iff check_4fb05441b184_11 x
example : tests check_4fb05441b184_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第四十六条（节选）　市、区、县人民政府应当制定供热应急事故抢修与应急处理预案，建立相应的组织指挥系统和资金、物资设备保障体系。
并列两项任务
-/
def check_b5316fb27c78_46 : Rule := ⟨"市、区、县人民政府", "制定供热应急事故抢修与应急处理预案", "建立相应的组织指挥系统和资金、物资设备保障体系", []⟩
theorem rule_b5316fb27c78_46 (x : Record) :
    review check_b5316fb27c78_46 x = .missing ↔ gap check_b5316fb27c78_46 x :=
  missing_iff check_b5316fb27c78_46 x
example : tests check_b5316fb27c78_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第二十八条（节选）　市城市绿化行政主管部门、区（县）园林主管部门应当加强对古树名木及古树后备资源的保护和管理，做好调查、登记、鉴定和建档工作，划定保护范围，设立标志，确定养护责任人。
并列五项任务
-/
def check_ac4ce39fa7fc_28 : Rule := ⟨"市城市绿化行政主管部门、区（县）园林主管部门", "加强对古树名木及古树后备资源的保护和管理", "做好调查、登记、鉴定和建档工作", ["划定保护范围", "设立标志", "确定养护责任人"]⟩
theorem rule_ac4ce39fa7fc_28 (x : Record) :
    review check_ac4ce39fa7fc_28 x = .missing ↔ gap check_ac4ce39fa7fc_28 x :=
  missing_iff check_ac4ce39fa7fc_28 x
example : tests check_ac4ce39fa7fc_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第二十一条（节选）　居家养老服务人员应当参加相应的职业技能培训，提高服务能力。
并列两项任务
-/
def check_8bd8b17d80c3_21 : Rule := ⟨"居家养老服务人员", "参加相应的职业技能培训", "提高服务能力", []⟩
theorem rule_8bd8b17d80c3_21 (x : Record) :
    review check_8bd8b17d80c3_21 x = .missing ↔ gap check_8bd8b17d80c3_21 x :=
  missing_iff check_8bd8b17d80c3_21 x
example : tests check_8bd8b17d80c3_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第十七条（节选）　市、区（县）人民政府和国家级开发区管理委员会应当设置集中审批办证场所，组织有关行政管理部门在集中审批办证场所办理审批办证事项。
并列两项任务
-/
def check_55bb1cc815a9_17 : Rule := ⟨"市、区（县）人民政府和国家级开发区管理委员会", "设置集中审批办证场所", "组织有关行政管理部门在集中审批办证场所办理审批办证事项", []⟩
theorem rule_55bb1cc815a9_17 (x : Record) :
    review check_55bb1cc815a9_17 x = .missing ↔ gap check_55bb1cc815a9_17 x :=
  missing_iff check_55bb1cc815a9_17 x
example : tests check_55bb1cc815a9_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十八条（节选）　市、区（县）人民政府房产行政管理部门应当建立投诉制度，及时处理业主、业主委员会、物业使用人和物业服务企业在物业管理服务活动中的投诉。
并列两项任务
-/
def check_5a700e25ed78_38 : Rule := ⟨"市、区（县）人民政府房产行政管理部门", "建立投诉制度", "及时处理业主、业主委员会、物业使用人和物业服务企业在物业管理服务活动中的投诉", []⟩
theorem rule_5a700e25ed78_38 (x : Record) :
    review check_5a700e25ed78_38 x = .missing ↔ gap check_5a700e25ed78_38 x :=
  missing_iff check_5a700e25ed78_38 x
example : tests check_5a700e25ed78_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第五条（节选）　居民委员会（社区工作委员会）、村民委员会应当做好突发公共卫生事件防控网络化管理工作，指导辖区内单位和个人做好防控工作。
并列两项任务
-/
def check_69ddfbab9c65_5 : Rule := ⟨"居民委员会（社区工作委员会）、村民委员会", "做好突发公共卫生事件防控网络化管理工作", "指导辖区内单位和个人做好防控工作", []⟩
theorem rule_69ddfbab9c65_5 (x : Record) :
    review check_69ddfbab9c65_5 x = .missing ↔ gap check_69ddfbab9c65_5 x :=
  missing_iff check_69ddfbab9c65_5 x
example : tests check_69ddfbab9c65_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第十六条（节选）　市、区（县）人民政府应当加强疾病预防控制机构和社区卫生服务中心（乡镇卫生院）能力建设，优化疾病预防控制机构职能，完善人才培养使用机制，提升疾病预防控制能力。
并列四项任务
-/
def check_69ddfbab9c65_16 : Rule := ⟨"市、区（县）人民政府", "加强疾病预防控制机构和社区卫生服务中心（乡镇卫生院）能力建设", "优化疾病预防控制机构职能", ["完善人才培养使用机制", "提升疾病预防控制能力"]⟩
theorem rule_69ddfbab9c65_16 (x : Record) :
    review check_69ddfbab9c65_16 x = .missing ↔ gap check_69ddfbab9c65_16 x :=
  missing_iff check_69ddfbab9c65_16 x
example : tests check_69ddfbab9c65_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第十七条（节选）　市、区（县）卫生健康部门应当建立医疗卫生机构公共卫生职责清单和评价机制，推动疾病预防控制与医疗救治功能融合。
并列两项任务
-/
def check_69ddfbab9c65_17 : Rule := ⟨"市、区（县）卫生健康部门", "建立医疗卫生机构公共卫生职责清单和评价机制", "推动疾病预防控制与医疗救治功能融合", []⟩
theorem rule_69ddfbab9c65_17 (x : Record) :
    review check_69ddfbab9c65_17 x = .missing ↔ gap check_69ddfbab9c65_17 x :=
  missing_iff check_69ddfbab9c65_17 x
example : tests check_69ddfbab9c65_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第十九条（节选）　市、区（县）卫生健康部门应当建立疾病预防控制机构与医疗、第三方检测等机构协调联动检测机制，提升检测能力。
并列两项任务
-/
def check_69ddfbab9c65_19 : Rule := ⟨"市、区（县）卫生健康部门", "建立疾病预防控制机构与医疗、第三方检测等机构协调联动检测机制", "提升检测能力", []⟩
theorem rule_69ddfbab9c65_19 (x : Record) :
    review check_69ddfbab9c65_19 x = .missing ↔ gap check_69ddfbab9c65_19 x :=
  missing_iff check_69ddfbab9c65_19 x
example : tests check_69ddfbab9c65_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第二十条（节选）　邮政企业、快递企业应当落实岗前安全培训制度，加强从业人员安全生产教育培训。
并列两项任务
-/
def check_eb4dafc7cff9_20 : Rule := ⟨"邮政企业、快递企业", "落实岗前安全培训制度", "加强从业人员安全生产教育培训", []⟩
theorem rule_eb4dafc7cff9_20 (x : Record) :
    review check_eb4dafc7cff9_20 x = .missing ↔ gap check_eb4dafc7cff9_20 x :=
  missing_iff check_eb4dafc7cff9_20 x
example : tests check_eb4dafc7cff9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
