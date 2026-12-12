import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三条（节选）　市、县级市人民政府应当加强对不动产登记工作的领导，研究、协调不动产登记工作中的重大事项，保障不动产登记工作经费投入，推动不动产登记工作依法高效开展。
并列四项任务
-/
def check_adf5ac18c003_3 : Rule := ⟨"市、县级市人民政府", "加强对不动产登记工作的领导", "研究、协调不动产登记工作中的重大事项", ["保障不动产登记工作经费投入", "推动不动产登记工作依法高效开展"]⟩
theorem rule_adf5ac18c003_3 (x : Record) :
    review check_adf5ac18c003_3 x = .missing ↔ gap check_adf5ac18c003_3 x :=
  missing_iff check_adf5ac18c003_3 x
example : tests check_adf5ac18c003_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十条（节选）　市、县级市、区人民政府以及有关行政管理部门应当加强教育信息化建设，完善信息网络基础设施和数字化资源的建设、管理体系，促进优质教育资源区域共享。
并列三项任务
-/
def check_823bd5d3c5d8_20 : Rule := ⟨"市、县级市、区人民政府以及有关行政管理部门", "加强教育信息化建设", "完善信息网络基础设施和数字化资源的建设、管理体系", ["促进优质教育资源区域共享"]⟩
theorem rule_823bd5d3c5d8_20 (x : Record) :
    review check_823bd5d3c5d8_20 x = .missing ↔ gap check_823bd5d3c5d8_20 x :=
  missing_iff check_823bd5d3c5d8_20 x
example : tests check_823bd5d3c5d8_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十三条（节选）　县级市、区人民政府及其教育行政部门应当完善师资管理体制，建立健全学校校长、教师定期交流制度，组织校长、教师在城乡之间、校际之间合理流动，促进区域内师资均衡配置。
并列四项任务
-/
def check_823bd5d3c5d8_23 : Rule := ⟨"县级市、区人民政府及其教育行政部门", "完善师资管理体制", "建立健全学校校长、教师定期交流制度", ["组织校长、教师在城乡之间、校际之间合理流动", "促进区域内师资均衡配置"]⟩
theorem rule_823bd5d3c5d8_23 (x : Record) :
    review check_823bd5d3c5d8_23 x = .missing ↔ gap check_823bd5d3c5d8_23 x :=
  missing_iff check_823bd5d3c5d8_23 x
example : tests check_823bd5d3c5d8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十四条（节选）　市、县级市、区教育行政部门应当建立健全教师培训制度，完善市、县级市和区、学校培训体系，开展教师全员培训和骨干培训，促进教师专业发展，提升教师队伍素质。
并列五项任务
-/
def check_823bd5d3c5d8_24 : Rule := ⟨"市、县级市、区教育行政部门", "建立健全教师培训制度", "完善市、县级市和区、学校培训体系", ["开展教师全员培训和骨干培训", "促进教师专业发展", "提升教师队伍素质"]⟩
theorem rule_823bd5d3c5d8_24 (x : Record) :
    review check_823bd5d3c5d8_24 x = .missing ↔ gap check_823bd5d3c5d8_24 x :=
  missing_iff check_823bd5d3c5d8_24 x
example : tests check_823bd5d3c5d8_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十七条（节选）　市、县级市、区人民政府及其教育行政部门应当推进现代学校制度建设，落实中小学校长负责制，促进学校依法自主管理。
并列三项任务
-/
def check_823bd5d3c5d8_27 : Rule := ⟨"市、县级市、区人民政府及其教育行政部门", "推进现代学校制度建设", "落实中小学校长负责制", ["促进学校依法自主管理"]⟩
theorem rule_823bd5d3c5d8_27 (x : Record) :
    review check_823bd5d3c5d8_27 x = .missing ↔ gap check_823bd5d3c5d8_27 x :=
  missing_iff check_823bd5d3c5d8_27 x
example : tests check_823bd5d3c5d8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对优化营商环境工作的组织领导，健全统筹推进机制，制定优化营商环境政策措施，协调解决优化营商环境工作中的重大问题。
并列四项任务
-/
def check_fdb5285a6d90_4 : Rule := ⟨"市、县级市、区人民政府", "加强对优化营商环境工作的组织领导", "健全统筹推进机制", ["制定优化营商环境政策措施", "协调解决优化营商环境工作中的重大问题"]⟩
theorem rule_fdb5285a6d90_4 (x : Record) :
    review check_fdb5285a6d90_4 x = .missing ↔ gap check_fdb5285a6d90_4 x :=
  missing_iff check_fdb5285a6d90_4 x
example : tests check_fdb5285a6d90_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十八条（节选）　市、县级市、区人民政府应当推进融资担保体系建设，规范政府性融资担保机构发展，引导金融机构加大对中小微企业资金扶持力度。
并列三项任务
-/
def check_fdb5285a6d90_18 : Rule := ⟨"市、县级市、区人民政府", "推进融资担保体系建设", "规范政府性融资担保机构发展", ["引导金融机构加大对中小微企业资金扶持力度"]⟩
theorem rule_fdb5285a6d90_18 (x : Record) :
    review check_fdb5285a6d90_18 x = .missing ↔ gap check_fdb5285a6d90_18 x :=
  missing_iff check_fdb5285a6d90_18 x
example : tests check_fdb5285a6d90_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十三条（节选）　市、县级市、区人民政府及其有关部门应当完善政策措施，强化创新服务，鼓励和支持市场主体拓展创新空间，持续推进产品、技术、商业模式、管理等创新；
并列四项任务
-/
def check_fdb5285a6d90_23 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "完善政策措施", "强化创新服务", ["鼓励和支持市场主体拓展创新空间", "持续推进产品、技术、商业模式、管理等创新"]⟩
theorem rule_fdb5285a6d90_23 (x : Record) :
    review check_fdb5285a6d90_23 x = .missing ↔ gap check_fdb5285a6d90_23 x :=
  missing_iff check_fdb5285a6d90_23 x
example : tests check_fdb5285a6d90_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十四条（节选）　市、县级市、区人民政府及其有关部门应当推进商业秘密保护创新试点工作，完善商业秘密保护机制体系，加强商业秘密保护政策支持和公共服务，保护企业核心竞争力。
并列四项任务
-/
def check_fdb5285a6d90_24 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推进商业秘密保护创新试点工作", "完善商业秘密保护机制体系", ["加强商业秘密保护政策支持和公共服务", "保护企业核心竞争力"]⟩
theorem rule_fdb5285a6d90_24 (x : Record) :
    review check_fdb5285a6d90_24 x = .missing ↔ gap check_fdb5285a6d90_24 x :=
  missing_iff check_fdb5285a6d90_24 x
example : tests check_fdb5285a6d90_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十七条（节选）　市、县级市、区人民政府应当加快数据要素市场化建设，发展数据运营机构、数据经纪人，推进数据交易，规范数据交易行为，促进数据高效流通。
并列五项任务
-/
def check_fdb5285a6d90_27 : Rule := ⟨"市、县级市、区人民政府", "加快数据要素市场化建设", "发展数据运营机构、数据经纪人", ["推进数据交易", "规范数据交易行为", "促进数据高效流通"]⟩
theorem rule_fdb5285a6d90_27 (x : Record) :
    review check_fdb5285a6d90_27 x = .missing ↔ gap check_fdb5285a6d90_27 x :=
  missing_iff check_fdb5285a6d90_27 x
example : tests check_fdb5285a6d90_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三十四条（节选）　市、县级市、区人民政府及其有关部门应当创新政务服务方式，加强业务协同办理，优化政务服务流程，推动线上和线下融合办理，构建标准化、规范化、便利化的政务服务体系。
并列五项任务
-/
def check_fdb5285a6d90_34 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "创新政务服务方式", "加强业务协同办理", ["优化政务服务流程", "推动线上和线下融合办理", "构建标准化、规范化、便利化的政务服务体系"]⟩
theorem rule_fdb5285a6d90_34 (x : Record) :
    review check_fdb5285a6d90_34 x = .missing ↔ gap check_fdb5285a6d90_34 x :=
  missing_iff check_fdb5285a6d90_34 x
example : tests check_fdb5285a6d90_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十七条（节选）　市、县级市、区人民政府应当完善促进消费政策体系，培育发展数字消费、网络消费等新模式、新业态，促进消费线上线下融合，构建多层次、高品质消费平台，建设专业化、特色化的区域性消费中心城市。
并列五项任务
-/
def check_fdb5285a6d90_67 : Rule := ⟨"市、县级市、区人民政府", "完善促进消费政策体系", "培育发展数字消费、网络消费等新模式、新业态", ["促进消费线上线下融合", "构建多层次、高品质消费平台", "建设专业化、特色化的区域性消费中心城市"]⟩
theorem rule_fdb5285a6d90_67 (x : Record) :
    review check_fdb5285a6d90_67 x = .missing ↔ gap check_fdb5285a6d90_67 x :=
  missing_iff check_fdb5285a6d90_67 x
example : tests check_fdb5285a6d90_67 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十八条（节选）　市、县级市、区人民政府和司法机关应当加强社会信用体系建设，建立覆盖全社会的信用系统，持续推进政务诚信、商务诚信、社会诚信和司法公信建设，提高全社会诚信意识和信用水平。
并列四项任务
-/
def check_fdb5285a6d90_68 : Rule := ⟨"市、县级市、区人民政府和司法机关", "加强社会信用体系建设", "建立覆盖全社会的信用系统", ["持续推进政务诚信、商务诚信、社会诚信和司法公信建设", "提高全社会诚信意识和信用水平"]⟩
theorem rule_fdb5285a6d90_68 (x : Record) :
    review check_fdb5285a6d90_68 x = .missing ↔ gap check_fdb5285a6d90_68 x :=
  missing_iff check_fdb5285a6d90_68 x
example : tests check_fdb5285a6d90_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十五条（节选）　市、县级市、区人民政府及其有关部门应当优化律师、公证、司法鉴定、调解、仲裁等法律服务资源配置，保障公共法律服务供给，加快建设覆盖城乡、便捷高效、均等普惠的公共法律服务体系。
并列三项任务
-/
def check_fdb5285a6d90_75 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "优化律师、公证、司法鉴定、调解、仲裁等法律服务资源配置", "保障公共法律服务供给", ["加快建设覆盖城乡、便捷高效、均等普惠的公共法律服务体系"]⟩
theorem rule_fdb5285a6d90_75 (x : Record) :
    review check_fdb5285a6d90_75 x = .missing ↔ gap check_fdb5285a6d90_75 x :=
  missing_iff check_fdb5285a6d90_75 x
example : tests check_fdb5285a6d90_75 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十六条（节选）　人民法院应当推进民事诉讼繁简分流机制改革，提升审判的质量和效率。
并列两项任务
-/
def check_fdb5285a6d90_76 : Rule := ⟨"人民法院", "推进民事诉讼繁简分流机制改革", "提升审判的质量和效率", []⟩
theorem rule_fdb5285a6d90_76 (x : Record) :
    review check_fdb5285a6d90_76 x = .missing ↔ gap check_fdb5285a6d90_76 x :=
  missing_iff check_fdb5285a6d90_76 x
example : tests check_fdb5285a6d90_76 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十七条（节选）　人民法院应当完善执行联动机制，加强与有关部门、人民检察院以及企事业单位的协作，健全信息共享机制。
并列三项任务
-/
def check_fdb5285a6d90_77 : Rule := ⟨"人民法院", "完善执行联动机制", "加强与有关部门、人民检察院以及企事业单位的协作", ["健全信息共享机制"]⟩
theorem rule_fdb5285a6d90_77 (x : Record) :
    review check_fdb5285a6d90_77 x = .missing ↔ gap check_fdb5285a6d90_77 x :=
  missing_iff check_fdb5285a6d90_77 x
example : tests check_fdb5285a6d90_77 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第二十二条（节选）　市、县级市、区人民政府及其有关部门应当推动形成丰富多元、满足不同需求的低空应用场景，促进低空产品和服务市场化、规模化、集约化。
并列两项任务
-/
def check_87fabaf35add_22 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推动形成丰富多元、满足不同需求的低空应用场景", "促进低空产品和服务市场化、规模化、集约化", []⟩
theorem rule_87fabaf35add_22 (x : Record) :
    review check_87fabaf35add_22 x = .missing ↔ gap check_87fabaf35add_22 x :=
  missing_iff check_87fabaf35add_22 x
