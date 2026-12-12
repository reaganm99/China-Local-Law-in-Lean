import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五十六条（节选）　利用财政性资金设立的研究开发机构、高等学校等单位应当按照规定制定本单位科技成果转化尽职免责办法，明确适用范围、认定程序、结果运用等内容。
依明示要求办理
-/
def check_dffa907e08c8_56 : Rule := ⟨"利用财政性资金设立的研究开发机构、高等学校等单位", .instruction, "按照规定制定本单位科技成果转化尽职免责办法", "明确适用范围、认定程序、结果运用等内容"⟩
theorem rule_dffa907e08c8_56 (e : Evidence) :
    review check_dffa907e08c8_56 e = .missing ↔ gap check_dffa907e08c8_56 e :=
  gap_iff check_dffa907e08c8_56 e
example : tests check_dffa907e08c8_56 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第十一条（节选）　机关、企业事业单位、社会团体和其他组织应当根据本单位特点，制订全民健身活动计划，
根据实际情况办理
-/
def check_1e18a7c7c51a_11 : Rule := ⟨"机关、企业事业单位、社会团体和其他组织", .circumstance, "根据本单位特点", "制订全民健身活动计划"⟩
theorem rule_1e18a7c7c51a_11 (e : Evidence) :
    review check_1e18a7c7c51a_11 e = .missing ↔ gap check_1e18a7c7c51a_11 e :=
  gap_iff check_1e18a7c7c51a_11 e
example : tests check_1e18a7c7c51a_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第二十四条（节选）　有条件的公共文化设施应当根据女性群体的特殊需要，设置母婴室。
根据实际情况办理
-/
def check_17f09cc88a5e_24 : Rule := ⟨"有条件的公共文化设施", .circumstance, "根据女性群体的特殊需要", "设置母婴室"⟩
theorem rule_17f09cc88a5e_24 (e : Evidence) :
    review check_17f09cc88a5e_24 e = .missing ↔ gap check_17f09cc88a5e_24 e :=
  gap_iff check_17f09cc88a5e_24 e
example : tests check_17f09cc88a5e_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十六条（节选）　地方各级人民政府、文化等有关部门应当按照国家和省的有关规定，完善相关政策和管理制度，
依明示要求办理
-/
def check_17f09cc88a5e_36 : Rule := ⟨"地方各级人民政府、文化等有关部门", .instruction, "按照国家和省的有关规定", "完善相关政策和管理制度"⟩
theorem rule_17f09cc88a5e_36 (e : Evidence) :
    review check_17f09cc88a5e_36 e = .missing ↔ gap check_17f09cc88a5e_36 e :=
  gap_iff check_17f09cc88a5e_36 e
example : tests check_17f09cc88a5e_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十三条（节选）　新建、改建、扩建公路应当按照公路工程技术标准，同步建设交通安全设施以及必要的服务、管理设施。
依明示要求办理
-/
def check_e1ae4f51926f_13 : Rule := ⟨"新建、改建、扩建公路", .instruction, "按照公路工程技术标准", "同步建设交通安全设施以及必要的服务、管理设施"⟩
theorem rule_e1ae4f51926f_13 (e : Evidence) :
    review check_e1ae4f51926f_13 e = .missing ↔ gap check_e1ae4f51926f_13 e :=
  gap_iff check_e1ae4f51926f_13 e
example : tests check_e1ae4f51926f_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十六条（节选）　公路建设项目应当依照法律、法规的规定，实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度。
依明示要求办理
-/
def check_e1ae4f51926f_16 : Rule := ⟨"公路建设项目", .instruction, "依照法律、法规的规定", "实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度"⟩
theorem rule_e1ae4f51926f_16 (e : Evidence) :
    review check_e1ae4f51926f_16 e = .missing ↔ gap check_e1ae4f51926f_16 e :=
  gap_iff check_e1ae4f51926f_16 e
example : tests check_e1ae4f51926f_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五十五条（节选）　省交通运输主管部门、公安机关应当根据省际公路路网的实际情况，加强与长三角区域以及其他相邻省交通运输主管部门、公安机关的协调，
根据实际情况办理
-/
def check_e1ae4f51926f_55 : Rule := ⟨"省交通运输主管部门、公安机关", .circumstance, "根据省际公路路网的实际情况", "加强与长三角区域以及其他相邻省交通运输主管部门、公安机关的协调"⟩
theorem rule_e1ae4f51926f_55 (e : Evidence) :
    review check_e1ae4f51926f_55 e = .missing ↔ gap check_e1ae4f51926f_55 e :=
  gap_iff check_e1ae4f51926f_55 e
example : tests check_e1ae4f51926f_55 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第九条（节选）　港口、码头、装卸站、船舶修造厂、船闸及水上服务区应当根据防治污染、保证安全、方便使用的原则，设置与其装卸货物和吞吐能力相适应的船舶污染物、废弃物接收设施，
依明示要求办理
-/
def check_7881c7da7e2e_9 : Rule := ⟨"港口、码头、装卸站、船舶修造厂、船闸及水上服务区", .instruction, "根据防治污染、保证安全、方便使用的原则", "设置与其装卸货物和吞吐能力相适应的船舶污染物、废弃物接收设施"⟩
theorem rule_7881c7da7e2e_9 (e : Evidence) :
    review check_7881c7da7e2e_9 e = .missing ↔ gap check_7881c7da7e2e_9 e :=
  gap_iff check_7881c7da7e2e_9 e
example : tests check_7881c7da7e2e_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第十八条（节选）　农业农村主管部门应当按照国家和省有关规定健全农业投入品安全使用制度，推广农业投入品科学使用技术，
依明示要求办理
-/
def check_712c51b3bf79_18 : Rule := ⟨"农业农村主管部门", .instruction, "按照国家和省有关规定健全农业投入品安全使用制度", "推广农业投入品科学使用技术"⟩
theorem rule_712c51b3bf79_18 (e : Evidence) :
    review check_712c51b3bf79_18 e = .missing ↔ gap check_712c51b3bf79_18 e :=
  gap_iff check_712c51b3bf79_18 e
