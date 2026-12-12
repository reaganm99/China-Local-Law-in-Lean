import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第六条（节选）　保税区管委会应当按照精简、统一、效能的原则，设立和调整行政管理机构，
依明示要求办理
-/
def check_c92b2b524862_6 : Rule := ⟨"保税区管委会", .instruction, "按照精简、统一、效能的原则", "设立和调整行政管理机构"⟩
theorem rule_c92b2b524862_6 (e : Evidence) :
    review check_c92b2b524862_6 e = .missing ↔ gap check_c92b2b524862_6 e :=
  gap_iff check_c92b2b524862_6 e
example : tests check_c92b2b524862_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二十条（节选）　高新区管理委员会应当按照统一衔接、功能互补、相互协调的要求，推进国民经济和社会发展规划、城市总体规划、主体功能区规划、土地利用规划、生态建设规划等规划的融合。
依明示要求办理
-/
def check_97021d2cfcef_20 : Rule := ⟨"高新区管理委员会", .instruction, "按照统一衔接、功能互补、相互协调的要求", "推进国民经济和社会发展规划、城市总体规划、主体功能区规划、土地利用规划、生态建设规划等规划的融合"⟩
theorem rule_97021d2cfcef_20 (e : Evidence) :
    review check_97021d2cfcef_20 e = .missing ↔ gap check_97021d2cfcef_20 e :=
  gap_iff check_97021d2cfcef_20 e
example : tests check_97021d2cfcef_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第三条（节选）　交通运输、水利、卫生健康、经济和信息化、农业农村、自然资源和规划、住房和城乡建设、市场监督管理等管理部门，应当按照各自职责，协同生态环境主管部门对余姚江水污染防治实施监督管理。
依明示要求办理
-/
def check_9ffaadf3ac04_3 : Rule := ⟨"交通运输、水利、卫生健康、经济和信息化、农业农村、自然资源和规划、住房和城乡建设、市场监督管理等管理部门，", .instruction, "按照各自职责", "协同生态环境主管部门对余姚江水污染防治实施监督管理"⟩
theorem rule_9ffaadf3ac04_3 (e : Evidence) :
    review check_9ffaadf3ac04_3 e = .missing ↔ gap check_9ffaadf3ac04_3 e :=
  gap_iff check_9ffaadf3ac04_3 e
example : tests check_9ffaadf3ac04_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第十五条（节选）　市、区（县、市）人民政府应当按照国家和省有关规定，加强饮用水水源保护，
依明示要求办理
-/
def check_6a34b440c0dd_15 : Rule := ⟨"市、区（县、市）人民政府", .instruction, "按照国家和省有关规定", "加强饮用水水源保护"⟩
theorem rule_6a34b440c0dd_15 (e : Evidence) :
    review check_6a34b440c0dd_15 e = .missing ↔ gap check_6a34b440c0dd_15 e :=
  gap_iff check_6a34b440c0dd_15 e
example : tests check_6a34b440c0dd_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第十条（节选）　电信网之间应当按照技术可行和相互配合的原则，实行互联互通。
依明示要求办理
-/
def check_ee8ab006d478_10 : Rule := ⟨"电信网之间", .instruction, "按照技术可行和相互配合的原则", "实行互联互通"⟩
theorem rule_ee8ab006d478_10 (e : Evidence) :
    review check_ee8ab006d478_10 e = .missing ↔ gap check_ee8ab006d478_10 e :=
  gap_iff check_ee8ab006d478_10 e
example : tests check_ee8ab006d478_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十三条（节选）　信息系统的主管部门和运营、使用单位应当根据国家有关规定，确定本部门、本单位信息系统的安全等级。
依明示要求办理
-/
def check_ee8ab006d478_33 : Rule := ⟨"信息系统的主管部门和运营、使用单位", .instruction, "根据国家有关规定", "确定本部门、本单位信息系统的安全等级"⟩
theorem rule_ee8ab006d478_33 (e : Evidence) :
    review check_ee8ab006d478_33 e = .missing ↔ gap check_ee8ab006d478_33 e :=
  gap_iff check_ee8ab006d478_33 e
