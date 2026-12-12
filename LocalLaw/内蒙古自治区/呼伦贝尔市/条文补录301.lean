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

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第二十条　村容村貌建设应当符合下列要求：
（一）文物以外的临街建筑应当与周围景观环境相协调，建筑立面应当相对统一，保持干净整洁，破损墙体应当及时维修；
（二）合理设置垃圾收集点和垃圾收集容器，保持环境清洁；
（三）房前屋后整洁，无污水溢流，无散落垃圾，生产生活用品集中有序存放；
（四）宣传栏、广告牌等设置规范，整洁有序，无乱贴乱画乱刻现象；
（五）供电和照明设施排列整齐，广播设施安全美观，无私拉乱接电线、电缆现象；
（六）圈养畜禽，保持圈舍清洁卫生，不影响周边生活环境；
（七）古树名木采取设置围护栏等方法进行保护，应当设置标志牌；
（八）施工现场封闭运行，安全围挡坚固美观；
（九）新建苏木乡镇、嘎查村内道路时，保证雨水排放通畅，同步建设各类管网和路灯等设施，或者预留空间；
（十）公共通道两侧有一定范围的公用空间；
（十一）苏木乡镇、嘎查村内无露天粪坑和简易茅厕。
分项义务 · 「村容村貌建设应当符合下列要求：」
-/
def check_23f7c63f326b_20 := review .obligation 11
theorem rule_23f7c63f326b_20 (xs : List Item) :
    check_23f7c63f326b_20 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_23f7c63f326b_20 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_23f7c63f326b_20 (List.replicate 11 .yes) = .clear := by decide
example : check_23f7c63f326b_20 (List.replicate 11 .unknown) = .pending := by decide
example : check_23f7c63f326b_20 (List.replicate 10 .no) = .wrongCount := by decide

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第三十五条　生活垃圾的收集、运输应当遵守下列规定：
（一）及时清运，防止二次污染；
（二）对已经分类的生活垃圾分装运输；
（三）采取密闭等措施防止运输过程中扬撒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运房（点）和周边环境干净整洁；
（五）法律法规的其他规定。
分项义务 · 「生活垃圾的收集、运输应当遵守下列规定：」
-/
def check_23f7c63f326b_35 := review .obligation 5
theorem rule_23f7c63f326b_35 (xs : List Item) :
    check_23f7c63f326b_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_23f7c63f326b_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_23f7c63f326b_35 (List.replicate 5 .yes) = .clear := by decide
example : check_23f7c63f326b_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_23f7c63f326b_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第二条　本市行政区域内历史建筑的确定、保护、管理和利用，适用本条例。
本条例所称历史建筑，是指经市、旗（市、区）人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
地域和事项 · 「本市行政区域内历史建筑的确定、保护、管理和利用，适用本条例。」
-/
def domain_52afc730ab25_2 : Domain := ⟨"内蒙古自治区", "呼伦贝尔市", "历史建筑的确定、保护、管理和利用", false⟩
def check_52afc730ab25_2 := route domain_52afc730ab25_2
theorem rule_52afc730ab25_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52afc730ab25_2 p c fact other = .included ↔ territory domain_52afc730ab25_2 p c ∧
    fact domain_52afc730ab25_2.subject = .yes ∧ (domain_52afc730ab25_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52afc730ab25_2 p c fact other
example : check_52afc730ab25_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .yes) .no = .included := by decide
example : check_52afc730ab25_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52afc730ab25_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第八条　在养犬管理工作中，农牧部门应当履行下列职责：
（一）负责犬只的免疫、检疫，发放免疫证；
（二）负责犬只养殖场防疫条件检查；
（三）查处违法开设犬只养殖场、从事犬只诊疗活动的行为；
（四）加强对病死犬只无害化处理公共设施运营的监督管理，并将运营单位的责任区域位置和联系方式向社会公布；
（五）负责指导和监管养犬人或者管理人对犬尸的无害化处理；
（六）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预防和控制。
分项义务 · 「在养犬管理工作中，农牧部门应当履行下列职责：」
-/
def check_3802efd37c2e_8 := review .obligation 6
theorem rule_3802efd37c2e_8 (xs : List Item) :
    check_3802efd37c2e_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3802efd37c2e_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3802efd37c2e_8 (List.replicate 6 .yes) = .clear := by decide
