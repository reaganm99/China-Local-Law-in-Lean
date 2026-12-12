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

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文
第二条　本市行政区域内养老机构的规划建设、运营服务、扶持保障和监督管理等活动，适用本条例。
本条例所称养老机构，是指依法办理登记，为老年人提供全日集中住宿和照料护理服务，且床位数达到国家规定标准的机构。根据服务对象和设施条件，养老机构分为兜底保障型、普惠支持型、完全市场型三种类型。
本条例所称养老服务设施，是指专门为老年人提供生活照料、康复护理、文化娱乐等养老服务的房屋和场所，包括机构养老服务设施和社区养老服务设施。
地域和事项 · 「本市行政区域内养老机构的规划建设、运营服务、扶持保障和监督管理等活动，适用本条例。」
-/
def domain_5c7da169b3a0_2 : Domain := ⟨"四川省", "遂宁市", "养老机构的规划建设、运营服务、扶持保障和监督管理等活动", false⟩
def check_5c7da169b3a0_2 := route domain_5c7da169b3a0_2
theorem rule_5c7da169b3a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c7da169b3a0_2 p c fact other = .included ↔ territory domain_5c7da169b3a0_2 p c ∧
    fact domain_5c7da169b3a0_2.subject = .yes ∧ (domain_5c7da169b3a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c7da169b3a0_2 p c fact other
example : check_5c7da169b3a0_2 "四川省" "遂宁市" (fun _ => .yes) .no = .included := by decide
example : check_5c7da169b3a0_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c7da169b3a0_2 "四川省" "遂宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第十八条　独立公共停车场、配建公共停车场、临时公共停车场的经营管理应当遵守下列规定：
（一）建立健全车辆停放、收费、设施维护、安全保障等管理制度；
（二）按照规范标准设置和维护停车场标志牌、出入口标志、行驶导向标志、弯道安全照视镜、坡（通）道防滑线、停车位标线、道闸、视频监控等保障设施，确保其正常使用；
（三）在显著位置公示停车场名称、停放车型、车位数量、收费标准和监督电话等信息，收费标准包括服务项目、服务内容、计价方法和本条例第十七条中免费情形；
（四）管理服务人员佩戴规范的服务标志，引导车辆有序停放，维护停放秩序；
（五）设置合格计时装置，按照规定收取停车费用，出具合法的收费凭证；依法催收欠交的停车服务费用；
（六）履行场内安全管理职责，发生洪（涝）灾、火险、盗抢及场内交通事故等情况时，应当采取紧急处置措施并及时向有关部门报告；
（七）将停车场信息接入智慧化城市停车信息综合管理服务平台，实时准确上传停车泊位动态信息、收费标准等数据；
（八）法律、法规的其他规定。
分项义务 · 「独立公共停车场、配建公共停车场、临时公共停车场的经营管理应当遵守下列规定：」
-/
def check_fe72df39421f_18 := review .obligation 8
theorem rule_fe72df39421f_18 (xs : List Item) :
    check_fe72df39421f_18 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fe72df39421f_18 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fe72df39421f_18 (List.replicate 8 .yes) = .clear := by decide
example : check_fe72df39421f_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_fe72df39421f_18 (List.replicate 7 .no) = .wrongCount := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第十九条　机动车停放应当遵守下列规定：
（一）按照停车场管理规定和停车泊位标识有序停放车辆；
（二）正确使用停车设施、设备；
（三）在收费停车泊位停放车辆的，按照公示计费标准及时支付停车费用；
（四）在限时道路停车泊位停放的，不得超时限停车；
（五）占用免费停车泊位停车，不得超过规定时间；
（六）不得违规占用车行道、人行通道、消防通道、无障碍通道、无障碍停车泊位等；
（七）法律、法规的其他规定。
分项义务 · 「机动车停放应当遵守下列规定：」
-/
def check_fe72df39421f_19 := review .obligation 7
theorem rule_fe72df39421f_19 (xs : List Item) :
    check_fe72df39421f_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fe72df39421f_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fe72df39421f_19 (List.replicate 7 .yes) = .clear := by decide
example : check_fe72df39421f_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_fe72df39421f_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第二十条　任何单位和个人不得实施下列行为：
（一）擅自将按照规划建成的独立、配建公共停车场停止使用或者改作他用；
（二）擅自施划道路停车泊位；
（三）擅自使用地桩、地锁、锥筒、道闸、进出车辆号牌识别系统等固定、可移动障碍物及其他方式占用道路停车泊位，影响道路停车泊位正常使用；
（四）违法占用停车泊位从事销售、堆放物品以及车辆修理、装饰、清洗等经营活动；
（五）破坏停车场地及配套设施、设备；
（六）其他妨碍机动车停放或者通行的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_fe72df39421f_20 := review .prohibition 6
theorem rule_fe72df39421f_20 (xs : List Item) :
    check_fe72df39421f_20 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_fe72df39421f_20 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_fe72df39421f_20 (List.replicate 6 .no) = .clear := by decide
example : check_fe72df39421f_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_fe72df39421f_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文
第十九条　管理责任人履行下列职责：
（一）公示不同类别生活垃圾的投放时间、地点和方式；
（二）规范设置生活垃圾分类投放点和收集容器，及时维护更新，保持正常使用和整洁卫生；
（三）开展生活垃圾分类宣传，指导、监督分类投放，组织开展分类收集；
（四）建立管理台账，如实记录责任区生活垃圾来源、类别、数量、去向等情况；
（五）将已分类的生活垃圾交由符合规定的单位收集、运输；
（六）及时劝阻不按规定分类投放生活垃圾的行为；
（七）及时制止翻拣、混合已分类生活垃圾的行为；
（八）法律法规规定的其他职责。
分项义务 · 「管理责任人履行下列职责：」
-/
def check_b6a3b6533ec8_19 := review .obligation 8
theorem rule_b6a3b6533ec8_19 (xs : List Item) :
    check_b6a3b6533ec8_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b6a3b6533ec8_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b6a3b6533ec8_19 (List.replicate 8 .yes) = .clear := by decide
example : check_b6a3b6533ec8_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_b6a3b6533ec8_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第十一条　市、县（区）人民政府和市人民政府派出机构应当按照便民、合理原则，统筹规划农（集）贸市场（摊点），完善配套设施。农（集）贸市场（摊点）应当符合下列要求：
（一）合理布置功能区，保持整洁，定时定点经营，不影响消防安全等公共利益；
（二）配置垃圾收集容器，采取有效措施防止油污、污水和垃圾污染环境；
（三）活禽、活畜、水产品进行定点隔离屠宰，并配备污物（水）处置和消毒设施。
分项义务 · 「农（集）贸市场（摊点）应当符合下列要求：」
-/
def check_7a4e2b8569ae_11 := review .obligation 3
theorem rule_7a4e2b8569ae_11 (xs : List Item) :
    check_7a4e2b8569ae_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7a4e2b8569ae_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7a4e2b8569ae_11 (List.replicate 3 .yes) = .clear := by decide
example : check_7a4e2b8569ae_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_7a4e2b8569ae_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第十三条　任何单位和个人应当保护城市照明设施，不得实施下列行为：
（一）在城市照明设施上刻划、涂污；
（二）在城市照明设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；
（三）擅自在城市照明设施上张贴、悬挂、设置宣传品和广告；
（四）擅自在城市照明设施上接用电源、架设线缆或者安置其他设施；
（五）擅自迁移或者拆除城市照明设施；
（六）影响城市照明设施正常运行的其他行为。
分项禁止 · 「任何单位和个人应当保护城市照明设施，不得实施下列行为：」
-/
def check_7a4e2b8569ae_13 := review .prohibition 6
theorem rule_7a4e2b8569ae_13 (xs : List Item) :
    check_7a4e2b8569ae_13 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_7a4e2b8569ae_13 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_7a4e2b8569ae_13 (List.replicate 6 .no) = .clear := by decide
example : check_7a4e2b8569ae_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_7a4e2b8569ae_13 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第十五条　市容环境卫生管理实行责任区制度。市容环卫行政主管部门应当合理划定责任区域，明确责任人和监管单位。
市容环境卫生责任人在责任区内应当履行下列责任：
（一）保持市容整洁，无乱停车、乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）保持水域洁净，无漂浮垃圾，岸边无堆放垃圾；
（四）保持无扬尘，无焚烧烟尘污染，无恶臭污染，噪声、餐饮油烟排放达标；
（五）按照规定设置环境卫生设施，保持其整洁、完好；
（六）法律法规规定的其他责任。
市容环境卫生责任人对责任区内违反市容环境卫生管理规定的行为，应当予以制止，并要求行为人清理；行为人拒绝清理的，应当向城市管理综合行政执法部门举报，并协助查处。
分项义务 · 「市容环境卫生责任人在责任区内应当履行下列责任：」
-/
def check_7a4e2b8569ae_15 := review .obligation 6
theorem rule_7a4e2b8569ae_15 (xs : List Item) :
    check_7a4e2b8569ae_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7a4e2b8569ae_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7a4e2b8569ae_15 (List.replicate 6 .yes) = .clear := by decide
example : check_7a4e2b8569ae_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_7a4e2b8569ae_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第二十条　建设工程施工现场管理应当符合下列要求：
（一）施工现场实行围挡封闭，出入口、主要道路、加工区等采取硬化处理措施，出入口位置配备车辆冲洗设施，对驶离工地的车辆进行冲洗；
（二）施工现场采取洒水、覆盖、铺装、绿化等降尘措施；
（三）工程竣工后，及时清理和平整场地；
（四）施工现场出入口设置视频监控设施；
（五）施工现场围挡墙体与美化城市街景相结合，并按照要求设置公益广告；影响交通安全的，应当征得公安机关交通管理部门的同意，并按照规定设置交通引导标志、安全警示标志，公示交通恢复时间。
分项义务 · 「建设工程施工现场管理应当符合下列要求：」
-/
def check_7a4e2b8569ae_20 := review .obligation 5
theorem rule_7a4e2b8569ae_20 (xs : List Item) :
    check_7a4e2b8569ae_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7a4e2b8569ae_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7a4e2b8569ae_20 (List.replicate 5 .yes) = .clear := by decide
example : check_7a4e2b8569ae_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_7a4e2b8569ae_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第三十条　除依法从事教学、科研或者其他法律法规允许的活动外，禁止在城市建成区内饲养家禽家畜。
饲养犬只应当按照有关法律法规的规定进行检疫、登记。城市建成区内，禁止饲养烈性犬只和大型犬只。
携带犬只外出应当遵守下列规定：
（一）束以犬链（绳）；
（二）及时清除犬只排泄物；
（三）除导盲犬、扶助犬、警犬外，禁止携带犬只乘坐公共交通工具或者进入办公区、学校、医院、影剧院等封闭性公共场所。
畜禽防疫主管部门负责犬只免疫、检疫。公安机关负责犬只登记，查处违法养犬。城市管理综合行政执法部门负责查处敞放犬只、违法携带犬只进入封闭性公共场所等行为。
分项义务 · 「携带犬只外出应当遵守下列规定：」
-/
def check_7a4e2b8569ae_30 := review .obligation 3
theorem rule_7a4e2b8569ae_30 (xs : List Item) :
    check_7a4e2b8569ae_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7a4e2b8569ae_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7a4e2b8569ae_30 (List.replicate 3 .yes) = .clear := by decide
example : check_7a4e2b8569ae_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_7a4e2b8569ae_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第四十九条　驾驶电动车应当遵守下列规定：
（一）禁止驾驶非法拼改装的电动车；
（二）禁止酒后驾驶；
（三）遵守交通信号，服从交通管理人员指挥；
（四）遵守道路交通安全法律法规的相关规定。
公安机关交通管理部门根据道路和交通流量等具体情况，可以依法实行交通管制，限制或者禁止电动车在特定区域、时段或者路段通行。
分项义务 · 「驾驶电动车应当遵守下列规定：」
-/
def check_7a4e2b8569ae_49 := review .obligation 4
theorem rule_7a4e2b8569ae_49 (xs : List Item) :
    check_7a4e2b8569ae_49 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7a4e2b8569ae_49 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7a4e2b8569ae_49 (List.replicate 4 .yes) = .clear := by decide
example : check_7a4e2b8569ae_49 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a4e2b8569ae_49 (List.replicate 3 .no) = .wrongCount := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第五条　市、县（市、区）住房城乡建设主管部门负责物业管理活动的指导和监督管理，履行下列职责：
（一）指导、监督物业服务人的物业管理活动；
（二）指导、监督物业服务行业组织开展行业自律和服务工作；
（三）对建筑物及其附属设施维修资金的管理、使用进行指导和监督；
（四）负责全市统一的物业管理信息平台的建设、运行、维护等工作；
（五）宣传物业管理相关法律法规、政策；
（六）组织街道办事处（乡镇人民政府）、居（村）民委员会、业主委员会及物业服务人等开展培训；
（七）法律法规规定的其他职责。
县（市、区）住房城乡建设主管部门除履行第一款规定的职责外，负责指导、督促街道办事处（乡镇人民政府）做好物业管理活动的监督工作，对物业服务区域、临时管理规约、物业承接查验文件、物业服务合同等进行备案。
分项义务 · 「市、县（市、区）住房城乡建设主管部门负责物业管理活动的指导和监督管理，履行下列职责：」
-/
def check_8fcc0df56b5b_5 := review .obligation 7
theorem rule_8fcc0df56b5b_5 (xs : List Item) :
    check_8fcc0df56b5b_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8fcc0df56b5b_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8fcc0df56b5b_5 (List.replicate 7 .yes) = .clear := by decide
example : check_8fcc0df56b5b_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_8fcc0df56b5b_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第七条　街道办事处（乡镇人民政府）应当履行下列职责：
（一）组织、指导、协调、监督本辖区内业主大会的设立和业主委员会选举、换届及规范化运行；
（二）组织建立物业管理委员会，指导、监督物业管理委员会依法履行职责；
（三）指导业主实施自行管理；
（四）对业主共有资金使用和收支情况开展检查并公示检查情况；
（五）落实应急物业服务机制，确定应急物业服务人；
（六）指导和监督物业服务项目的移交；
（七）法律法规规定的与物业管理活动相关的其他职责。
街道办事处（乡镇人民政府）应当运用全市统一的物业管理信息平台，开展物业管理活动相关工作。
街道办事处（乡镇人民政府）应当建立物业管理联席会议制度。物业管理联席会议由街道办事处（乡镇人民政府）负责召集，住房城乡建设、公安、城市管理执法、市场监管、消防救援等主管部门和居（村）民委员会、人民调解组织、业主或者业主委员会、物业服务人、专业经营单位等各方代表参加，具体解决物业管理及其监督管理活动中的相关问题。
居（村）民委员会依法协助街道办事处（乡镇人民政府）做好辖区内物业管理相关工作。
分项义务 · 「街道办事处（乡镇人民政府）应当履行下列职责：」
-/
def check_8fcc0df56b5b_7 := review .obligation 7
theorem rule_8fcc0df56b5b_7 (xs : List Item) :
    check_8fcc0df56b5b_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8fcc0df56b5b_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8fcc0df56b5b_7 (List.replicate 7 .yes) = .clear := by decide
example : check_8fcc0df56b5b_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_8fcc0df56b5b_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文
第六条　市人民政府、船山区人民政府和三园区管委会有关部门在观音湖保护和管理中依法履行下列职责：
（一）自然资源和规划部门负责观音湖保护规划的编制、建设项目规划审批工作；
（二）生态环境部门负责观音湖水环境保护监督管理、水质监测、环境监察工作；
（三）水行政部门负责观音湖水资源、河道及其岸线的保护和监督管理工作；
（四）交通运输部门负责观音湖航道、码头、浮动设施、船舶、水上交通安全和水陆运输等管理工作；
（五）住房和城乡建设部门负责建设城镇污水集中处理设施及配套管网，并加强对城镇污水集中处理设施运营的监督管理工作；
（六）文化广电旅游部门负责观音湖文化旅游资源规划开发的业务指导、文化旅游产品的宣传营销和文化旅游行业的监督管理工作。
发展改革、公安、林业、农业农村、应急管理等部门依照各自职责，做好观音湖保护和管理相关工作。
分项义务 · 「市人民政府、船山区人民政府和三园区管委会有关部门在观音湖保护和管理中依法履行下列职责：」
-/
def check_9e0923b58264_6 := review .obligation 6
theorem rule_9e0923b58264_6 (xs : List Item) :
    check_9e0923b58264_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9e0923b58264_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9e0923b58264_6 (List.replicate 6 .yes) = .clear := by decide
example : check_9e0923b58264_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_9e0923b58264_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文
第五条　市、县（市、区）人民政府相关部门在集中式饮用水水源保护中履行下列职责：
（一）生态环境主管部门负责集中式饮用水水源污染防治的统一监督管理，监测、评估水源保护区的环境质量，依法处理影响水源水质的污染物排放行为；
（二）水行政主管部门负责水资源的合理配置，指导取水工程建设与管护，加强水源地的水土保持；
（三）农业农村主管部门负责对畜禽养殖业、种植业和渔业的监督管理，防止农药、化肥、农膜、畜禽粪便污染饮用水水源。
发展改革、自然资源和规划、住房城乡建设、交通运输、公安、林业、民政、应急管理、卫生健康等部门以及集中式饮用水水源管理机构，按照各自职责，依法做好集中式饮用水水源保护工作。
分项义务 · 「市、县（市、区）人民政府相关部门在集中式饮用水水源保护中履行下列职责：」
-/
def check_8b097fe53623_5 := review .obligation 3
theorem rule_8b097fe53623_5 (xs : List Item) :
    check_8b097fe53623_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8b097fe53623_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8b097fe53623_5 (List.replicate 3 .yes) = .clear := by decide
example : check_8b097fe53623_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_8b097fe53623_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文
第二十条　集中式饮用水水源二级保护区内，除遵守本条例第十九条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建排放污染物的建设项目；已建成的排放污染物的建设项目，由县级以上地方人民政府责令拆除或者关闭；
（二）禁止从事经营性取土和采石（砂）等活动；
（三）禁止围水造田；
（四）禁止使用农药；禁止丢弃农药、农药包装物或者清洗施药器械；限制使用化肥；
（五）禁止新建、扩建坟墓；
（六）禁止丢弃及掩埋动物尸体；
（七）禁止从事网箱养殖、施肥养鱼和超标准养殖等污染饮用水水体的活动；
（八）从事旅游等活动的，应当按照规定采取措施，防止污染饮用水水体；
（九）道路、桥梁、码头及其他可能威胁饮用水水源安全的设施或者装置，应当设置独立的污染物收集、排放和处理系统及隔离设施。
分项义务 · 「集中式饮用水水源二级保护区内，除遵守本条例第十九条规定外，还应当遵守下列规定：」
-/
def check_8b097fe53623_20 := review .obligation 9
theorem rule_8b097fe53623_20 (xs : List Item) :
    check_8b097fe53623_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8b097fe53623_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8b097fe53623_20 (List.replicate 9 .yes) = .clear := by decide
example : check_8b097fe53623_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_8b097fe53623_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文
第二十一条　集中式饮用水水源一级保护区内，除遵守本条例第十九条和第二十条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；已建成的与供水设施和保护水源无关的建设项目，由县级以上地方人民政府责令拆除或者关闭；
（二）禁止使用化肥；
（三）禁止设置畜禽养殖场；
（四）禁止与保护水源无关的船舶停靠、装卸；
（五）禁止在水体清洗机动车辆；
（六）禁止从事旅游、游泳、垂钓或者其他污染饮用水水体的活动。
分项义务 · 「集中式饮用水水源一级保护区内，除遵守本条例第十九条和第二十条规定外，还应当遵守下列规定：」
-/
def check_8b097fe53623_21 := review .obligation 6
theorem rule_8b097fe53623_21 (xs : List Item) :
    check_8b097fe53623_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8b097fe53623_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8b097fe53623_21 (List.replicate 6 .yes) = .clear := by decide
example : check_8b097fe53623_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_8b097fe53623_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文
第二十四条　集中式饮用水取（供）水单位应当履行下列职责：
（一）建立健全水源水质监测制度和水质定期检测报告制度，实施实时监测；
（二）定期检查维护取（供）水设施；
（三）发现取水口水质不符合饮用水水源水质标准或者供水水质不符合饮用水卫生标准的，应当及时采取相应措施，并向所在地市、县（市、区）供水主管部门报告；
（四）法律、法规规定的其他职责。
分项义务 · 「集中式饮用水取（供）水单位应当履行下列职责：」
-/
def check_8b097fe53623_24 := review .obligation 4
theorem rule_8b097fe53623_24 (xs : List Item) :
    check_8b097fe53623_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8b097fe53623_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8b097fe53623_24 (List.replicate 4 .yes) = .clear := by decide
example : check_8b097fe53623_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_8b097fe53623_24 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