example : tests check_ee8ab006d478_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第六条（节选）　市和区县（市）人民政府、镇（乡）人民政府、街道办事处应当根据实际情况，支持综合性、专项性体育社会组织建设，
根据实际情况办理
-/
def check_9278970dc434_6 : Rule := ⟨"市和区县（市）人民政府、镇（乡）人民政府、街道办事处", .circumstance, "根据实际情况", "支持综合性、专项性体育社会组织建设"⟩
theorem rule_9278970dc434_6 (e : Evidence) :
    review check_9278970dc434_6 e = .missing ↔ gap check_9278970dc434_6 e :=
  gap_iff check_9278970dc434_6 e
example : tests check_9278970dc434_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第三十三条（节选）　公共汽车客运线路站点应当根据场站规划、沿线单位和村镇的分布情况，遵循方便乘客、站距合理的原则设置。
根据实际情况办理
-/
def check_0c395085d9ab_33 : Rule := ⟨"公共汽车客运线路站点", .circumstance, "根据场站规划、沿线单位和村镇的分布情况", "遵循方便乘客、站距合理的原则设置"⟩
theorem rule_0c395085d9ab_33 (e : Evidence) :
    review check_0c395085d9ab_33 e = .missing ↔ gap check_0c395085d9ab_33 e :=
  gap_iff check_0c395085d9ab_33 e
example : tests check_0c395085d9ab_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第三十条（节选）　再生资源回收、利用主管部门和市容环境卫生、生态环境保护、市场监督管理、消防救援等有关部门应当按照规定职责，加强对再生资源回收、利用的事中事后监督检查，
依明示要求办理
-/
def check_d560f8826a40_30 : Rule := ⟨"再生资源回收、利用主管部门和市容环境卫生、生态环境保护、市场监督管理、消防救援等有关部门", .instruction, "按照规定职责", "加强对再生资源回收、利用的事中事后监督检查"⟩
theorem rule_d560f8826a40_30 (e : Evidence) :
    review check_d560f8826a40_30 e = .missing ↔ gap check_d560f8826a40_30 e :=
  gap_iff check_d560f8826a40_30 e
example : tests check_d560f8826a40_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第三十条（节选）　区（县、市）地名行政主管部门应当根据历史地名保护利用工作需要，编制历史地名保护利用专项方案，
根据实际情况办理
-/
def check_f0863ea7d5ca_30 : Rule := ⟨"区（县、市）地名行政主管部门", .circumstance, "根据历史地名保护利用工作需要", "编制历史地名保护利用专项方案"⟩
theorem rule_f0863ea7d5ca_30 (e : Evidence) :
    review check_f0863ea7d5ca_30 e = .missing ↔ gap check_f0863ea7d5ca_30 e :=
  gap_iff check_f0863ea7d5ca_30 e
example : tests check_f0863ea7d5ca_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第十条（节选）　城市开发建设和更新改造应当按照排水和再生水利用专项规划、海绵城市专项规划的要求，同步配套建设排水设施和海绵设施。
依明示要求办理
-/
def check_6ce645655e0c_10 : Rule := ⟨"城市开发建设和更新改造", .instruction, "按照排水和再生水利用专项规划、海绵城市专项规划的要求", "同步配套建设排水设施和海绵设施"⟩
theorem rule_6ce645655e0c_10 (e : Evidence) :
    review check_6ce645655e0c_10 e = .missing ↔ gap check_6ce645655e0c_10 e :=
  gap_iff check_6ce645655e0c_10 e