example : check_3802efd37c2e_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_3802efd37c2e_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第十八条　携犬外出应当遵守下列规定：
（一）使用牵引带（绳）牵领，牵引带（绳）不得超过1.5米；
（二）为犬只佩戴犬牌；
（三）主动避让行人，特别是老年人、残疾人、孕妇和儿童；
（四）乘坐电梯或者在人员密集场所，应当为犬只佩戴嘴套，怀抱或者将犬只装入犬袋、犬笼；
（五）即时清除犬只粪便。
分项义务 · 「携犬外出应当遵守下列规定：」
-/
def check_3802efd37c2e_18 := review .obligation 5
theorem rule_3802efd37c2e_18 (xs : List Item) :
    check_3802efd37c2e_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3802efd37c2e_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3802efd37c2e_18 (List.replicate 5 .yes) = .clear := by decide
example : check_3802efd37c2e_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_3802efd37c2e_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理。」
-/
def domain_41f11edd2e60_2 : Domain := ⟨"内蒙古自治区", "呼伦贝尔市", "大气污染防治及其监督管理", false⟩
def check_41f11edd2e60_2 := route domain_41f11edd2e60_2
theorem rule_41f11edd2e60_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41f11edd2e60_2 p c fact other = .included ↔ territory domain_41f11edd2e60_2 p c ∧
    fact domain_41f11edd2e60_2.subject = .yes ∧ (domain_41f11edd2e60_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41f11edd2e60_2 p c fact other
example : check_41f11edd2e60_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .yes) .no = .included := by decide
example : check_41f11edd2e60_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41f11edd2e60_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文
第十二条　向大气排放污染物的排污单位，应当履行下列义务：
（一）按照国家、自治区的规定，设置、使用大气污染物排放口及其标志、永久性监测点位和采样监测平台；
（二）主动接受和配合生态环境主管部门或者其他监督管理部门开展监督性监测；
（三）建立监测数据档案，并保存原始监测记录。
分项义务 · 「向大气排放污染物的排污单位，应当履行下列义务：」
-/
def check_41f11edd2e60_12 := review .obligation 3
theorem rule_41f11edd2e60_12 (xs : List Item) :
    check_41f11edd2e60_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_41f11edd2e60_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_41f11edd2e60_12 (List.replicate 3 .yes) = .clear := by decide
example : check_41f11edd2e60_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_41f11edd2e60_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文
第十三条　祭祀活动应当维护公共秩序，不得违反法律、法规，不得违背公序良俗。在城市建成区的街道、广场、公共绿地、河道、居民小区等公共区域，禁止下列行为：
（一）焚烧丧葬祭奠用品、逝者遗物；
（二）搭设灵棚，抛撒、摆放丧葬祭奠用品。
旗（市、区）人民政府可以根据实际情况在城市建成区以外依法划定禁止区域，并向社会公布。禁止区域应当根据经济社会发展情况及时调整。
分项禁止 · 「在城市建成区的街道、广场、公共绿地、河道、居民小区等公共区域，禁止下列行为：」
-/
def check_d0747b4b4e1d_13 := review .prohibition 2
theorem rule_d0747b4b4e1d_13 (xs : List Item) :
    check_d0747b4b4e1d_13 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_d0747b4b4e1d_13 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_d0747b4b4e1d_13 (List.replicate 2 .no) = .clear := by decide
