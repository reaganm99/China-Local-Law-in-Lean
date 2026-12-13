import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十六条（节选）　北京中轴线保护对象按照下列要求实施保护：（一）对不可移动文物、历史建筑、古树名木，依照文物保护、历史文化名城保护和古树名木保护等相关法律法规予以严格保护；（二）严格保护遗产区内居中道路、广场等公共空间的尺度、平面布局，原则上不得在其范围内兴建永久性建筑物，各类附属设施的体量、形式、色彩应当与北京中轴线的整体风貌相协调；（三）居中道路两侧的建筑界面应当完整、连续，位置和风貌应当保持北京中轴线不同区段历史形成的传统风貌特征；（四）保持宫城、皇城、内城、外城四重城廓的平面空间结构，采取多种方式展示或者勾勒城址轮廓，强化老城历史格局；保持历史街巷的肌理、尺度和传统风貌；保护和展示依北京中轴线对称分布的城市标志物或者标志性建筑群的历史遗存；（五）按照规划要求，严格管控建筑高度、建筑体量、建筑色彩、第五立面形式等，保证景观视廊内视线通畅与景观协调，保护城市天际线，维护平缓开阔的城市空间形态，突出北京中轴线的空间统领地位；（六）恢复和保护与北京中轴线形成和发展密切相关的历史河湖水系和水文化遗产，保持历史河湖水系的位置、形态、堤岸形式等，合理控制桥、闸等水文化遗产的使用强度；（七）保护作为北京中轴线重要背景环境的历史文化街区和其他成片传统平房区的历史格局、街巷肌理和传统风貌，推动其有机更新；（八）对体现北京中轴线遗产价值的非物质文化遗产项目，进行调查和认定，推动其活态传承、融入生产生活、创造性转化与创新性发展；对国家礼仪传统、城市管理传统等进行系统研究、记录和展示；加强北京中轴线保护区域内老字号原址、原貌保护；（九）北京中轴线保护管理规划规定的其他管理要求。
连续编号分项核对·列举事项的分项归属
-/
def check_b7cac74d8305_16 : Rule :=
  ⟨"北京中轴线保护对象按照下列要求实施保护：", .candidate, ["对不可移动文物、历史建筑、古树名木，依照文物保护、历史文化名城保护和古树名木保护等相关法律法规予以严格保护", "严格保护遗产区内居中道路、广场等公共空间的尺度、平面布局，原则上不得在其范围内兴建永久性建筑物，各类附属设施的体量、形式、色彩应当与北京中轴线的整体风貌相协调", "居中道路两侧的建筑界面应当完整、连续，位置和风貌应当保持北京中轴线不同区段历史形成的传统风貌特征", "保持宫城、皇城、内城、外城四重城廓的平面空间结构，采取多种方式展示或者勾勒城址轮廓，强化老城历史格局；保持历史街巷的肌理、尺度和传统风貌；保护和展示依北京中轴线对称分布的城市标志物或者标志性建筑群的历史遗存", "按照规划要求，严格管控建筑高度、建筑体量、建筑色彩、第五立面形式等，保证景观视廊内视线通畅与景观协调，保护城市天际线，维护平缓开阔的城市空间形态，突出北京中轴线的空间统领地位", "恢复和保护与北京中轴线形成和发展密切相关的历史河湖水系和水文化遗产，保持历史河湖水系的位置、形态、堤岸形式等，合理控制桥、闸等水文化遗产的使用强度", "保护作为北京中轴线重要背景环境的历史文化街区和其他成片传统平房区的历史格局、街巷肌理和传统风貌，推动其有机更新", "对体现北京中轴线遗产价值的非物质文化遗产项目，进行调查和认定，推动其活态传承、融入生产生活、创造性转化与创新性发展；对国家礼仪传统、城市管理传统等进行系统研究、记录和展示；加强北京中轴线保护区域内老字号原址、原貌保护", "北京中轴线保护管理规划规定的其他管理要求"]⟩
theorem rule_b7cac74d8305_16 (e : Evidence) :
    confirmed check_b7cac74d8305_16 e = true ↔ e.sameCase = true ∧ e.common check_b7cac74d8305_16.head = .yes ∧
      (∃ s ∈ check_b7cac74d8305_16.items, matched check_b7cac74d8305_16 e s = true) ∧
      (requiresAll check_b7cac74d8305_16.mode = true → ∀ s ∈ check_b7cac74d8305_16.items, accounted check_b7cac74d8305_16 e s = true) :=
  confirmed_iff check_b7cac74d8305_16 e
set_option maxRecDepth 4096 in
example : tests check_b7cac74d8305_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十六条（节选）　本市加强老城整体保护，保护下列内容为重点的历史传统风貌和空间格局：（一）传统中轴线和长安街；（二）“凸”字形城廓；（三）明清皇城；（四）历史河湖水系和水文化遗产；（五）传统胡同、历史街巷和传统地名；（六）胡同—四合院建筑形态；（七）平缓开阔的空间形态；（八）景观视廊和街道对景；（九）传统建筑色彩和形态特征；（十）古树名木和大树；（十一）坛、庙等其他相关遗存。
连续编号分项核对·列举事项的分项归属
-/
def check_dfbd274d6aa0_16 : Rule :=
  ⟨"本市加强老城整体保护，保护下列内容为重点的历史传统风貌和空间格局：", .candidate, ["传统中轴线和长安街", "“凸”字形城廓", "明清皇城", "历史河湖水系和水文化遗产", "传统胡同、历史街巷和传统地名", "胡同—四合院建筑形态", "平缓开阔的空间形态", "景观视廊和街道对景", "传统建筑色彩和形态特征", "古树名木和大树", "坛、庙等其他相关遗存"]⟩
theorem rule_dfbd274d6aa0_16 (e : Evidence) :
    confirmed check_dfbd274d6aa0_16 e = true ↔ e.sameCase = true ∧ e.common check_dfbd274d6aa0_16.head = .yes ∧
      (∃ s ∈ check_dfbd274d6aa0_16.items, matched check_dfbd274d6aa0_16 e s = true) ∧
      (requiresAll check_dfbd274d6aa0_16.mode = true → ∀ s ∈ check_dfbd274d6aa0_16.items, accounted check_dfbd274d6aa0_16 e s = true) :=
  confirmed_iff check_dfbd274d6aa0_16 e
set_option maxRecDepth 4096 in
example : tests check_dfbd274d6aa0_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十四条（节选）　专利纠纷当事人可以就下列专利纠纷请求市专利管理部门调解：（一）侵犯专利权的赔偿数额纠纷；（二）专利申请权和专利权归属纠纷；（三）发明人、设计人资格纠纷；（四）职务发明创造的发明人、设计人的奖励和报酬纠纷；（五）专利权被授予之后提出，该发明专利申请公布后，专利权授予前使用发明而未支付适当费用的纠纷；（六）其他专利纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_a8bf81800eda_14 : Rule :=
  ⟨"专利纠纷当事人可以就下列专利纠纷请求市专利管理部门调解：", .candidate, ["侵犯专利权的赔偿数额纠纷", "专利申请权和专利权归属纠纷", "发明人、设计人资格纠纷", "职务发明创造的发明人、设计人的奖励和报酬纠纷", "专利权被授予之后提出，该发明专利申请公布后，专利权授予前使用发明而未支付适当费用的纠纷", "其他专利纠纷"]⟩
theorem rule_a8bf81800eda_14 (e : Evidence) :
    confirmed check_a8bf81800eda_14 e = true ↔ e.sameCase = true ∧ e.common check_a8bf81800eda_14.head = .yes ∧
      (∃ s ∈ check_a8bf81800eda_14.items, matched check_a8bf81800eda_14 e s = true) ∧
      (requiresAll check_a8bf81800eda_14.mode = true → ∀ s ∈ check_a8bf81800eda_14.items, accounted check_a8bf81800eda_14 e s = true) :=
  confirmed_iff check_a8bf81800eda_14 e
set_option maxRecDepth 4096 in
example : tests check_a8bf81800eda_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十三条（节选）　市、区卫生健康部门、中医药主管部门应当采取下列措施，加强社区卫生服务中心（站）、乡镇卫生院、村卫生室等基层医疗卫生机构的中医药服务能力建设：（一）按照国家和本市标准，在基层医疗卫生机构建设中医馆、国医堂等中医综合服务区；（二）支持具备条件的中医医疗机构牵头与基层医疗卫生机构组建医疗联合体；（三）鼓励中医医师在基层医疗卫生机构多点执业；（四）鼓励退休中医医师到基层医疗卫生机构服务；（五）对全科医生和乡村医生进行中医药知识与技能培训。
连续编号分项核对·列举事项的分项归属
-/
def check_45fd5cbb52ca_13 : Rule :=
  ⟨"市、区卫生健康部门、中医药主管部门应当采取下列措施，加强社区卫生服务中心（站）、乡镇卫生院、村卫生室等基层医疗卫生机构的中医药服务能力建设：", .candidate, ["按照国家和本市标准，在基层医疗卫生机构建设中医馆、国医堂等中医综合服务区", "支持具备条件的中医医疗机构牵头与基层医疗卫生机构组建医疗联合体", "鼓励中医医师在基层医疗卫生机构多点执业", "鼓励退休中医医师到基层医疗卫生机构服务", "对全科医生和乡村医生进行中医药知识与技能培训"]⟩
theorem rule_45fd5cbb52ca_13 (e : Evidence) :
    confirmed check_45fd5cbb52ca_13 e = true ↔ e.sameCase = true ∧ e.common check_45fd5cbb52ca_13.head = .yes ∧
      (∃ s ∈ check_45fd5cbb52ca_13.items, matched check_45fd5cbb52ca_13 e s = true) ∧
      (requiresAll check_45fd5cbb52ca_13.mode = true → ∀ s ∈ check_45fd5cbb52ca_13.items, accounted check_45fd5cbb52ca_13 e s = true) :=
  confirmed_iff check_45fd5cbb52ca_13 e
set_option maxRecDepth 4096 in
example : tests check_45fd5cbb52ca_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十八条（节选）　市中医药、教育、人力资源和社会保障等部门应当采取下列措施，培养中医药健康服务、中药炮制、中药材种植等中医药技术技能人才：（一）在高等学校、职业学校相关专业招生方面给予政策扶持；（二）依托本市中医药继续教育基地，搭建技术技能服务平台和培训平台；（三）支持医疗机构、药品生产经营企业设立技术技能岗位；（四）支持建立中医药传统技能传承工作室。
连续编号分项核对·列举事项的分项归属
-/
def check_45fd5cbb52ca_38 : Rule :=
  ⟨"市中医药、教育、人力资源和社会保障等部门应当采取下列措施，培养中医药健康服务、中药炮制、中药材种植等中医药技术技能人才：", .candidate, ["在高等学校、职业学校相关专业招生方面给予政策扶持", "依托本市中医药继续教育基地，搭建技术技能服务平台和培训平台", "支持医疗机构、药品生产经营企业设立技术技能岗位", "支持建立中医药传统技能传承工作室"]⟩