example : tests check_6ce645655e0c_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第十五条（节选）　汽车修理和清洗、洗浴洗涤、美容美发、酒店、加油站、垃圾中转站、施工场地、农贸市场等单位，应当按照相关技术规范，配建相应的隔油池、格栅井、沉泥井、沉砂池、毛发收集池等污水预处理设施，
依明示要求办理
-/
def check_6ce645655e0c_15 : Rule := ⟨"汽车修理和清洗、洗浴洗涤、美容美发、酒店、加油站、垃圾中转站、施工场地、农贸市场等单位，", .instruction, "按照相关技术规范", "配建相应的隔油池、格栅井、沉泥井、沉砂池、毛发收集池等污水预处理设施"⟩
theorem rule_6ce645655e0c_15 (e : Evidence) :
    review check_6ce645655e0c_15 e = .missing ↔ gap check_6ce645655e0c_15 e :=
  gap_iff check_6ce645655e0c_15 e
example : tests check_6ce645655e0c_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第十七条（节选）　实施主体应当根据国土空间详细规划、城市更新片区策划等要求，编制项目实施方案，
依明示要求办理
-/
def check_f29068d5e79f_17 : Rule := ⟨"实施主体", .instruction, "根据国土空间详细规划、城市更新片区策划等要求", "编制项目实施方案"⟩
theorem rule_f29068d5e79f_17 (e : Evidence) :
    review check_f29068d5e79f_17 e = .missing ↔ gap check_f29068d5e79f_17 e :=
  gap_iff check_f29068d5e79f_17 e
example : tests check_f29068d5e79f_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十四条（节选）　实施区域综合类更新的，应当根据相关片区策划和区域功能特点，整合、优化存量资源配置，
根据实际情况办理
-/
def check_f29068d5e79f_24 : Rule := ⟨"实施区域综合类更新的，", .circumstance, "根据相关片区策划和区域功能特点", "整合、优化存量资源配置"⟩
theorem rule_f29068d5e79f_24 (e : Evidence) :
    review check_f29068d5e79f_24 e = .missing ↔ gap check_f29068d5e79f_24 e :=
  gap_iff check_f29068d5e79f_24 e
example : tests check_f29068d5e79f_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十七条（节选）　城市更新中应当根据国土空间规划和低空安全管理规定，统筹推进低空感知监测、安全保障、起降场点等低空基础设施建设，
依明示要求办理
-/
def check_f29068d5e79f_27 : Rule := ⟨"城市更新中", .instruction, "根据国土空间规划和低空安全管理规定", "统筹推进低空感知监测、安全保障、起降场点等低空基础设施建设"⟩
theorem rule_f29068d5e79f_27 (e : Evidence) :
    review check_f29068d5e79f_27 e = .missing ↔ gap check_f29068d5e79f_27 e :=
  gap_iff check_f29068d5e79f_27 e
example : tests check_f29068d5e79f_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第十四条（节选）　编制城市绿地系统规划应当依据国民经济和社会发展规划，确定城市绿化目标和布局，
依明示要求办理
-/
def check_ff74d3ef57ae_14 : Rule := ⟨"编制城市绿地系统规划", .instruction, "依据国民经济和社会发展规划", "确定城市绿化目标和布局"⟩
theorem rule_ff74d3ef57ae_14 (e : Evidence) :
    review check_ff74d3ef57ae_14 e = .missing ↔ gap check_ff74d3ef57ae_14 e :=
  gap_iff check_ff74d3ef57ae_14 e
example : tests check_ff74d3ef57ae_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十二条（节选）　区（县、市）卫生健康主管部门应当按照国家规定，建立巡回医疗卫生服务制度，
依明示要求办理
-/
def check_13ec7d6d111d_12 : Rule := ⟨"区（县、市）卫生健康主管部门", .instruction, "按照国家规定", "建立巡回医疗卫生服务制度"⟩
theorem rule_13ec7d6d111d_12 (e : Evidence) :
    review check_13ec7d6d111d_12 e = .missing ↔ gap check_13ec7d6d111d_12 e :=
  gap_iff check_13ec7d6d111d_12 e
example : tests check_13ec7d6d111d_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十三条（节选）　区（县、市）人民政府应当根据辖区内基层医疗卫生服务需求，整合资源，
根据实际情况办理
-/
def check_13ec7d6d111d_13 : Rule := ⟨"区（县、市）人民政府", .circumstance, "根据辖区内基层医疗卫生服务需求", "整合资源"⟩
theorem rule_13ec7d6d111d_13 (e : Evidence) :
    review check_13ec7d6d111d_13 e = .missing ↔ gap check_13ec7d6d111d_13 e :=
  gap_iff check_13ec7d6d111d_13 e
