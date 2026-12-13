import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，对标国际高标准市场规则体系，以市场主体需求为导向，以政府职能转变为核心，创新体制机制，优化政务服务，强化公正监管，完善法治保障，打造“到泰州、泰周到”营商环境品牌，为各类市场主体投资兴业营造稳定、公平、透明、可预期的发展环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b18b82cdcd80_3 : Rule :=
  ⟨"优化营商环境", "本分句依上下文确定的适用主体", "", "坚持市场化、法治化、国际化原则，对标国际高标准市场规则体系，以市场主体需求为导向，以政府职能转变为核心，创新体制机制，优化政务服务，强化公正监管，完善法治保障，打造“到泰州、泰周到”营商环境品牌，为各类市场主体投资兴业营造稳定、公平、透明、可预期的发展环境", .duty⟩
theorem rule_b18b82cdcd80_3 (e : Evidence) :
    review check_b18b82cdcd80_3 e = outcome check_b18b82cdcd80_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18b82cdcd80_3.context = .yes ∧ e.party check_b18b82cdcd80_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18b82cdcd80_3.action = .yes ∧ qualification check_b18b82cdcd80_3 e = .yes :=
  review_iff check_b18b82cdcd80_3 e
example : tests check_b18b82cdcd80_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第二十四条（节选）　建立政务服务中心进驻事项负面清单制度，除受场地限制或者涉及国家秘密等情形外，各类政务服务事项一般应当纳入政务服务中心集中办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b18b82cdcd80_24 : Rule :=
  ⟨"建立政务服务中心进驻事项负面清单制度，除受场地限制或者涉及国家秘密等情形外，各类政务服务事项一般", "本分句依上下文确定的适用主体", "", "纳入政务服务中心集中办理", .duty⟩
theorem rule_b18b82cdcd80_24 (e : Evidence) :
    review check_b18b82cdcd80_24 e = outcome check_b18b82cdcd80_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18b82cdcd80_24.context = .yes ∧ e.party check_b18b82cdcd80_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18b82cdcd80_24.action = .yes ∧ qualification check_b18b82cdcd80_24 e = .yes :=
  review_iff check_b18b82cdcd80_24 e
example : tests check_b18b82cdcd80_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第三十九条（节选）　市、县级市（区）人民政府应当持续改善大气、水、土壤等生态环境质量，加强自然资源保护和生物多样性保护，统筹推进长江、湿地等自然生态安全保护，推动生态优势转化为发展优势，提升生态环境竞争力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b18b82cdcd80_39 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "持续改善大气、水、土壤等生态环境质量，加强自然资源保护和生物多样性保护，统筹推进长江、湿地等自然生态安全保护，推动生态优势转化为发展优势，提升生态环境竞争力", .duty⟩
theorem rule_b18b82cdcd80_39 (e : Evidence) :
    review check_b18b82cdcd80_39 e = outcome check_b18b82cdcd80_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18b82cdcd80_39.context = .yes ∧ e.party check_b18b82cdcd80_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18b82cdcd80_39.action = .yes ∧ qualification check_b18b82cdcd80_39 e = .yes :=
  review_iff check_b18b82cdcd80_39 e
example : tests check_b18b82cdcd80_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十七条（节选）　推行“双随机、一公开”监管，除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域、安全生产监管需要外，市场监管领域的行政执法检查应当通过随机抽取检查对象，随机选派执法检查人员的方式进行，并及时向社会公开抽查事项以及查处结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b18b82cdcd80_47 : Rule :=
  ⟨"推行“双随机、一公开”监管，除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域、安全生产监管需要外，市场监管领域的行政执法检查", "本分句依上下文确定的适用主体", "", "通过随机抽取检查对象，随机选派执法检查人员的方式进行，并及时向社会公开抽查事项以及查处结果", .duty⟩
theorem rule_b18b82cdcd80_47 (e : Evidence) :
    review check_b18b82cdcd80_47 e = outcome check_b18b82cdcd80_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_b18b82cdcd80_47.context = .yes ∧ e.party check_b18b82cdcd80_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b18b82cdcd80_47.action = .yes ∧ qualification check_b18b82cdcd80_47 e = .yes :=
  review_iff check_b18b82cdcd80_47 e
example : tests check_b18b82cdcd80_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十七条（节选）　有关主管部门应当建立住宅小区违法行为投诉登记制度，并在住宅物业管理区域内显著位置公布联系人姓名和联系方式，依法处理住宅物业管理区域内的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c919c7221288_47 : Rule :=
  ⟨"有关主管部门", "有关主管部门", "", "建立住宅小区违法行为投诉登记制度，并在住宅物业管理区域内显著位置公布联系人姓名和联系方式，依法处理住宅物业管理区域内的违法行为", .duty⟩