example : tests check_712c51b3bf79_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四十条（节选）　农产品批发市场应当按照要求制定检测计划，科学确定检测品种、检测指标等，
依明示要求办理
-/
def check_712c51b3bf79_40 : Rule := ⟨"农产品批发市场", .instruction, "按照要求制定检测计划", "科学确定检测品种、检测指标等"⟩
theorem rule_712c51b3bf79_40 (e : Evidence) :
    review check_712c51b3bf79_40 e = .missing ↔ gap check_712c51b3bf79_40 e :=
  gap_iff check_712c51b3bf79_40 e
example : tests check_712c51b3bf79_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第五十八条（节选）　省农业农村、市场监管等部门应当根据长三角区域一体化发展等要求，加强农产品质量安全工作跨区域协作，
依明示要求办理
-/
def check_712c51b3bf79_58 : Rule := ⟨"省农业农村、市场监管等部门", .instruction, "根据长三角区域一体化发展等要求", "加强农产品质量安全工作跨区域协作"⟩
theorem rule_712c51b3bf79_58 (e : Evidence) :
    review check_712c51b3bf79_58 e = .missing ↔ gap check_712c51b3bf79_58 e :=
  gap_iff check_712c51b3bf79_58 e
example : tests check_712c51b3bf79_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十八条（节选）　农村公路应当按照有关技术标准，设置交通安全、防护工程、排水设施，
依明示要求办理
-/
def check_d1053381eeca_18 : Rule := ⟨"农村公路", .instruction, "按照有关技术标准", "设置交通安全、防护工程、排水设施"⟩
theorem rule_d1053381eeca_18 (e : Evidence) :
    review check_d1053381eeca_18 e = .missing ↔ gap check_d1053381eeca_18 e :=
  gap_iff check_d1053381eeca_18 e
example : tests check_d1053381eeca_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十四条（节选）　县（市、区）交通运输主管部门应当按照国家、省有关规划、技术规范和管理要求，加强农村公路交通运行监测，
依明示要求办理
-/
def check_d1053381eeca_34 : Rule := ⟨"县（市、区）交通运输主管部门", .instruction, "按照国家、省有关规划、技术规范和管理要求", "加强农村公路交通运行监测"⟩
theorem rule_d1053381eeca_34 (e : Evidence) :
    review check_d1053381eeca_34 e = .missing ↔ gap check_d1053381eeca_34 e :=
  gap_iff check_d1053381eeca_34 e
example : tests check_d1053381eeca_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十九条（节选）　农村公路养护应当按照防治结合、全面养护、保障畅通的要求，坚持专业养护与群众养护、日常养护与集中养护相结合，
依明示要求办理
-/
def check_d1053381eeca_39 : Rule := ⟨"农村公路养护", .instruction, "按照防治结合、全面养护、保障畅通的要求", "坚持专业养护与群众养护、日常养护与集中养护相结合"⟩
theorem rule_d1053381eeca_39 (e : Evidence) :
    review check_d1053381eeca_39 e = .missing ↔ gap check_d1053381eeca_39 e :=
  gap_iff check_d1053381eeca_39 e
example : tests check_d1053381eeca_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十七条（节选）　县（市、区）交通运输、文化和旅游、农业农村、体育等有关部门以及乡镇人民政府，应当结合农村公路实际，整合农村公路沿线服务设施和服务资源，
结合特定情况办理
-/
def check_d1053381eeca_47 : Rule := ⟨"县（市、区）交通运输、文化和旅游、农业农村、体育等有关部门以及乡镇人民政府，", .consider, "结合农村公路实际", "整合农村公路沿线服务设施和服务资源"⟩
theorem rule_d1053381eeca_47 (e : Evidence) :
    review check_d1053381eeca_47 e = .missing ↔ gap check_d1053381eeca_47 e :=
  gap_iff check_d1053381eeca_47 e
example : tests check_d1053381eeca_47 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第二十六条（节选）　县（市、区）人民政府应当按照节约利用土地、符合农村水利工程管理与保护实际的原则，组织划定农田水利工程管理范围，
依明示要求办理
-/
def check_f9e081984c0b_26 : Rule := ⟨"县（市、区）人民政府", .instruction, "按照节约利用土地、符合农村水利工程管理与保护实际的原则", "组织划定农田水利工程管理范围"⟩
theorem rule_f9e081984c0b_26 (e : Evidence) :
    review check_f9e081984c0b_26 e = .missing ↔ gap check_f9e081984c0b_26 e :=
  gap_iff check_f9e081984c0b_26 e
example : tests check_f9e081984c0b_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第八条（节选）　县级以上地方人民政府及其有关部门制定医疗保障相关政策，应当依照法定权限和程序，科学进行评估论证，
依明示要求办理
-/
def check_270edf5e71bd_8 : Rule := ⟨"县级以上地方人民政府及其有关部门制定医疗保障相关政策，", .instruction, "依照法定权限和程序", "科学进行评估论证"⟩
theorem rule_270edf5e71bd_8 (e : Evidence) :
    review check_270edf5e71bd_8 e = .missing ↔ gap check_270edf5e71bd_8 e :=
  gap_iff check_270edf5e71bd_8 e
example : tests check_270edf5e71bd_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十一条（节选）　历史文化名城、名镇和历史文化保护区所在地人民政府应当依据已批准的保护规划，组织编制控制性详细规划，
依明示要求办理
-/
def check_2890a8c09f0c_21 : Rule := ⟨"历史文化名城、名镇和历史文化保护区所在地人民政府", .instruction, "依据已批准的保护规划", "组织编制控制性详细规划"⟩
theorem rule_2890a8c09f0c_21 (e : Evidence) :
    review check_2890a8c09f0c_21 e = .missing ↔ gap check_2890a8c09f0c_21 e :=
  gap_iff check_2890a8c09f0c_21 e
