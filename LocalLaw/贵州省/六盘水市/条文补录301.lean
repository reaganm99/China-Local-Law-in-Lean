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

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文
第十一条　景区内禁止下列行为：
（一）在游览区及保护区内砍柴、放牧；
（二）采摘杜鹃花，擅自砍伐、移植杜鹃树木；
（三）擅自采集泥炭、泥炭藓、金发藓等特有植物植被或者揭取草皮、采挖腐殖土；
（四）猎捕、收购、贩运各类野生动物；
（五）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（六）在禁火区内焚香、烧纸、吸烟、燃放烟花爆竹、用火；
（七）损坏景物、公共设施，在景物或者设施上刻划、涂污；
（八）乱扔垃圾；
（九）车辆进入非道路区域行驶、停放；
（十）擅自引进、释放或者丢弃外来物种；
（十一）法律、法规禁止的其他行为。
前款第九项行为，因抢险救灾、应急救援以及经依法批准开展地质勘探、科学考察等活动的车辆除外。
分项禁止 · 「景区内禁止下列行为：」
-/
def check_68ce973a0821_11 := review .prohibition 11
theorem rule_68ce973a0821_11 (xs : List Item) :
    check_68ce973a0821_11 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_68ce973a0821_11 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_68ce973a0821_11 (List.replicate 11 .no) = .clear := by decide
example : check_68ce973a0821_11 (List.replicate 11 .unknown) = .pending := by decide
example : check_68ce973a0821_11 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文
第二十条　在六枝河河道管理范围内，禁止下列行为：
（一）向水体排放油类、酸液、碱液、剧毒废液；
（二）在水体清洗装贮过油类或者有毒有害污染物的车辆和容器；
（三）擅自新建、改建或者扩建排污口；
（四）破坏水利设施；
（五）建设妨碍行洪的建筑物、构筑物；
（六）种植阻碍行洪的林木、高秆作物或者擅自围垦河道；
（七）弃置矿渣、石渣、煤灰、泥土、秸秆等；
（八）丢弃农药、农药包装物或者清洗施药器械；
（九）非法捕捞；
（十）直排畜禽粪污；
（十一）乱扔动物尸体；
（十二）倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；
（十三）法律、法规禁止的其他行为。
分项禁止 · 「在六枝河河道管理范围内，禁止下列行为：」
-/
def check_e150380bf383_20 := review .prohibition 13
theorem rule_e150380bf383_20 (xs : List Item) :
    check_e150380bf383_20 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_e150380bf383_20 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_e150380bf383_20 (List.replicate 13 .no) = .clear := by decide
example : check_e150380bf383_20 (List.replicate 13 .unknown) = .pending := by decide
example : check_e150380bf383_20 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文
第十一条　编制管廊专项规划，应当符合下列要求：
（一）结合城市新建区域、各类园区、成片开发区等区域开发，同步规划、同步建设；
（二）结合轨道交通建设、地下道路建设和地下空间开发，同步规划、同步建设；
（三）结合城市更新、新建或者改建道路、新建或者改造市政管网以及高压架空线路入地等，统筹安排管廊建设；
（四）兼顾海绵城市建设、人防以及其他特殊需要，适当预留管廊空间和容量；
（五）符合环境保护和地质灾害防治的要求。
分项义务 · 「编制管廊专项规划，应当符合下列要求：」
-/
def check_370a73ff2613_11 := review .obligation 5
theorem rule_370a73ff2613_11 (xs : List Item) :
    check_370a73ff2613_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_370a73ff2613_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_370a73ff2613_11 (List.replicate 5 .yes) = .clear := by decide
example : check_370a73ff2613_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_370a73ff2613_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第二十九条　管理责任人应当遵守下列规定：
（一）建立生活垃圾分类日常管理制度，明确相关人员责任和分类投放要求；
（二）按照规定设置生活垃圾分类收集点位，配备分类收集容器并保持正常使用；
（三）开展生活垃圾分类知识宣传，引导、监督单位、家庭和个人分类投放生活垃圾，对不符合分类投放要求的行为予以劝告、制止；
（四）将分类投放的生活垃圾交由符合规定的单位分类收集、运输、处理；
（五）建立生活垃圾分类投放管理台账，记录责任区内产生的生活垃圾类别、数量、去向等情况；
（六）法律、法规的其他规定。
分项义务 · 「管理责任人应当遵守下列规定：」
-/
def check_df16c6745c49_29 := review .obligation 6
theorem rule_df16c6745c49_29 (xs : List Item) :
    check_df16c6745c49_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_df16c6745c49_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_df16c6745c49_29 (List.replicate 6 .yes) = .clear := by decide
