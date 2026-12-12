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

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第二十一条　运输农村生活垃圾应当遵守下列规定：
（一）按照指定时间、路线运输；
（二）运输车辆应当密闭、完好、整洁，不得丢弃、扬撒、遗漏垃圾或者滴漏污水；
（三）及时清理作业场地，保持垃圾收集点、收集容器、垃圾转运站和周边环境干净整洁；
（四）已分类的垃圾，不得混合收运；
（五）法律法规的其他规定。
垃圾运输车辆应当安装监控系统，纳入全市城乡环境卫生设施一体化信息平台监控系统进行统一监管。
分项义务 · 「运输农村生活垃圾应当遵守下列规定：」
-/
def check_b4f1c5c264b9_21 := review .obligation 5
theorem rule_b4f1c5c264b9_21 (xs : List Item) :
    check_b4f1c5c264b9_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b4f1c5c264b9_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b4f1c5c264b9_21 (List.replicate 5 .yes) = .clear := by decide
example : check_b4f1c5c264b9_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4f1c5c264b9_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第三十六条　畜禽养殖专业户从事养殖活动，应当遵守下列规定：
（一）符合畜牧业发展规划、畜禽养殖污染防治规划；
（二）满足动物防疫条件要求；
（三）符合环境保护管理要求；
（四）符合土地管理规定；
（五）法律法规规定的其他要求。
分项义务 · 「畜禽养殖专业户从事养殖活动，应当遵守下列规定：」
-/
def check_b4f1c5c264b9_36 := review .obligation 5
theorem rule_b4f1c5c264b9_36 (xs : List Item) :
    check_b4f1c5c264b9_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b4f1c5c264b9_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b4f1c5c264b9_36 (List.replicate 5 .yes) = .clear := by decide
example : check_b4f1c5c264b9_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4f1c5c264b9_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第二十条　地下管线工程建设单位应当履行下列职责：
（一）向地下管线工程的设计、施工单位提供真实、准确、完整的地下管线现状资料；
（二）通知相关地下管线产权、管理单位做好施工现场地下管线设施的监护工作；
（三）需要迁移、变更已有地下管线的，应当征得地下管线产权、管理单位同意，并依法办理相关手续；
（四）在地下管线工程施工完成后应当检测管道安装质量，确保达到国家有关标准、规范要求；
（五）负责地下管线工程资料的收集和归档工作；
（六）法律、法规规定的其他职责。
分项义务 · 「地下管线工程建设单位应当履行下列职责：」
-/
def check_5791222809b9_20 := review .obligation 6
theorem rule_5791222809b9_20 (xs : List Item) :
    check_5791222809b9_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5791222809b9_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5791222809b9_20 (List.replicate 6 .yes) = .clear := by decide
example : check_5791222809b9_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_5791222809b9_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第二十二条　地下管线工程施工单位应当履行下列职责：
（一）按照经审查通过的施工图设计文件、工期以及有关技术规范和操作规程进行施工，设置有关警示标志；
（二）设置施工标志牌，标明地下管线工程建设单位、施工单位、施工期限、负责人和联系电话等内容；
（三）文明施工，执行扬尘、噪声防治措施以及生态保护措施；
（四）发现城市地下管线资料有未标注或标注与实际情况不符的，应当立即停止施工，及时向建设单位报告；
（五）施工可能对其他管线或者市政、绿化、人防工程、文物及其他建筑物、构筑物等造成影响的，应当事先会同相关管理部门确定保护措施；
（六）因施工造成有关设施损坏的，应当立即停工，并及时通知有关单位抢修，发生的费用由责任单位承担；
（七）配合地下管线工程建设单位在管线覆土前完成测量工作；
（八）收集和整理地下管线工程项目资料，向地下管线工程建设单位提供完整规范的管线工程竣工图；
（九）法律、法规规定的其他职责。
分项义务 · 「地下管线工程施工单位应当履行下列职责：」
-/
def check_5791222809b9_22 := review .obligation 9
theorem rule_5791222809b9_22 (xs : List Item) :
    check_5791222809b9_22 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5791222809b9_22 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5791222809b9_22 (List.replicate 9 .yes) = .clear := by decide
