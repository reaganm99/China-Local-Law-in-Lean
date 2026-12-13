import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十八条（节选）　知识城管委会应当根据国内外产业发展趋势，建立产业调查以及评估分析制度，根据调查和评估分析的情况，制定产业发展规划、产业促进和调整政策并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49c462488d24_28 : Rule :=
  ⟨"知识城管委会", "本分句依上下文确定的适用主体", "", "根据国内外产业发展趋势，建立产业调查以及评估分析制度，根据调查和评估分析的情况，制定产业发展规划、产业促进和调整政策并向社会公布", .duty⟩
theorem rule_49c462488d24_28 (e : Evidence) :
    review check_49c462488d24_28 e = outcome check_49c462488d24_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_49c462488d24_28.context = .yes ∧ e.party check_49c462488d24_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49c462488d24_28.action = .yes ∧ qualification check_49c462488d24_28 e = .yes :=
  review_iff check_49c462488d24_28 e
example : tests check_49c462488d24_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第四条（节选）　临空经济区应当发挥白云机场综合保税区的功能优势和辐射带动作用，提升对外开放水平，推动白云机场综合保税区建立与国际贸易发展相适应的运行及监管模式，打造具有全球竞争力和影响力的加工制造中心、研发设计中心、物流分拨中心、检测维修中心、销售服务中心。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c678874e1e1_4 : Rule :=
  ⟨"临空经济区", "本分句依上下文确定的适用主体", "", "发挥白云机场综合保税区的功能优势和辐射带动作用，提升对外开放水平，推动白云机场综合保税区建立与国际贸易发展相适应的运行及监管模式，打造具有全球竞争力和影响力的加工制造中心、研发设计中心、物流分拨中心、检测维修中心、销售服务中心", .duty⟩
theorem rule_4c678874e1e1_4 (e : Evidence) :
    review check_4c678874e1e1_4 e = outcome check_4c678874e1e1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c678874e1e1_4.context = .yes ∧ e.party check_4c678874e1e1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c678874e1e1_4.action = .yes ∧ qualification check_4c678874e1e1_4 e = .yes :=
  review_iff check_4c678874e1e1_4 e
example : tests check_4c678874e1e1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十三条（节选）　相关部门应当依托一体化在线政务服务平台，完善统一身份认证、电子支付，共享交换信息，健全电子证照、空间地理、自然资源、信用信息等数据库，推进电子证照、电子印章、电子签名等智能应用，实现全事项全要素全过程自动归集、互联共用、智能分析、全程监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b518ae15e59_33 : Rule :=
  ⟨"相关部门", "相关部门", "", "依托一体化在线政务服务平台，完善统一身份认证、电子支付，共享交换信息，健全电子证照、空间地理、自然资源、信用信息等数据库，推进电子证照、电子印章、电子签名等智能应用，实现全事项全要素全过程自动归集、互联共用、智能分析、全程监督", .duty⟩
theorem rule_0b518ae15e59_33 (e : Evidence) :
    review check_0b518ae15e59_33 e = outcome check_0b518ae15e59_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b518ae15e59_33.context = .yes ∧ e.party check_0b518ae15e59_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b518ae15e59_33.action = .yes ∧ qualification check_0b518ae15e59_33 e = .yes :=
  review_iff check_0b518ae15e59_33 e
example : tests check_0b518ae15e59_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十八条（节选）　税务机关应当持续优化税务服务，推动相关税费合并申报及缴纳，充分利用已有的信息共享资源，精简办税资料和流程，压缩办税时限；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b518ae15e59_48 : Rule :=
  ⟨"税务机关", "税务机关", "", "持续优化税务服务，推动相关税费合并申报及缴纳，充分利用已有的信息共享资源，精简办税资料和流程，压缩办税时限", .duty⟩
theorem rule_0b518ae15e59_48 (e : Evidence) :
    review check_0b518ae15e59_48 e = outcome check_0b518ae15e59_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b518ae15e59_48.context = .yes ∧ e.party check_0b518ae15e59_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b518ae15e59_48.action = .yes ∧ qualification check_0b518ae15e59_48 e = .yes :=
  review_iff check_0b518ae15e59_48 e
example : tests check_0b518ae15e59_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第十六条（节选）　科技、工业和信息化等部门应当发挥科技资金的引导作用，通过投贷联动、风险补偿、科技保险等方式推动低空经济领域科技成果转化，支持企业、高等学校、科研机构设立专业性技术转移机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_565ba11932a5_16 : Rule :=
  ⟨"科技、工业和信息化等部门", "科技、工业和信息化等部门", "", "发挥科技资金的引导作用，通过投贷联动、风险补偿、科技保险等方式推动低空经济领域科技成果转化，支持企业、高等学校、科研机构设立专业性技术转移机构", .duty⟩
theorem rule_565ba11932a5_16 (e : Evidence) :
    review check_565ba11932a5_16 e = outcome check_565ba11932a5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_565ba11932a5_16.context = .yes ∧ e.party check_565ba11932a5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_565ba11932a5_16.action = .yes ∧ qualification check_565ba11932a5_16 e = .yes :=
  review_iff check_565ba11932a5_16 e
example : tests check_565ba11932a5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第二十九条（节选）　规划和自然资源、生态环境、公安、交通运输、气象、城市管理综合执法、水务、林业园林等部门应当推动无人驾驶航空器在自然资源调查和测绘、环境监测、警务活动、交通疏导、气象监测、城市管理、河流巡查和防洪、森林巡查等场景的应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_565ba11932a5_29 : Rule :=
  ⟨"规划和自然资源、生态环境、公安、交通运输、气象、城市管理综合执法、水务、林业园林等部门", "规划和自然资源、生态环境、公安、交通运输、气象、城市管理综合执法、水务、林业园林等部门", "", "推动无人驾驶航空器在自然资源调查和测绘、环境监测、警务活动、交通疏导、气象监测、城市管理、河流巡查和防洪、森林巡查等场景的应用", .duty⟩
theorem rule_565ba11932a5_29 (e : Evidence) :
    review check_565ba11932a5_29 e = outcome check_565ba11932a5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_565ba11932a5_29.context = .yes ∧ e.party check_565ba11932a5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_565ba11932a5_29.action = .yes ∧ qualification check_565ba11932a5_29 e = .yes :=
  review_iff check_565ba11932a5_29 e
example : tests check_565ba11932a5_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第二十二条（节选）　负责管理维护供水设施的单位或者个人应当按照国家以及地方相关技术标准和规范，管理、维护供水设施，确保供水设施正常运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e2181b9fd90_22 : Rule :=
  ⟨"负责管理维护供水设施的单位或者个人", "负责管理维护供水设施的单位或者个人", "", "按照国家以及地方相关技术标准和规范，管理、维护供水设施，确保供水设施正常运行", .duty⟩
theorem rule_4e2181b9fd90_22 (e : Evidence) :
    review check_4e2181b9fd90_22 e = outcome check_4e2181b9fd90_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e2181b9fd90_22.context = .yes ∧ e.party check_4e2181b9fd90_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e2181b9fd90_22.action = .yes ∧ qualification check_4e2181b9fd90_22 e = .yes :=
  review_iff check_4e2181b9fd90_22 e
example : tests check_4e2181b9fd90_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三十条（节选）　用电设施产生谐波、冲击负荷影响供电质量或者干扰电网安全运行的，用电设施产权人或者管理人应当采取有效措施予以消除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29dd1a75d8ad_30 : Rule :=
  ⟨"用电设施产生谐波、冲击负荷影响供电质量或者干扰电网安全运行的", "用电设施产权人或者管理人", "", "采取有效措施予以消除", .duty⟩
theorem rule_29dd1a75d8ad_30 (e : Evidence) :
    review check_29dd1a75d8ad_30 e = outcome check_29dd1a75d8ad_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_29dd1a75d8ad_30.context = .yes ∧ e.party check_29dd1a75d8ad_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29dd1a75d8ad_30.action = .yes ∧ qualification check_29dd1a75d8ad_30 e = .yes :=
  review_iff check_29dd1a75d8ad_30 e
example : tests check_29dd1a75d8ad_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第二十二条（节选）　政府门户网站、政务网络系统、信息安全系统、数据备份和灾难恢复系统以及基础信息资源库等电子政务的公共信息基础设施，应当按照信息化发展规划、信息化专项规划和公共信息基础设施建设规划进行建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee33a9bef93f_22 : Rule :=
  ⟨"政府门户网站、政务网络系统、信息安全系统、数据备份和灾难恢复系统以及基础信息资源库等电子政务的公共信息基础设施，", "本分句依上下文确定的适用主体", "", "按照信息化发展规划、信息化专项规划和公共信息基础设施建设规划进行建设", .duty⟩
theorem rule_ee33a9bef93f_22 (e : Evidence) :
    review check_ee33a9bef93f_22 e = outcome check_ee33a9bef93f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee33a9bef93f_22.context = .yes ∧ e.party check_ee33a9bef93f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee33a9bef93f_22.action = .yes ∧ qualification check_ee33a9bef93f_22 e = .yes :=
  review_iff check_ee33a9bef93f_22 e
example : tests check_ee33a9bef93f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市公共休闲场地安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
原文节选
第三条（节选）　交通运输行政管理部门会同公安机关交通管理等部门，根据实际情况，可以在公共休闲场地周围依法设置机动车临时停放区域。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30aecd2efb42_3 : Rule :=
  ⟨"交通运输行政管理部门会同公安机关交通管理等部门，根据实际情况，", "本分句依上下文确定的适用主体", "", "在公共休闲场地周围依法设置机动车临时停放区域", .choice⟩