example : check_d0747b4b4e1d_13 (List.replicate 2 .unknown) = .pending := by decide
example : check_d0747b4b4e1d_13 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文
第十六条　有下列情形之一的，可以申请对樟子松古树进行伐除：
（一）已经认定樟子松古树死亡的；
（二）感染松材线虫等传播性有害生物，且不可防治的。
伐除樟子松古树应当制定伐除方案，并按照有关法律、法规的规定审批。
死亡的樟子松古树仍具有重要历史、文化、景观、科研等价值或者重要纪念意义的，经市人民政府林业和草原主管部门确认后，由海拉尔国家森林公园管理机构采取措施消除安全隐患后予以保留。
列举情形之一 · 「有下列情形之一的，可以申请对樟子松古树进行伐除：」
-/
def check_4df1c9f4b6f0_16 := review .alternative 2
theorem rule_4df1c9f4b6f0_16 (xs : List Item) :
    check_4df1c9f4b6f0_16 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_4df1c9f4b6f0_16 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_4df1c9f4b6f0_16 (List.replicate 2 .no) = .clear := by decide
example : check_4df1c9f4b6f0_16 (List.replicate 2 .unknown) = .pending := by decide
example : check_4df1c9f4b6f0_16 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第十八条　电梯乘用人使用电梯应当遵守电梯安全注意事项，安全文明有序乘用电梯，禁止下列行为：
（一）使用明示停止使用的电梯；
（二）强行开启或者阻挡关闭电梯层门、轿厢门；
（三）在电梯轿厢内打闹、蹦跳，遗撒垃圾、杂物，使用明火、吸烟或者在运行的自动扶梯、自动人行道上攀爬、逆行；
（四）将摩托车、电动车、三轮车带入载人电梯；
（五）携带蓄电池等易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（六）乘用超过额定载荷的电梯或者运载超过额定载荷的货物；
（七）非紧急状态下使用紧急停止装置；
（八）拆除或者损坏电梯零部件、附属设施和标志；
（九）未采取安全防护、防洒漏措施运送装修材料或者大件物品；
（十）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全乘用电梯的监护义务。
分项禁止 · 「电梯乘用人使用电梯应当遵守电梯安全注意事项，安全文明有序乘用电梯，禁止下列行为：」
-/
def check_cfd7fc1dd184_18 := review .prohibition 10
theorem rule_cfd7fc1dd184_18 (xs : List Item) :
    check_cfd7fc1dd184_18 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_cfd7fc1dd184_18 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_cfd7fc1dd184_18 (List.replicate 10 .no) = .clear := by decide
example : check_cfd7fc1dd184_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_cfd7fc1dd184_18 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文
第二十四条　电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向旗（市、区）人民政府市场监督管理部门报告：
（一）使用未经检验、检测或者经检验、检测不符合要求的电梯；
（二）使用未依法办理使用登记的电梯；
（三）使用存在严重事故隐患、严重故障或者已经报停、报废的电梯；
（四）其他严重危及电梯使用安全的情形。
市场监督管理部门接到报告后，应当及时予以处理。
列举情形之一 · 「电梯维护保养单位发现电梯使用单位有下列情形之一的，应当及时向旗（市、区）人民政府市场监督管理部门报告：」
-/
def check_cfd7fc1dd184_24 := review .alternative 4
theorem rule_cfd7fc1dd184_24 (xs : List Item) :
    check_cfd7fc1dd184_24 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_cfd7fc1dd184_24 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_cfd7fc1dd184_24 (List.replicate 4 .no) = .clear := by decide
