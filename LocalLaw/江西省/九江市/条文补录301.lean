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

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文
第二条　本条例适用于本市行政区域内历史建筑的确定、保护、管理和利用等活动。
本条例所称历史建筑，是指经市、县（市）人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物。
地域和事项 · 「本条例适用于本市行政区域内历史建筑的确定、保护、管理和利用等活动。」
-/
def domain_7f35c026810a_2 : Domain := ⟨"江西省", "九江市", "历史建筑的确定、保护、管理和利用等活动", false⟩
def check_7f35c026810a_2 := route domain_7f35c026810a_2
theorem rule_7f35c026810a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7f35c026810a_2 p c fact other = .included ↔ territory domain_7f35c026810a_2 p c ∧
    fact domain_7f35c026810a_2.subject = .yes ∧ (domain_7f35c026810a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7f35c026810a_2 p c fact other
example : check_7f35c026810a_2 "江西省" "九江市" (fun _ => .yes) .no = .included := by decide
example : check_7f35c026810a_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7f35c026810a_2 "江西省" "九江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《九江市城区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906
原文
第五条　燃放烟花爆竹应当遵守下列规定：
（一）不得将点燃的烟花爆竹向人员、车辆、建筑物、构筑物投射、抛掷；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）不得在建筑物内及其公共走廊、楼梯、屋顶、阳台、窗口燃放烟花爆竹；
（四）不得采用其他危害公共安全和人身、财产安全的方式燃放烟花爆竹。
无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他成年人陪同。
分项义务 · 「燃放烟花爆竹应当遵守下列规定：」
-/
def check_b46401139f2b_5 := review .obligation 4
theorem rule_b46401139f2b_5 (xs : List Item) :
    check_b46401139f2b_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b46401139f2b_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b46401139f2b_5 (List.replicate 4 .yes) = .clear := by decide
example : check_b46401139f2b_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_b46401139f2b_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文
第十四条　养犬人不得放任犬只自行外出，携带犬只出户应当遵守下列规定：
（一）为犬只佩戴犬牌，由完全民事行为能力人用1.5米以下的束犬链（绳）牵领携带；
（二）不得携犬只进入国家机关、学校、博物馆等场所及其他设有犬类禁入标志的重点景区、公园等区域，但是为犬只开设的专门服务场所除外；
（三）上学、放学期间不得在中小学和幼儿园校门口周边道路携犬逗留；
（四）携带犬只进入公共楼道、电梯等狭小空间或者人群密集区域的，应当采取近身约束犬只、为犬只佩戴嘴套或者将犬只装入犬袋（笼）等措施；
（五）不得携带犬只乘坐城市公交车，携带犬只乘坐出租车（含网约车）的，应当征得驾驶员和同车乘客的同意；
（六）即时清除犬只排泄物；
（七）法律、法规的其他规定。
携犬出户应当主动避让行人，尤其是老年人、儿童、残疾人、孕妇等。
本条第一款第二项规定以外的其他场所，其经营者、管理者有权对携犬只进入作出限制；禁止犬只进入的应当设置明显的禁入标志，可以提供临时寄存犬只的设施，为养犬人提供便利。
分项义务 · 「养犬人不得放任犬只自行外出，携带犬只出户应当遵守下列规定：」
-/
def check_b2a8e073894f_14 := review .obligation 7
theorem rule_b2a8e073894f_14 (xs : List Item) :
    check_b2a8e073894f_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b2a8e073894f_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b2a8e073894f_14 (List.replicate 7 .yes) = .clear := by decide
example : check_b2a8e073894f_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_b2a8e073894f_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文
第二十一条　驾驶机动车在城市道路上行驶应当遵守下列规定：
（一）通过设置有延长待转区的路口时，应当依次进入待转区等待；
（二）夜间在有路灯的城市道路上行驶时，不得使用远光灯；
（三）不得有以手持方式使用电话、观看视频等妨碍安全驾驶的行为；
（四）机动车行经人行横道时，应当减速行驶；遇行人正在通过人行横道，应当停车让行；
（五）在设有主道、辅道的城市道路上，摩托车和实行临时通行标志管理的三轮、四轮车辆应当在辅道上行驶，没有辅道的在机动车道最右侧行驶，实行临时通行标志管理的二轮车辆应当在非机动车道上行驶；
（六）法律、法规的其他规定。
分项义务 · 「驾驶机动车在城市道路上行驶应当遵守下列规定：」
-/
def check_b8255bb92e67_21 := review .obligation 6
theorem rule_b8255bb92e67_21 (xs : List Item) :
    check_b8255bb92e67_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b8255bb92e67_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b8255bb92e67_21 (List.replicate 6 .yes) = .clear := by decide
example : check_b8255bb92e67_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_b8255bb92e67_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_d3719e2a9378_2 : Domain := ⟨"江西省", "九江市", "的文明行为促进活动", false⟩
def check_d3719e2a9378_2 := route domain_d3719e2a9378_2
theorem rule_d3719e2a9378_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3719e2a9378_2 p c fact other = .included ↔ territory domain_d3719e2a9378_2 p c ∧
    fact domain_d3719e2a9378_2.subject = .yes ∧ (domain_d3719e2a9378_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3719e2a9378_2 p c fact other
example : check_d3719e2a9378_2 "江西省" "九江市" (fun _ => .yes) .no = .included := by decide
example : check_d3719e2a9378_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3719e2a9378_2 "江西省" "九江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第二十二条　城市管理区内饲养犬只应当遵守下列规定：
（一）不得饲养危险犬只；
（二）不得驱使、放任犬只伤害、恐吓他人；
（三）犬吠影响他人时，应当采取有效措施予以制止；
（四）不得在住宅小区的公共区域养犬；
（五）不得虐待、遗弃犬只，不得随意抛弃犬只尸体；
（六）其他法律、法规的相关规定。
危险犬只的标准、品种名录由市公安机关会同同级农业农村主管部门确定，并向社会公布。因特殊工作需要饲养危险犬只的，经县（市、区）公安机关批准，不受前款限制。
分项义务 · 「城市管理区内饲养犬只应当遵守下列规定：」
-/
def check_d3719e2a9378_22 := review .obligation 6
theorem rule_d3719e2a9378_22 (xs : List Item) :
    check_d3719e2a9378_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d3719e2a9378_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d3719e2a9378_22 (List.replicate 6 .yes) = .clear := by decide
example : check_d3719e2a9378_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_d3719e2a9378_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第二十三条　城市管理区内携犬出户应当遵守下列规定：
（一）携犬出户的个人应当具有完全民事行为能力；
（二）挂犬牌、用犬绳（链）牵领犬只，主动避让他人；
（三）不得携工作犬、导盲犬之外的犬只乘坐公共交通工具，进入国家机关、学校、医院、商场等场所以及设有犬类禁入标识的区域；
（四）[即时]{.mark}清理犬只排泄物。
分项义务 · 「城市管理区内携犬出户应当遵守下列规定：」
-/
def check_d3719e2a9378_23 := review .obligation 4
theorem rule_d3719e2a9378_23 (xs : List Item) :
    check_d3719e2a9378_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d3719e2a9378_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d3719e2a9378_23 (List.replicate 4 .yes) = .clear := by decide
example : check_d3719e2a9378_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_d3719e2a9378_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第十七条　业主委员会负责执行业主大会决定的事项，履行下列职责：
（一）召集业主大会会议，报告业主委员会履职及物业管理实施情况；
（二）与物业服务人签订和解除物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）拟定公共收益资金使用和管理措施；
（五）监督住宅专项维修资金的使用；
（六）督促业主按时支付物业费；
（七）监督管理规约的实施；
（八）调解业主间因物业使用、维护和管理产生的纠纷；
（九）对业主、物业使用人违法违规装饰装修房屋进行劝阻；
（十）对任意弃置垃圾、排放污染物或者噪声、违反规定饲养动物、违章搭建、侵占通道等损害他人合法权益的行为，依照法律、法规以及管理规约，请求行为人停止侵害、排除妨害、消除危险、恢复原状、赔偿损失；
（十一）维护业主公共利益；
（十二）业主大会赋予的其他职责。
分项义务 · 「业主委员会负责执行业主大会决定的事项，履行下列职责：」
-/
def check_5bcb7bb5ae93_17 := review .obligation 12
theorem rule_5bcb7bb5ae93_17 (xs : List Item) :
    check_5bcb7bb5ae93_17 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_5bcb7bb5ae93_17 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_5bcb7bb5ae93_17 (List.replicate 12 .yes) = .clear := by decide
example : check_5bcb7bb5ae93_17 (List.replicate 12 .unknown) = .pending := by decide
example : check_5bcb7bb5ae93_17 (List.replicate 11 .no) = .wrongCount := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第二十条　业主委员会成员、候补成员不得有下列行为：
（一）干扰、阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料或擅自使用业主大会、业主委员会印章；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）违反业主大会议事规则或者未经业主大会授权，擅自与物业服务人签订、修改物业服务合同，擅自决定应当由业主或者业主委员会共同决定的事项；
（五）挪用、侵占业主共有财产或者将业主共有财产借给他人、设定担保；
（六）收受建设单位、物业服务人和有利害关系的其他单位、个人提供的财物或者其他利益；
（七）违规泄露业主信息；
（八）侵害业主合法权益的其他行为。
业主委员会成员、候补成员存在违反《江西省物业管理条例》有关规定或者前款规定行为的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员、候补成员资格。
分项禁止 · 「业主委员会成员、候补成员不得有下列行为：」
-/
def check_5bcb7bb5ae93_20 := review .prohibition 8
theorem rule_5bcb7bb5ae93_20 (xs : List Item) :
    check_5bcb7bb5ae93_20 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_5bcb7bb5ae93_20 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_5bcb7bb5ae93_20 (List.replicate 8 .no) = .clear := by decide
example : check_5bcb7bb5ae93_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_5bcb7bb5ae93_20 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第三十四条　业主、物业使用人使用物业，应当遵守法律、法规和管理规约的规定，不得损害公共利益和他人合法权益。物业管理区域内不得从事下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构；
（二）占用地上或者地下空间违法搭建建筑物、构筑物；
（三）擅自将住宅改变为经营性用房；
（四）损坏、挪用或者擅自拆除、停用消防设施和器材，埋压、圈占、遮挡消火栓或者占用防火间距，占用、堵塞、封闭疏散通道、安全出口、消防车通道等妨碍安全疏散和消防车通行的行为；
（五）乱设摊点或者随意倾倒、抛洒、堆放垃圾，从建筑物中抛掷物品；
（六）擅自占用公共空间停放车辆；
（七）影响邻居通风、采光，违反关于社会生活噪声污染防治的法律、法规规定制造噪声干扰他人正常生活；
（八）排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟；
（九）违反规定出租房屋；
（十）法律、法规以及管理规约禁止的其他行为。
物业服务人发现业主或者物业使用人有违反前款规定的行为，应当予以劝阻、制止；劝阻、制止无效的，应当即时报告业主委员会和有关部门、单位。
分项禁止 · 「物业管理区域内不得从事下列行为：」
-/
def check_5bcb7bb5ae93_34 := review .prohibition 10
theorem rule_5bcb7bb5ae93_34 (xs : List Item) :
    check_5bcb7bb5ae93_34 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_5bcb7bb5ae93_34 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_5bcb7bb5ae93_34 (List.replicate 10 .no) = .clear := by decide
example : check_5bcb7bb5ae93_34 (List.replicate 10 .unknown) = .pending := by decide
example : check_5bcb7bb5ae93_34 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第三十九条　住房和城乡建设主管部门应当履行下列职责：
（一）实施和宣传物业管理相关法律、法规，制定物业管理有关政策、措施；
（二）制定临时管理规约、管理规约、业主大会议事规则、前期物业服务合同、物业服务合同等示范文本以及物业服务规范；
（三）物业服务人服务质量、物业服务招标投标、物业服务合同签订的监督管理；
（四）对业主大会、业主委员会、物业管理委员会的业务指导；
（五）房屋建筑工程质量验收，监督建设单位履行保修义务，对住宅专项维修资金的交存和使用的监督管理；
（六）指导行业协会制定和实施自律性规范；
（七）及时处理有关物业管理方面的投诉、举报，调处重大物业管理矛盾纠纷；
（八）依职责查处项目建设、室内装饰装修和物业管理活动中的相关违法行为。
分项义务 · 「住房和城乡建设主管部门应当履行下列职责：」
-/
def check_5bcb7bb5ae93_39 := review .obligation 8
theorem rule_5bcb7bb5ae93_39 (xs : List Item) :
    check_5bcb7bb5ae93_39 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5bcb7bb5ae93_39 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5bcb7bb5ae93_39 (List.replicate 8 .yes) = .clear := by decide
example : check_5bcb7bb5ae93_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_5bcb7bb5ae93_39 (List.replicate 7 .no) = .wrongCount := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第四十条　物业管理相关行政管理部门履行下列职责：
（一）公安机关负责监控安防、生活噪声、租赁房屋的治安管理、公共安全、公共秩序、养犬等监督管理；
（二）自然资源主管部门负责建设项目的规划审批和规划实施的监督管理，以及违法建设的认定；
（三）生态环境主管部门负责物业管理区域及其周边污染源的统一监督管理；
（四）城市管理部门负责违法搭建建筑物、构筑物，占道经营、乱设摊点，乱设乱贴广告、任意弃置垃圾、倾倒污水等行为的监督管理；
（五）消防救援机构负责对影响消防设施、消防车通道安全行为以及物业服务人履行消防安全职责的监督管理；
（六）人民防空主管部门负责物业管理区域内人民防空工程维护与使用的监督管理；
（七）发展改革主管部门负责保障性住房物业服务收费标准的制定；
（八）市场监督管理部门负责物业服务违法收费、无照经营行为和电梯等特种设备、计量器具运行的监督管理；
（九）卫生健康主管部门负责指导物业管理区域内的公共卫生工作。
分项义务 · 「物业管理相关行政管理部门履行下列职责：」
-/
def check_5bcb7bb5ae93_40 := review .obligation 9
theorem rule_5bcb7bb5ae93_40 (xs : List Item) :
    check_5bcb7bb5ae93_40 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5bcb7bb5ae93_40 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5bcb7bb5ae93_40 (List.replicate 9 .yes) = .clear := by decide
example : check_5bcb7bb5ae93_40 (List.replicate 9 .unknown) = .pending := by decide
example : check_5bcb7bb5ae93_40 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
