import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第四条（节选）　市、县（区）人民政府应当加强与长三角区域城市优化营商环境的交流合作，推进在工作机制和改革举措等方面等高对接，推动市场要素自由流动和政务服务相互协作，加快实现政务服务标准统一、资质互认、区域通办。
并列四项任务
-/
def check_5888c4d61225_4 : Rule := ⟨"市、县（区）人民政府", "加强与长三角区域城市优化营商环境的交流合作", "推进在工作机制和改革举措等方面等高对接", ["推动市场要素自由流动和政务服务相互协作", "加快实现政务服务标准统一、资质互认、区域通办"]⟩
theorem rule_5888c4d61225_4 (x : Record) :
    review check_5888c4d61225_4 x = .missing ↔ gap check_5888c4d61225_4 x :=
  missing_iff check_5888c4d61225_4 x
example : tests check_5888c4d61225_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十五条（节选）　市、县（区）人民政府应当加大科技创新投入，深化科技创新体制改革，保障科技资金和政策兑现。
并列三项任务
-/
def check_5888c4d61225_15 : Rule := ⟨"市、县（区）人民政府", "加大科技创新投入", "深化科技创新体制改革", ["保障科技资金和政策兑现"]⟩
theorem rule_5888c4d61225_15 (x : Record) :
    review check_5888c4d61225_15 x = .missing ↔ gap check_5888c4d61225_15 x :=
  missing_iff check_5888c4d61225_15 x
example : tests check_5888c4d61225_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十六条（节选）　市、县（区）人民政府应当鼓励和支持企业、高等院校、科研院所等进行自主研发和创新，培育高价值专利、高知名度品牌、精品版权。
并列两项任务
-/
def check_5888c4d61225_16 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持企业、高等院校、科研院所等进行自主研发和创新", "培育高价值专利、高知名度品牌、精品版权", []⟩
theorem rule_5888c4d61225_16 (x : Record) :
    review check_5888c4d61225_16 x = .missing ↔ gap check_5888c4d61225_16 x :=
  missing_iff check_5888c4d61225_16 x
example : tests check_5888c4d61225_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当提高市场监管质效，推广非现场监管、跨部门协同监管和综合行政执法等方式，建立健全跨部门、跨区域行政执法联动响应和协作机制。
并列三项任务
-/
def check_5888c4d61225_24 : Rule := ⟨"市、县（区）人民政府及其有关部门", "提高市场监管质效", "推广非现场监管、跨部门协同监管和综合行政执法等方式", ["建立健全跨部门、跨区域行政执法联动响应和协作机制"]⟩
theorem rule_5888c4d61225_24 (x : Record) :
    review check_5888c4d61225_24 x = .missing ↔ gap check_5888c4d61225_24 x :=
  missing_iff check_5888c4d61225_24 x
example : tests check_5888c4d61225_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十六条（节选）　市、县（区）人民政府应当支持司法机关依法打击侵犯知识产权、串通投标、合同诈骗、职务侵占、恶意逃废债等行为，保护市场主体合法权益。
并列两项任务
-/
def check_5888c4d61225_26 : Rule := ⟨"市、县（区）人民政府", "支持司法机关依法打击侵犯知识产权、串通投标、合同诈骗、职务侵占、恶意逃废债等行为", "保护市场主体合法权益", []⟩
theorem rule_5888c4d61225_26 (x : Record) :
    review check_5888c4d61225_26 x = .missing ↔ gap check_5888c4d61225_26 x :=
  missing_iff check_5888c4d61225_26 x
example : tests check_5888c4d61225_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第二十五条（节选）　市、县人民政府物业管理主管部门应当参与物业承接查验过程监督，提供技术支持，开展复查复核，及时处理投诉。
并列四项任务
-/
def check_95f0f617c283_25 : Rule := ⟨"市、县人民政府物业管理主管部门", "参与物业承接查验过程监督", "提供技术支持", ["开展复查复核", "及时处理投诉"]⟩
theorem rule_95f0f617c283_25 (x : Record) :
    review check_95f0f617c283_25 x = .missing ↔ gap check_95f0f617c283_25 x :=
  missing_iff check_95f0f617c283_25 x
