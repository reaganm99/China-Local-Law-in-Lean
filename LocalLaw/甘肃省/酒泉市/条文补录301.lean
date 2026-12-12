import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文
第四条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本市实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_c3732a083d8c_4 := review .obligation 7
theorem rule_c3732a083d8c_4 (xs : List Item) :
    check_c3732a083d8c_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c3732a083d8c_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c3732a083d8c_4 (List.replicate 7 .yes) = .clear := by decide
example : check_c3732a083d8c_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3732a083d8c_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第二条　本条例适用于本市行政区域内住宅物业管理服务活动及其监督管理工作。
本条例所称住宅物业管理，是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，在住宅区域内对建筑物及其附属设施进行维修养护、环境卫生和相关秩序进行管理维护等物业服务活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内住宅物业管理服务活动及其监督管理工作。」
-/
def domain_a0ee6a018fa7_2 : Domain := ⟨"甘肃省", "酒泉市", "住宅物业管理服务活动及其监督管理工作", false⟩
def check_a0ee6a018fa7_2 := route domain_a0ee6a018fa7_2
theorem rule_a0ee6a018fa7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0ee6a018fa7_2 p c fact other = .included ↔ territory domain_a0ee6a018fa7_2 p c ∧
    fact domain_a0ee6a018fa7_2.subject = .yes ∧ (domain_a0ee6a018fa7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0ee6a018fa7_2 p c fact other
example : check_a0ee6a018fa7_2 "甘肃省" "酒泉市" (fun _ => .yes) .no = .included := by decide
example : check_a0ee6a018fa7_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0ee6a018fa7_2 "甘肃省" "酒泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第十四条　业主委员会执行业主大会的决定事项，履行下列职责：
（一）召集业主大会会议，报告物业管理服务的实施情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）监督管理服务规约的实施；
（五）业主大会赋予的其他职责。
分项义务 · 「业主委员会执行业主大会的决定事项，履行下列职责：」
-/
def check_a0ee6a018fa7_14 := review .obligation 5
theorem rule_a0ee6a018fa7_14 (xs : List Item) :
    check_a0ee6a018fa7_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a0ee6a018fa7_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a0ee6a018fa7_14 (List.replicate 5 .yes) = .clear := by decide
example : check_a0ee6a018fa7_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_a0ee6a018fa7_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文
第二条　本条例适用于本市行政区域内的农田防护林规划、建设、管理和保护活动。
本条例所称农田防护林是指配置在农田周边、田间道路、沟渠田坎等区域，以保护农田、预防和减轻自然灾害对农作物影响、防风固沙、保持水土、改善农业生产条件、为提高农业生产质量提供保障的综合性防护林体系。
农田防护林具体范围由县（市、区）人民政府划定，并向社会公布。县（市、区）人民政府应当建立农田防护林数字化管理系统，定期向社会公开林网分布、健康状况等信息，接受社会监督。
地域和事项 · 「本条例适用于本市行政区域内的农田防护林规划、建设、管理和保护活动。」
-/
def domain_e13c6e9a5fe4_2 : Domain := ⟨"甘肃省", "酒泉市", "的农田防护林规划、建设、管理和保护活动", false⟩
def check_e13c6e9a5fe4_2 := route domain_e13c6e9a5fe4_2
theorem rule_e13c6e9a5fe4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e13c6e9a5fe4_2 p c fact other = .included ↔ territory domain_e13c6e9a5fe4_2 p c ∧
    fact domain_e13c6e9a5fe4_2.subject = .yes ∧ (domain_e13c6e9a5fe4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e13c6e9a5fe4_2 p c fact other
example : check_e13c6e9a5fe4_2 "甘肃省" "酒泉市" (fun _ => .yes) .no = .included := by decide
example : check_e13c6e9a5fe4_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e13c6e9a5fe4_2 "甘肃省" "酒泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第十五条　排放建筑垃圾的施工现场应当符合下列规定：
（一）工地周边设置符合相关技术规范的围蔽设施；
（二）硬化施工现场出入口道路，对驶出施工现场的车辆进行除泥除尘处理；
（三）施工期间采取措施避免扬尘，新建、改建、扩建或者拆除建筑物应当采取喷淋除尘措施并设置立体式遮挡尘土的防护设施；
（四）配备施工现场建筑垃圾排放管理人员，监督建筑垃圾装载；
（五）法律、法规规定的其他要求。
分项义务 · 「排放建筑垃圾的施工现场应当符合下列规定：」
-/
def check_331d1c6e4aec_15 := review .obligation 5
theorem rule_331d1c6e4aec_15 (xs : List Item) :
    check_331d1c6e4aec_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_331d1c6e4aec_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_331d1c6e4aec_15 (List.replicate 5 .yes) = .clear := by decide
example : check_331d1c6e4aec_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_331d1c6e4aec_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第二十条　运输企业或者个人在运输建筑垃圾过程中应当遵守下列规定：
（一）不得运输未取得排放许可的建筑垃圾，本条例第十四条规定的除外；
（二）按照规定的路线运至经许可的建筑垃圾消纳场或者回填场地；
（三）采取密闭或者其他措施防止建筑垃圾遗撒；
（四）保持车辆外部整洁，禁止带泥驶入城市道路；
（五）运输车辆的行驶记录仪、装卸记录仪及卫星定位等电子装置确保正常使用；
（六）运输车辆随车携带建筑垃圾运输标识；
（七）自觉接受执法机关的监督检查；
（八）法律、法规规定的其他义务。
分项义务 · 「运输企业或者个人在运输建筑垃圾过程中应当遵守下列规定：」
-/
def check_331d1c6e4aec_20 := review .obligation 8
theorem rule_331d1c6e4aec_20 (xs : List Item) :
    check_331d1c6e4aec_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_331d1c6e4aec_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_331d1c6e4aec_20 (List.replicate 8 .yes) = .clear := by decide
example : check_331d1c6e4aec_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_331d1c6e4aec_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第二十六条　建筑垃圾消纳场应当遵守下列规定：
（一）不得消纳工业垃圾、生活垃圾或者有毒有害、易燃易爆等危险废物；
（二）设置符合相关标准的围挡，配备清洁运输车辆的相关设备设施，防止消纳过程中产生污染；
（三）推平、碾压入场的建筑垃圾；
（四）制定现场运行管理制度，建立完整的原始记录台帐，如实填报建筑垃圾处置相关报表；
（五）配置专人管理；
（六）法律、法规的其他规定。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_331d1c6e4aec_26 := review .obligation 6
theorem rule_331d1c6e4aec_26 (xs : List Item) :
    check_331d1c6e4aec_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_331d1c6e4aec_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_331d1c6e4aec_26 (List.replicate 6 .yes) = .clear := by decide
example : check_331d1c6e4aec_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_331d1c6e4aec_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文
第五条　市、县（市、区）城市绿化行政主管部门主管本辖区的城市绿化建设、养护、管理工作，履行下列职责：
（一）执行城市绿化的法律、法规，完善相关制度并监督实施；
（二）拟定城市绿化发展规划；
（三）制定城市绿化建设、养护、管理标准和养护技术规范，并给予专业培训和技术指导；
（四）组织开展城市绿化科学研究与创新，大力推广种植适合本地生存且有特色的树种及植物，推广节约型、生态型城市绿化；
（五）建立绿化资源普查制度和绿化管理信息平台，执行绿化行业市场诚信管理制度，完善有害生物防控体系；
（六）法律、法规规定的其他职责。
分项义务 · 「市、县（市、区）城市绿化行政主管部门主管本辖区的城市绿化建设、养护、管理工作，履行下列职责：」
-/
def check_bd3a2edd12a5_5 := review .obligation 6
theorem rule_bd3a2edd12a5_5 (xs : List Item) :
    check_bd3a2edd12a5_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bd3a2edd12a5_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bd3a2edd12a5_5 (List.replicate 6 .yes) = .clear := by decide
example : check_bd3a2edd12a5_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_bd3a2edd12a5_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文
第二十五条　养护管理责任人应当按照树木正常生长的规律，定期对养护管理的树木进行修剪。
有下列情形之一的，养护管理责任人应当及时组织修剪树木、消除影响：
（一）因树木生长影响管网线路、交通、气象探测等设施安全使用的；
（二）因树木生长影响居民采光、通风和居住安全；
（三）因树木枯枝掉落，影响行人、车辆通行安全。
养护管理责任人未及时修剪的，城市绿化行政主管部门应当督促其修剪。
任何单位和个人不得擅自修剪树木，禁止以修剪为由破坏树木。
列举情形之一 · 「有下列情形之一的，养护管理责任人应当及时组织修剪树木、消除影响：」
-/
def check_bd3a2edd12a5_25 := review .alternative 3
theorem rule_bd3a2edd12a5_25 (xs : List Item) :
    check_bd3a2edd12a5_25 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_bd3a2edd12a5_25 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_bd3a2edd12a5_25 (List.replicate 3 .no) = .clear := by decide
example : check_bd3a2edd12a5_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_bd3a2edd12a5_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文
第二十七条　有下列情形之一，确需砍伐城市树木的，必须向城市绿化行政主管部门提出书面申请并经审批，并按照国家有关规定补植树木或者采取其他补救措施：
（一）影响城市建设和管理；
（二）严重影响居民采光、通风和居住安全；
（三）对人身、交通、管线设施等安全构成威胁；
（四）影响其他树木生长；
（五）树木发生病虫害无法挽救或者自然枯死。
在城区规划范围内砍伐十株以上树木或者一百五十平米以上绿地树木的，城市绿化行政主管部门审批前，应当将砍伐原因和株数公示，接受公众监督；必要时，应当组织专家进行论证或者召开听证会，听取社会公众意见。
列举情形之一 · 「有下列情形之一，确需砍伐城市树木的，必须向城市绿化行政主管部门提出书面申请并经审批，并按照国家有关规定补植树木或者采取其他补救措施：」
-/
def check_bd3a2edd12a5_27 := review .alternative 5
theorem rule_bd3a2edd12a5_27 (xs : List Item) :
    check_bd3a2edd12a5_27 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bd3a2edd12a5_27 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bd3a2edd12a5_27 (List.replicate 5 .no) = .clear := by decide
example : check_bd3a2edd12a5_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_bd3a2edd12a5_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文
第二条　本条例适用于本市行政区域内的文明行为促进及相关工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及相关工作。」
-/
def domain_59343dd7948c_2 : Domain := ⟨"甘肃省", "酒泉市", "的文明行为促进及相关工作", false⟩
def check_59343dd7948c_2 := route domain_59343dd7948c_2
theorem rule_59343dd7948c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59343dd7948c_2 p c fact other = .included ↔ territory domain_59343dd7948c_2 p c ∧
    fact domain_59343dd7948c_2.subject = .yes ∧ (domain_59343dd7948c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59343dd7948c_2 p c fact other
example : check_59343dd7948c_2 "甘肃省" "酒泉市" (fun _ => .yes) .no = .included := by decide
example : check_59343dd7948c_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59343dd7948c_2 "甘肃省" "酒泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文
第七条　公民应当遵守下列规范：
（一）热爱祖国，热爱人民，热爱家乡，拥护中国共产党，维护国家和社会利益；
（二）尊崇宪法、学习宪法、遵守宪法、维护宪法、运用宪法；
（三）自觉践行社会主义核心价值观，大力弘扬时代精神、民族精神和载人航天精神、铁人精神、莫高精神，讲好酒泉故事；
（四）自觉遵守法律、法规、公民道德准则、行业规范、行为公约和其他文明行为准则；
（五）尊重少数民族风俗习惯，维护平等、团结、互助、和谐的社会主义民族关系。
分项义务 · 「公民应当遵守下列规范：」
-/
def check_59343dd7948c_7 := review .obligation 5
theorem rule_59343dd7948c_7 (xs : List Item) :
    check_59343dd7948c_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_59343dd7948c_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_59343dd7948c_7 (List.replicate 5 .yes) = .clear := by decide
example : check_59343dd7948c_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_59343dd7948c_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文
第二条　本条例适用于本市行政区域内电动车的生产、销售、登记、道路通行、消防安全等相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内电动车的生产、销售、登记、道路通行、消防安全等相关管理活动。」
-/
def domain_dd769864939c_2 : Domain := ⟨"甘肃省", "酒泉市", "电动车的生产、销售、登记、道路通行、消防安全等相关管理活动", false⟩
def check_dd769864939c_2 := route domain_dd769864939c_2
theorem rule_dd769864939c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd769864939c_2 p c fact other = .included ↔ territory domain_dd769864939c_2 p c ∧
    fact domain_dd769864939c_2.subject = .yes ∧ (domain_dd769864939c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd769864939c_2 p c fact other
example : check_dd769864939c_2 "甘肃省" "酒泉市" (fun _ => .yes) .no = .included := by decide
example : check_dd769864939c_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd769864939c_2 "甘肃省" "酒泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文
第八条　锁阳城遗址文物保护管理机构主要履行下列职责：
（一）具体组织实施《锁阳城遗址保护总体规划》；
（二）对涉及锁阳城遗址的规划建设项目提出意见和建议；
（三）建立健全锁阳城遗址档案和各项规章制度；
（四）参与锁阳城遗址考古工作；
（五）做好锁阳城遗址历史文化的收集、整理、保护和宣传展示工作，开展相关学术研究和交流工作；
（六）负责对锁阳城遗址各类遗产要素的日常监测、定期维护，并建立日志；
（七）制定锁阳城遗址安全保护应急预案；
（八）依法查处破坏锁阳城遗址及保护设施的违法行为；
（九）其他与锁阳城遗址保护、管理和利用有关的工作。
分项义务 · 「锁阳城遗址文物保护管理机构主要履行下列职责：」
-/
def check_a9636c9b0856_8 := review .obligation 9
theorem rule_a9636c9b0856_8 (xs : List Item) :
    check_a9636c9b0856_8 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_a9636c9b0856_8 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_a9636c9b0856_8 (List.replicate 9 .yes) = .clear := by decide
example : check_a9636c9b0856_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_a9636c9b0856_8 (List.replicate 8 .no) = .wrongCount := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第二条　本条例适用于本市行政区域内饮用水水源地的设置、保护、监督管理以及相关活动。
本条例所称饮用水水源地，是指依法经县级以上人民政府批准，通过公共供水管网向城乡居民提供生活饮用水的地表水水源地和地下水水源地。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的设置、保护、监督管理以及相关活动。」
-/
def domain_0d34ae0a35ec_2 : Domain := ⟨"甘肃省", "酒泉市", "饮用水水源地的设置、保护、监督管理以及相关活动", false⟩
def check_0d34ae0a35ec_2 := route domain_0d34ae0a35ec_2
theorem rule_0d34ae0a35ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d34ae0a35ec_2 p c fact other = .included ↔ territory domain_0d34ae0a35ec_2 p c ∧
    fact domain_0d34ae0a35ec_2.subject = .yes ∧ (domain_0d34ae0a35ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d34ae0a35ec_2 p c fact other
example : check_0d34ae0a35ec_2 "甘肃省" "酒泉市" (fun _ => .yes) .no = .included := by decide
example : check_0d34ae0a35ec_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d34ae0a35ec_2 "甘肃省" "酒泉市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