example : tests check_13ec7d6d111d_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十五条（节选）　市和区（县、市）人民政府及其卫生健康等主管部门应当按照规定职责，组织实施基本公共卫生服务项目。
依明示要求办理
-/
def check_13ec7d6d111d_15 : Rule := ⟨"市和区（县、市）人民政府及其卫生健康等主管部门", .instruction, "按照规定职责", "组织实施基本公共卫生服务项目"⟩
theorem rule_13ec7d6d111d_15 (e : Evidence) :
    review check_13ec7d6d111d_15 e = .missing ↔ gap check_13ec7d6d111d_15 e :=
  gap_iff check_13ec7d6d111d_15 e
example : tests check_13ec7d6d111d_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第二十三条（节选）　乡镇卫生院、街道社区卫生服务中心和相关专业公共卫生机构应当根据精神卫生服务的需求，开展心理健康咨询服务和其他精神卫生服务，
根据实际情况办理
-/
def check_13ec7d6d111d_23 : Rule := ⟨"乡镇卫生院、街道社区卫生服务中心和相关专业公共卫生机构", .circumstance, "根据精神卫生服务的需求", "开展心理健康咨询服务和其他精神卫生服务"⟩
theorem rule_13ec7d6d111d_23 (e : Evidence) :
    review check_13ec7d6d111d_23 e = .missing ↔ gap check_13ec7d6d111d_23 e :=
  gap_iff check_13ec7d6d111d_23 e
example : tests check_13ec7d6d111d_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第十二条（节选）　市环境保护主管部门应当根据省核定的本市不同时期主要大气污染物排放总量、大气环境质量以及社会经济发展水平，拟订本市不同时期重点大气污染物总量控制指标，
根据实际情况办理
-/
def check_32273f68a95a_12 : Rule := ⟨"市环境保护主管部门", .circumstance, "根据省核定的本市不同时期主要大气污染物排放总量、大气环境质量以及社会经济发展水平", "拟订本市不同时期重点大气污染物总量控制指标"⟩
theorem rule_32273f68a95a_12 (e : Evidence) :
    review check_32273f68a95a_12 e = .missing ↔ gap check_32273f68a95a_12 e :=
  gap_iff check_32273f68a95a_12 e
example : tests check_32273f68a95a_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十八条（节选）　钢铁、建材、有色金属、石油、化工和矿山开采等易产生大气污染物的行业，应当按照国家规定，采取有利于减少持久性有机污染物排放的技术和工艺、清洁生产工艺、集中收集处理等措施，
依明示要求办理
-/
def check_32273f68a95a_28 : Rule := ⟨"钢铁、建材、有色金属、石油、化工和矿山开采等易产生大气污染物的行业，", .instruction, "按照国家规定", "采取有利于减少持久性有机污染物排放的技术和工艺、清洁生产工艺、集中收集处理等措施"⟩
theorem rule_32273f68a95a_28 (e : Evidence) :
    review check_32273f68a95a_28 e = .missing ↔ gap check_32273f68a95a_28 e :=
  gap_iff check_32273f68a95a_28 e
example : tests check_32273f68a95a_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十五条（节选）　发生学校安全事故，学校应当根据现有条件和能力，及时采取措施救护受伤害的教职员工和学生，
根据实际情况办理
-/
def check_d0bbd11e06a9_35 : Rule := ⟨"发生学校安全事故，学校", .circumstance, "根据现有条件和能力", "及时采取措施救护受伤害的教职员工和学生"⟩
theorem rule_d0bbd11e06a9_35 (e : Evidence) :
    review check_d0bbd11e06a9_35 e = .missing ↔ gap check_d0bbd11e06a9_35 e :=
  gap_iff check_d0bbd11e06a9_35 e