theorem rule_45fd5cbb52ca_38 (e : Evidence) :
    confirmed check_45fd5cbb52ca_38 e = true ↔ e.sameCase = true ∧ e.common check_45fd5cbb52ca_38.head = .yes ∧
      (∃ s ∈ check_45fd5cbb52ca_38.items, matched check_45fd5cbb52ca_38 e s = true) ∧
      (requiresAll check_45fd5cbb52ca_38.mode = true → ∀ s ∈ check_45fd5cbb52ca_38.items, accounted check_45fd5cbb52ca_38 e s = true) :=
  confirmed_iff check_45fd5cbb52ca_38 e
set_option maxRecDepth 4096 in
example : tests check_45fd5cbb52ca_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第二十条（节选）　市、区人民政府依法采取以下生育、养育支持措施：（一）健全生育妇幼健康服务网络，加强妇幼健康服务等医疗卫生机构标准化建设和规范化管理，提高孕产服务的便利化、规范化和优质化；（二）建立与子女数量相关的家庭养育补贴制度；（三）未成年子女数量较多的家庭申请公共租赁住房的，可以纳入优先配租范围，并在户型选择等方面予以适当照顾。
连续编号分项核对·列举事项的分项归属
-/
def check_5640cfd8d364_20 : Rule :=
  ⟨"市、区人民政府依法采取以下生育、养育支持措施：", .candidate, ["健全生育妇幼健康服务网络，加强妇幼健康服务等医疗卫生机构标准化建设和规范化管理，提高孕产服务的便利化、规范化和优质化", "建立与子女数量相关的家庭养育补贴制度", "未成年子女数量较多的家庭申请公共租赁住房的，可以纳入优先配租范围，并在户型选择等方面予以适当照顾"]⟩
theorem rule_5640cfd8d364_20 (e : Evidence) :
    confirmed check_5640cfd8d364_20 e = true ↔ e.sameCase = true ∧ e.common check_5640cfd8d364_20.head = .yes ∧
      (∃ s ∈ check_5640cfd8d364_20.items, matched check_5640cfd8d364_20 e s = true) ∧
      (requiresAll check_5640cfd8d364_20.mode = true → ∀ s ∈ check_5640cfd8d364_20.items, accounted check_5640cfd8d364_20 e s = true) :=
  confirmed_iff check_5640cfd8d364_20 e
set_option maxRecDepth 4096 in
example : tests check_5640cfd8d364_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十七条（节选）　财政经济委员会对本年度计划执行情况和下年度计划草案初步方案重点审查下列内容：（一）本年度计划执行情况，特别是主要目标和任务完成情况，以及在经济发展、民生保障和城市治理方面存在的主要问题；（二）下年度计划编制的指导思想是否符合党中央相关重大方针政策、决策部署和市委工作要求，符合市人民代表大会已批准的发展规划；（三）主要目标和重大项目、重点任务是否符合发展规划目标的年度分解落实进度安排，符合本市经济社会发展实际，符合高质量发展的要求，兼顾必要性和可行性。
连续编号分项核对·列举事项的分项归属
-/
def check_c1a93b6a9d2c_27 : Rule :=
  ⟨"财政经济委员会对本年度计划执行情况和下年度计划草案初步方案重点审查下列内容：", .candidate, ["本年度计划执行情况，特别是主要目标和任务完成情况，以及在经济发展、民生保障和城市治理方面存在的主要问题", "下年度计划编制的指导思想是否符合党中央相关重大方针政策、决策部署和市委工作要求，符合市人民代表大会已批准的发展规划", "主要目标和重大项目、重点任务是否符合发展规划目标的年度分解落实进度安排，符合本市经济社会发展实际，符合高质量发展的要求，兼顾必要性和可行性"]⟩
theorem rule_c1a93b6a9d2c_27 (e : Evidence) :
    confirmed check_c1a93b6a9d2c_27 e = true ↔ e.sameCase = true ∧ e.common check_c1a93b6a9d2c_27.head = .yes ∧
      (∃ s ∈ check_c1a93b6a9d2c_27.items, matched check_c1a93b6a9d2c_27 e s = true) ∧
      (requiresAll check_c1a93b6a9d2c_27.mode = true → ∀ s ∈ check_c1a93b6a9d2c_27.items, accounted check_c1a93b6a9d2c_27 e s = true) :=
  confirmed_iff check_c1a93b6a9d2c_27 e
set_option maxRecDepth 4096 in
example : tests check_c1a93b6a9d2c_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六十六条（节选）　常务委员会加强对政府债务的全口径审查、全过程监管，重点监督下列内容：（一）结合首都城市功能定位及区域发展战略、国民经济和社会发展规划以及中期财政规划，审查政府债务总规模、新增债务限额的合理性情况；（二）政府债务纳入预算管理，与一般公共预算、政府性基金预算统筹衔接情况以及政府债务资金安排使用与政府投资统筹衔接情况；（三）政府债务项目库建设情况，新增一般债务项目合规性情况，专项债务项目科学性、绩效性及全生命周期收支平衡情况；（四）债券发行、管理和使用情况，根据债务率、偿债资金保障倍数、利息支出率等指标评估政府债务风险的情况，建立健全应急处理机制情况；（五）加强监督问责，积极稳妥化解地方政府债务风险等情况；（六）政府债务偿还情况；（七）建立统一的政府债务信息披露机制情况；（八）其他重点情况。
连续编号分项核对·列举事项的分项归属
-/
def check_c1a93b6a9d2c_66 : Rule :=
  ⟨"常务委员会加强对政府债务的全口径审查、全过程监管，重点监督下列内容：", .candidate, ["结合首都城市功能定位及区域发展战略、国民经济和社会发展规划以及中期财政规划，审查政府债务总规模、新增债务限额的合理性情况", "政府债务纳入预算管理，与一般公共预算、政府性基金预算统筹衔接情况以及政府债务资金安排使用与政府投资统筹衔接情况", "政府债务项目库建设情况，新增一般债务项目合规性情况，专项债务项目科学性、绩效性及全生命周期收支平衡情况", "债券发行、管理和使用情况，根据债务率、偿债资金保障倍数、利息支出率等指标评估政府债务风险的情况，建立健全应急处理机制情况", "加强监督问责，积极稳妥化解地方政府债务风险等情况", "政府债务偿还情况", "建立统一的政府债务信息披露机制情况", "其他重点情况"]⟩
theorem rule_c1a93b6a9d2c_66 (e : Evidence) :
    confirmed check_c1a93b6a9d2c_66 e = true ↔ e.sameCase = true ∧ e.common check_c1a93b6a9d2c_66.head = .yes ∧
      (∃ s ∈ check_c1a93b6a9d2c_66.items, matched check_c1a93b6a9d2c_66 e s = true) ∧
      (requiresAll check_c1a93b6a9d2c_66.mode = true → ∀ s ∈ check_c1a93b6a9d2c_66.items, accounted check_c1a93b6a9d2c_66 e s = true) :=
  confirmed_iff check_c1a93b6a9d2c_66 e
set_option maxRecDepth 4096 in
example : tests check_c1a93b6a9d2c_66 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十三条（节选）　机关、单位确定国家秘密，应当符合下列程序，并作出书面记录，注明承办人、定密责任人和定密依据：（一）承办人依据有关保密事项范围或者已定密事项，拟定密级、保密期限和知悉范围等，在国家秘密载体和属于国家秘密的设备、产品上规范做出国家秘密标志，并先行采取保密措施；（二）定密责任人对定密依据、密级、保密期限、知悉范围等进行审核，签署意见。
连续编号分项核对·列举事项的分项归属
-/
def check_b82d056c48b1_13 : Rule :=
  ⟨"机关、单位确定国家秘密，应当符合下列程序，并作出书面记录，注明承办人、定密责任人和定密依据：", .candidate, ["承办人依据有关保密事项范围或者已定密事项，拟定密级、保密期限和知悉范围等，在国家秘密载体和属于国家秘密的设备、产品上规范做出国家秘密标志，并先行采取保密措施", "定密责任人对定密依据、密级、保密期限、知悉范围等进行审核，签署意见"]⟩
theorem rule_b82d056c48b1_13 (e : Evidence) :
    confirmed check_b82d056c48b1_13 e = true ↔ e.sameCase = true ∧ e.common check_b82d056c48b1_13.head = .yes ∧
      (∃ s ∈ check_b82d056c48b1_13.items, matched check_b82d056c48b1_13 e s = true) ∧
      (requiresAll check_b82d056c48b1_13.mode = true → ∀ s ∈ check_b82d056c48b1_13.items, accounted check_b82d056c48b1_13 e s = true) :=
  confirmed_iff check_b82d056c48b1_13 e
set_option maxRecDepth 4096 in
example : tests check_b82d056c48b1_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三十五条（节选）　保密行政管理部门开展保密检查可以依法采取下列措施：（一）现场检查；（二）进行保密技术监测；（三）要求被检查单位提供相关文件、资料；（四）询问相关人员；（五）对相关信息系统以及信息设备进行保密技术检测；（六）责令停止违法行为，采取必要补救措施；（七）提请有关部门予以协助；（八）在一定范围内通报检查结果。
连续编号分项核对·列举事项的分项归属
-/
def check_b82d056c48b1_35 : Rule :=
  ⟨"保密行政管理部门开展保密检查可以依法采取下列措施：", .candidate, ["现场检查", "进行保密技术监测", "要求被检查单位提供相关文件、资料", "询问相关人员", "对相关信息系统以及信息设备进行保密技术检测", "责令停止违法行为，采取必要补救措施", "提请有关部门予以协助", "在一定范围内通报检查结果"]⟩
theorem rule_b82d056c48b1_35 (e : Evidence) :
    confirmed check_b82d056c48b1_35 e = true ↔ e.sameCase = true ∧ e.common check_b82d056c48b1_35.head = .yes ∧
      (∃ s ∈ check_b82d056c48b1_35.items, matched check_b82d056c48b1_35 e s = true) ∧
      (requiresAll check_b82d056c48b1_35.mode = true → ∀ s ∈ check_b82d056c48b1_35.items, accounted check_b82d056c48b1_35 e s = true) :=
  confirmed_iff check_b82d056c48b1_35 e
