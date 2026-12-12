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

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第六十二条　常务委员会法制工作机构在常务委员会会议审议地方性法规案过程中，应当履行下列职责：
（一）汇总、整理常务委员会组成人员和有关的专门委员会的审议意见；
（二）收集、整理社会各方面对地方性法规草案的意见；
（三）向常务委员会组成人员和有关的专门委员会反馈意见、建议的采纳情况；
（四）起草法制委员会审议结果的报告和修改情况的汇报等材料草稿；
（五）向省人民代表大会常务委员会法制工作机构通报地方性法规案审议情况；
（六）其他审议服务工作。
分项义务 · 「常务委员会法制工作机构在常务委员会会议审议地方性法规案过程中，应当履行下列职责：」
-/
def check_11d725c005da_62 := review .obligation 6
theorem rule_11d725c005da_62 (xs : List Item) :
    check_11d725c005da_62 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_11d725c005da_62 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_11d725c005da_62 (List.replicate 6 .yes) = .clear := by decide
example : check_11d725c005da_62 (List.replicate 6 .unknown) = .pending := by decide
example : check_11d725c005da_62 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文
第七十八条　适用地方性法规时，应当遵循下列原则：
（一）下位法与上位法规定不一致的，适用上位法的规定；
（二）特别规定与一般规定不一致的，适用特别规定；
（三）新的规定与旧的规定不一致的，适用新的规定；
（四）不溯及既往，但为了更好地保护公民、法人和其他组织的权利和利益而作的特别规定除外。
分项义务 · 「适用地方性法规时，应当遵循下列原则：」
-/
def check_11d725c005da_78 := review .obligation 4
theorem rule_11d725c005da_78 (xs : List Item) :
    check_11d725c005da_78 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_11d725c005da_78 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_11d725c005da_78 (List.replicate 4 .yes) = .clear := by decide
