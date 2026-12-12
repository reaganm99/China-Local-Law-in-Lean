import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第九条（节选）　各部门、企业事业单位开展继续教育应当履行以下职责：（一）制定继续教育的规划、计划并组织实施；（二）保证专业技术人员参加继续教育的时间，按规定提供必要的学习经费和其他条件。
清单义务适用
-/
def check_5b2e5c24f544_9 : Rule := ⟨.duty, "各部门、企业事业单位开展继续教育应当履行以下职责：", ["制定继续教育的规划、计划并组织实施", "保证专业技术人员参加继续教育的时间，按规定提供必要的学习经费和其他条件"]⟩
theorem rule_5b2e5c24f544_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_5b2e5c24f544_9.items[k]? = some s) (a : eligible e s) :
    review check_5b2e5c24f544_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5b2e5c24f544_9 e k s h a
example : tests check_5b2e5c24f544_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十一条（节选）　专业技术人员接受继续教育应当履行以下义务：（一）遵守继续教育有关的法律、法规和规定；（二）按规定完成继续教育任务；（三）承担一定数量的继续教育费用。
清单义务适用
-/
def check_5b2e5c24f544_11 : Rule := ⟨.duty, "专业技术人员接受继续教育应当履行以下义务：", ["遵守继续教育有关的法律、法规和规定", "按规定完成继续教育任务", "承担一定数量的继续教育费用"]⟩
theorem rule_5b2e5c24f544_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_5b2e5c24f544_11.items[k]? = some s) (a : eligible e s) :
    review check_5b2e5c24f544_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5b2e5c24f544_11 e k s h a
example : tests check_5b2e5c24f544_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第二十八条（节选）　市管理专利工作的部门认定侵权行为成立的，应当采取下列措施制止侵权行为：（一）属于制造侵权专利产品的，责令其立即停止制造行为、销毁或者拆解用于制造侵权产品的专用设备或者模具，并不得销售、使用尚未售出的侵权产品或者以其他形式将其投放市场；（二）属于侵权使用专利方法的，责令其立即停止使用行为、销毁实施专利方法的专用设备或者模具，并不得销售、使用尚未售出的依照专利方法直接获得的侵权产品或者以其他形式将其投放市场；（三）属于销售侵权专利产品或者依照专利方法获得侵权专利产品的，责令其立即停止销售行为，并不得使用尚未售出的侵权产品或者以其他形式将其投放市场；（四）对许诺销售侵权专利产品或者依照专利方法直接获得产品的，责令其立即停止许诺销售侵权产品的行为、消除影响，并不得进行任何实际销售行为；（五）对进口专利侵权产品或者依照专利方法直接获得专利侵权产品，并且已经进入本市的，责令其不得销售、使用该侵权产品或者以其他形式将其投放市场；（六）对以生产经营为目的使用专利侵权产品的，责令其立即停止使用行为。
清单义务适用
-/
def check_511dfeb2afa4_28 : Rule := ⟨.duty, "市管理专利工作的部门认定侵权行为成立的，应当采取下列措施制止侵权行为：", ["属于制造侵权专利产品的，责令其立即停止制造行为、销毁或者拆解用于制造侵权产品的专用设备或者模具，并不得销售、使用尚未售出的侵权产品或者以其他形式将其投放市场", "属于侵权使用专利方法的，责令其立即停止使用行为、销毁实施专利方法的专用设备或者模具，并不得销售、使用尚未售出的依照专利方法直接获得的侵权产品或者以其他形式将其投放市场", "属于销售侵权专利产品或者依照专利方法获得侵权专利产品的，责令其立即停止销售行为，并不得使用尚未售出的侵权产品或者以其他形式将其投放市场", "对许诺销售侵权专利产品或者依照专利方法直接获得产品的，责令其立即停止许诺销售侵权产品的行为、消除影响，并不得进行任何实际销售行为", "对进口专利侵权产品或者依照专利方法直接获得专利侵权产品，并且已经进入本市的，责令其不得销售、使用该侵权产品或者以其他形式将其投放市场", "对以生产经营为目的使用专利侵权产品的，责令其立即停止使用行为"]⟩
theorem rule_511dfeb2afa4_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_511dfeb2afa4_28.items[k]? = some s) (a : eligible e s) :
    review check_511dfeb2afa4_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_511dfeb2afa4_28 e k s h a