example : check_cfd7fc1dd184_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_cfd7fc1dd184_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文
第二条　本条例适用于本市行政区域内新建、改扩建和生产矿山的绿色矿山建设和管理。
地域和事项 · 「本条例适用于本市行政区域内新建、改扩建和生产矿山的绿色矿山建设和管理。」
-/
def domain_9440267c77ff_2 : Domain := ⟨"内蒙古自治区", "呼伦贝尔市", "新建、改扩建和生产矿山的绿色矿山建设和管理", false⟩
def check_9440267c77ff_2 := route domain_9440267c77ff_2
theorem rule_9440267c77ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9440267c77ff_2 p c fact other = .included ↔ territory domain_9440267c77ff_2 p c ∧
    fact domain_9440267c77ff_2.subject = .yes ∧ (domain_9440267c77ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9440267c77ff_2 p c fact other
example : check_9440267c77ff_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .yes) .no = .included := by decide
example : check_9440267c77ff_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9440267c77ff_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文
第三十五条　市、旗（市、区）人民政府相关部门在绿色矿山监督管理工作中履行下列职责：
（一）能源主管部门负责组织拟订能源产业发展规划，承担全市煤矿项目建设、生产秩序和生产能力监督管理，承担煤矿建设项目初步设计审查等工作，按照规定权限承担绿色充填开采等项目的审批、验收等工作，负责能源领域科技创新成果及先进技术、工艺、设备的推广应用；
（二）应急管理主管部门负责矿山安全生产监督管理，审查安全设施设计，监督企业落实安全措施，确保矿山安全生产；
（三）财政主管部门负责统筹落实绿色矿山监督管理经费；
（四）自然资源主管部门负责绿色矿山建设的审核、逐级上报工作，对矿产资源开发利用方案、矿山地质环境保护与土地复垦和矿山地质环境治理恢复基金等实施监督管理；
（五）生态环境主管部门负责环境影响评价、对矿山污染物和固体废弃物的处理等情况实施监督管理；
（六）水行政主管部门负责矿山取水、水土流失防治、防洪安全和非常规水综合利用监督管理，严格审查水土保持方案，并监督实施；
（七）林业和草原主管部门负责对矿山占用林地和草原情况进行监督管理；
（八）其他部门按照各自职责对绿色矿山建设实施监督管理。
分项义务 · 「市、旗（市、区）人民政府相关部门在绿色矿山监督管理工作中履行下列职责：」
-/
def check_9440267c77ff_35 := review .obligation 8
theorem rule_9440267c77ff_35 (xs : List Item) :
    check_9440267c77ff_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9440267c77ff_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9440267c77ff_35 (List.replicate 8 .yes) = .clear := by decide
example : check_9440267c77ff_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_9440267c77ff_35 (List.replicate 7 .no) = .wrongCount := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第二条　本市行政区域内集中式饮用水水源的保护和监督管理，适用本条例。
本条例所称集中式饮用水水源，是指通过公共供水系统，向城乡居民提供生活饮用水的和具有一定供水规模的地表及地下饮用水水源。
地域和事项 · 「本市行政区域内集中式饮用水水源的保护和监督管理，适用本条例。」
-/
def domain_0e6a442b04a8_2 : Domain := ⟨"内蒙古自治区", "呼伦贝尔市", "集中式饮用水水源的保护和监督管理", false⟩
def check_0e6a442b04a8_2 := route domain_0e6a442b04a8_2
theorem rule_0e6a442b04a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e6a442b04a8_2 p c fact other = .included ↔ territory domain_0e6a442b04a8_2 p c ∧
    fact domain_0e6a442b04a8_2.subject = .yes ∧ (domain_0e6a442b04a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e6a442b04a8_2 p c fact other
example : check_0e6a442b04a8_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .yes) .no = .included := by decide
example : check_0e6a442b04a8_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e6a442b04a8_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第十四条　在集中式饮用水水源二级保护区内，禁止下列行为：
（一）集中式饮用水水源准保护区内禁止的行为；
（二）设置排污口；
（三）新建、改建、扩建排放污染物的建设项目或者其他设施；
（四）从事挖沙、取土、采石、非合理化养殖、灌溉等其他可能造成水土流失的活动；
（五）与饮用水供水无关的勘查、开采等活动；
（六）法律、法规规定的其他可能污染饮用水水源的行为。
在集中式饮用水水源二级保护区内，已经建成的排放污染物的建设项目，由市、旗（市、区）人民政府依法责令拆除或者关闭。
分项禁止 · 「在集中式饮用水水源二级保护区内，禁止下列行为：」
-/
def check_0e6a442b04a8_14 := review .prohibition 6
theorem rule_0e6a442b04a8_14 (xs : List Item) :
    check_0e6a442b04a8_14 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_0e6a442b04a8_14 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_0e6a442b04a8_14 (List.replicate 6 .no) = .clear := by decide