example : tests check_87fabaf35add_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第二十六条（节选）　应急管理、公安、消防救援等部门和机构应当加快建设低空应急监测和救援体系，健全协调联动机制，推动低空航空器在高层建筑和森林防灭火、灾情侦察、应急通信、救生救援等领域的应用。
并列三项任务
-/
def check_87fabaf35add_26 : Rule := ⟨"应急管理、公安、消防救援等部门和机构", "加快建设低空应急监测和救援体系", "健全协调联动机制", ["推动低空航空器在高层建筑和森林防灭火、灾情侦察、应急通信、救生救援等领域的应用"]⟩
theorem rule_87fabaf35add_26 (x : Record) :
    review check_87fabaf35add_26 x = .missing ↔ gap check_87fabaf35add_26 x :=
  missing_iff check_87fabaf35add_26 x
example : tests check_87fabaf35add_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第二十七条（节选）　文广旅游、商务、体育等部门应当支持依托本市旅游资源，拓展空中观光、航拍航演等特色旅游场景应用；
并列两项任务
-/
def check_87fabaf35add_27 : Rule := ⟨"文广旅游、商务、体育等部门", "支持依托本市旅游资源", "拓展空中观光、航拍航演等特色旅游场景应用", []⟩
theorem rule_87fabaf35add_27 (x : Record) :
    review check_87fabaf35add_27 x = .missing ↔ gap check_87fabaf35add_27 x :=
  missing_iff check_87fabaf35add_27 x
example : tests check_87fabaf35add_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十一条（节选）　市、县级市、区人民政府及其有关部门应当推动完善低空经济产业生态，支持低空经济全产业链发展，引进和培育低空经济龙头企业，支持中小微企业与低空经济龙头企业配套协作。
并列四项任务
-/
def check_87fabaf35add_31 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推动完善低空经济产业生态", "支持低空经济全产业链发展", ["引进和培育低空经济龙头企业", "支持中小微企业与低空经济龙头企业配套协作"]⟩
theorem rule_87fabaf35add_31 (x : Record) :
    review check_87fabaf35add_31 x = .missing ↔ gap check_87fabaf35add_31 x :=
  missing_iff check_87fabaf35add_31 x
example : tests check_87fabaf35add_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十二条（节选）　市、县级市、区人民政府及其有关部门应当推进低空航空器安全、智能、绿色发展，支持高端航空器以及新一代通信感知、先进监视识别、精准拦截反制等设施设备制造业发展。
并列两项任务
-/
def check_87fabaf35add_32 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推进低空航空器安全、智能、绿色发展", "支持高端航空器以及新一代通信感知、先进监视识别、精准拦截反制等设施设备制造业发展", []⟩
theorem rule_87fabaf35add_32 (x : Record) :
    review check_87fabaf35add_32 x = .missing ↔ gap check_87fabaf35add_32 x :=
  missing_iff check_87fabaf35add_32 x
example : tests check_87fabaf35add_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十三条（节选）　市、县级市、区人民政府及其有关部门应当鼓励和支持集成电路、物联网、大数据、新材料、人工智能、数字孪生、云计算等产业与低空经济产业融合发展，支持企业向低空经济领域兼容转产。
并列两项任务
-/
def check_87fabaf35add_33 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "鼓励和支持集成电路、物联网、大数据、新材料、人工智能、数字孪生、云计算等产业与低空经济产业融合发展", "支持企业向低空经济领域兼容转产", []⟩
theorem rule_87fabaf35add_33 (x : Record) :
    review check_87fabaf35add_33 x = .missing ↔ gap check_87fabaf35add_33 x :=
  missing_iff check_87fabaf35add_33 x
example : tests check_87fabaf35add_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十八条（节选）　市、县级市、区人民政府应当建立联动投入保障机制，发挥政府投资基金作用，引导社会资本参与低空经济产业投资，加大对种子期、初创期链上企业的投资力度。
并列四项任务
-/
def check_87fabaf35add_38 : Rule := ⟨"市、县级市、区人民政府", "建立联动投入保障机制", "发挥政府投资基金作用", ["引导社会资本参与低空经济产业投资", "加大对种子期、初创期链上企业的投资力度"]⟩
theorem rule_87fabaf35add_38 (x : Record) :
    review check_87fabaf35add_38 x = .missing ↔ gap check_87fabaf35add_38 x :=
  missing_iff check_87fabaf35add_38 x
example : tests check_87fabaf35add_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第十五条（节选）　市、县级市、区人民政府应当优化体育赛事活动服务，保障赛事安全、有序举办；
并列两项任务
-/
def check_5ca36d02107e_15 : Rule := ⟨"市、县级市、区人民政府", "优化体育赛事活动服务", "保障赛事安全、有序举办", []⟩
theorem rule_5ca36d02107e_15 (x : Record) :
    review check_5ca36d02107e_15 x = .missing ↔ gap check_5ca36d02107e_15 x :=
  missing_iff check_5ca36d02107e_15 x
example : tests check_5ca36d02107e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第二十条（节选）　市、县级市、区人民政府应当组织相关部门建设应急备用水源，做好备用水源地的规划、建设和启用工作，保障饮用水安全。
并列三项任务
-/
def check_6c0c2b241c1d_20 : Rule := ⟨"市、县级市、区人民政府", "组织相关部门建设应急备用水源", "做好备用水源地的规划、建设和启用工作", ["保障饮用水安全"]⟩
theorem rule_6c0c2b241c1d_20 (x : Record) :
    review check_6c0c2b241c1d_20 x = .missing ↔ gap check_6c0c2b241c1d_20 x :=
  missing_iff check_6c0c2b241c1d_20 x
example : tests check_6c0c2b241c1d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第七条（节选）　市、县级市、区人民政府应当制定产业发展指导目录，鼓励创办科技型、资源综合利用型、节能环保型等类型中小企业，支持中小企业发展高新技术产业、物联网等战略性新兴产业和现代服务业。
并列三项任务
-/
def check_f3e718aa6b43_7 : Rule := ⟨"市、县级市、区人民政府", "制定产业发展指导目录", "鼓励创办科技型、资源综合利用型、节能环保型等类型中小企业", ["支持中小企业发展高新技术产业、物联网等战略性新兴产业和现代服务业"]⟩
theorem rule_f3e718aa6b43_7 (x : Record) :
    review check_f3e718aa6b43_7 x = .missing ↔ gap check_f3e718aa6b43_7 x :=
  missing_iff check_f3e718aa6b43_7 x
example : tests check_f3e718aa6b43_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第八条（节选）　市、县级市、区人民政府应当加强中小企业创新创业基地的规划和建设，组织工业和信息化、人力资源社会保障、科技、商务等部门建立和完善中小企业创新创业基地评价和奖励机制。
并列两项任务
-/
def check_f3e718aa6b43_8 : Rule := ⟨"市、县级市、区人民政府", "加强中小企业创新创业基地的规划和建设", "组织工业和信息化、人力资源社会保障、科技、商务等部门建立和完善中小企业创新创业基地评价和奖励机制", []⟩
theorem rule_f3e718aa6b43_8 (x : Record) :
    review check_f3e718aa6b43_8 x = .missing ↔ gap check_f3e718aa6b43_8 x :=
  missing_iff check_f3e718aa6b43_8 x
example : tests check_f3e718aa6b43_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第九条（节选）　市、县级市、区人民政府应当安排创业引导扶持资金，扶持创办中小企业。
并列两项任务
-/
def check_f3e718aa6b43_9 : Rule := ⟨"市、县级市、区人民政府", "安排创业引导扶持资金", "扶持创办中小企业", []⟩
theorem rule_f3e718aa6b43_9 (x : Record) :
    review check_f3e718aa6b43_9 x = .missing ↔ gap check_f3e718aa6b43_9 x :=
  missing_iff check_f3e718aa6b43_9 x
example : tests check_f3e718aa6b43_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十七条（节选）　市、县级市、区人民政府应当制定政策，鼓励和支持中小企业按照市场需求，推进技术、产品、管理模式和商业模式等创新和改造升级。
并列三项任务
-/
def check_f3e718aa6b43_17 : Rule := ⟨"市、县级市、区人民政府", "制定政策", "鼓励和支持中小企业按照市场需求", ["推进技术、产品、管理模式和商业模式等创新和改造升级"]⟩
theorem rule_f3e718aa6b43_17 (x : Record) :
    review check_f3e718aa6b43_17 x = .missing ↔ gap check_f3e718aa6b43_17 x :=
  missing_iff check_f3e718aa6b43_17 x
example : tests check_f3e718aa6b43_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十五条（节选）　市、县级市、区人民政府应当制定公共交通突发事件应急预案，建立应急处置联动机制，协调、解决公共交通安全方面的重大问题。
并列三项任务
-/
def check_2d1b19d5a5cd_35 : Rule := ⟨"市、县级市、区人民政府", "制定公共交通突发事件应急预案", "建立应急处置联动机制", ["协调、解决公共交通安全方面的重大问题"]⟩
theorem rule_2d1b19d5a5cd_35 (x : Record) :
    review check_2d1b19d5a5cd_35 x = .missing ↔ gap check_2d1b19d5a5cd_35 x :=
  missing_iff check_2d1b19d5a5cd_35 x
example : tests check_2d1b19d5a5cd_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第五十条（节选）　市、县级市人民政府及相关单位应当推进信息技术在公共交通运营管理和服务监管方面的应用，建设公众出行信息服务系统、车辆运营调度管理系统、安全监控系统和应急处置系统，鼓励设置电子站牌、信息显示屏，提高公共交通智能化水平。
并列四项任务
-/
def check_2d1b19d5a5cd_50 : Rule := ⟨"市、县级市人民政府及相关单位", "推进信息技术在公共交通运营管理和服务监管方面的应用", "建设公众出行信息服务系统、车辆运营调度管理系统、安全监控系统和应急处置系统", ["鼓励设置电子站牌、信息显示屏", "提高公共交通智能化水平"]⟩
theorem rule_2d1b19d5a5cd_50 (x : Record) :
    review check_2d1b19d5a5cd_50 x = .missing ↔ gap check_2d1b19d5a5cd_50 x :=
  missing_iff check_2d1b19d5a5cd_50 x
example : tests check_2d1b19d5a5cd_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第十二条（节选）　市、县级市、区人民政府应当组织有关部门加强国道、省道以及农村公路相关法律、法规宣传教育，提高全社会交通安全意识和爱路护路意识。
并列两项任务
-/
def check_583625fa1c80_12 : Rule := ⟨"市、县级市、区人民政府", "组织有关部门加强国道、省道以及农村公路相关法律、法规宣传教育", "提高全社会交通安全意识和爱路护路意识", []⟩
theorem rule_583625fa1c80_12 (x : Record) :
    review check_583625fa1c80_12 x = .missing ↔ gap check_583625fa1c80_12 x :=
  missing_iff check_583625fa1c80_12 x
example : tests check_583625fa1c80_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十三条（节选）　县级市、区人民政府应当组织有关部门按照国家和省、市有关规定，统筹城乡绿化、特色田园乡村、旅游乡村建设，实施农村公路路域环境综合治理，促进农村公路与生态环境自然和谐。
并列四项任务
-/
def check_583625fa1c80_33 : Rule := ⟨"县级市、区人民政府", "组织有关部门按照国家和省、市有关规定", "统筹城乡绿化、特色田园乡村、旅游乡村建设", ["实施农村公路路域环境综合治理", "促进农村公路与生态环境自然和谐"]⟩
theorem rule_583625fa1c80_33 (x : Record) :
    review check_583625fa1c80_33 x = .missing ↔ gap check_583625fa1c80_33 x :=
  missing_iff check_583625fa1c80_33 x
example : tests check_583625fa1c80_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十九条（节选）　县级市、区人民政府应当组织交通运输、公安等部门和镇人民政府、街道办事处、开发区（园区）管理机构开展平交道口安全治理，设置平交道口的标志、标线、隔离设施和照明设施，加强维护和管理。
并列三项任务
-/
def check_583625fa1c80_39 : Rule := ⟨"县级市、区人民政府", "组织交通运输、公安等部门和镇人民政府、街道办事处、开发区（园区）管理机构开展平交道口安全治理", "设置平交道口的标志、标线、隔离设施和照明设施", ["加强维护和管理"]⟩
theorem rule_583625fa1c80_39 (x : Record) :
    review check_583625fa1c80_39 x = .missing ↔ gap check_583625fa1c80_39 x :=
  missing_iff check_583625fa1c80_39 x