example : tests check_511dfeb2afa4_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第十五条（节选）　义务植树可以采取下列方式：（一）直接参加义务植树劳动；（二）参加与义务植树相关的活动；（三）认养或者认管林木、林地、绿地；（四）履行植树义务的其他方式。
清单许可适用
-/
def check_f22c9cd98c73_15 : Rule := ⟨.option, "义务植树可以采取下列方式：", ["直接参加义务植树劳动", "参加与义务植树相关的活动", "认养或者认管林木、林地、绿地", "履行植树义务的其他方式"]⟩
theorem rule_f22c9cd98c73_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_f22c9cd98c73_15.items[k]? = some s) (a : eligible e s) :
    review check_f22c9cd98c73_15 e (k+1) = resolve .option (e.acted s) :=
  applicable check_f22c9cd98c73_15 e k s h a
example : tests check_f22c9cd98c73_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第八条（节选）　劳动和社会保障、人事行政主管部门设立的公共职业介绍机构应当提供下列服务：（一）对劳动者和用人单位提供劳动和社会保障、人事法规政策咨询服务；（二）代为保管劳动、人事档案和接转劳动、人事关系；（三）代为办理社会保险手续；（四）代为申报专业技术职务和职业技能鉴定；（五）劳动者职业能力测评；（六）法律、法规规定的其他服务项目。
清单义务适用
-/
def check_114b03176ccc_8 : Rule := ⟨.duty, "劳动和社会保障、人事行政主管部门设立的公共职业介绍机构应当提供下列服务：", ["对劳动者和用人单位提供劳动和社会保障、人事法规政策咨询服务", "代为保管劳动、人事档案和接转劳动、人事关系", "代为办理社会保险手续", "代为申报专业技术职务和职业技能鉴定", "劳动者职业能力测评", "法律、法规规定的其他服务项目"]⟩
theorem rule_114b03176ccc_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_114b03176ccc_8.items[k]? = some s) (a : eligible e s) :
    review check_114b03176ccc_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_114b03176ccc_8 e k s h a
example : tests check_114b03176ccc_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五条（节选）　市人民代表大会及其常务委员会立法活动应当遵循以下指导思想和原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家；（二）坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平；（三）坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动高质量发展，保障以中国式现代化全面推进中华民族伟大复兴；（四）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；（五）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
清单义务适用
-/
def check_3cb1c0258161_5 : Rule := ⟨.duty, "市人民代表大会及其常务委员会立法活动应当遵循以下指导思想和原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家", "坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平", "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动高质量发展，保障以中国式现代化全面推进中华民族伟大复兴", "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义"]⟩
theorem rule_3cb1c0258161_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_3cb1c0258161_5.items[k]? = some s) (a : eligible e s) :
    review check_3cb1c0258161_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3cb1c0258161_5 e k s h a
example : tests check_3cb1c0258161_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第十九条（节选）　再生水运营单位的运营管理应当符合以下规定：（一）定期对再生水利用设施进行巡查、养护和维修；（二）建立健全运行管理台账，并做好原始记录和统计报表。
清单义务适用
-/
def check_17accc1d7e15_19 : Rule := ⟨.duty, "再生水运营单位的运营管理应当符合以下规定：", ["定期对再生水利用设施进行巡查、养护和维修", "建立健全运行管理台账，并做好原始记录和统计报表"]⟩
theorem rule_17accc1d7e15_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_17accc1d7e15_19.items[k]? = some s) (a : eligible e s) :
    review check_17accc1d7e15_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_17accc1d7e15_19 e k s h a
example : tests check_17accc1d7e15_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第二十四条（节选）　申请办理《商品房预售许可证》，应当提交下列证件和资料：（一）建设项目投资立项批准文件；（二）《土地使用权证》、《建设工程规划许可证》和土地使用权出让合同；（三）房地产开发企业的营业执照、税务登记证、房地产开发企业资质证书；（四）施工许可证和工程勘察设计、施工合同；（五）投入开发建设的资金达到工程建设总投资的百分之二十五以上的证明材料；（六）《房地产开发项目手册》；（七）预售商品房分层平面图；（八）商品房预售方案；（九）物业管理方案。
清单义务适用
-/
def check_8b7e46a3ca14_24 : Rule := ⟨.duty, "申请办理《商品房预售许可证》，应当提交下列证件和资料：", ["建设项目投资立项批准文件", "《土地使用权证》、《建设工程规划许可证》和土地使用权出让合同", "房地产开发企业的营业执照、税务登记证、房地产开发企业资质证书", "施工许可证和工程勘察设计、施工合同", "投入开发建设的资金达到工程建设总投资的百分之二十五以上的证明材料", "《房地产开发项目手册》", "预售商品房分层平面图", "商品房预售方案", "物业管理方案"]⟩
theorem rule_8b7e46a3ca14_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_8b7e46a3ca14_24.items[k]? = some s) (a : eligible e s) :
    review check_8b7e46a3ca14_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8b7e46a3ca14_24 e k s h a