example : tests check_95f0f617c283_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十六条（节选）　物业服务行业协会应当加强行业自律，规范行业经营行为，加强从业人员培训，开展矛盾纠纷调解，促进物业服务企业提高服务质量和水平；
并列五项任务
-/
def check_95f0f617c283_46 : Rule := ⟨"物业服务行业协会", "加强行业自律", "规范行业经营行为", ["加强从业人员培训", "开展矛盾纠纷调解", "促进物业服务企业提高服务质量和水平"]⟩
theorem rule_95f0f617c283_46 (x : Record) :
    review check_95f0f617c283_46 x = .missing ↔ gap check_95f0f617c283_46 x :=
  missing_iff check_95f0f617c283_46 x
example : tests check_95f0f617c283_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当发挥龙头企业引领作用，促进产业链上下游企业协同发展和产业融合发展，推动智能传感产业在消费电子、汽车电子、医疗电子、工业制造等领域集成应用。
并列三项任务
-/
def check_7617de8bee8e_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", "发挥龙头企业引领作用", "促进产业链上下游企业协同发展和产业融合发展", ["推动智能传感产业在消费电子、汽车电子、医疗电子、工业制造等领域集成应用"]⟩
theorem rule_7617de8bee8e_8 (x : Record) :
    review check_7617de8bee8e_8 x = .missing ↔ gap check_7617de8bee8e_8 x :=
  missing_iff check_7617de8bee8e_8 x
example : tests check_7617de8bee8e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十一条（节选）　市、县（区）人民政府及科技部门应当建立智能传感产业科技成果转化激励机制，推进科技成果赋权改革，推动相关主体开展科技成果转化合作，支持各类创新主体科技成果在本市转化。
并列四项任务
-/
def check_7617de8bee8e_11 : Rule := ⟨"市、县（区）人民政府及科技部门", "建立智能传感产业科技成果转化激励机制", "推进科技成果赋权改革", ["推动相关主体开展科技成果转化合作", "支持各类创新主体科技成果在本市转化"]⟩
theorem rule_7617de8bee8e_11 (x : Record) :
    review check_7617de8bee8e_11 x = .missing ↔ gap check_7617de8bee8e_11 x :=
  missing_iff check_7617de8bee8e_11 x
example : tests check_7617de8bee8e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十二条（节选）　市、县（区）人民政府及有关部门应当建立和完善智能传感产业引才、育才、留才、用才等保障和激励制度，支持和鼓励引进智能传感产业高层次人才，健全应用型人才培养体系，建立以创新能力、质量、实效、贡献为导向的产业科技人才评价体系。
并列四项任务
-/
def check_7617de8bee8e_12 : Rule := ⟨"市、县（区）人民政府及有关部门", "建立和完善智能传感产业引才、育才、留才、用才等保障和激励制度", "支持和鼓励引进智能传感产业高层次人才", ["健全应用型人才培养体系", "建立以创新能力、质量、实效、贡献为导向的产业科技人才评价体系"]⟩
theorem rule_7617de8bee8e_12 (x : Record) :
    review check_7617de8bee8e_12 x = .missing ↔ gap check_7617de8bee8e_12 x :=
  missing_iff check_7617de8bee8e_12 x
example : tests check_7617de8bee8e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十六条（节选）　市、县（区）人民政府应当构建多元化资金支持体系，建立稳定的智能传感产业财政扶持机制，加大国有资本投入并建立健全适应产业发展的评价考核监管制度。
并列三项任务
-/
def check_7617de8bee8e_16 : Rule := ⟨"市、县（区）人民政府", "构建多元化资金支持体系", "建立稳定的智能传感产业财政扶持机制", ["加大国有资本投入并建立健全适应产业发展的评价考核监管制度"]⟩
theorem rule_7617de8bee8e_16 (x : Record) :
    review check_7617de8bee8e_16 x = .missing ↔ gap check_7617de8bee8e_16 x :=
  missing_iff check_7617de8bee8e_16 x
