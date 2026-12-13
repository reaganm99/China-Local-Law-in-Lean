import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二十三条（节选）　自治州、县（市）人民政府应当制定政策措施，鼓励和支持发展下列旅游新业态、新模式：（一）围绕博斯腾湖、巴音布鲁克、巩乃斯等区域冰雪资源优势，开发娱乐性、体验性冰雪旅游项目，举办冰雪风情、冬捕等节庆活动，发展冰雪旅游装备制造等产业；（二）利用工业遗产、工业园区、工业展示区等开展工业旅游，支持焉耆盆地葡萄酒、番茄红素、辣椒、昆仑玉石等特色工业企业打造集展示、体验、休闲等功能于一体的工业旅游消费新场景；（三）依托自然和文化遗产、古村落、博物馆等资源，开发具有针对性和教育意义的研学课程，打造研学旅游基（营）地；（四）以全国性、区域性赛事为牵引，促进帆船、沙滩排球、马术等体育运动大众化、产业化发展，推动东归那达慕、环博斯腾湖自行车赛等本土赛事提质升级，打造具有影响力的赛事和基地；（五）依托环博斯腾湖公路、独库公路、天山胜利隧道、塔中和尉且沙漠公路、策大雅—S340霍尔古吐公路等，推进自驾车、旅居车基础设施和配套服务体系建设，打造环博斯腾湖水生态、天山自然风光、焉耆盆地葡萄酒、沙漠胡杨、金胡杨原生态、阿尔金山特种旅游“六大景观廊道”，培育串联主要景区、度假区、营地等自驾游精品线路；（六）依托天山、阿尔金山、塔克拉玛干沙漠等自然地貌，依法开发登山探险、徒步穿越、高原科考等特种旅游项目；（七）利用空域资源优势，依法开发直升机、滑翔伞、动力三角翼、热气球等低空体验项目和开通低空观光航线，打造低空旅游网；（八）引导发展集夜演、夜读、夜展、夜购、夜宴、夜市、夜宿等为一体的城市夜游集聚区，举办灯光节、音乐节、沙滩节、露营节等夜游节庆活动，依法增设夜间临时停车场和公交线路班次，释放夜间文化旅游消费潜力；（九）推进康养旅游发展，以巩乃斯国家森林公园、阿尔先温泉、罗布人村寨景区等为支撑，利用森林、温泉、沙漠和特色药材等资源优势，建设区域性健康养生目的地，开发休闲观光、农牧体验、医疗保健、旅居养生、健康膳食、运动康体等旅游产品；（十）其他旅游新业态、新模式。
连续编号分项核对·列举事项的分项归属
-/
def check_8d5572ddccb9_23 : Rule :=
  ⟨"自治州、县（市）人民政府应当制定政策措施，鼓励和支持发展下列旅游新业态、新模式：", .candidate, ["围绕博斯腾湖、巴音布鲁克、巩乃斯等区域冰雪资源优势，开发娱乐性、体验性冰雪旅游项目，举办冰雪风情、冬捕等节庆活动，发展冰雪旅游装备制造等产业", "利用工业遗产、工业园区、工业展示区等开展工业旅游，支持焉耆盆地葡萄酒、番茄红素、辣椒、昆仑玉石等特色工业企业打造集展示、体验、休闲等功能于一体的工业旅游消费新场景", "依托自然和文化遗产、古村落、博物馆等资源，开发具有针对性和教育意义的研学课程，打造研学旅游基（营）地", "以全国性、区域性赛事为牵引，促进帆船、沙滩排球、马术等体育运动大众化、产业化发展，推动东归那达慕、环博斯腾湖自行车赛等本土赛事提质升级，打造具有影响力的赛事和基地", "依托环博斯腾湖公路、独库公路、天山胜利隧道、塔中和尉且沙漠公路、策大雅—S340霍尔古吐公路等，推进自驾车、旅居车基础设施和配套服务体系建设，打造环博斯腾湖水生态、天山自然风光、焉耆盆地葡萄酒、沙漠胡杨、金胡杨原生态、阿尔金山特种旅游“六大景观廊道”，培育串联主要景区、度假区、营地等自驾游精品线路", "依托天山、阿尔金山、塔克拉玛干沙漠等自然地貌，依法开发登山探险、徒步穿越、高原科考等特种旅游项目", "利用空域资源优势，依法开发直升机、滑翔伞、动力三角翼、热气球等低空体验项目和开通低空观光航线，打造低空旅游网", "引导发展集夜演、夜读、夜展、夜购、夜宴、夜市、夜宿等为一体的城市夜游集聚区，举办灯光节、音乐节、沙滩节、露营节等夜游节庆活动，依法增设夜间临时停车场和公交线路班次，释放夜间文化旅游消费潜力", "推进康养旅游发展，以巩乃斯国家森林公园、阿尔先温泉、罗布人村寨景区等为支撑，利用森林、温泉、沙漠和特色药材等资源优势，建设区域性健康养生目的地，开发休闲观光、农牧体验、医疗保健、旅居养生、健康膳食、运动康体等旅游产品", "其他旅游新业态、新模式"]⟩
