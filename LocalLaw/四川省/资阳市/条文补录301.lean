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

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第二十条　城市道路及公共设施的容貌应当符合下列要求：
（一）道路路面平坦、完好，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离设施、交通指示牌、防护墙、声屏障和照明、排水等设施整洁、完好、有效；
（三）道路及其他公共区域设置的检查井盖、沟盖板等齐全、完好、正位；
（四）岗亭、报刊亭、电话亭、候车亭、邮政信箱、配电箱、通信交换箱等公用设施完好、整洁。
城市道路以及公共设施污浊、腐蚀、破损、缺失、移位的，管理或者设置单位应当及时清洁、修复、拆除或者更换。
分项义务 · 「城市道路及公共设施的容貌应当符合下列要求：」
-/
def check_c5a06f06bd49_20 := review .obligation 4
theorem rule_c5a06f06bd49_20 (xs : List Item) :
    check_c5a06f06bd49_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c5a06f06bd49_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c5a06f06bd49_20 (List.replicate 4 .yes) = .clear := by decide
example : check_c5a06f06bd49_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_c5a06f06bd49_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第二十六条　水库、河流、湖泊、塘坝、水池等水域的容貌应当符合下列要求：
（一）水体保持清洁，水面无漂浮物；
（二）驳岸、护栏、涵闸、泵站等设施外观应当与周围环境相协调；
（三）重点地区临河驳岸的排水口应当设置在隐蔽处或者采取措施遮挡，保持驳岸立面整洁；
（四）停泊船只应当保持外观容貌整洁，船上物品堆放保持整齐有序。
不得在河道开垦、种植农作物。
分项义务 · 「水库、河流、湖泊、塘坝、水池等水域的容貌应当符合下列要求：」
-/
def check_c5a06f06bd49_26 := review .obligation 4
theorem rule_c5a06f06bd49_26 (xs : List Item) :
    check_c5a06f06bd49_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c5a06f06bd49_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c5a06f06bd49_26 (List.replicate 4 .yes) = .clear := by decide
example : check_c5a06f06bd49_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_c5a06f06bd49_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文
第十二条　商业银行等金融机构应当依法开展金融服务，规范收费行为，接受社会监督，不得实施下列行为：
（一）未按规定向社会公开开设企业账户的服务标准、资费标准和办理时限；
（二）向市场主体违规收取服务费用；
（三）在授信中对民营企业和中小微企业设置歧视性规定或者限制性条件；
（四）设置其他不合理的限制条件。
政府性融资担保机构的担保费率以及各类政府性投融资平台收取的费用应当符合国家、四川省、本市的有关规定。
分项禁止 · 「商业银行等金融机构应当依法开展金融服务，规范收费行为，接受社会监督，不得实施下列行为：」
-/
def check_e2b28ad575cd_12 := review .prohibition 4
theorem rule_e2b28ad575cd_12 (xs : List Item) :
    check_e2b28ad575cd_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_e2b28ad575cd_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_e2b28ad575cd_12 (List.replicate 4 .no) = .clear := by decide