theorem rule_30aecd2efb42_3 (e : Evidence) :
    review check_30aecd2efb42_3 e = outcome check_30aecd2efb42_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_30aecd2efb42_3.context = .yes ∧ e.party check_30aecd2efb42_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30aecd2efb42_3.action = .yes ∧ qualification check_30aecd2efb42_3 e = .yes :=
  review_iff check_30aecd2efb42_3 e
example : tests check_30aecd2efb42_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第六条（节选）　其他公共场所的管理者或者经营者根据服务的需要，可以依照本规定设置外语标识。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b5e15663763_6 : Rule :=
  ⟨"其他公共场所的管理者或者经营者根据服务的需要，", "本分句依上下文确定的适用主体", "", "依照本规定设置外语标识", .choice⟩
theorem rule_6b5e15663763_6 (e : Evidence) :
    review check_6b5e15663763_6 e = outcome check_6b5e15663763_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b5e15663763_6.context = .yes ∧ e.party check_6b5e15663763_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b5e15663763_6.action = .yes ∧ qualification check_6b5e15663763_6 e = .yes :=
  review_iff check_6b5e15663763_6 e
example : tests check_6b5e15663763_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三条（节选）　市、区人民政府应当建立养犬管理协调工作机制，组织本行政区域内的养犬行政管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c559b71113f0_3 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "建立养犬管理协调工作机制，组织本行政区域内的养犬行政管理工作", .duty⟩
theorem rule_c559b71113f0_3 (e : Evidence) :
    review check_c559b71113f0_3 e = outcome check_c559b71113f0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c559b71113f0_3.context = .yes ∧ e.party check_c559b71113f0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c559b71113f0_3.action = .yes ∧ qualification check_c559b71113f0_3 e = .yes :=
  review_iff check_c559b71113f0_3 e
example : tests check_c559b71113f0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三十七条（节选）　犬只留验场所对接收的弃养犬只和无主犬只，应当建立接收犬只档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c559b71113f0_37 : Rule :=
  ⟨"犬只留验场所对接收的弃养犬只和无主犬只，", "本分句依上下文确定的适用主体", "", "建立接收犬只档案", .duty⟩
theorem rule_c559b71113f0_37 (e : Evidence) :
    review check_c559b71113f0_37 e = outcome check_c559b71113f0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c559b71113f0_37.context = .yes ∧ e.party check_c559b71113f0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c559b71113f0_37.action = .yes ∧ qualification check_c559b71113f0_37 e = .yes :=
  review_iff check_c559b71113f0_37 e
example : tests check_c559b71113f0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第五条（节选）　南沙区人民政府使用财政性资金设立的基础研究等科技计划项目实行科研经费包干制，支持青年科技人才的项目比例不得低于百分之六十。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a8bb6c8741e_5 : Rule :=
  ⟨"南沙区人民政府使用财政性资金设立的基础研究等科技计划项目实行科研经费包干制，支持青年科技人才的项目比例", "本分句依上下文确定的适用主体", "", "低于百分之六十", .ban⟩
theorem rule_8a8bb6c8741e_5 (e : Evidence) :
    review check_8a8bb6c8741e_5 e = outcome check_8a8bb6c8741e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a8bb6c8741e_5.context = .yes ∧ e.party check_8a8bb6c8741e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a8bb6c8741e_5.action = .yes ∧ qualification check_8a8bb6c8741e_5 e = .yes :=
  review_iff check_8a8bb6c8741e_5 e
example : tests check_8a8bb6c8741e_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第八条（节选）　南沙区人民政府应当会同市人力资源和社会保障、市相关行业主管部门推动企业、高等学校、科研机构等在南沙建设博士后科研流动站、科研工作站以及博士后创新实践基地，支持校企合作开展青年学生实习实践、工程硕博士培养等活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a8bb6c8741e_8 : Rule :=
  ⟨"南沙区人民政府", "南沙区人民政府", "", "会同市人力资源和社会保障、市相关行业主管部门推动企业、高等学校、科研机构等在南沙建设博士后科研流动站、科研工作站以及博士后创新实践基地，支持校企合作开展青年学生实习实践、工程硕博士培养等活动", .duty⟩
theorem rule_8a8bb6c8741e_8 (e : Evidence) :
    review check_8a8bb6c8741e_8 e = outcome check_8a8bb6c8741e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a8bb6c8741e_8.context = .yes ∧ e.party check_8a8bb6c8741e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a8bb6c8741e_8.action = .yes ∧ qualification check_8a8bb6c8741e_8 e = .yes :=
  review_iff check_8a8bb6c8741e_8 e
example : tests check_8a8bb6c8741e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十九条（节选）　南沙新区应当推进与港澳地区的健康医疗服务合作，建立与港澳医疗机构的沟通机制，推进互认检验检查结果，使港澳居民享受更加便利的转诊等医疗服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2779f59e98d6_29 : Rule :=
  ⟨"南沙新区", "本分句依上下文确定的适用主体", "", "推进与港澳地区的健康医疗服务合作，建立与港澳医疗机构的沟通机制，推进互认检验检查结果，使港澳居民享受更加便利的转诊等医疗服务", .duty⟩
theorem rule_2779f59e98d6_29 (e : Evidence) :
    review check_2779f59e98d6_29 e = outcome check_2779f59e98d6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2779f59e98d6_29.context = .yes ∧ e.party check_2779f59e98d6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2779f59e98d6_29.action = .yes ∧ qualification check_2779f59e98d6_29 e = .yes :=
  review_iff check_2779f59e98d6_29 e
example : tests check_2779f59e98d6_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十六条（节选）　城市更新和新区建设过程中，非国有不可移动文物、历史建筑、传统风貌建筑、工业遗产所有权人同意被征收或者改造的，房屋征收部门或者改造主体应当按照保护要求纳入征收补偿方案或者改造方案，并依据房屋征收评估办法评估房屋价值，给予所有权人不低于房屋征收决定公告之日征收地块内类似房屋市场价格的百分之一百二十的补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9130055c8cc_46 : Rule :=
  ⟨"城市更新和新区建设过程中，非国有不可移动文物、历史建筑、传统风貌建筑、工业遗产所有权人同意被征收或者改造的", "房屋征收部门或者改造主体", "", "按照保护要求纳入征收补偿方案或者改造方案，并依据房屋征收评估办法评估房屋价值，给予所有权人不低于房屋征收决定公告之日征收地块内类似房屋市场价格的百分之一百二十的补偿", .duty⟩
theorem rule_f9130055c8cc_46 (e : Evidence) :
    review check_f9130055c8cc_46 e = outcome check_f9130055c8cc_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9130055c8cc_46.context = .yes ∧ e.party check_f9130055c8cc_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9130055c8cc_46.action = .yes ∧ qualification check_f9130055c8cc_46 e = .yes :=
  review_iff check_f9130055c8cc_46 e
example : tests check_f9130055c8cc_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十九条（节选）　市、区民政部门应当分级分类编制同级行政区域内的地名保护名录并向社会公布，结合历史文化名城保护的其他相关工作，对地名依法实施保护利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bddd17f4d7f_19 : Rule :=
  ⟨"市、区民政部门", "市、区民政部门", "", "分级分类编制同级行政区域内的地名保护名录并向社会公布，结合历史文化名城保护的其他相关工作，对地名依法实施保护利用", .duty⟩
theorem rule_0bddd17f4d7f_19 (e : Evidence) :
    review check_0bddd17f4d7f_19 e = outcome check_0bddd17f4d7f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bddd17f4d7f_19.context = .yes ∧ e.party check_0bddd17f4d7f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bddd17f4d7f_19.action = .yes ∧ qualification check_0bddd17f4d7f_19 e = .yes :=
  review_iff check_0bddd17f4d7f_19 e
example : tests check_0bddd17f4d7f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三十七条（节选）　参与城中村改造的企业、第三方机构及其工作人员在开展城中村改造意愿征询、基础数据调查、改造计划申报、规划编制审批和土地征收补偿安置等工作中，存在以下行为之一的，相关行政管理部门应当及时查处、责令改正，并纳入公共信用信息管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b0f3d1000090_37 : Rule :=
  ⟨"参与城中村改造的企业、第三方机构及其工作人员在开展城中村改造意愿征询、基础数据调查、改造计划申报、规划编制审批和土地征收补偿安置等工作中，存在以下行为之一的", "相关行政管理部门", "及时", "查处、责令改正，并纳入公共信用信息管理", .duty⟩
theorem rule_b0f3d1000090_37 (e : Evidence) :
    review check_b0f3d1000090_37 e = outcome check_b0f3d1000090_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0f3d1000090_37.context = .yes ∧ e.party check_b0f3d1000090_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0f3d1000090_37.action = .yes ∧ qualification check_b0f3d1000090_37 e = .yes :=
  review_iff check_b0f3d1000090_37 e
example : tests check_b0f3d1000090_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第七条（节选）　因恶劣天气、自然灾害或重大交通事故使快速路交通受到严重影响时，公安交通管理部门和交通行政主管部门应当采取紧急措施疏导、恢复交通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2697bb2360ec_7 : Rule :=
  ⟨"因恶劣天气、自然灾害或重大交通事故使快速路交通受到严重影响时", "公安交通管理部门和交通行政主管部门", "", "采取紧急措施疏导、恢复交通", .duty⟩
theorem rule_2697bb2360ec_7 (e : Evidence) :
    review check_2697bb2360ec_7 e = outcome check_2697bb2360ec_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2697bb2360ec_7.context = .yes ∧ e.party check_2697bb2360ec_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2697bb2360ec_7.action = .yes ∧ qualification check_2697bb2360ec_7 e = .yes :=
  review_iff check_2697bb2360ec_7 e