example : tests check_583625fa1c80_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十条（节选）　县级市、区人民政府应当组织交通运输、公安等部门和镇人民政府、街道办事处，加强交通安全、公路通行、公路线路等监管，保障农村公路安全畅通。
并列三项任务
-/
def check_583625fa1c80_50 : Rule := ⟨"县级市、区人民政府", "组织交通运输、公安等部门和镇人民政府、街道办事处", "加强交通安全、公路通行、公路线路等监管", ["保障农村公路安全畅通"]⟩
theorem rule_583625fa1c80_50 (x : Record) :
    review check_583625fa1c80_50 x = .missing ↔ gap check_583625fa1c80_50 x :=
  missing_iff check_583625fa1c80_50 x
example : tests check_583625fa1c80_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第五条（节选）　公安、农林、城管等有关行政部门应当设立并公布举报电话，及时处理举报。
并列两项任务
-/
def check_5109e43796b2_5 : Rule := ⟨"公安、农林、城管等有关行政部门", "设立并公布举报电话", "及时处理举报", []⟩
theorem rule_5109e43796b2_5 (x : Record) :
    review check_5109e43796b2_5 x = .missing ↔ gap check_5109e43796b2_5 x :=
  missing_iff check_5109e43796b2_5 x
example : tests check_5109e43796b2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第七条（节选）　市、县级市、区人民政府以及有关部门应当加强发展规划人才队伍建设，发挥高等学校、科研机构、智库等在规划编制、实施、评估过程中的辅助支持作用。
并列两项任务
-/
def check_f20523b276f8_7 : Rule := ⟨"市、县级市、区人民政府以及有关部门", "加强发展规划人才队伍建设", "发挥高等学校、科研机构、智库等在规划编制、实施、评估过程中的辅助支持作用", []⟩
theorem rule_f20523b276f8_7 (x : Record) :
    review check_f20523b276f8_7 x = .missing ↔ gap check_f20523b276f8_7 x :=
  missing_iff check_f20523b276f8_7 x
example : tests check_f20523b276f8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第二十条（节选）　县级市、区人民政府应当持续推进农村生活垃圾源头分类、减量和资源化利用，建立户分类投放、村分拣收集、镇回收清运的农村生活垃圾收运处理体系。
并列两项任务
-/
def check_11cef00b7965_20 : Rule := ⟨"县级市、区人民政府", "持续推进农村生活垃圾源头分类、减量和资源化利用", "建立户分类投放、村分拣收集、镇回收清运的农村生活垃圾收运处理体系", []⟩
theorem rule_11cef00b7965_20 (x : Record) :
    review check_11cef00b7965_20 x = .missing ↔ gap check_11cef00b7965_20 x :=
  missing_iff check_11cef00b7965_20 x
example : tests check_11cef00b7965_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第三十三条（节选）　市、县级市、区人民政府应当创新乡村教师管理使用机制，保障和改善乡村教师待遇，提高乡村教师整体素质。
并列三项任务
-/
def check_11cef00b7965_33 : Rule := ⟨"市、县级市、区人民政府", "创新乡村教师管理使用机制", "保障和改善乡村教师待遇", ["提高乡村教师整体素质"]⟩
theorem rule_11cef00b7965_33 (x : Record) :
    review check_11cef00b7965_33 x = .missing ↔ gap check_11cef00b7965_33 x :=
  missing_iff check_11cef00b7965_33 x
example : tests check_11cef00b7965_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第四十四条（节选）　市、县级市、区人民政府应当支持建设网格化管理、精细化服务、信息化支撑、智能化共享的村级综合服务设施，提升乡村数字治理能力。
并列两项任务
-/
def check_11cef00b7965_44 : Rule := ⟨"市、县级市、区人民政府", "支持建设网格化管理、精细化服务、信息化支撑、智能化共享的村级综合服务设施", "提升乡村数字治理能力", []⟩
theorem rule_11cef00b7965_44 (x : Record) :
    review check_11cef00b7965_44 x = .missing ↔ gap check_11cef00b7965_44 x :=
  missing_iff check_11cef00b7965_44 x
example : tests check_11cef00b7965_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第五十八条（节选）　市、县级市、区人民政府应当采取技术指导、财政补贴等扶持措施，推动地方特色农作物品种培优、品质提升和品牌打造，提高优势农产品竞争力。
并列三项任务
-/
def check_11cef00b7965_58 : Rule := ⟨"市、县级市、区人民政府", "采取技术指导、财政补贴等扶持措施", "推动地方特色农作物品种培优、品质提升和品牌打造", ["提高优势农产品竞争力"]⟩
theorem rule_11cef00b7965_58 (x : Record) :
    review check_11cef00b7965_58 x = .missing ↔ gap check_11cef00b7965_58 x :=
  missing_iff check_11cef00b7965_58 x
example : tests check_11cef00b7965_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第六十条（节选）　各级人民政府应当加快建设城乡融合共同富裕先行区，发展壮大农村集体经济；
并列两项任务
-/
def check_11cef00b7965_60 : Rule := ⟨"各级人民政府", "加快建设城乡融合共同富裕先行区", "发展壮大农村集体经济", []⟩
theorem rule_11cef00b7965_60 (x : Record) :
    review check_11cef00b7965_60 x = .missing ↔ gap check_11cef00b7965_60 x :=
  missing_iff check_11cef00b7965_60 x
example : tests check_11cef00b7965_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三十一条（节选）　市、县级市、区人民政府及其有关部门应当建立城市照明应急管理制度，依法制定并适时修订城市照明应急预案。
并列两项任务
-/
def check_40e31bcb6950_31 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "建立城市照明应急管理制度", "依法制定并适时修订城市照明应急预案", []⟩
theorem rule_40e31bcb6950_31 (x : Record) :
    review check_40e31bcb6950_31 x = .missing ↔ gap check_40e31bcb6950_31 x :=
  missing_iff check_40e31bcb6950_31 x
example : tests check_40e31bcb6950_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第十九条（节选）　市、县级市、区人民政府应当建立园林绿化废弃物收集、运输、处置和利用体系，鼓励社会资本参与建设运行，促进园林绿化废弃物资源化、无害化利用。
并列三项任务
-/
def check_de93a6ce8d7a_19 : Rule := ⟨"市、县级市、区人民政府", "建立园林绿化废弃物收集、运输、处置和利用体系", "鼓励社会资本参与建设运行", ["促进园林绿化废弃物资源化、无害化利用"]⟩
theorem rule_de93a6ce8d7a_19 (x : Record) :
    review check_de93a6ce8d7a_19 x = .missing ↔ gap check_de93a6ce8d7a_19 x :=
  missing_iff check_de93a6ce8d7a_19 x
example : tests check_de93a6ce8d7a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十条（节选）　市人民政府、两河沿岸区人民政府、园区管理机构应当推动滨水公共空间内漫步道、跑步道、骑行道连续贯通，建设安全舒适、景观协调、畅通便捷的公共慢行系统。
并列两项任务
-/
def check_411d801f030f_20 : Rule := ⟨"市人民政府、两河沿岸区人民政府、园区管理机构", "推动滨水公共空间内漫步道、跑步道、骑行道连续贯通", "建设安全舒适、景观协调、畅通便捷的公共慢行系统", []⟩
theorem rule_411d801f030f_20 (x : Record) :
    review check_411d801f030f_20 x = .missing ↔ gap check_411d801f030f_20 x :=
  missing_iff check_411d801f030f_20 x
example : tests check_411d801f030f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第五条（节选）　市、宜兴市自然资源规划部门应当加强监督和管理，做好宜兴紫砂矿产资源的保护利用工作。
并列两项任务
-/
def check_922c826c40d6_5 : Rule := ⟨"市、宜兴市自然资源规划部门", "加强监督和管理", "做好宜兴紫砂矿产资源的保护利用工作", []⟩
theorem rule_922c826c40d6_5 (x : Record) :
    review check_922c826c40d6_5 x = .missing ↔ gap check_922c826c40d6_5 x :=
  missing_iff check_922c826c40d6_5 x
example : tests check_922c826c40d6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第六条（节选）　市、宜兴市人民政府及其有关部门应当加强宜兴紫砂宣传，组织开展学术交流、境内外巡展、技艺大赛等活动；
并列两项任务
-/
def check_922c826c40d6_6 : Rule := ⟨"市、宜兴市人民政府及其有关部门", "加强宜兴紫砂宣传", "组织开展学术交流、境内外巡展、技艺大赛等活动", []⟩
theorem rule_922c826c40d6_6 (x : Record) :
    review check_922c826c40d6_6 x = .missing ↔ gap check_922c826c40d6_6 x :=
  missing_iff check_922c826c40d6_6 x
example : tests check_922c826c40d6_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十二条（节选）　市、宜兴市人民政府应当加强宜兴紫砂陶制作技艺非物质文化遗产的保护传承，支持宜兴紫砂陶制作技艺非物质文化遗产申报人类非物质文化遗产代表作。
并列两项任务
-/
def check_922c826c40d6_12 : Rule := ⟨"市、宜兴市人民政府", "加强宜兴紫砂陶制作技艺非物质文化遗产的保护传承", "支持宜兴紫砂陶制作技艺非物质文化遗产申报人类非物质文化遗产代表作", []⟩
theorem rule_922c826c40d6_12 (x : Record) :
    review check_922c826c40d6_12 x = .missing ↔ gap check_922c826c40d6_12 x :=
  missing_iff check_922c826c40d6_12 x
example : tests check_922c826c40d6_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十九条（节选）　市、宜兴市市场监管、工业和信息化等部门应当推动制定和完善紫砂原料、制品质量等相关标准，促进宜兴紫砂标准体系建设。
并列两项任务
-/
def check_922c826c40d6_19 : Rule := ⟨"市、宜兴市市场监管、工业和信息化等部门", "推动制定和完善紫砂原料、制品质量等相关标准", "促进宜兴紫砂标准体系建设", []⟩
theorem rule_922c826c40d6_19 (x : Record) :
    review check_922c826c40d6_19 x = .missing ↔ gap check_922c826c40d6_19 x :=
  missing_iff check_922c826c40d6_19 x
example : tests check_922c826c40d6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二十条（节选）　市场监管、知识产权、版权、文化旅游等部门应当加强对宜兴紫砂知识产权的保护，健全宜兴紫砂知识产权违法案件协调联动和线上线下快速协查机制。
并列两项任务
-/
def check_922c826c40d6_20 : Rule := ⟨"市场监管、知识产权、版权、文化旅游等部门", "加强对宜兴紫砂知识产权的保护", "健全宜兴紫砂知识产权违法案件协调联动和线上线下快速协查机制", []⟩
theorem rule_922c826c40d6_20 (x : Record) :
    review check_922c826c40d6_20 x = .missing ↔ gap check_922c826c40d6_20 x :=
  missing_iff check_922c826c40d6_20 x
example : tests check_922c826c40d6_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二十一条（节选）　市、宜兴市人民政府应当加强宜兴紫砂品牌的保护和建设，支持打造区域品牌、企业品牌、大师品牌，提升宜兴紫砂地理标志的市场认知度。
并列三项任务
-/
def check_922c826c40d6_21 : Rule := ⟨"市、宜兴市人民政府", "加强宜兴紫砂品牌的保护和建设", "支持打造区域品牌、企业品牌、大师品牌", ["提升宜兴紫砂地理标志的市场认知度"]⟩
theorem rule_922c826c40d6_21 (x : Record) :
    review check_922c826c40d6_21 x = .missing ↔ gap check_922c826c40d6_21 x :=
  missing_iff check_922c826c40d6_21 x
example : tests check_922c826c40d6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二十二条（节选）　市场监管、文化旅游、商务等部门应当加强对宜兴紫砂市场的监督管理，规范市场秩序，保护消费者的合法权益。
并列三项任务
-/
def check_922c826c40d6_22 : Rule := ⟨"市场监管、文化旅游、商务等部门", "加强对宜兴紫砂市场的监督管理", "规范市场秩序", ["保护消费者的合法权益"]⟩
theorem rule_922c826c40d6_22 (x : Record) :
    review check_922c826c40d6_22 x = .missing ↔ gap check_922c826c40d6_22 x :=
  missing_iff check_922c826c40d6_22 x