example : check_e2b28ad575cd_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2b28ad575cd_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文
第二条　本市行政区域内农贸市场规划与建设、经营与管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农贸市场规划与建设、经营与管理等活动，适用本条例。」
-/
def domain_7783ed141a44_2 : Domain := ⟨"四川省", "资阳市", "农贸市场规划与建设、经营与管理等活动", false⟩
def check_7783ed141a44_2 := route domain_7783ed141a44_2
theorem rule_7783ed141a44_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7783ed141a44_2 p c fact other = .included ↔ territory domain_7783ed141a44_2 p c ∧
    fact domain_7783ed141a44_2.subject = .yes ∧ (domain_7783ed141a44_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7783ed141a44_2 p c fact other
example : check_7783ed141a44_2 "四川省" "资阳市" (fun _ => .yes) .no = .included := by decide
example : check_7783ed141a44_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7783ed141a44_2 "四川省" "资阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第十条　产生建筑垃圾的施工工地，应当遵守下列规定：
（一）出入口设置车辆冲洗设施并有效使用；
（二）对产生的垃圾进行分类，不得将生活垃圾和危险废物混入建筑垃圾；
（三）法律、法规规定的其他要求。
建设工程在竣工验收前，应当将工程所产生的建筑垃圾全部清运。
分项义务 · 「产生建筑垃圾的施工工地，应当遵守下列规定：」
-/
def check_5652cb56fbaf_10 := review .obligation 3
theorem rule_5652cb56fbaf_10 (xs : List Item) :
    check_5652cb56fbaf_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5652cb56fbaf_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5652cb56fbaf_10 (List.replicate 3 .yes) = .clear := by decide
example : check_5652cb56fbaf_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_5652cb56fbaf_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第十四条　建筑垃圾的运输，应当遵守下列规定：
（一）遵守道路交通安全法律、法规、规章，不得有超载、超速行驶、违反交通信号或者污损、遮挡号牌等交通违法行为；
（二）随车携带建筑垃圾处置核准证书；
（三）保持车辆整洁、不得带泥行驶；
（四）运输车辆安装行驶及装卸记录仪和相应的建筑垃圾分类运输设备；
（五）按照核准的时间和路线行驶；
（六）密闭运输、不得沿途泄漏、遗撒；
（七）将建筑垃圾运送至核定的消纳场所；
（八）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾的运输，应当遵守下列规定：」
-/
def check_5652cb56fbaf_14 := review .obligation 8
theorem rule_5652cb56fbaf_14 (xs : List Item) :
    check_5652cb56fbaf_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5652cb56fbaf_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5652cb56fbaf_14 (List.replicate 8 .yes) = .clear := by decide
example : check_5652cb56fbaf_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_5652cb56fbaf_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第十八条　建筑垃圾消纳场所管理应当遵守下列规定：
（一）配备相应的摊铺、碾压、降尘、照明等机械和设备；
（二）实施分区作业，并采取有效措施防治扬尘污染；
（三）不得收纳核准范围外的其他垃圾；
（四）加强对建筑垃圾消纳场所和相关设施、设备的管理和维护，确保其正常运行和使用；
（五）依法及时公开地理位置、处置规模、收费标准等相应信息；
（六）编制应急预案，建立健全安全管理等相关制度；
（七）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾消纳场所管理应当遵守下列规定：」
-/
def check_5652cb56fbaf_18 := review .obligation 7
theorem rule_5652cb56fbaf_18 (xs : List Item) :
    check_5652cb56fbaf_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5652cb56fbaf_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5652cb56fbaf_18 (List.replicate 7 .yes) = .clear := by decide
example : check_5652cb56fbaf_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_5652cb56fbaf_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文
第十七条　机动车停车设施经营者应当遵守下列规定：
（一）在机动车停车设施入口显著位置公示停车设施名称、收费标准、营业执照、车位数量和监督电话等信息；
（二）按照规定标准收费并出具合法票据；
（三）保持停车场所环境卫生整洁，采取有效措施控制扬尘、噪声污染；
（四）制定经营服务、车辆停放、安全保卫、消防、防汛、安全技术防范等管理制度和突发事件应急预案；
（五）管理人员应当佩戴统一的管理标志，指挥车辆有序停放，维护停车秩序；
（六）法律法规规定的其他事项。
分项义务 · 「机动车停车设施经营者应当遵守下列规定：」
-/
def check_be2d2b58c510_17 := review .obligation 6
theorem rule_be2d2b58c510_17 (xs : List Item) :
    check_be2d2b58c510_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_be2d2b58c510_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_be2d2b58c510_17 (List.replicate 6 .yes) = .clear := by decide
example : check_be2d2b58c510_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_be2d2b58c510_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文
第二十二条　停车应当遵守下列规定：
（一）遵守停车管理制度，服从管理人员的指挥，有序停车；
（二）在划定的车位内按照标识停车，不得在消防通道、人行通道、停车场出入口停车；
（三）按规定支付停车费；
（四）法律法规的其他规定。
分项义务 · 「停车应当遵守下列规定：」
-/
def check_be2d2b58c510_22 := review .obligation 4
theorem rule_be2d2b58c510_22 (xs : List Item) :
    check_be2d2b58c510_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_be2d2b58c510_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_be2d2b58c510_22 (List.replicate 4 .yes) = .clear := by decide
example : check_be2d2b58c510_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_be2d2b58c510_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文
第二十四条　机动车在道路临时停车泊位停车应当遵守下列规定：
（一）在允许时段停车；
（二）在停车位标线内按标识指示的方向停车，没有标识的，按顺行方向停车；
（三）按照允许的车辆类型停车；
（四）按照规定使用道路临时停车泊位设施设备；
（五）因交通管制、突发事件处置、应急抢险等需要立即驶离的，应当立即驶离；
（六）法律法规的其他规定。
分项义务 · 「机动车在道路临时停车泊位停车应当遵守下列规定：」
-/
def check_be2d2b58c510_24 := review .obligation 6
theorem rule_be2d2b58c510_24 (xs : List Item) :
    check_be2d2b58c510_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_be2d2b58c510_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_be2d2b58c510_24 (List.replicate 6 .yes) = .clear := by decide
example : check_be2d2b58c510_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_be2d2b58c510_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_8467c397cbfe_2 : Domain := ⟨"四川省", "资阳市", "的文明行为促进工作", false⟩
def check_8467c397cbfe_2 := route domain_8467c397cbfe_2
theorem rule_8467c397cbfe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8467c397cbfe_2 p c fact other = .included ↔ territory domain_8467c397cbfe_2 p c ∧
    fact domain_8467c397cbfe_2.subject = .yes ∧ (domain_8467c397cbfe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8467c397cbfe_2 p c fact other
example : check_8467c397cbfe_2 "四川省" "资阳市" (fun _ => .yes) .no = .included := by decide
example : check_8467c397cbfe_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8467c397cbfe_2 "四川省" "资阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第十五条　有下列情形之一的，业主委员会应当组织召开业主大会临时会议：
（一）经专有部分占物业建筑物总面积百分之二十以上或者占业主总人数百分之二十以上业主提议的；
（二）发生重大事故或者物业管理紧急情况需要及时处理的；
（三）管理规约或者业主大会议事规则约定需要召开业主大会临时会议的其他情形。
业主委员会未按照规定召集业主大会会议的，二十名以上业主联名可以请求街道办事处（乡镇人民政府）责令限期召开，逾期不组织召开或者因业主委员会成员缺席、辞职、离任等原因无法组织召开的，由街道办事处（乡镇人民政府）组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当组织召开业主大会临时会议：」
-/
def check_8a1feecfd901_15 := review .alternative 3
theorem rule_8a1feecfd901_15 (xs : List Item) :
    check_8a1feecfd901_15 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8a1feecfd901_15 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8a1feecfd901_15 (List.replicate 3 .no) = .clear := by decide
example : check_8a1feecfd901_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_8a1feecfd901_15 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第十八条　业主委员会履行下列职责：
（一）执行业主大会的决定和决议，维护业主共同权益；
（二）召集业主大会会议，报告业主委员会履职情况，制作、保存业主大会会议记录；
（三）制定业主委员会财务、印章、会议等管理制度，并建立相关档案；
（四）组织、监督建筑物及其附属设施的维修资金的筹集和使用，拟定共有部分经营方案和共有资金使用与管理办法并提请业主共同决定；
（五）拟定物业服务人选聘、续聘、解聘方案并提请业主共同决定；
（六）代表业主与业主大会选聘的物业服务人签订物业服务合同，与退出的物业服务人进行交接；
（七）听取业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（八）定期向业主公示业主委员会履职、共有部分及共有设施设备使用、公共收支、业主大会和业主委员会工作经费收支等应当向业主公开的情况和资料；
（九）调解业主之间因物业使用、维护和管理产生的纠纷；
（十）支持、配合居（村）民委员会依法履行职责，接受社区（村）党组织、居（村）民委员会的指导和监督；
（十一）监督物业服务合同和管理规约的执行，了解物业服务信息并及时将重大事项告知全体业主；
（十二）法律法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_8a1feecfd901_18 := review .obligation 12
theorem rule_8a1feecfd901_18 (xs : List Item) :
    check_8a1feecfd901_18 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_8a1feecfd901_18 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_8a1feecfd901_18 (List.replicate 12 .yes) = .clear := by decide
example : check_8a1feecfd901_18 (List.replicate 12 .unknown) = .pending := by decide
example : check_8a1feecfd901_18 (List.replicate 11 .no) = .wrongCount := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第十九条　业主委员会及其成员不得有下列行为：
（一）擅自决定续聘、选聘、解聘物业服务人；
（二）挪用、侵占物业共有部分、共用设施设备等业主共有财产或者擅自改变物业共有部分、共用设施设备的性质和用途；
（三）抬高、虚增、截留由业主支付的建筑物及其附属设施的维修资金、电梯检测维修费用以及业主共同支付的其他费用；
（四）索取、收受建设单位、物业服务人或者利害关系人的不正当利益；
（五）明示、暗示物业服务人减免物业费、停车费或者其他费用；
（六）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（七）转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（八）擅自使用业主大会、业主委员会印章；
（九）拒不执行业主共同决定的事项；
（十）违反法律法规规定或者侵害业主合法权益的其他行为。
有前款行为的，业主、利害关系人有权向有关部门举报，有关部门应当依法处理。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_8a1feecfd901_19 := review .prohibition 10
theorem rule_8a1feecfd901_19 (xs : List Item) :
    check_8a1feecfd901_19 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_8a1feecfd901_19 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_8a1feecfd901_19 (List.replicate 10 .no) = .clear := by decide
example : check_8a1feecfd901_19 (List.replicate 10 .unknown) = .pending := by decide
example : check_8a1feecfd901_19 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第三十条　物业服务事项应当包括下列内容：
（一）建筑物共有部分的维护和管理；
（二）共用设施设备的日常运行、维护和管理；
（三）共有部分绿化养护，环境卫生的维护；
（四）物业服务区域内住宅室内装饰装修管理；
（五）秩序维护、安全防范、车辆停放管理等事项；
（六）突发事件应急处置；
（七）物业档案、物业服务档案和监控视频等档案资料的管理；
（八）法律法规规定和物业服务合同约定的其他事项。
物业服务人可以根据业主的委托提供物业服务合同约定以外的服务项目，服务报酬由双方约定。
分项义务 · 「物业服务事项应当包括下列内容：」
-/
def check_8a1feecfd901_30 := review .obligation 8
theorem rule_8a1feecfd901_30 (xs : List Item) :
    check_8a1feecfd901_30 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8a1feecfd901_30 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8a1feecfd901_30 (List.replicate 8 .yes) = .clear := by decide
example : check_8a1feecfd901_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_8a1feecfd901_30 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