example : tests check_8b7e46a3ca14_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第八条（节选）　城镇开发边界的划定应当坚持以下底线要求：（一）严格避让永久基本农田、生态保护红线；（二）应当与风景名胜区、文物保护、环境保护、水利、森林、草原、沙地、河流湖泊、湿地、郊野单元、特殊用地等相关规划衔接；（三）合理避让优质农林地、重要矿产资源、可能发生自然灾害的区域以及可能对周边环境造成重大影响的区域等；（四）统筹城镇空间结构、生态宜居、特色风貌等因素，合理确定城镇内的绿色开敞空间、城镇周边的生态斑块和廊道。
清单义务适用
-/
def check_6b6085fcc2d8_8 : Rule := ⟨.duty, "城镇开发边界的划定应当坚持以下底线要求：", ["严格避让永久基本农田、生态保护红线", "应当与风景名胜区、文物保护、环境保护、水利、森林、草原、沙地、河流湖泊、湿地、郊野单元、特殊用地等相关规划衔接", "合理避让优质农林地、重要矿产资源、可能发生自然灾害的区域以及可能对周边环境造成重大影响的区域等", "统筹城镇空间结构、生态宜居、特色风貌等因素，合理确定城镇内的绿色开敞空间、城镇周边的生态斑块和廊道"]⟩
theorem rule_6b6085fcc2d8_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b6085fcc2d8_8.items[k]? = some s) (a : eligible e s) :
    review check_6b6085fcc2d8_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6b6085fcc2d8_8 e k s h a
example : tests check_6b6085fcc2d8_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第六条（节选）　市和旗县区人民政府设立妇女（儿童）工作委员会，负责本条例的实施，履行以下职责：（一）组织制定和实施妇女发展规划及妇女权益保障工作计划；（二）参与制定、修改和宣传维护妇女权益保障法律、法规及有关政策；（三）受理侵害妇女合法权益方面的投诉、举报、信访等项工作；（四）组织、协调、指导、督促有关部门和单位做好妇女权益保障工作，对侵害妇女权益的行为进行调查，提出处理意见；（五）表彰、奖励在妇女权益保障工作中成绩显著的组织和个人；（六）保障妇女权益的其他职责。
清单职责适用
-/
def check_a0e9d924ed5c_6 : Rule := ⟨.responsibility, "市和旗县区人民政府设立妇女（儿童）工作委员会，负责本条例的实施，履行以下职责：", ["组织制定和实施妇女发展规划及妇女权益保障工作计划", "参与制定、修改和宣传维护妇女权益保障法律、法规及有关政策", "受理侵害妇女合法权益方面的投诉、举报、信访等项工作", "组织、协调、指导、督促有关部门和单位做好妇女权益保障工作，对侵害妇女权益的行为进行调查，提出处理意见", "表彰、奖励在妇女权益保障工作中成绩显著的组织和个人", "保障妇女权益的其他职责"]⟩
theorem rule_a0e9d924ed5c_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0e9d924ed5c_6.items[k]? = some s) (a : eligible e s) :
    review check_a0e9d924ed5c_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_a0e9d924ed5c_6 e k s h a
example : tests check_a0e9d924ed5c_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十五条（节选）　公民应当遵守下列城市环境建设和交通行为规范：（一）不在公共区域擅自设置地桩、地锁或者其他障碍物；（二）不在通过路口或者横过车行道时停留、嬉闹；（三）不在公共交通工具上使用电子设备时外放声音；（四）其他应当遵守的城市环境建设和交通行为规范。
清单义务适用
-/
def check_c2caa68dc84c_15 : Rule := ⟨.duty, "公民应当遵守下列城市环境建设和交通行为规范：", ["不在公共区域擅自设置地桩、地锁或者其他障碍物", "不在通过路口或者横过车行道时停留、嬉闹", "不在公共交通工具上使用电子设备时外放声音", "其他应当遵守的城市环境建设和交通行为规范"]⟩
theorem rule_c2caa68dc84c_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2caa68dc84c_15.items[k]? = some s) (a : eligible e s) :
    review check_c2caa68dc84c_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c2caa68dc84c_15 e k s h a
example : tests check_c2caa68dc84c_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十六条（节选）　餐饮行业从业者应当遵守下列防止餐饮浪费的行为规范：（一）餐饮经营者在显著位置张贴或者摆放节约用餐、反对浪费等标识，引导消费者合理点餐、适量取餐、剩余打包；（二）集中供餐的单位建立健全制止餐饮浪费工作机制，优化供餐方式，做到按用餐人数采购、配餐，制止浪费行为；（三）餐饮行业协会加强行业自律，建立健全行业规范，引导餐饮企业自觉开展反食品浪费活动；（四）其他防止餐饮浪费的行为规范。
清单义务适用
-/
def check_c2caa68dc84c_16 : Rule := ⟨.duty, "餐饮行业从业者应当遵守下列防止餐饮浪费的行为规范：", ["餐饮经营者在显著位置张贴或者摆放节约用餐、反对浪费等标识，引导消费者合理点餐、适量取餐、剩余打包", "集中供餐的单位建立健全制止餐饮浪费工作机制，优化供餐方式，做到按用餐人数采购、配餐，制止浪费行为", "餐饮行业协会加强行业自律，建立健全行业规范，引导餐饮企业自觉开展反食品浪费活动", "其他防止餐饮浪费的行为规范"]⟩
theorem rule_c2caa68dc84c_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2caa68dc84c_16.items[k]? = some s) (a : eligible e s) :
    review check_c2caa68dc84c_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c2caa68dc84c_16 e k s h a
