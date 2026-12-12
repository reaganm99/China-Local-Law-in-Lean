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

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第二十六条　经营性停车场的经营者应当遵守下列规定：
（一）在显著位置公示停车场名称、营业执照、服务项目、收费标准、泊位数量和监督电话等信息；
（二）对进出车辆进行登记，保持停车场内通道畅通，维护停车秩序，妥善保管车辆出入等监控记录；
（三）在按照标准设置的泊位数量范围内接受车辆停放，无正当理由不得拒绝提供车辆停放服务；
（四）不得擅自改变停车设施用途；
（五）法律、法规作出的其他相关规定。
分项义务 · 「经营性停车场的经营者应当遵守下列规定：」
-/
def check_e7e4a3396f0b_26 := review .obligation 5
theorem rule_e7e4a3396f0b_26 (xs : List Item) :
    check_e7e4a3396f0b_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e7e4a3396f0b_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e7e4a3396f0b_26 (List.replicate 5 .yes) = .clear := by decide
example : check_e7e4a3396f0b_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_e7e4a3396f0b_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文
第二十九条　任何单位和个人都应当遵守下列规定：
（一）不得违规占用人行道、消防通道、无障碍设施通道等停车；
（二）不得擅自在道路临时停车泊位和其他公共区域内设置地桩、地锁等障碍物阻碍机动车停放和通行；
（三）不得擅自占用、设置、撤除道路临时停车泊位；
（四）不得擅自挪移、破坏或者拆除道路停车管理的设备设施；
（五）法律、法规作出的其他相关规定。
分项义务 · 「任何单位和个人都应当遵守下列规定：」
-/
def check_e7e4a3396f0b_29 := review .obligation 5
theorem rule_e7e4a3396f0b_29 (xs : List Item) :
    check_e7e4a3396f0b_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e7e4a3396f0b_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e7e4a3396f0b_29 (List.replicate 5 .yes) = .clear := by decide
example : check_e7e4a3396f0b_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_e7e4a3396f0b_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第十九条　养犬人饲养犬只，应当遵守下列规定：
（一）尊重社会公德、遵守文明行为规范、自律公约和公共秩序，不得干扰他人正常工作和生活，不得破坏环境卫生和公共设施；
（二）不得驱使、放任犬只恐吓、伤害他人；
（三）为犬只提供必要的饮食、活动空间和生活环境，不得遗弃、虐待犬只；
（四）犬只死亡的，应当按照动物防疫相关规定处理，不得随意弃置；
（五）法律、法规的其他规定。
分项义务 · 「养犬人饲养犬只，应当遵守下列规定：」
-/
def check_7050ce6b1e91_19 := review .obligation 5
theorem rule_7050ce6b1e91_19 (xs : List Item) :
    check_7050ce6b1e91_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7050ce6b1e91_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7050ce6b1e91_19 (List.replicate 5 .yes) = .clear := by decide
example : check_7050ce6b1e91_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_7050ce6b1e91_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文
第二十条　重点管理区内，养犬人除遵守本条例第十九条规定外，还应当遵守下列规定：
（一）个人养犬，应当在住所内饲养，不得在小区楼道、楼顶、绿化带、地下停车场等共有区域饲养犬只；
（二）犬吠影响他人时，应当采取有效措施予以制止；
（三）携犬只外出，为犬只佩戴犬只识别牌、束长度不超过1.5米的犬链（绳），由完全民事行为能力人牵引，主动避让他人，特别是避让老年人、残疾人、孕妇和儿童；
（四）携犬只进入公用电梯等密闭空间或者人员密集场所的，应当为犬只戴嘴套或者将犬只装入犬袋（笼）；
（五）不得携犬只进入党政机关办公场所、政务服务便民场所、医疗机构诊疗场所、教育机构教学场所、文化体育场所、餐饮场所和商场、超市、宾馆等公共场所，但为犬只开设的专门服务场所和区域除外；
（六）不得携犬只乘坐公共交通工具，携犬只乘坐出租车（网约车）时，应当征得驾驶员、同乘人员同意；
（七）即时清除犬只粪便；
（八）法律、法规的其他规定。
本条第一款第五项规定以外的其他场所的经营者、管理者可以自主决定其经营管理场所是否禁止或者附条件允许携带犬只进入。对携犬只进入作出限制的，应当在出入口设置明显标识。
城市管理执法部门根据实际情况，可以划定城市公园、广场、绿地遛犬区域，并设置明显标识。
重点管理区内单位饲养犬只的，应当实行圈养，不得携犬只外出。犬只因登记、免疫、诊疗等原因需要离开饲养场所的，应当将其装入犬袋（笼）。
分项义务 · 「重点管理区内，养犬人除遵守本条例第十九条规定外，还应当遵守下列规定：」
-/
def check_7050ce6b1e91_20 := review .obligation 8
theorem rule_7050ce6b1e91_20 (xs : List Item) :
    check_7050ce6b1e91_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7050ce6b1e91_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7050ce6b1e91_20 (List.replicate 8 .yes) = .clear := by decide