set_option maxRecDepth 4096 in
example : tests check_b82d056c48b1_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十三条（节选）　信访人对下列组织、人员的职务行为可以向有关行政机关提出信访请求：（一）行政机关及其工作人员；（二）法律、法规授权的具有管理公共事务职能的组织及其工作人员；（三）提供公共服务的企业事业单位及其工作人员；（四）社会团体或者其他企业事业单位中由国家行政机关任命、派出的人员；（五）村民委员会、居民委员会及其成员。
连续编号分项核对·列举事项的分项归属
-/
def check_dc11849470fc_33 : Rule :=
  ⟨"信访人对下列组织、人员的职务行为可以向有关行政机关提出信访请求：", .candidate, ["行政机关及其工作人员", "法律、法规授权的具有管理公共事务职能的组织及其工作人员", "提供公共服务的企业事业单位及其工作人员", "社会团体或者其他企业事业单位中由国家行政机关任命、派出的人员", "村民委员会、居民委员会及其成员"]⟩
theorem rule_dc11849470fc_33 (e : Evidence) :
    confirmed check_dc11849470fc_33 e = true ↔ e.sameCase = true ∧ e.common check_dc11849470fc_33.head = .yes ∧
      (∃ s ∈ check_dc11849470fc_33.items, matched check_dc11849470fc_33 e s = true) ∧
      (requiresAll check_dc11849470fc_33.mode = true → ∀ s ∈ check_dc11849470fc_33.items, accounted check_dc11849470fc_33 e s = true) :=
  confirmed_iff check_dc11849470fc_33 e
set_option maxRecDepth 4096 in
example : tests check_dc11849470fc_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第四十二条（节选）　人民政府及其工作部门受理信访事项后，应当依据相关的法律、法规、规章及其他有关规定，分别作出以下处理，并书面答复信访人：（一）请求事实清楚，符合或者部分符合法律、法规、规章或者其他有关规定的，予以支持或者部分支持；（二）请求缺乏事实根据或者不符合法律、法规、规章或者其他有关规定的，不予支持；（三）请求事由缺乏法律依据无法解决的，告知信访人，并做好解释工作。
连续编号分项核对·列举事项的分项归属
-/
def check_dc11849470fc_42 : Rule :=
  ⟨"人民政府及其工作部门受理信访事项后，应当依据相关的法律、法规、规章及其他有关规定，分别作出以下处理，并书面答复信访人：", .candidate, ["请求事实清楚，符合或者部分符合法律、法规、规章或者其他有关规定的，予以支持或者部分支持", "请求缺乏事实根据或者不符合法律、法规、规章或者其他有关规定的，不予支持", "请求事由缺乏法律依据无法解决的，告知信访人，并做好解释工作"]⟩
theorem rule_dc11849470fc_42 (e : Evidence) :
    confirmed check_dc11849470fc_42 e = true ↔ e.sameCase = true ∧ e.common check_dc11849470fc_42.head = .yes ∧
      (∃ s ∈ check_dc11849470fc_42.items, matched check_dc11849470fc_42 e s = true) ∧
      (requiresAll check_dc11849470fc_42.mode = true → ∀ s ∈ check_dc11849470fc_42.items, accounted check_dc11849470fc_42 e s = true) :=
  confirmed_iff check_dc11849470fc_42 e
set_option maxRecDepth 4096 in
example : tests check_dc11849470fc_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第四十四条（节选）　人民政府及其工作部门对于以下情形，分别按照下列方式处理：（一）信访事项涉及多个有权处理机关办理的，由主办机关集中相关办理意见，答复信访人；（二）多人提出共同信访事项的，可以对代表告知、答复；（三）与信访请求有关的咨询，以及建议、意见类信访事项，可以口头告知、答复；（四）因信访人的姓名（名称）、住址、联系方式不清、不实等原因无法告知、答复的，不予告知、答复。
连续编号分项核对·列举事项的分项归属
-/
def check_dc11849470fc_44 : Rule :=
  ⟨"人民政府及其工作部门对于以下情形，分别按照下列方式处理：", .candidate, ["信访事项涉及多个有权处理机关办理的，由主办机关集中相关办理意见，答复信访人", "多人提出共同信访事项的，可以对代表告知、答复", "与信访请求有关的咨询，以及建议、意见类信访事项，可以口头告知、答复", "因信访人的姓名（名称）、住址、联系方式不清、不实等原因无法告知、答复的，不予告知、答复"]⟩
theorem rule_dc11849470fc_44 (e : Evidence) :
    confirmed check_dc11849470fc_44 e = true ↔ e.sameCase = true ∧ e.common check_dc11849470fc_44.head = .yes ∧
      (∃ s ∈ check_dc11849470fc_44.items, matched check_dc11849470fc_44 e s = true) ∧
      (requiresAll check_dc11849470fc_44.mode = true → ∀ s ∈ check_dc11849470fc_44.items, accounted check_dc11849470fc_44 e s = true) :=
  confirmed_iff check_dc11849470fc_44 e
set_option maxRecDepth 4096 in
example : tests check_dc11849470fc_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第二十三条（节选）　有下列情形之一的，公路养路费征稽机构可以采取措施暂停违法机动车的使用：（一）伪造公路养路费票证和收据偷逃公路养路费的；（二）以套用、伪造机动车牌照的方式偷逃公路养路费的；（三）以办理停驶手续后在停驶期间行驶的方式偷逃公路养路费的；（四）欠缴公路养路费6个月以上的。
连续编号分项核对·择一事由的触发
-/
def check_45c91a7b44e6_23 : Rule :=
  ⟨"有下列情形之一的，公路养路费征稽机构可以采取措施暂停违法机动车的使用：", .reason, ["伪造公路养路费票证和收据偷逃公路养路费的", "以套用、伪造机动车牌照的方式偷逃公路养路费的", "以办理停驶手续后在停驶期间行驶的方式偷逃公路养路费的", "欠缴公路养路费6个月以上的"]⟩
theorem rule_45c91a7b44e6_23 (e : Evidence) :
    confirmed check_45c91a7b44e6_23 e = true ↔ e.sameCase = true ∧ e.common check_45c91a7b44e6_23.head = .yes ∧
      (∃ s ∈ check_45c91a7b44e6_23.items, matched check_45c91a7b44e6_23 e s = true) ∧
      (requiresAll check_45c91a7b44e6_23.mode = true → ∀ s ∈ check_45c91a7b44e6_23.items, accounted check_45c91a7b44e6_23 e s = true) :=
  confirmed_iff check_45c91a7b44e6_23 e
set_option maxRecDepth 4096 in
example : tests check_45c91a7b44e6_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第二十七条（节选）　有下列行为之一的，应当经过市公路管理机构许可：（一）占用、挖掘公路或者使公路改线的；（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施，以及在公路用地范围内架设、埋设管线、电缆等设施的；（三）在公路建筑控制区内埋设管线、电缆等设施的；（四）铁轮车、履带车和其他可能损害公路路面的机具在公路上行驶的；（五）在公路用地范围内设置非公路标志的；（六）在公路上增设平面交叉道口的；（七）超过公路限载、限高、限宽、限长标准的车辆确需在公路上行驶的。
连续编号分项核对·择一事由的触发
-/
def check_45c91a7b44e6_27 : Rule :=
  ⟨"有下列行为之一的，应当经过市公路管理机构许可：", .reason, ["占用、挖掘公路或者使公路改线的", "跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施，以及在公路用地范围内架设、埋设管线、电缆等设施的", "在公路建筑控制区内埋设管线、电缆等设施的", "铁轮车、履带车和其他可能损害公路路面的机具在公路上行驶的", "在公路用地范围内设置非公路标志的", "在公路上增设平面交叉道口的", "超过公路限载、限高、限宽、限长标准的车辆确需在公路上行驶的"]⟩
theorem rule_45c91a7b44e6_27 (e : Evidence) :
    confirmed check_45c91a7b44e6_27 e = true ↔ e.sameCase = true ∧ e.common check_45c91a7b44e6_27.head = .yes ∧
      (∃ s ∈ check_45c91a7b44e6_27.items, matched check_45c91a7b44e6_27 e s = true) ∧
      (requiresAll check_45c91a7b44e6_27.mode = true → ∀ s ∈ check_45c91a7b44e6_27.items, accounted check_45c91a7b44e6_27 e s = true) :=
  confirmed_iff check_45c91a7b44e6_27 e
set_option maxRecDepth 4096 in
example : tests check_45c91a7b44e6_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第六十四条（节选）　民政、卫生健康、市场监管等部门应当加强对养老服务市场的监督管理，依法查处下列违法经营活动：（一）向老年人提供的养老服务、医疗健康服务等违反服务规范，侵害老年人人身财产权益；（二）生产、销售的养老产品、医疗保健产品等违反产品质量法和国家有关强制性标准；（三）利用虚假的或者使人误解的价格手段，诱骗老年人与其进行交易；（四）发布虚假或者含有引人误解的广告内容，欺骗、误导老年人；（五）以支付预付费、高额押金等方式，对老年人实施诈骗；（六）采取非法手段开展养老中介服务；（七）其他严重侵害老年人合法权益的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_a5d1e412c3da_64 : Rule :=
  ⟨"民政、卫生健康、市场监管等部门应当加强对养老服务市场的监督管理，依法查处下列违法经营活动：", .candidate, ["向老年人提供的养老服务、医疗健康服务等违反服务规范，侵害老年人人身财产权益", "生产、销售的养老产品、医疗保健产品等违反产品质量法和国家有关强制性标准", "利用虚假的或者使人误解的价格手段，诱骗老年人与其进行交易", "发布虚假或者含有引人误解的广告内容，欺骗、误导老年人", "以支付预付费、高额押金等方式，对老年人实施诈骗", "采取非法手段开展养老中介服务", "其他严重侵害老年人合法权益的行为"]⟩
theorem rule_a5d1e412c3da_64 (e : Evidence) :
    confirmed check_a5d1e412c3da_64 e = true ↔ e.sameCase = true ∧ e.common check_a5d1e412c3da_64.head = .yes ∧
      (∃ s ∈ check_a5d1e412c3da_64.items, matched check_a5d1e412c3da_64 e s = true) ∧
      (requiresAll check_a5d1e412c3da_64.mode = true → ∀ s ∈ check_a5d1e412c3da_64.items, accounted check_a5d1e412c3da_64 e s = true) :=
  confirmed_iff check_a5d1e412c3da_64 e
set_option maxRecDepth 4096 in
example : tests check_a5d1e412c3da_64 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第四条（节选）　农村股份合作企业实行以下原则：（一）劳动合作与资金联合相结合，按劳分配与按股分红相结合；（二）资金共筹、积累共有、利益共享、风险共担、同股同利；（三）自主经营、独立核算、自负盈亏、民主管理。
连续编号分项核对·列举事项的分项归属
-/
def check_60370634f57d_4 : Rule :=
  ⟨"农村股份合作企业实行以下原则：", .candidate, ["劳动合作与资金联合相结合，按劳分配与按股分红相结合", "资金共筹、积累共有、利益共享、风险共担、同股同利", "自主经营、独立核算、自负盈亏、民主管理"]⟩