theorem rule_8d5572ddccb9_23 (e : Evidence) :
    confirmed check_8d5572ddccb9_23 e = true ↔ e.sameCase = true ∧ e.common check_8d5572ddccb9_23.head = .yes ∧
      (∃ s ∈ check_8d5572ddccb9_23.items, matched check_8d5572ddccb9_23 e s = true) ∧
      (requiresAll check_8d5572ddccb9_23.mode = true → ∀ s ∈ check_8d5572ddccb9_23.items, accounted check_8d5572ddccb9_23 e s = true) :=
  confirmed_iff check_8d5572ddccb9_23 e
set_option maxRecDepth 4096 in
example : tests check_8d5572ddccb9_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十条（节选）　车用燃气经营者应当遵守下列规定：（一）在加气场所的明显位置张贴安全须知；（二）不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶；（三）未经许可不得充装车用气瓶以外的其他装置；（四）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气；（五）储气瓶拖车或者槽车在划定的区域内停放，站内拖车或者槽车储气瓶（罐）总容量不得超过核定的容量；（六）定期检验燃气泄漏报警系统；（七）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_c0fb7ef6d5ce_20 : Rule :=
  ⟨"车用燃气经营者应当遵守下列规定：", .duty, ["在加气场所的明显位置张贴安全须知", "不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶", "未经许可不得充装车用气瓶以外的其他装置", "不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气", "储气瓶拖车或者槽车在划定的区域内停放，站内拖车或者槽车储气瓶（罐）总容量不得超过核定的容量", "定期检验燃气泄漏报警系统", "法律、法规的其他规定"]⟩
theorem rule_c0fb7ef6d5ce_20 (e : Evidence) :
    confirmed check_c0fb7ef6d5ce_20 e = true ↔ e.sameCase = true ∧ e.common check_c0fb7ef6d5ce_20.head = .yes ∧
      (∃ s ∈ check_c0fb7ef6d5ce_20.items, matched check_c0fb7ef6d5ce_20 e s = true) ∧
      (requiresAll check_c0fb7ef6d5ce_20.mode = true → ∀ s ∈ check_c0fb7ef6d5ce_20.items, accounted check_c0fb7ef6d5ce_20 e s = true) :=
  confirmed_iff check_c0fb7ef6d5ce_20 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十二条（节选）　燃气用户及相关单位和个人不得有下列行为：（一）擅自操作公用燃气阀门；（二）将燃气管道作为负重支架或者接地引线；（三）安装、使用不符合气源要求的燃气燃烧器具、连接管等；（四）擅自安装、改装、拆除燃气设施和燃气计量装置；（五）在不具备安全条件的场所使用、储存燃气或者燃气经营者入户检查发现安全隐患后继续使用燃气的；（六）改变燃气用途或者转供燃气；（七）擅自改变燃气气瓶检验标志、漆色以及自行处理燃气气瓶残液；（八）加热、摔、砸燃气气瓶以及使用时倒卧燃气气瓶；（九）进行危害燃气设施安全的装饰、装修活动；（十）法律法规规定的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_c0fb7ef6d5ce_32 : Rule :=
  ⟨"燃气用户及相关单位和个人不得有下列行为：", .prohibited, ["擅自操作公用燃气阀门", "将燃气管道作为负重支架或者接地引线", "安装、使用不符合气源要求的燃气燃烧器具、连接管等", "擅自安装、改装、拆除燃气设施和燃气计量装置", "在不具备安全条件的场所使用、储存燃气或者燃气经营者入户检查发现安全隐患后继续使用燃气的", "改变燃气用途或者转供燃气", "擅自改变燃气气瓶检验标志、漆色以及自行处理燃气气瓶残液", "加热、摔、砸燃气气瓶以及使用时倒卧燃气气瓶", "进行危害燃气设施安全的装饰、装修活动", "法律法规规定的其他行为"]⟩
