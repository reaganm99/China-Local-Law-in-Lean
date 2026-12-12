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

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第十九条　业主大会筹备组中的业主代表，以及业主委员会成员应当符合下列条件：
（一）具有完全民事行为能力；
（二）热心公益事业，责任心强，公道正派，廉洁自律，具有一定的组织能力和文化水平；
（三）遵守有关法律、法规，遵守业主大会议事规则、管理规约或者临时管理规约，不存在损坏房屋承重结构、违法搭建、破坏房屋外观等损害业主共同利益或者侵害其他业主合法权益的行为；
（四）本人、配偶以及直系亲属未在本物业服务企业中任职，也不存在向其销售商品、承揽业务等其他利害关系。
鼓励符合条件的社区居民委员会成员通过法定程序兼任业主委员会成员。
分项义务 · 「业主大会筹备组中的业主代表，以及业主委员会成员应当符合下列条件：」
-/
def check_2b54dc849111_19 := review .obligation 4
theorem rule_2b54dc849111_19 (xs : List Item) :
    check_2b54dc849111_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2b54dc849111_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2b54dc849111_19 (List.replicate 4 .yes) = .clear := by decide
example : check_2b54dc849111_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_2b54dc849111_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文
第二十一条　业主委员会成员有下列情形之一的，业主委员会应当决定中止其成员资格，在住宅区显著位置公示，并提请下一次业主大会会议终止其成员资格：
（一）本人、配偶以及直系亲属在本物业服务企业任职，或者存在向其销售商品、承揽业务等其他利害关系的；
（二）利用其成员资格，索取或者收受建设单位、物业服务企业或者有关单位、个人的财物、报酬，或者谋取可能妨碍公正履行职务的其他利益的；
（三）无正当理由三次不参加业主委员会会议的；
（四）在住宅区违法搭建，非法侵占业主共有部位、设施设备及场地，以及存在其他损害业主共同利益或者侵害其他业主合法权益行为的；
（五）存在不适合继续担任业主委员会成员的其他情形的。
业主委员会未按照前款规定中止相关成员资格的，物业所在地的县（区）物业管理主管部门、街道办事处或者乡镇人民政府调查核实后，应当责令该成员暂停履行职务。
拟被中止资格或者暂停履行职务的成员可以进行申辩，但是在业主委员会作决定时应当回避。
列举情形之一 · 「业主委员会成员有下列情形之一的，业主委员会应当决定中止其成员资格，在住宅区显著位置公示，并提请下一次业主大会会议终止其成员资格：」
-/
def check_2b54dc849111_21 := review .alternative 5
theorem rule_2b54dc849111_21 (xs : List Item) :
    check_2b54dc849111_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_2b54dc849111_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_2b54dc849111_21 (List.replicate 5 .no) = .clear := by decide
example : check_2b54dc849111_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_2b54dc849111_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文
第十三条　电梯乘用人应当遵守安全乘梯规范，文明乘梯，不得有下列行为：
（一）乘用超过核定载重量或者明示处于非正常状态下的电梯；
（二）倚靠电梯门，强行开启电梯层门、轿厢门或者强行阻挡其正常关闭；
（三）拆除或者破坏电梯安全标志、救援标志、零部件及其附属设施；
（四）在电梯内嬉戏、打闹、蹦跳、吸烟，遗撒垃圾，便溺；
（五）未采取安全防护、防洒漏措施运送装修材料以及家具、电器等易造成电梯损坏的物品；
（六）携带犬只等宠物乘用电梯时不遵守养犬管理等规定；
（七）使用电梯运载电动车及其蓄电池；
（八）其他影响电梯使用安全或者人身安全的行为。
监护人应当依法履行对被监护人安全、文明使用电梯的监护义务。
分项禁止 · 「电梯乘用人应当遵守安全乘梯规范，文明乘梯，不得有下列行为：」
-/
def check_7de882cb0b8e_13 := review .prohibition 8
theorem rule_7de882cb0b8e_13 (xs : List Item) :
    check_7de882cb0b8e_13 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_7de882cb0b8e_13 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_7de882cb0b8e_13 (List.replicate 8 .no) = .clear := by decide