theorem rule_60370634f57d_4 (e : Evidence) :
    confirmed check_60370634f57d_4 e = true ↔ e.sameCase = true ∧ e.common check_60370634f57d_4.head = .yes ∧
      (∃ s ∈ check_60370634f57d_4.items, matched check_60370634f57d_4 e s = true) ∧
      (requiresAll check_60370634f57d_4.mode = true → ∀ s ∈ check_60370634f57d_4.items, accounted check_60370634f57d_4 e s = true) :=
  confirmed_iff check_60370634f57d_4 e
set_option maxRecDepth 4096 in
example : tests check_60370634f57d_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第四十一条（节选）　企业的税后利润，应当按照下列顺序分配：（一）弥补被依法没收财物损失，支付各项税收的滞纳金和罚款；（二）弥补亏损；（三）提取公积金；（四）提取公益金；（五）按照企业章程规定的比例，提取职工积累基金；（六）向合作股东分配股利。
连续编号分项核对·列举事项的分项归属
-/
def check_60370634f57d_41 : Rule :=
  ⟨"企业的税后利润，应当按照下列顺序分配：", .candidate, ["弥补被依法没收财物损失，支付各项税收的滞纳金和罚款", "弥补亏损", "提取公积金", "提取公益金", "按照企业章程规定的比例，提取职工积累基金", "向合作股东分配股利"]⟩
theorem rule_60370634f57d_41 (e : Evidence) :
    confirmed check_60370634f57d_41 e = true ↔ e.sameCase = true ∧ e.common check_60370634f57d_41.head = .yes ∧
      (∃ s ∈ check_60370634f57d_41.items, matched check_60370634f57d_41 e s = true) ∧
      (requiresAll check_60370634f57d_41.mode = true → ∀ s ∈ check_60370634f57d_41.items, accounted check_60370634f57d_41 e s = true) :=
  confirmed_iff check_60370634f57d_41 e
set_option maxRecDepth 4096 in
example : tests check_60370634f57d_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第三条（节选）　本条例所称危险废物，是指下列固体废物：（一）列入国家危险废物名录的固体废物；（二）未列入国家危险废物名录，按照国家规定的危险废物鉴别标准、鉴别方法和鉴别程序，经鉴别具有危险特性的固体废物；（三）未列入国家危险废物名录或者根据危险废物鉴别标准无法鉴别，经国务院生态环境主管部门组织专家认定，可能对人体健康或者生态环境造成有害影响的固体废物。
连续编号分项核对·列举事项的分项归属
-/
def check_e7a45bffd17e_3 : Rule :=
  ⟨"本条例所称危险废物，是指下列固体废物：", .candidate, ["列入国家危险废物名录的固体废物", "未列入国家危险废物名录，按照国家规定的危险废物鉴别标准、鉴别方法和鉴别程序，经鉴别具有危险特性的固体废物", "未列入国家危险废物名录或者根据危险废物鉴别标准无法鉴别，经国务院生态环境主管部门组织专家认定，可能对人体健康或者生态环境造成有害影响的固体废物"]⟩
theorem rule_e7a45bffd17e_3 (e : Evidence) :
    confirmed check_e7a45bffd17e_3 e = true ↔ e.sameCase = true ∧ e.common check_e7a45bffd17e_3.head = .yes ∧
      (∃ s ∈ check_e7a45bffd17e_3.items, matched check_e7a45bffd17e_3 e s = true) ∧
      (requiresAll check_e7a45bffd17e_3.mode = true → ∀ s ∈ check_e7a45bffd17e_3.items, accounted check_e7a45bffd17e_3 e s = true) :=
  confirmed_iff check_e7a45bffd17e_3 e
set_option maxRecDepth 4096 in
example : tests check_e7a45bffd17e_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第六条（节选）　宣誓仪式由以下机关分别组织：（一）市人民代表大会选举或者通过的市人大常委会主任、副主任、秘书长、委员，市人民代表大会专门委员会主任委员、副主任委员、委员，市人民政府市长、副市长，市监察委员会主任，市高级人民法院院长的宣誓仪式，由市人民代表大会会议主席团组织；（二）市人民代表大会选举的市人民检察院检察长的宣誓仪式，经最高人民检察院检察长提请全国人大常委会批准后，由市人大常委会主任会议组织；（三）市人大常委会任命或者决定任命的市人民代表大会专门委员会副主任委员、委员，市人大常委会代表资格审查委员会主任委员、副主任委员、委员，市人大常委会副秘书长和各工作机构的主任、副主任，市人民政府副市长、秘书长和组成部门的局长、主任，市监察委员会副主任、委员，市高级人民法院副院长，市各中级人民法院院长、副院长，北京知识产权法院院长、副院长，市人民检察院副检察长，市人民检察院各分院检察长、副检察长的宣誓仪式，由市人大常委会主任会议组织；（四）市人大常委会任命的市高级人民法院、市各中级人民法院、北京知识产权法院的审判委员会委员、庭长、副庭长、审判员，北京铁路运输法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员的宣誓仪式，由市高级人民法院组织；（五）市人大常委会任命的市人民检察院、市人民检察院各分院的检察委员会委员、检察员，北京铁路运输检察院检察长、副检察长、检察委员会委员、检察员的宣誓仪式，由市人民检察院组织；（六）市人民政府、市监察委员会、市高级人民法院、市各中级人民法院、北京知识产权法院、北京铁路运输法院、市人民检察院、市人民检察院各分院、北京铁路运输检察院任命的国家工作人员的宣誓仪式，由市人民政府、市监察委员会、市高级人民法院和市人民检察院分别组织。
连续编号分项核对·列举事项的分项归属
-/
def check_8019fab44716_6 : Rule :=
  ⟨"宣誓仪式由以下机关分别组织：", .candidate, ["市人民代表大会选举或者通过的市人大常委会主任、副主任、秘书长、委员，市人民代表大会专门委员会主任委员、副主任委员、委员，市人民政府市长、副市长，市监察委员会主任，市高级人民法院院长的宣誓仪式，由市人民代表大会会议主席团组织", "市人民代表大会选举的市人民检察院检察长的宣誓仪式，经最高人民检察院检察长提请全国人大常委会批准后，由市人大常委会主任会议组织", "市人大常委会任命或者决定任命的市人民代表大会专门委员会副主任委员、委员，市人大常委会代表资格审查委员会主任委员、副主任委员、委员，市人大常委会副秘书长和各工作机构的主任、副主任，市人民政府副市长、秘书长和组成部门的局长、主任，市监察委员会副主任、委员，市高级人民法院副院长，市各中级人民法院院长、副院长，北京知识产权法院院长、副院长，市人民检察院副检察长，市人民检察院各分院检察长、副检察长的宣誓仪式，由市人大常委会主任会议组织", "市人大常委会任命的市高级人民法院、市各中级人民法院、北京知识产权法院的审判委员会委员、庭长、副庭长、审判员，北京铁路运输法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员的宣誓仪式，由市高级人民法院组织", "市人大常委会任命的市人民检察院、市人民检察院各分院的检察委员会委员、检察员，北京铁路运输检察院检察长、副检察长、检察委员会委员、检察员的宣誓仪式，由市人民检察院组织", "市人民政府、市监察委员会、市高级人民法院、市各中级人民法院、北京知识产权法院、北京铁路运输法院、市人民检察院、市人民检察院各分院、北京铁路运输检察院任命的国家工作人员的宣誓仪式，由市人民政府、市监察委员会、市高级人民法院和市人民检察院分别组织"]⟩
theorem rule_8019fab44716_6 (e : Evidence) :
    confirmed check_8019fab44716_6 e = true ↔ e.sameCase = true ∧ e.common check_8019fab44716_6.head = .yes ∧
      (∃ s ∈ check_8019fab44716_6.items, matched check_8019fab44716_6 e s = true) ∧
      (requiresAll check_8019fab44716_6.mode = true → ∀ s ∈ check_8019fab44716_6.items, accounted check_8019fab44716_6 e s = true) :=
  confirmed_iff check_8019fab44716_6 e
set_option maxRecDepth 4096 in
example : tests check_8019fab44716_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第十一条（节选）　本市区、乡、民族乡、镇的国家工作人员，依照法定程序产生后，根据本办法由以下机关分别组织宣誓：（一）区人民代表大会选举或者通过的人大常委会主任、副主任、委员，人民代表大会专门委员会主任委员、副主任委员、委员，人民政府区长、副区长，监察委员会主任，人民法院院长；乡、民族乡、镇人民代表大会选举或者通过的人民代表大会主席、副主席，代表资格审查委员会主任委员、副主任委员、委员，人民政府乡长、副乡长、镇长、副镇长的宣誓仪式，由本级人民代表大会会议主席团组织；（二）区人民代表大会选举的人民检察院检察长的宣誓仪式，经市人民检察院检察长提请市人大常委会批准后，由区人大常委会主任会议组织；（三）区人大常委会决定任命的人民政府副区长、工作部门主要负责人，任命的人民代表大会专门委员会副主任委员、委员，人大常委会代表资格审查委员会主任委员、副主任委员、委员，人大常委会各工作机构主任、副主任，监察委员会副主任、委员等的宣誓仪式，由区人大常委会主任会议组织；任命的人民法院副院长、审判委员会委员、庭长、副庭长、审判员，人民检察院副检察长、检察委员会委员、检察员的宣誓仪式，由区人大常委会主任会议组织或者由人民法院、人民检察院分别组织；（四）区、乡、民族乡、镇人民政府，区监察委员会，区人民法院，区人民检察院任命的国家工作人员的宣誓仪式，由本级人民政府、监察委员会、人民法院、人民检察院分别组织。
连续编号分项核对·列举事项的分项归属
-/
def check_8019fab44716_11 : Rule :=
  ⟨"本市区、乡、民族乡、镇的国家工作人员，依照法定程序产生后，根据本办法由以下机关分别组织宣誓：", .candidate, ["区人民代表大会选举或者通过的人大常委会主任、副主任、委员，人民代表大会专门委员会主任委员、副主任委员、委员，人民政府区长、副区长，监察委员会主任，人民法院院长；乡、民族乡、镇人民代表大会选举或者通过的人民代表大会主席、副主席，代表资格审查委员会主任委员、副主任委员、委员，人民政府乡长、副乡长、镇长、副镇长的宣誓仪式，由本级人民代表大会会议主席团组织", "区人民代表大会选举的人民检察院检察长的宣誓仪式，经市人民检察院检察长提请市人大常委会批准后，由区人大常委会主任会议组织", "区人大常委会决定任命的人民政府副区长、工作部门主要负责人，任命的人民代表大会专门委员会副主任委员、委员，人大常委会代表资格审查委员会主任委员、副主任委员、委员，人大常委会各工作机构主任、副主任，监察委员会副主任、委员等的宣誓仪式，由区人大常委会主任会议组织；任命的人民法院副院长、审判委员会委员、庭长、副庭长、审判员，人民检察院副检察长、检察委员会委员、检察员的宣誓仪式，由区人大常委会主任会议组织或者由人民法院、人民检察院分别组织", "区、乡、民族乡、镇人民政府，区监察委员会，区人民法院，区人民检察院任命的国家工作人员的宣誓仪式，由本级人民政府、监察委员会、人民法院、人民检察院分别组织"]⟩