theorem rule_c919c7221288_47 (e : Evidence) :
    review check_c919c7221288_47 e = outcome check_c919c7221288_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_c919c7221288_47.context = .yes ∧ e.party check_c919c7221288_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c919c7221288_47.action = .yes ∧ qualification check_c919c7221288_47 e = .yes :=
  review_iff check_c919c7221288_47 e
example : tests check_c919c7221288_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第二十条（节选）　水产养殖户在养殖生产过程中不得使用农药进行清塘。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffefa8f52340_20 : Rule :=
  ⟨"水产养殖户在养殖生产过程中", "本分句依上下文确定的适用主体", "", "使用农药进行清塘", .ban⟩
theorem rule_ffefa8f52340_20 (e : Evidence) :
    review check_ffefa8f52340_20 e = outcome check_ffefa8f52340_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffefa8f52340_20.context = .yes ∧ e.party check_ffefa8f52340_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffefa8f52340_20.action = .yes ∧ qualification check_ffefa8f52340_20 e = .yes :=
  review_iff check_ffefa8f52340_20 e
example : tests check_ffefa8f52340_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第六条（节选）　在城市快速路进行养护、维修、绿化、清扫、保洁等作业时，应当避开交通流量高峰期，加强匝道等特殊路段的预警提示，保障城市快速路安全、畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dec30e61c4c_6 : Rule :=
  ⟨"在城市快速路进行养护、维修、绿化、清扫、保洁等作业时，", "本分句依上下文确定的适用主体", "", "避开交通流量高峰期，加强匝道等特殊路段的预警提示，保障城市快速路安全、畅通", .duty⟩
theorem rule_1dec30e61c4c_6 (e : Evidence) :
    review check_1dec30e61c4c_6 e = outcome check_1dec30e61c4c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dec30e61c4c_6.context = .yes ∧ e.party check_1dec30e61c4c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dec30e61c4c_6.action = .yes ∧ qualification check_1dec30e61c4c_6 e = .yes :=
  review_iff check_1dec30e61c4c_6 e
example : tests check_1dec30e61c4c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第五条（节选）　教育、公安、民政、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、文化广电和旅游、卫生健康、市场监督管理等主管部门，具有管理公共事务职能的组织和工会、共青团、妇联等人民团体应当按照各自职责，共同做好文明行为规范与倡导工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d81e3b84bb66_5 : Rule :=
  ⟨"教育、公安、民政、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、文化广电和旅游、卫生健康、市场监督管理等主管部门，具有管理公共事务职能的组织和工会、共青团、妇联等人民团体", "本分句依上下文确定的适用主体", "", "按照各自职责，共同做好文明行为规范与倡导工作", .duty⟩
theorem rule_d81e3b84bb66_5 (e : Evidence) :
    review check_d81e3b84bb66_5 e = outcome check_d81e3b84bb66_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d81e3b84bb66_5.context = .yes ∧ e.party check_d81e3b84bb66_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d81e3b84bb66_5.action = .yes ∧ qualification check_d81e3b84bb66_5 e = .yes :=
  review_iff check_d81e3b84bb66_5 e
example : tests check_d81e3b84bb66_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十三条（节选）　机场、车站、大型商场、医疗机构、旅游景区景点等人员密集的公共场所和女职工较多的单位，应当按照规定和标准设置母婴室，并配备相应的设施，为哺乳提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d81e3b84bb66_33 : Rule :=
  ⟨"机场、车站、大型商场、医疗机构、旅游景区景点等人员密集的公共场所和女职工较多的单位，", "本分句依上下文确定的适用主体", "", "按照规定和标准设置母婴室，并配备相应的设施，为哺乳提供便利", .duty⟩
theorem rule_d81e3b84bb66_33 (e : Evidence) :
    review check_d81e3b84bb66_33 e = outcome check_d81e3b84bb66_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d81e3b84bb66_33.context = .yes ∧ e.party check_d81e3b84bb66_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d81e3b84bb66_33.action = .yes ∧ qualification check_d81e3b84bb66_33 e = .yes :=
  review_iff check_d81e3b84bb66_33 e