example : check_0e6a442b04a8_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_0e6a442b04a8_14 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第十五条　在集中式饮用水水源一级保护区内，禁止下列行为：
（一）集中式饮用水水源二级保护区内禁止的行为；
（二）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（三）从事网箱养殖、放养畜禽、旅游、游泳、垂钓、漂流、露营、野炊、烧烤、住宿、餐饮经营、在饮用水水体洗涤或者其他可能污染饮用水水体的行为。
在集中式饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由市、旗（市、区）人民政府依法责令拆除或者关闭。
分项禁止 · 「在集中式饮用水水源一级保护区内，禁止下列行为：」
-/
def check_0e6a442b04a8_15 := review .prohibition 3
theorem rule_0e6a442b04a8_15 (xs : List Item) :
    check_0e6a442b04a8_15 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_0e6a442b04a8_15 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_0e6a442b04a8_15 (List.replicate 3 .no) = .clear := by decide
example : check_0e6a442b04a8_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_0e6a442b04a8_15 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第十八条　市人民政府生态环境主管部门、水行政主管部门应当履行下列职责：
（一）市人民政府生态环境主管部门应当加强建设项目对集中式饮用水水源环境影响评价工作；
（二）市、旗（市、区）人民政府水行政主管部门应当组织开展集中式饮用水水源安全保障达标建设评估工作。
分项义务 · 「市人民政府生态环境主管部门、水行政主管部门应当履行下列职责：」
-/
def check_0e6a442b04a8_18 := review .obligation 2
theorem rule_0e6a442b04a8_18 (xs : List Item) :
    check_0e6a442b04a8_18 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_0e6a442b04a8_18 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_0e6a442b04a8_18 (List.replicate 2 .yes) = .clear := by decide
example : check_0e6a442b04a8_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_0e6a442b04a8_18 (List.replicate 1 .no) = .wrongCount := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第二十六条　市人民政府生态环境主管部门应当履行下列职责：
（一）监测、评估本行政区域饮用水水源水质等饮用水安全状况，并至少每季度向社会公开一次饮用水水源水质状况信息；
（二）开展集中式饮用水水源保护区内污染源监督检查，及时调查处理影响和可能影响集中式饮用水水源水质的行为；
（三）定期评估集中式饮用水水源环境质量状况，并将评估结果报告本级人民政府；
（四）法律、法规规定的其他监督管理职责。
分项义务 · 「市人民政府生态环境主管部门应当履行下列职责：」
-/
def check_0e6a442b04a8_26 := review .obligation 4
theorem rule_0e6a442b04a8_26 (xs : List Item) :
    check_0e6a442b04a8_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0e6a442b04a8_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0e6a442b04a8_26 (List.replicate 4 .yes) = .clear := by decide
example : check_0e6a442b04a8_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_0e6a442b04a8_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第二十七条　市、旗（市、区）人民政府水行政主管部门应当履行下列职责：
（一）落实取水许可制度，制定水源取水计划；
（二）指导、监管农村牧区饮水工程建设和运行管理工作；
（三）法律、法规规定的其他监督管理职责。
分项义务 · 「市、旗（市、区）人民政府水行政主管部门应当履行下列职责：」
-/
def check_0e6a442b04a8_27 := review .obligation 3
theorem rule_0e6a442b04a8_27 (xs : List Item) :
    check_0e6a442b04a8_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0e6a442b04a8_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0e6a442b04a8_27 (List.replicate 3 .yes) = .clear := by decide