theorem rule_8019fab44716_11 (e : Evidence) :
    confirmed check_8019fab44716_11 e = true ↔ e.sameCase = true ∧ e.common check_8019fab44716_11.head = .yes ∧
      (∃ s ∈ check_8019fab44716_11.items, matched check_8019fab44716_11 e s = true) ∧
      (requiresAll check_8019fab44716_11.mode = true → ∀ s ∈ check_8019fab44716_11.items, accounted check_8019fab44716_11 e s = true) :=
  confirmed_iff check_8019fab44716_11 e
set_option maxRecDepth 4096 in
example : tests check_8019fab44716_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第四十一条（节选）　有关部门依法依职责采取下列措施，加强金融活动的风险防范：（一）市地方金融监督管理部门和市市场监督管理部门配合中央金融管理部门在京分支机构、派出机构建立健全联席工作机制，加强对企业名称和经营范围的管理；（二）通信管理部门对违法违规开展金融活动的经营性互联网信息服务提供者，应当吊销经营许可证；对违法违规开展金融活动的非经营性互联网信息服务提供者，应当注销备案；（三）市场监督管理部门对违法违规金融业务广告应当责令停止发布，并依法予以查处；（四）网信部门对包含违法违规金融活动内容的互联网信息，应当责令互联网信息服务提供者立即停止传输，及时采取删除、屏蔽信息等措施。
连续编号分项核对·列举事项的分项归属
-/
def check_29dd9e4fd8af_41 : Rule :=
  ⟨"有关部门依法依职责采取下列措施，加强金融活动的风险防范：", .candidate, ["市地方金融监督管理部门和市市场监督管理部门配合中央金融管理部门在京分支机构、派出机构建立健全联席工作机制，加强对企业名称和经营范围的管理", "通信管理部门对违法违规开展金融活动的经营性互联网信息服务提供者，应当吊销经营许可证；对违法违规开展金融活动的非经营性互联网信息服务提供者，应当注销备案", "市场监督管理部门对违法违规金融业务广告应当责令停止发布，并依法予以查处", "网信部门对包含违法违规金融活动内容的互联网信息，应当责令互联网信息服务提供者立即停止传输，及时采取删除、屏蔽信息等措施"]⟩
theorem rule_29dd9e4fd8af_41 (e : Evidence) :
    confirmed check_29dd9e4fd8af_41 e = true ↔ e.sameCase = true ∧ e.common check_29dd9e4fd8af_41.head = .yes ∧
      (∃ s ∈ check_29dd9e4fd8af_41.items, matched check_29dd9e4fd8af_41 e s = true) ∧
      (requiresAll check_29dd9e4fd8af_41.mode = true → ∀ s ∈ check_29dd9e4fd8af_41.items, accounted check_29dd9e4fd8af_41 e s = true) :=
  confirmed_iff check_29dd9e4fd8af_41 e
set_option maxRecDepth 4096 in
example : tests check_29dd9e4fd8af_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第四十三条（节选）　按照金融风险应急预案启动应急响应的，有关部门有权适时采取下列一项或者多项措施：（一）市地方金融监督管理部门扣押有关财物，查封有关场所及其设备设施；（二）公安机关依法采取冻结涉案资金、限制相关涉案人员出境等措施；（三）市场监督管理部门暂停办理登记和备案相关事项，责令停止发布相关广告；（四）通信管理、网信等部门采取注销备案、吊销许可、限制或者暂停相关业务、关闭网站等措施；（五）人民法院，人民检察院，以及相关行业主管部门按照各自职责做好风险防范和处置工作；（六）其他为防止和避免金融风险进一步扩大依法需要采取的必要措施。
连续编号分项核对·列举事项的分项归属
-/
def check_29dd9e4fd8af_43 : Rule :=
  ⟨"按照金融风险应急预案启动应急响应的，有关部门有权适时采取下列一项或者多项措施：", .candidate, ["市地方金融监督管理部门扣押有关财物，查封有关场所及其设备设施", "公安机关依法采取冻结涉案资金、限制相关涉案人员出境等措施", "市场监督管理部门暂停办理登记和备案相关事项，责令停止发布相关广告", "通信管理、网信等部门采取注销备案、吊销许可、限制或者暂停相关业务、关闭网站等措施", "人民法院，人民检察院，以及相关行业主管部门按照各自职责做好风险防范和处置工作", "其他为防止和避免金融风险进一步扩大依法需要采取的必要措施"]⟩
theorem rule_29dd9e4fd8af_43 (e : Evidence) :
    confirmed check_29dd9e4fd8af_43 e = true ↔ e.sameCase = true ∧ e.common check_29dd9e4fd8af_43.head = .yes ∧
      (∃ s ∈ check_29dd9e4fd8af_43.items, matched check_29dd9e4fd8af_43 e s = true) ∧
      (requiresAll check_29dd9e4fd8af_43.mode = true → ∀ s ∈ check_29dd9e4fd8af_43.items, accounted check_29dd9e4fd8af_43 e s = true) :=
  confirmed_iff check_29dd9e4fd8af_43 e
set_option maxRecDepth 4096 in
example : tests check_29dd9e4fd8af_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第十六条（节选）　承办者申请大型活动安全许可时，应当向公安机关提交下列材料：（一）承办者合法成立的证明及安全责任人的身份证明；（二）主办者与承办者签订的协议，两个或者两个以上承办者共同承办大型活动的，提交联合承办的协议；（三）场所租赁、借用协议；（四）大型活动方案及其说明、安全工作方案。
连续编号分项核对·逐项要求的履行记录
-/
def check_6975d7e377d9_16 : Rule :=
  ⟨"承办者申请大型活动安全许可时，应当向公安机关提交下列材料：", .duty, ["承办者合法成立的证明及安全责任人的身份证明", "主办者与承办者签订的协议，两个或者两个以上承办者共同承办大型活动的，提交联合承办的协议", "场所租赁、借用协议", "大型活动方案及其说明、安全工作方案"]⟩
theorem rule_6975d7e377d9_16 (e : Evidence) :
    confirmed check_6975d7e377d9_16 e = true ↔ e.sameCase = true ∧ e.common check_6975d7e377d9_16.head = .yes ∧
      (∃ s ∈ check_6975d7e377d9_16.items, matched check_6975d7e377d9_16 e s = true) ∧
      (requiresAll check_6975d7e377d9_16.mode = true → ∀ s ∈ check_6975d7e377d9_16.items, accounted check_6975d7e377d9_16 e s = true) :=
  confirmed_iff check_6975d7e377d9_16 e
set_option maxRecDepth 4096 in
example : tests check_6975d7e377d9_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第二十条（节选）　大型活动符合下列条件的，公安机关予以安全许可：（一）承办者具有合法身份；（二）内容符合法律、法规的规定；（三）场所、设施符合安全要求；（四）安全责任明确、措施有效。
连续编号分项核对·列举事项的分项归属
-/
def check_6975d7e377d9_20 : Rule :=
  ⟨"大型活动符合下列条件的，公安机关予以安全许可：", .candidate, ["承办者具有合法身份", "内容符合法律、法规的规定", "场所、设施符合安全要求", "安全责任明确、措施有效"]⟩
theorem rule_6975d7e377d9_20 (e : Evidence) :
    confirmed check_6975d7e377d9_20 e = true ↔ e.sameCase = true ∧ e.common check_6975d7e377d9_20.head = .yes ∧
      (∃ s ∈ check_6975d7e377d9_20.items, matched check_6975d7e377d9_20 e s = true) ∧
      (requiresAll check_6975d7e377d9_20.mode = true → ∀ s ∈ check_6975d7e377d9_20.items, accounted check_6975d7e377d9_20 e s = true) :=
  confirmed_iff check_6975d7e377d9_20 e
set_option maxRecDepth 4096 in
example : tests check_6975d7e377d9_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十七条（节选）　生产经营单位应当通过作业场所公示、书面告知、答复、教育培训等方式将涉及安全生产的下列事项告知从业人员：（一）作业场所和工作岗位存在的危险因素；（二）已采取的防范生产安全事故的技术措施和管理措施；（三）发生直接危及人身安全的紧急情况时的应急措施。
连续编号分项核对·列举事项的分项归属
-/
def check_714a6aeecc12_37 : Rule :=
  ⟨"生产经营单位应当通过作业场所公示、书面告知、答复、教育培训等方式将涉及安全生产的下列事项告知从业人员：", .candidate, ["作业场所和工作岗位存在的危险因素", "已采取的防范生产安全事故的技术措施和管理措施", "发生直接危及人身安全的紧急情况时的应急措施"]⟩
theorem rule_714a6aeecc12_37 (e : Evidence) :
    confirmed check_714a6aeecc12_37 e = true ↔ e.sameCase = true ∧ e.common check_714a6aeecc12_37.head = .yes ∧
      (∃ s ∈ check_714a6aeecc12_37.items, matched check_714a6aeecc12_37 e s = true) ∧
      (requiresAll check_714a6aeecc12_37.mode = true → ∀ s ∈ check_714a6aeecc12_37.items, accounted check_714a6aeecc12_37 e s = true) :=
  confirmed_iff check_714a6aeecc12_37 e
set_option maxRecDepth 4096 in
example : tests check_714a6aeecc12_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十二条（节选）　教育督导机构对义务教育实施工作的下列情况进行督导：（一）执行有关法律、法规和规章的情况；（二）义务教育经费保障和使用情况；（三）固定资产的管理和使用效益情况；（四）义务教育均衡发展的状况；（五）素质教育实施情况；（六）教育教学质量和学校管理水平；（七）其他依法需要督导的内容。
连续编号分项核对·列举事项的分项归属
-/
def check_92bcc0147d61_52 : Rule :=
  ⟨"教育督导机构对义务教育实施工作的下列情况进行督导：", .candidate, ["执行有关法律、法规和规章的情况", "义务教育经费保障和使用情况", "固定资产的管理和使用效益情况", "义务教育均衡发展的状况", "素质教育实施情况", "教育教学质量和学校管理水平", "其他依法需要督导的内容"]⟩