example : tests check_7617de8bee8e_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第五条（节选）　市、县、区人民政府应当加强对停车管理工作的领导，制定发展、扶持与鼓励的相关政策，保障资金投入，建立协调机制研究、解决停车管理中的重大问题。
并列四项任务
-/
def check_ee42c72bc1f9_5 : Rule := ⟨"市、县、区人民政府", "加强对停车管理工作的领导", "制定发展、扶持与鼓励的相关政策", ["保障资金投入", "建立协调机制研究、解决停车管理中的重大问题"]⟩
theorem rule_ee42c72bc1f9_5 (x : Record) :
    review check_ee42c72bc1f9_5 x = .missing ↔ gap check_ee42c72bc1f9_5 x :=
  missing_iff check_ee42c72bc1f9_5 x
example : tests check_ee42c72bc1f9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十八条（节选）　市、县人民政府应当建设智能停车信息系统，引导车辆有序停放。
并列两项任务
-/
def check_ee42c72bc1f9_18 : Rule := ⟨"市、县人民政府", "建设智能停车信息系统", "引导车辆有序停放", []⟩
theorem rule_ee42c72bc1f9_18 (x : Record) :
    review check_ee42c72bc1f9_18 x = .missing ↔ gap check_ee42c72bc1f9_18 x :=
  missing_iff check_ee42c72bc1f9_18 x
example : tests check_ee42c72bc1f9_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第四条（节选）　市、县人民政府应当加强对公共资源交易监督管理工作的领导，建立议事协调机制，完善公共资源交易考核评价体系，统筹推进公共资源交易平台整合共享和规范化运行，提高公共资源交易监管和服务能力。
并列五项任务
-/
def check_394f4cc1c28f_4 : Rule := ⟨"市、县人民政府", "加强对公共资源交易监督管理工作的领导", "建立议事协调机制", ["完善公共资源交易考核评价体系", "统筹推进公共资源交易平台整合共享和规范化运行", "提高公共资源交易监管和服务能力"]⟩
theorem rule_394f4cc1c28f_4 (x : Record) :
    review check_394f4cc1c28f_4 x = .missing ↔ gap check_394f4cc1c28f_4 x :=
  missing_iff check_394f4cc1c28f_4 x
example : tests check_394f4cc1c28f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第五条（节选）　市、县、区人民政府应当加强对养犬管理工作的领导，建立养犬管理协调机制，研究解决养犬管理的重大问题。
并列三项任务
-/
def check_43cdc5e12ee2_5 : Rule := ⟨"市、县、区人民政府", "加强对养犬管理工作的领导", "建立养犬管理协调机制", ["研究解决养犬管理的重大问题"]⟩
theorem rule_43cdc5e12ee2_5 (x : Record) :
    review check_43cdc5e12ee2_5 x = .missing ↔ gap check_43cdc5e12ee2_5 x :=
  missing_iff check_43cdc5e12ee2_5 x
example : tests check_43cdc5e12ee2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文节选
第四条（节选）　市、县（区）人民政府应当加强对农药包装废弃物回收处置工作的组织领导，协调、督促相关部门依法履行监督管理职责，建立健全回收处置体系，统筹推进回收处置等设施建设。
并列四项任务
-/
def check_2746e1b58431_4 : Rule := ⟨"市、县（区）人民政府", "加强对农药包装废弃物回收处置工作的组织领导", "协调、督促相关部门依法履行监督管理职责", ["建立健全回收处置体系", "统筹推进回收处置等设施建设"]⟩
theorem rule_2746e1b58431_4 (x : Record) :
    review check_2746e1b58431_4 x = .missing ↔ gap check_2746e1b58431_4 x :=
  missing_iff check_2746e1b58431_4 x
example : tests check_2746e1b58431_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第三十一条（节选）　市、县城市管理行政执法、商务外事等部门应当推进生活垃圾收运系统与再生资源回收系统融合发展，引导企业合理布局再生资源回收站点和分拣中心，规范回收市场秩序，促进可回收物循环利用。
并列四项任务
-/
def check_d3ef94b8b963_31 : Rule := ⟨"市、县城市管理行政执法、商务外事等部门", "推进生活垃圾收运系统与再生资源回收系统融合发展", "引导企业合理布局再生资源回收站点和分拣中心", ["规范回收市场秩序", "促进可回收物循环利用"]⟩
theorem rule_d3ef94b8b963_31 (x : Record) :
    review check_d3ef94b8b963_31 x = .missing ↔ gap check_d3ef94b8b963_31 x :=
  missing_iff check_d3ef94b8b963_31 x