example : tests check_d81e3b84bb66_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第十一条（节选）　物业服务企业对占用、堵塞、封闭疏散通道、安全出口、消防车通道和消防车登高操作场地等消防安全违法行为，应当予以劝阻、制止；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4aaa91f4290a_11 : Rule :=
  ⟨"物业服务企业对占用、堵塞、封闭疏散通道、安全出口、消防车通道和消防车登高操作场地等消防安全违法行为，", "本分句依上下文确定的适用主体", "", "予以劝阻、制止", .duty⟩
theorem rule_4aaa91f4290a_11 (e : Evidence) :
    review check_4aaa91f4290a_11 e = outcome check_4aaa91f4290a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4aaa91f4290a_11.context = .yes ∧ e.party check_4aaa91f4290a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4aaa91f4290a_11.action = .yes ∧ qualification check_4aaa91f4290a_11 e = .yes :=
  review_iff check_4aaa91f4290a_11 e
example : tests check_4aaa91f4290a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第七条（节选）　市、县级市（区）人民政府应当建立健全应急献血保障机制，制定应急预案，保障应急用血需要；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75d69d44958f_7 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "建立健全应急献血保障机制，制定应急预案，保障应急用血需要", .duty⟩
theorem rule_75d69d44958f_7 (e : Evidence) :
    review check_75d69d44958f_7 e = outcome check_75d69d44958f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d69d44958f_7.context = .yes ∧ e.party check_75d69d44958f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d69d44958f_7.action = .yes ∧ qualification check_75d69d44958f_7 e = .yes :=
  review_iff check_75d69d44958f_7 e
example : tests check_75d69d44958f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第十五条（节选）　血站应当按照注册登记的地址、项目、内容、范围，开展采供血业务，并为无偿献血者提供各种安全、卫生、便利的条件和优质的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75d69d44958f_15 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "按照注册登记的地址、项目、内容、范围，开展采供血业务，并为无偿献血者提供各种安全、卫生、便利的条件和优质的服务", .duty⟩
theorem rule_75d69d44958f_15 (e : Evidence) :
    review check_75d69d44958f_15 e = outcome check_75d69d44958f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d69d44958f_15.context = .yes ∧ e.party check_75d69d44958f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d69d44958f_15.action = .yes ∧ qualification check_75d69d44958f_15 e = .yes :=
  review_iff check_75d69d44958f_15 e
example : tests check_75d69d44958f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十二条（节选）　献血者献血后，血站应当向献血者颁发《无偿献血证》，并发放献血纪念品或者给予适当补贴。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75d69d44958f_22 : Rule :=
  ⟨"献血者献血后，血站", "本分句依上下文确定的适用主体", "", "向献血者颁发《无偿献血证》，并发放献血纪念品或者给予适当补贴", .duty⟩
theorem rule_75d69d44958f_22 (e : Evidence) :
    review check_75d69d44958f_22 e = outcome check_75d69d44958f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d69d44958f_22.context = .yes ∧ e.party check_75d69d44958f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d69d44958f_22.action = .yes ∧ qualification check_75d69d44958f_22 e = .yes :=
  review_iff check_75d69d44958f_22 e
example : tests check_75d69d44958f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第二十一条（节选）　建设单位应当履行电力设施保护安全责任，监督施工单位遵守电力设施保护规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60f694c8ea35_21 : Rule :=
  ⟨"建设单位", "建设单位", "", "履行电力设施保护安全责任，监督施工单位遵守电力设施保护规定", .duty⟩
theorem rule_60f694c8ea35_21 (e : Evidence) :
    review check_60f694c8ea35_21 e = outcome check_60f694c8ea35_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_60f694c8ea35_21.context = .yes ∧ e.party check_60f694c8ea35_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60f694c8ea35_21.action = .yes ∧ qualification check_60f694c8ea35_21 e = .yes :=
  review_iff check_60f694c8ea35_21 e
example : tests check_60f694c8ea35_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十七条（节选）　绿化树种应当因地制宜、科学选择。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_737f61e9ffd7_17 : Rule :=
  ⟨"绿化树种", "本分句依上下文确定的适用主体", "", "因地制宜、科学选择", .duty⟩
theorem rule_737f61e9ffd7_17 (e : Evidence) :
    review check_737f61e9ffd7_17 e = outcome check_737f61e9ffd7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_737f61e9ffd7_17.context = .yes ∧ e.party check_737f61e9ffd7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_737f61e9ffd7_17.action = .yes ∧ qualification check_737f61e9ffd7_17 e = .yes :=
  review_iff check_737f61e9ffd7_17 e
example : tests check_737f61e9ffd7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