example : check_0e6a442b04a8_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_0e6a442b04a8_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文
第二条　本市行政区域内非物质文化遗产代表性传承人的申报认定、保护管理，适用本条例。
本条例所称非物质文化遗产代表性传承人，是指承担非物质文化遗产代表性项目传承责任，在特定领域内具有代表性，并在一定区域内具有较大影响，经市、旗（市、区）人民政府文化主管部门认定公布的传承人。
地域和事项 · 「本市行政区域内非物质文化遗产代表性传承人的申报认定、保护管理，适用本条例。」
-/
def domain_091e3df74af0_2 : Domain := ⟨"内蒙古自治区", "呼伦贝尔市", "非物质文化遗产代表性传承人的申报认定、保护管理", false⟩
def check_091e3df74af0_2 := route domain_091e3df74af0_2
theorem rule_091e3df74af0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_091e3df74af0_2 p c fact other = .included ↔ territory domain_091e3df74af0_2 p c ∧
    fact domain_091e3df74af0_2.subject = .yes ∧ (domain_091e3df74af0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_091e3df74af0_2 p c fact other
example : check_091e3df74af0_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .yes) .no = .included := by decide
example : check_091e3df74af0_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_091e3df74af0_2 "内蒙古自治区" "呼伦贝尔市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文
第十条　申报或者被推荐为市级、旗（市、区）级非物质文化遗产代表性传承人，应当符合下列条件：
（一）爱国敬业，遵纪守法，诚信友善，德艺双馨，遵守社会公德，有较强的使命感和责任感；
（二）长期从事该项非物质文化遗产传承实践，熟练掌握其传承的非物质文化遗产代表性项目知识和核心技艺，具备传习能力；
（三）在该项非物质文化遗产的传承中具有核心作用，并在一定区域内具有较大影响力；
（四）积极开展传承、传播活动，培养后继人才；
（五）法律法规规定的其他条件。
仅从事非物质文化遗产资料收集、整理、研究与管理、经营、传播的人员，以及不直接从事非物质文化遗产传承实践活动的其他人员，不得认定为非物质文化遗产代表性传承人。
分项义务 · 「申报或者被推荐为市级、旗（市、区）级非物质文化遗产代表性传承人，应当符合下列条件：」
-/
def check_091e3df74af0_10 := review .obligation 5
theorem rule_091e3df74af0_10 (xs : List Item) :
    check_091e3df74af0_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_091e3df74af0_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_091e3df74af0_10 (List.replicate 5 .yes) = .clear := by decide
example : check_091e3df74af0_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_091e3df74af0_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文
第十一条　申报非物质文化遗产代表性传承人应当提供下列材料：
（一）申请人的基本情况；
（二）申请人的传承谱系或者师承脉络、学习与实践经历；
（三）申请人所掌握的非物质文化遗产知识和核心技艺、成就以及相关证明材料；
（四）申请人授徒传艺等情况；
（五）申请人持有该项目的相关实物、资料等情况；
（六）申请人志愿从事非物质文化遗产传承活动，履行代表性传承人相关义务的书面声明；
（七）其他有助于说明申请人具有代表性和影响力的材料。
旗（市、区）级非物质文化遗产代表性传承人申报市级非物质文化遗产代表性传承人的，还应当提交被认定为旗（市、区）级非物质文化遗产代表性传承人的时间等基本信息。
市、旗（市、区）各部门直属单位经其主管部门审核同意后，向同级人民政府文化主管部门推荐市级、旗（市、区）级非物质文化遗产代表性传承人，推荐材料应当包括前款相应内容。
分项义务 · 「申报非物质文化遗产代表性传承人应当提供下列材料：」
-/
def check_091e3df74af0_11 := review .obligation 7
theorem rule_091e3df74af0_11 (xs : List Item) :
    check_091e3df74af0_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_091e3df74af0_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_091e3df74af0_11 (List.replicate 7 .yes) = .clear := by decide
example : check_091e3df74af0_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_091e3df74af0_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文
第十七条　非物质文化遗产代表性传承人应当履行下列义务：
（一）配合文化主管部门和其他有关部门开展非物质文化遗产代表性项目的调查和数据库建设；
（二）采取授徒或者其他方式开展传承活动，积极传授技艺，培养后继人才；
（三）维护所代表的非物质文化遗产内容和形式的完整性、真实性，妥善保存、保护所掌握的知识、技艺以及有关原始资料、实物、场所等；
（四）积极参加非物质文化遗产公益性宣传推广、交流研讨、展览展示展演等活动；
（五）其他与非物质文化遗产保护传承有关的义务。
分项义务 · 「非物质文化遗产代表性传承人应当履行下列义务：」
-/
def check_091e3df74af0_17 := review .obligation 5
theorem rule_091e3df74af0_17 (xs : List Item) :
    check_091e3df74af0_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_091e3df74af0_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_091e3df74af0_17 (List.replicate 5 .yes) = .clear := by decide
example : check_091e3df74af0_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_091e3df74af0_17 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