example : tests check_922c826c40d6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二十六条（节选）　人民法院、人民检察院和公安、司法行政、自然资源规划等部门应当加强协同配合，建立行刑双向衔接机制、行政执法与检察公益诉讼衔接工作机制，依法查处各类非法开采宜兴紫砂矿产资源违法犯罪、损害国家利益和社会公共利益的行为。
并列三项任务
-/
def check_922c826c40d6_26 : Rule := ⟨"人民法院、人民检察院和公安、司法行政、自然资源规划等部门", "加强协同配合", "建立行刑双向衔接机制、行政执法与检察公益诉讼衔接工作机制", ["依法查处各类非法开采宜兴紫砂矿产资源违法犯罪、损害国家利益和社会公共利益的行为"]⟩
theorem rule_922c826c40d6_26 (x : Record) :
    review check_922c826c40d6_26 x = .missing ↔ gap check_922c826c40d6_26 x :=
  missing_iff check_922c826c40d6_26 x
example : tests check_922c826c40d6_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十二条（节选）　市人民政府应当建立全市统一的智慧养老管理服务平台，整合养老服务、医疗、社会保险、社会救助等相关信息，推动跨部门信息共享和工作协同；
并列三项任务
-/
def check_61d4f2868fa2_22 : Rule := ⟨"市人民政府", "建立全市统一的智慧养老管理服务平台", "整合养老服务、医疗、社会保险、社会救助等相关信息", ["推动跨部门信息共享和工作协同"]⟩
theorem rule_61d4f2868fa2_22 (x : Record) :
    review check_61d4f2868fa2_22 x = .missing ↔ gap check_61d4f2868fa2_22 x :=
  missing_iff check_61d4f2868fa2_22 x
example : tests check_61d4f2868fa2_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十六条（节选）　市、县级市、区人民政府及其有关部门应当推进健康监测可穿戴设备、辅助行动设备、紧急呼叫设备等应用，支持特殊困难老年人家庭安装智能监测等设备，推广符合老年人需求特点的智能信息技术，组织开展老年人运用智能技术教育培训。
并列四项任务
-/
def check_61d4f2868fa2_26 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推进健康监测可穿戴设备、辅助行动设备、紧急呼叫设备等应用", "支持特殊困难老年人家庭安装智能监测等设备", ["推广符合老年人需求特点的智能信息技术", "组织开展老年人运用智能技术教育培训"]⟩
theorem rule_61d4f2868fa2_26 (x : Record) :
    review check_61d4f2868fa2_26 x = .missing ↔ gap check_61d4f2868fa2_26 x :=
  missing_iff check_61d4f2868fa2_26 x
example : tests check_61d4f2868fa2_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十六条（节选）　市、县级市、区人民政府及其有关部门应当推进老年人认知障碍的早期预防和干预工作，明确认知障碍老年人筛选评估、服务评估、服务提供以及设施配套建设等要求。
并列两项任务
-/
def check_61d4f2868fa2_36 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推进老年人认知障碍的早期预防和干预工作", "明确认知障碍老年人筛选评估、服务评估、服务提供以及设施配套建设等要求", []⟩
theorem rule_61d4f2868fa2_36 (x : Record) :
    review check_61d4f2868fa2_36 x = .missing ↔ gap check_61d4f2868fa2_36 x :=
  missing_iff check_61d4f2868fa2_36 x
example : tests check_61d4f2868fa2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十六条（节选）　市、县级市、区人民政府应当建立健全居家养老服务从业人员激励保障机制，促进其劳动报酬合理增长，维护其合法权益。
并列三项任务
-/
def check_61d4f2868fa2_46 : Rule := ⟨"市、县级市、区人民政府", "建立健全居家养老服务从业人员激励保障机制", "促进其劳动报酬合理增长", ["维护其合法权益"]⟩
theorem rule_61d4f2868fa2_46 (x : Record) :
    review check_61d4f2868fa2_46 x = .missing ↔ gap check_61d4f2868fa2_46 x :=
  missing_iff check_61d4f2868fa2_46 x
example : tests check_61d4f2868fa2_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十八条（节选）　市、县级市、区人民政府应当完善养老服务综合监督管理制度，加强事中事后监督管理；
并列两项任务
-/
def check_61d4f2868fa2_48 : Rule := ⟨"市、县级市、区人民政府", "完善养老服务综合监督管理制度", "加强事中事后监督管理", []⟩
theorem rule_61d4f2868fa2_48 (x : Record) :
    review check_61d4f2868fa2_48 x = .missing ↔ gap check_61d4f2868fa2_48 x :=
  missing_iff check_61d4f2868fa2_48 x
example : tests check_61d4f2868fa2_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十九条（节选）　市、县级市、区人民政府应当建立健全养老服务领域分级应急管理机制，强化居家养老的安全和应急保障。
并列两项任务
-/
def check_61d4f2868fa2_49 : Rule := ⟨"市、县级市、区人民政府", "建立健全养老服务领域分级应急管理机制", "强化居家养老的安全和应急保障", []⟩
theorem rule_61d4f2868fa2_49 (x : Record) :
    review check_61d4f2868fa2_49 x = .missing ↔ gap check_61d4f2868fa2_49 x :=
  missing_iff check_61d4f2868fa2_49 x
example : tests check_61d4f2868fa2_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第五十条（节选）　市场监管部门应当加强养老服务广告、食品药品、特种设备、价格等领域的监督管理，依法查处违法行为。
并列两项任务
-/
def check_61d4f2868fa2_50 : Rule := ⟨"市场监管部门", "加强养老服务广告、食品药品、特种设备、价格等领域的监督管理", "依法查处违法行为", []⟩
theorem rule_61d4f2868fa2_50 (x : Record) :
    review check_61d4f2868fa2_50 x = .missing ↔ gap check_61d4f2868fa2_50 x :=
  missing_iff check_61d4f2868fa2_50 x
example : tests check_61d4f2868fa2_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对建筑垃圾管理工作的领导，建立和完善建筑垃圾分类处理制度，加强监督管理，保障资金投入。
并列四项任务
-/
def check_48608b8dc31b_4 : Rule := ⟨"市、县级市、区人民政府", "加强对建筑垃圾管理工作的领导", "建立和完善建筑垃圾分类处理制度", ["加强监督管理", "保障资金投入"]⟩
theorem rule_48608b8dc31b_4 (x : Record) :
    review check_48608b8dc31b_4 x = .missing ↔ gap check_48608b8dc31b_4 x :=
  missing_iff check_48608b8dc31b_4 x
example : tests check_48608b8dc31b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第三条（节选）　市、县级市、区人民政府应当加强对建设工程安全生产工作的领导，建立健全建设工程安全生产工作协调和考核机制，落实属地和部门监管责任，并健全建设工程生产安全事故的责任追究制度。
并列四项任务
-/
def check_ba9e1a2068c9_3 : Rule := ⟨"市、县级市、区人民政府", "加强对建设工程安全生产工作的领导", "建立健全建设工程安全生产工作协调和考核机制", ["落实属地和部门监管责任", "并健全建设工程生产安全事故的责任追究制度"]⟩
theorem rule_ba9e1a2068c9_3 (x : Record) :
    review check_ba9e1a2068c9_3 x = .missing ↔ gap check_ba9e1a2068c9_3 x :=
  missing_iff check_ba9e1a2068c9_3 x
example : tests check_ba9e1a2068c9_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二十三条（节选）　施工单位应当设立独立的安全生产管理机构，配备与经营规模相适应的专职安全生产管理人员，并实行建设项目专职安全生产管理人员委派制度。
并列三项任务
-/
def check_ba9e1a2068c9_23 : Rule := ⟨"施工单位", "设立独立的安全生产管理机构", "配备与经营规模相适应的专职安全生产管理人员", ["并实行建设项目专职安全生产管理人员委派制度"]⟩
theorem rule_ba9e1a2068c9_23 (x : Record) :
    review check_ba9e1a2068c9_23 x = .missing ↔ gap check_ba9e1a2068c9_23 x :=
  missing_iff check_ba9e1a2068c9_23 x
example : tests check_ba9e1a2068c9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第四十二条（节选）　市、县级市、区人民政府应当组织有关部门建立建设工程生产安全事故约谈告诫制度和较大以上事故应急预案，建立健全应急救援组织和救援网络。
并列两项任务
-/
def check_ba9e1a2068c9_42 : Rule := ⟨"市、县级市、区人民政府", "组织有关部门建立建设工程生产安全事故约谈告诫制度和较大以上事故应急预案", "建立健全应急救援组织和救援网络", []⟩
theorem rule_ba9e1a2068c9_42 (x : Record) :
    review check_ba9e1a2068c9_42 x = .missing ↔ gap check_ba9e1a2068c9_42 x :=
  missing_iff check_ba9e1a2068c9_42 x
example : tests check_ba9e1a2068c9_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十三条（节选）　市、县级市、区人民代表大会常务委员会应当听取和审议本级人民政府关于开发区审计查出问题整改情况的报告，推动建立开发区审计查出问题整改工作长效机制，并加强对审计查出问题整改情况的监督。
并列三项任务
-/
def check_c940665d0840_13 : Rule := ⟨"市、县级市、区人民代表大会常务委员会", "听取和审议本级人民政府关于开发区审计查出问题整改情况的报告", "推动建立开发区审计查出问题整改工作长效机制", ["并加强对审计查出问题整改情况的监督"]⟩
theorem rule_c940665d0840_13 (x : Record) :
    review check_c940665d0840_13 x = .missing ↔ gap check_c940665d0840_13 x :=
  missing_iff check_c940665d0840_13 x
example : tests check_c940665d0840_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第二十二条（节选）　市、县级市、区人民代表大会常务委员会应当加大开发区人大工作保障力度，加强工作力量配备，定期组织开发区内的代表开展学习培训，健全完善开发区人大工作机制和制度体系，推进开发区人大工作高质量发展。
并列五项任务
-/
def check_c940665d0840_22 : Rule := ⟨"市、县级市、区人民代表大会常务委员会", "加大开发区人大工作保障力度", "加强工作力量配备", ["定期组织开发区内的代表开展学习培训", "健全完善开发区人大工作机制和制度体系", "推进开发区人大工作高质量发展"]⟩
theorem rule_c940665d0840_22 (x : Record) :
    review check_c940665d0840_22 x = .missing ↔ gap check_c940665d0840_22 x :=
  missing_iff check_c940665d0840_22 x
example : tests check_c940665d0840_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十五条（节选）　镇人民政府、街道办事处、开发区（园区）管理机构应当配合上级人民政府和有关部门组织实施危险房屋治理和应急处置等工作，建立房屋安全巡查制度，指导村（居）民委员会、物业服务人协助开展日常安全巡查。
并列三项任务
-/
def check_f073d67d341c_35 : Rule := ⟨"镇人民政府、街道办事处、开发区（园区）管理机构", "配合上级人民政府和有关部门组织实施危险房屋治理和应急处置等工作", "建立房屋安全巡查制度", ["指导村（居）民委员会、物业服务人协助开展日常安全巡查"]⟩
theorem rule_f073d67d341c_35 (x : Record) :
    review check_f073d67d341c_35 x = .missing ↔ gap check_f073d67d341c_35 x :=
  missing_iff check_f073d67d341c_35 x
example : tests check_f073d67d341c_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第四十二条（节选）　公共排水设施运行维护单位应当制定本单位的应急预案，配备必要的抢险装备、器材，并定期组织演练。
并列三项任务
-/
def check_949201351e5f_42 : Rule := ⟨"公共排水设施运行维护单位", "制定本单位的应急预案", "配备必要的抢险装备、器材", ["并定期组织演练"]⟩
theorem rule_949201351e5f_42 (x : Record) :
    review check_949201351e5f_42 x = .missing ↔ gap check_949201351e5f_42 x :=
  missing_iff check_949201351e5f_42 x
example : tests check_949201351e5f_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第九条（节选）　市、县级市、区人民政府及其有关部门应当推动数字技术创新，促进关键核心技术自主可控；
并列两项任务
-/
def check_0274cc242b2c_9 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推动数字技术创新", "促进关键核心技术自主可控", []⟩
theorem rule_0274cc242b2c_9 (x : Record) :
    review check_0274cc242b2c_9 x = .missing ↔ gap check_0274cc242b2c_9 x :=
  missing_iff check_0274cc242b2c_9 x