example : check_df16c6745c49_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_df16c6745c49_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第三十三条　收集、运输服务企业应当遵守下列规定：
（一）根据生活垃圾的类别、数量，配备与可回收物、有害垃圾、厨余垃圾、其他垃圾相匹配的分类收集、密闭运输功能的作业车辆，按照规定喷涂标识、配备作业人员；
（二）向社会公布收集时间和联系方式；
（三）按照规定的时间、频次、路线和作业技术规程，将生活垃圾分类收集、运输到指定处理场所，并保持车辆外观整洁；
（四）收集、运输作业完成后，及时对收集、运输设施、场地和周边环境进行清理、保洁；
（五）运输过程中不得随意倾倒、堆放、丢弃、抛撒、遗撒生活垃圾和滴漏渗滤液；
（六）建立管理台账，如实记录生活垃圾来源、种类、数量、去向等情况；
（七）不得擅自停止收集、运输；
（八）法律、法规的其他规定。
分项义务 · 「收集、运输服务企业应当遵守下列规定：」
-/
def check_df16c6745c49_33 := review .obligation 8
theorem rule_df16c6745c49_33 (xs : List Item) :
    check_df16c6745c49_33 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_df16c6745c49_33 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_df16c6745c49_33 (List.replicate 8 .yes) = .clear := by decide
example : check_df16c6745c49_33 (List.replicate 8 .unknown) = .pending := by decide
example : check_df16c6745c49_33 (List.replicate 7 .no) = .wrongCount := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第三十七条　处理服务企业应当遵守下列规定：
（一）配置相应处理设施及其管理操作人员，保证设施正常运行；
（二）按照规定的时间和要求接收生活垃圾；
（三）按照规定的技术标准、规范处理生活垃圾；
（四）按照规定对生活垃圾处理过程中产生的污水、废气、废渣等进行处理，防止二次污染；
（五）按照规定定期监测水、气、土壤等环境影响，检测评价生活垃圾处理设施的性能和环保指标，并将监测情况和检测评价结果报所在地县级人民政府环境卫生主管部门、生态环境主管部门；
（六）建立管理台账，如实记录生活垃圾来源、种类、数量和处理情况；
（七）不得擅自关闭、闲置或者拆除生活垃圾处理设施、场所；
（八）法律、法规的其他规定。
分项义务 · 「处理服务企业应当遵守下列规定：」
-/
def check_df16c6745c49_37 := review .obligation 8
theorem rule_df16c6745c49_37 (xs : List Item) :
    check_df16c6745c49_37 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_df16c6745c49_37 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_df16c6745c49_37 (List.replicate 8 .yes) = .clear := by decide