example : check_7de882cb0b8e_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_7de882cb0b8e_13 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文
第十五条　电梯维护保养单位应当遵守下列规定：
（一）制定维护保养计划与方案，确保其维护保养后投入使用的电梯满足国家安全技术规范要求；
（二）在电梯和住宅区域内显著位置公示维护保养内容、时间、责任人、联系方式等维护保养记录信息；
（三）对电梯的维护保养质量进行不定期检查，对维护保养作业人员的职责履行情况进行监督，并予以记录；
（四）制定应急救援预案，公布应急救援电话，实行二十四小时值班制度，服从电梯应急救援处置服务平台的应急指挥调度；
（五）接到乘客被困报告后，立即派出维护保养人员实施救援；
（六）不得将质量不合格、国家明令淘汰或者已经报废的零部件用于电梯维护保养；
（七）不得将业务转包、分包，或者变相转包、分包；
（八）不得采用更改软件程序、变动硬件设施、设置不公开的使用密码等手段设置技术障碍，影响电梯正常使用和安全运行；
（九）法律、法规、国家安全技术规范规定的其他义务。
分项义务 · 「电梯维护保养单位应当遵守下列规定：」
-/
def check_7de882cb0b8e_15 := review .obligation 9
theorem rule_7de882cb0b8e_15 (xs : List Item) :
    check_7de882cb0b8e_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7de882cb0b8e_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7de882cb0b8e_15 (List.replicate 9 .yes) = .clear := by decide
example : check_7de882cb0b8e_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_7de882cb0b8e_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第十九条　养犬应当遵守下列规定：
（一）不得遗弃犬只；
（二）不得干扰他人正常生活，犬吠、异味、排泄物等侵扰他人正常生活时，采取有效措施及时制止或者清理；
（三）不得放任犬只恐吓他人，不得驱使犬只伤害他人，有效制止犬只攻击行为；
（四）圈养或者拴养三年内有伤人记录的犬只，除免疫接种疫苗、养犬登记或者疾病诊疗需要外，不得携带或者放任其出户；
（五）除出生未满三个月的幼犬外，为出户犬只佩戴犬牌并保持电子识别标识在其体内；
（六）为出户犬只束犬链（绳）；
（七）乘坐出租汽车时，需要征得驾驶员同意，为犬只佩戴嘴套并怀抱犬只，或者装入犬笼；
（八）除前项规定外，不得携带犬只乘坐公共交通工具；
（九）在公共电梯、公共楼道等拥挤场合，为犬只佩戴嘴套并怀抱犬只或者收紧犬链（绳），或者将犬只装入犬笼；
（十）法律、法规的其他规定。
分项义务 · 「养犬应当遵守下列规定：」
-/
def check_ed088fda0b03_19 := review .obligation 10
theorem rule_ed088fda0b03_19 (xs : List Item) :
    check_ed088fda0b03_19 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ed088fda0b03_19 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ed088fda0b03_19 (List.replicate 10 .yes) = .clear := by decide
example : check_ed088fda0b03_19 (List.replicate 10 .unknown) = .pending := by decide
example : check_ed088fda0b03_19 (List.replicate 9 .no) = .wrongCount := by decide

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文
第二十条　在重点管理区内携犬出户，除应当遵守本条例第十九条之规定以外，还应当遵守下列规定：
（一）由具有完全民事行为能力的人牵领、怀抱，或者装入犬笼携带；
（二）犬链（绳）长度不得超过1.5米；
（三）主动避让他人；
（四）即时清理犬只排泄物；
（五）单位养犬实行圈养或者拴养，除免疫接种疫苗、养犬登记或者疾病诊疗需要外，不得携带或者放任犬只出户；
（六）法律、法规的其他规定。
分项义务 · 「在重点管理区内携犬出户，除应当遵守本条例第十九条之规定以外，还应当遵守下列规定：」
-/
def check_ed088fda0b03_20 := review .obligation 6
theorem rule_ed088fda0b03_20 (xs : List Item) :
    check_ed088fda0b03_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ed088fda0b03_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ed088fda0b03_20 (List.replicate 6 .yes) = .clear := by decide