example : tests check_2697bb2360ec_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三十六条（节选）　公安机关对阻碍城市管理综合执法人员依法执行职务的行为，应当及时制止，并依照有关法律、法规的规定立案查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc21165aaf13_36 : Rule :=
  ⟨"公安机关对阻碍城市管理综合执法人员依法执行职务的行为，", "本分句依上下文确定的适用主体", "及时", "制止，并依照有关法律、法规的规定立案查处", .duty⟩
theorem rule_cc21165aaf13_36 (e : Evidence) :
    review check_cc21165aaf13_36 e = outcome check_cc21165aaf13_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc21165aaf13_36.context = .yes ∧ e.party check_cc21165aaf13_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc21165aaf13_36.action = .yes ∧ qualification check_cc21165aaf13_36 e = .yes :=
  review_iff check_cc21165aaf13_36 e
example : tests check_cc21165aaf13_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第二十五条（节选）　公安机关应当会同市交通运输行政主管部门制定违禁物品、限带物品目录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd6d64d17615_25 : Rule :=
  ⟨"公安机关", "公安机关", "", "会同市交通运输行政主管部门制定违禁物品、限带物品目录", .duty⟩
theorem rule_bd6d64d17615_25 (e : Evidence) :
    review check_bd6d64d17615_25 e = outcome check_bd6d64d17615_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd6d64d17615_25.context = .yes ∧ e.party check_bd6d64d17615_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd6d64d17615_25.action = .yes ∧ qualification check_bd6d64d17615_25 e = .yes :=
  review_iff check_bd6d64d17615_25 e
example : tests check_bd6d64d17615_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十七条（节选）　对需要保护的见义勇为人员及其亲属，公安、司法机关应当采取有效措施予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3c0c3cf606d_17 : Rule :=
  ⟨"对需要保护的见义勇为人员及其亲属", "公安、司法机关", "", "采取有效措施予以保护", .duty⟩
theorem rule_c3c0c3cf606d_17 (e : Evidence) :
    review check_c3c0c3cf606d_17 e = outcome check_c3c0c3cf606d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3c0c3cf606d_17.context = .yes ∧ e.party check_c3c0c3cf606d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3c0c3cf606d_17.action = .yes ∧ qualification check_c3c0c3cf606d_17 e = .yes :=
  review_iff check_c3c0c3cf606d_17 e
example : tests check_c3c0c3cf606d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十九条（节选）　广州市可以按国家规定成立治安基金会，治安基金主要用于奖励见义勇为人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3c0c3cf606d_19 : Rule :=
  ⟨"广州市", "本分句依上下文确定的适用主体", "", "按国家规定成立治安基金会，治安基金主要用于奖励见义勇为人员", .choice⟩
theorem rule_c3c0c3cf606d_19 (e : Evidence) :
    review check_c3c0c3cf606d_19 e = outcome check_c3c0c3cf606d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3c0c3cf606d_19.context = .yes ∧ e.party check_c3c0c3cf606d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3c0c3cf606d_19.action = .yes ∧ qualification check_c3c0c3cf606d_19 e = .yes :=
  review_iff check_c3c0c3cf606d_19 e
example : tests check_c3c0c3cf606d_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第二十条（节选）　治安基金会接受社会捐赠，必须按照国家有关规定进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3c0c3cf606d_20 : Rule :=
  ⟨"治安基金会接受社会捐赠，", "本分句依上下文确定的适用主体", "", "按照国家有关规定进行", .duty⟩
theorem rule_c3c0c3cf606d_20 (e : Evidence) :
    review check_c3c0c3cf606d_20 e = outcome check_c3c0c3cf606d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3c0c3cf606d_20.context = .yes ∧ e.party check_c3c0c3cf606d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3c0c3cf606d_20.action = .yes ∧ qualification check_c3c0c3cf606d_20 e = .yes :=
  review_iff check_c3c0c3cf606d_20 e
example : tests check_c3c0c3cf606d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第十四条（节选）　学校应当安装与110接警平台联网的一键式报警装置，并保证该装置处于正常使用状态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae4730b3c2da_14 : Rule :=
  ⟨"学校", "学校", "", "安装与110接警平台联网的一键式报警装置，并保证该装置处于正常使用状态", .duty⟩
theorem rule_ae4730b3c2da_14 (e : Evidence) :
    review check_ae4730b3c2da_14 e = outcome check_ae4730b3c2da_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae4730b3c2da_14.context = .yes ∧ e.party check_ae4730b3c2da_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae4730b3c2da_14.action = .yes ∧ qualification check_ae4730b3c2da_14 e = .yes :=
  review_iff check_ae4730b3c2da_14 e
example : tests check_ae4730b3c2da_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第四十九条（节选）　发生学生人身伤害事故纠纷，当事人可以选择协商、调解、诉讼等途径解决。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae4730b3c2da_49 : Rule :=
  ⟨"发生学生人身伤害事故纠纷", "当事人", "", "选择协商、调解、诉讼等途径解决", .choice⟩
theorem rule_ae4730b3c2da_49 (e : Evidence) :
    review check_ae4730b3c2da_49 e = outcome check_ae4730b3c2da_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae4730b3c2da_49.context = .yes ∧ e.party check_ae4730b3c2da_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae4730b3c2da_49.action = .yes ∧ qualification check_ae4730b3c2da_49 e = .yes :=
  review_iff check_ae4730b3c2da_49 e
example : tests check_ae4730b3c2da_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十六条（节选）　应急管理部门、财政部门负责对安全生产费用的提取、管理和使用情况进行监督检查，其他相应负有安全生产监督管理职责的部门应当予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf01e52da037_16 : Rule :=
  ⟨"应急管理部门、财政部门负责对安全生产费用的提取、管理和使用情况进行监督检查", "其他相应负有安全生产监督管理职责的部门", "", "予以协助", .duty⟩
theorem rule_bf01e52da037_16 (e : Evidence) :
    review check_bf01e52da037_16 e = outcome check_bf01e52da037_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_16.context = .yes ∧ e.party check_bf01e52da037_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_16.action = .yes ∧ qualification check_bf01e52da037_16 e = .yes :=
  review_iff check_bf01e52da037_16 e
example : tests check_bf01e52da037_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十九条（节选）　矿山、建筑施工单位和危险物品的生产、经营、储存单位，以及从业人员超过三百人的其他生产经营单位，根据《中华人民共和国安全生产法》的规定设置安全生产管理机构的，应当按照本条例第二十条规定的人数为安全生产管理机构配备专职安全生产管理人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf01e52da037_19 : Rule :=
  ⟨"矿山、建筑施工单位和危险物品的生产、经营、储存单位，以及从业人员超过三百人的其他生产经营单位，根据《中华人民共和国安全生产法》的规定设置安全生产管理机构的，", "本分句依上下文确定的适用主体", "", "按照本条例第二十条规定的人数为安全生产管理机构配备专职安全生产管理人员", .duty⟩
theorem rule_bf01e52da037_19 (e : Evidence) :
    review check_bf01e52da037_19 e = outcome check_bf01e52da037_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_19.context = .yes ∧ e.party check_bf01e52da037_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_19.action = .yes ∧ qualification check_bf01e52da037_19 e = .yes :=
  review_iff check_bf01e52da037_19 e
example : tests check_bf01e52da037_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第二十一条（节选）　生产经营单位主要负责人和安全生产管理人员应当按照法律、法规、规章的规定参加安全生产继续教育培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf01e52da037_21 : Rule :=
  ⟨"生产经营单位主要负责人和安全生产管理人员", "生产经营单位主要负责人和安全生产管理人员", "", "按照法律、法规、规章的规定参加安全生产继续教育培训", .duty⟩
theorem rule_bf01e52da037_21 (e : Evidence) :
    review check_bf01e52da037_21 e = outcome check_bf01e52da037_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_21.context = .yes ∧ e.party check_bf01e52da037_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_21.action = .yes ∧ qualification check_bf01e52da037_21 e = .yes :=
  review_iff check_bf01e52da037_21 e
example : tests check_bf01e52da037_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第二十九条（节选）　已经设置的，市、区人民政府应当采取措施，依法组织搬迁或者予以关闭。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf01e52da037_29 : Rule :=
  ⟨"已经设置的", "市、区人民政府", "", "采取措施，依法组织搬迁或者予以关闭", .duty⟩
theorem rule_bf01e52da037_29 (e : Evidence) :
    review check_bf01e52da037_29 e = outcome check_bf01e52da037_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_29.context = .yes ∧ e.party check_bf01e52da037_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_29.action = .yes ∧ qualification check_bf01e52da037_29 e = .yes :=
  review_iff check_bf01e52da037_29 e
example : tests check_bf01e52da037_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第三十四条（节选）　生产经营单位应当为在高处、临边、悬崖、陡坡等危险场所作业的从业人员采取专门的防护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf01e52da037_34 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "为在高处、临边、悬崖、陡坡等危险场所作业的从业人员采取专门的防护措施", .duty⟩
theorem rule_bf01e52da037_34 (e : Evidence) :
    review check_bf01e52da037_34 e = outcome check_bf01e52da037_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_34.context = .yes ∧ e.party check_bf01e52da037_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_34.action = .yes ∧ qualification check_bf01e52da037_34 e = .yes :=
  review_iff check_bf01e52da037_34 e
example : tests check_bf01e52da037_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第三十六条（节选）　从业人员有权知悉本单位安全生产状况，对改善本单位安全生产条件提出建议，对本单位安全生产工作中存在的问题提出批评、检举、控告；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf01e52da037_36 : Rule :=
  ⟨"从业人员", "从业人员", "", "知悉本单位安全生产状况，对改善本单位安全生产条件提出建议，对本单位安全生产工作中存在的问题提出批评、检举、控告", .right⟩
theorem rule_bf01e52da037_36 (e : Evidence) :
    review check_bf01e52da037_36 e = outcome check_bf01e52da037_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf01e52da037_36.context = .yes ∧ e.party check_bf01e52da037_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf01e52da037_36.action = .yes ∧ qualification check_bf01e52da037_36 e = .yes :=
  review_iff check_bf01e52da037_36 e