example : tests check_2890a8c09f0c_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第八条（节选）　高等学校、科研院所和企业，应当根据国家和省高新技术及其产业发展规划和计划的要求，组织对高新技术项目的研究和开发。
依明示要求办理
-/
def check_84326c0042c0_8 : Rule := ⟨"高等学校、科研院所和企业，", .instruction, "根据国家和省高新技术及其产业发展规划和计划的要求", "组织对高新技术项目的研究和开发"⟩
theorem rule_84326c0042c0_8 (e : Evidence) :
    review check_84326c0042c0_8 e = .missing ↔ gap check_84326c0042c0_8 e :=
  gap_iff check_84326c0042c0_8 e
example : tests check_84326c0042c0_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第三十九条（节选）　高等教育应当根据经济和技术发展需要，加快培养发展高新技术所需要的各类人才。
根据实际情况办理
-/
def check_84326c0042c0_39 : Rule := ⟨"高等教育", .circumstance, "根据经济和技术发展需要", "加快培养发展高新技术所需要的各类人才"⟩
theorem rule_84326c0042c0_39 (e : Evidence) :
    review check_84326c0042c0_39 e = .missing ↔ gap check_84326c0042c0_39 e :=
  gap_iff check_84326c0042c0_39 e
example : tests check_84326c0042c0_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第三十三条（节选）　民政部门、社科联和其他业务主管单位应当按照各自职责，加强对社科学术社团、民办社科研究机构的指导服务、监督管理，
依明示要求办理
-/
def check_2d0a2d9c3018_33 : Rule := ⟨"民政部门、社科联和其他业务主管单位", .instruction, "按照各自职责", "加强对社科学术社团、民办社科研究机构的指导服务、监督管理"⟩
theorem rule_2d0a2d9c3018_33 (e : Evidence) :
    review check_2d0a2d9c3018_33 e = .missing ↔ gap check_2d0a2d9c3018_33 e :=
  gap_iff check_2d0a2d9c3018_33 e
example : tests check_2d0a2d9c3018_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第三十六条（节选）　哲学社会科学工作主管部门、教育部门、社科联和哲学社会科学机构，应当按照规定完善资金管理制度，落实项目经费管理自主权，
依明示要求办理
-/
def check_2d0a2d9c3018_36 : Rule := ⟨"哲学社会科学工作主管部门、教育部门、社科联和哲学社会科学机构，", .instruction, "按照规定完善资金管理制度", "落实项目经费管理自主权"⟩
theorem rule_2d0a2d9c3018_36 (e : Evidence) :
    review check_2d0a2d9c3018_36 e = .missing ↔ gap check_2d0a2d9c3018_36 e :=
  gap_iff check_2d0a2d9c3018_36 e
example : tests check_2d0a2d9c3018_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第六十条（节选）　省发展改革、工业和信息化、生态环境、科技、自然资源、商务、国有资产、市场监管等部门，应当按照职责分工，协同推进退役风电、光伏设备循环利用。
依明示要求办理
-/
def check_b3896a6eb331_60 : Rule := ⟨"省发展改革、工业和信息化、生态环境、科技、自然资源、商务、国有资产、市场监管等部门，", .instruction, "按照职责分工", "协同推进退役风电、光伏设备循环利用"⟩
theorem rule_b3896a6eb331_60 (e : Evidence) :
    review check_b3896a6eb331_60 e = .missing ↔ gap check_b3896a6eb331_60 e :=
  gap_iff check_b3896a6eb331_60 e
example : tests check_b3896a6eb331_60 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第七十三条（节选）　利用危险废物的，应当按照国家和省有关规定、生态环境保护标准的要求，采取有效措施减少、去除其中有毒有害物质，
依明示要求办理
-/
def check_b3896a6eb331_73 : Rule := ⟨"利用危险废物的，", .instruction, "按照国家和省有关规定、生态环境保护标准的要求", "采取有效措施减少、去除其中有毒有害物质"⟩
theorem rule_b3896a6eb331_73 (e : Evidence) :
    review check_b3896a6eb331_73 e = .missing ↔ gap check_b3896a6eb331_73 e :=
  gap_iff check_b3896a6eb331_73 e
example : tests check_b3896a6eb331_73 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第十条（节选）　行政区划的命名、更名，应当按照《行政区划管理条例》的规定，提交风险评估报告、专家论证报告、征求社会公众等意见报告。
依明示要求办理
-/
def check_fb58d434371f_10 : Rule := ⟨"行政区划的命名、更名，", .instruction, "按照《行政区划管理条例》的规定", "提交风险评估报告、专家论证报告、征求社会公众等意见报告"⟩
theorem rule_fb58d434371f_10 (e : Evidence) :
    review check_fb58d434371f_10 e = .missing ↔ gap check_fb58d434371f_10 e :=
  gap_iff check_fb58d434371f_10 e
example : tests check_fb58d434371f_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十条（节选）　编制镇总体规划、乡规划，应当按照适度集聚、节约用地、有利生产、方便生活的要求，确定镇域、乡域内的村庄布局，
依明示要求办理
-/
def check_29cc7912d1b1_10 : Rule := ⟨"编制镇总体规划、乡规划，", .instruction, "按照适度集聚、节约用地、有利生产、方便生活的要求", "确定镇域、乡域内的村庄布局"⟩
theorem rule_29cc7912d1b1_10 (e : Evidence) :
    review check_29cc7912d1b1_10 e = .missing ↔ gap check_29cc7912d1b1_10 e :=
  gap_iff check_29cc7912d1b1_10 e
example : tests check_29cc7912d1b1_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第二十四条（节选）　经批准占用基本农田的用地单位，应当按照占多少、垦多少的原则，负责开垦与所占基本农田数量与质量相当的耕地；
依明示要求办理
-/
def check_34af40edb745_24 : Rule := ⟨"经批准占用基本农田的用地单位，", .instruction, "按照占多少、垦多少的原则", "负责开垦与所占基本农田数量与质量相当的耕地"⟩
theorem rule_34af40edb745_24 (e : Evidence) :
    review check_34af40edb745_24 e = .missing ↔ gap check_34af40edb745_24 e :=
  gap_iff check_34af40edb745_24 e