example : tests check_0274cc242b2c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十条（节选）　市、县级市、区人民政府及其有关部门应当建立健全数字关键核心技术攻关新型机制，促进数字技术基础研发能力提升，加快高端芯片、工业软件、核心算法等关键核心技术攻关；
并列三项任务
-/
def check_0274cc242b2c_10 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "建立健全数字关键核心技术攻关新型机制", "促进数字技术基础研发能力提升", ["加快高端芯片、工业软件、核心算法等关键核心技术攻关"]⟩
theorem rule_0274cc242b2c_10 (x : Record) :
    review check_0274cc242b2c_10 x = .missing ↔ gap check_0274cc242b2c_10 x :=
  missing_iff check_0274cc242b2c_10 x
example : tests check_0274cc242b2c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十二条（节选）　市、县级市、区人民政府及其有关部门应当强化企业创新主体地位，发挥企业在数字技术创新中的重要作用，支持各类市场主体平等获取数字技术创新资源。
并列三项任务
-/
def check_0274cc242b2c_12 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "强化企业创新主体地位", "发挥企业在数字技术创新中的重要作用", ["支持各类市场主体平等获取数字技术创新资源"]⟩
theorem rule_0274cc242b2c_12 (x : Record) :
    review check_0274cc242b2c_12 x = .missing ↔ gap check_0274cc242b2c_12 x :=
  missing_iff check_0274cc242b2c_12 x
example : tests check_0274cc242b2c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十六条（节选）　市、县级市、区人民政府及其有关部门应当促进数字技术在种植业、种业、畜牧业、渔业、农产品加工业等农业生产经营管理中的应用，提升农业生产、加工、销售、物流各环节数字化水平，推动发展智慧农业，促进乡村振兴。
并列四项任务
-/
def check_0274cc242b2c_26 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "促进数字技术在种植业、种业、畜牧业、渔业、农产品加工业等农业生产经营管理中的应用", "提升农业生产、加工、销售、物流各环节数字化水平", ["推动发展智慧农业", "促进乡村振兴"]⟩
theorem rule_0274cc242b2c_26 (x : Record) :
    review check_0274cc242b2c_26 x = .missing ↔ gap check_0274cc242b2c_26 x :=
  missing_iff check_0274cc242b2c_26 x
example : tests check_0274cc242b2c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十九条（节选）　市、县级市、区人民政府应当推动数字技术全面融入社会交往和日常生活，促进公共服务和生活方式创新，构建共享和谐的数字生活。
并列三项任务
-/
def check_0274cc242b2c_29 : Rule := ⟨"市、县级市、区人民政府", "推动数字技术全面融入社会交往和日常生活", "促进公共服务和生活方式创新", ["构建共享和谐的数字生活"]⟩
theorem rule_0274cc242b2c_29 (x : Record) :
    review check_0274cc242b2c_29 x = .missing ↔ gap check_0274cc242b2c_29 x :=
  missing_iff check_0274cc242b2c_29 x
example : tests check_0274cc242b2c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三十四条（节选）　市、县级市、区人民政府及其有关部门应当推动数字技术广泛应用于社会管理、公共服务等领域，促进技术融合、业务融合、数据融合，提升跨层级、跨地域、跨系统、跨部门、跨业务的协同管理和服务水平，推进政府治理流程优化、模式创新，构建数字化、智能化的政府运行新形态。
并列五项任务
-/
def check_0274cc242b2c_34 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推动数字技术广泛应用于社会管理、公共服务等领域", "促进技术融合、业务融合、数据融合", ["提升跨层级、跨地域、跨系统、跨部门、跨业务的协同管理和服务水平", "推进政府治理流程优化、模式创新", "构建数字化、智能化的政府运行新形态"]⟩
theorem rule_0274cc242b2c_34 (x : Record) :
    review check_0274cc242b2c_34 x = .missing ↔ gap check_0274cc242b2c_34 x :=
  missing_iff check_0274cc242b2c_34 x
example : tests check_0274cc242b2c_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十一条（节选）　市、县级市、区人民政府及其有关部门应当推进数据权益保护、数据流通利用和数据安全管理，发挥数据的基础资源作用和创新引擎作用。
并列两项任务
-/
def check_0274cc242b2c_41 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推进数据权益保护、数据流通利用和数据安全管理", "发挥数据的基础资源作用和创新引擎作用", []⟩
theorem rule_0274cc242b2c_41 (x : Record) :
    review check_0274cc242b2c_41 x = .missing ↔ gap check_0274cc242b2c_41 x :=
  missing_iff check_0274cc242b2c_41 x
example : tests check_0274cc242b2c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十五条（节选）　市、县级市、区人民政府及其有关部门应当建立首席数据官制度，推动数字化转型工作。
并列两项任务
-/
def check_0274cc242b2c_45 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "建立首席数据官制度", "推动数字化转型工作", []⟩
theorem rule_0274cc242b2c_45 (x : Record) :
    review check_0274cc242b2c_45 x = .missing ↔ gap check_0274cc242b2c_45 x :=
  missing_iff check_0274cc242b2c_45 x
example : tests check_0274cc242b2c_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十六条（节选）　市、县级市、区人民政府应当建立由企业、高等学校、科研机构等方面专家组成的数字化转型智库，研究论证数字化转型工作中涉及的战略、技术、伦理、安全、法律等问题，评估风险，提供专业建议。
并列四项任务
-/
def check_0274cc242b2c_46 : Rule := ⟨"市、县级市、区人民政府", "建立由企业、高等学校、科研机构等方面专家组成的数字化转型智库", "研究论证数字化转型工作中涉及的战略、技术、伦理、安全、法律等问题", ["评估风险", "提供专业建议"]⟩
theorem rule_0274cc242b2c_46 (x : Record) :
    review check_0274cc242b2c_46 x = .missing ↔ gap check_0274cc242b2c_46 x :=
  missing_iff check_0274cc242b2c_46 x
example : tests check_0274cc242b2c_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十七条（节选）　市、县级市、区人民政府及其有关部门应当统筹使用本级专项资金，优化数字化转型重大项目预算管理机制和建设模式，推动数字化转型。
并列三项任务
-/
def check_0274cc242b2c_47 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "统筹使用本级专项资金", "优化数字化转型重大项目预算管理机制和建设模式", ["推动数字化转型"]⟩
theorem rule_0274cc242b2c_47 (x : Record) :
    review check_0274cc242b2c_47 x = .missing ↔ gap check_0274cc242b2c_47 x :=
  missing_iff check_0274cc242b2c_47 x
example : tests check_0274cc242b2c_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十八条（节选）　市、县级市、区人民政府及其有关部门应当推进信息无障碍建设，改进传统服务，创新智能化服务。
并列三项任务
-/
def check_0274cc242b2c_48 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推进信息无障碍建设", "改进传统服务", ["创新智能化服务"]⟩
theorem rule_0274cc242b2c_48 (x : Record) :
    review check_0274cc242b2c_48 x = .missing ↔ gap check_0274cc242b2c_48 x :=
  missing_iff check_0274cc242b2c_48 x
example : tests check_0274cc242b2c_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十九条（节选）　市、县级市、区人民政府及其有关部门应当推动构建全民数字素养与技能发展培育体系，促进数字教育资源、数字技能培训、数字产品和信息服务等高质量发展，加强数字相关技术知识、法律知识的宣传、教育、培训，提升公众数字生活、学习、工作和创新的素养与技能。
并列四项任务
-/
def check_0274cc242b2c_49 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推动构建全民数字素养与技能发展培育体系", "促进数字教育资源、数字技能培训、数字产品和信息服务等高质量发展", ["加强数字相关技术知识、法律知识的宣传、教育、培训", "提升公众数字生活、学习、工作和创新的素养与技能"]⟩
theorem rule_0274cc242b2c_49 (x : Record) :
    review check_0274cc242b2c_49 x = .missing ↔ gap check_0274cc242b2c_49 x :=
  missing_iff check_0274cc242b2c_49 x
example : tests check_0274cc242b2c_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第五十条（节选）　市、县级市、区人民政府及其有关部门应当推动建立可信可控的数字安全保障体系，加强新技术、新应用的安全管理，提升数据和网络安全态势感知、风险识别、监测预警和应急处置能力。
并列三项任务
-/
def check_0274cc242b2c_50 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "推动建立可信可控的数字安全保障体系", "加强新技术、新应用的安全管理", ["提升数据和网络安全态势感知、风险识别、监测预警和应急处置能力"]⟩
theorem rule_0274cc242b2c_50 (x : Record) :
    review check_0274cc242b2c_50 x = .missing ↔ gap check_0274cc242b2c_50 x :=
  missing_iff check_0274cc242b2c_50 x
example : tests check_0274cc242b2c_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第九条（节选）　市、县级市、区人民政府应当建立健全一体化数据资源体系，推进可信数据空间建设，加强公共数据高质量供给，支持企业数据有序流通，促进个人信息相关数据合理利用。
并列五项任务
-/
def check_e2b87a45285a_9 : Rule := ⟨"市、县级市、区人民政府", "建立健全一体化数据资源体系", "推进可信数据空间建设", ["加强公共数据高质量供给", "支持企业数据有序流通", "促进个人信息相关数据合理利用"]⟩
theorem rule_e2b87a45285a_9 (x : Record) :
    review check_e2b87a45285a_9 x = .missing ↔ gap check_e2b87a45285a_9 x :=
  missing_iff check_e2b87a45285a_9 x
example : tests check_e2b87a45285a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第十七条（节选）　市、县级市、区人民政府应当培育公平、开放、有序、诚信的数据要素市场，建立登记结算、资产评估、交易撮合、争议解决等市场运营保障体系，促进数据要素依法有序流通。
并列三项任务
-/
def check_e2b87a45285a_17 : Rule := ⟨"市、县级市、区人民政府", "培育公平、开放、有序、诚信的数据要素市场", "建立登记结算、资产评估、交易撮合、争议解决等市场运营保障体系", ["促进数据要素依法有序流通"]⟩
theorem rule_e2b87a45285a_17 (x : Record) :
    review check_e2b87a45285a_17 x = .missing ↔ gap check_e2b87a45285a_17 x :=
  missing_iff check_e2b87a45285a_17 x
example : tests check_e2b87a45285a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十一条（节选）　市、县级市、区人民政府及其有关部门应当统筹协调经济、民生和社会治理等领域的应用场景建设，发挥数据赋能和创新引擎作用，推进科技、金融、人才与数据产业发展深度融合。
并列三项任务
-/
def check_e2b87a45285a_31 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "统筹协调经济、民生和社会治理等领域的应用场景建设", "发挥数据赋能和创新引擎作用", ["推进科技、金融、人才与数据产业发展深度融合"]⟩
theorem rule_e2b87a45285a_31 (x : Record) :
    review check_e2b87a45285a_31 x = .missing ↔ gap check_e2b87a45285a_31 x :=
  missing_iff check_e2b87a45285a_31 x
example : tests check_e2b87a45285a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十二条（节选）　市、县级市、区人民政府及其有关部门应当支持引导数据企业发展，开展数据企业认定相关工作，加大人才、金融、财税等政策扶持，依法保护数据相关知识产权，培育具有国际影响力的数据企业。
并列五项任务
-/
def check_e2b87a45285a_32 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "支持引导数据企业发展", "开展数据企业认定相关工作", ["加大人才、金融、财税等政策扶持", "依法保护数据相关知识产权", "培育具有国际影响力的数据企业"]⟩
theorem rule_e2b87a45285a_32 (x : Record) :
    review check_e2b87a45285a_32 x = .missing ↔ gap check_e2b87a45285a_32 x :=
  missing_iff check_e2b87a45285a_32 x
example : tests check_e2b87a45285a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十五条（节选）　市、县级市、区人民政府及其有关部门应当鼓励技术创新和模式创新，支持数据产业领域相关企业和机构发展，落实数据产业领域国家税收优惠政策。
并列三项任务
-/
def check_e2b87a45285a_35 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "鼓励技术创新和模式创新", "支持数据产业领域相关企业和机构发展", ["落实数据产业领域国家税收优惠政策"]⟩
theorem rule_e2b87a45285a_35 (x : Record) :
    review check_e2b87a45285a_35 x = .missing ↔ gap check_e2b87a45285a_35 x :=
  missing_iff check_e2b87a45285a_35 x