example : check_7050ce6b1e91_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_7050ce6b1e91_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_7c25b2964ba1_2 : Domain := ⟨"湖北省", "荆州市", "扬尘污染防治及其监督管理活动", false⟩
def check_7c25b2964ba1_2 := route domain_7c25b2964ba1_2
theorem rule_7c25b2964ba1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c25b2964ba1_2 p c fact other = .included ↔ territory domain_7c25b2964ba1_2 p c ∧
    fact domain_7c25b2964ba1_2.subject = .yes ∧ (domain_7c25b2964ba1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c25b2964ba1_2 p c fact other
example : check_7c25b2964ba1_2 "湖北省" "荆州市" (fun _ => .yes) .no = .included := by decide
example : check_7c25b2964ba1_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c25b2964ba1_2 "湖北省" "荆州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文
第五条　市、县级人民政府负责本辖区的扬尘污染防治工作，履行下列职责：
（一）制定扬尘污染防治行动计划和年度工作方案；
（二）建立扬尘污染防治统筹协调、长效管理和资金投入保障机制；
（三）建立公共监测和预警机制，组织制定应急预案；
（四）建立健全扬尘污染防治的监督检查、考核评价和责任追究等制度；
（五）法律法规规定的其他职责。
荆州经济技术开发区管理委员会、荆州纪南生态文化旅游区管理委员会、荆州高新技术产业开发区管理委员会按照职责权限负责本区域内扬尘污染防治工作。
乡镇人民政府、街道办事处根据法律法规规定和上级人民政府的要求，负责本辖区内扬尘污染防治工作。
村（居）民委员会协助开展扬尘污染防治工作。
分项义务 · 「市、县级人民政府负责本辖区的扬尘污染防治工作，履行下列职责：」
-/
def check_7c25b2964ba1_5 := review .obligation 5
theorem rule_7c25b2964ba1_5 (xs : List Item) :
    check_7c25b2964ba1_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7c25b2964ba1_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7c25b2964ba1_5 (List.replicate 5 .yes) = .clear := by decide
example : check_7c25b2964ba1_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_7c25b2964ba1_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_de46115e1705_2 : Domain := ⟨"湖北省", "荆州市", "的文明行为促进工作", false⟩
def check_de46115e1705_2 := route domain_de46115e1705_2
theorem rule_de46115e1705_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de46115e1705_2 p c fact other = .included ↔ territory domain_de46115e1705_2 p c ∧
    fact domain_de46115e1705_2.subject = .yes ∧ (domain_de46115e1705_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de46115e1705_2 p c fact other
example : check_de46115e1705_2 "湖北省" "荆州市" (fun _ => .yes) .no = .included := by decide
example : check_de46115e1705_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de46115e1705_2 "湖北省" "荆州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文
第三条　市、县级精神文明建设委员会统一领导本辖区的文明行为促进工作。
市、县级精神文明建设工作机构负责组织、协调文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作规划；
（二）宣传、表彰、推广先进典型，组织志愿服务和文明行为劝导等系列活动；
（三）指导、协调、督促、考评文明行为促进工作；
（四）开展其他文明行为促进工作。
本市各级人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，制定相关政策措施，将文明行为促进工作经费纳入财政预算。
政府有关部门应当明确任务，互相配合，在各自职责范围内做好文明行为促进工作。
分项义务 · 「市、县级精神文明建设工作机构负责组织、协调文明行为促进工作，履行下列职责：」
-/
def check_de46115e1705_3 := review .obligation 4
theorem rule_de46115e1705_3 (xs : List Item) :
    check_de46115e1705_3 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_de46115e1705_3 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_de46115e1705_3 (List.replicate 4 .yes) = .clear := by decide
example : check_de46115e1705_3 (List.replicate 4 .unknown) = .pending := by decide
example : check_de46115e1705_3 (List.replicate 3 .no) = .wrongCount := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文
第二十一条　革命遗存保护管理责任人应当履行下列责任：
（一）开展日常巡查，检查革命遗存的安全状况，落实防火、防盗、防自然损害等安全措施，发现危害安全险情时，立即采取抢救措施并向县级文化和旅游部门报告；
（二）对革命遗存进行日常保养、维护，保持革命遗存原状；
（三）配合开展革命遗存的宣传教育和保护利用；
（四）法律、法规规定的其他保护管理责任。
分项义务 · 「革命遗存保护管理责任人应当履行下列责任：」
-/
def check_cf7f1cc76ff7_21 := review .obligation 4
theorem rule_cf7f1cc76ff7_21 (xs : List Item) :
    check_cf7f1cc76ff7_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cf7f1cc76ff7_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cf7f1cc76ff7_21 (List.replicate 4 .yes) = .clear := by decide
example : check_cf7f1cc76ff7_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_cf7f1cc76ff7_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文
第二条　本条例适用于本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动。」
-/
def domain_158a42322335_2 : Domain := ⟨"湖北省", "荆州市", "电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动", false⟩
def check_158a42322335_2 := route domain_158a42322335_2
theorem rule_158a42322335_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_158a42322335_2 p c fact other = .included ↔ territory domain_158a42322335_2 p c ∧
    fact domain_158a42322335_2.subject = .yes ∧ (domain_158a42322335_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_158a42322335_2 p c fact other
example : check_158a42322335_2 "湖北省" "荆州市" (fun _ => .yes) .no = .included := by decide
example : check_158a42322335_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_158a42322335_2 "湖北省" "荆州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文
第十二条　任何单位和个人不得实施下列行为：
（一）拼装电动自行车；
（二）改动或者拆除限速装置，使其最高时速超过原车出厂设置的限速值；
（三）改装或者改动电动机，使其超过原车出厂设置的额定功率；
（四）改动蓄电池容量或者电压、外接蓄电池、更换不符合原车出厂设置额定电压的蓄电池；
（五）加装车篷、遮阳伞等妨碍通行安全的装置；
（六）其他改变车辆结构、尺寸和主要技术参数等妨碍交通安全的行为。
禁止驾驶具有前款所列情形的电动自行车上道路行驶。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_158a42322335_12 := review .prohibition 6
theorem rule_158a42322335_12 (xs : List Item) :
    check_158a42322335_12 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_158a42322335_12 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_158a42322335_12 (List.replicate 6 .no) = .clear := by decide
example : check_158a42322335_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_158a42322335_12 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文
第五条　市长湖生态管理机构应当在长湖保护范围内，对长湖实行统一管理和保护，依法履行下列职责：
（一）宣传、执行有关法律法规，编制并组织实施长湖保护专项规划；
（二）组织协调长湖纪南生态文化旅游区管辖范围的防汛抗旱工作；
（三）组织开展长湖的水资源保护、水环境整治、水生态修复和水污染治理；
（四）履行湖泊、湿地、水产种质资源、野生动植物保护职责和水利、港航、渔业渔政、旅游市场等监管执法职责；
（五）市人民政府赋予的其他职责。
市人民政府应当按照前款规定，制定市长湖生态管理机构和市人民政府相关主管部门关于长湖保护工作的具体职责分工办法。
分项义务 · 「市长湖生态管理机构应当在长湖保护范围内，对长湖实行统一管理和保护，依法履行下列职责：」
-/
def check_da85bf6c716e_5 := review .obligation 5
theorem rule_da85bf6c716e_5 (xs : List Item) :
    check_da85bf6c716e_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_da85bf6c716e_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_da85bf6c716e_5 (List.replicate 5 .yes) = .clear := by decide
example : check_da85bf6c716e_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_da85bf6c716e_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文
第二条　本条例适用于本市行政区域内餐饮服务业油烟污染防治及其监督管理。
本条例所称餐饮服务业，是指通过即时制作加工、商业销售和服务性劳动等，向消费者提供食品和消费场所及设施的服务行业。
地域和事项 · 「本条例适用于本市行政区域内餐饮服务业油烟污染防治及其监督管理。」
-/
def domain_de020c3de45f_2 : Domain := ⟨"湖北省", "荆州市", "餐饮服务业油烟污染防治及其监督管理", false⟩
def check_de020c3de45f_2 := route domain_de020c3de45f_2
theorem rule_de020c3de45f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de020c3de45f_2 p c fact other = .included ↔ territory domain_de020c3de45f_2 p c ∧
    fact domain_de020c3de45f_2.subject = .yes ∧ (domain_de020c3de45f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de020c3de45f_2 p c fact other
example : check_de020c3de45f_2 "湖北省" "荆州市" (fun _ => .yes) .no = .included := by decide
example : check_de020c3de45f_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de020c3de45f_2 "湖北省" "荆州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