example : tests check_34af40edb745_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十一条（节选）　太湖流域实行水功能区纳污能力核定制度和重点水污染物排放总量控制制度，省人民政府应当按照国家要求，采取有效措施，
依明示要求办理
-/
def check_f5c26ac4078e_21 : Rule := ⟨"太湖流域实行水功能区纳污能力核定制度和重点水污染物排放总量控制制度，省人民政府", .instruction, "按照国家要求", "采取有效措施"⟩
theorem rule_f5c26ac4078e_21 (e : Evidence) :
    review check_f5c26ac4078e_21 e = .missing ↔ gap check_f5c26ac4078e_21 e :=
  gap_iff check_f5c26ac4078e_21 e
example : tests check_f5c26ac4078e_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第四十八条（节选）　太湖流域应当按照法律、法规的规定，实行饮用水水源保护区制度。
依明示要求办理
-/
def check_f5c26ac4078e_48 : Rule := ⟨"太湖流域", .instruction, "按照法律、法规的规定", "实行饮用水水源保护区制度"⟩
theorem rule_f5c26ac4078e_48 (e : Evidence) :
    review check_f5c26ac4078e_48 e = .missing ↔ gap check_f5c26ac4078e_48 e :=
  gap_iff check_f5c26ac4078e_48 e
example : tests check_f5c26ac4078e_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第三十条（节选）　教育、人力资源社会保障、农业农村等有关部门应当根据妇女的需要，开展职业教育、实用技术、数字技能等培训，
根据实际情况办理
-/
def check_d09616cdb5f5_30 : Rule := ⟨"教育、人力资源社会保障、农业农村等有关部门", .circumstance, "根据妇女的需要", "开展职业教育、实用技术、数字技能等培训"⟩
theorem rule_d09616cdb5f5_30 (e : Evidence) :
    review check_d09616cdb5f5_30 e = .missing ↔ gap check_d09616cdb5f5_30 e :=
  gap_iff check_d09616cdb5f5_30 e
example : tests check_d09616cdb5f5_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十三条（节选）　非师范高等院校应当根据我省教师队伍建设的需要，承担部分师资培养、培训任务。
根据实际情况办理
-/
def check_59e9445b233c_13 : Rule := ⟨"非师范高等院校", .circumstance, "根据我省教师队伍建设的需要", "承担部分师资培养、培训任务"⟩
theorem rule_59e9445b233c_13 (e : Evidence) :
    review check_59e9445b233c_13 e = .missing ↔ gap check_59e9445b233c_13 e :=
  gap_iff check_59e9445b233c_13 e
example : tests check_59e9445b233c_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十二条（节选）　省林业主管部门应当按照森林分类经营管理、保护优先、注重效率和效益等原则，制定相应的林木采伐技术规程，
依明示要求办理
-/
def check_00d744c7fbe9_32 : Rule := ⟨"省林业主管部门", .instruction, "按照森林分类经营管理、保护优先、注重效率和效益等原则", "制定相应的林木采伐技术规程"⟩
theorem rule_00d744c7fbe9_32 (e : Evidence) :
    review check_00d744c7fbe9_32 e = .missing ↔ gap check_00d744c7fbe9_32 e :=
  gap_iff check_00d744c7fbe9_32 e
example : tests check_00d744c7fbe9_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第五条（节选）　用人单位应当依照法律、法规的规定，保障劳动者的合法权益。
依明示要求办理
-/
def check_496d2491ef89_5 : Rule := ⟨"用人单位", .instruction, "依照法律、法规的规定", "保障劳动者的合法权益"⟩
theorem rule_496d2491ef89_5 (e : Evidence) :
    review check_496d2491ef89_5 e = .missing ↔ gap check_496d2491ef89_5 e :=
  gap_iff check_496d2491ef89_5 e
example : tests check_496d2491ef89_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四十五条（节选）　国家机关、群团组织、企业事业单位和社会组织应当根据国家和省有关规定，履行扶持和促进残疾人就业的义务。
依明示要求办理
-/
def check_496d2491ef89_45 : Rule := ⟨"国家机关、群团组织、企业事业单位和社会组织", .instruction, "根据国家和省有关规定", "履行扶持和促进残疾人就业的义务"⟩
theorem rule_496d2491ef89_45 (e : Evidence) :
    review check_496d2491ef89_45 e = .missing ↔ gap check_496d2491ef89_45 e :=
  gap_iff check_496d2491ef89_45 e
example : tests check_496d2491ef89_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第十三条（节选）　开发区应当按照国家和省有关规定，严格建设项目产业政策、规划选址、环境评价、安全评价、用地标准等方面的条件，
依明示要求办理
-/
def check_4b9c0512a750_13 : Rule := ⟨"开发区", .instruction, "按照国家和省有关规定", "严格建设项目产业政策、规划选址、环境评价、安全评价、用地标准等方面的条件"⟩
theorem rule_4b9c0512a750_13 (e : Evidence) :
    review check_4b9c0512a750_13 e = .missing ↔ gap check_4b9c0512a750_13 e :=
  gap_iff check_4b9c0512a750_13 e
example : tests check_4b9c0512a750_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第七条（节选）　国家机关、企业事业单位和其他组织应当按照发展循环经济的要求，建立健全管理制度并采取措施，
依明示要求办理
-/
def check_e3de8dab7a2d_7 : Rule := ⟨"国家机关、企业事业单位和其他组织", .instruction, "按照发展循环经济的要求", "建立健全管理制度并采取措施"⟩
theorem rule_e3de8dab7a2d_7 (e : Evidence) :
    review check_e3de8dab7a2d_7 e = .missing ↔ gap check_e3de8dab7a2d_7 e :=
  gap_iff check_e3de8dab7a2d_7 e