example : tests check_d3ef94b8b963_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十七条（节选）　市、县人民政府应当建立统一的城市管理违法行为举报受理平台，健全城市管理执法协作机制。
并列两项任务
-/
def check_4f39c0c07268_17 : Rule := ⟨"市、县人民政府", "建立统一的城市管理违法行为举报受理平台", "健全城市管理执法协作机制", []⟩
theorem rule_4f39c0c07268_17 (x : Record) :
    review check_4f39c0c07268_17 x = .missing ↔ gap check_4f39c0c07268_17 x :=
  missing_iff check_4f39c0c07268_17 x
example : tests check_4f39c0c07268_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第十二条（节选）　市、县人民政府应当倡导绿色出行，完善公共交通设施，实行公交优先。
并列三项任务
-/
def check_06a49b6dc57f_12 : Rule := ⟨"市、县人民政府", "倡导绿色出行", "完善公共交通设施", ["实行公交优先"]⟩
theorem rule_06a49b6dc57f_12 (x : Record) :
    review check_06a49b6dc57f_12 x = .missing ↔ gap check_06a49b6dc57f_12 x :=
  missing_iff check_06a49b6dc57f_12 x
example : tests check_06a49b6dc57f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第三十二条（节选）　市、县（区）城镇绿化主管部门应当加强绿化资源调查、监测和监控，建立城镇绿地管理信息系统，公布绿化规划建设、养护和管理的信息。
并列三项任务
-/
def check_28538618fb8a_32 : Rule := ⟨"市、县（区）城镇绿化主管部门", "加强绿化资源调查、监测和监控", "建立城镇绿地管理信息系统", ["公布绿化规划建设、养护和管理的信息"]⟩
theorem rule_28538618fb8a_32 (x : Record) :
    review check_28538618fb8a_32 x = .missing ↔ gap check_28538618fb8a_32 x :=
  missing_iff check_28538618fb8a_32 x
example : tests check_28538618fb8a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第十六条（节选）　市、县、区人民政府应当支持和鼓励文化企事业单位、文学艺术类社会团体和其他有关社会组织以及个人，开展与大遗址有关的学术研究、成果出版、文艺作品创作展演、文化创意产品开发，加强大遗址价值、内涵的阐释、传播、传承、利用。
并列三项任务
-/
def check_6d5f6a366d15_16 : Rule := ⟨"市、县、区人民政府", "支持和鼓励文化企事业单位、文学艺术类社会团体和其他有关社会组织以及个人", "开展与大遗址有关的学术研究、成果出版、文艺作品创作展演、文化创意产品开发", ["加强大遗址价值、内涵的阐释、传播、传承、利用"]⟩
theorem rule_6d5f6a366d15_16 (x : Record) :
    review check_6d5f6a366d15_16 x = .missing ↔ gap check_6d5f6a366d15_16 x :=
  missing_iff check_6d5f6a366d15_16 x
example : tests check_6d5f6a366d15_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门应当培育和扶持各类为老年人服务的志愿组织，建立健全服务时间记录、储蓄、回馈等激励机制。
并列两项任务
-/
def check_6bc60f43a4a2_22 : Rule := ⟨"市、县（区）人民政府及其有关部门", "培育和扶持各类为老年人服务的志愿组织", "建立健全服务时间记录、储蓄、回馈等激励机制", []⟩
theorem rule_6bc60f43a4a2_22 (x : Record) :
    review check_6bc60f43a4a2_22 x = .missing ↔ gap check_6bc60f43a4a2_22 x :=
  missing_iff check_6bc60f43a4a2_22 x