theorem rule_92bcc0147d61_52 (e : Evidence) :
    confirmed check_92bcc0147d61_52 e = true ↔ e.sameCase = true ∧ e.common check_92bcc0147d61_52.head = .yes ∧
      (∃ s ∈ check_92bcc0147d61_52.items, matched check_92bcc0147d61_52 e s = true) ∧
      (requiresAll check_92bcc0147d61_52.mode = true → ∀ s ∈ check_92bcc0147d61_52.items, accounted check_92bcc0147d61_52 e s = true) :=
  confirmed_iff check_92bcc0147d61_52 e
set_option maxRecDepth 4096 in
example : tests check_92bcc0147d61_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十七条（节选）　市和区农业农村部门、区农村合作经济经营管理机构依据各自职责，负责下列与农民专业合作社建设和发展有关的指导、扶持和服务工作：（一）制定指导和扶持农民专业合作社发展的具体政策；（二）提供有关政策咨询，收集发布相关信息；（三）指导、帮助农民专业合作社开展农业标准化、农产品质量安全、认证申报、品牌培育、产品营销、开拓市场，以及建设项目申报等工作；（四）开展农民专业合作社统计监测、典型示范、推广交流、人员培训等活动；（五）指导农民专业合作社制定章程、建立健全内部运行机制、财务会计等管理制度；（六）其他帮助农民专业合作社提高组织化程度，增强自我服务、抵御风险和市场竞争能力的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_964a54902e2e_27 : Rule :=
  ⟨"市和区农业农村部门、区农村合作经济经营管理机构依据各自职责，负责下列与农民专业合作社建设和发展有关的指导、扶持和服务工作：", .candidate, ["制定指导和扶持农民专业合作社发展的具体政策", "提供有关政策咨询，收集发布相关信息", "指导、帮助农民专业合作社开展农业标准化、农产品质量安全、认证申报、品牌培育、产品营销、开拓市场，以及建设项目申报等工作", "开展农民专业合作社统计监测、典型示范、推广交流、人员培训等活动", "指导农民专业合作社制定章程、建立健全内部运行机制、财务会计等管理制度", "其他帮助农民专业合作社提高组织化程度，增强自我服务、抵御风险和市场竞争能力的工作"]⟩
theorem rule_964a54902e2e_27 (e : Evidence) :
    confirmed check_964a54902e2e_27 e = true ↔ e.sameCase = true ∧ e.common check_964a54902e2e_27.head = .yes ∧
      (∃ s ∈ check_964a54902e2e_27.items, matched check_964a54902e2e_27 e s = true) ∧
      (requiresAll check_964a54902e2e_27.mode = true → ∀ s ∈ check_964a54902e2e_27.items, accounted check_964a54902e2e_27 e s = true) :=
  confirmed_iff check_964a54902e2e_27 e
set_option maxRecDepth 4096 in
example : tests check_964a54902e2e_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十九条（节选）　下列地区严格限制开凿机井：（一）地下水超采区；（二）水厂核心区以外的水源保护区；（三）水工程保护区；（四）风景旅游区、文物保护区。
连续编号分项核对·列举事项的分项归属
-/
def check_2799126a165f_19 : Rule :=
  ⟨"下列地区严格限制开凿机井：", .candidate, ["地下水超采区", "水厂核心区以外的水源保护区", "水工程保护区", "风景旅游区、文物保护区"]⟩
theorem rule_2799126a165f_19 (e : Evidence) :
    confirmed check_2799126a165f_19 e = true ↔ e.sameCase = true ∧ e.common check_2799126a165f_19.head = .yes ∧
      (∃ s ∈ check_2799126a165f_19.items, matched check_2799126a165f_19 e s = true) ∧
      (requiresAll check_2799126a165f_19.mode = true → ∀ s ∈ check_2799126a165f_19.items, accounted check_2799126a165f_19 e s = true) :=
  confirmed_iff check_2799126a165f_19 e
set_option maxRecDepth 4096 in
example : tests check_2799126a165f_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第十条（节选）　矿山职工享有以下权利：（一）有权拒绝接受违章指挥，制止他人违章作业；（二）对于领导人或者上级单位危害安全的决定和行为，提出批评、检举和控告；（三）按照规定领取和使用保障安全生产所需的劳动防护用品；（四）参加保障安全生产的技术革新活动，提出改善劳动条件的合理化建议。
连续编号分项核对·列举事项的分项归属
-/
def check_290ebfbcc630_10 : Rule :=
  ⟨"矿山职工享有以下权利：", .candidate, ["有权拒绝接受违章指挥，制止他人违章作业", "对于领导人或者上级单位危害安全的决定和行为，提出批评、检举和控告", "按照规定领取和使用保障安全生产所需的劳动防护用品", "参加保障安全生产的技术革新活动，提出改善劳动条件的合理化建议"]⟩
theorem rule_290ebfbcc630_10 (e : Evidence) :
    confirmed check_290ebfbcc630_10 e = true ↔ e.sameCase = true ∧ e.common check_290ebfbcc630_10.head = .yes ∧
      (∃ s ∈ check_290ebfbcc630_10.items, matched check_290ebfbcc630_10 e s = true) ∧
      (requiresAll check_290ebfbcc630_10.mode = true → ∀ s ∈ check_290ebfbcc630_10.items, accounted check_290ebfbcc630_10 e s = true) :=
  confirmed_iff check_290ebfbcc630_10 e
set_option maxRecDepth 4096 in
example : tests check_290ebfbcc630_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十七条（节选）　获悉发生或者可能发生突发事件信息的行政机关，应当按照下列规定报送信息，必要时可以越级上报：（一）乡镇人民政府、街道办事处向区、县人民政府报告；（二）区、县人民政府有关部门向本级人民政府、市人民政府有关主管部门报告，同时向本级人民政府有关部门和发生地乡镇人民政府、街道办事处通报；（三）区、县人民政府向市人民政府报告，同时向市人民政府有关主管部门通报；（四）市人民政府有关部门向市人民政府报告，并按照规定向国务院有关主管部门报告，同时向发生地区、县人民政府和本级人民政府有关部门通报；（五）市人民政府获悉重大、特别重大突发事件信息，向国务院报告，必要时通报相关地区人民政府。
连续编号分项核对·列举事项的分项归属
-/
def check_c747a087ce4a_37 : Rule :=
  ⟨"获悉发生或者可能发生突发事件信息的行政机关，应当按照下列规定报送信息，必要时可以越级上报：", .candidate, ["乡镇人民政府、街道办事处向区、县人民政府报告", "区、县人民政府有关部门向本级人民政府、市人民政府有关主管部门报告，同时向本级人民政府有关部门和发生地乡镇人民政府、街道办事处通报", "区、县人民政府向市人民政府报告，同时向市人民政府有关主管部门通报", "市人民政府有关部门向市人民政府报告，并按照规定向国务院有关主管部门报告，同时向发生地区、县人民政府和本级人民政府有关部门通报", "市人民政府获悉重大、特别重大突发事件信息，向国务院报告，必要时通报相关地区人民政府"]⟩
theorem rule_c747a087ce4a_37 (e : Evidence) :
    confirmed check_c747a087ce4a_37 e = true ↔ e.sameCase = true ∧ e.common check_c747a087ce4a_37.head = .yes ∧
      (∃ s ∈ check_c747a087ce4a_37.items, matched check_c747a087ce4a_37 e s = true) ∧
      (requiresAll check_c747a087ce4a_37.mode = true → ∀ s ∈ check_c747a087ce4a_37.items, accounted check_c747a087ce4a_37 e s = true) :=
  confirmed_iff check_c747a087ce4a_37 e
set_option maxRecDepth 4096 in
example : tests check_c747a087ce4a_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七十三条（节选）　超出责任限额的部分，按照下列规定承担赔偿责任：（一）机动车之间发生交通事故，一方当事人有上述行为的，承担全部赔偿责任；两方或者两方以上当事人均有上述行为的，平均分担赔偿责任；（二）机动车与非机动车、行人发生交通事故，机动车一方有上述行为，又没有证据证明非机动车、行人有交通安全违法行为以及机动车驾驶人已经采取必要处置措施的，由机动车一方承担赔偿责任。
连续编号分项核对·列举事项的分项归属
-/
def check_b63be49b9f98_73 : Rule :=
  ⟨"超出责任限额的部分，按照下列规定承担赔偿责任：", .candidate, ["机动车之间发生交通事故，一方当事人有上述行为的，承担全部赔偿责任；两方或者两方以上当事人均有上述行为的，平均分担赔偿责任", "机动车与非机动车、行人发生交通事故，机动车一方有上述行为，又没有证据证明非机动车、行人有交通安全违法行为以及机动车驾驶人已经采取必要处置措施的，由机动车一方承担赔偿责任"]⟩
theorem rule_b63be49b9f98_73 (e : Evidence) :
    confirmed check_b63be49b9f98_73 e = true ↔ e.sameCase = true ∧ e.common check_b63be49b9f98_73.head = .yes ∧
      (∃ s ∈ check_b63be49b9f98_73.items, matched check_b63be49b9f98_73 e s = true) ∧
      (requiresAll check_b63be49b9f98_73.mode = true → ∀ s ∈ check_b63be49b9f98_73.items, accounted check_b63be49b9f98_73 e s = true) :=
  confirmed_iff check_b63be49b9f98_73 e
set_option maxRecDepth 4096 in
example : tests check_b63be49b9f98_73 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十七条（节选）　举行集会、游行、示威，有下列情形之一的，公安机关应当予以制止：（一）未依法申请或者申请未获许可的；（二）未按照公安机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_9b2965b41970_17 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，公安机关应当予以制止：", .reason, ["未依法申请或者申请未获许可的", "未按照公安机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_9b2965b41970_17 (e : Evidence) :
    confirmed check_9b2965b41970_17 e = true ↔ e.sameCase = true ∧ e.common check_9b2965b41970_17.head = .yes ∧
      (∃ s ∈ check_9b2965b41970_17.items, matched check_9b2965b41970_17 e s = true) ∧
      (requiresAll check_9b2965b41970_17.mode = true → ∀ s ∈ check_9b2965b41970_17.items, accounted check_9b2965b41970_17 e s = true) :=
  confirmed_iff check_9b2965b41970_17 e