example : tests check_e3de8dab7a2d_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十三条（节选）　数据处理者开展数据处理活动应当依照法律、行政法规的规定和国家标准的强制性要求，建立健全数据安全管理制度，
依明示要求办理
-/
def check_6b8312be9606_63 : Rule := ⟨"数据处理者开展数据处理活动", .instruction, "依照法律、行政法规的规定和国家标准的强制性要求", "建立健全数据安全管理制度"⟩
theorem rule_6b8312be9606_63 (e : Evidence) :
    review check_6b8312be9606_63 e = .missing ↔ gap check_6b8312be9606_63 e :=
  gap_iff check_6b8312be9606_63 e
example : tests check_6b8312be9606_63 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第七条（节选）　历史文化街区所在地的县级以上地方人民政府应当根据历史文化街区保护的需要，组织编制专门的保护规划，
根据实际情况办理
-/
def check_42e7901bd425_7 : Rule := ⟨"历史文化街区所在地的县级以上地方人民政府", .circumstance, "根据历史文化街区保护的需要", "组织编制专门的保护规划"⟩
theorem rule_42e7901bd425_7 (e : Evidence) :
    review check_42e7901bd425_7 e = .missing ↔ gap check_42e7901bd425_7 e :=
  gap_iff check_42e7901bd425_7 e
example : tests check_42e7901bd425_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第九条（节选）　无线电管理部门应当根据国家无线电频率划分规定和频谱资源规划，编制本省无线电频率使用规划，
依明示要求办理
-/
def check_e2af60b177f9_9 : Rule := ⟨"无线电管理部门", .instruction, "根据国家无线电频率划分规定和频谱资源规划", "编制本省无线电频率使用规划"⟩
theorem rule_e2af60b177f9_9 (e : Evidence) :
    review check_e2af60b177f9_9 e = .missing ↔ gap check_e2af60b177f9_9 e :=
  gap_iff check_e2af60b177f9_9 e
example : tests check_e2af60b177f9_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第七条（节选）　县级以上地方各级人民政府的其他主管部门应当按照职责分工，加强对本系统、本行业的档案工作以及所属档案馆（室）的业务指导，
依明示要求办理
-/
def check_65364a9ef3d4_7 : Rule := ⟨"县级以上地方各级人民政府的其他主管部门", .instruction, "按照职责分工", "加强对本系统、本行业的档案工作以及所属档案馆（室）的业务指导"⟩
theorem rule_65364a9ef3d4_7 (e : Evidence) :
    review check_65364a9ef3d4_7 e = .missing ↔ gap check_65364a9ef3d4_7 e :=
  gap_iff check_65364a9ef3d4_7 e
example : tests check_65364a9ef3d4_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第八条（节选）　设区的市、县（市、区）民政部门应当根据上级和本级殡葬事业发展规划、国土空间规划，编制殡葬设施建设规划，
依明示要求办理
-/
def check_13b1277af2ef_8 : Rule := ⟨"设区的市、县（市、区）民政部门", .instruction, "根据上级和本级殡葬事业发展规划、国土空间规划", "编制殡葬设施建设规划"⟩
theorem rule_13b1277af2ef_8 (e : Evidence) :
    review check_13b1277af2ef_8 e = .missing ↔ gap check_13b1277af2ef_8 e :=
  gap_iff check_13b1277af2ef_8 e
example : tests check_13b1277af2ef_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第九条（节选）　设区的市、县（市、区）、乡镇人民政府和街道办事处应当根据殡葬设施建设规划，加强公益性公墓和骨灰堂建设，
依明示要求办理
-/
def check_13b1277af2ef_9 : Rule := ⟨"设区的市、县（市、区）、乡镇人民政府和街道办事处", .instruction, "根据殡葬设施建设规划", "加强公益性公墓和骨灰堂建设"⟩
theorem rule_13b1277af2ef_9 (e : Evidence) :
    review check_13b1277af2ef_9 e = .missing ↔ gap check_13b1277af2ef_9 e :=
  gap_iff check_13b1277af2ef_9 e
example : tests check_13b1277af2ef_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第四十七条（节选）　省、设区的市人民政府应当根据本行政区域民用航空发展实际，设立民用航空发展专项资金，
根据实际情况办理
-/
def check_7995fee0d640_47 : Rule := ⟨"省、设区的市人民政府", .circumstance, "根据本行政区域民用航空发展实际", "设立民用航空发展专项资金"⟩
theorem rule_7995fee0d640_47 (e : Evidence) :
    review check_7995fee0d640_47 e = .missing ↔ gap check_7995fee0d640_47 e :=
  gap_iff check_7995fee0d640_47 e
example : tests check_7995fee0d640_47 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第七条（节选）　省水文机构应当根据全省水文事业发展规划，组织编制全省水文站网建设规划，
依明示要求办理
-/
def check_ea3356327426_7 : Rule := ⟨"省水文机构", .instruction, "根据全省水文事业发展规划", "组织编制全省水文站网建设规划"⟩
theorem rule_ea3356327426_7 (e : Evidence) :
    review check_ea3356327426_7 e = .missing ↔ gap check_ea3356327426_7 e :=
  gap_iff check_ea3356327426_7 e
example : tests check_ea3356327426_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三十九条（节选）　县级以上地方人民政府应当根据水路交通运输发展需要和国家有关规定，推进船型标准化，
依明示要求办理
-/
def check_cea0c0e1bcaa_39 : Rule := ⟨"县级以上地方人民政府", .instruction, "根据水路交通运输发展需要和国家有关规定", "推进船型标准化"⟩
theorem rule_cea0c0e1bcaa_39 (e : Evidence) :
    review check_cea0c0e1bcaa_39 e = .missing ↔ gap check_cea0c0e1bcaa_39 e :=
  gap_iff check_cea0c0e1bcaa_39 e