example : tests check_6bc60f43a4a2_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第十八条（节选）　市、县、区人民政府应当完善与文明行为促进工作有关的基础设施规划，积极开展城市规划修补和有机更新，提升城市空间品质和文化品位。
并列三项任务
-/
def check_21fdee3ac3dc_18 : Rule := ⟨"市、县、区人民政府", "完善与文明行为促进工作有关的基础设施规划", "积极开展城市规划修补和有机更新", ["提升城市空间品质和文化品位"]⟩
theorem rule_21fdee3ac3dc_18 (x : Record) :
    review check_21fdee3ac3dc_18 x = .missing ↔ gap check_21fdee3ac3dc_18 x :=
  missing_iff check_21fdee3ac3dc_18 x
example : tests check_21fdee3ac3dc_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第十九条（节选）　市、县、区精神文明建设指导委员会应当组织开展文明城市（城区）、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动，推动文明行为促进工作。
并列两项任务
-/
def check_21fdee3ac3dc_19 : Rule := ⟨"市、县、区精神文明建设指导委员会", "组织开展文明城市（城区）、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动", "推动文明行为促进工作", []⟩
theorem rule_21fdee3ac3dc_19 (x : Record) :
    review check_21fdee3ac3dc_19 x = .missing ↔ gap check_21fdee3ac3dc_19 x :=
  missing_iff check_21fdee3ac3dc_19 x
example : tests check_21fdee3ac3dc_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第二十条（节选）　教育部门和教育机构应当加强师德师风建设，引导教师以德立身、以德立学、以德施教、以德育德。
并列两项任务
-/
def check_21fdee3ac3dc_20 : Rule := ⟨"教育部门和教育机构", "加强师德师风建设", "引导教师以德立身、以德立学、以德施教、以德育德", []⟩
theorem rule_21fdee3ac3dc_20 (x : Record) :
    review check_21fdee3ac3dc_20 x = .missing ↔ gap check_21fdee3ac3dc_20 x :=
  missing_iff check_21fdee3ac3dc_20 x
example : tests check_21fdee3ac3dc_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第十七条（节选）　市、县（区）人民政府应当建立针对化工园区、高速公路等可能引发严重伤害和死亡区域的院前医疗急救机制，完善应急处置预案，定期组织演练，做好适应不同救治类型的人员和物资储备。
并列四项任务
-/
def check_58d3bbc0e1b1_17 : Rule := ⟨"市、县（区）人民政府", "建立针对化工园区、高速公路等可能引发严重伤害和死亡区域的院前医疗急救机制", "完善应急处置预案", ["定期组织演练", "做好适应不同救治类型的人员和物资储备"]⟩
theorem rule_58d3bbc0e1b1_17 (x : Record) :
    review check_58d3bbc0e1b1_17 x = .missing ↔ gap check_58d3bbc0e1b1_17 x :=
  missing_iff check_58d3bbc0e1b1_17 x
example : tests check_58d3bbc0e1b1_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第四条（节选）　市、县、区人民政府应当加强对本行政区域内电梯安全工作的领导，督促有关部门依法履行监督管理职责；
并列两项任务
-/
def check_ec22b26bd359_4 : Rule := ⟨"市、县、区人民政府", "加强对本行政区域内电梯安全工作的领导", "督促有关部门依法履行监督管理职责", []⟩
theorem rule_ec22b26bd359_4 (x : Record) :
    review check_ec22b26bd359_4 x = .missing ↔ gap check_ec22b26bd359_4 x :=
  missing_iff check_ec22b26bd359_4 x
example : tests check_ec22b26bd359_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十八条（节选）　市、县、区人民政府市场监督管理部门应当建立电梯安全监督投诉举报制度，公布举报电话、电子邮箱等，受理对电梯安全违法行为和事故隐患的投诉举报，并及时处理。
并列四项任务
-/
def check_ec22b26bd359_28 : Rule := ⟨"市、县、区人民政府市场监督管理部门", "建立电梯安全监督投诉举报制度", "公布举报电话、电子邮箱等", ["受理对电梯安全违法行为和事故隐患的投诉举报", "并及时处理"]⟩
theorem rule_ec22b26bd359_28 (x : Record) :
    review check_ec22b26bd359_28 x = .missing ↔ gap check_ec22b26bd359_28 x :=
  missing_iff check_ec22b26bd359_28 x
example : tests check_ec22b26bd359_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