set_option maxRecDepth 4096 in
example : tests check_9b2965b41970_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四条（节选）　本市建筑绿色发展遵循以下基本要求：（一）坚持首都城市战略定位，落实北京城市总体规划，与历史文化名城保护、城市更新等工作相结合，与市政基础设施建设、韧性城市建设等相衔接；（二）坚持以人民为中心，提升建筑安全耐久、健康舒适、便利宜居等综合性能，兼顾绿色低碳技术应用的适用性与经济性；（三）坚持首善标准，在政策保障、技术应用、产业支撑等方面先行先试，发挥首都功能核心区、城市副中心等示范引领作用；（四）坚持创新驱动，鼓励科技研发，支持产学研用合作，激发市场活力；（五）坚持区域协同，加强京津冀建筑领域绿色低碳合作，促进政策互动、资源共享。
连续编号分项核对·列举事项的分项归属
-/
def check_869b4067cc8c_4 : Rule :=
  ⟨"本市建筑绿色发展遵循以下基本要求：", .candidate, ["坚持首都城市战略定位，落实北京城市总体规划，与历史文化名城保护、城市更新等工作相结合，与市政基础设施建设、韧性城市建设等相衔接", "坚持以人民为中心，提升建筑安全耐久、健康舒适、便利宜居等综合性能，兼顾绿色低碳技术应用的适用性与经济性", "坚持首善标准，在政策保障、技术应用、产业支撑等方面先行先试，发挥首都功能核心区、城市副中心等示范引领作用", "坚持创新驱动，鼓励科技研发，支持产学研用合作，激发市场活力", "坚持区域协同，加强京津冀建筑领域绿色低碳合作，促进政策互动、资源共享"]⟩
theorem rule_869b4067cc8c_4 (e : Evidence) :
    confirmed check_869b4067cc8c_4 e = true ↔ e.sameCase = true ∧ e.common check_869b4067cc8c_4.head = .yes ∧
      (∃ s ∈ check_869b4067cc8c_4.items, matched check_869b4067cc8c_4 e s = true) ∧
      (requiresAll check_869b4067cc8c_4.mode = true → ∀ s ∈ check_869b4067cc8c_4.items, accounted check_869b4067cc8c_4 e s = true) :=
  confirmed_iff check_869b4067cc8c_4 e
set_option maxRecDepth 4096 in
example : tests check_869b4067cc8c_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十七条（节选）　下列地区除在国家重大活动期间由市人民政府决定设置外，禁止利用交通、照明、电力、通信、邮政、环境卫生等公共设施设置标语宣传品：（一）天安门广场地区；（二）中南海周边北起文津街府右街路口、南至府右街长安街路段的沿街地区，西起文津街府右街路口、东至文津街北长街的沿街地区，北起文津街北长街路口、南至南长街长安街路段的沿街地区；（三）城市副中心行政办公区；（四）长安街及其延长线东起国贸桥东端西至新兴桥西端、二环路、高速公路；（五）市人民政府确定的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_a7be32fafc73_37 : Rule :=
  ⟨"下列地区除在国家重大活动期间由市人民政府决定设置外，禁止利用交通、照明、电力、通信、邮政、环境卫生等公共设施设置标语宣传品：", .candidate, ["天安门广场地区", "中南海周边北起文津街府右街路口、南至府右街长安街路段的沿街地区，西起文津街府右街路口、东至文津街北长街的沿街地区，北起文津街北长街路口、南至南长街长安街路段的沿街地区", "城市副中心行政办公区", "长安街及其延长线东起国贸桥东端西至新兴桥西端、二环路、高速公路", "市人民政府确定的其他区域"]⟩
theorem rule_a7be32fafc73_37 (e : Evidence) :
    confirmed check_a7be32fafc73_37 e = true ↔ e.sameCase = true ∧ e.common check_a7be32fafc73_37.head = .yes ∧
      (∃ s ∈ check_a7be32fafc73_37.items, matched check_a7be32fafc73_37 e s = true) ∧
      (requiresAll check_a7be32fafc73_37.mode = true → ∀ s ∈ check_a7be32fafc73_37.items, accounted check_a7be32fafc73_37 e s = true) :=
  confirmed_iff check_a7be32fafc73_37 e
set_option maxRecDepth 4096 in
example : tests check_a7be32fafc73_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十一条（节选）　户外广告设施、牌匾标识和标语宣传品的所有人应当对户外广告设施、牌匾标识和标语宣传品承担下列日常维护责任：（一）保持户外广告设施、牌匾标识和标语宣传品整洁、完好、美观；出现破损、画面脏污、严重褪色、字体残缺等影响市容市貌情形的，及时维修、更新；（二）配置夜间照明设施的，保持照明设施功能完好；（三）设置霓虹灯、电子显示装置、灯箱等设施的，保持功能正常、显示完整；设施残损、显示异常的，及时维护、更换，并在修复前停止使用；（四）相关设施达到设计使用年限的，及时更新。
连续编号分项核对·逐项要求的履行记录
-/
def check_a7be32fafc73_41 : Rule :=
  ⟨"户外广告设施、牌匾标识和标语宣传品的所有人应当对户外广告设施、牌匾标识和标语宣传品承担下列日常维护责任：", .duty, ["保持户外广告设施、牌匾标识和标语宣传品整洁、完好、美观；出现破损、画面脏污、严重褪色、字体残缺等影响市容市貌情形的，及时维修、更新", "配置夜间照明设施的，保持照明设施功能完好", "设置霓虹灯、电子显示装置、灯箱等设施的，保持功能正常、显示完整；设施残损、显示异常的，及时维护、更换，并在修复前停止使用", "相关设施达到设计使用年限的，及时更新"]⟩
theorem rule_a7be32fafc73_41 (e : Evidence) :
    confirmed check_a7be32fafc73_41 e = true ↔ e.sameCase = true ∧ e.common check_a7be32fafc73_41.head = .yes ∧
      (∃ s ∈ check_a7be32fafc73_41.items, matched check_a7be32fafc73_41 e s = true) ∧
      (requiresAll check_a7be32fafc73_41.mode = true → ∀ s ∈ check_a7be32fafc73_41.items, accounted check_a7be32fafc73_41 e s = true) :=
  confirmed_iff check_a7be32fafc73_41 e
set_option maxRecDepth 4096 in
example : tests check_a7be32fafc73_41 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第二十九条（节选）　在交通出行方面，重点治理下列不文明行为：（一）驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用灯光，行经斑马线不礼让行人，违法占用应急车道；（二）驾驶非机动车不按照交通信号通行，不在非机动车道行驶，逆行，乱穿马路；（三）行人不按照交通信号通行，乱穿马路，翻越交通护栏；（四）乘坐公共交通工具抢占座位；（五）从车辆中向外抛物；（六）使用互联网租赁自行车不按照规定停放。
连续编号分项核对·列举事项的分项归属
-/
def check_f169fc7964b5_29 : Rule :=
  ⟨"在交通出行方面，重点治理下列不文明行为：", .candidate, ["驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用灯光，行经斑马线不礼让行人，违法占用应急车道", "驾驶非机动车不按照交通信号通行，不在非机动车道行驶，逆行，乱穿马路", "行人不按照交通信号通行，乱穿马路，翻越交通护栏", "乘坐公共交通工具抢占座位", "从车辆中向外抛物", "使用互联网租赁自行车不按照规定停放"]⟩
theorem rule_f169fc7964b5_29 (e : Evidence) :
    confirmed check_f169fc7964b5_29 e = true ↔ e.sameCase = true ∧ e.common check_f169fc7964b5_29.head = .yes ∧
      (∃ s ∈ check_f169fc7964b5_29.items, matched check_f169fc7964b5_29 e s = true) ∧
      (requiresAll check_f169fc7964b5_29.mode = true → ∀ s ∈ check_f169fc7964b5_29.items, accounted check_f169fc7964b5_29 e s = true) :=
  confirmed_iff check_f169fc7964b5_29 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十一条（节选）　在旅游方面，重点治理下列不文明行为：（一）以刻划、涂污或者其他方式损坏文物古迹、旅游设施；（二）采挖景区植物，攀折花木，损坏草坪、树木；（三）伤害或者违规投喂动物。
连续编号分项核对·列举事项的分项归属
-/
def check_f169fc7964b5_31 : Rule :=
  ⟨"在旅游方面，重点治理下列不文明行为：", .candidate, ["以刻划、涂污或者其他方式损坏文物古迹、旅游设施", "采挖景区植物，攀折花木，损坏草坪、树木", "伤害或者违规投喂动物"]⟩
theorem rule_f169fc7964b5_31 (e : Evidence) :
    confirmed check_f169fc7964b5_31 e = true ↔ e.sameCase = true ∧ e.common check_f169fc7964b5_31.head = .yes ∧
      (∃ s ∈ check_f169fc7964b5_31.items, matched check_f169fc7964b5_31 e s = true) ∧
      (requiresAll check_f169fc7964b5_31.mode = true → ∀ s ∈ check_f169fc7964b5_31.items, accounted check_f169fc7964b5_31 e s = true) :=
  confirmed_iff check_f169fc7964b5_31 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第十三条（节选）　知识产权保护管理部门在查处涉嫌侵权违法行为时，有权采取下列措施：（一）询问有关当事人，调查有关情况；（二）查阅、复制有关资料；（三）对有关场所和物品实施现场检查；（四）对有关场所和物品依法查封或者扣押。
连续编号分项核对·列举事项的分项归属
-/
def check_37cf4ece56e5_13 : Rule :=
  ⟨"知识产权保护管理部门在查处涉嫌侵权违法行为时，有权采取下列措施：", .candidate, ["询问有关当事人，调查有关情况", "查阅、复制有关资料", "对有关场所和物品实施现场检查", "对有关场所和物品依法查封或者扣押"]⟩
theorem rule_37cf4ece56e5_13 (e : Evidence) :
    confirmed check_37cf4ece56e5_13 e = true ↔ e.sameCase = true ∧ e.common check_37cf4ece56e5_13.head = .yes ∧
      (∃ s ∈ check_37cf4ece56e5_13.items, matched check_37cf4ece56e5_13 e s = true) ∧
      (requiresAll check_37cf4ece56e5_13.mode = true → ∀ s ∈ check_37cf4ece56e5_13.items, accounted check_37cf4ece56e5_13 e s = true) :=
  confirmed_iff check_37cf4ece56e5_13 e
set_option maxRecDepth 4096 in
example : tests check_37cf4ece56e5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十三条（节选）　见义勇为负伤人员的医疗费用分别不同情况采取下列办法解决：（一）由加害人依法承担；（二）由社会保险机构按规定支付；（三）由所在工作单位提供资助。
连续编号分项核对·列举事项的分项归属
-/
def check_3a47361a5cba_13 : Rule :=
  ⟨"见义勇为负伤人员的医疗费用分别不同情况采取下列办法解决：", .candidate, ["由加害人依法承担", "由社会保险机构按规定支付", "由所在工作单位提供资助"]⟩