theorem rule_c0fb7ef6d5ce_32 (e : Evidence) :
    confirmed check_c0fb7ef6d5ce_32 e = true ↔ e.sameCase = true ∧ e.common check_c0fb7ef6d5ce_32.head = .yes ∧
      (∃ s ∈ check_c0fb7ef6d5ce_32.items, matched check_c0fb7ef6d5ce_32 e s = true) ∧
      (requiresAll check_c0fb7ef6d5ce_32.mode = true → ∀ s ∈ check_c0fb7ef6d5ce_32.items, accounted check_c0fb7ef6d5ce_32 e s = true) :=
  confirmed_iff check_c0fb7ef6d5ce_32 e
set_option maxRecDepth 4096 in
example : tests check_c0fb7ef6d5ce_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十三条（节选）　建设单位有下列行为的，由县级以上人民政府房地产行政主管部门依照下列规定处罚：（一）违反本办法第十四条规定，未按照规定移交相关资料的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款；（二）违反本办法第二十八条规定，在保修期内未按照规定履行保修责任的，责令限期改正；逾期未改正的，处十万元以上二十万元以下罚款，造成业主损失的，依法承担赔偿责任。
连续编号分项核对·列举事项的分项归属
-/
def check_7544b42e8e33_33 : Rule :=
  ⟨"建设单位有下列行为的，由县级以上人民政府房地产行政主管部门依照下列规定处罚：", .candidate, ["违反本办法第十四条规定，未按照规定移交相关资料的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款", "违反本办法第二十八条规定，在保修期内未按照规定履行保修责任的，责令限期改正；逾期未改正的，处十万元以上二十万元以下罚款，造成业主损失的，依法承担赔偿责任"]⟩
theorem rule_7544b42e8e33_33 (e : Evidence) :
    confirmed check_7544b42e8e33_33 e = true ↔ e.sameCase = true ∧ e.common check_7544b42e8e33_33.head = .yes ∧
      (∃ s ∈ check_7544b42e8e33_33.items, matched check_7544b42e8e33_33 e s = true) ∧
      (requiresAll check_7544b42e8e33_33.mode = true → ∀ s ∈ check_7544b42e8e33_33.items, accounted check_7544b42e8e33_33 e s = true) :=
  confirmed_iff check_7544b42e8e33_33 e
set_option maxRecDepth 4096 in
example : tests check_7544b42e8e33_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十四条（节选）　物业服务企业有下列行为的，由县级以上人民政府房地产行政主管部门依照下列规定处罚：（一）违反本办法第十四条规定，未按照规定承接相关资料的，不得收取物业服务费，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款；（二）违反本办法第十五条规定，未将有关信息在物业管理区域内公示的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；（三）违反本办法第十七条规定，擅自撤离物业管理区域、停止物业服务或者拒不交接相关资料的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款；物业服务企业违反本办法第十六条规定的，由县级以上人民政府房地产行政主管部门或者其他有关职能部门责令限期改正；情节严重的，依照有关法律法规的规定予以处罚。
连续编号分项核对·列举事项的分项归属
-/
def check_7544b42e8e33_34 : Rule :=
  ⟨"物业服务企业有下列行为的，由县级以上人民政府房地产行政主管部门依照下列规定处罚：", .candidate, ["违反本办法第十四条规定，未按照规定承接相关资料的，不得收取物业服务费，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款", "违反本办法第十五条规定，未将有关信息在物业管理区域内公示的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款", "违反本办法第十七条规定，擅自撤离物业管理区域、停止物业服务或者拒不交接相关资料的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款；物业服务企业违反本办法第十六条规定的，由县级以上人民政府房地产行政主管部门或者其他有关职能部门责令限期改正；情节严重的，依照有关法律法规的规定予以处罚"]⟩