example : tests check_d0bbd11e06a9_35 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第八条（节选）　市和区县（市）广播电视、经济和信息化、通信管理主管部门应当按照各自职责分工，加强行业监管，
依明示要求办理
-/
def check_645e77e2a964_8 : Rule := ⟨"市和区县（市）广播电视、经济和信息化、通信管理主管部门", .instruction, "按照各自职责分工", "加强行业监管"⟩
theorem rule_645e77e2a964_8 (e : Evidence) :
    review check_645e77e2a964_8 e = .missing ↔ gap check_645e77e2a964_8 e :=
  gap_iff check_645e77e2a964_8 e
example : tests check_645e77e2a964_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第十四条（节选）　征地补偿安置公告期满后，市、区（县、市）人民政府应当根据法律、法规规定和征求意见、听证等情况，确定征地房屋补偿安置方案，
根据实际情况办理
-/
def check_1c9aab94460e_14 : Rule := ⟨"征地补偿安置公告期满后，市、区（县、市）人民政府", .circumstance, "根据法律、法规规定和征求意见、听证等情况", "确定征地房屋补偿安置方案"⟩
theorem rule_1c9aab94460e_14 (e : Evidence) :
    review check_1c9aab94460e_14 e = .missing ↔ gap check_1c9aab94460e_14 e :=
  gap_iff check_1c9aab94460e_14 e
example : tests check_1c9aab94460e_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第十一条（节选）　市教育督导机构应当根据国家和省有关规定，建立教育督导评价指标体系，
依明示要求办理
-/
def check_d3bba3643b31_11 : Rule := ⟨"市教育督导机构", .instruction, "根据国家和省有关规定", "建立教育督导评价指标体系"⟩
theorem rule_d3bba3643b31_11 (e : Evidence) :
    review check_d3bba3643b31_11 e = .missing ↔ gap check_d3bba3643b31_11 e :=
  gap_iff check_d3bba3643b31_11 e
example : tests check_d3bba3643b31_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十六条（节选）　市和区（县、市）人民政府应当根据国家、省有关规定，建立健全公共数据资源体系，
依明示要求办理
-/
def check_17a0f069791d_16 : Rule := ⟨"市和区（县、市）人民政府", .instruction, "根据国家、省有关规定", "建立健全公共数据资源体系"⟩
theorem rule_17a0f069791d_16 (e : Evidence) :
    review check_17a0f069791d_16 e = .missing ↔ gap check_17a0f069791d_16 e :=
  gap_iff check_17a0f069791d_16 e
example : tests check_17a0f069791d_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十八条（节选）　市数据主管部门应当根据国家、省有关公共数据分类分级要求，完善公共数据分类分级规则，
依明示要求办理
-/
def check_17a0f069791d_18 : Rule := ⟨"市数据主管部门", .instruction, "根据国家、省有关公共数据分类分级要求", "完善公共数据分类分级规则"⟩
theorem rule_17a0f069791d_18 (e : Evidence) :
    review check_17a0f069791d_18 e = .missing ↔ gap check_17a0f069791d_18 e :=
  gap_iff check_17a0f069791d_18 e
example : tests check_17a0f069791d_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十八条（节选）　市和区（县、市）人民政府及其有关部门应当按照政府采购规定，加大对数据创新产品和服务的采购力度，
依明示要求办理
-/
def check_17a0f069791d_38 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", .instruction, "按照政府采购规定", "加大对数据创新产品和服务的采购力度"⟩
theorem rule_17a0f069791d_38 (e : Evidence) :
    review check_17a0f069791d_38 e = .missing ↔ gap check_17a0f069791d_38 e :=
  gap_iff check_17a0f069791d_38 e
example : tests check_17a0f069791d_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十九条（节选）　各区（县、市）人民政府应当结合当地实际，建立爱心公园、荣誉墙等文明行为模范人物表彰和纪念设施。
结合特定情况办理
-/
def check_c76c2ac3b521_19 : Rule := ⟨"各区（县、市）人民政府", .consider, "结合当地实际", "建立爱心公园、荣誉墙等文明行为模范人物表彰和纪念设施"⟩
theorem rule_c76c2ac3b521_19 (e : Evidence) :
    review check_c76c2ac3b521_19 e = .missing ↔ gap check_c76c2ac3b521_19 e :=
  gap_iff check_c76c2ac3b521_19 e
