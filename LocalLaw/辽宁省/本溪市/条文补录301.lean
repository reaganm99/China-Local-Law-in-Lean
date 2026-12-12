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

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文
第四条　市、自治县（区）人民政府为主管中小企业工作的部门，负责本区域内中小企业促进工作，依法履行下列职责：
（一）组织实施国家、省和本地区制定的中小企业政策和规划；
（二）促进本地区中小企业发展综合协调工作；
（三）组织有关部门制定中小企业发展产业指导目录；
（四）组织有关部门对中小企业的认定工作；
（五）中小企业发展专项资金的使用管理；
（六）市、自治县（区）人民政府赋予的其他职责。
发展改革、科技、财政、工商、国土资源、规划建设、环境保护、人力资源和社会保障等相关部门，在各自职责范围内做好中小企业的发展促进工作。
分项义务 · 「市、自治县（区）人民政府为主管中小企业工作的部门，负责本区域内中小企业促进工作，依法履行下列职责：」
-/
def check_3f46e00aabba_4 := review .obligation 6
theorem rule_3f46e00aabba_4 (xs : List Item) :
    check_3f46e00aabba_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3f46e00aabba_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3f46e00aabba_4 (List.replicate 6 .yes) = .clear := by decide
example : check_3f46e00aabba_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_3f46e00aabba_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文
第七条　禁止吸烟场所的所在单位应履行下列职责：
（一）做好禁止吸烟宣传教育工作；
（二）在禁止吸烟的场所内（外）设置醒目的禁止吸烟标志；
（三）在禁止吸烟场所内不得设置吸烟器具和附有烟草广告的标志或物品；
（四）劝阻、制止吸烟行为。
分项义务 · 「禁止吸烟场所的所在单位应履行下列职责：」
-/
def check_00c9a1bca066_7 := review .obligation 4
theorem rule_00c9a1bca066_7 (xs : List Item) :
    check_00c9a1bca066_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_00c9a1bca066_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_00c9a1bca066_7 (List.replicate 4 .yes) = .clear := by decide