example : tests check_bf01e52da037_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十九条（节选）　宗教团体、宗教院校、宗教活动场所以外的组织和个人，不得以宗教名义组织开展放生活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e73e734fcea9_29 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所以外的组织和个人，", "本分句依上下文确定的适用主体", "", "以宗教名义组织开展放生活动", .ban⟩
theorem rule_e73e734fcea9_29 (e : Evidence) :
    review check_e73e734fcea9_29 e = outcome check_e73e734fcea9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e73e734fcea9_29.context = .yes ∧ e.party check_e73e734fcea9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e73e734fcea9_29.action = .yes ∧ qualification check_e73e734fcea9_29 e = .yes :=
  review_iff check_e73e734fcea9_29 e
example : tests check_e73e734fcea9_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第三十一条（节选）　巡游出租汽车驾驶员不得拒载或者中途终止载客。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78c65d315673_31 : Rule :=
  ⟨"巡游出租汽车驾驶员", "本分句依上下文确定的适用主体", "", "拒载或者中途终止载客", .ban⟩
theorem rule_78c65d315673_31 (e : Evidence) :
    review check_78c65d315673_31 e = outcome check_78c65d315673_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_78c65d315673_31.context = .yes ∧ e.party check_78c65d315673_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78c65d315673_31.action = .yes ∧ qualification check_78c65d315673_31 e = .yes :=
  review_iff check_78c65d315673_31 e
example : tests check_78c65d315673_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第四十五条（节选）　交通行政主管部门和其他相关行政管理部门应当对投诉人的个人信息保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78c65d315673_45 : Rule :=
  ⟨"交通行政主管部门和其他相关行政管理部门", "交通行政主管部门和其他相关行政管理部门", "", "对投诉人的个人信息保密", .duty⟩
theorem rule_78c65d315673_45 (e : Evidence) :
    review check_78c65d315673_45 e = outcome check_78c65d315673_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_78c65d315673_45.context = .yes ∧ e.party check_78c65d315673_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78c65d315673_45.action = .yes ∧ qualification check_78c65d315673_45 e = .yes :=
  review_iff check_78c65d315673_45 e
example : tests check_78c65d315673_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第五十一条（节选）　死鼠应当放入死鼠收集容器。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96bfb17d468d_51 : Rule :=
  ⟨"死鼠", "本分句依上下文确定的适用主体", "", "放入死鼠收集容器", .duty⟩
theorem rule_96bfb17d468d_51 (e : Evidence) :
    review check_96bfb17d468d_51 e = outcome check_96bfb17d468d_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_96bfb17d468d_51.context = .yes ∧ e.party check_96bfb17d468d_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96bfb17d468d_51.action = .yes ∧ qualification check_96bfb17d468d_51 e = .yes :=
  review_iff check_96bfb17d468d_51 e
example : tests check_96bfb17d468d_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十二条（节选）　危险物品的生产、储存、运输、销售、使用等相关单位应当严格执行安全管理制度，并配合政府相关部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_139a36455d9b_22 : Rule :=
  ⟨"危险物品的生产、储存、运输、销售、使用等相关单位", "危险物品的生产、储存、运输、销售、使用等相关单位", "", "严格执行安全管理制度，并配合政府相关部门的监督检查", .duty⟩
theorem rule_139a36455d9b_22 (e : Evidence) :
    review check_139a36455d9b_22 e = outcome check_139a36455d9b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_139a36455d9b_22.context = .yes ∧ e.party check_139a36455d9b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_139a36455d9b_22.action = .yes ∧ qualification check_139a36455d9b_22 e = .yes :=
  review_iff check_139a36455d9b_22 e
example : tests check_139a36455d9b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第十条（节选）　市、区人民政府应当在符合国家、省关于公办幼儿园学位占比要求的基础上，逐步增加我市公办幼儿园学位数量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d783a2744d0_10 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "在符合国家、省关于公办幼儿园学位占比要求的基础上，逐步增加我市公办幼儿园学位数量", .duty⟩
theorem rule_9d783a2744d0_10 (e : Evidence) :
    review check_9d783a2744d0_10 e = outcome check_9d783a2744d0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d783a2744d0_10.context = .yes ∧ e.party check_9d783a2744d0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d783a2744d0_10.action = .yes ∧ qualification check_9d783a2744d0_10 e = .yes :=
  review_iff check_9d783a2744d0_10 e
example : tests check_9d783a2744d0_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十五条（节选）　幼儿园工作人员应当身体健康，取得健康合格证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d783a2744d0_35 : Rule :=
  ⟨"幼儿园工作人员", "幼儿园工作人员", "", "身体健康，取得健康合格证明", .duty⟩
theorem rule_9d783a2744d0_35 (e : Evidence) :
    review check_9d783a2744d0_35 e = outcome check_9d783a2744d0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d783a2744d0_35.context = .yes ∧ e.party check_9d783a2744d0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d783a2744d0_35.action = .yes ∧ qualification check_9d783a2744d0_35 e = .yes :=
  review_iff check_9d783a2744d0_35 e
example : tests check_9d783a2744d0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十二条（节选）　幼儿离开幼儿园三个月以上的，入园前应当进行健康检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d783a2744d0_42 : Rule :=
  ⟨"幼儿离开幼儿园三个月以上的，入园前", "本分句依上下文确定的适用主体", "", "进行健康检查", .duty⟩
theorem rule_9d783a2744d0_42 (e : Evidence) :
    review check_9d783a2744d0_42 e = outcome check_9d783a2744d0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d783a2744d0_42.context = .yes ∧ e.party check_9d783a2744d0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d783a2744d0_42.action = .yes ∧ qualification check_9d783a2744d0_42 e = .yes :=
  review_iff check_9d783a2744d0_42 e
example : tests check_9d783a2744d0_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第二十一条（节选）　市住房城乡建设行政主管部门应当定期进行蚁害调查并及时向社会发布蚁害情况报告，根据备案信息向社会公布本市白蚁防治单位名录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9097eda5949_21 : Rule :=
  ⟨"市住房城乡建设行政主管部门", "市住房城乡建设行政主管部门", "定期", "进行蚁害调查并及时向社会发布蚁害情况报告，根据备案信息向社会公布本市白蚁防治单位名录", .duty⟩
theorem rule_f9097eda5949_21 (e : Evidence) :
    review check_f9097eda5949_21 e = outcome check_f9097eda5949_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9097eda5949_21.context = .yes ∧ e.party check_f9097eda5949_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9097eda5949_21.action = .yes ∧ qualification check_f9097eda5949_21 e = .yes :=
  review_iff check_f9097eda5949_21 e
example : tests check_f9097eda5949_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第二十五条（节选）　因施工造成房屋损害的，建设、施工单位应当予以治理、修复，并依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9097eda5949_25 : Rule :=
  ⟨"因施工造成房屋损害的", "建设、施工单位", "", "予以治理、修复，并依法承担赔偿责任", .duty⟩
theorem rule_f9097eda5949_25 (e : Evidence) :
    review check_f9097eda5949_25 e = outcome check_f9097eda5949_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9097eda5949_25.context = .yes ∧ e.party check_f9097eda5949_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9097eda5949_25.action = .yes ∧ qualification check_f9097eda5949_25 e = .yes :=
  review_iff check_f9097eda5949_25 e
example : tests check_f9097eda5949_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十四条（节选）　建设单位应当组织施工单位、监测单位按照设施保护方案采取保护以及监测措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a15888d3b283_44 : Rule :=
  ⟨"建设单位", "建设单位", "", "组织施工单位、监测单位按照设施保护方案采取保护以及监测措施", .duty⟩
theorem rule_a15888d3b283_44 (e : Evidence) :
    review check_a15888d3b283_44 e = outcome check_a15888d3b283_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_a15888d3b283_44.context = .yes ∧ e.party check_a15888d3b283_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a15888d3b283_44.action = .yes ∧ qualification check_a15888d3b283_44 e = .yes :=
  review_iff check_a15888d3b283_44 e
example : tests check_a15888d3b283_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十七条（节选）　市、区人民政府应当支持民营经济组织开展基础研究和应用研究活动，承担或者参与国家、省、市重大基础研究及技术开发项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74a02a9f1691_17 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "支持民营经济组织开展基础研究和应用研究活动，承担或者参与国家、省、市重大基础研究及技术开发项目", .duty⟩
theorem rule_74a02a9f1691_17 (e : Evidence) :
    review check_74a02a9f1691_17 e = outcome check_74a02a9f1691_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_74a02a9f1691_17.context = .yes ∧ e.party check_74a02a9f1691_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74a02a9f1691_17.action = .yes ∧ qualification check_74a02a9f1691_17 e = .yes :=
  review_iff check_74a02a9f1691_17 e
example : tests check_74a02a9f1691_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第二十二条（节选）　商务部门应当会同有关部门支持民营经济组织利用中国进出口商品交易会、中国国际进口博览会等境内外各种展会资源，为民营经济组织展览展销、商务洽谈、开拓线上展会等提供信息和服务，提高民营经济组织开拓国际市场的积极性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74a02a9f1691_22 : Rule :=
  ⟨"商务部门", "商务部门", "", "会同有关部门支持民营经济组织利用中国进出口商品交易会、中国国际进口博览会等境内外各种展会资源，为民营经济组织展览展销、商务洽谈、开拓线上展会等提供信息和服务，提高民营经济组织开拓国际市场的积极性", .duty⟩
theorem rule_74a02a9f1691_22 (e : Evidence) :
    review check_74a02a9f1691_22 e = outcome check_74a02a9f1691_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_74a02a9f1691_22.context = .yes ∧ e.party check_74a02a9f1691_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74a02a9f1691_22.action = .yes ∧ qualification check_74a02a9f1691_22 e = .yes :=
  review_iff check_74a02a9f1691_22 e