example : tests check_c76c2ac3b521_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十一条（节选）　市和区（县、市）人民政府应当根据文明行为促进工作的实际需要和相关行政主管部门的职责，建立由各相关行政主管部门共同参与、协同配合的违法行为信息共享和执法合作工作机制。
依明示要求办理
-/
def check_c76c2ac3b521_21 : Rule := ⟨"市和区（县、市）人民政府", .instruction, "根据文明行为促进工作的实际需要和相关行政主管部门的职责", "建立由各相关行政主管部门共同参与、协同配合的违法行为信息共享和执法合作工作机制"⟩
theorem rule_c76c2ac3b521_21 (e : Evidence) :
    review check_c76c2ac3b521_21 e = .missing ↔ gap check_c76c2ac3b521_21 e :=
  gap_iff check_c76c2ac3b521_21 e
example : tests check_c76c2ac3b521_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第二十二条（节选）　海洋、水利、国土资源、农业、林业、交通、环保、电力等部门应当根据气象灾害发生的情况，加强气象次生、衍生灾害的监测和预警工作，
根据实际情况办理
-/
def check_8699ace607c4_22 : Rule := ⟨"海洋、水利、国土资源、农业、林业、交通、环保、电力等部门", .circumstance, "根据气象灾害发生的情况", "加强气象次生、衍生灾害的监测和预警工作"⟩
theorem rule_8699ace607c4_22 (e : Evidence) :
    review check_8699ace607c4_22 e = .missing ↔ gap check_8699ace607c4_22 e :=
  gap_iff check_8699ace607c4_22 e
example : tests check_8699ace607c4_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第八条（节选）　组织编制河道水域保护规划，应当根据防洪排涝、供水、水土保持和水生态环境保护等需要，确定规划区内的河道基本水面率、河道水域总体布局、水域功能、重要水域名录、保护措施以及规划控制线（蓝线）等内容。
根据实际情况办理
-/
def check_4b613b7f200e_8 : Rule := ⟨"组织编制河道水域保护规划，", .circumstance, "根据防洪排涝、供水、水土保持和水生态环境保护等需要", "确定规划区内的河道基本水面率、河道水域总体布局、水域功能、重要水域名录、保护措施以及规划控制线（蓝线）等内容"⟩
theorem rule_4b613b7f200e_8 (e : Evidence) :
    review check_4b613b7f200e_8 e = .missing ↔ gap check_4b613b7f200e_8 e :=
  gap_iff check_4b613b7f200e_8 e
example : tests check_4b613b7f200e_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第十四条（节选）　工业园区等重点污染区域应当按照污水防治要求，实施初期雨水收集和处理，
依明示要求办理
-/
def check_4b613b7f200e_14 : Rule := ⟨"工业园区等重点污染区域", .instruction, "按照污水防治要求", "实施初期雨水收集和处理"⟩
theorem rule_4b613b7f200e_14 (e : Evidence) :
    review check_4b613b7f200e_14 e = .missing ↔ gap check_4b613b7f200e_14 e :=
  gap_iff check_4b613b7f200e_14 e
example : tests check_4b613b7f200e_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第九条（节选）　法制宣传教育工作应当根据不同时期经济社会发展的状况，确定法制宣传教育的重点内容和重点对象。
根据实际情况办理
-/
def check_ad434c1bc0a2_9 : Rule := ⟨"法制宣传教育工作", .circumstance, "根据不同时期经济社会发展的状况", "确定法制宣传教育的重点内容和重点对象"⟩
theorem rule_ad434c1bc0a2_9 (e : Evidence) :
    review check_ad434c1bc0a2_9 e = .missing ↔ gap check_ad434c1bc0a2_9 e :=
  gap_iff check_ad434c1bc0a2_9 e