theorem rule_7544b42e8e33_34 (e : Evidence) :
    confirmed check_7544b42e8e33_34 e = true ↔ e.sameCase = true ∧ e.common check_7544b42e8e33_34.head = .yes ∧
      (∃ s ∈ check_7544b42e8e33_34.items, matched check_7544b42e8e33_34 e s = true) ∧
      (requiresAll check_7544b42e8e33_34.mode = true → ∀ s ∈ check_7544b42e8e33_34.items, accounted check_7544b42e8e33_34 e s = true) :=
  confirmed_iff check_7544b42e8e33_34 e
set_option maxRecDepth 4096 in
example : tests check_7544b42e8e33_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十四条（节选）　鼓励和支持下列事项：（一）有机红枣规模化种植、标准化基地认定和产品认证；（二）培育红枣新品种，研发新产品、新技术；（三）推广应用生物有机肥和移栽施肥、病虫防治、枝条粉碎清理等新型机具装备；（四）采取林牧结合型生态养殖方式和种养结合循环利用模式，发展林下经济。
连续编号分项核对·列举事项的分项归属
-/
def check_81d2a4ff27d0_14 : Rule :=
  ⟨"鼓励和支持下列事项：", .candidate, ["有机红枣规模化种植、标准化基地认定和产品认证", "培育红枣新品种，研发新产品、新技术", "推广应用生物有机肥和移栽施肥、病虫防治、枝条粉碎清理等新型机具装备", "采取林牧结合型生态养殖方式和种养结合循环利用模式，发展林下经济"]⟩
theorem rule_81d2a4ff27d0_14 (e : Evidence) :
    confirmed check_81d2a4ff27d0_14 e = true ↔ e.sameCase = true ∧ e.common check_81d2a4ff27d0_14.head = .yes ∧
      (∃ s ∈ check_81d2a4ff27d0_14.items, matched check_81d2a4ff27d0_14 e s = true) ∧
      (requiresAll check_81d2a4ff27d0_14.mode = true → ∀ s ∈ check_81d2a4ff27d0_14.items, accounted check_81d2a4ff27d0_14 e s = true) :=
  confirmed_iff check_81d2a4ff27d0_14 e
set_option maxRecDepth 4096 in
example : tests check_81d2a4ff27d0_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十二条（节选）　禁止在下列区域开采矿产资源：（一）水源涵养区、饮用水水源地保护区、冰川保护区；（二）风景名胜区、地质遗迹保护区、自然保护区；（三）开发利用矿产资源有可能对生态环境造成不可恢复影响的区域；（四）存在难以防治矿山安全隐患的区域；（五）其他法律法规禁止采矿的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_573fad5025a7_32 : Rule :=
  ⟨"禁止在下列区域开采矿产资源：", .prohibited, ["水源涵养区、饮用水水源地保护区、冰川保护区", "风景名胜区、地质遗迹保护区、自然保护区", "开发利用矿产资源有可能对生态环境造成不可恢复影响的区域", "存在难以防治矿山安全隐患的区域", "其他法律法规禁止采矿的区域"]⟩
theorem rule_573fad5025a7_32 (e : Evidence) :
    confirmed check_573fad5025a7_32 e = true ↔ e.sameCase = true ∧ e.common check_573fad5025a7_32.head = .yes ∧
      (∃ s ∈ check_573fad5025a7_32.items, matched check_573fad5025a7_32 e s = true) ∧
      (requiresAll check_573fad5025a7_32.mode = true → ∀ s ∈ check_573fad5025a7_32.items, accounted check_573fad5025a7_32 e s = true) :=
  confirmed_iff check_573fad5025a7_32 e
set_option maxRecDepth 4096 in
example : tests check_573fad5025a7_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