example : tests check_74a02a9f1691_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十一条（节选）　对于涉及国家利益和社会公共利益的数字经济领域重大攻关项目，市人民政府可以通过下达指令性任务等方式，组织关键核心技术攻关。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fd2a85a6232_11 : Rule :=
  ⟨"对于涉及国家利益和社会公共利益的数字经济领域重大攻关项目", "市人民政府", "", "通过下达指令性任务等方式，组织关键核心技术攻关", .choice⟩
theorem rule_7fd2a85a6232_11 (e : Evidence) :
    review check_7fd2a85a6232_11 e = outcome check_7fd2a85a6232_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_11.context = .yes ∧ e.party check_7fd2a85a6232_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_11.action = .yes ∧ qualification check_7fd2a85a6232_11 e = .yes :=
  review_iff check_7fd2a85a6232_11 e
example : tests check_7fd2a85a6232_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十二条（节选）　市科技、工业和信息化、教育、市场监管等部门应当支持科技研发与知识生产数字化转型，建设可共享的科技大数据集和知识图谱服务平台，推动设计、实验、分析、检验、专利申请、成果转化等科技研发全过程数字化，探索数字化条件下的科技创新和知识生产新模式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fd2a85a6232_12 : Rule :=
  ⟨"市科技、工业和信息化、教育、市场监管等部门", "市科技、工业和信息化、教育、市场监管等部门", "", "支持科技研发与知识生产数字化转型，建设可共享的科技大数据集和知识图谱服务平台，推动设计、实验、分析、检验、专利申请、成果转化等科技研发全过程数字化，探索数字化条件下的科技创新和知识生产新模式", .duty⟩
theorem rule_7fd2a85a6232_12 (e : Evidence) :
    review check_7fd2a85a6232_12 e = outcome check_7fd2a85a6232_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_12.context = .yes ∧ e.party check_7fd2a85a6232_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_12.action = .yes ∧ qualification check_7fd2a85a6232_12 e = .yes :=
  review_iff check_7fd2a85a6232_12 e
example : tests check_7fd2a85a6232_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十二条（节选）　市、区人民政府及工业和信息化等部门应当推动汽车、电子信息、生物医药、轨道交通、船舶与海工装备、新能源与节能环保、新材料与精细化工、服装、家居、美妆、食品饮料等传统优势制造业和其他工业领域的数字化转型，鼓励工业生产方式和组织模式创新，提高全要素生产率，实现工业数字化、网络化、智能化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fd2a85a6232_22 : Rule :=
  ⟨"市、区人民政府及工业和信息化等部门", "市、区人民政府及工业和信息化等部门", "", "推动汽车、电子信息、生物医药、轨道交通、船舶与海工装备、新能源与节能环保、新材料与精细化工、服装、家居、美妆、食品饮料等传统优势制造业和其他工业领域的数字化转型，鼓励工业生产方式和组织模式创新，提高全要素生产率，实现工业数字化、网络化、智能化", .duty⟩
theorem rule_7fd2a85a6232_22 (e : Evidence) :
    review check_7fd2a85a6232_22 e = outcome check_7fd2a85a6232_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_22.context = .yes ∧ e.party check_7fd2a85a6232_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_22.action = .yes ∧ qualification check_7fd2a85a6232_22 e = .yes :=
  review_iff check_7fd2a85a6232_22 e
example : tests check_7fd2a85a6232_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十二条（节选）　市、区人民政府及网信、农业农村、工业和信息化等部门应当坚持数字基础设施的城乡一体化规划建设，加强农村宽带通信网、移动互联网、数字电视网和下一代互联网等信息通信网络设施建设；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fd2a85a6232_52 : Rule :=
  ⟨"市、区人民政府及网信、农业农村、工业和信息化等部门", "市、区人民政府及网信、农业农村、工业和信息化等部门", "", "坚持数字基础设施的城乡一体化规划建设，加强农村宽带通信网、移动互联网、数字电视网和下一代互联网等信息通信网络设施建设", .duty⟩
theorem rule_7fd2a85a6232_52 (e : Evidence) :
    review check_7fd2a85a6232_52 e = outcome check_7fd2a85a6232_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_52.context = .yes ∧ e.party check_7fd2a85a6232_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_52.action = .yes ∧ qualification check_7fd2a85a6232_52 e = .yes :=
  review_iff check_7fd2a85a6232_52 e
example : tests check_7fd2a85a6232_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第七十五条（节选）　市、区人民政府及应急管理等部门应当建设应急管理综合平台，建设具备风险感知、监测预警、响应处置等功能的安全生产数字化体系，构建覆盖应急管理事前、事发、事中、事后全链条业务的数字化管理体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fd2a85a6232_75 : Rule :=
  ⟨"市、区人民政府及应急管理等部门", "市、区人民政府及应急管理等部门", "", "建设应急管理综合平台，建设具备风险感知、监测预警、响应处置等功能的安全生产数字化体系，构建覆盖应急管理事前、事发、事中、事后全链条业务的数字化管理体系", .duty⟩
theorem rule_7fd2a85a6232_75 (e : Evidence) :
    review check_7fd2a85a6232_75 e = outcome check_7fd2a85a6232_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_75.context = .yes ∧ e.party check_7fd2a85a6232_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_75.action = .yes ∧ qualification check_7fd2a85a6232_75 e = .yes :=
  review_iff check_7fd2a85a6232_75 e
example : tests check_7fd2a85a6232_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十三条（节选）　旅行社对外公布的团队旅游线路价格，应当包括交通、住宿、餐饮、景点（区）门票、导游（领队）服务费等费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7b9a5611aae_43 : Rule :=
  ⟨"旅行社对外公布的团队旅游线路价格，", "本分句依上下文确定的适用主体", "", "包括交通、住宿、餐饮、景点（区）门票、导游（领队）服务费等费用", .duty⟩
theorem rule_f7b9a5611aae_43 (e : Evidence) :
    review check_f7b9a5611aae_43 e = outcome check_f7b9a5611aae_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7b9a5611aae_43.context = .yes ∧ e.party check_f7b9a5611aae_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7b9a5611aae_43.action = .yes ∧ qualification check_f7b9a5611aae_43 e = .yes :=
  review_iff check_f7b9a5611aae_43 e
example : tests check_f7b9a5611aae_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第八条（节选）　市人民政府应当建立以市场为主导、产学研用深度融合的关键核心技术攻关机制，制定政策推动、支持和引导企业、高等学校、科研机构等重点突破车规级芯片、智能传感器、自动驾驶算法、车载操作系统、车路云一体化等领域关键核心技术。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_892ede9c75cb_8 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "建立以市场为主导、产学研用深度融合的关键核心技术攻关机制，制定政策推动、支持和引导企业、高等学校、科研机构等重点突破车规级芯片、智能传感器、自动驾驶算法、车载操作系统、车路云一体化等领域关键核心技术", .duty⟩
theorem rule_892ede9c75cb_8 (e : Evidence) :
    review check_892ede9c75cb_8 e = outcome check_892ede9c75cb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_892ede9c75cb_8.context = .yes ∧ e.party check_892ede9c75cb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_892ede9c75cb_8.action = .yes ∧ qualification check_892ede9c75cb_8 e = .yes :=
  review_iff check_892ede9c75cb_8 e
example : tests check_892ede9c75cb_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第十七条（节选）　市、区人民政府应当建立未成年人保护工作监测预警和应急反应机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d166b0c88325_17 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "建立未成年人保护工作监测预警和应急反应机制", .duty⟩
theorem rule_d166b0c88325_17 (e : Evidence) :
    review check_d166b0c88325_17 e = outcome check_d166b0c88325_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d166b0c88325_17.context = .yes ∧ e.party check_d166b0c88325_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d166b0c88325_17.action = .yes ∧ qualification check_d166b0c88325_17 e = .yes :=
  review_iff check_d166b0c88325_17 e
example : tests check_d166b0c88325_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十四条（节选）　医疗机构及其医务人员为未成年人实施医疗美容项目前，应当向未成年人及其法定监护人书面告知治疗的适应症、禁忌症、医疗风险等事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d166b0c88325_44 : Rule :=
  ⟨"医疗机构及其医务人员为未成年人实施医疗美容项目前，", "本分句依上下文确定的适用主体", "", "向未成年人及其法定监护人书面告知治疗的适应症、禁忌症、医疗风险等事项", .duty⟩
theorem rule_d166b0c88325_44 (e : Evidence) :
    review check_d166b0c88325_44 e = outcome check_d166b0c88325_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d166b0c88325_44.context = .yes ∧ e.party check_d166b0c88325_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d166b0c88325_44.action = .yes ∧ qualification check_d166b0c88325_44 e = .yes :=
  review_iff check_d166b0c88325_44 e
example : tests check_d166b0c88325_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第二十条（节选）　森林公园内交通设施、游乐设施及危险地段的安全保护设施，应当配备专业技术人员定期检查、保养、维修。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b64f3448075_20 : Rule :=
  ⟨"森林公园内交通设施、游乐设施及危险地段的安全保护设施，", "本分句依上下文确定的适用主体", "", "配备专业技术人员定期检查、保养、维修", .duty⟩
theorem rule_0b64f3448075_20 (e : Evidence) :
    review check_0b64f3448075_20 e = outcome check_0b64f3448075_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b64f3448075_20.context = .yes ∧ e.party check_0b64f3448075_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b64f3448075_20.action = .yes ∧ qualification check_0b64f3448075_20 e = .yes :=
  review_iff check_0b64f3448075_20 e