example : tests check_e2b87a45285a_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四十四条（节选）　市、县级市、区人民政府及其有关部门应当加强对数据科学知识、前沿技术以及数据伦理的普及工作，提升全民数字素养与数字技能。
并列两项任务
-/
def check_e2b87a45285a_44 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "加强对数据科学知识、前沿技术以及数据伦理的普及工作", "提升全民数字素养与数字技能", []⟩
theorem rule_e2b87a45285a_44 (x : Record) :
    review check_e2b87a45285a_44 x = .missing ↔ gap check_e2b87a45285a_44 x :=
  missing_iff check_e2b87a45285a_44 x
example : tests check_e2b87a45285a_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第三十条（节选）　市、县级市、区人民政府应当采取扶持奖励措施，支持旅游企业发展。
并列两项任务
-/
def check_f83dc4fde213_30 : Rule := ⟨"市、县级市、区人民政府", "采取扶持奖励措施", "支持旅游企业发展", []⟩
theorem rule_f83dc4fde213_30 (x : Record) :
    review check_f83dc4fde213_30 x = .missing ↔ gap check_f83dc4fde213_30 x :=
  missing_iff check_f83dc4fde213_30 x
example : tests check_f83dc4fde213_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第三十二条（节选）　市、县级市、区人民政府应当加强城市旅游形象宣传和旅游品牌推介，开展对外宣传、文化交流、国际友好城市交流等活动，推广太湖明珠、魅力无锡的城市旅游形象。
并列三项任务
-/
def check_f83dc4fde213_32 : Rule := ⟨"市、县级市、区人民政府", "加强城市旅游形象宣传和旅游品牌推介", "开展对外宣传、文化交流、国际友好城市交流等活动", ["推广太湖明珠、魅力无锡的城市旅游形象"]⟩
theorem rule_f83dc4fde213_32 (x : Record) :
    review check_f83dc4fde213_32 x = .missing ↔ gap check_f83dc4fde213_32 x :=
  missing_iff check_f83dc4fde213_32 x
example : tests check_f83dc4fde213_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第三十四条（节选）　市、县级市、区人民政府应当推广和利用现代信息技术，推进智慧旅游建设。
并列两项任务
-/
def check_f83dc4fde213_34 : Rule := ⟨"市、县级市、区人民政府", "推广和利用现代信息技术", "推进智慧旅游建设", []⟩
theorem rule_f83dc4fde213_34 (x : Record) :
    review check_f83dc4fde213_34 x = .missing ↔ gap check_f83dc4fde213_34 x :=
  missing_iff check_f83dc4fde213_34 x
example : tests check_f83dc4fde213_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第十条（节选）　市、县级市、区人民政府设立的非常设机构应当确定专人负责档案的收集和管理，接受同级档案行政管理部门的监督和指导。
并列两项任务
-/
def check_494774c1e335_10 : Rule := ⟨"市、县级市、区人民政府设立的非常设机构", "确定专人负责档案的收集和管理", "接受同级档案行政管理部门的监督和指导", []⟩
theorem rule_494774c1e335_10 (x : Record) :
    review check_494774c1e335_10 x = .missing ↔ gap check_494774c1e335_10 x :=
  missing_iff check_494774c1e335_10 x
example : tests check_494774c1e335_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第八条（节选）　市、县级市、区人民政府和有关部门应当加强残疾人服务专业人才培训，完善残疾人服务专业人才培养、管理和评估机制，提高残疾人服务专业化水平。
并列三项任务
-/
def check_cd04728146cd_8 : Rule := ⟨"市、县级市、区人民政府和有关部门", "加强残疾人服务专业人才培训", "完善残疾人服务专业人才培养、管理和评估机制", ["提高残疾人服务专业化水平"]⟩
theorem rule_cd04728146cd_8 (x : Record) :
    review check_cd04728146cd_8 x = .missing ↔ gap check_cd04728146cd_8 x :=
  missing_iff check_cd04728146cd_8 x
example : tests check_cd04728146cd_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第十四条（节选）　基层群众性自治组织应当协助有关部门开展残疾预防教育活动，提高公民预防残疾意识。
并列两项任务
-/
def check_cd04728146cd_14 : Rule := ⟨"基层群众性自治组织", "协助有关部门开展残疾预防教育活动", "提高公民预防残疾意识", []⟩
theorem rule_cd04728146cd_14 (x : Record) :
    review check_cd04728146cd_14 x = .missing ↔ gap check_cd04728146cd_14 x :=
  missing_iff check_cd04728146cd_14 x
example : tests check_cd04728146cd_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十二条（节选）　县级市、区人民政府应当建立和完善农村生活污水治理体系，统筹建设农村生活污水集中收集、处理设施，并保障其正常运行；
并列三项任务
-/
def check_163d6b0a7b41_32 : Rule := ⟨"县级市、区人民政府", "建立和完善农村生活污水治理体系", "统筹建设农村生活污水集中收集、处理设施", ["并保障其正常运行"]⟩
theorem rule_163d6b0a7b41_32 (x : Record) :
    review check_163d6b0a7b41_32 x = .missing ↔ gap check_163d6b0a7b41_32 x :=
  missing_iff check_163d6b0a7b41_32 x
example : tests check_163d6b0a7b41_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十五条（节选）　市、县级市、区人民政府应当开展山水林田湖草本底调查，制定并组织实施本行政区域水生态环境保护方案。
并列两项任务
-/
def check_163d6b0a7b41_45 : Rule := ⟨"市、县级市、区人民政府", "开展山水林田湖草本底调查", "制定并组织实施本行政区域水生态环境保护方案", []⟩
theorem rule_163d6b0a7b41_45 (x : Record) :
    review check_163d6b0a7b41_45 x = .missing ↔ gap check_163d6b0a7b41_45 x :=
  missing_iff check_163d6b0a7b41_45 x
example : tests check_163d6b0a7b41_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十条（节选）　市、县级市、区人民政府应当组织水利等部门疏浚河道，清理河底淤泥，清除阻水工程和阻水障碍物，促进水系畅通。
并列四项任务
-/
def check_163d6b0a7b41_50 : Rule := ⟨"市、县级市、区人民政府", "组织水利等部门疏浚河道", "清理河底淤泥", ["清除阻水工程和阻水障碍物", "促进水系畅通"]⟩
theorem rule_163d6b0a7b41_50 (x : Record) :
    review check_163d6b0a7b41_50 x = .missing ↔ gap check_163d6b0a7b41_50 x :=
  missing_iff check_163d6b0a7b41_50 x
example : tests check_163d6b0a7b41_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第二十六条（节选）　市、县级市、区人民政府应当加强再生水管网的规划和建设，提高再生水利用能力。
并列两项任务
-/
def check_27c77244cd8b_26 : Rule := ⟨"市、县级市、区人民政府", "加强再生水管网的规划和建设", "提高再生水利用能力", []⟩
theorem rule_27c77244cd8b_26 (x : Record) :
    review check_27c77244cd8b_26 x = .missing ↔ gap check_27c77244cd8b_26 x :=
  missing_iff check_27c77244cd8b_26 x
example : tests check_27c77244cd8b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第十二条（节选）　市、县级市测绘主管部门应当建立本行政区域统一的地理信息基础框架和基础地理信息系统服务平台，促进地理信息资源共建共享和开发应用。
并列两项任务
-/
def check_e4502911af3b_12 : Rule := ⟨"市、县级市测绘主管部门", "建立本行政区域统一的地理信息基础框架和基础地理信息系统服务平台", "促进地理信息资源共建共享和开发应用", []⟩
theorem rule_e4502911af3b_12 (x : Record) :
    review check_e4502911af3b_12 x = .missing ↔ gap check_e4502911af3b_12 x :=
  missing_iff check_e4502911af3b_12 x
example : tests check_e4502911af3b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第七条（节选）　市、县级市、区人民政府及其有关部门应当加强海绵城市宣传，普及海绵城市理念，推广海绵城市建设管理创新举措和经验。
并列三项任务
-/
def check_7af869af640b_7 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "加强海绵城市宣传", "普及海绵城市理念", ["推广海绵城市建设管理创新举措和经验"]⟩
theorem rule_7af869af640b_7 (x : Record) :
    review check_7af869af640b_7 x = .missing ↔ gap check_7af869af640b_7 x :=
  missing_iff check_7af869af640b_7 x
example : tests check_7af869af640b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十三条（节选）　市、县级市、区人民政府应当建立多元化海绵城市建设投融资机制，鼓励吸引社会资本参与海绵城市投资、建设、运营管理。
并列两项任务
-/
def check_7af869af640b_33 : Rule := ⟨"市、县级市、区人民政府", "建立多元化海绵城市建设投融资机制", "鼓励吸引社会资本参与海绵城市投资、建设、运营管理", []⟩
theorem rule_7af869af640b_33 (x : Record) :
    review check_7af869af640b_33 x = .missing ↔ gap check_7af869af640b_33 x :=
  missing_iff check_7af869af640b_33 x
example : tests check_7af869af640b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十四条（节选）　市、县级市、区人民政府及其有关部门应当鼓励和支持海绵城市建设产业研究以及技术创新，完善产业扶持政策，推广运用海绵城市建设新技术、新工艺、新材料。
并列三项任务
-/
def check_7af869af640b_34 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "鼓励和支持海绵城市建设产业研究以及技术创新", "完善产业扶持政策", ["推广运用海绵城市建设新技术、新工艺、新材料"]⟩
theorem rule_7af869af640b_34 (x : Record) :
    review check_7af869af640b_34 x = .missing ↔ gap check_7af869af640b_34 x :=
  missing_iff check_7af869af640b_34 x
example : tests check_7af869af640b_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第十七条（节选）　机关、团体、企业、事业等单位应当依法履行国家和省规定的消防安全职责，建立消防安全风险自查、隐患自除、责任自负机制和风险分级管控、隐患排查治理双重预防制度，落实全员消防安全责任制，实行消防安全标准化管理，明确负责消防安全工作的机构和人员，制定并实施本单位从业人员消防安全教育和培训计划。
并列六项任务
-/
def check_93335003cc38_17 : Rule := ⟨"机关、团体、企业、事业等单位", "依法履行国家和省规定的消防安全职责", "建立消防安全风险自查、隐患自除、责任自负机制和风险分级管控、隐患排查治理双重预防制度", ["落实全员消防安全责任制", "实行消防安全标准化管理", "明确负责消防安全工作的机构和人员", "制定并实施本单位从业人员消防安全教育和培训计划"]⟩
theorem rule_93335003cc38_17 (x : Record) :
    review check_93335003cc38_17 x = .missing ↔ gap check_93335003cc38_17 x :=
  missing_iff check_93335003cc38_17 x
example : tests check_93335003cc38_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十三条（节选）　市、县级市、区人民政府应当建立健全消防救援队伍与其他应急救援队伍合作机制，构建多元化消防救援力量体系。
并列两项任务
-/
def check_93335003cc38_43 : Rule := ⟨"市、县级市、区人民政府", "建立健全消防救援队伍与其他应急救援队伍合作机制", "构建多元化消防救援力量体系", []⟩
theorem rule_93335003cc38_43 (x : Record) :
    review check_93335003cc38_43 x = .missing ↔ gap check_93335003cc38_43 x :=
  missing_iff check_93335003cc38_43 x
example : tests check_93335003cc38_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十五条（节选）　市、县级市、区人民政府应当组织有关部门针对本行政区域内的火灾特点制定灭火和应急救援预案，建立健全应急反应和处置机制，明确应急处置的组织指挥体系和部门职责、处置程序、人员疏散、保障措施等内容。
并列三项任务
-/
def check_93335003cc38_45 : Rule := ⟨"市、县级市、区人民政府", "组织有关部门针对本行政区域内的火灾特点制定灭火和应急救援预案", "建立健全应急反应和处置机制", ["明确应急处置的组织指挥体系和部门职责、处置程序、人员疏散、保障措施等内容"]⟩
theorem rule_93335003cc38_45 (x : Record) :
    review check_93335003cc38_45 x = .missing ↔ gap check_93335003cc38_45 x :=
  missing_iff check_93335003cc38_45 x