example : check_ed088fda0b03_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_ed088fda0b03_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第十七条　地下管线施工单位应当履行下列责任：
（一）设置施工标志牌，标明地下管线建设单位、施工单位、施工期限、负责人和联系电话等内容；
（二）按照工程设计图纸或者施工技术标准施工，设置安全防护和警示设施，采取扬尘、噪声防治措施以及生态保护措施，文明施工；
（三）依附于道路建设的，按照道路建设单位安排的工期进行施工；经批准占用或者挖掘道路的，按照批准的位置、面积、期限占用或者挖掘；
（四）核实既有地下管线现状资料，按照施工方案和既有地下管线安全保护方案施工；
（五）发现未查明的地下管线，或者发现既有地下管线埋设位置与现状资料不相符的，立即停止施工，采取相应保护措施，探测查明既有地下管线实际情况方可施工，并报告住房和城乡建设、城市管理部门；
（六）损坏既有地下管线的，立即停止施工，采取应急保护措施，并报告地下管线建设单位和权属单位，以及住房和城乡建设、城市管理部门；
（七）配合做好地下管线相关测量工作；
（八）法律、法规规定的其他责任。
分项义务 · 「地下管线施工单位应当履行下列责任：」
-/
def check_d8dcdb765c55_17 := review .obligation 8
theorem rule_d8dcdb765c55_17 (xs : List Item) :
    check_d8dcdb765c55_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d8dcdb765c55_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d8dcdb765c55_17 (List.replicate 8 .yes) = .clear := by decide