example : check_00c9a1bca066_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_00c9a1bca066_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第二条　本条例适用于本市行政区域内城市供水、用水和相关活动。
本条例所称城市供水，是指城市供水企业通过城市供水设施向用水单位和个人（以下简称用户）提供生活、生产和其他用水的行为。包括城市公共供水、自建设施供水和二次供水。
本条例所称城市用水，是指用户因生活、生产和其他各项建设需要使用城市供水的行为。
本条例所称城市公共供水设施，是指供水专用水库、引水渠道、取水口、泵站、输配水管网、公用给水站、闸阀、消火栓、进户总水表和其他附属设施。
本条例所称的用户供水设施，是指与城市公共供水管道连接的供水管道及其附属设施。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水和相关活动。」
-/
def domain_2e50890532d3_2 : Domain := ⟨"辽宁省", "本溪市", "城市供水、用水和相关活动", false⟩
def check_2e50890532d3_2 := route domain_2e50890532d3_2
theorem rule_2e50890532d3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2e50890532d3_2 p c fact other = .included ↔ territory domain_2e50890532d3_2 p c ∧
    fact domain_2e50890532d3_2.subject = .yes ∧ (domain_2e50890532d3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2e50890532d3_2 p c fact other
example : check_2e50890532d3_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_2e50890532d3_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2e50890532d3_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第二十八条　供水企业应当制定城市供水服务标准并予以公布，服务标准应当包括下列内容：
（一）供水水质综合合格率；
（二）供水管网压力合格率；
（三）维修及时率；
（四）抄表准确率；
（五）其他需要公告的事项。
分项义务 · 「供水企业应当制定城市供水服务标准并予以公布，服务标准应当包括下列内容：」
-/
def check_2e50890532d3_28 := review .obligation 5
theorem rule_2e50890532d3_28 (xs : List Item) :
    check_2e50890532d3_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2e50890532d3_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2e50890532d3_28 (List.replicate 5 .yes) = .clear := by decide
example : check_2e50890532d3_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e50890532d3_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文
第二条　本市行政区域内供用热及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内供用热及其相关管理活动，适用本条例。」
-/
def domain_d01c37a854c2_2 : Domain := ⟨"辽宁省", "本溪市", "供用热及其相关管理活动", false⟩
def check_d01c37a854c2_2 := route domain_d01c37a854c2_2
theorem rule_d01c37a854c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d01c37a854c2_2 p c fact other = .included ↔ territory domain_d01c37a854c2_2 p c ∧
    fact domain_d01c37a854c2_2.subject = .yes ∧ (domain_d01c37a854c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d01c37a854c2_2 p c fact other
example : check_d01c37a854c2_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_d01c37a854c2_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d01c37a854c2_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文
第二十二条　热用户不得有下列行为：
（一）擅自改动室内供热设施，确实影响供热质量；
（二）擅自安装放水阀、循环泵；
（三）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（四）排放和取用供热设施内的热水或者蒸汽；
（五）擅自扩大供热面积；
（六）阻碍供热单位对供热设施进行维护、管理；
（七）其他影响供热设施正常运行和供热质量的行为。
热用户出现上述行为造成温度未达标的，由其自行承担责任，但热用户已按照供热单位要求改正的除外。
分项禁止 · 「热用户不得有下列行为：」
-/
def check_d01c37a854c2_22 := review .prohibition 7
theorem rule_d01c37a854c2_22 (xs : List Item) :
    check_d01c37a854c2_22 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_d01c37a854c2_22 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_d01c37a854c2_22 (List.replicate 7 .no) = .clear := by decide
example : check_d01c37a854c2_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_d01c37a854c2_22 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第三十二条　城市公共交通经营者应当遵守下列规定：
（一）按照运营批准线路营运，不得擅自调整站点、营运时间，减少车辆，变更车型，越线、越站营运；
（二）建立健全安全管理制度，保证营运安全；
（三）执行行业服务标准和规范，保证服务质量；
（四）执行政府价格主管部门依法核准的价格；
（五）按照国家有关规定加强对客运车辆的维护和检测，保持车辆技术、安全性能等符合有关标准。
分项义务 · 「城市公共交通经营者应当遵守下列规定：」
-/
def check_85417078c8b3_32 := review .obligation 5
theorem rule_85417078c8b3_32 (xs : List Item) :
    check_85417078c8b3_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_85417078c8b3_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_85417078c8b3_32 (List.replicate 5 .yes) = .clear := by decide
example : check_85417078c8b3_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_85417078c8b3_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第三十三条　城市公共交通运营车辆应当符合下列要求：
（一）国家机动车行业技术标准和排放标准；
（二）在规定位置公布运营线路图、价格表；
（三）在规定位置张贴统一制作的乘车规则和投诉电话；
（四）在规定位置设置特需乘客专用座位；
（五）在无人售票车辆上配置符合规定的投币箱、电子读卡器等服务设施；
（六）规定的其他车辆服务设施和标识。
分项义务 · 「城市公共交通运营车辆应当符合下列要求：」
-/
def check_85417078c8b3_33 := review .obligation 6
theorem rule_85417078c8b3_33 (xs : List Item) :
    check_85417078c8b3_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_85417078c8b3_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_85417078c8b3_33 (List.replicate 6 .yes) = .clear := by decide
example : check_85417078c8b3_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_85417078c8b3_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第三十四条　城市公共交通驾驶员、乘务员在营运时应当遵守下列规定：
（一）随车携带有效证件；
（二）着装整洁、礼貌待客、规范服务、准确播报线路、站点名称，为老、幼、病、残、孕乘客提供必要的乘车帮助；
（三）执行有关免费、优惠乘车的规定；
（四）禁止到站不停或者在规定站点范围外停车上下乘客；
（五）禁止无理拒载、中途逐客、滞站揽客和强行拉客；
（六）禁止擅自改线、长线短跑、中途甩客或掉头；
（七）禁止吸烟、接打电话；
（八）维护车内秩序，发现违法犯罪行为应当及时报告公安机关并协助调查取证；
（九）车辆在运行中出现故障不能继续运营时，驾驶员、乘务员应当安排乘客转乘同线路后序车辆，同线路后序车辆不得拒绝和重复收费。
分项义务 · 「城市公共交通驾驶员、乘务员在营运时应当遵守下列规定：」
-/
def check_85417078c8b3_34 := review .obligation 9
theorem rule_85417078c8b3_34 (xs : List Item) :
    check_85417078c8b3_34 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_85417078c8b3_34 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_85417078c8b3_34 (List.replicate 9 .yes) = .clear := by decide
example : check_85417078c8b3_34 (List.replicate 9 .unknown) = .pending := by decide
example : check_85417078c8b3_34 (List.replicate 8 .no) = .wrongCount := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第三十九条　有下列情形之一的，房屋所有权人或者使用人应当及时向房产行政主管部门报告，由房屋安全鉴定机构负责鉴定：
（一）出现不安全因素的；
（二）达到规定的使用年限或者前次安全鉴定确定的使用期限的；
（三）改变用途危及安全的；
（四）公共场所用房五年未作安全鉴定的。
房屋安全鉴定费用由房屋修缮责任人承担。房屋修缮责任人有险不查或损坏不修，或者经鉴定机构鉴定为危险房屋而未采取有效解危措施造成事故的，应当承担相应的法律责任。
列举情形之一 · 「有下列情形之一的，房屋所有权人或者使用人应当及时向房产行政主管部门报告，由房屋安全鉴定机构负责鉴定：」
-/
def check_20d1ccc376ad_39 := review .alternative 4
theorem rule_20d1ccc376ad_39 (xs : List Item) :
    check_20d1ccc376ad_39 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_20d1ccc376ad_39 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_20d1ccc376ad_39 (List.replicate 4 .no) = .clear := by decide
example : check_20d1ccc376ad_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_20d1ccc376ad_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第四十一条　房屋使用禁止下列行为：
（一）改变住宅外立面、在外墙上开门、窗；
（二）自行封闭的阳台或安装铁栅栏超出墙面；
（三）擅自变动建筑主体和承重结构；
（四）擅自依附房屋设置设施、安装设备，屋顶搭建建筑物、构筑物加大房屋荷载或挖掘地面，扩大房屋使用空间；
（五）擅自拆改房屋结构，对房屋进行改建、扩建；
（六）穿凿楼面增加楼面及外立面负荷；
（七）擅自在房屋上锚固或拉锚；
（八）扩大承重墙上原有的门窗尺寸，拆除连接阳台的砖、混凝土墙体；
（九）将没有防水要求的房间或者阳台改为卫生间、厨房间；
（十）损坏房屋节能设施；
（十一）使用不符合防火安全要求的装修装饰材料；
（十二）改变生活污水排放设施；
（十三）擅自改变住宅房屋设计用途；
（十四）建筑物外吊挂物品，阳台堆放物品超出护栏；
（十五）在公共场地和楼道间乱堆乱放杂物，搭建建筑物、构筑物；
（十六）法律法规规定的其他禁止行为。
分项禁止 · 「房屋使用禁止下列行为：」
-/
def check_20d1ccc376ad_41 := review .prohibition 16
theorem rule_20d1ccc376ad_41 (xs : List Item) :
    check_20d1ccc376ad_41 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_20d1ccc376ad_41 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_20d1ccc376ad_41 (List.replicate 16 .no) = .clear := by decide
example : check_20d1ccc376ad_41 (List.replicate 16 .unknown) = .pending := by decide
example : check_20d1ccc376ad_41 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第十九条　房屋室内装饰装修工程的施工应当遵守下列规定：
（一）拆改房屋室内供水、供暖、燃气管道及通信设施的，应当经相关管理单位同意；
（二）改动防水层的，应当按照防水标准进行施工，并做闭水试验；
（三）遵守施工安全操作规范，保证作业人员及相邻人的人身和财产安全；
（四）装饰装修材料应当均匀堆放，不得影响房屋结构安全和共用部位、共用设施的使用。产生的各种废弃物，应当与生活垃圾相区分，并依照相关法规规定堆放、清运。
分项义务 · 「房屋室内装饰装修工程的施工应当遵守下列规定：」
-/
def check_41179af19f2f_19 := review .obligation 4
theorem rule_41179af19f2f_19 (xs : List Item) :
    check_41179af19f2f_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_41179af19f2f_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_41179af19f2f_19 (List.replicate 4 .yes) = .clear := by decide
example : check_41179af19f2f_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_41179af19f2f_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第二十三条　专用停车场管理单位应当履行下列职责：
（一）配置必要的通风、照明、排水、消防、防盗等设施，并保持其正常运行；
（二）配备相应的管理人员，指挥车辆有序进出和停放，维护停车秩序；
（三）做好停车场防火、防盗等安全防范工作。
分项义务 · 「专用停车场管理单位应当履行下列职责：」
-/
def check_e342a16ff523_23 := review .obligation 3
theorem rule_e342a16ff523_23 (xs : List Item) :
    check_e342a16ff523_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e342a16ff523_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e342a16ff523_23 (List.replicate 3 .yes) = .clear := by decide
example : check_e342a16ff523_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_e342a16ff523_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文
第十六条　生产经营单位的从业人员应当履行下列义务：
（一）严格落实岗位安全生产责任，严格遵守本单位的安全生产规章制度和操作规程，正确佩戴和使用劳动防护用品；
（二）接受安全生产教育和培训，参加应急演练，提高安全生产技能，增强事故预防和应急处理能力；
（三）发现事故隐患或者其他不安全因素，应当立即向现场管理人员或者本单位负责人报告；
（四）配合生产安全事故调查，如实提供有关情况；
（五）法律、法规规定的其他义务。
分项义务 · 「生产经营单位的从业人员应当履行下列义务：」
-/
def check_65ffe5cd980a_16 := review .obligation 5
theorem rule_65ffe5cd980a_16 (xs : List Item) :
    check_65ffe5cd980a_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_65ffe5cd980a_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_65ffe5cd980a_16 (List.replicate 5 .yes) = .clear := by decide
example : check_65ffe5cd980a_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_65ffe5cd980a_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文
第二条　在本市行政区域内就业与促进就业相关的活动，适用本条例。
地域和事项 · 「在本市行政区域内就业与促进就业相关的活动，适用本条例。」
-/
def domain_95bc22e31300_2 : Domain := ⟨"辽宁省", "本溪市", "就业与促进就业相关的活动", false⟩
def check_95bc22e31300_2 := route domain_95bc22e31300_2
theorem rule_95bc22e31300_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_95bc22e31300_2 p c fact other = .included ↔ territory domain_95bc22e31300_2 p c ∧
    fact domain_95bc22e31300_2.subject = .yes ∧ (domain_95bc22e31300_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_95bc22e31300_2 p c fact other
example : check_95bc22e31300_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_95bc22e31300_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_95bc22e31300_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第十九条　在城市道路范围内禁止下列行为：
（一）擅自占用或者挖掘城市道路；
（二）擅自建设建筑物、构筑物；
（三）擅自改变城市道路设施结构和使用功能；
（四）擅自设置护栏，修建台阶、坡道和道口；
（五）机动车辆碾压道路边石；
（六）车辆载物拖刮路面；
（七）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶；
（八）在铺装路面上进行有损路面的各种作业；
（九）擅自设置各类广告；
（十）排放污水、倾倒垃圾（渣土）、焚烧物品、修理和冲洗车辆以及撒漏损害路面的其他液体、固体物质；
（十一）在人行道上行驶或者停放机动车辆；
（十二）在非指定的道路上进行机动车试刹车；
（十三）其他损害、侵占城市道路的行为。
分项禁止 · 「在城市道路范围内禁止下列行为：」
-/
def check_e302e78354fc_19 := review .prohibition 13
theorem rule_e302e78354fc_19 (xs : List Item) :
    check_e302e78354fc_19 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_e302e78354fc_19 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_e302e78354fc_19 (List.replicate 13 .no) = .clear := by decide
example : check_e302e78354fc_19 (List.replicate 13 .unknown) = .pending := by decide
example : check_e302e78354fc_19 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第二十九条　经市政设施行政主管部门同意，允许迁移、拆除或者占用城市道路照明设施的，应当遵守下列规定：
（一）迁移、拆除施工由市政设施管理机构负责；
（二）按审批要求安装灯箱广告等挂浮物。
分项义务 · 「经市政设施行政主管部门同意，允许迁移、拆除或者占用城市道路照明设施的，应当遵守下列规定：」
-/
def check_e302e78354fc_29 := review .obligation 2
theorem rule_e302e78354fc_29 (xs : List Item) :
    check_e302e78354fc_29 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_e302e78354fc_29 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_e302e78354fc_29 (List.replicate 2 .yes) = .clear := by decide
example : check_e302e78354fc_29 (List.replicate 2 .unknown) = .pending := by decide
example : check_e302e78354fc_29 (List.replicate 1 .no) = .wrongCount := by decide

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动新时代社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_757fea11c5aa_2 : Domain := ⟨"辽宁省", "本溪市", "的文明行为促进工作", false⟩
def check_757fea11c5aa_2 := route domain_757fea11c5aa_2
theorem rule_757fea11c5aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_757fea11c5aa_2 p c fact other = .included ↔ territory domain_757fea11c5aa_2 p c ∧
    fact domain_757fea11c5aa_2.subject = .yes ∧ (domain_757fea11c5aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_757fea11c5aa_2 p c fact other
example : check_757fea11c5aa_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_757fea11c5aa_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_757fea11c5aa_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文
第二十八条　安置残疾人就业的用人单位应当履行下列职责：
（一）依法与残疾职工签订劳动合同；
（二）为残疾人提供适当的工种和岗位；
（三）实行同工同酬；
（四）落实各项社会保险和福利待遇；
（五）工资不得低于本地本年度职工最低标准；
（六）不得拖欠残疾职工工资。
分项义务 · 「安置残疾人就业的用人单位应当履行下列职责：」
-/
def check_c08150552c65_28 := review .obligation 6
theorem rule_c08150552c65_28 (xs : List Item) :
    check_c08150552c65_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c08150552c65_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c08150552c65_28 (List.replicate 6 .yes) = .clear := by decide
example : check_c08150552c65_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_c08150552c65_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文
第二条　本条例适用于本市行政区域内殡葬活动的管理。
地域和事项 · 「本条例适用于本市行政区域内殡葬活动的管理。」
-/
def domain_8e4aec44149c_2 : Domain := ⟨"辽宁省", "本溪市", "殡葬活动的管理", false⟩
def check_8e4aec44149c_2 := route domain_8e4aec44149c_2
theorem rule_8e4aec44149c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e4aec44149c_2 p c fact other = .included ↔ territory domain_8e4aec44149c_2 p c ∧
    fact domain_8e4aec44149c_2.subject = .yes ∧ (domain_8e4aec44149c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e4aec44149c_2 p c fact other
example : check_8e4aec44149c_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_8e4aec44149c_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e4aec44149c_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文
第十条　市、县(区) 人民政府应当根据气象灾害防御规划，组织相关部门制定本行政区域气象灾害防御应急预案，并报上级人民政府备案。
市、县（区）人民政府所属各相关部门、乡（镇）人民政府、街道办事处应当根据本地区、本部门实际制定气象灾害防御应急预案。
气象灾害应急预案应当包括下列内容：
（一）气象灾害的种类和等级；
（二）气象灾害应急组织指挥体系及部门任务分工；
（三）气象灾害预防与预警机制；
（四）气象灾害应急预案启动和响应程序；
（五）气象灾害应急处置和保障措施；
（六）灾情评估和灾后恢复重建措施。
分项义务 · 「气象灾害应急预案应当包括下列内容：」
-/
def check_85c3ef75d930_10 := review .obligation 6
theorem rule_85c3ef75d930_10 (xs : List Item) :
    check_85c3ef75d930_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_85c3ef75d930_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_85c3ef75d930_10 (List.replicate 6 .yes) = .clear := by decide
example : check_85c3ef75d930_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_85c3ef75d930_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文
第二条　本市行政区域内水利工程的建设、运行、管理和保护，适用本条例。
本条例所称水利工程，是指水库（水电站）、堤防、输水管道（隧洞）、灌溉排水渠道、水闸、泵站、渡槽、塘坝等工程及其附属设施。
城乡供水、水文、水土保持和航道等工程的建设、管理以及农田建设管理，依照有关法律法规执行。
地域和事项 · 「本市行政区域内水利工程的建设、运行、管理和保护，适用本条例。」
-/
def domain_7c9f19a6f197_2 : Domain := ⟨"辽宁省", "本溪市", "水利工程的建设、运行、管理和保护", false⟩
def check_7c9f19a6f197_2 := route domain_7c9f19a6f197_2
theorem rule_7c9f19a6f197_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c9f19a6f197_2 p c fact other = .included ↔ territory domain_7c9f19a6f197_2 p c ∧
    fact domain_7c9f19a6f197_2.subject = .yes ∧ (domain_7c9f19a6f197_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c9f19a6f197_2 p c fact other
example : check_7c9f19a6f197_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_7c9f19a6f197_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c9f19a6f197_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第二条　本条例适用于本市行政区域内地表水体和地下水体污染防治以及与水污染防治相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内地表水体和地下水体污染防治以及与水污染防治相关的管理活动。」
-/
def domain_cc71a3922a2c_2 : Domain := ⟨"辽宁省", "本溪市", "地表水体和地下水体污染防治以及与水污染防治相关的管理活动", false⟩
def check_cc71a3922a2c_2 := route domain_cc71a3922a2c_2
theorem rule_cc71a3922a2c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc71a3922a2c_2 p c fact other = .included ↔ territory domain_cc71a3922a2c_2 p c ∧
    fact domain_cc71a3922a2c_2.subject = .yes ∧ (domain_cc71a3922a2c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc71a3922a2c_2 p c fact other
example : check_cc71a3922a2c_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_cc71a3922a2c_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc71a3922a2c_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第二十二条　集中式饮用水水源由水行政主管部门会同环境保护、卫生等部门依照
国家有关规定予以确定。具有下列情形之一的，应当进行环境影响评价：
（一）建设城市、乡（镇）集中式饮用水水源；
（二）建设农村集中式饮用水水源；
（三）在水库、湖泊、河流等水体进行水产品养殖。
县（区）人民政府应当建设农村饮用水工程，有条件的城市供水管网应当向农村延伸。
列举情形之一 · 「具有下列情形之一的，应当进行环境影响评价：」
-/
def check_cc71a3922a2c_22 := review .alternative 3
theorem rule_cc71a3922a2c_22 (xs : List Item) :
    check_cc71a3922a2c_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_cc71a3922a2c_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_cc71a3922a2c_22 (List.replicate 3 .no) = .clear := by decide
example : check_cc71a3922a2c_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_cc71a3922a2c_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文
第二条　本市行政区域内国家机关、人民团体、企业事业单位和其他社会组织开展法治宣传教育，适用本条例。
地域和事项 · 「本市行政区域内国家机关、人民团体、企业事业单位和其他社会组织开展法治宣传教育，适用本条例。」
-/
def domain_8e2d0f0f9375_2 : Domain := ⟨"辽宁省", "本溪市", "国家机关、人民团体、企业事业单位和其他社会组织开展法治宣传教育", false⟩
def check_8e2d0f0f9375_2 := route domain_8e2d0f0f9375_2
theorem rule_8e2d0f0f9375_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e2d0f0f9375_2 p c fact other = .included ↔ territory domain_8e2d0f0f9375_2 p c ∧
    fact domain_8e2d0f0f9375_2.subject = .yes ∧ (domain_8e2d0f0f9375_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e2d0f0f9375_2 p c fact other
example : check_8e2d0f0f9375_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_8e2d0f0f9375_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e2d0f0f9375_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第二条　本条例适用于本市行政区域内的物业管理活动。
地域和事项 · 「本条例适用于本市行政区域内的物业管理活动。」
-/
def domain_aebbb4524b01_2 : Domain := ⟨"辽宁省", "本溪市", "的物业管理活动", false⟩
def check_aebbb4524b01_2 := route domain_aebbb4524b01_2
theorem rule_aebbb4524b01_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aebbb4524b01_2 p c fact other = .included ↔ territory domain_aebbb4524b01_2 p c ∧
    fact domain_aebbb4524b01_2.subject = .yes ∧ (domain_aebbb4524b01_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aebbb4524b01_2 p c fact other
example : check_aebbb4524b01_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_aebbb4524b01_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aebbb4524b01_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文
第二条　在本市行政区域内实施生态立市相关活动，适用本条例。
地域和事项 · 「在本市行政区域内实施生态立市相关活动，适用本条例。」
-/
def domain_bc8565d3c73d_2 : Domain := ⟨"辽宁省", "本溪市", "实施生态立市相关活动", false⟩
def check_bc8565d3c73d_2 := route domain_bc8565d3c73d_2
theorem rule_bc8565d3c73d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc8565d3c73d_2 p c fact other = .included ↔ territory domain_bc8565d3c73d_2 p c ∧
    fact domain_bc8565d3c73d_2.subject = .yes ∧ (domain_bc8565d3c73d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc8565d3c73d_2 p c fact other
example : check_bc8565d3c73d_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_bc8565d3c73d_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc8565d3c73d_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文
第五条　生态立市应当遵循下列原则：
（一）坚持创新、协调、绿色、开放、共享；
（二）坚持人与自然和谐共生，以人为本、普惠民生；
（三）坚持统筹兼顾、整体施策、多措并举、法制保障；
（四）坚持节约优先、保护优先、自然恢复为主。
分项义务 · 「生态立市应当遵循下列原则：」
-/
def check_bc8565d3c73d_5 := review .obligation 4
theorem rule_bc8565d3c73d_5 (xs : List Item) :
    check_bc8565d3c73d_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bc8565d3c73d_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bc8565d3c73d_5 (List.replicate 4 .yes) = .clear := by decide
example : check_bc8565d3c73d_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_bc8565d3c73d_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文
第十条　提高大气环境质量，实施源头综合治理，应当采取下列措施：
（一）防治防控工业废气、燃煤锅炉污染、移动源污染、扬尘污染；
（二）对火电、钢铁及其他企业实施超低排放改造；
（三）推进高效一体化供热，提高清洁供暖比重；
（四）禁止秸秆露天焚烧；
（五）法律、法规规定的其他治理措施。
分项义务 · 「提高大气环境质量，实施源头综合治理，应当采取下列措施：」
-/
def check_bc8565d3c73d_10 := review .obligation 5
theorem rule_bc8565d3c73d_10 (xs : List Item) :
    check_bc8565d3c73d_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bc8565d3c73d_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bc8565d3c73d_10 (List.replicate 5 .yes) = .clear := by decide
example : check_bc8565d3c73d_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_bc8565d3c73d_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文
第十一条　保护和改善水环境，应当采取下列措施：
（一）加强水资源承载能力监测预警，节约用水，提高用水效率，防范用水风险；
（二）保护城乡饮用水水源，实施饮用水水源安全保障达标建设；
（三）整治重污染行业水污染和城乡黑臭水体，确保水质达标；
（四）发挥本溪水资源丰沛优势，以太子河、浑江为龙头，建设重点江河流域人水和谐的优质水生态；
（五）法律、法规规定的其他措施要求。
分项义务 · 「保护和改善水环境，应当采取下列措施：」
-/
def check_bc8565d3c73d_11 := review .obligation 5
theorem rule_bc8565d3c73d_11 (xs : List Item) :
    check_bc8565d3c73d_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bc8565d3c73d_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bc8565d3c73d_11 (List.replicate 5 .yes) = .clear := by decide
example : check_bc8565d3c73d_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_bc8565d3c73d_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文
第十四条　实施森林管护，保持森林覆盖率，应当采取下列措施：
（一）提高林分质量，改善林相景观,增加林木蓄积；
（二）监测监控森林资源，保护修复天然林；
（三）实施封山育林、植树造林；
（四）防治森林病虫害；
（五）严防森林火灾；
（六）禁止乱砍滥伐；
（七）法律、法规规定的其他管护措施。
依法监督管理自然保护区、自然公园等各类自然保护地。
分项义务 · 「实施森林管护，保持森林覆盖率，应当采取下列措施：」
-/
def check_bc8565d3c73d_14 := review .obligation 7
theorem rule_bc8565d3c73d_14 (xs : List Item) :
    check_bc8565d3c73d_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_bc8565d3c73d_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_bc8565d3c73d_14 (List.replicate 7 .yes) = .clear := by decide
example : check_bc8565d3c73d_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_bc8565d3c73d_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文
第十五条　建立生物多样性保护协调工作机制，依法保护野生动植物，维护生物多样性和物种平衡，应当采取下列措施：
（一）监控野生动植物疫源疫病，防控外来有害物种；
（二）保护珍稀动植物，禁止滥捕滥猎、乱采乱挖；
（三）监控、监测环境对野生动物的影响，保护野生动物栖息地、繁殖地；
（四）法律、法规规定的其他保护措施。
分项义务 · 「建立生物多样性保护协调工作机制，依法保护野生动植物，维护生物多样性和物种平衡，应当采取下列措施：」
-/
def check_bc8565d3c73d_15 := review .obligation 4
theorem rule_bc8565d3c73d_15 (xs : List Item) :
    check_bc8565d3c73d_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bc8565d3c73d_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bc8565d3c73d_15 (List.replicate 4 .yes) = .clear := by decide
example : check_bc8565d3c73d_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_bc8565d3c73d_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文
第十九条　城乡规划建设中，应当遵守下列规定：
（一）最大限度保留、保护原有自然生态要素；
（二）保护具有自然生态系统代表性、重要观赏价值的自然标志物、历史文化街区和历史建筑等历史遗迹；
（三）不得破坏历史文化要素多样性；
（四）法律、法规规定的其他保护要求。
分项义务 · 「城乡规划建设中，应当遵守下列规定：」
-/
def check_bc8565d3c73d_19 := review .obligation 4
theorem rule_bc8565d3c73d_19 (xs : List Item) :
    check_bc8565d3c73d_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bc8565d3c73d_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bc8565d3c73d_19 (List.replicate 4 .yes) = .clear := by decide
example : check_bc8565d3c73d_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_bc8565d3c73d_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文
第二条　本条例适用于本市行政区域内生活垃圾分类投放、收集、运输、处置及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾分类投放、收集、运输、处置及其监督管理等活动。」
-/
def domain_b347e2929cd9_2 : Domain := ⟨"辽宁省", "本溪市", "生活垃圾分类投放、收集、运输、处置及其监督管理等活动", false⟩
def check_b347e2929cd9_2 := route domain_b347e2929cd9_2
theorem rule_b347e2929cd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b347e2929cd9_2 p c fact other = .included ↔ territory domain_b347e2929cd9_2 p c ∧
    fact domain_b347e2929cd9_2.subject = .yes ∧ (domain_b347e2929cd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b347e2929cd9_2 p c fact other
example : check_b347e2929cd9_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_b347e2929cd9_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b347e2929cd9_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文
第十八条　生活垃圾的收集、运输作业，应当遵守下列规定：
（一）使用专用车辆分类收集、运输生活垃圾，实行密闭运输，并安装在线监测系统；
（二）按照规定的时间分类收集、运输至指定场所，不得沿途丢弃、遗撒；
（三）建立台账，记录生活垃圾来源、种类、数量、去向等；
（四）有关生活垃圾分类收集、运输的其他作业要求。
分项义务 · 「生活垃圾的收集、运输作业，应当遵守下列规定：」
-/
def check_b347e2929cd9_18 := review .obligation 4
theorem rule_b347e2929cd9_18 (xs : List Item) :
    check_b347e2929cd9_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b347e2929cd9_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b347e2929cd9_18 (List.replicate 4 .yes) = .clear := by decide
example : check_b347e2929cd9_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_b347e2929cd9_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文
第二条　本市行政区域内发电、变电、电力线路、电力专用通信设施及其辅助设施（以下简称电力设施）的保护，适用本条例。
地域和事项 · 「本市行政区域内发电、变电、电力线路、电力专用通信设施及其辅助设施（以下简称电力设施）的保护，适用本条例。」
-/
def domain_fd4160b97f50_2 : Domain := ⟨"辽宁省", "本溪市", "发电、变电、电力线路、电力专用通信设施及其辅助设施（以下简称电力设施）的保护", false⟩
def check_fd4160b97f50_2 := route domain_fd4160b97f50_2
theorem rule_fd4160b97f50_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd4160b97f50_2 p c fact other = .included ↔ territory domain_fd4160b97f50_2 p c ∧
    fact domain_fd4160b97f50_2.subject = .yes ∧ (domain_fd4160b97f50_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd4160b97f50_2 p c fact other
example : check_fd4160b97f50_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_fd4160b97f50_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd4160b97f50_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文
第二条　本市行政区域内红色资源的调查认定、保护管理、传承利用，适用本条例。
地域和事项 · 「本市行政区域内红色资源的调查认定、保护管理、传承利用，适用本条例。」
-/
def domain_1358dffe842e_2 : Domain := ⟨"辽宁省", "本溪市", "红色资源的调查认定、保护管理、传承利用", false⟩
def check_1358dffe842e_2 := route domain_1358dffe842e_2
theorem rule_1358dffe842e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1358dffe842e_2 p c fact other = .included ↔ territory domain_1358dffe842e_2 p c ∧
    fact domain_1358dffe842e_2.subject = .yes ∧ (domain_1358dffe842e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1358dffe842e_2 p c fact other
example : check_1358dffe842e_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_1358dffe842e_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1358dffe842e_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文
第三条　本条例适用于本市行政区域内从事矿产资源绿色开发与管理等相关活动。
地域和事项 · 「本条例适用于本市行政区域内从事矿产资源绿色开发与管理等相关活动。」
-/
def domain_04824f619835_3 : Domain := ⟨"辽宁省", "本溪市", "从事矿产资源绿色开发与管理等相关活动", false⟩
def check_04824f619835_3 := route domain_04824f619835_3
theorem rule_04824f619835_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04824f619835_3 p c fact other = .included ↔ territory domain_04824f619835_3 p c ∧
    fact domain_04824f619835_3.subject = .yes ∧ (domain_04824f619835_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_04824f619835_3 p c fact other
example : check_04824f619835_3 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_04824f619835_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04824f619835_3 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第二十八条　水库管理机构按照属地管理原则在市、县人民政府的监督指导下，应当履行下列职责：
（一）配合行政主管部门开展监管、执法和水质监测等工作；
（二）对库区管理范围内违反本条例规定的禁止性行为进行劝阻、制止，并及时报告有关部门；
（三）做好水源保护法律、法规的宣传教育；
（四）按照相关法律法规规定做好其他水源保护工作。
分项义务 · 「水库管理机构按照属地管理原则在市、县人民政府的监督指导下，应当履行下列职责：」
-/
def check_ddc9b75de941_28 := review .obligation 4
theorem rule_ddc9b75de941_28 (xs : List Item) :
    check_ddc9b75de941_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ddc9b75de941_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ddc9b75de941_28 (List.replicate 4 .yes) = .clear := by decide
example : check_ddc9b75de941_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_ddc9b75de941_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文
第二条　  本市行政区域内非税收入的征收管理、资金和票据管理及其监督检查，适用本条例。
地域和事项 · 「本市行政区域内非税收入的征收管理、资金和票据管理及其监督检查，适用本条例。」
-/
def domain_2626df5d829c_2 : Domain := ⟨"辽宁省", "本溪市", "非税收入的征收管理、资金和票据管理及其监督检查", false⟩
def check_2626df5d829c_2 := route domain_2626df5d829c_2
theorem rule_2626df5d829c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2626df5d829c_2 p c fact other = .included ↔ territory domain_2626df5d829c_2 p c ∧
    fact domain_2626df5d829c_2.subject = .yes ∧ (domain_2626df5d829c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2626df5d829c_2 p c fact other
example : check_2626df5d829c_2 "辽宁省" "本溪市" (fun _ => .yes) .no = .included := by decide
example : check_2626df5d829c_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2626df5d829c_2 "辽宁省" "本溪市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文
第二十条　环城森林公园内禁止下列行为：
（一）违反规划擅自开发建设；
（二）擅自改变林地用途；
（三）损毁林木、植被、林地；
（四）损毁碑碣、石雕、历史遗迹、地址遗迹、古建筑、各种设施；
（五）开垦林地、挖沙取土、埋坟造墓；
（六）擅自截流、改向、填堵自然水系；
（七）采伐、毁损和擅自移植由市人民政府认定的古树名木；
（八）擅自猎捕保护的野生动物；
（九）在封山禁牧区放牧；
（十）森林防火期内擅自野外用火；
（十一）倾倒垃圾、排放污物；
（十二）随意丢弃生活垃圾和刻写涂画；
（十三）损害自然、人文景观和生态环境的其他行为。
分项禁止 · 「环城森林公园内禁止下列行为：」
-/
def check_98ce71ba8d75_20 := review .prohibition 13
theorem rule_98ce71ba8d75_20 (xs : List Item) :
    check_98ce71ba8d75_20 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_98ce71ba8d75_20 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_98ce71ba8d75_20 (List.replicate 13 .no) = .clear := by decide
example : check_98ce71ba8d75_20 (List.replicate 13 .unknown) = .pending := by decide
example : check_98ce71ba8d75_20 (List.replicate 12 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