example : tests check_cea0c0e1bcaa_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第四十二条（节选）　船舶应当按照国家和省交通运输主管部门规定，安装并正常使用船舶身份自动识别导助航设备。
依明示要求办理
-/
def check_cea0c0e1bcaa_42 : Rule := ⟨"船舶", .instruction, "按照国家和省交通运输主管部门规定", "安装并正常使用船舶身份自动识别导助航设备"⟩
theorem rule_cea0c0e1bcaa_42 (e : Evidence) :
    review check_cea0c0e1bcaa_42 e = .missing ↔ gap check_cea0c0e1bcaa_42 e :=
  gap_iff check_cea0c0e1bcaa_42 e
example : tests check_cea0c0e1bcaa_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第十三条（节选）　相关设区的市、县（区）人民政府应当依据洪泽湖保护规划，组织划定本行政区域内洪泽湖具体保护范围，
依明示要求办理
-/
def check_5e510dac9013_13 : Rule := ⟨"相关设区的市、县（区）人民政府", .instruction, "依据洪泽湖保护规划", "组织划定本行政区域内洪泽湖具体保护范围"⟩
theorem rule_5e510dac9013_13 (e : Evidence) :
    review check_5e510dac9013_13 e = .missing ↔ gap check_5e510dac9013_13 e :=
  gap_iff check_5e510dac9013_13 e
example : tests check_5e510dac9013_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第四十六条（节选）　相关县级以上地方人民政府水行政主管部门应当根据洪泽湖集水汇水区域河湖水网水系特点，实施河湖水系连通工程，
根据实际情况办理
-/
def check_5e510dac9013_46 : Rule := ⟨"相关县级以上地方人民政府水行政主管部门", .circumstance, "根据洪泽湖集水汇水区域河湖水网水系特点", "实施河湖水系连通工程"⟩
theorem rule_5e510dac9013_46 (e : Evidence) :
    review check_5e510dac9013_46 e = .missing ↔ gap check_5e510dac9013_46 e :=
  gap_iff check_5e510dac9013_46 e
example : tests check_5e510dac9013_46 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第三十六条（节选）　设区的市、县级人民政府应当依据长江保护等有关法律法规的规定，统筹开展长江流域江苏段范围内的湿地水土保持、水污染防治、长江岸线修复等生态修复工作。
依明示要求办理
-/
def check_76bd6ac33b75_36 : Rule := ⟨"设区的市、县级人民政府", .instruction, "依据长江保护等有关法律法规的规定", "统筹开展长江流域江苏段范围内的湿地水土保持、水污染防治、长江岸线修复等生态修复工作"⟩
theorem rule_76bd6ac33b75_36 (e : Evidence) :
    review check_76bd6ac33b75_36 e = .missing ↔ gap check_76bd6ac33b75_36 e :=
  gap_iff check_76bd6ac33b75_36 e
example : tests check_76bd6ac33b75_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第二十二条（节选）　卫生城市、卫生县城、卫生乡镇（街道）、卫生村和卫生单位应当按照国家和省有关要求，推进健康城市、健康镇村、健康社区和健康单位建设，
依明示要求办理
-/
def check_2229c3ad0e74_22 : Rule := ⟨"卫生城市、卫生县城、卫生乡镇（街道）、卫生村和卫生单位", .instruction, "按照国家和省有关要求", "推进健康城市、健康镇村、健康社区和健康单位建设"⟩
theorem rule_2229c3ad0e74_22 (e : Evidence) :
    review check_2229c3ad0e74_22 e = .missing ↔ gap check_2229c3ad0e74_22 e :=
  gap_iff check_2229c3ad0e74_22 e
example : tests check_2229c3ad0e74_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第二十八条（节选）　工会、共青团、妇联等团体应当结合自身特点，组织对职工、青少年、妇女等的健康教育。
结合特定情况办理
-/
def check_2229c3ad0e74_28 : Rule := ⟨"工会、共青团、妇联等团体", .consider, "结合自身特点", "组织对职工、青少年、妇女等的健康教育"⟩
theorem rule_2229c3ad0e74_28 (e : Evidence) :
    review check_2229c3ad0e74_28 e = .missing ↔ gap check_2229c3ad0e74_28 e :=
  gap_iff check_2229c3ad0e74_28 e
example : tests check_2229c3ad0e74_28 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十九条（节选）　爱卫会应当根据当地病媒生物活动规律和预防控制工作需要，组织全社会开展病媒生物预防控制工作。
根据实际情况办理
-/
def check_2229c3ad0e74_39 : Rule := ⟨"爱卫会", .circumstance, "根据当地病媒生物活动规律和预防控制工作需要", "组织全社会开展病媒生物预防控制工作"⟩
theorem rule_2229c3ad0e74_39 (e : Evidence) :
    review check_2229c3ad0e74_39 e = .missing ↔ gap check_2229c3ad0e74_39 e :=
  gap_iff check_2229c3ad0e74_39 e
example : tests check_2229c3ad0e74_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第七条（节选）　设区的市、县（市）人民政府应当根据当地实际需要，制定和下达年度献血计划，
根据实际情况办理
-/
def check_1d40a7474914_7 : Rule := ⟨"设区的市、县（市）人民政府", .circumstance, "根据当地实际需要", "制定和下达年度献血计划"⟩
theorem rule_1d40a7474914_7 (e : Evidence) :
    review check_1d40a7474914_7 e = .missing ↔ gap check_1d40a7474914_7 e :=
  gap_iff check_1d40a7474914_7 e
example : tests check_1d40a7474914_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十七条（节选）　生态公益林经营者应当按照管护合同的要求，配备护林员，
依明示要求办理
-/
def check_d0f5e6a79d4f_17 : Rule := ⟨"生态公益林经营者", .instruction, "按照管护合同的要求", "配备护林员"⟩
theorem rule_d0f5e6a79d4f_17 (e : Evidence) :
    review check_d0f5e6a79d4f_17 e = .missing ↔ gap check_d0f5e6a79d4f_17 e :=
  gap_iff check_d0f5e6a79d4f_17 e