example : check_d8dcdb765c55_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_d8dcdb765c55_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_fa826f46ec5b_2 : Domain := ⟨"江西省", "抚州市", "的文明行为促进活动", false⟩
def check_fa826f46ec5b_2 := route domain_fa826f46ec5b_2
theorem rule_fa826f46ec5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa826f46ec5b_2 p c fact other = .included ↔ territory domain_fa826f46ec5b_2 p c ∧
    fact domain_fa826f46ec5b_2.subject = .yes ∧ (domain_fa826f46ec5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa826f46ec5b_2 p c fact other
example : check_fa826f46ec5b_2 "江西省" "抚州市" (fun _ => .yes) .no = .included := by decide
example : check_fa826f46ec5b_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa826f46ec5b_2 "江西省" "抚州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文
第五条　市、县（区）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
市、县（区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行下列职责：
（一）拟订文明行为促进工作规划和计划；
（二）指导、协调相关单位开展文明行为促进工作；
（三）督促、检查和评估、通报文明行为促进工作实施情况；
（四）组织开展文明行为先进典型宣传、表彰等活动；
（五）受理并按照规定办理对有关部门履行文明行为促进工作职责的建议、投诉；
（六）其他有关文明行为促进工作。
分项义务 · 「市、县（区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行下列职责：」
-/
def check_fa826f46ec5b_5 := review .obligation 6
theorem rule_fa826f46ec5b_5 (xs : List Item) :
    check_fa826f46ec5b_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fa826f46ec5b_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fa826f46ec5b_5 (List.replicate 6 .yes) = .clear := by decide
example : check_fa826f46ec5b_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_fa826f46ec5b_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文
第九条　遵守公共秩序文明行为规范，不得实施下列行为：
（一）损毁路面井盖、照明等公共设施；
（二）擅自在街道两侧和公共场地摆摊设点、堆放物料、搭建设施；
（三）饲养动物未采取安全措施，干扰他人正常生活；
（四）利用网络发布、传播虚假、低俗、淫秽等违法或者违背公序良俗的信息；
（五）其他危害公共秩序的行为。
分项禁止 · 「遵守公共秩序文明行为规范，不得实施下列行为：」
-/
def check_fa826f46ec5b_9 := review .prohibition 5
theorem rule_fa826f46ec5b_9 (xs : List Item) :
    check_fa826f46ec5b_9 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_fa826f46ec5b_9 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_fa826f46ec5b_9 (List.replicate 5 .no) = .clear := by decide
example : check_fa826f46ec5b_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_fa826f46ec5b_9 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文
第十条　遵守公共环境卫生文明行为规范，不得实施下列行为：
（一）在城市建筑物、设施以及树木上涂写、刻画，或者未经批准张挂、张贴宣传品等；
（二）从建筑物内向外抛掷物品；
（三）随地吐痰、便溺，乱扔果皮、纸屑、烟头等废弃物，乱倒垃圾、污水；
（四）利用店铺和摊点经营，不履行清扫保洁义务；
（五）在公共场所组织集会、跳舞、演唱等活动，制造噪声干扰他人正常生活；
（六）在当地人民政府禁止的水域内从事洗涤、洗澡、游泳等活动；
（七）在公共交通工具、电梯等室内公共场所吸烟；
（八）违反规定燃放烟花爆竹；
（九）在禁止区域露天焚烧秸秆、落叶、树枝、枯草，在人口集中地区焚烧塑料、皮革、垃圾等产生有毒有害烟尘和恶臭气体的物质；
（十）在城区露天燃用煤炭、木柴加工食品，在当地人民政府禁止的区域内露天烧烤食品；
（十一）餐饮服务中未有效采取油烟净化措施，超过排放标准排放油烟；
（十二）其他破坏公共环境卫生的行为。
分项禁止 · 「遵守公共环境卫生文明行为规范，不得实施下列行为：」
-/
def check_fa826f46ec5b_10 := review .prohibition 12
theorem rule_fa826f46ec5b_10 (xs : List Item) :
    check_fa826f46ec5b_10 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_fa826f46ec5b_10 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_fa826f46ec5b_10 (List.replicate 12 .no) = .clear := by decide
example : check_fa826f46ec5b_10 (List.replicate 12 .unknown) = .pending := by decide
example : check_fa826f46ec5b_10 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文
第十一条　遵守交通文明行为规范，不得实施下列行为：
（一）向道路上抛洒物品；
（二）驾驶机动车以手持方式使用电话，不按照交通信号指示通行，逆向行驶，违规使用远光灯，深夜通过城区鸣放高音喇叭，违规停放、超车，超速超载，违规变更车道，违规占用人行道、专用车道，行经人行横道时不减速行驶，遇行人正在通过人行横道时不停车让行；
（三）驾驶非机动车以手持方式使用电话，不按照交通信号指示通行，逆向行驶，违规在机动车道、人行道内行驶，违规停放、载人载物；
（四）行人闯红灯，通过路口或者横过道路时不走人行横道或者过街设施，在车行道内坐卧、停留、嬉闹，跨越或者倚坐道路隔离设施；
（五）不给执行紧急任务的警车、消防车、救护车、工程救险车让行；
（六）其他违反交通文明规范的行为。
分项禁止 · 「遵守交通文明行为规范，不得实施下列行为：」
-/
def check_fa826f46ec5b_11 := review .prohibition 6
theorem rule_fa826f46ec5b_11 (xs : List Item) :
    check_fa826f46ec5b_11 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_fa826f46ec5b_11 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_fa826f46ec5b_11 (List.replicate 6 .no) = .clear := by decide
example : check_fa826f46ec5b_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_fa826f46ec5b_11 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文
第十二条　遵守社区公共文明行为规范，不得实施下列行为：
（一）违规搭建建筑物、构筑物，损坏或者擅自变动房屋承重结构、主体结构，擅自在非承重外墙上开门开窗，破坏或者改变房屋外观；
（二）侵占公共绿地等场地种植蔬菜、围合庭院；
（三）损坏或者擅自占用、改建、移装物业共用部位、共用设施设备，擅自改变其用途；
（四）装饰装修房屋影响他人生活；
（五）占用防火间距，占用、阻塞、封闭疏散通道、安全出口、消防车通道；
（六）在市区内违规饲养家禽、家畜；
（七）其他违反社区公共文明规范的行为。
分项禁止 · 「遵守社区公共文明行为规范，不得实施下列行为：」
-/
def check_fa826f46ec5b_12 := review .prohibition 7
theorem rule_fa826f46ec5b_12 (xs : List Item) :
    check_fa826f46ec5b_12 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_fa826f46ec5b_12 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_fa826f46ec5b_12 (List.replicate 7 .no) = .clear := by decide
example : check_fa826f46ec5b_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_fa826f46ec5b_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文
第二条　本市行政区域内电动自行车登记、通行、停放以及相关管理活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车登记、通行、停放以及相关管理活动，适用本条例。」
-/
def domain_3508e9d211d4_2 : Domain := ⟨"江西省", "抚州市", "电动自行车登记、通行、停放以及相关管理活动", false⟩
def check_3508e9d211d4_2 := route domain_3508e9d211d4_2
theorem rule_3508e9d211d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3508e9d211d4_2 p c fact other = .included ↔ territory domain_3508e9d211d4_2 p c ∧
    fact domain_3508e9d211d4_2.subject = .yes ∧ (domain_3508e9d211d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3508e9d211d4_2 p c fact other
example : check_3508e9d211d4_2 "江西省" "抚州市" (fun _ => .yes) .no = .included := by decide
example : check_3508e9d211d4_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3508e9d211d4_2 "江西省" "抚州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文
第十四条　在道路上驾驶电动自行车，应当遵守下列规定：
（一）在非机动车道内行驶；在没有非机动车道的道路上，靠车行道的右侧行驶；非机动车道被占用无法正常通行时，可以在受阻路段借用相邻的机动车道靠右侧行驶，并在驶过被占用路段后迅速驶回非机动车道；
（二）按照交通信号灯、交通标志、交通标线指示通行，服从交通警察的指挥；
（三）通过有交通信号灯控制的交叉路口，遇有停止信号时，应当依次停在非机动车信号灯等候区域；没有指定等候区域的，应当依次停在路口停止线以外；没有停止线的，停在路口以外；
（四）保持制动器、喇叭、车灯和夜间反光装置完好，夜间驾驶时开启车灯；
（五）与相邻行驶的车辆保持安全距离，在与行人混行的道路上或者行经人行横道时避让行人；
（六）变更车道、靠边停车时减速慢行，并提前开启转向灯或者鸣喇叭；
（七）超车时确认有安全距离，不得妨碍被超越的车辆行驶；
（八）载物高度从地面起不得超过一百五十厘米，宽度左右各不得超出车把十五厘米，长度前端不得超出车轮，后端不得超出车身三十厘米；
（九）法律、法规的其他规定。
在道路上驾驶电动自行车，驾乘人员应当按照规定佩戴安全头盔。具体实施时间和区域，由市人民政府规定。
因年迈或者身体健康等原因导致驾驶能力欠缺的人员，应当避免驾驶电动自行车上道路行驶。
分项义务 · 「在道路上驾驶电动自行车，应当遵守下列规定：」
-/
def check_3508e9d211d4_14 := review .obligation 9
theorem rule_3508e9d211d4_14 (xs : List Item) :
    check_3508e9d211d4_14 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3508e9d211d4_14 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3508e9d211d4_14 (List.replicate 9 .yes) = .clear := by decide
example : check_3508e9d211d4_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_3508e9d211d4_14 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