example : check_df16c6745c49_37 (List.replicate 8 .unknown) = .pending := by decide
example : check_df16c6745c49_37 (List.replicate 7 .no) = .wrongCount := by decide

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文
第二条　本条例适用于本市行政区域内机动车和非道路移动机械排气污染的防治。
地域和事项 · 「本条例适用于本市行政区域内机动车和非道路移动机械排气污染的防治。」
-/
def domain_1967c8443af3_2 : Domain := ⟨"贵州省", "六盘水市", "机动车和非道路移动机械排气污染的防治", false⟩
def check_1967c8443af3_2 := route domain_1967c8443af3_2
theorem rule_1967c8443af3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1967c8443af3_2 p c fact other = .included ↔ territory domain_1967c8443af3_2 p c ∧
    fact domain_1967c8443af3_2.subject = .yes ∧ (domain_1967c8443af3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1967c8443af3_2 p c fact other
example : check_1967c8443af3_2 "贵州省" "六盘水市" (fun _ => .yes) .no = .included := by decide
example : check_1967c8443af3_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1967c8443af3_2 "贵州省" "六盘水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文
第二条　本市行政区域内海绵城市的规划与建设、运营与维护、管理与监督等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划与建设、运营与维护、管理与监督等活动，适用本条例。」
-/
def domain_e478f5c14a75_2 : Domain := ⟨"贵州省", "六盘水市", "海绵城市的规划与建设、运营与维护、管理与监督等活动", false⟩
def check_e478f5c14a75_2 := route domain_e478f5c14a75_2
theorem rule_e478f5c14a75_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e478f5c14a75_2 p c fact other = .included ↔ territory domain_e478f5c14a75_2 p c ∧
    fact domain_e478f5c14a75_2.subject = .yes ∧ (domain_e478f5c14a75_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e478f5c14a75_2 p c fact other
example : check_e478f5c14a75_2 "贵州省" "六盘水市" (fun _ => .yes) .no = .included := by decide
example : check_e478f5c14a75_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e478f5c14a75_2 "贵州省" "六盘水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第二条　本市行政区域内集中式饮用水水源的保护和管理，适用本条例。
本条例所称集中式饮用水水源，是指进入输水管网且供水人口在一千人以上的地表水饮用水水源和地下水饮用水水源。
地域和事项 · 「本市行政区域内集中式饮用水水源的保护和管理，适用本条例。」
-/
def domain_057b76f6d51c_2 : Domain := ⟨"贵州省", "六盘水市", "集中式饮用水水源的保护和管理", false⟩
def check_057b76f6d51c_2 := route domain_057b76f6d51c_2
theorem rule_057b76f6d51c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_057b76f6d51c_2 p c fact other = .included ↔ territory domain_057b76f6d51c_2 p c ∧
    fact domain_057b76f6d51c_2.subject = .yes ∧ (domain_057b76f6d51c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_057b76f6d51c_2 p c fact other
example : check_057b76f6d51c_2 "贵州省" "六盘水市" (fun _ => .yes) .no = .included := by decide
example : check_057b76f6d51c_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_057b76f6d51c_2 "贵州省" "六盘水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第二十五条　县级以上人民政府其他相关部门在集中式饮用水水源保护中应当履行下列职责：
（一）水务主管部门负责集中式饮用水水源工程建设的监督管理及水资源的统一配置、调度，根据水污染防治职能职责做好集中式饮用水水源保护工作；
（二）农业农村主管部门负责集中式饮用水水源保护区农业面源污染防治、监督管理保护区内渔业、畜禽养殖、农业种植等活动，引导发展绿色产业；
（三）林业主管部门负责集中式饮用水水源保护区自然植被的保护和水源涵养林的建设等工作；
（四）自然资源主管部门负责依据国土空间规划，加强集中式饮用水水源保护区、准保护区土地利用的规划工作，对集中式饮用水水源保护区、准保护区内矿产开发和违法用地进行监督管理；
发展改革、公安、财政、交通运输、住房城乡建设、卫生健康、市场监管、城市综合执法等相关主管部门应当根据各自职责做好集中式饮用水水源保护相关工作。
分项义务 · 「县级以上人民政府其他相关部门在集中式饮用水水源保护中应当履行下列职责：」
-/
def check_057b76f6d51c_25 := review .obligation 4
theorem rule_057b76f6d51c_25 (xs : List Item) :
    check_057b76f6d51c_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_057b76f6d51c_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_057b76f6d51c_25 (List.replicate 4 .yes) = .clear := by decide
example : check_057b76f6d51c_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_057b76f6d51c_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第二十六条　乡镇人民政府在集中式饮用水水源保护中应当履行下列职责：
（一）建立集中式饮用水水源检查巡查制度，负责保护区的安全巡查、卫生保洁；
（二）管理和维护集中式饮用水水源环境保护设施和设备；
（三）对污染水源和擅自改变、破坏保护区的环境保护设施和设备等行为进行劝阻、制止，并及时向县级以上人民政府有关部门报告；
（四）配合县级以上人民政府有关部门开展集中式饮用水水源保护与治理；
（五）其他应当履行的职责。
分项义务 · 「乡镇人民政府在集中式饮用水水源保护中应当履行下列职责：」
-/
def check_057b76f6d51c_26 := review .obligation 5
theorem rule_057b76f6d51c_26 (xs : List Item) :
    check_057b76f6d51c_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_057b76f6d51c_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_057b76f6d51c_26 (List.replicate 5 .yes) = .clear := by decide
example : check_057b76f6d51c_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_057b76f6d51c_26 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