example : tests check_d0f5e6a79d4f_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十六条（节选）　县级以上地方人民政府及其有关部门、海事管理机构应当按照国家和省有关规定，加强含油类污染物、生活污水、洗舱水、船舶尾气等船舶污染物、废弃物的污染防治工作，
依明示要求办理
-/
def check_494db03361b4_56 : Rule := ⟨"县级以上地方人民政府及其有关部门、海事管理机构", .instruction, "按照国家和省有关规定", "加强含油类污染物、生活污水、洗舱水、船舶尾气等船舶污染物、废弃物的污染防治工作"⟩
theorem rule_494db03361b4_56 (e : Evidence) :
    review check_494db03361b4_56 e = .missing ↔ gap check_494db03361b4_56 e :=
  gap_iff check_494db03361b4_56 e
example : tests check_494db03361b4_56 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十九条（节选）　教育、人力资源社会保障部门应当按照各自职责，帮助在校社区矫正对象完成学业，
依明示要求办理
-/
def check_a6691669b07e_39 : Rule := ⟨"教育、人力资源社会保障部门", .instruction, "按照各自职责", "帮助在校社区矫正对象完成学业"⟩
theorem rule_a6691669b07e_39 (e : Evidence) :
    review check_a6691669b07e_39 e = .missing ↔ gap check_a6691669b07e_39 e :=
  gap_iff check_a6691669b07e_39 e
example : tests check_a6691669b07e_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第九条（节选）　县级以上科学技术协会是发展科普事业的主要力量，应当按照本行政区域科普发展规划，制定相应的工作计划并组织实施；
依明示要求办理
-/
def check_612dcd9a0340_9 : Rule := ⟨"县级以上科学技术协会是发展科普事业的主要力量，", .instruction, "按照本行政区域科普发展规划", "制定相应的工作计划并组织实施"⟩
theorem rule_612dcd9a0340_9 (e : Evidence) :
    review check_612dcd9a0340_9 e = .missing ↔ gap check_612dcd9a0340_9 e :=
  gap_iff check_612dcd9a0340_9 e
example : tests check_612dcd9a0340_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十条（节选）　县级以上工业、农业、教育、卫生、文化、新闻、出版、广播电视、民政、旅游等部门，应当结合本部门的实际情况，制定并组织实施本部门的科普工作计划，
结合特定情况办理
-/
def check_612dcd9a0340_10 : Rule := ⟨"县级以上工业、农业、教育、卫生、文化、新闻、出版、广播电视、民政、旅游等部门，", .consider, "结合本部门的实际情况", "制定并组织实施本部门的科普工作计划"⟩
theorem rule_612dcd9a0340_10 (e : Evidence) :
    review check_612dcd9a0340_10 e = .missing ↔ gap check_612dcd9a0340_10 e :=
  gap_iff check_612dcd9a0340_10 e
example : tests check_612dcd9a0340_10 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第二十条（节选）　文化馆站、演出团体等文化事业单位应当结合自身特点，开展科普宣传教育和演出等活动。
结合特定情况办理
-/
def check_612dcd9a0340_20 : Rule := ⟨"文化馆站、演出团体等文化事业单位", .consider, "结合自身特点", "开展科普宣传教育和演出等活动"⟩
theorem rule_612dcd9a0340_20 (e : Evidence) :
    review check_612dcd9a0340_20 e = .missing ↔ gap check_612dcd9a0340_20 e :=
  gap_iff check_612dcd9a0340_20 e
example : tests check_612dcd9a0340_20 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四十一条（节选）　卫生健康部门应当按照国家有关规定，做好严重精神障碍发病报告管理工作。
依明示要求办理
-/
def check_ac36e71ba5c1_41 : Rule := ⟨"卫生健康部门", .instruction, "按照国家有关规定", "做好严重精神障碍发病报告管理工作"⟩
theorem rule_ac36e71ba5c1_41 (e : Evidence) :
    review check_ac36e71ba5c1_41 e = .missing ↔ gap check_ac36e71ba5c1_41 e :=
  gap_iff check_ac36e71ba5c1_41 e
example : tests check_ac36e71ba5c1_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第四十九条（节选）　县级以上地方红十字会监事会应当依照法律、法规和中国红十字会章程履行监督职责，加强对捐赠财产的接受、管理、使用等情况的监督。
依明示要求办理
-/
def check_b65dfe32da79_49 : Rule := ⟨"县级以上地方红十字会监事会", .instruction, "依照法律、法规和中国红十字会章程履行监督职责", "加强对捐赠财产的接受、管理、使用等情况的监督"⟩
theorem rule_b65dfe32da79_49 (e : Evidence) :
    review check_b65dfe32da79_49 e = .missing ↔ gap check_b65dfe32da79_49 e :=
  gap_iff check_b65dfe32da79_49 e
example : tests check_b65dfe32da79_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第三十四条（节选）　地方各级人民政府应当根据老年福利对象的服务需求和养老服务培训、示范的需要，加快公办养老服务机构建设，
根据实际情况办理
-/
def check_a0eebf2a4b94_34 : Rule := ⟨"地方各级人民政府", .circumstance, "根据老年福利对象的服务需求和养老服务培训、示范的需要", "加快公办养老服务机构建设"⟩
theorem rule_a0eebf2a4b94_34 (e : Evidence) :
    review check_a0eebf2a4b94_34 e = .missing ↔ gap check_a0eebf2a4b94_34 e :=
  gap_iff check_a0eebf2a4b94_34 e
example : tests check_a0eebf2a4b94_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第六十七条（节选）　行政机关制定行政规范性文件，应当根据实际需要进行立项审查、编制年度计划，明确起草单位。
依明示要求办理
-/
def check_9058c6e11002_67 : Rule := ⟨"行政机关制定行政规范性文件，", .instruction, "根据实际需要进行立项审查、编制年度计划", "明确起草单位"⟩
theorem rule_9058c6e11002_67 (e : Evidence) :
    review check_9058c6e11002_67 e = .missing ↔ gap check_9058c6e11002_67 e :=
  gap_iff check_9058c6e11002_67 e
