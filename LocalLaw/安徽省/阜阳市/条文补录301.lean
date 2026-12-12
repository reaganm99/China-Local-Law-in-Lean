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

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文
第二条　本条例适用于本市行政区域内的优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内的优化营商环境工作。」
-/
def domain_3c6a2eefc720_2 : Domain := ⟨"安徽省", "阜阳市", "的优化营商环境工作", false⟩
def check_3c6a2eefc720_2 := route domain_3c6a2eefc720_2
theorem rule_3c6a2eefc720_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c6a2eefc720_2 p c fact other = .included ↔ territory domain_3c6a2eefc720_2 p c ∧
    fact domain_3c6a2eefc720_2.subject = .yes ∧ (domain_3c6a2eefc720_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c6a2eefc720_2 p c fact other
example : check_3c6a2eefc720_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_3c6a2eefc720_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c6a2eefc720_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。」
-/
def domain_abd2098a1b60_2 : Domain := ⟨"安徽省", "阜阳市", "住宅小区物业管理活动及其监督管理", false⟩
def check_abd2098a1b60_2 := route domain_abd2098a1b60_2
theorem rule_abd2098a1b60_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_abd2098a1b60_2 p c fact other = .included ↔ territory domain_abd2098a1b60_2 p c ∧
    fact domain_abd2098a1b60_2.subject = .yes ∧ (domain_abd2098a1b60_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_abd2098a1b60_2 p c fact other
example : check_abd2098a1b60_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_abd2098a1b60_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_abd2098a1b60_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第五条　市、县（市、区）人民政府物业管理主管部门负责本行政区域内住宅小区物业管理活动的监督管理，履行下列职责：
（一）拟定、制定和宣传物业管理相关政策措施；
（二）依照职权制定物业服务质量标准和技术规范；
（三）指导街道办事处、乡镇人民政府开展物业管理相关工作；
（四）指导、监督和管理物业管理招投标活动；
（五）监督、管理建筑物及其附属设施的维修资金（以下简称专项维修资金）；
（六）指导、监督物业行业协会开展行业自律和服务工作；
（七）建立物业管理诚信档案制度；
（八）法律、法规规定的其他职责。
市人民政府物业管理主管部门除履行前款规定的职责外，还负责建立全市统一的物业管理服务信息系统。
县（市、区）人民政府物业管理主管部门除履行第一款规定的职责外，还负责临时管理规约、物业承接查验材料、前期物业服务合同、业主大会会议的决定等材料备案；对物业服务企业进行考核；采集、记录物业服务企业信用信息；组织业主委员会委员、村（居）民委员会相关人员等开展培训。
分项义务 · 「市、县（市、区）人民政府物业管理主管部门负责本行政区域内住宅小区物业管理活动的监督管理，履行下列职责：」
-/
def check_abd2098a1b60_5 := review .obligation 8
theorem rule_abd2098a1b60_5 (xs : List Item) :
    check_abd2098a1b60_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_abd2098a1b60_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_abd2098a1b60_5 (List.replicate 8 .yes) = .clear := by decide
example : check_abd2098a1b60_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_abd2098a1b60_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第七条　街道办事处、乡镇人民政府应当履行下列职责：
（一）指导和协助业主大会的成立、业主委员会的选举和换届；
（二）指导和监督业主大会、业主委员会开展工作；
（三）协调物业管理与社区管理、社区服务之间关系，调处物业管理活动中的纠纷；
（四）协调和监督物业服务企业的交接；
（五）协调和监督老旧住宅小区物业管理；
（六）召集物业管理联席会议；
（七）法律、法规规定的其他职责。
村（居）民委员会应当协助和配合街道办事处、乡镇人民政府以及有关部门做好物业管理相关工作。
分项义务 · 「街道办事处、乡镇人民政府应当履行下列职责：」
-/
def check_abd2098a1b60_7 := review .obligation 7
theorem rule_abd2098a1b60_7 (xs : List Item) :
    check_abd2098a1b60_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_abd2098a1b60_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_abd2098a1b60_7 (List.replicate 7 .yes) = .clear := by decide
example : check_abd2098a1b60_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_abd2098a1b60_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第十七条　业主委员会委员不得实施下列行为：
（一）阻挠业主大会行使职权，拒绝执行业主大会决定；
（二）未经业主大会决定，擅自与物业服务企业签订、修改或者解除物业服务合同；
（三）擅自使用业主大会或者业主委员会印章；
（四）以个人或者其他组织名义开设业主委员会账户；
（五）明示、暗示物业服务企业减免本人物业费、停车费等费用，要求物业服务企业购买由其推荐或者提供的商品、服务；
（六）伪造、变造、篡改、隐匿、销毁或者拒绝、拖延提供物业管理相关文件、资料；
（七）骗取、挪用、侵占专项维修资金、公共收益；
（八）索取、收受建设单位、物业服务企业、维修保养等单位或者个人提供的财物、其他利益；
（九）泄露业主信息；
（十）侵害业主合法权益的其他行为。
分项禁止 · 「业主委员会委员不得实施下列行为：」
-/
def check_abd2098a1b60_17 := review .prohibition 10
theorem rule_abd2098a1b60_17 (xs : List Item) :
    check_abd2098a1b60_17 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_abd2098a1b60_17 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_abd2098a1b60_17 (List.replicate 10 .no) = .clear := by decide
example : check_abd2098a1b60_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_abd2098a1b60_17 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第二十五条　物业服务企业提供物业服务应当遵守下列规定：
（一）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（二）接受业主和业主委员会的监督，定期听取业主的意见和建议，改进和完善服务；
（三）协助有关部门提供社区服务，开展社区文化活动；
（四）对业主违反临时管理规约、管理规约的行为进行劝阻和制止，并及时报告业主委员会；
（五）对物业服务区域内违反有关治安、环保、消防等法律法规的行为，应当及时采取合理措施制止、向有关行政主管部门报告并协助处理；
（六）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
（七）配合街道办事处、乡镇人民政府、有关部门和村（居）民委员会做好物业管理相关工作；
（八）法律、法规规定或者物业服务合同约定的其他义务。
分项义务 · 「物业服务企业提供物业服务应当遵守下列规定：」
-/
def check_abd2098a1b60_25 := review .obligation 8
theorem rule_abd2098a1b60_25 (xs : List Item) :
    check_abd2098a1b60_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_abd2098a1b60_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_abd2098a1b60_25 (List.replicate 8 .yes) = .clear := by decide
example : check_abd2098a1b60_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_abd2098a1b60_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文
第三十二条　物业管理区域内禁止下列行为：
（一）装修过程中擅自变动房屋建筑主体、承重结构，挖掘房屋地下空间；
（二）侵占、损坏物业共用部位、共用设施设备；
（三）违反法律、法规和临时管理规约、管理规约，以及未经有利害关系的业主同意，改变建筑物及其附属设施的用途；
（四）违法搭建建筑物、构筑物；
（五）擅自改变房屋外观；
（六）在建筑物、构筑物上涂写、刻画或者违反规定悬挂、张贴宣传品；
（七）侵占、损毁公共绿化及其附属设施；
（八）违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（九）违反规定摆摊设点、占道经营；
（十）产生超过规定标准的噪声干扰他人正常生活；
（十一）从建筑物中抛掷物品；
（十二）埋压、圈占、遮挡消火栓，占用、堵塞、封闭疏散通道、安全出口、消防车通道和登高场地；
（十三）在建筑物内的疏散通道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电；
（十四）法律、法规禁止的其他行为。
有前款规定行为之一的，任何人均有权投诉；物业服务企业、业主委员会、物业管理委员会应当及时采取合理措施制止，制止无效的向有关主管部门和机构报告并协助处理。有关主管部门和机构应当及时制止、依法查处，并将查处情况向投诉人、报告人反馈。其中，第一项由城乡建设部门负责，第二项、第三项由物业管理主管部门负责，第四项至十项由城管执法部门负责，第十一项由公安机关负责，第十二项、第十三项由消防救援机构负责。
前款规定的部门和机构应当建立投诉和举报受理制度，并在物业管理区域内显著位置公布投诉电话。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_abd2098a1b60_32 := review .prohibition 14
theorem rule_abd2098a1b60_32 (xs : List Item) :
    check_abd2098a1b60_32 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_abd2098a1b60_32 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_abd2098a1b60_32 (List.replicate 14 .no) = .clear := by decide
example : check_abd2098a1b60_32 (List.replicate 14 .unknown) = .pending := by decide
example : check_abd2098a1b60_32 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第十八条　携带犬只外出，应当遵守下列规定：
（一）为犬只佩戴犬牌并系犬绳，犬绳长度不得超过一点五米；
（二）由完全民事行为能力人牵引；
（三）主动避让他人；
（四）在楼道、电梯及其他人员密集场所为犬只佩戴嘴套；
（五）即时清理犬只粪便；
（六）法律、法规的其他规定。
分项义务 · 「携带犬只外出，应当遵守下列规定：」
-/
def check_4f3fb5581378_18 := review .obligation 6
theorem rule_4f3fb5581378_18 (xs : List Item) :
    check_4f3fb5581378_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4f3fb5581378_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4f3fb5581378_18 (List.replicate 6 .yes) = .clear := by decide
example : check_4f3fb5581378_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_4f3fb5581378_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文
第二十六条　从事犬只销售、寄养、诊疗、美容等经营服务活动的，应当遵守下列规定：
（一）建立犬只品种、流向、诊疗记录等台账；
（二）按照规定对犬只定期免疫接种狂犬病疫苗；
（三）对死亡犬只，以及诊疗、美容产生的废弃物、病理组织按规定进行无害化处理，不得随意丢弃；
（四）采取有效措施防止犬只干扰他人正常生活、影响公共环境卫生；
（五）法律、法规的其他规定。
分项义务 · 「从事犬只销售、寄养、诊疗、美容等经营服务活动的，应当遵守下列规定：」
-/
def check_4f3fb5581378_26 := review .obligation 5
theorem rule_4f3fb5581378_26 (xs : List Item) :
    check_4f3fb5581378_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4f3fb5581378_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4f3fb5581378_26 (List.replicate 5 .yes) = .clear := by decide
example : check_4f3fb5581378_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_4f3fb5581378_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第十八条　燃气经营企业应当遵守下列规定：
（一）与燃气用户签订供用气合同，提供服务手册，向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气，并对燃气设施定期进行安全检查；
（二）公示业务流程、服务承诺、收费标准和服务热线等信息，并按照国家燃气服务标准提供服务；
（三）建立燃气质量检测制度，保证燃气质量和供气压力符合国家规定的标准；
（四）建立燃气用户档案，实行实名制管理，设置燃气用户联系、咨询和抢修抢险电话，并向社会公布，抢修抢险电话应当有专人二十四小时值班；
（五）法律、法规的其他规定。
分项义务 · 「燃气经营企业应当遵守下列规定：」
-/
def check_20b1da958355_18 := review .obligation 5
theorem rule_20b1da958355_18 (xs : List Item) :
    check_20b1da958355_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_20b1da958355_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_20b1da958355_18 (List.replicate 5 .yes) = .clear := by decide
example : check_20b1da958355_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_20b1da958355_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文
第二十九条　鼓励餐饮场所使用管道燃气。燃气用户使用燃气从事餐饮行业的，除应当遵守本条例第二十八条规定外，还应当遵守下列规定：
（一）不得在地下室或者半地下建筑物内、高层建筑内、人员密集的场所用餐区等不具备安全条件的场所使用瓶装燃气；
（二）不得使用气液两相瓶装燃气，不得违规使用瓶组供气；
（三）室内餐饮场所应当安装使用可燃气体报警装置，配备干粉灭火器等消防器材设施并保障其正常使用。
分项义务 · 「燃气用户使用燃气从事餐饮行业的，除应当遵守本条例第二十八条规定外，还应当遵守下列规定：」
-/
def check_20b1da958355_29 := review .obligation 3
theorem rule_20b1da958355_29 (xs : List Item) :
    check_20b1da958355_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_20b1da958355_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_20b1da958355_29 (List.replicate 3 .yes) = .clear := by decide
example : check_20b1da958355_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_20b1da958355_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_a05c95beddff_2 : Domain := ⟨"安徽省", "阜阳市", "的文明行为促进工作", false⟩
def check_a05c95beddff_2 := route domain_a05c95beddff_2
theorem rule_a05c95beddff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a05c95beddff_2 p c fact other = .included ↔ territory domain_a05c95beddff_2 p c ∧
    fact domain_a05c95beddff_2.subject = .yes ∧ (domain_a05c95beddff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a05c95beddff_2 p c fact other
example : check_a05c95beddff_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_a05c95beddff_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a05c95beddff_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文
第二条　本规定适用于本市行政区域内的消防安全管理工作。
地域和事项 · 「本规定适用于本市行政区域内的消防安全管理工作。」
-/
def domain_d5d737dec897_2 : Domain := ⟨"安徽省", "阜阳市", "的消防安全管理工作", false⟩
def check_d5d737dec897_2 := route domain_d5d737dec897_2
theorem rule_d5d737dec897_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5d737dec897_2 p c fact other = .included ↔ territory domain_d5d737dec897_2 p c ∧
    fact domain_d5d737dec897_2.subject = .yes ∧ (domain_d5d737dec897_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5d737dec897_2 p c fact other
example : check_d5d737dec897_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_d5d737dec897_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5d737dec897_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文
第二条　本条例适用于本市行政区域内烟花爆竹和大盘香燃放管理相关工作。
地域和事项 · 「本条例适用于本市行政区域内烟花爆竹和大盘香燃放管理相关工作。」
-/
def domain_deec2c884fd2_2 : Domain := ⟨"安徽省", "阜阳市", "烟花爆竹和大盘香燃放管理相关工作", false⟩
def check_deec2c884fd2_2 := route domain_deec2c884fd2_2
theorem rule_deec2c884fd2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_deec2c884fd2_2 p c fact other = .included ↔ territory domain_deec2c884fd2_2 p c ∧
    fact domain_deec2c884fd2_2.subject = .yes ∧ (domain_deec2c884fd2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_deec2c884fd2_2 p c fact other
example : check_deec2c884fd2_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_deec2c884fd2_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_deec2c884fd2_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文
第十一条　燃放烟花爆竹应当遵守下列规定：
（一）不得将点燃的烟花爆竹向人员、车辆、建筑物、构筑物、下水道、窨井投射、抛掷；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）不得采用其他危害公共安全和人身、财产安全的方式燃放。
分项义务 · 「燃放烟花爆竹应当遵守下列规定：」
-/
def check_deec2c884fd2_11 := review .obligation 3
theorem rule_deec2c884fd2_11 (xs : List Item) :
    check_deec2c884fd2_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_deec2c884fd2_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_deec2c884fd2_11 (List.replicate 3 .yes) = .clear := by decide
example : check_deec2c884fd2_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_deec2c884fd2_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第二条　本条例适用于本市行政区域内生活垃圾的清扫、分类、收集、运输、处置以及相关管理活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、法规规定视为生活垃圾的固体废物。
法律、法规和规章对工业固体废物、危险废物、医疗废物、废旧电器电子产品、建筑垃圾等固体废物的管理已有规定的，从其规定。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾的清扫、分类、收集、运输、处置以及相关管理活动。」
-/
def domain_3e9bab3be2d2_2 : Domain := ⟨"安徽省", "阜阳市", "生活垃圾的清扫、分类、收集、运输、处置以及相关管理活动", false⟩
def check_3e9bab3be2d2_2 := route domain_3e9bab3be2d2_2
theorem rule_3e9bab3be2d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e9bab3be2d2_2 p c fact other = .included ↔ territory domain_3e9bab3be2d2_2 p c ∧
    fact domain_3e9bab3be2d2_2.subject = .yes ∧ (domain_3e9bab3be2d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e9bab3be2d2_2 p c fact other
example : check_3e9bab3be2d2_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_3e9bab3be2d2_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e9bab3be2d2_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第二十二条　生活垃圾分类管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放管理台账，记录责任区内产生的生活垃圾类别、数量、运输者、去向等情况；
（二）按要求设置、清洁维护生活垃圾收集容器；
（三）监督生活垃圾分类投放，对不符合分类投放要求的行为进行指导、劝告；拒不改正的，报告属地城管执法部门处理；
（四）将生活垃圾交由具备相应条件的单位收集、运输；
（五）法律、法规规定的其他职责。
分项义务 · 「生活垃圾分类管理责任人应当履行下列职责：」
-/
def check_3e9bab3be2d2_22 := review .obligation 5
theorem rule_3e9bab3be2d2_22 (xs : List Item) :
    check_3e9bab3be2d2_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3e9bab3be2d2_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3e9bab3be2d2_22 (List.replicate 5 .yes) = .clear := by decide
example : check_3e9bab3be2d2_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_3e9bab3be2d2_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第二十三条　单位和个人在投放生活垃圾时应当遵守下列规定：
（一）按照生活垃圾分类管理责任人公示的时间、地点分类投放生活垃圾，不得随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾；
（二）可回收垃圾、有害垃圾、餐厨垃圾、其他垃圾分别投入标有相应标识的收集容器；
（三）体积较大的废旧家具、废旧家用电器等废弃物品，单独堆放在指定的地点，另行处理。
居民在装饰装修过程中产生的建筑垃圾，按照管理责任人规定的地点和要求单独堆放，不得混入生活垃圾，并按照规定承担处理费用。
分项义务 · 「单位和个人在投放生活垃圾时应当遵守下列规定：」
-/
def check_3e9bab3be2d2_23 := review .obligation 3
theorem rule_3e9bab3be2d2_23 (xs : List Item) :
    check_3e9bab3be2d2_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3e9bab3be2d2_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3e9bab3be2d2_23 (List.replicate 3 .yes) = .clear := by decide
example : check_3e9bab3be2d2_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_3e9bab3be2d2_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第二十八条　收集、运输生活垃圾的单位应当遵守下列规定：
（一）按时收集、运输不同种类的生活垃圾，根据生活垃圾收集量、分类方法、作业时间等因素，配备符合标准的收集工具、运输车辆以及符合要求的人员；
（二）将生活垃圾分类运输至集中收集设施或者符合规定的转运、处置设施，不得混装混运；
（三）建立生活垃圾管理台帐，记录生活垃圾来源、种类、数量、去向等情况，并向属地城管执法部门报告。
分项义务 · 「收集、运输生活垃圾的单位应当遵守下列规定：」
-/
def check_3e9bab3be2d2_28 := review .obligation 3
theorem rule_3e9bab3be2d2_28 (xs : List Item) :
    check_3e9bab3be2d2_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3e9bab3be2d2_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3e9bab3be2d2_28 (List.replicate 3 .yes) = .clear := by decide
example : check_3e9bab3be2d2_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_3e9bab3be2d2_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文
第二十九条　生活垃圾处置单位应当遵守下列规定：
（一）按照有关规定接收生活垃圾；
（二）按照有关规定和技术标准分类处置生活垃圾；
（三）按照要求配备城市生活垃圾处置设备、设施，保证设施、设备运行良好；
（四）保证生活垃圾处置站、场（厂）环境整洁；
（五）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（六）建立管理台账，计量每日收运、进出场站和处置的生活垃圾，并将相关统计数据和报表报送城管执法部门；
（七）法律、法规的其他规定。
分项义务 · 「生活垃圾处置单位应当遵守下列规定：」
-/
def check_3e9bab3be2d2_29 := review .obligation 7
theorem rule_3e9bab3be2d2_29 (xs : List Item) :
    check_3e9bab3be2d2_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3e9bab3be2d2_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3e9bab3be2d2_29 (List.replicate 7 .yes) = .clear := by decide
example : check_3e9bab3be2d2_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_3e9bab3be2d2_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文
第十五条　乘用人应当遵守电梯乘用规范，不得实施下列行为：
（一）乘用明示处于禁止使用状态的电梯；
（二）乘用超过额定载荷的电梯；
（三）将电动自行车或者其蓄电池、易燃易爆物品、危险物质或者其他可能影响电梯安全的物品带入载人电梯；
（四）强行开启电梯门或者阻挡电梯门关闭；
（五）在电梯轿厢内打闹、倚靠电梯门；
（六）在自动扶梯和自动人行道上逆行、攀爬、出入口处滞留或者倚靠扶手带；
（七）破坏电梯安全警示标志、紧急报警装置或者电梯零部件及其附属设施；
（八）在电梯轿厢内吸烟、遗撒垃圾、便溺、焚烧物品；
（九）运送装修材料、家具、电器未采取安全防护、防洒漏措施；
（十）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全、文明乘用电梯的监护责任。
乘用人违规乘用电梯，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；造成他人人身或者财产损害的，依法承担赔偿责任。
分项禁止 · 「乘用人应当遵守电梯乘用规范，不得实施下列行为：」
-/
def check_c3bd49e4f748_15 := review .prohibition 10
theorem rule_c3bd49e4f748_15 (xs : List Item) :
    check_c3bd49e4f748_15 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_c3bd49e4f748_15 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_c3bd49e4f748_15 (List.replicate 10 .no) = .clear := by decide
example : check_c3bd49e4f748_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_c3bd49e4f748_15 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文
第二条　本条例适用于本市行政区域内非物质文化遗产的保护以及相关管理工作。
地域和事项 · 「本条例适用于本市行政区域内非物质文化遗产的保护以及相关管理工作。」
-/
def domain_32ac79206290_2 : Domain := ⟨"安徽省", "阜阳市", "非物质文化遗产的保护以及相关管理工作", false⟩
def check_32ac79206290_2 := route domain_32ac79206290_2
theorem rule_32ac79206290_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32ac79206290_2 p c fact other = .included ↔ territory domain_32ac79206290_2 p c ∧
    fact domain_32ac79206290_2.subject = .yes ∧ (domain_32ac79206290_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32ac79206290_2 p c fact other
example : check_32ac79206290_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_32ac79206290_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32ac79206290_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe
原文
第二条　本规定适用于本市行政区域内的餐饮服务从业人员佩戴口罩及其监督管理活动。
地域和事项 · 「本规定适用于本市行政区域内的餐饮服务从业人员佩戴口罩及其监督管理活动。」
-/
def domain_b8af5bcee49b_2 : Domain := ⟨"安徽省", "阜阳市", "的餐饮服务从业人员佩戴口罩及其监督管理活动", false⟩
def check_b8af5bcee49b_2 := route domain_b8af5bcee49b_2
theorem rule_b8af5bcee49b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8af5bcee49b_2 p c fact other = .included ↔ territory domain_b8af5bcee49b_2 p c ∧
    fact domain_b8af5bcee49b_2.subject = .yes ∧ (domain_b8af5bcee49b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8af5bcee49b_2 p c fact other
example : check_b8af5bcee49b_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_b8af5bcee49b_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8af5bcee49b_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护和监督管理活动。
本条例所称饮用水水源，是指用于供水的河流、湖泊、水井等地表水水源和地下水水源，包括集中式饮用水水源和分散式饮用水水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护和监督管理活动。」
-/
def domain_52420e97313a_2 : Domain := ⟨"安徽省", "阜阳市", "饮用水水源的保护和监督管理活动", false⟩
def check_52420e97313a_2 := route domain_52420e97313a_2
theorem rule_52420e97313a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52420e97313a_2 p c fact other = .included ↔ territory domain_52420e97313a_2 p c ∧
    fact domain_52420e97313a_2.subject = .yes ∧ (domain_52420e97313a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52420e97313a_2 p c fact other
example : check_52420e97313a_2 "安徽省" "阜阳市" (fun _ => .yes) .no = .included := by decide
example : check_52420e97313a_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52420e97313a_2 "安徽省" "阜阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第十六条　在饮用水水源准保护区内禁止下列行为：
（一）新建、扩建制药、化工、造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼油、电镀、农药等对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）设置易溶性、有毒有害废弃物暂存和转运站；
（四）毁林开荒，破坏水源涵养林、水土保持林以及与水源保护相关的植被；
（五）施用高毒、高残留农药；
（六）法律、法规禁止的其他行为。
对准保护区内前款第一项规定的已建项目，市、县（市、区）人民政府应当制定方案，采取措施，逐步将其搬出。
分项禁止 · 「在饮用水水源准保护区内禁止下列行为：」
-/
def check_52420e97313a_16 := review .prohibition 6
theorem rule_52420e97313a_16 (xs : List Item) :
    check_52420e97313a_16 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_52420e97313a_16 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_52420e97313a_16 (List.replicate 6 .no) = .clear := by decide
example : check_52420e97313a_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_52420e97313a_16 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第十七条　在饮用水水源二级保护区内，除遵守本条例第十六条的规定外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）堆放化工原料、危险化学品、矿物油类以及有毒有害矿产品；
（四）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（五）建设畜禽养殖场、养殖小区；
（六）从事经营性取土或者采砂等活动；
（七）燃放烟花爆竹、燃烧大盘香。
已建成的排放污染物的建设项目和排污口，由市、县（市、区）人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除遵守本条例第十六条的规定外，还禁止下列行为：」
-/
def check_52420e97313a_17 := review .prohibition 7
theorem rule_52420e97313a_17 (xs : List Item) :
    check_52420e97313a_17 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_52420e97313a_17 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_52420e97313a_17 (List.replicate 7 .no) = .clear := by decide
example : check_52420e97313a_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_52420e97313a_17 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文
第十八条　在饮用水水源一级保护区内，除遵守本条例第十六条、第十七条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、畜禽养殖、施用化肥农药的种植以及旅游、游泳、垂钓、餐饮、水上训练、露营或者其他可能污染饮用水水体的活动；
（三）停靠与保护水源无关的机动船舶；
（四）堆放工业废渣、生活垃圾、农作物秸秆和其他废弃物。
已建成的与供水设施和保护水源无关的建设项目，由市、县（市、区）人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除遵守本条例第十六条、第十七条的规定外，还禁止下列行为：」
-/
def check_52420e97313a_18 := review .prohibition 4
theorem rule_52420e97313a_18 (xs : List Item) :
    check_52420e97313a_18 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_52420e97313a_18 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_52420e97313a_18 (List.replicate 4 .no) = .clear := by decide
example : check_52420e97313a_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_52420e97313a_18 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