example : tests check_c2caa68dc84c_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第八条（节选）　在禁牧区域和休牧期间的休牧区域内禁止从事下列活动：（一）放养羊、马、牛等草食性牲畜；（二）擅自移动或者毁坏禁牧、休牧标志和界桩等设施；（三）法律、法规规定禁止的其他活动。
清单禁止适用
-/
def check_c10702ffd8f8_8 : Rule := ⟨.prohibition, "在禁牧区域和休牧期间的休牧区域内禁止从事下列活动：", ["放养羊、马、牛等草食性牲畜", "擅自移动或者毁坏禁牧、休牧标志和界桩等设施", "法律、法规规定禁止的其他活动"]⟩
theorem rule_c10702ffd8f8_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_c10702ffd8f8_8.items[k]? = some s) (a : eligible e s) :
    review check_c10702ffd8f8_8 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_c10702ffd8f8_8 e k s h a
example : tests check_c10702ffd8f8_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第十一条（节选）　设立包头稀土高新技术产业开发区管理委员会（以下简称开发区管委会），代表包头市人民政府在开发区内行使下列职能：（一）贯彻执行法律、法规和行政规章、行政命令、决定；（二）在权限范围内，制定开发区内优惠政策；（三）保障开发区内企业的经营自主权和享受的优惠政策；（四）依法制定和实施开发区新建区内的各项规章制度；（五）依照包头市城市总体规划，编制开发区建设发展总体规划，经包头市人民政府批准后组织实施；（六）依照包头市城市总体规划，建设和管理开发区新建区内的基础设施和公用设施；（七）依照包头市人民政府批准的分区规划和开发区的控制性详细规划，负责开发区新建区的土地管理、各类建设工程规划和设计的审批，核发包头市统一编号的有关证书；（八）管理、协调、监督有关部门在开发区设立的派出机构或者分支机构的工作；（九）审核或者审批各类入区投资项目；（十）负责开发区内的环境保护、技术监督工作；（十一）按规定办理开发区内的涉外事务；（十二）行使包头市人民政府授予的其他职权。
清单职责适用
-/
def check_5fef78e1f209_11 : Rule := ⟨.responsibility, "设立包头稀土高新技术产业开发区管理委员会（以下简称开发区管委会），代表包头市人民政府在开发区内行使下列职能：", ["贯彻执行法律、法规和行政规章、行政命令、决定", "在权限范围内，制定开发区内优惠政策", "保障开发区内企业的经营自主权和享受的优惠政策", "依法制定和实施开发区新建区内的各项规章制度", "依照包头市城市总体规划，编制开发区建设发展总体规划，经包头市人民政府批准后组织实施", "依照包头市城市总体规划，建设和管理开发区新建区内的基础设施和公用设施", "依照包头市人民政府批准的分区规划和开发区的控制性详细规划，负责开发区新建区的土地管理、各类建设工程规划和设计的审批，核发包头市统一编号的有关证书", "管理、协调、监督有关部门在开发区设立的派出机构或者分支机构的工作", "审核或者审批各类入区投资项目", "负责开发区内的环境保护、技术监督工作", "按规定办理开发区内的涉外事务", "行使包头市人民政府授予的其他职权"]⟩
theorem rule_5fef78e1f209_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_5fef78e1f209_11.items[k]? = some s) (a : eligible e s) :
    review check_5fef78e1f209_11 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_5fef78e1f209_11 e k s h a
example : tests check_5fef78e1f209_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第十四条（节选）　在饮用水水源一级保护区内，除饮用水水源准保护区、二级保护区内禁止的行为外，还禁止下列行为：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动。
清单禁止适用
-/
def check_bf934df222ff_14 : Rule := ⟨.prohibition, "在饮用水水源一级保护区内，除饮用水水源准保护区、二级保护区内禁止的行为外，还禁止下列行为：", ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动"]⟩
theorem rule_bf934df222ff_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_bf934df222ff_14.items[k]? = some s) (a : eligible e s) :
    review check_bf934df222ff_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_bf934df222ff_14 e k s h a
example : tests check_bf934df222ff_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