example : tests check_9058c6e11002_67 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第六条（节选）　从事计量器具的制造、安装、修理、销售、进口的单位和个人，应当按照《中华人民共和国计量法》及其实施细则等有关法律、法规的规定，保证计量器具性能合格。
依明示要求办理
-/
def check_cd12087beec2_6 : Rule := ⟨"从事计量器具的制造、安装、修理、销售、进口的单位和个人，", .instruction, "按照《中华人民共和国计量法》及其实施细则等有关法律、法规的规定", "保证计量器具性能合格"⟩
theorem rule_cd12087beec2_6 (e : Evidence) :
    review check_cd12087beec2_6 e = .missing ↔ gap check_cd12087beec2_6 e :=
  gap_iff check_cd12087beec2_6 e
example : tests check_cd12087beec2_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第四十一条（节选）　人力资源社会保障、教育、工业和信息化等部门应当根据软件产业特点，建立完善以创新价值、能力、贡献为导向的软件产业人才评价机制，
根据实际情况办理
-/
def check_07f71b14e6f5_41 : Rule := ⟨"人力资源社会保障、教育、工业和信息化等部门", .circumstance, "根据软件产业特点", "建立完善以创新价值、能力、贡献为导向的软件产业人才评价机制"⟩
theorem rule_07f71b14e6f5_41 (e : Evidence) :
    review check_07f71b14e6f5_41 e = .missing ↔ gap check_07f71b14e6f5_41 e :=
  gap_iff check_07f71b14e6f5_41 e
example : tests check_07f71b14e6f5_41 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十七条（节选）　沿线地区生态环境主管部门应当根据国家有关规定，加强对本行政区域入河排污口的监督监测和现场检查。
依明示要求办理
-/
def check_0da37261e464_17 : Rule := ⟨"沿线地区生态环境主管部门", .instruction, "根据国家有关规定", "加强对本行政区域入河排污口的监督监测和现场检查"⟩
theorem rule_0da37261e464_17 (e : Evidence) :
    review check_0da37261e464_17 e = .missing ↔ gap check_0da37261e464_17 e :=
  gap_iff check_0da37261e464_17 e
example : tests check_0da37261e464_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第四十六条（节选）　沿江县级以上地方人民政府及其有关部门、海事管理机构应当依据各自职责，开展船舶尾气、含油类污染物等船舶污染物监测，
依明示要求办理
-/
def check_f7c43b52ef60_46 : Rule := ⟨"沿江县级以上地方人民政府及其有关部门、海事管理机构", .instruction, "依据各自职责", "开展船舶尾气、含油类污染物等船舶污染物监测"⟩
theorem rule_f7c43b52ef60_46 (e : Evidence) :
    review check_f7c43b52ef60_46 e = .missing ↔ gap check_f7c43b52ef60_46 e :=
  gap_iff check_f7c43b52ef60_46 e
example : tests check_f7c43b52ef60_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十七条（节选）　各级防汛指挥机构的组成部门和单位，应当按照各自的职责分工，承担相应的防汛任务。
依明示要求办理
-/
def check_3744af96fb70_27 : Rule := ⟨"各级防汛指挥机构的组成部门和单位，", .instruction, "按照各自的职责分工", "承担相应的防汛任务"⟩
theorem rule_3744af96fb70_27 (e : Evidence) :
    review check_3744af96fb70_27 e = .missing ↔ gap check_3744af96fb70_27 e :=
  gap_iff check_3744af96fb70_27 e
example : tests check_3744af96fb70_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十条（节选）　省、设区的市人民政府应当按照全国地震烈度速报系统建设的要求，建立和完善地震烈度速报系统，
依明示要求办理
-/
def check_63d1cbdae674_20 : Rule := ⟨"省、设区的市人民政府", .instruction, "按照全国地震烈度速报系统建设的要求", "建立和完善地震烈度速报系统"⟩
theorem rule_63d1cbdae674_20 (e : Evidence) :
    review check_63d1cbdae674_20 e = .missing ↔ gap check_63d1cbdae674_20 e :=
  gap_iff check_63d1cbdae674_20 e
example : tests check_63d1cbdae674_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第四十三条（节选）　重大、较大及一般地震灾害发生后，省人民政府应当根据实际需要和国家有关规定，组织有关部门和地震灾区的市、县（市）人民政府，
依明示要求办理
-/
def check_63d1cbdae674_43 : Rule := ⟨"重大、较大及一般地震灾害发生后，省人民政府", .instruction, "根据实际需要和国家有关规定", "组织有关部门和地震灾区的市、县（市）人民政府"⟩
theorem rule_63d1cbdae674_43 (e : Evidence) :
    review check_63d1cbdae674_43 e = .missing ↔ gap check_63d1cbdae674_43 e :=
  gap_iff check_63d1cbdae674_43 e
example : tests check_63d1cbdae674_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第四十六条（节选）　县级以上地方人民政府建设、交通、水利、地震等有关部门和电力、铁路等有关单位应当按照职责分工，加强工程勘查、设计、施工、监理和竣工验收等环节的抗震设防质量监督管理。
依明示要求办理
-/
def check_63d1cbdae674_46 : Rule := ⟨"县级以上地方人民政府建设、交通、水利、地震等有关部门和电力、铁路等有关单位", .instruction, "按照职责分工", "加强工程勘查、设计、施工、监理和竣工验收等环节的抗震设防质量监督管理"⟩
theorem rule_63d1cbdae674_46 (e : Evidence) :
    review check_63d1cbdae674_46 e = .missing ↔ gap check_63d1cbdae674_46 e :=
  gap_iff check_63d1cbdae674_46 e
example : tests check_63d1cbdae674_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