example : check_11d725c005da_78 (List.replicate 4 .unknown) = .pending := by decide
example : check_11d725c005da_78 (List.replicate 3 .no) = .wrongCount := by decide

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文
第二条　本市行政区域内数据的资源管理、权益保护、流通交易、发展应用、安全和保障以及相关活动，适用本条例。
本条例所称数据，是指任何以电子或者其他方式对信息的记录。
地域和事项 · 「本市行政区域内数据的资源管理、权益保护、流通交易、发展应用、安全和保障以及相关活动，适用本条例。」
-/
def domain_b7eb3b047e78_2 : Domain := ⟨"黑龙江省", "大庆市", "数据的资源管理、权益保护、流通交易、发展应用、安全和保障以及相关活动", false⟩
def check_b7eb3b047e78_2 := route domain_b7eb3b047e78_2
theorem rule_b7eb3b047e78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7eb3b047e78_2 p c fact other = .included ↔ territory domain_b7eb3b047e78_2 p c ∧
    fact domain_b7eb3b047e78_2.subject = .yes ∧ (domain_b7eb3b047e78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7eb3b047e78_2 p c fact other
example : check_b7eb3b047e78_2 "黑龙江省" "大庆市" (fun _ => .yes) .no = .included := by decide
example : check_b7eb3b047e78_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7eb3b047e78_2 "黑龙江省" "大庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第二条　本市行政区域内文明行为促进活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律法规，坚持社会主义核心价值体系，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进活动，适用本条例。」
-/
def domain_7db97db6278d_2 : Domain := ⟨"黑龙江省", "大庆市", "文明行为促进活动", false⟩
def check_7db97db6278d_2 := route domain_7db97db6278d_2
theorem rule_7db97db6278d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7db97db6278d_2 p c fact other = .included ↔ territory domain_7db97db6278d_2 p c ∧
    fact domain_7db97db6278d_2.subject = .yes ∧ (domain_7db97db6278d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7db97db6278d_2 p c fact other
example : check_7db97db6278d_2 "黑龙江省" "大庆市" (fun _ => .yes) .no = .included := by decide
example : check_7db97db6278d_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7db97db6278d_2 "黑龙江省" "大庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第四条　市、县（区）精神文明建设指导委员会统筹推进本行政区域内文明行为促进工作。
市、县（区）精神文明建设指导委员会工作机构具体负责本行政区域内文明行为促进工作，履行下列职责：
（一）编制文明行为促进工作相关规划和计划；
（二）组织、协调有关部门开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）督导有关部门受理并按照规定办理有关建议、投诉和举报；
（五）组织开展文明行为先进典型宣传、表彰等活动；
（六）开展其他有关文明行为促进工作。
分项义务 · 「市、县（区）精神文明建设指导委员会工作机构具体负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_7db97db6278d_4 := review .obligation 6
theorem rule_7db97db6278d_4 (xs : List Item) :
    check_7db97db6278d_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7db97db6278d_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7db97db6278d_4 (List.replicate 6 .yes) = .clear := by decide
example : check_7db97db6278d_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_7db97db6278d_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第十三条　在维护公共秩序方面，应当遵守下列文明行为规范：
（一）衣着得体，礼貌待人，文明用语，在公共场所、公共交通工具内不得大声喧哗，控制手机、电脑等电子产品的外放音量，不得干扰他人正常生活、学习和工作；
（二）依序排队，乘坐公共交通工具、厢式电梯时先出后进，乘坐自动扶梯依次有序，上下楼梯靠右通行；
（三）遵守社交礼仪，自觉遵守公共场所设置的文明引导标识；
（四）文明使用公共设施，不得侵占、损毁或者以不恰当的方式使用公共设施；
（五）开展文化、娱乐、健身、歌舞、网络直播等活动时，合理选择场地、时间，控制音量，不得干扰他人正常生活、学习和工作；
（六）其他维护公共秩序的行为规范。
分项义务 · 「在维护公共秩序方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_13 := review .obligation 6
theorem rule_7db97db6278d_13 (xs : List Item) :
    check_7db97db6278d_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7db97db6278d_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7db97db6278d_13 (List.replicate 6 .yes) = .clear := by decide
example : check_7db97db6278d_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_7db97db6278d_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第十四条　在维护公共卫生方面，应当遵守下列文明行为规范：
（一）维护公共场所及公共设施整洁，依法依规分类投放垃圾；
（二）爱护和合理使用公共卫生设施，保持公共厕所卫生，遵守无障碍卫生间、母婴室使用规定；
（三）不得在树木、建筑物、构筑物、市政设施及地面上乱喷涂、乱刻画、乱张贴；
（四）不得随地吐痰、便溺，不得乱扔烟头、果皮、饮料瓶等废弃物；
（五）遵守控制吸烟有关规定，不得在幼儿园、学校、室内公共场所、公共交通工具、公共电梯等禁止吸烟场所或者区域内吸烟，在非禁止吸烟场所或者区域内吸烟时注意避开他人；
（六）在公共场所咳嗽、打喷嚏自觉遮掩口鼻；
（七）患有传染性疾病时，采取有效措施防止疾病传播，尽快就医，并自觉遵守有关公共卫生防疫的规定，接受有关主管部门和机构的监督管理；
（八）其他维护公共卫生的行为规范。
分项义务 · 「在维护公共卫生方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_14 := review .obligation 8
theorem rule_7db97db6278d_14 (xs : List Item) :
    check_7db97db6278d_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7db97db6278d_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7db97db6278d_14 (List.replicate 8 .yes) = .clear := by decide
example : check_7db97db6278d_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_7db97db6278d_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第十五条　在交通出行方面，应当遵守下列文明行为规范：
（一）驾驶机动车按照规定使用灯光、喇叭，借道通行或者变更车道按照规定让行；
（二）驾驶机动车行经人行横道减速行驶，遇行人正在通过人行横道时停车让行，通过积水路段时减速慢行；
（三）驾驶机动车、非机动车主动让行执行紧急任务的军车、警车、消防车、救护车、工程救险车等车辆；
（四）驾驶机动车、非机动车遵守有关交通安全的规定，按照交通信号灯指示通行，不得逆向行驶、抢道行驶；
（五）在规定区域内规范有序停放车辆，不得占用人行道、消防通道、医疗急救通道，不得妨碍他人通行；
（六）车辆上下客时规范有序停靠，不得妨碍他人通行；
（七）机动车、非机动车驾驶人和乘坐人按照规定使用安全带或者佩戴安全头盔；
（八）乘坐公共交通工具，配合司乘人员和其他管理人员工作，有序上下车，不得干扰驾驶员安全驾驶，主动为老、幼、病、残、孕及其他需要帮助的乘客让座，不得抢座、占座；
（九）爱护和规范使用共享交通工具，在规定区域内有序停放；
（十）行人通过路口或者横过道路，走人行横道或者过街设施，通过有交通信号灯的人行横道按照交通信号灯指示通行，不得坐卧、停留、嬉闹，不得随意横穿道路、翻越交通护栏，遇车辆礼让时迅速安全通过；
（十一）不得在道路、交通路口向过往车辆或者行人乞讨、散发宣传品、兜售物品；
（十二）其他交通出行的行为规范。
分项义务 · 「在交通出行方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_15 := review .obligation 12
theorem rule_7db97db6278d_15 (xs : List Item) :
    check_7db97db6278d_15 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_7db97db6278d_15 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_7db97db6278d_15 (List.replicate 12 .yes) = .clear := by decide
example : check_7db97db6278d_15 (List.replicate 12 .unknown) = .pending := by decide
example : check_7db97db6278d_15 (List.replicate 11 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第十六条　在保护生态环境方面，应当遵守下列文明行为规范：
（一）优先使用节能和可循环利用的产品，减少使用塑料制品和一次性用品，节约资源，减少垃圾产生；
（二）不得随意倾倒、抛洒、堆放或者焚烧生活垃圾；
（三）不得向河流、湖泊等水体倾倒、抛撒垃圾，排放未达到排放标准的污水；
（四）不得向耕地、园地、林地、草地、湿地等区域排放排泄物、废弃物及其他未达到排放标准的污染物，及时回收农用薄膜、农药包装物等废弃物；
（五）爱护花草树木，不得践踏草坪、攀折花木；
（六）爱护野生动物，不得违法猎捕野生动物，不得违法交易、运输、寄递、食用、利用野生动物及其制品；
（七）其他保护生态环境的行为规范。
分项义务 · 「在保护生态环境方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_16 := review .obligation 7
theorem rule_7db97db6278d_16 (xs : List Item) :
    check_7db97db6278d_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7db97db6278d_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7db97db6278d_16 (List.replicate 7 .yes) = .clear := by decide
example : check_7db97db6278d_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_7db97db6278d_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第十七条　在文明旅游方面，应当遵守下列文明行为规范：
（一）尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌；
（二）遵守景区秩序，服从景区引导和管理，不得干扰他人的旅游活动；
（三）维护景区环境，不得破坏景区景观、植被、地形地貌，不得攀爬、刻画、涂污或者以其他方式损坏旅游地文物古迹及其他设备设施；
（四）保护英雄烈士纪念设施，不得从事有损纪念英雄烈士环境和氛围的活动，不得破坏、污损英雄烈士纪念设施；
（五）其他文明旅游的行为规范。
分项义务 · 「在文明旅游方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_17 := review .obligation 5
theorem rule_7db97db6278d_17 (xs : List Item) :
    check_7db97db6278d_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7db97db6278d_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7db97db6278d_17 (List.replicate 5 .yes) = .clear := by decide
example : check_7db97db6278d_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_7db97db6278d_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第十八条　在维护社区文明方面，应当遵守下列文明行为规范：
（一）不得违法违规搭建建筑物、构筑物或者其他设施，不得从建筑物中或者其他高空抛掷物品，防止建筑物、构筑物或者其他设施及其搁置物、悬挂物发生脱落、坠落；
（二）爱护社区公共绿地，不得在公共区域堆放杂物，保持消防通道和其他公共通道畅通，爱护消防设施；
（三）不得在公共门厅、疏散通道、电梯间、楼梯间、安全出口等公共区域停放电动车，不得违规私拉电线、电缆为电动汽车、电动车等电动交通工具充电；
（四）在进行装修装饰作业或者开展文化、娱乐、健身、歌舞、网络直播等活动时，采取有效措施，避免干扰他人正常生活、学习和工作；
（五）文明饲养宠物，按照规定为宠物进行免疫、检疫，携犬出户束绳牵引，即时清除宠物粪便；
（六）其他维护社区文明的行为规范。
分项义务 · 「在维护社区文明方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_18 := review .obligation 6
theorem rule_7db97db6278d_18 (xs : List Item) :
    check_7db97db6278d_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7db97db6278d_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7db97db6278d_18 (List.replicate 6 .yes) = .clear := by decide
example : check_7db97db6278d_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_7db97db6278d_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第十九条　在维护乡村文明方面，应当遵守下列文明行为规范：
（一）遵守村规民约，邻里之间团结友爱，和睦共处，互相帮助；
（二）保持房前屋后卫生、整洁，不乱丢乱堆杂物；
（三）不得违规建造、改造房屋；
（四）圈养家禽家畜，避免干扰他人；
（五）其他维护乡村文明的行为规范。
分项义务 · 「在维护乡村文明方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_19 := review .obligation 5
theorem rule_7db97db6278d_19 (xs : List Item) :
    check_7db97db6278d_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7db97db6278d_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7db97db6278d_19 (List.replicate 5 .yes) = .clear := by decide
example : check_7db97db6278d_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_7db97db6278d_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第二十条　在树立良好家风方面，应当遵守下列文明行为规范：
（一）夫妻平等，彼此关爱，互相忠实；
（二）自觉履行扶养、赡养、抚养义务，不得实施家庭暴力，不得虐待、遗弃家庭成员；
（三）孝敬长辈，给予老年人陪伴和精神慰藉；
（四）尊重未成年人人格尊严，关爱未成年人健康成长，教育和引导未成年人遵守法律法规和养成文明行为习惯；
（五）其他树立良好家风的行为规范。
分项义务 · 「在树立良好家风方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_20 := review .obligation 5
theorem rule_7db97db6278d_20 (xs : List Item) :
    check_7db97db6278d_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7db97db6278d_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7db97db6278d_20 (List.replicate 5 .yes) = .clear := by decide
example : check_7db97db6278d_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_7db97db6278d_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第二十一条　在文明经营方面，应当遵守下列文明行为规范：
（一）诚信经营，明码标价，礼貌服务，不得强制交易；
（二）全面、真实、准确、及时地披露商品或者服务信息，不得欺骗、误导消费者，不得销售假冒伪劣商品和侵权商品；
（三）遵守市容环境卫生责任区制度，保持经营场所门前整洁卫生，不得占用经营场所门店外区域及人行道等公共区域经营；
（四）不得泄露经营活动中知悉的商业秘密和个人信息；
（五）依法依规摆摊设点；
（六）不得在商业经营活动中使用高音喇叭或者采用其他发出高噪声的方法招揽顾客，不得超标排放餐饮油烟；
（七）其他文明经营的行为规范。
分项义务 · 「在文明经营方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_21 := review .obligation 7
theorem rule_7db97db6278d_21 (xs : List Item) :
    check_7db97db6278d_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7db97db6278d_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7db97db6278d_21 (List.replicate 7 .yes) = .clear := by decide
example : check_7db97db6278d_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_7db97db6278d_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第二十四条　在维护校园文明方面，应当遵守下列文明行为规范：
（一）坚持立德树人，加强思想道德教育，促进文明行为习惯养成，培育健康向上的校园文化；
（二）开展厉行节约、反对浪费教育，培养学生勤俭节约的良好习惯；
（三）加强师德师风建设，规范教育教学行为，不得歧视、侮辱、体罚学生；
（四）加强法治宣传教育和心理健康教育，建立学生欺凌防控制度，预防和处置学生欺凌行为，提高学生预防和应对欺凌的意识和能力；
（五）其他维护校园文明的行为规范。
分项义务 · 「在维护校园文明方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_24 := review .obligation 5
theorem rule_7db97db6278d_24 (xs : List Item) :
    check_7db97db6278d_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7db97db6278d_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7db97db6278d_24 (List.replicate 5 .yes) = .clear := by decide
example : check_7db97db6278d_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_7db97db6278d_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文
第二十五条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）保守国家秘密，保护商业秘密，尊重他人隐私，未经授权，不得公开他人肖像、身份、家庭住址等个人信息；
（二）语言文明，不得侮辱、诽谤他人；
（三）尊重自主创新，不得侵犯他人知识产权；
（四）不得编造、散布虚假信息，不得发布、传播低俗、淫秽、暴力、恐怖、赌博等信息；
（五）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_7db97db6278d_25 := review .obligation 5
theorem rule_7db97db6278d_25 (xs : List Item) :
    check_7db97db6278d_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7db97db6278d_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7db97db6278d_25 (List.replicate 5 .yes) = .clear := by decide
example : check_7db97db6278d_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_7db97db6278d_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文
第二十三条　[施划]{.smallcaps}设置路内停车泊位，应当符合下列要求：
（一）不影响行人、车辆通行；
（二）符合区域停车总量控制要求；
（三）与区域停车供求状况、通行条件和道路承载能力相适应；
（四）法律、法规规定的其他要求。
分项义务 · 「[施划]{.smallcaps}设置路内停车泊位，应当符合下列要求：」
-/
def check_ca3aba27e2bb_23 := review .obligation 4
theorem rule_ca3aba27e2bb_23 (xs : List Item) :
    check_ca3aba27e2bb_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ca3aba27e2bb_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ca3aba27e2bb_23 (List.replicate 4 .yes) = .clear := by decide
example : check_ca3aba27e2bb_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_ca3aba27e2bb_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文
第二条　本市行政区域内查处道路非法客运，适用本条例。
本条例所称道路非法客运，是指未依法取得道路客运经营许可或者超越道路客运经营许可事项，从事道路客运经营的行为。
地域和事项 · 「本市行政区域内查处道路非法客运，适用本条例。」
-/
def domain_5c099da75f33_2 : Domain := ⟨"黑龙江省", "大庆市", "查处道路非法客运", false⟩
def check_5c099da75f33_2 := route domain_5c099da75f33_2
theorem rule_5c099da75f33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c099da75f33_2 p c fact other = .included ↔ territory domain_5c099da75f33_2 p c ∧
    fact domain_5c099da75f33_2.subject = .yes ∧ (domain_5c099da75f33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c099da75f33_2 p c fact other
example : check_5c099da75f33_2 "黑龙江省" "大庆市" (fun _ => .yes) .no = .included := by decide
example : check_5c099da75f33_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c099da75f33_2 "黑龙江省" "大庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文
第二条　本市行政区域内海绵城市的规划建设、运行维护、监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划建设、运行维护、监督管理等活动，适用本条例。」
-/
def domain_bf5663d9e07e_2 : Domain := ⟨"黑龙江省", "大庆市", "海绵城市的规划建设、运行维护、监督管理等活动", false⟩
def check_bf5663d9e07e_2 := route domain_bf5663d9e07e_2
theorem rule_bf5663d9e07e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf5663d9e07e_2 p c fact other = .included ↔ territory domain_bf5663d9e07e_2 p c ∧
    fact domain_bf5663d9e07e_2.subject = .yes ∧ (domain_bf5663d9e07e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf5663d9e07e_2 p c fact other
example : check_bf5663d9e07e_2 "黑龙江省" "大庆市" (fun _ => .yes) .no = .included := by decide
example : check_bf5663d9e07e_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf5663d9e07e_2 "黑龙江省" "大庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文
第二十四条　海绵城市设施运行维护责任主体，应当履行下列职责：
（一）根据设计要求、竣工资料、运行状况等制定维护计划、管理制度；
（二）配备相应的维护人员，开展业务培训；
（三）开展日常巡查和维护，做好巡查和维护记录，保障海绵城市设施正常运行；
（四）制定应急处理预案，落实应急处置措施；
（五）暴雨等特殊天气来临前后对海绵城市设施、设置的警示标识和监测预警装置进行专门巡查，及时进行针对性维护；
（六）法律、法规规定的其他职责。
因运行维护不当造成海绵城市设施损坏或者无法正常运行的，运行维护责任主体应当及时进行修复。
分项义务 · 「海绵城市设施运行维护责任主体，应当履行下列职责：」
-/
def check_bf5663d9e07e_24 := review .obligation 6
theorem rule_bf5663d9e07e_24 (xs : List Item) :
    check_bf5663d9e07e_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bf5663d9e07e_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bf5663d9e07e_24 (List.replicate 6 .yes) = .clear := by decide
example : check_bf5663d9e07e_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_bf5663d9e07e_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第二条　本市行政区域内的物业管理以及相关监督管理活动，适用本条例。
本条例所称物业管理，是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋以及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业管理以及相关监督管理活动，适用本条例。」
-/
def domain_cbae8a51b995_2 : Domain := ⟨"黑龙江省", "大庆市", "的物业管理以及相关监督管理活动", false⟩
def check_cbae8a51b995_2 := route domain_cbae8a51b995_2
theorem rule_cbae8a51b995_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cbae8a51b995_2 p c fact other = .included ↔ territory domain_cbae8a51b995_2 p c ∧
    fact domain_cbae8a51b995_2.subject = .yes ∧ (domain_cbae8a51b995_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cbae8a51b995_2 p c fact other
example : check_cbae8a51b995_2 "黑龙江省" "大庆市" (fun _ => .yes) .no = .included := by decide
example : check_cbae8a51b995_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cbae8a51b995_2 "黑龙江省" "大庆市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第五条　市、县（区）物业行政主管部门负责本行政区域内的物业管理活动的监督管理工作，按照职责分工，履行下列职责：
（一）宣传、贯彻、执行物业管理法律、法规和相关规定；
（二）制定物业管理相关政策，完善物业管理工作制度，编制行业发展规划和专项规划并组织实施；
（三）指导、监督建筑物及其附属设施的维修资金（以下简称维修资金）交存、管理和使用；
（四）组织街道办事处、乡镇人民政府、居（村）民委员会、物业服务人、业主委员会、物业管理委员会等人员业务培训；
（五）建立或者共享物业管理信息平台；
（六）指导、监督街道办事处、乡镇人民政府开展物业管理相关工作；
（七）组织实施物业服务诚信评价工作；
（八）负责物业管理区域、物业管理招标投标、物业服务合同、新建物业承接查验等备案工作；
（九）受理物业管理方面的投诉举报，依法及时处理并答复；
（十）指导、监督物业管理行业协会开展行业自律和服务工作；
（十一）法律、法规规定的其他职责。
发展和改革、财政、城市管理、自然资源、生态环境、市场监督管理、公安机关、应急管理、消防救援、国防动员、司法行政等有关行政主管部门，应当按照各自职责，做好相关监督管理工作。
分项义务 · 「市、县（区）物业行政主管部门负责本行政区域内的物业管理活动的监督管理工作，按照职责分工，履行下列职责：」
-/
def check_cbae8a51b995_5 := review .obligation 11
theorem rule_cbae8a51b995_5 (xs : List Item) :
    check_cbae8a51b995_5 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_cbae8a51b995_5 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_cbae8a51b995_5 (List.replicate 11 .yes) = .clear := by decide
example : check_cbae8a51b995_5 (List.replicate 11 .unknown) = .pending := by decide
example : check_cbae8a51b995_5 (List.replicate 10 .no) = .wrongCount := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第六条　街道办事处、乡镇人民政府应当落实属地管理责任，统筹协调、监督管理辖区内的物业管理活动，履行下列职责：
（一）组织、协助、指导业主大会成立、业主委员会选举和换届、物业管理委员会组建；
（二）指导、监督业主大会、业主委员会或者物业管理委员会依法履行职责；
（三）测评业主委员会年度工作；
（四）负责业主大会、业主委员会或者物业管理委员会备案工作；
（五）参加物业承接查验，指导、监督物业服务项目移交和接管；
（六）参加物业管理区域划分、调整等工作；
（七）指导、检查、监督物业服务人依法履行义务，配合采集物业服务信用信息；
（八）组织召开辖区内的物业管理联席会议，协调解决物业管理中的问题；
（九）受理并依法及时处理物业管理方面的投诉举报，依法调处物业管理纠纷；
（十）依法行使相应的行政处罚权；
（十一）法律、法规规定以及市、县（区）人民政府确定的其他职责。
街道办事处、乡镇人民政府应当确定负责物业管理的工作人员。
居（村）民委员会应当协助街道办事处或者乡镇人民政府做好与物业管理有关的具体工作，在筹备首次业主大会会议、选举业主委员会、组建物业管理委员会时，协助做好相关人员推荐工作。
分项义务 · 「街道办事处、乡镇人民政府应当落实属地管理责任，统筹协调、监督管理辖区内的物业管理活动，履行下列职责：」
-/
def check_cbae8a51b995_6 := review .obligation 11
theorem rule_cbae8a51b995_6 (xs : List Item) :
    check_cbae8a51b995_6 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_cbae8a51b995_6 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_cbae8a51b995_6 (List.replicate 11 .yes) = .clear := by decide
example : check_cbae8a51b995_6 (List.replicate 11 .unknown) = .pending := by decide
example : check_cbae8a51b995_6 (List.replicate 10 .no) = .wrongCount := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第十条　新建居住小区的建设单位应当按照规定配置物业服务用房，物业服务用房一般包括物业办公用房，业主委员会办公用房，维修、保洁等辅助用房。
配置物业服务用房应当符合下列规定：
（一）房屋总建筑面积五万平方米以下的，按照不低于建筑面积一百平方米的标准配置；
（二）房屋总建筑面积超过五万平方米、二十五万平方米以下的，按照不低于总建筑面积千分之二的标准配置；
（三）房屋总建筑面积超过二十五万平方米的，除对二十五万平方米按照不低于千分之二的标准配置外，超过二十五万平方米的部分按照不低于千分之一的标准配置；
（四）分期开发建设的，首期配置建筑面积不得低于一百平方米，后期建设应当按照标准配齐物业服务用房；
（五）业主委员会办公用房建筑面积不得低于二十平方米；
（六）物业办公用房、业主委员会办公用房应当位于地面以上、相对集中并能够独立使用，便于开展物业管理活动；具备供水、排水、供热、供电、通信以及通风、采光等使用功能和独立通道；所在楼层不得高于二层，但配置电梯和单独建设的除外。
自然资源行政主管部门在核发建设工程规划许可证时，应当在附图中注明物业办公用房、业主委员会办公用房的具体位置和面积。建设单位应当按照建设工程规划许可证注明的位置和面积进行建设。
物业服务用房属于业主共有，未经业主大会同意或者业主依法共同决定，物业服务人不得改变物业服务用房的用途。
分项义务 · 「配置物业服务用房应当符合下列规定：」
-/
def check_cbae8a51b995_10 := review .obligation 6
theorem rule_cbae8a51b995_10 (xs : List Item) :
    check_cbae8a51b995_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cbae8a51b995_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cbae8a51b995_10 (List.replicate 6 .yes) = .clear := by decide
example : check_cbae8a51b995_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_cbae8a51b995_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第三十一条　业主委员会成员不得有下列行为：
（一）干扰、阻挠、妨碍业主大会行使职权或者不执行业主大会的决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人订立、变更、解除物业服务合同；
（六）违规使用业主大会、业主委员会工作经费，或者违规发放工作补贴、人员薪酬；
（七）将业主共有财产借给他人，挪用、侵占或者擅自处置物业共用部位和共用设施设备经营收益、维修资金等业主共有财产；
（八）与物业服务人有可能影响其公正履行职务的经济往来或者利益交换；
（九）非法采集、使用、出售或者泄露业主、物业使用人信息；
（十）其他侵害业主合法权益的行为。
违反前款规定的，由业主委员会暂停其履行职责。经业主大会会议讨论通过，罢免其成员资格。
分项禁止 · 「业主委员会成员不得有下列行为：」
-/
def check_cbae8a51b995_31 := review .prohibition 10
theorem rule_cbae8a51b995_31 (xs : List Item) :
    check_cbae8a51b995_31 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_cbae8a51b995_31 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_cbae8a51b995_31 (List.replicate 10 .no) = .clear := by decide
example : check_cbae8a51b995_31 (List.replicate 10 .unknown) = .pending := by decide
example : check_cbae8a51b995_31 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第四十七条　物业服务人不得实施下列行为：
（一）未经法定程序，擅自接管物业服务项目；
（二）违反法律、法规规定或者物业服务合同约定，停止物业服务；
（三）物业服务合同终止或者被解聘后，拒不退出物业管理区域，或者拒不移交有关文件资料、财物等；
（四）除执行政府依法实施的应急处置措施和其他管理措施等原因外，限制、阻碍专业经营单位进入物业管理区域提供相应服务；
（五）擅自减少服务项目或者降低服务标准；
（六）擅自中断或者变相中断供水、供气、供热、供电等；
（七）擅自阻碍或者变相阻碍业主出入物业管理区域、出入户、使用电梯或者车辆进出车库（位）等；
（八）非法采集、使用或者出售、泄露业主、物业使用人信息；
（九）违反法律、法规、规章规定的其他行为。
分项禁止 · 「物业服务人不得实施下列行为：」
-/
def check_cbae8a51b995_47 := review .prohibition 9
theorem rule_cbae8a51b995_47 (xs : List Item) :
    check_cbae8a51b995_47 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_cbae8a51b995_47 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_cbae8a51b995_47 (List.replicate 9 .no) = .clear := by decide
example : check_cbae8a51b995_47 (List.replicate 9 .unknown) = .pending := by decide
example : check_cbae8a51b995_47 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第五十七条　相关专业经营单位因维护、更新、改造专业经营设施设备以及相关管线，确需临时占用、挖掘物业管理区域内的共用道路、绿地或者其他场地的，应当遵守下列规定：
（一）征得业主委员会或者物业服务人的同意；
（二）与物业服务人协商确定施工方案和施工期限；
（三）需要办理相关手续的，应当依法办理；
（四）将维修事项、具体位置、影响范围、完成时限以及涉及停水、停气、停热、停电等情况，在物业管理区域内的显著位置公告；
（五）了解相关地下管线布局，在施工现场做好安全、卫生等防护措施，接受物业服务人日常巡查；
（六）施工结束后按照约定的时间、标准恢复原状、清运垃圾；
（七）法律、法规、规章的其他规定。
因突发事故需要紧急抢修的，相关专业经营单位进入物业管理区域施工后，应当及时告知业主委员会或者物业服务人，并做好安全、卫生等防护措施。施工结束后，应当按照与业主委员会或者物业服务人约定的时间、标准，恢复原状、清运垃圾。
分项义务 · 「相关专业经营单位因维护、更新、改造专业经营设施设备以及相关管线，确需临时占用、挖掘物业管理区域内的共用道路、绿地或者其他场地的，应当遵守下列规定：」
-/
def check_cbae8a51b995_57 := review .obligation 7
theorem rule_cbae8a51b995_57 (xs : List Item) :
    check_cbae8a51b995_57 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cbae8a51b995_57 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cbae8a51b995_57 (List.replicate 7 .yes) = .clear := by decide
example : check_cbae8a51b995_57 (List.replicate 7 .unknown) = .pending := by decide
example : check_cbae8a51b995_57 (List.replicate 6 .no) = .wrongCount := by decide

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文
第六条　市人民政府城市管理部门负责对全市露天市场设置和日常管理工作进行指导、检查。
县（区）人民政府城市管理部门负责本辖区露天市场的日常管理工作，履行下列管理职责：
（一）提出设置、调整露天市场的意见和建议；
（二）维护露天市场日常经营秩序和环境卫生；
（三）对经营者、经营摊位、经营商品等信息进行登记；
（四）制定露天市场管理制度；
（五）制定突发事件应急预案，并组织实施；
（六）其他必要管理职责。
露天市场管理所需工作经费，列入市、县（区）本级财政预算。
分项义务 · 「县（区）人民政府城市管理部门负责本辖区露天市场的日常管理工作，履行下列管理职责：」
-/
def check_c74c73cc40bd_6 := review .obligation 6
theorem rule_c74c73cc40bd_6 (xs : List Item) :
    check_c74c73cc40bd_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c74c73cc40bd_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c74c73cc40bd_6 (List.replicate 6 .yes) = .clear := by decide
example : check_c74c73cc40bd_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_c74c73cc40bd_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文
第十条　县（区）人民政府设置露天市场，应当符合下列要求：
（一）合理划分区域、划定摊位；
（二）设置公示牌，公示市场名称、商品种类、经营时间、收费标准、管理制度等事项；
（三）设置标示牌，标明摊区名称、摊位编号；
（四）设置垃圾收集装置；
（五）设置必要的排水、防污设施；
（六）配备必要的消防器材；
（七）配备必要的视频监控设备；
（八）具备满足需要的公共厕所；
（九）设置法律法规宣传栏、有关行政管理部门及其举报电话公示栏、复秤台；
（十）法律、法规规定的其他条件。
分项义务 · 「县（区）人民政府设置露天市场，应当符合下列要求：」
-/
def check_c74c73cc40bd_10 := review .obligation 10
theorem rule_c74c73cc40bd_10 (xs : List Item) :
    check_c74c73cc40bd_10 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_c74c73cc40bd_10 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_c74c73cc40bd_10 (List.replicate 10 .yes) = .clear := by decide
example : check_c74c73cc40bd_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_c74c73cc40bd_10 (List.replicate 9 .no) = .wrongCount := by decide

end LocalLaw.Supplement