example : check_5791222809b9_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_5791222809b9_22 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_614c6c0a2801_2 : Domain := ⟨"四川省", "宜宾市", "的文明行为促进工作", false⟩
def check_614c6c0a2801_2 := route domain_614c6c0a2801_2
theorem rule_614c6c0a2801_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_614c6c0a2801_2 p c fact other = .included ↔ territory domain_614c6c0a2801_2 p c ∧
    fact domain_614c6c0a2801_2.subject = .yes ∧ (domain_614c6c0a2801_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_614c6c0a2801_2 p c fact other
example : check_614c6c0a2801_2 "四川省" "宜宾市" (fun _ => .yes) .no = .included := by decide
example : check_614c6c0a2801_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_614c6c0a2801_2 "四川省" "宜宾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文
第二十四条　经营性机动车停车设施的经营者应当遵守下列规定：
（一）制定车辆停放、安全保障等管理制度，并在场所显著位置明示；
（二）规范配置监控、照明、消防等设施，保证其正常使用；
（三）配建停车引导设施、进出车辆信息采集以及号牌识别等智能停车配套系统；
（四）在显著位置明示停车设施名称、服务项目、收费标准、停车泊位数量以及服务和监督电话；
（五）按照公告的标准收费，并出具合法票据；
（六）配有相应的工作人员，维护停车秩序；
（七）法律法规其他相关规定。
分项义务 · 「经营性机动车停车设施的经营者应当遵守下列规定：」
-/
def check_2cebf5a3fb07_24 := review .obligation 7
theorem rule_2cebf5a3fb07_24 (xs : List Item) :
    check_2cebf5a3fb07_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2cebf5a3fb07_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2cebf5a3fb07_24 (List.replicate 7 .yes) = .clear := by decide
example : check_2cebf5a3fb07_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_2cebf5a3fb07_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文
第二十六条　机动车驾驶人在道路临时停车泊位停车，应当遵守下列规定：
（一）在允许的时段停车；
（二）在停车泊位标线内按照标识指示方向停车，无标识指示的，按照顺行方向停车；
（三）按照允许的车辆类型停车；
（四）按照规定使用道路临时停车泊位设施设备；
（五）因交通管制、突发事件处置、应急抢险等需要驶离的，应当服从处置要求；
（六）法律法规其他相关规定。
分项义务 · 「机动车驾驶人在道路临时停车泊位停车，应当遵守下列规定：」
-/
def check_2cebf5a3fb07_26 := review .obligation 6
theorem rule_2cebf5a3fb07_26 (xs : List Item) :
    check_2cebf5a3fb07_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2cebf5a3fb07_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2cebf5a3fb07_26 (List.replicate 6 .yes) = .clear := by decide
example : check_2cebf5a3fb07_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_2cebf5a3fb07_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第九条　电动自行车销售者应当遵守下列要求：
（一）建立进货台账和销售台账；
（二）将电动自行车与其他类型车辆分区销售；
（三）在销售场所明示符合国家标准和获得强制性产品认证的相关信息、电动自行车登记相关要求和安全使用相关事项；
（四）向消费者提供购车发票和产品合格证；
（五）法律法规规定的其他销售要求。
分项义务 · 「电动自行车销售者应当遵守下列要求：」
-/
def check_9c7c73fd3ca0_9 := review .obligation 5
theorem rule_9c7c73fd3ca0_9 (xs : List Item) :
    check_9c7c73fd3ca0_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9c7c73fd3ca0_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9c7c73fd3ca0_9 (List.replicate 5 .yes) = .clear := by decide
example : check_9c7c73fd3ca0_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_9c7c73fd3ca0_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文
第十九条　电动自行车载人载物，应当遵守下列要求：
（一）限载一名十二周岁以下未成年人，乘坐人员正向乘坐并规范佩戴安全头盔；
（二）搭载六周岁以下未成年人的，在后座应当使用儿童座椅；
（三）载物需符合尺寸规定和安全要求；
（四）法律法规规定的电动自行车载人载物的其他要求。
分项义务 · 「电动自行车载人载物，应当遵守下列要求：」
-/
def check_9c7c73fd3ca0_19 := review .obligation 4
theorem rule_9c7c73fd3ca0_19 (xs : List Item) :
    check_9c7c73fd3ca0_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9c7c73fd3ca0_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9c7c73fd3ca0_19 (List.replicate 4 .yes) = .clear := by decide
example : check_9c7c73fd3ca0_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_9c7c73fd3ca0_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文
第十七条　技艺代表人具有下列情形之一的，应当退出名录：
（一）丧失传承、传播能力，难以履行传承义务的；
（二）评估不合格的；
（三）无正当理由不履行传承义务的；
（四）其他应当退出的情形。
因年龄、健康等原因丧失传承、传播能力，难以履行传承义务，终止技艺代表人资格的，由市、县级人民政府文化旅游主管部门和酒类产业主管部门授予其荣誉技艺代表人称号。
列举情形之一 · 「技艺代表人具有下列情形之一的，应当退出名录：」
-/
def check_bfd71880517c_17 := review .alternative 4
theorem rule_bfd71880517c_17 (xs : List Item) :
    check_bfd71880517c_17 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bfd71880517c_17 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bfd71880517c_17 (List.replicate 4 .no) = .clear := by decide
example : check_bfd71880517c_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_bfd71880517c_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文
第二十五条　翠屏山内禁止下列行为：
（一）毁林开垦、找矿采矿、采石、挖沙、取土等活动，致使森林植被受到毁坏的；
（二）非法猎捕、杀害野生动物以及其他妨碍野生动物生息繁衍的；
（三）刻划、污损树木、岩石和文物古迹的；
（四）损毁或者擅自移动区域内公共服务设施、设备及各种标志的；
（五）未达到环保要求排放废水、废气、固体废物及其他污染物的；
（六）野外用火、燃放烟花爆竹的；
（七）在吸烟区外吸烟，在非宗教活动场所焚烧香蜡纸烛的；
（八）擅自摆摊设点、兜售物品的；
（九）违法修建建筑物、构筑物和乱拉乱接电源线等管线的；
（十）擅自采摘、采挖花草、树木、药材等植物的；
（十一）随地吐痰、便溺及乱扔垃圾等不文明行为的；
（十二）新建、改建、扩建坟墓的；
（十三）擅自设置户外广告的；
（十四）法律、法规禁止的其他活动。
分项禁止 · 「翠屏山内禁止下列行为：」
-/
def check_17c773133541_25 := review .prohibition 14
theorem rule_17c773133541_25 (xs : List Item) :
    check_17c773133541_25 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_17c773133541_25 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_17c773133541_25 (List.replicate 14 .no) = .clear := by decide
example : check_17c773133541_25 (List.replicate 14 .unknown) = .pending := by decide
example : check_17c773133541_25 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文
第十二条　蜀南竹海风景名胜区三级保护区属于控制建设范围，应当遵守下列规定：
（一）禁止违反蜀南竹海风景名胜区规划设立各类开发区；
（二）禁止修建储存或者输送爆炸性、易燃性、放射性、毒害性、腐蚀性物品等危险品的设施；
（三）禁止擅自改变水系自然环境现状；
（四）蜀南竹海风景名胜区规划关于三级保护区的规定；
（五）法律法规的其他规定。
分项义务 · 「蜀南竹海风景名胜区三级保护区属于控制建设范围，应当遵守下列规定：」
-/
def check_f07a1a038f03_12 := review .obligation 5
theorem rule_f07a1a038f03_12 (xs : List Item) :
    check_f07a1a038f03_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f07a1a038f03_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f07a1a038f03_12 (List.replicate 5 .yes) = .clear := by decide
example : check_f07a1a038f03_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_f07a1a038f03_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文
第十三条　蜀南竹海风景名胜区二级保护区属于严格限制建设范围，除遵守本条例第十二条规定外，还应当遵守下列规定：
（一）蜀南竹海风景名胜区规划关于二级保护区的规定；
（二）法律法规的其他规定。
分项义务 · 「蜀南竹海风景名胜区二级保护区属于严格限制建设范围，除遵守本条例第十二条规定外，还应当遵守下列规定：」
-/
def check_f07a1a038f03_13 := review .obligation 2
theorem rule_f07a1a038f03_13 (xs : List Item) :
    check_f07a1a038f03_13 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_f07a1a038f03_13 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_f07a1a038f03_13 (List.replicate 2 .yes) = .clear := by decide
example : check_f07a1a038f03_13 (List.replicate 2 .unknown) = .pending := by decide
example : check_f07a1a038f03_13 (List.replicate 1 .no) = .wrongCount := by decide

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文
第十四条　蜀南竹海风景名胜区一级保护区属于严格禁止建设范围，除遵守本条例第十二条、第十三条规定外，还应当遵守下列规定：
（一）禁止修建宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建（构）筑物；
（二）蜀南竹海风景名胜区规划关于一级保护区的规定；
（三）法律法规的其他规定。
分项义务 · 「蜀南竹海风景名胜区一级保护区属于严格禁止建设范围，除遵守本条例第十二条、第十三条规定外，还应当遵守下列规定：」
-/
def check_f07a1a038f03_14 := review .obligation 3
theorem rule_f07a1a038f03_14 (xs : List Item) :
    check_f07a1a038f03_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f07a1a038f03_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f07a1a038f03_14 (List.replicate 3 .yes) = .clear := by decide
example : check_f07a1a038f03_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_f07a1a038f03_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文
第十九条　违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：
（一）取得建设工程规划许可证，但未按规划许可证的规定进行建设，在限期内采取局部拆除等整改措施，能够符合规划许可证要求的；
（二）未取得建设工程规划许可证即开工建设，但已取得自然资源主管部门的建设工程设计方案审核决定，且建设内容符合或者采取局部拆除等整改措施后能够符合审核决定要求的；
（三）其他尚可采取改正措施消除对规划实施影响的。
对尚可采取改正措施消除对规划实施影响的违法建设，由查处机关依法责令停止建设、限期改正。
列举情形之一 · 「违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：」
-/
def check_dbf9364c4ded_19 := review .alternative 3
theorem rule_dbf9364c4ded_19 (xs : List Item) :
    check_dbf9364c4ded_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_dbf9364c4ded_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_dbf9364c4ded_19 (List.replicate 3 .no) = .clear := by decide
example : check_dbf9364c4ded_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_dbf9364c4ded_19 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