example : tests check_93335003cc38_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第九条（节选）　市、县级市、区人民政府及其有关部门、新闻媒体、学校应当加强湿地保护宣传教育，普及湿地法律、法规和科学知识，提高全社会的湿地保护意识。
并列三项任务
-/
def check_11af47361a40_9 : Rule := ⟨"市、县级市、区人民政府及其有关部门、新闻媒体、学校", "加强湿地保护宣传教育", "普及湿地法律、法规和科学知识", ["提高全社会的湿地保护意识"]⟩
theorem rule_11af47361a40_9 (x : Record) :
    review check_11af47361a40_9 x = .missing ↔ gap check_11af47361a40_9 x :=
  missing_iff check_11af47361a40_9 x
example : tests check_11af47361a40_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十条（节选）　市、县级市、区人民政府及其有关部门应当组织开展湿地保护科学研究，推广应用科研成果，提高湿地保护水平。
并列三项任务
-/
def check_11af47361a40_10 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "组织开展湿地保护科学研究", "推广应用科研成果", ["提高湿地保护水平"]⟩
theorem rule_11af47361a40_10 (x : Record) :
    review check_11af47361a40_10 x = .missing ↔ gap check_11af47361a40_10 x :=
  missing_iff check_11af47361a40_10 x
example : tests check_11af47361a40_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十八条（节选）　市、县级市、区人民政府应当加强湿地野生动物保护，健全野生动物救护联动机制，引导全社会增强野生动物保护意识。
并列三项任务
-/
def check_11af47361a40_28 : Rule := ⟨"市、县级市、区人民政府", "加强湿地野生动物保护", "健全野生动物救护联动机制", ["引导全社会增强野生动物保护意识"]⟩
theorem rule_11af47361a40_28 (x : Record) :
    review check_11af47361a40_28 x = .missing ↔ gap check_11af47361a40_28 x :=
  missing_iff check_11af47361a40_28 x
example : tests check_11af47361a40_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十九条（节选）　市、县级市、区人民政府应当建立湿地生态补水协调机制，保障湿地生态用水。
并列两项任务
-/
def check_11af47361a40_29 : Rule := ⟨"市、县级市、区人民政府", "建立湿地生态补水协调机制", "保障湿地生态用水", []⟩
theorem rule_11af47361a40_29 (x : Record) :
    review check_11af47361a40_29 x = .missing ↔ gap check_11af47361a40_29 x :=
  missing_iff check_11af47361a40_29 x
example : tests check_11af47361a40_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第四十二条（节选）　市、县级市、区人民政府应当组织湿地行政主管部门以及水利、农业农村、生态环境、住房城乡建设、公安、市政园林等部门建立湿地执法协作机制，依法查处侵占、破坏湿地的违法行为。
并列两项任务
-/
def check_11af47361a40_42 : Rule := ⟨"市、县级市、区人民政府", "组织湿地行政主管部门以及水利、农业农村、生态环境、住房城乡建设、公安、市政园林等部门建立湿地执法协作机制", "依法查处侵占、破坏湿地的违法行为", []⟩
theorem rule_11af47361a40_42 (x : Record) :
    review check_11af47361a40_42 x = .missing ↔ gap check_11af47361a40_42 x :=
  missing_iff check_11af47361a40_42 x
example : tests check_11af47361a40_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第八条（节选）　市、县级市、区人民政府及其有关部门应当加强燃气相关法律、法规以及安全知识宣传工作，提高燃气管理水平和使用安全意识。
并列两项任务
-/
def check_4034f05c8b82_8 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "加强燃气相关法律、法规以及安全知识宣传工作", "提高燃气管理水平和使用安全意识", []⟩
theorem rule_4034f05c8b82_8 (x : Record) :
    review check_4034f05c8b82_8 x = .missing ↔ gap check_4034f05c8b82_8 x :=
  missing_iff check_4034f05c8b82_8 x
example : tests check_4034f05c8b82_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五十条（节选）　市、县级市人民政府应当组织燃气主管部门和公安、市场监管、应急管理、交通运输等部门与周边城市建立健全瓶装燃气安全信息通报和跨区域执法协作机制，依法查处非法充装、运输、储存、销售瓶装燃气的行为。
并列两项任务
-/
def check_4034f05c8b82_50 : Rule := ⟨"市、县级市人民政府", "组织燃气主管部门和公安、市场监管、应急管理、交通运输等部门与周边城市建立健全瓶装燃气安全信息通报和跨区域执法协作机制", "依法查处非法充装、运输、储存、销售瓶装燃气的行为", []⟩
theorem rule_4034f05c8b82_50 (x : Record) :
    review check_4034f05c8b82_50 x = .missing ↔ gap check_4034f05c8b82_50 x :=
  missing_iff check_4034f05c8b82_50 x
example : tests check_4034f05c8b82_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三条（节选）　市、县级市、区人民政府应当加强对物业管理工作的领导和组织，制定和落实扶持政策，建立物业管理目标责任机制，鼓励采用新技术、新方法，提高物业管理和服务水平。
并列五项任务
-/
def check_0ff0fc08b1af_3 : Rule := ⟨"市、县级市、区人民政府", "加强对物业管理工作的领导和组织", "制定和落实扶持政策", ["建立物业管理目标责任机制", "鼓励采用新技术、新方法", "提高物业管理和服务水平"]⟩
theorem rule_0ff0fc08b1af_3 (x : Record) :
    review check_0ff0fc08b1af_3 x = .missing ↔ gap check_0ff0fc08b1af_3 x :=
  missing_iff check_0ff0fc08b1af_3 x
example : tests check_0ff0fc08b1af_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五条（节选）　市、县级市、区人民政府应当建立物业管理协调机制，协调解决物业管理重大问题。
并列两项任务
-/
def check_0ff0fc08b1af_5 : Rule := ⟨"市、县级市、区人民政府", "建立物业管理协调机制", "协调解决物业管理重大问题", []⟩
theorem rule_0ff0fc08b1af_5 (x : Record) :
    review check_0ff0fc08b1af_5 x = .missing ↔ gap check_0ff0fc08b1af_5 x :=
  missing_iff check_0ff0fc08b1af_5 x
example : tests check_0ff0fc08b1af_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第十二条（节选）　市、县级市、区人民政府应当建立应急献血保障机制，制定应急预案，保障应急用血需要；
并列三项任务
-/
def check_9dd445fd9ce9_12 : Rule := ⟨"市、县级市、区人民政府", "建立应急献血保障机制", "制定应急预案", ["保障应急用血需要"]⟩
theorem rule_9dd445fd9ce9_12 (x : Record) :
    review check_9dd445fd9ce9_12 x = .missing ↔ gap check_9dd445fd9ce9_12 x :=
  missing_iff check_9dd445fd9ce9_12 x
example : tests check_9dd445fd9ce9_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第四条（节选）　市、县级市、区人民政府应当建立生态补偿工作联席会议制度，协调解决生态补偿工作中的重大问题。
并列两项任务
-/
def check_1699a8a9a1bc_4 : Rule := ⟨"市、县级市、区人民政府", "建立生态补偿工作联席会议制度", "协调解决生态补偿工作中的重大问题", []⟩
theorem rule_1699a8a9a1bc_4 (x : Record) :
    review check_1699a8a9a1bc_4 x = .missing ↔ gap check_1699a8a9a1bc_4 x :=
  missing_iff check_1699a8a9a1bc_4 x
example : tests check_1699a8a9a1bc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第三十八条（节选）　市、县级市、区人民政府应当建立涵盖生产、流通、消费等领域的各类废弃物减量机制，鼓励单位和个人在生产、生活中减少生活垃圾的产生，促进资源节约。
并列三项任务
-/
def check_9e42d22ba14c_38 : Rule := ⟨"市、县级市、区人民政府", "建立涵盖生产、流通、消费等领域的各类废弃物减量机制", "鼓励单位和个人在生产、生活中减少生活垃圾的产生", ["促进资源节约"]⟩
theorem rule_9e42d22ba14c_38 (x : Record) :
    review check_9e42d22ba14c_38 x = .missing ↔ gap check_9e42d22ba14c_38 x :=
  missing_iff check_9e42d22ba14c_38 x
example : tests check_9e42d22ba14c_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十七条（节选）　物业服务人应当开展生活垃圾分类知识宣传，引导居民分类投放，指导、督促保洁人员做好生活垃圾分类工作。
并列三项任务
-/
def check_9e42d22ba14c_47 : Rule := ⟨"物业服务人", "开展生活垃圾分类知识宣传", "引导居民分类投放", ["指导、督促保洁人员做好生活垃圾分类工作"]⟩
theorem rule_9e42d22ba14c_47 (x : Record) :
    review check_9e42d22ba14c_47 x = .missing ↔ gap check_9e42d22ba14c_47 x :=
  missing_iff check_9e42d22ba14c_47 x
example : tests check_9e42d22ba14c_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第五十一条（节选）　市、县级市人民政府应当制定再利用和资源化利用低附加值可回收物企业的扶持政策，引导、支持企业充分利用低附加值可回收物。
并列两项任务
-/
def check_9e42d22ba14c_51 : Rule := ⟨"市、县级市人民政府", "制定再利用和资源化利用低附加值可回收物企业的扶持政策", "引导、支持企业充分利用低附加值可回收物", []⟩
theorem rule_9e42d22ba14c_51 (x : Record) :
    review check_9e42d22ba14c_51 x = .missing ↔ gap check_9e42d22ba14c_51 x :=
  missing_iff check_9e42d22ba14c_51 x
example : tests check_9e42d22ba14c_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第五十条（节选）　镇人民政府、街道办事处、开发区（园区）管理机构应当协助有关部门做好电梯安全日常巡查，督促落实电梯安全责任，协调处理电梯使用中的矛盾和纠纷。
并列三项任务
-/
def check_899c1a097606_50 : Rule := ⟨"镇人民政府、街道办事处、开发区（园区）管理机构", "协助有关部门做好电梯安全日常巡查", "督促落实电梯安全责任", ["协调处理电梯使用中的矛盾和纠纷"]⟩
theorem rule_899c1a097606_50 (x : Record) :
    review check_899c1a097606_50 x = .missing ↔ gap check_899c1a097606_50 x :=
  missing_iff check_899c1a097606_50 x
example : tests check_899c1a097606_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第六条（节选）　市、县级市、区人民政府应当加强与长三角区域以及其他地区在知识产权领域的交流协作，促进信息互通、执法互助、发展互利。
并列两项任务
-/
def check_dbbea5e914b4_6 : Rule := ⟨"市、县级市、区人民政府", "加强与长三角区域以及其他地区在知识产权领域的交流协作", "促进信息互通、执法互助、发展互利", []⟩
theorem rule_dbbea5e914b4_6 (x : Record) :
    review check_dbbea5e914b4_6 x = .missing ↔ gap check_dbbea5e914b4_6 x :=
  missing_iff check_dbbea5e914b4_6 x
example : tests check_dbbea5e914b4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第七条（节选）　市、县级市、区人民政府应当加强知识产权国际合作交流，提升知识产权促进和保护国际化水平。
并列两项任务
-/
def check_dbbea5e914b4_7 : Rule := ⟨"市、县级市、区人民政府", "加强知识产权国际合作交流", "提升知识产权促进和保护国际化水平", []⟩
theorem rule_dbbea5e914b4_7 (x : Record) :
    review check_dbbea5e914b4_7 x = .missing ↔ gap check_dbbea5e914b4_7 x :=
  missing_iff check_dbbea5e914b4_7 x
example : tests check_dbbea5e914b4_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第十六条（节选）　市场监管（知识产权）部门应当引导企业实施商标品牌战略，培育具有市场竞争力的商标品牌。
并列两项任务
-/
def check_dbbea5e914b4_16 : Rule := ⟨"市场监管（知识产权）部门", "引导企业实施商标品牌战略", "培育具有市场竞争力的商标品牌", []⟩
theorem rule_dbbea5e914b4_16 (x : Record) :
    review check_dbbea5e914b4_16 x = .missing ↔ gap check_dbbea5e914b4_16 x :=
  missing_iff check_dbbea5e914b4_16 x