example : tests check_ad434c1bc0a2_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十三条（节选）　学校应当结合自身教育特点，采取多种方式开展对在校学生的法制宣传教育，
结合特定情况办理
-/
def check_ad434c1bc0a2_13 : Rule := ⟨"学校", .consider, "结合自身教育特点", "采取多种方式开展对在校学生的法制宣传教育"⟩
theorem rule_ad434c1bc0a2_13 (e : Evidence) :
    review check_ad434c1bc0a2_13 e = .missing ↔ gap check_ad434c1bc0a2_13 e :=
  gap_iff check_ad434c1bc0a2_13 e
example : tests check_ad434c1bc0a2_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十八条（节选）　工会、共青团、妇联等人民团体和其他社会团体应当结合本团体特点，开展对职工、青少年、妇女等群体的法制宣传教育。
结合特定情况办理
-/
def check_ad434c1bc0a2_18 : Rule := ⟨"工会、共青团、妇联等人民团体和其他社会团体", .consider, "结合本团体特点", "开展对职工、青少年、妇女等群体的法制宣传教育"⟩
theorem rule_ad434c1bc0a2_18 (e : Evidence) :
    review check_ad434c1bc0a2_18 e = .missing ↔ gap check_ad434c1bc0a2_18 e :=
  gap_iff check_ad434c1bc0a2_18 e
example : tests check_ad434c1bc0a2_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第十三条（节选）　新（改、扩）建项目，建设单位应当按照环境卫生设施设置标准，配套建设符合生活垃圾分类要求的垃圾房，
依明示要求办理
-/
def check_1532cc55f251_13 : Rule := ⟨"新（改、扩）建项目，建设单位", .instruction, "按照环境卫生设施设置标准", "配套建设符合生活垃圾分类要求的垃圾房"⟩
theorem rule_1532cc55f251_13 (e : Evidence) :
    review check_1532cc55f251_13 e = .missing ↔ gap check_1532cc55f251_13 e :=
  gap_iff check_1532cc55f251_13 e
example : tests check_1532cc55f251_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第四条（节选）　市和区（县、市）人民政府及其有关部门、人民法院、人民检察院、镇（乡）人民政府、街道办事处应当按照谁主管谁负责的原则，落实矛盾纠纷多元化解工作责任。
依明示要求办理
-/
def check_0e4e72e7324c_4 : Rule := ⟨"市和区（县、市）人民政府及其有关部门、人民法院、人民检察院、镇（乡）人民政府、街道办事处", .instruction, "按照谁主管谁负责的原则", "落实矛盾纠纷多元化解工作责任"⟩
theorem rule_0e4e72e7324c_4 (e : Evidence) :
    review check_0e4e72e7324c_4 e = .missing ↔ gap check_0e4e72e7324c_4 e :=
  gap_iff check_0e4e72e7324c_4 e
example : tests check_0e4e72e7324c_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、贸促会、工商业联合会、法学会等群团组织应当结合各自职责和特定群体需求，发挥组织优势，
结合特定情况办理
-/
def check_0e4e72e7324c_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、贸促会、工商业联合会、法学会等群团组织", .consider, "结合各自职责和特定群体需求", "发挥组织优势"⟩
theorem rule_0e4e72e7324c_7 (e : Evidence) :
    review check_0e4e72e7324c_7 e = .missing ↔ gap check_0e4e72e7324c_7 e :=
  gap_iff check_0e4e72e7324c_7 e
example : tests check_0e4e72e7324c_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十五条（节选）　市和区（县、市）人民政府应当按照社会信用体系建设要求，制定相关政策措施，
依明示要求办理
-/
def check_ad1ef6f1b9bd_35 : Rule := ⟨"市和区（县、市）人民政府", .instruction, "按照社会信用体系建设要求", "制定相关政策措施"⟩
theorem rule_ad1ef6f1b9bd_35 (e : Evidence) :
    review check_ad1ef6f1b9bd_35 e = .missing ↔ gap check_ad1ef6f1b9bd_35 e :=
  gap_iff check_ad1ef6f1b9bd_35 e