example : tests check_0b64f3448075_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十二条（节选）　文化、体育、娱乐、交通、购物、饮食、医院等各类公共场所的停车场应当设置残疾人专用机动车的停车位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44d37c6babfb_42 : Rule :=
  ⟨"文化、体育、娱乐、交通、购物、饮食、医院等各类公共场所的停车场", "本分句依上下文确定的适用主体", "", "设置残疾人专用机动车的停车位", .duty⟩
theorem rule_44d37c6babfb_42 (e : Evidence) :
    review check_44d37c6babfb_42 e = outcome check_44d37c6babfb_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d37c6babfb_42.context = .yes ∧ e.party check_44d37c6babfb_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d37c6babfb_42.action = .yes ∧ qualification check_44d37c6babfb_42 e = .yes :=
  review_iff check_44d37c6babfb_42 e
example : tests check_44d37c6babfb_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第十四条（节选）　水面应当保持清洁，无垃圾、粪便、动物尸体以及水生植物等漂浮废物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3b001ac09d2_14 : Rule :=
  ⟨"水面", "本分句依上下文确定的适用主体", "", "保持清洁，无垃圾、粪便、动物尸体以及水生植物等漂浮废物", .duty⟩
theorem rule_d3b001ac09d2_14 (e : Evidence) :
    review check_d3b001ac09d2_14 e = outcome check_d3b001ac09d2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3b001ac09d2_14.context = .yes ∧ e.party check_d3b001ac09d2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3b001ac09d2_14.action = .yes ∧ qualification check_d3b001ac09d2_14 e = .yes :=
  review_iff check_d3b001ac09d2_14 e
example : tests check_d3b001ac09d2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四十条（节选）　流溪河流域内的畜禽养殖场应当配套建设集中式畜禽粪污综合利用设施或者无害化处理设施，对畜禽尸体、粪便、废水等污染物进行无害化处理，实现达标排放，同时采取防渗漏、防流失、防遗撒措施，防止畜禽养殖废水、粪污渗漏、溢流、散落对环境造成污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d74ff28c1361_40 : Rule :=
  ⟨"流溪河流域内的畜禽养殖场", "本分句依上下文确定的适用主体", "", "配套建设集中式畜禽粪污综合利用设施或者无害化处理设施，对畜禽尸体、粪便、废水等污染物进行无害化处理，实现达标排放，同时采取防渗漏、防流失、防遗撒措施，防止畜禽养殖废水、粪污渗漏、溢流、散落对环境造成污染", .duty⟩
theorem rule_d74ff28c1361_40 (e : Evidence) :
    review check_d74ff28c1361_40 e = outcome check_d74ff28c1361_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d74ff28c1361_40.context = .yes ∧ e.party check_d74ff28c1361_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d74ff28c1361_40.action = .yes ∧ qualification check_d74ff28c1361_40 e = .yes :=
  review_iff check_d74ff28c1361_40 e
example : tests check_d74ff28c1361_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十五条（节选）　地下商场与地铁车站合建、连接的，地下商场管理人和地铁经营单位应当签署消防安全管理协议，约定双方的管理区域、管理措施和管理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ed59a425910_15 : Rule :=
  ⟨"地下商场与地铁车站合建、连接的", "地下商场管理人和地铁经营单位", "", "签署消防安全管理协议，约定双方的管理区域、管理措施和管理责任", .duty⟩
theorem rule_6ed59a425910_15 (e : Evidence) :
    review check_6ed59a425910_15 e = outcome check_6ed59a425910_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ed59a425910_15.context = .yes ∧ e.party check_6ed59a425910_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ed59a425910_15.action = .yes ∧ qualification check_6ed59a425910_15 e = .yes :=
  review_iff check_6ed59a425910_15 e
example : tests check_6ed59a425910_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第三十六条（节选）　市场监督管理、住房城乡建设、消防救援等部门和机构应当分别加强生产和流通领域、建设工程领域、使用领域消防产品的监督检查，依法查处相关领域的违法行为，建立健全消防产品质量联合监管和信息共享机制，定期互相通报监督抽检、案件查处等工作情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ed59a425910_36 : Rule :=
  ⟨"市场监督管理、住房城乡建设、消防救援等部门和机构", "市场监督管理、住房城乡建设、消防救援等部门和机构", "分别", "加强生产和流通领域、建设工程领域、使用领域消防产品的监督检查，依法查处相关领域的违法行为，建立健全消防产品质量联合监管和信息共享机制，定期互相通报监督抽检、案件查处等工作情况", .duty⟩
theorem rule_6ed59a425910_36 (e : Evidence) :
    review check_6ed59a425910_36 e = outcome check_6ed59a425910_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ed59a425910_36.context = .yes ∧ e.party check_6ed59a425910_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ed59a425910_36.action = .yes ∧ qualification check_6ed59a425910_36 e = .yes :=
  review_iff check_6ed59a425910_36 e
example : tests check_6ed59a425910_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第二十二条（节选）　因本条规定需要采伐或者移植国家级和省级生态公益林范围内林木的，应当报省林业行政主管部门批准，办理林木采伐许可证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94541b94951b_22 : Rule :=
  ⟨"因本条规定需要采伐或者移植国家级和省级生态公益林范围内林木的，", "本分句依上下文确定的适用主体", "", "报省林业行政主管部门批准，办理林木采伐许可证", .duty⟩
theorem rule_94541b94951b_22 (e : Evidence) :
    review check_94541b94951b_22 e = outcome check_94541b94951b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_94541b94951b_22.context = .yes ∧ e.party check_94541b94951b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94541b94951b_22.action = .yes ∧ qualification check_94541b94951b_22 e = .yes :=
  review_iff check_94541b94951b_22 e
example : tests check_94541b94951b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第十条（节选）　负有生态环境保护监督管理职责的部门应当加强生态环境保护宣传教育，普及生态环境保护知识，倡导绿色生产生活方式，引导单位和个人参与生态文明建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_369481497de3_10 : Rule :=
  ⟨"负有生态环境保护监督管理职责的部门", "负有生态环境保护监督管理职责的部门", "", "加强生态环境保护宣传教育，普及生态环境保护知识，倡导绿色生产生活方式，引导单位和个人参与生态文明建设", .duty⟩
theorem rule_369481497de3_10 (e : Evidence) :
    review check_369481497de3_10 e = outcome check_369481497de3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_369481497de3_10.context = .yes ∧ e.party check_369481497de3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_369481497de3_10.action = .yes ∧ qualification check_369481497de3_10 e = .yes :=
  review_iff check_369481497de3_10 e
example : tests check_369481497de3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第十八条（节选）　城市开发建设应当依法同步规划、建设污水处理设施、垃圾转运和处理设施、医疗废物集中处理设施以及其他危险废物集中处理设施等生态环境保护基础设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_369481497de3_18 : Rule :=
  ⟨"城市开发建设", "城市开发建设", "依法", "同步规划、建设污水处理设施、垃圾转运和处理设施、医疗废物集中处理设施以及其他危险废物集中处理设施等生态环境保护基础设施", .duty⟩
theorem rule_369481497de3_18 (e : Evidence) :
    review check_369481497de3_18 e = outcome check_369481497de3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_369481497de3_18.context = .yes ∧ e.party check_369481497de3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_369481497de3_18.action = .yes ∧ qualification check_369481497de3_18 e = .yes :=
  review_iff check_369481497de3_18 e
example : tests check_369481497de3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第二十四条（节选）　运输生猪产品的车辆的车厢外应当有生猪产品运输车的明显标示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03f283a6cda7_24 : Rule :=
  ⟨"运输生猪产品的车辆的车厢外", "本分句依上下文确定的适用主体", "", "有生猪产品运输车的明显标示", .duty⟩
theorem rule_03f283a6cda7_24 (e : Evidence) :
    review check_03f283a6cda7_24 e = outcome check_03f283a6cda7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f283a6cda7_24.context = .yes ∧ e.party check_03f283a6cda7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f283a6cda7_24.action = .yes ∧ qualification check_03f283a6cda7_24 e = .yes :=
  review_iff check_03f283a6cda7_24 e
example : tests check_03f283a6cda7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第三十三条（节选）　受理举报或者投诉的部门及其工作人员应当为举报人或者投诉人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03f283a6cda7_33 : Rule :=
  ⟨"受理举报或者投诉的部门及其工作人员", "受理举报或者投诉的部门及其工作人员", "", "为举报人或者投诉人保密", .duty⟩
theorem rule_03f283a6cda7_33 (e : Evidence) :
    review check_03f283a6cda7_33 e = outcome check_03f283a6cda7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f283a6cda7_33.context = .yes ∧ e.party check_03f283a6cda7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f283a6cda7_33.action = .yes ∧ qualification check_03f283a6cda7_33 e = .yes :=
  review_iff check_03f283a6cda7_33 e
example : tests check_03f283a6cda7_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第十六条（节选）　电动自行车登记被依法撤销的，公安机关交通管理部门应当办理注销登记，并公告号牌、行驶证作废。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d4de3aad202_16 : Rule :=
  ⟨"电动自行车登记被依法撤销的", "公安机关交通管理部门", "", "办理注销登记，并公告号牌、行驶证作废", .duty⟩
theorem rule_4d4de3aad202_16 (e : Evidence) :
    review check_4d4de3aad202_16 e = outcome check_4d4de3aad202_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d4de3aad202_16.context = .yes ∧ e.party check_4d4de3aad202_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d4de3aad202_16.action = .yes ∧ qualification check_4d4de3aad202_16 e = .yes :=
  review_iff check_4d4de3aad202_16 e