example : tests check_dbbea5e914b4_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第十七条（节选）　市场监管（知识产权）、农业农村、文广旅游、工业和信息化等部门应当加强地理标志的推广运用，推动阳山水蜜桃、惠山泥人、宜兴紫砂等地理标志与特色产业绿色发展、历史文化传承以及乡村振兴有机融合，提升地理标志影响力和产品附加值。
并列三项任务
-/
def check_dbbea5e914b4_17 : Rule := ⟨"市场监管（知识产权）、农业农村、文广旅游、工业和信息化等部门", "加强地理标志的推广运用", "推动阳山水蜜桃、惠山泥人、宜兴紫砂等地理标志与特色产业绿色发展、历史文化传承以及乡村振兴有机融合", ["提升地理标志影响力和产品附加值"]⟩
theorem rule_dbbea5e914b4_17 (x : Record) :
    review check_dbbea5e914b4_17 x = .missing ↔ gap check_dbbea5e914b4_17 x :=
  missing_iff check_dbbea5e914b4_17 x
example : tests check_dbbea5e914b4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第二十一条（节选）　市、县级市、区人民政府及其有关部门应当建立健全知识产权公共服务体系，推进知识产权公共服务标准化、均等化、便利化、数字化。
并列两项任务
-/
def check_dbbea5e914b4_21 : Rule := ⟨"市、县级市、区人民政府及其有关部门", "建立健全知识产权公共服务体系", "推进知识产权公共服务标准化、均等化、便利化、数字化", []⟩
theorem rule_dbbea5e914b4_21 (x : Record) :
    review check_dbbea5e914b4_21 x = .missing ↔ gap check_dbbea5e914b4_21 x :=
  missing_iff check_dbbea5e914b4_21 x
example : tests check_dbbea5e914b4_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第四十二条（节选）　选聘单位应当建立健全知识产权技术调查员选聘制度，明确技术调查员选聘条件、选聘程序、管理要求等事项。
并列两项任务
-/
def check_dbbea5e914b4_42 : Rule := ⟨"选聘单位", "建立健全知识产权技术调查员选聘制度", "明确技术调查员选聘条件、选聘程序、管理要求等事项", []⟩
theorem rule_dbbea5e914b4_42 (x : Record) :
    review check_dbbea5e914b4_42 x = .missing ↔ gap check_dbbea5e914b4_42 x :=
  missing_iff check_dbbea5e914b4_42 x
example : tests check_dbbea5e914b4_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第九条（节选）　市、县级市、区人民政府应当加强公共安全监测预警系统建设，建立公共安全风险综合监测预警平台，完善信息共享、指挥调度、协同处置机制。
并列三项任务
-/
def check_db966d46a0bc_9 : Rule := ⟨"市、县级市、区人民政府", "加强公共安全监测预警系统建设", "建立公共安全风险综合监测预警平台", ["完善信息共享、指挥调度、协同处置机制"]⟩
theorem rule_db966d46a0bc_9 (x : Record) :
    review check_db966d46a0bc_9 x = .missing ↔ gap check_db966d46a0bc_9 x :=
  missing_iff check_db966d46a0bc_9 x
example : tests check_db966d46a0bc_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第二十二条（节选）　有关部门应当督促国家规定的高危行业、领域的生产经营单位投保安全生产责任保险，鼓励其他生产经营单位投保安全生产责任保险。
并列两项任务
-/
def check_db966d46a0bc_22 : Rule := ⟨"有关部门", "督促国家规定的高危行业、领域的生产经营单位投保安全生产责任保险", "鼓励其他生产经营单位投保安全生产责任保险", []⟩
theorem rule_db966d46a0bc_22 (x : Record) :
    review check_db966d46a0bc_22 x = .missing ↔ gap check_db966d46a0bc_22 x :=
  missing_iff check_db966d46a0bc_22 x
example : tests check_db966d46a0bc_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三十三条（节选）　市、县级市、区人民政府应当健全房屋租赁管理机制，组织住房城乡建设、公安等部门协调解决房屋租赁管理中的突出问题。
并列两项任务
-/
def check_db966d46a0bc_33 : Rule := ⟨"市、县级市、区人民政府", "健全房屋租赁管理机制", "组织住房城乡建设、公安等部门协调解决房屋租赁管理中的突出问题", []⟩
theorem rule_db966d46a0bc_33 (x : Record) :
    review check_db966d46a0bc_33 x = .missing ↔ gap check_db966d46a0bc_33 x :=
  missing_iff check_db966d46a0bc_33 x
example : tests check_db966d46a0bc_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十条（节选）　司法行政、信访等有关部门和机构应当建立矛盾纠纷分流处置机制，引导当事人从和解、调解、仲裁、行政复议、诉讼等途径选择适宜的方式化解矛盾纠纷。
并列两项任务
-/
def check_db966d46a0bc_40 : Rule := ⟨"司法行政、信访等有关部门和机构", "建立矛盾纠纷分流处置机制", "引导当事人从和解、调解、仲裁、行政复议、诉讼等途径选择适宜的方式化解矛盾纠纷", []⟩
theorem rule_db966d46a0bc_40 (x : Record) :
    review check_db966d46a0bc_40 x = .missing ↔ gap check_db966d46a0bc_40 x :=
  missing_iff check_db966d46a0bc_40 x
example : tests check_db966d46a0bc_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十六条（节选）　市、县级市、区人民政府应当鼓励和支持基层根据实际探索和创新社会治理方式，构建各具特色的社会治理模式。
并列两项任务
-/
def check_db966d46a0bc_56 : Rule := ⟨"市、县级市、区人民政府", "鼓励和支持基层根据实际探索和创新社会治理方式", "构建各具特色的社会治理模式", []⟩
theorem rule_db966d46a0bc_56 (x : Record) :
    review check_db966d46a0bc_56 x = .missing ↔ gap check_db966d46a0bc_56 x :=
  missing_iff check_db966d46a0bc_56 x
example : tests check_db966d46a0bc_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四条（节选）　市、县级市、区人民政府应当制定科技创新发展专项规划和科技创新政策，完善科技创新体制机制，落实科技创新措施，协调解决科技创新工作中的重大问题。
并列四项任务
-/
def check_89eadd110cc4_4 : Rule := ⟨"市、县级市、区人民政府", "制定科技创新发展专项规划和科技创新政策", "完善科技创新体制机制", ["落实科技创新措施", "协调解决科技创新工作中的重大问题"]⟩
theorem rule_89eadd110cc4_4 (x : Record) :
    review check_89eadd110cc4_4 x = .missing ↔ gap check_89eadd110cc4_4 x :=
  missing_iff check_89eadd110cc4_4 x
example : tests check_89eadd110cc4_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十九条（节选）　市、县级市、区人民政府应当支持高等学校、科研院所完善科技成果转化制度、建立健全科技成果转化机构，促进科技成果转化交易市场规范发展；
并列两项任务
-/
def check_89eadd110cc4_19 : Rule := ⟨"市、县级市、区人民政府", "支持高等学校、科研院所完善科技成果转化制度、建立健全科技成果转化机构", "促进科技成果转化交易市场规范发展", []⟩
theorem rule_89eadd110cc4_19 (x : Record) :
    review check_89eadd110cc4_19 x = .missing ↔ gap check_89eadd110cc4_19 x :=
  missing_iff check_89eadd110cc4_19 x
example : tests check_89eadd110cc4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第二十八条（节选）　市、县级市、区人民政府应当加大重点发展产业的新技术、新模式、新产品的推广和应用，支持政府投资项目、国有投资项目使用新技术新产品。
并列两项任务
-/
def check_89eadd110cc4_28 : Rule := ⟨"市、县级市、区人民政府", "加大重点发展产业的新技术、新模式、新产品的推广和应用", "支持政府投资项目、国有投资项目使用新技术新产品", []⟩
theorem rule_89eadd110cc4_28 (x : Record) :
    review check_89eadd110cc4_28 x = .missing ↔ gap check_89eadd110cc4_28 x :=
  missing_iff check_89eadd110cc4_28 x
example : tests check_89eadd110cc4_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十条（节选）　市、县级市、区人民政府应当支持企业牵头建立协同创新机制，发挥科技领军企业创新引领作用，建立联合创新生态系统。
并列三项任务
-/
def check_89eadd110cc4_30 : Rule := ⟨"市、县级市、区人民政府", "支持企业牵头建立协同创新机制", "发挥科技领军企业创新引领作用", ["建立联合创新生态系统"]⟩
theorem rule_89eadd110cc4_30 (x : Record) :
    review check_89eadd110cc4_30 x = .missing ↔ gap check_89eadd110cc4_30 x :=
  missing_iff check_89eadd110cc4_30 x
example : tests check_89eadd110cc4_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十二条（节选）　市、县级市、区人民政府应当支持新型研发机构开展技术研发、转化科技成果、孵化科技企业、集聚高端人才，提升科技创新能力。
并列两项任务
-/
def check_89eadd110cc4_32 : Rule := ⟨"市、县级市、区人民政府", "支持新型研发机构开展技术研发、转化科技成果、孵化科技企业、集聚高端人才", "提升科技创新能力", []⟩
theorem rule_89eadd110cc4_32 (x : Record) :
    review check_89eadd110cc4_32 x = .missing ↔ gap check_89eadd110cc4_32 x :=
  missing_iff check_89eadd110cc4_32 x
example : tests check_89eadd110cc4_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十条（节选）　市、县级市、区人民政府应当促进和保障苏南国家自主创新示范区建设，加快提升自主创新能力，发挥无锡国家高新区、江阴国家高新区、宜兴国家环科园等示范和辐射带动作用。
并列三项任务
-/
def check_89eadd110cc4_40 : Rule := ⟨"市、县级市、区人民政府", "促进和保障苏南国家自主创新示范区建设", "加快提升自主创新能力", ["发挥无锡国家高新区、江阴国家高新区、宜兴国家环科园等示范和辐射带动作用"]⟩
theorem rule_89eadd110cc4_40 (x : Record) :
    review check_89eadd110cc4_40 x = .missing ↔ gap check_89eadd110cc4_40 x :=
  missing_iff check_89eadd110cc4_40 x
example : tests check_89eadd110cc4_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十二条（节选）　市、县级市、区人民政府应当支持高新技术产业开发区、经济（技术）开发区建设，加快开发区向现代创新型产业园区转型；
并列两项任务
-/
def check_89eadd110cc4_42 : Rule := ⟨"市、县级市、区人民政府", "支持高新技术产业开发区、经济（技术）开发区建设", "加快开发区向现代创新型产业园区转型", []⟩
theorem rule_89eadd110cc4_42 (x : Record) :
    review check_89eadd110cc4_42 x = .missing ↔ gap check_89eadd110cc4_42 x :=
  missing_iff check_89eadd110cc4_42 x
example : tests check_89eadd110cc4_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十八条（节选）　市、县级市、区人民政府应当实施知识产权战略，建设知识产权强市。
并列两项任务
-/
def check_89eadd110cc4_48 : Rule := ⟨"市、县级市、区人民政府", "实施知识产权战略", "建设知识产权强市", []⟩
theorem rule_89eadd110cc4_48 (x : Record) :
    review check_89eadd110cc4_48 x = .missing ↔ gap check_89eadd110cc4_48 x :=
  missing_iff check_89eadd110cc4_48 x
example : tests check_89eadd110cc4_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十九条（节选）　市、县级市、区人民政府应当完善知识产权的创造激励机制，培育高价值知识产权，鼓励重点产业自主知识产权的创造和储备。
并列三项任务
-/
def check_89eadd110cc4_49 : Rule := ⟨"市、县级市、区人民政府", "完善知识产权的创造激励机制", "培育高价值知识产权", ["鼓励重点产业自主知识产权的创造和储备"]⟩
theorem rule_89eadd110cc4_49 (x : Record) :
    review check_89eadd110cc4_49 x = .missing ↔ gap check_89eadd110cc4_49 x :=
  missing_iff check_89eadd110cc4_49 x
example : tests check_89eadd110cc4_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十四条（节选）　知识产权管理部门应当推进知识产权运营服务体系建设，支持知识产权运营服务机构发展，促进知识产权对接转移转化；
并列三项任务
-/
def check_89eadd110cc4_54 : Rule := ⟨"知识产权管理部门", "推进知识产权运营服务体系建设", "支持知识产权运营服务机构发展", ["促进知识产权对接转移转化"]⟩
theorem rule_89eadd110cc4_54 (x : Record) :
    review check_89eadd110cc4_54 x = .missing ↔ gap check_89eadd110cc4_54 x :=
  missing_iff check_89eadd110cc4_54 x
example : tests check_89eadd110cc4_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