example : tests check_ad1ef6f1b9bd_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第二十条（节选）　科学技术主管部门、科学技术协会应当根据科普工作规划和年度工作计划，组织开展群众性、社会性、经常性的科普活动，
依明示要求办理
-/
def check_60c958db5407_20 : Rule := ⟨"科学技术主管部门、科学技术协会", .instruction, "根据科普工作规划和年度工作计划", "组织开展群众性、社会性、经常性的科普活动"⟩
theorem rule_60c958db5407_20 (e : Evidence) :
    review check_60c958db5407_20 e = .missing ↔ gap check_60c958db5407_20 e :=
  gap_iff check_60c958db5407_20 e
example : tests check_60c958db5407_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十二条（节选）　市和区（县、市）人民政府应当根据国家战略需求和本市经济社会发展需要，支持数字技术、海洋新材料、工业互联网等重点领域科技基础设施建设，
根据实际情况办理
-/
def check_934c12544aa9_12 : Rule := ⟨"市和区（县、市）人民政府", .circumstance, "根据国家战略需求和本市经济社会发展需要", "支持数字技术、海洋新材料、工业互联网等重点领域科技基础设施建设"⟩
theorem rule_934c12544aa9_12 (e : Evidence) :
    review check_934c12544aa9_12 e = .missing ↔ gap check_934c12544aa9_12 e :=
  gap_iff check_934c12544aa9_12 e
example : tests check_934c12544aa9_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十三条（节选）　市和区（县、市）人民政府及其相关部门应当按照产业数字化、绿色化发展要求，支持企业推进生产场所、流程和设施装备的智能化升级，
依明示要求办理
-/
def check_934c12544aa9_33 : Rule := ⟨"市和区（县、市）人民政府及其相关部门", .instruction, "按照产业数字化、绿色化发展要求", "支持企业推进生产场所、流程和设施装备的智能化升级"⟩
theorem rule_934c12544aa9_33 (e : Evidence) :
    review check_934c12544aa9_33 e = .missing ↔ gap check_934c12544aa9_33 e :=
  gap_iff check_934c12544aa9_33 e
example : tests check_934c12544aa9_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十一条（节选）　企业和相关单位应当按照国家有关规定，提取职工教育经费，
依明示要求办理
-/
def check_c6d7483ef278_21 : Rule := ⟨"企业和相关单位", .instruction, "按照国家有关规定", "提取职工教育经费"⟩
theorem rule_c6d7483ef278_21 (e : Evidence) :
    review check_c6d7483ef278_21 e = .missing ↔ gap check_c6d7483ef278_21 e :=
  gap_iff check_c6d7483ef278_21 e
example : tests check_c6d7483ef278_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十二条（节选）　新区管委会应当按照国家、省、市有关法律、法规的规定，做好征收集体所有土地房屋补偿管理工作。
依明示要求办理
-/
def check_434b2668630b_12 : Rule := ⟨"新区管委会", .instruction, "按照国家、省、市有关法律、法规的规定", "做好征收集体所有土地房屋补偿管理工作"⟩
theorem rule_434b2668630b_12 (e : Evidence) :
    review check_434b2668630b_12 e = .missing ↔ gap check_434b2668630b_12 e :=
  gap_iff check_434b2668630b_12 e
example : tests check_434b2668630b_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十四条（节选）　新区管委会应当按照国家产业结构调整指导目录的规定，明确新区产业政策导向、制定产业扶持政策，
依明示要求办理
-/
def check_434b2668630b_14 : Rule := ⟨"新区管委会", .instruction, "按照国家产业结构调整指导目录的规定", "明确新区产业政策导向、制定产业扶持政策"⟩
theorem rule_434b2668630b_14 (e : Evidence) :
    review check_434b2668630b_14 e = .missing ↔ gap check_434b2668630b_14 e :=
  gap_iff check_434b2668630b_14 e
example : tests check_434b2668630b_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