example : tests check_4d4de3aad202_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第三十条（节选）　电动自行车有三次以上道路交通违法行为记录，所有人、驾驶人经公安机关交通管理部门依法通知后拒不接受处理的，公安机关交通管理部门可以扣留车辆。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d4de3aad202_30 : Rule :=
  ⟨"电动自行车有三次以上道路交通违法行为记录，所有人、驾驶人经公安机关交通管理部门依法通知后拒不接受处理的", "公安机关交通管理部门", "", "扣留车辆", .choice⟩
theorem rule_4d4de3aad202_30 (e : Evidence) :
    review check_4d4de3aad202_30 e = outcome check_4d4de3aad202_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d4de3aad202_30.context = .yes ∧ e.party check_4d4de3aad202_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d4de3aad202_30.action = .yes ∧ qualification check_4d4de3aad202_30 e = .yes :=
  review_iff check_4d4de3aad202_30 e
example : tests check_4d4de3aad202_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第十条（节选）　在白云山风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案应当报市林业主管部门核准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3eb914793bf4_10 : Rule :=
  ⟨"在白云山风景名胜区内修建缆车、索道等重大建设工程", "项目的选址方案", "", "报市林业主管部门核准", .duty⟩
theorem rule_3eb914793bf4_10 (e : Evidence) :
    review check_3eb914793bf4_10 e = outcome check_3eb914793bf4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb914793bf4_10.context = .yes ∧ e.party check_3eb914793bf4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb914793bf4_10.action = .yes ∧ qualification check_3eb914793bf4_10 e = .yes :=
  review_iff check_3eb914793bf4_10 e
example : tests check_3eb914793bf4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第五条（节选）　发展改革、教育、公安、民政、人力资源和社会保障、规划和自然资源、生态环境、住房城乡建设、交通运输、卫生健康、市场监督管理、医疗保障、地方金融管理、城市管理综合执法、信访等部门应当在各自职责范围内，做好矛盾纠纷预防和化解工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebb6bed89426_5 : Rule :=
  ⟨"发展改革、教育、公安、民政、人力资源和社会保障、规划和自然资源、生态环境、住房城乡建设、交通运输、卫生健康、市场监督管理、医疗保障、地方金融管理、城市管理综合执法、信访等部门", "发展改革、教育、公安、民政、人力资源和社会保障、规划和自然资源、生态环境、住房城乡建设、交通运输、卫生健康、市场监督管理、医疗保障、地方金融管理、城市管理综合执法、信访等部门", "", "在各自职责范围内，做好矛盾纠纷预防和化解工作", .duty⟩
theorem rule_ebb6bed89426_5 (e : Evidence) :
    review check_ebb6bed89426_5 e = outcome check_ebb6bed89426_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb6bed89426_5.context = .yes ∧ e.party check_ebb6bed89426_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb6bed89426_5.action = .yes ∧ qualification check_ebb6bed89426_5 e = .yes :=
  review_iff check_ebb6bed89426_5 e
example : tests check_ebb6bed89426_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十条（节选）　市社会保险行政主管部门组织拟订本市社会医疗保险政策、规章时，应当征求社会医疗保险公众咨询监督委员会的意见，采纳其提出的合理意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c44b958f285e_10 : Rule :=
  ⟨"市社会保险行政主管部门组织拟订本市社会医疗保险政策、规章时，", "本分句依上下文确定的适用主体", "", "征求社会医疗保险公众咨询监督委员会的意见，采纳其提出的合理意见", .duty⟩
theorem rule_c44b958f285e_10 (e : Evidence) :
    review check_c44b958f285e_10 e = outcome check_c44b958f285e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_10.context = .yes ∧ e.party check_c44b958f285e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_10.action = .yes ∧ qualification check_c44b958f285e_10 e = .yes :=
  review_iff check_c44b958f285e_10 e
example : tests check_c44b958f285e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十一条（节选）　本市职工应当参加本市职工社会医疗保险，享受相应的职工社会医疗保险待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c44b958f285e_11 : Rule :=
  ⟨"本市职工", "本分句依上下文确定的适用主体", "", "参加本市职工社会医疗保险，享受相应的职工社会医疗保险待遇", .duty⟩
theorem rule_c44b958f285e_11 (e : Evidence) :
    review check_c44b958f285e_11 e = outcome check_c44b958f285e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_11.context = .yes ∧ e.party check_c44b958f285e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_11.action = .yes ∧ qualification check_c44b958f285e_11 e = .yes :=
  review_iff check_c44b958f285e_11 e
example : tests check_c44b958f285e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第二十八条（节选）　失业人员在本市按月领取失业保险金期间参加本市职工社会医疗保险，应当缴纳的社会医疗保险费从失业保险基金中支付。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c44b958f285e_28 : Rule :=
  ⟨"失业人员在本市按月领取失业保险金期间参加本市职工社会医疗保险，", "本分句依上下文确定的适用主体", "", "缴纳的社会医疗保险费从失业保险基金中支付", .duty⟩
theorem rule_c44b958f285e_28 (e : Evidence) :
    review check_c44b958f285e_28 e = outcome check_c44b958f285e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_28.context = .yes ∧ e.party check_c44b958f285e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_28.action = .yes ∧ qualification check_c44b958f285e_28 e = .yes :=
  review_iff check_c44b958f285e_28 e
example : tests check_c44b958f285e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第三十四条（节选）　市社会保险行政主管部门应当会同市卫生、食品药品行政管理部门，根据国家和省有关规定制定定点医疗机构和定点零售药店的具体条件和规程并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c44b958f285e_34 : Rule :=
  ⟨"市社会保险行政主管部门", "市社会保险行政主管部门", "", "会同市卫生、食品药品行政管理部门，根据国家和省有关规定制定定点医疗机构和定点零售药店的具体条件和规程并向社会公布", .duty⟩
theorem rule_c44b958f285e_34 (e : Evidence) :
    review check_c44b958f285e_34 e = outcome check_c44b958f285e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c44b958f285e_34.context = .yes ∧ e.party check_c44b958f285e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c44b958f285e_34.action = .yes ∧ qualification check_c44b958f285e_34 e = .yes :=
  review_iff check_c44b958f285e_34 e
example : tests check_c44b958f285e_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第四条（节选）　社会工作服务应当以助人自助为宗旨，遵循平等尊重、知情同意和信息保密的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b7cfa451e48_4 : Rule :=
  ⟨"社会工作服务", "社会工作服务", "", "以助人自助为宗旨，遵循平等尊重、知情同意和信息保密的原则", .duty⟩
theorem rule_6b7cfa451e48_4 (e : Evidence) :
    review check_6b7cfa451e48_4 e = outcome check_6b7cfa451e48_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b7cfa451e48_4.context = .yes ∧ e.party check_6b7cfa451e48_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b7cfa451e48_4.action = .yes ∧ qualification check_6b7cfa451e48_4 e = .yes :=
  review_iff check_6b7cfa451e48_4 e
example : tests check_6b7cfa451e48_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十八条（节选）　社会工作服务的购买方应当为社会工作服务机构和社会工作者开展专业调研、需求评估、困难救助、个案服务、社会问题预防、突发事件处置等活动提供相应的支持和协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b7cfa451e48_38 : Rule :=
  ⟨"社会工作服务的购买方", "本分句依上下文确定的适用主体", "", "为社会工作服务机构和社会工作者开展专业调研、需求评估、困难救助、个案服务、社会问题预防、突发事件处置等活动提供相应的支持和协助", .duty⟩
theorem rule_6b7cfa451e48_38 (e : Evidence) :
    review check_6b7cfa451e48_38 e = outcome check_6b7cfa451e48_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b7cfa451e48_38.context = .yes ∧ e.party check_6b7cfa451e48_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b7cfa451e48_38.action = .yes ∧ qualification check_6b7cfa451e48_38 e = .yes :=
  review_iff check_6b7cfa451e48_38 e
example : tests check_6b7cfa451e48_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第九条（节选）　城市管理部门在整治流动商贩中发现销售野生动物及其制品的，应当及时移交林业、农业农村行政管理部门处理，并协助对查扣的野生动物尸骸及其制品进行无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3a5b581ffc8d_9 : Rule :=
  ⟨"城市管理部门在整治流动商贩中发现销售野生动物及其制品的，", "本分句依上下文确定的适用主体", "及时", "移交林业、农业农村行政管理部门处理，并协助对查扣的野生动物尸骸及其制品进行无害化处理", .duty⟩
theorem rule_3a5b581ffc8d_9 (e : Evidence) :
    review check_3a5b581ffc8d_9 e = outcome check_3a5b581ffc8d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a5b581ffc8d_9.context = .yes ∧ e.party check_3a5b581ffc8d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a5b581ffc8d_9.action = .yes ∧ qualification check_3a5b581ffc8d_9 e = .yes :=
  review_iff check_3a5b581ffc8d_9 e
example : tests check_3a5b581ffc8d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十三条（节选）　高等学校、科研机构和科普类社会组织应当将科普工作纳入各自的发展规划、工作计划和考核体系，组织科普工作者和教师结合本职工作开展科普作品创作、科普研究，开发科普资源，及时向公众传播最新科研成果，面向重点人群开展各种科普活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b067e99f7ea_13 : Rule :=
  ⟨"高等学校、科研机构和科普类社会组织", "高等学校、科研机构和科普类社会组织", "", "将科普工作纳入各自的发展规划、工作计划和考核体系，组织科普工作者和教师结合本职工作开展科普作品创作、科普研究，开发科普资源，及时向公众传播最新科研成果，面向重点人群开展各种科普活动", .duty⟩
theorem rule_4b067e99f7ea_13 (e : Evidence) :
    review check_4b067e99f7ea_13 e = outcome check_4b067e99f7ea_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b067e99f7ea_13.context = .yes ∧ e.party check_4b067e99f7ea_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b067e99f7ea_13.action = .yes ∧ qualification check_4b067e99f7ea_13 e = .yes :=
  review_iff check_4b067e99f7ea_13 e