theorem rule_3a47361a5cba_13 (e : Evidence) :
    confirmed check_3a47361a5cba_13 e = true ↔ e.sameCase = true ∧ e.common check_3a47361a5cba_13.head = .yes ∧
      (∃ s ∈ check_3a47361a5cba_13.items, matched check_3a47361a5cba_13 e s = true) ∧
      (requiresAll check_3a47361a5cba_13.mode = true → ∀ s ∈ check_3a47361a5cba_13.items, accounted check_3a47361a5cba_13 e s = true) :=
  confirmed_iff check_3a47361a5cba_13 e
set_option maxRecDepth 4096 in
example : tests check_3a47361a5cba_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第十三条（节选）　野生动物栖息地管理机构或者责任单位，应当采取下列措施保护野生动物：（一）制定并实施野生动物保护管理工作制度；（二）设置野生动物保护标识牌，明确保护范围、物种和级别；（三）采取种植食源植物，建立生态岛或者保育区，配置巢箱、鸟食台、饮水槽等多种方式，营造适宜野生动物生息繁衍的环境；（四）避免开展影响野生动物生息繁衍环境的芦苇收割、植被修剪、农药喷洒等活动；（五）制止追逐、惊扰、随意投食、引诱拍摄、制造高分贝噪声、闪烁射灯等干扰野生动物生息繁衍的行为；（六）野生动物主管部门确定的其他保护措施。
连续编号分项核对·列举事项的分项归属
-/
def check_57c160480a31_13 : Rule :=
  ⟨"野生动物栖息地管理机构或者责任单位，应当采取下列措施保护野生动物：", .candidate, ["制定并实施野生动物保护管理工作制度", "设置野生动物保护标识牌，明确保护范围、物种和级别", "采取种植食源植物，建立生态岛或者保育区，配置巢箱、鸟食台、饮水槽等多种方式，营造适宜野生动物生息繁衍的环境", "避免开展影响野生动物生息繁衍环境的芦苇收割、植被修剪、农药喷洒等活动", "制止追逐、惊扰、随意投食、引诱拍摄、制造高分贝噪声、闪烁射灯等干扰野生动物生息繁衍的行为", "野生动物主管部门确定的其他保护措施"]⟩
theorem rule_57c160480a31_13 (e : Evidence) :
    confirmed check_57c160480a31_13 e = true ↔ e.sameCase = true ∧ e.common check_57c160480a31_13.head = .yes ∧
      (∃ s ∈ check_57c160480a31_13.items, matched check_57c160480a31_13 e s = true) ∧
      (requiresAll check_57c160480a31_13.mode = true → ∀ s ∈ check_57c160480a31_13.items, accounted check_57c160480a31_13 e s = true) :=
  confirmed_iff check_57c160480a31_13 e
set_option maxRecDepth 4096 in
example : tests check_57c160480a31_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第二十七条（节选）　有关区人民政府有序推动具备以下条件的长城点段辟为参观游览区：（一）符合长城保护总体规划和本市长城保护规划的要求；（二）适宜参观游览，并能够满足游客安全和长城文物安全的要求；（三）已划定并公布保护范围和建设控制地带，建立保护标志、记录档案，且有明确的保护机构。
连续编号分项核对·列举事项的分项归属
-/
def check_d89de885c8e2_27 : Rule :=
  ⟨"有关区人民政府有序推动具备以下条件的长城点段辟为参观游览区：", .candidate, ["符合长城保护总体规划和本市长城保护规划的要求", "适宜参观游览，并能够满足游客安全和长城文物安全的要求", "已划定并公布保护范围和建设控制地带，建立保护标志、记录档案，且有明确的保护机构"]⟩
theorem rule_d89de885c8e2_27 (e : Evidence) :
    confirmed check_d89de885c8e2_27 e = true ↔ e.sameCase = true ∧ e.common check_d89de885c8e2_27.head = .yes ∧
      (∃ s ∈ check_d89de885c8e2_27.items, matched check_d89de885c8e2_27 e s = true) ∧
      (requiresAll check_d89de885c8e2_27.mode = true → ∀ s ∈ check_d89de885c8e2_27.items, accounted check_d89de885c8e2_27 e s = true) :=
  confirmed_iff check_d89de885c8e2_27 e
set_option maxRecDepth 4096 in
example : tests check_d89de885c8e2_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十六条（节选）　补充保险和福利协商内容主要包括：（一）补充保险的种类、范围、标准；（二）福利制度和设施；（三）职工健康体检；（四）医疗期、停工留薪期的延长及其待遇；（五）职工亲属福利制度；（六）法定公益金、福利费的使用方案。
连续编号分项核对·列举事项的分项归属
-/
def check_6c4a53bd9021_26 : Rule :=
  ⟨"补充保险和福利协商内容主要包括：", .candidate, ["补充保险的种类、范围、标准", "福利制度和设施", "职工健康体检", "医疗期、停工留薪期的延长及其待遇", "职工亲属福利制度", "法定公益金、福利费的使用方案"]⟩
theorem rule_6c4a53bd9021_26 (e : Evidence) :
    confirmed check_6c4a53bd9021_26 e = true ↔ e.sameCase = true ∧ e.common check_6c4a53bd9021_26.head = .yes ∧
      (∃ s ∈ check_6c4a53bd9021_26.items, matched check_6c4a53bd9021_26 e s = true) ∧
      (requiresAll check_6c4a53bd9021_26.mode = true → ∀ s ∈ check_6c4a53bd9021_26.items, accounted check_6c4a53bd9021_26 e s = true) :=
  confirmed_iff check_6c4a53bd9021_26 e
set_option maxRecDepth 4096 in
example : tests check_6c4a53bd9021_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第十四条（节选）　下列非机动车经登记，取得本市非机动车行驶证、号牌，方可在本市道路行驶：（一）电动自行车；（二）残疾人机动轮椅车；（三）市人民政府规定应当登记并取得牌证的人力三轮车等其他非机动车。
连续编号分项核对·列举事项的分项归属
-/
def check_3b6d4c5db074_14 : Rule :=
  ⟨"下列非机动车经登记，取得本市非机动车行驶证、号牌，方可在本市道路行驶：", .candidate, ["电动自行车", "残疾人机动轮椅车", "市人民政府规定应当登记并取得牌证的人力三轮车等其他非机动车"]⟩
theorem rule_3b6d4c5db074_14 (e : Evidence) :
    confirmed check_3b6d4c5db074_14 e = true ↔ e.sameCase = true ∧ e.common check_3b6d4c5db074_14.head = .yes ∧
      (∃ s ∈ check_3b6d4c5db074_14.items, matched check_3b6d4c5db074_14 e s = true) ∧
      (requiresAll check_3b6d4c5db074_14.mode = true → ∀ s ∈ check_3b6d4c5db074_14.items, accounted check_3b6d4c5db074_14 e s = true) :=
  confirmed_iff check_3b6d4c5db074_14 e
set_option maxRecDepth 4096 in
example : tests check_3b6d4c5db074_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十七条（节选）　市、区人民政府建立本级代表性项目名录，将符合下列条件的非物质文化遗产项目列入名录予以保护：（一）体现中华优秀传统文化；（二）具有历史、文学、艺术、科学价值；（三）具有地域特色且在本行政区域内有较大影响力。
连续编号分项核对·列举事项的分项归属
-/
def check_b5d83e6244aa_17 : Rule :=
  ⟨"市、区人民政府建立本级代表性项目名录，将符合下列条件的非物质文化遗产项目列入名录予以保护：", .candidate, ["体现中华优秀传统文化", "具有历史、文学、艺术、科学价值", "具有地域特色且在本行政区域内有较大影响力"]⟩
theorem rule_b5d83e6244aa_17 (e : Evidence) :
    confirmed check_b5d83e6244aa_17 e = true ↔ e.sameCase = true ∧ e.common check_b5d83e6244aa_17.head = .yes ∧
      (∃ s ∈ check_b5d83e6244aa_17.items, matched check_b5d83e6244aa_17 e s = true) ∧
      (requiresAll check_b5d83e6244aa_17.mode = true → ∀ s ∈ check_b5d83e6244aa_17.items, accounted check_b5d83e6244aa_17 e s = true) :=
  confirmed_iff check_b5d83e6244aa_17 e
set_option maxRecDepth 4096 in
example : tests check_b5d83e6244aa_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第九条（节选）　开发区管委会行使下列职权：（一）保证国家法律、法规和产业政策在开发区贯彻实施；（二）编制开发区总体规划和经济、社会发展计划，经市人民政府批准后组织实施；（三）制定并组织实施开发区的行政管理规定；（四）按照规定权限审核、批准开发区各类投资项目；（五）按照开发区的总体规划，对开发区的土地实行统一管理；（六）统一规划、管理开发区的各项基础设施和公共设施；（七）管理开发区的财政收支；（八）管理开发区的进出口事务；（九）管理开发区的涉外事务；（十）管理开发区的工商行政、劳动、人事、统计、物价、技术监督、城市建设、房地产、环境保护、环境卫生、公安、司法行政和计划生育等行政工作；（十一）兴办、管理开发区的教育、文化、卫生、体育等社会公益事业；（十二）监督、检查、协调有关部门设在开发区的分支机构的工作；（十三）市人民政府授予的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_a4db9d566f2a_9 : Rule :=
  ⟨"开发区管委会行使下列职权：", .candidate, ["保证国家法律、法规和产业政策在开发区贯彻实施", "编制开发区总体规划和经济、社会发展计划，经市人民政府批准后组织实施", "制定并组织实施开发区的行政管理规定", "按照规定权限审核、批准开发区各类投资项目", "按照开发区的总体规划，对开发区的土地实行统一管理", "统一规划、管理开发区的各项基础设施和公共设施", "管理开发区的财政收支", "管理开发区的进出口事务", "管理开发区的涉外事务", "管理开发区的工商行政、劳动、人事、统计、物价、技术监督、城市建设、房地产、环境保护、环境卫生、公安、司法行政和计划生育等行政工作", "兴办、管理开发区的教育、文化、卫生、体育等社会公益事业", "监督、检查、协调有关部门设在开发区的分支机构的工作", "市人民政府授予的其他职权"]⟩
theorem rule_a4db9d566f2a_9 (e : Evidence) :
    confirmed check_a4db9d566f2a_9 e = true ↔ e.sameCase = true ∧ e.common check_a4db9d566f2a_9.head = .yes ∧
      (∃ s ∈ check_a4db9d566f2a_9.items, matched check_a4db9d566f2a_9 e s = true) ∧
      (requiresAll check_a4db9d566f2a_9.mode = true → ∀ s ∈ check_a4db9d566f2a_9.items, accounted check_a4db9d566f2a_9 e s = true) :=
  confirmed_iff check_a4db9d566f2a_9 e
set_option maxRecDepth 4096 in
example : tests check_a4db9d566f2a_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