example : tests check_4b067e99f7ea_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十四条（节选）　政府投资兴办的图书馆、博物馆、地方志馆、文化馆、文化宫、青少年宫、儿童活动中心、老年活动中心、医疗机构等单位，应当根据自身特点，面向公众开展科普宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b067e99f7ea_14 : Rule :=
  ⟨"政府投资兴办的图书馆、博物馆、地方志馆、文化馆、文化宫、青少年宫、儿童活动中心、老年活动中心、医疗机构等单位，", "本分句依上下文确定的适用主体", "", "根据自身特点，面向公众开展科普宣传", .duty⟩
theorem rule_4b067e99f7ea_14 (e : Evidence) :
    review check_4b067e99f7ea_14 e = outcome check_4b067e99f7ea_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b067e99f7ea_14.context = .yes ∧ e.party check_4b067e99f7ea_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b067e99f7ea_14.action = .yes ∧ qualification check_4b067e99f7ea_14 e = .yes :=
  review_iff check_4b067e99f7ea_14 e
example : tests check_4b067e99f7ea_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第十六条（节选）　市、区人民政府应当统筹规划科技创新平台建设与发展，加大对核心科技创新平台建设的支持力度，积极争取国家重大科技创新平台落地本市，将符合条件的科技创新平台优先列入年度重点项目建设计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff3556877d73_16 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "统筹规划科技创新平台建设与发展，加大对核心科技创新平台建设的支持力度，积极争取国家重大科技创新平台落地本市，将符合条件的科技创新平台优先列入年度重点项目建设计划", .duty⟩
theorem rule_ff3556877d73_16 (e : Evidence) :
    review check_ff3556877d73_16 e = outcome check_ff3556877d73_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff3556877d73_16.context = .yes ∧ e.party check_ff3556877d73_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff3556877d73_16.action = .yes ∧ qualification check_ff3556877d73_16 e = .yes :=
  review_iff check_ff3556877d73_16 e
example : tests check_ff3556877d73_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十四条（节选）　本市应当积极参与国家“一带一路”科技创新行动计划，全面发挥科技创新合作对共建“一带一路”的先导作用，打造发展理念相通、要素流动畅通、科技设施联通、创新链条融通、人员交流顺通的创新共同体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff3556877d73_64 : Rule :=
  ⟨"本市", "本分句依上下文确定的适用主体", "", "积极参与国家“一带一路”科技创新行动计划，全面发挥科技创新合作对共建“一带一路”的先导作用，打造发展理念相通、要素流动畅通、科技设施联通、创新链条融通、人员交流顺通的创新共同体", .duty⟩
theorem rule_ff3556877d73_64 (e : Evidence) :
    review check_ff3556877d73_64 e = outcome check_ff3556877d73_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff3556877d73_64.context = .yes ∧ e.party check_ff3556877d73_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff3556877d73_64.action = .yes ∧ qualification check_ff3556877d73_64 e = .yes :=
  review_iff check_ff3556877d73_64 e
example : tests check_ff3556877d73_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七十八条（节选）　教育行政管理部门应当推动中小学校加强科学素质教育，建立激发科学思考、启发科学发现、引发科学探索的启智型基础教育导向。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff3556877d73_78 : Rule :=
  ⟨"教育行政管理部门", "教育行政管理部门", "", "推动中小学校加强科学素质教育，建立激发科学思考、启发科学发现、引发科学探索的启智型基础教育导向", .duty⟩
theorem rule_ff3556877d73_78 (e : Evidence) :
    review check_ff3556877d73_78 e = outcome check_ff3556877d73_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff3556877d73_78.context = .yes ∧ e.party check_ff3556877d73_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff3556877d73_78.action = .yes ∧ qualification check_ff3556877d73_78 e = .yes :=
  review_iff check_ff3556877d73_78 e
example : tests check_ff3556877d73_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文节选
第九条（节选）　广播、电视、报刊、网络媒体等新闻媒体应当采取多种形式开展合法科学放生知识的公益宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6e6f504ab947_9 : Rule :=
  ⟨"广播、电视、报刊、网络媒体等新闻媒体", "本分句依上下文确定的适用主体", "", "采取多种形式开展合法科学放生知识的公益宣传", .duty⟩
theorem rule_6e6f504ab947_9 (e : Evidence) :
    review check_6e6f504ab947_9 e = outcome check_6e6f504ab947_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e6f504ab947_9.context = .yes ∧ e.party check_6e6f504ab947_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e6f504ab947_9.action = .yes ∧ qualification check_6e6f504ab947_9 e = .yes :=
  review_iff check_6e6f504ab947_9 e
example : tests check_6e6f504ab947_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第二十一条（节选）　自行车、残疾人机动轮椅车以及允许上道路行驶区域内的人力三轮车未停放在非机动车停放点，影响其他车辆和行人通行且驾驶人不在现场的，公安机关交通管理部门可以会同城市管理和综合执法行政管理部门对现场予以清理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_670724c0a563_21 : Rule :=
  ⟨"自行车、残疾人机动轮椅车以及允许上道路行驶区域内的人力三轮车未停放在非机动车停放点，影响其他车辆和行人通行且驾驶人不在现场的", "公安机关交通管理部门", "", "会同城市管理和综合执法行政管理部门对现场予以清理", .choice⟩
theorem rule_670724c0a563_21 (e : Evidence) :
    review check_670724c0a563_21 e = outcome check_670724c0a563_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_670724c0a563_21.context = .yes ∧ e.party check_670724c0a563_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_670724c0a563_21.action = .yes ∧ qualification check_670724c0a563_21 e = .yes :=
  review_iff check_670724c0a563_21 e
example : tests check_670724c0a563_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第四条（节选）　预防职务犯罪工作应当坚持教育、制度、监督并重的原则，构建内部预防、专门预防和社会预防相结合的预防体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5f65e098446_4 : Rule :=
  ⟨"预防职务犯罪工作", "预防职务犯罪工作", "", "坚持教育、制度、监督并重的原则，构建内部预防、专门预防和社会预防相结合的预防体系", .duty⟩
theorem rule_d5f65e098446_4 (e : Evidence) :
    review check_d5f65e098446_4 e = outcome check_d5f65e098446_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5f65e098446_4.context = .yes ∧ e.party check_d5f65e098446_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5f65e098446_4.action = .yes ∧ qualification check_d5f65e098446_4 e = .yes :=
  review_iff check_d5f65e098446_4 e
example : tests check_d5f65e098446_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第五条（节选）　预防职务犯罪工作应当保障公民、法人和其他组织的民主监督权利以及新闻媒体的舆论监督权利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5f65e098446_5 : Rule :=
  ⟨"预防职务犯罪工作", "预防职务犯罪工作", "", "保障公民、法人和其他组织的民主监督权利以及新闻媒体的舆论监督权利", .duty⟩
theorem rule_d5f65e098446_5 (e : Evidence) :
    review check_d5f65e098446_5 e = outcome check_d5f65e098446_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5f65e098446_5.context = .yes ∧ e.party check_d5f65e098446_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5f65e098446_5.action = .yes ∧ qualification check_d5f65e098446_5 e = .yes :=
  review_iff check_d5f65e098446_5 e
example : tests check_d5f65e098446_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第十八条（节选）　市生态环境主管部门应当会同水务行政管理部门、相关区人民政府，定期开展饮用水水源地周边环境安全隐患排查和饮用水水源地环境风险调查评估，建立饮用水水源污染风险源名录，实行动态分类管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f6dbab5c7fe_18 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "", "会同水务行政管理部门、相关区人民政府，定期开展饮用水水源地周边环境安全隐患排查和饮用水水源地环境风险调查评估，建立饮用水水源污染风险源名录，实行动态分类管理", .duty⟩
theorem rule_3f6dbab5c7fe_18 (e : Evidence) :
    review check_3f6dbab5c7fe_18 e = outcome check_3f6dbab5c7fe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f6dbab5c7fe_18.context = .yes ∧ e.party check_3f6dbab5c7fe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f6dbab5c7fe_18.action = .yes ∧ qualification check_3f6dbab5c7fe_18 e = .yes :=
  review_iff check_3f6dbab5c7fe_18 e
example : tests check_3f6dbab5c7fe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十条（节选）　管委会应当加强知识产权协同保护，优化知识产权保险业务，建立健全知识产权维权服务体系和纠纷解决机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fcb849798720_20 : Rule :=
  ⟨"管委会", "本分句依上下文确定的适用主体", "", "加强知识产权协同保护，优化知识产权保险业务，建立健全知识产权维权服务体系和纠纷解决机制", .duty⟩
theorem rule_fcb849798720_20 (e : Evidence) :
    review check_fcb849798720_20 e = outcome check_fcb849798720_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcb849798720_20.context = .yes ∧ e.party check_fcb849798720_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcb849798720_20.action = .yes ∧ qualification check_fcb849798720_20 e = .yes :=
  review_iff check_fcb849798720_20 e
example : tests check_fcb849798720_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十九条（节选）　市人力资源社会保障部门应当支持开发区内符合条件的大型企业、高等学校、科研机构、新型研发机构等用人单位开展职称自主评审。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fcb849798720_29 : Rule :=
  ⟨"市人力资源社会保障部门", "市人力资源社会保障部门", "", "支持开发区内符合条件的大型企业、高等学校、科研机构、新型研发机构等用人单位开展职称自主评审", .duty⟩
theorem rule_fcb849798720_29 (e : Evidence) :
    review check_fcb849798720_29 e = outcome check_fcb849798720_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcb849798720_29.context = .yes ∧ e.party check_fcb849798720_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcb849798720_29.action = .yes ∧ qualification check_fcb849798720_29 e = .yes :=
  review_iff check_fcb849798720_29 e
example : tests check_fcb849798720_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
