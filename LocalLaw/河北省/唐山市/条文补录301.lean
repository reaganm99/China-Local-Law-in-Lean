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

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文
第二条　本市行政区域内12345政务服务便民热线的建设管理、诉求的受理办理、助企服务、平台建设与主动治理等工作，适用本条例。
本条例所称12345政务服务便民热线（以下简称12345热线），是指市人民政府设立的，由12345热线电话及配套设置的微信、App、网站等全媒体多渠道共同组成的非紧急类综合公共服务平台。
本条例所称诉求人，是指为了维护自身、他人合法权益或者公共利益，通过12345热线提出咨询、求助、投诉、举报和意见建议等诉求的公民、法人和其他组织。
地域和事项 · 「本市行政区域内12345政务服务便民热线的建设管理、诉求的受理办理、助企服务、平台建设与主动治理等工作，适用本条例。」
-/
def domain_1880feb9a82f_2 : Domain := ⟨"河北省", "唐山市", "12345政务服务便民热线的建设管理、诉求的受理办理、助企服务、平台建设与主动治理等工作", false⟩
def check_1880feb9a82f_2 := route domain_1880feb9a82f_2
theorem rule_1880feb9a82f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1880feb9a82f_2 p c fact other = .included ↔ territory domain_1880feb9a82f_2 p c ∧
    fact domain_1880feb9a82f_2.subject = .yes ∧ (domain_1880feb9a82f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1880feb9a82f_2 p c fact other
example : check_1880feb9a82f_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_1880feb9a82f_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1880feb9a82f_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文
第二条　本市行政区域内的陶瓷文化保护传承、产业振兴促进、文旅融合发展等相关活动，适用本条例。
地域和事项 · 「本市行政区域内的陶瓷文化保护传承、产业振兴促进、文旅融合发展等相关活动，适用本条例。」
-/
def domain_138f7bc1137a_2 : Domain := ⟨"河北省", "唐山市", "的陶瓷文化保护传承、产业振兴促进、文旅融合发展等相关活动", false⟩
def check_138f7bc1137a_2 := route domain_138f7bc1137a_2
theorem rule_138f7bc1137a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_138f7bc1137a_2 p c fact other = .included ↔ territory domain_138f7bc1137a_2 p c ∧
    fact domain_138f7bc1137a_2.subject = .yes ∧ (domain_138f7bc1137a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_138f7bc1137a_2 p c fact other
example : check_138f7bc1137a_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_138f7bc1137a_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_138f7bc1137a_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第二条　本市行政区域内为促进全域旅游发展而开展的规划、建设、管理等活动，适用本条例。
本条例所称全域旅游，是指将本市行政区域作为完整旅游目的地，以旅游业为优势产业，统一规划布局、优化公共服务、推进产业融合、加强综合管理、实施系统营销，提升旅游业现代化、集约化、品质化、国际化水平，最大限度满足大众旅游时代人民群众消费需求的发展新模式。
地域和事项 · 「本市行政区域内为促进全域旅游发展而开展的规划、建设、管理等活动，适用本条例。」
-/
def domain_7d91180beef9_2 : Domain := ⟨"河北省", "唐山市", "为促进全域旅游发展而开展的规划、建设、管理等活动", false⟩
def check_7d91180beef9_2 := route domain_7d91180beef9_2
theorem rule_7d91180beef9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d91180beef9_2 p c fact other = .included ↔ territory domain_7d91180beef9_2 p c ∧
    fact domain_7d91180beef9_2.subject = .yes ∧ (domain_7d91180beef9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d91180beef9_2 p c fact other
example : check_7d91180beef9_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_7d91180beef9_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d91180beef9_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第五十一条　旅游经营者在旅游经营活动中，应当遵守下列规定：
（一）严格执行国家有关安全、卫生管理规定，健全相关管理制度；
（二）尊重民族风俗习惯和宗教信仰；
（三）公开服务项目、标准和价格，不得进行虚假宣传；
（四）履行旅游合同，不得随意变更合同约定的旅游项目或者强行要求旅游者购物；
（五）维护旅游市场秩序，不得进行不正当竞争，不得谋取不正当利益；
（六）不得从事有害公民身心健康的旅游经营活动；
（七）接受有关部门对其价格标准、服务质量和经营情况的监督，按照规定及时、真实填报旅游经营情况统计报表；
（八）在旅游经营活动中应当遵守的其他规定。
分项义务 · 「旅游经营者在旅游经营活动中，应当遵守下列规定：」
-/
def check_7d91180beef9_51 := review .obligation 8
theorem rule_7d91180beef9_51 (xs : List Item) :
    check_7d91180beef9_51 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7d91180beef9_51 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7d91180beef9_51 (List.replicate 8 .yes) = .clear := by decide
example : check_7d91180beef9_51 (List.replicate 8 .unknown) = .pending := by decide
example : check_7d91180beef9_51 (List.replicate 7 .no) = .wrongCount := by decide

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文
第五十三条　旅游者应当履行下列义务：
（一）遵守社会公德，爱护旅游设施，保护旅游资源和生态环境；
（二）尊重民族风俗习惯和宗教信仰；
（三）遵守旅游秩序和安全、环境卫生规定；
（四）对旅游经营者如实告知有关个人信息；
（五）遵守旅游合同约定，尊重旅游从业人员的劳动，配合导游人员、领队人员工作；
（六）遇到不可抗力和突发事件时，配合有关组织和人员做好工作；
（七）配合有关组织和人员协商解决旅行途中发生的纠纷；
（八）随团旅游要自觉遵守旅游行程，不得损害其他旅游者的合法利益；
（九）接受相关组织或者机构救助后依法支付相关费用；
（十）法律、法规规定的其他义务。
分项义务 · 「旅游者应当履行下列义务：」
-/
def check_7d91180beef9_53 := review .obligation 10
theorem rule_7d91180beef9_53 (xs : List Item) :
    check_7d91180beef9_53 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_7d91180beef9_53 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_7d91180beef9_53 (List.replicate 10 .yes) = .clear := by decide
example : check_7d91180beef9_53 (List.replicate 10 .unknown) = .pending := by decide
example : check_7d91180beef9_53 (List.replicate 9 .no) = .wrongCount := by decide

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文
第二条　本条例适用于本市行政区域内的全民健身活动及管理。
地域和事项 · 「本条例适用于本市行政区域内的全民健身活动及管理。」
-/
def domain_3a09da08384f_2 : Domain := ⟨"河北省", "唐山市", "的全民健身活动及管理", false⟩
def check_3a09da08384f_2 := route domain_3a09da08384f_2
theorem rule_3a09da08384f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a09da08384f_2 p c fact other = .included ↔ territory domain_3a09da08384f_2 p c ∧
    fact domain_3a09da08384f_2.subject = .yes ∧ (domain_3a09da08384f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a09da08384f_2 p c fact other
example : check_3a09da08384f_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_3a09da08384f_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a09da08384f_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第二十二条　饲养犬只应当遵守下列规定：
（一）不得携犬进入机关、医院、学校、幼儿园、体育场馆、博物馆、图书馆、影剧院、商场、餐饮服务场所、社区公共健身场所以及设有犬只禁入标识的公园、风景名胜区等不宜犬只进入的公共场所；
（二）不得携犬乘坐除小型出租汽车以外的公共交通工具，携犬乘坐小型出租汽车的应当征得驾驶员同意；
（三）犬只死亡的，养犬人不得随意丢弃，应当及时向当地农业农村部门报告，在其指导下对犬尸进行无害化处理；
（四）携犬乘坐电梯时，应当征得其他乘坐人的同意，并为犬戴嘴套或者采取怀抱、将犬装入犬笼或犬袋等其他约束措施；
（五）重点管理区内，犬只在楼道、公共阳台、道路、广场等人员活动的公共场所产生的粪便等遗弃物，养犬人应当立即处理干净；
（六）重点管理区内携犬出户的，由具有完全民事行为能力的人牵领约束，犬只必须挂犬牌、束犬绳（链），犬绳（链）长度不得超过一点五米，遛犬时应当避让他人，尤其应当注意避让老年人、残疾人、孕妇和儿童，不得在人群聚集场所放任犬只追逐嬉闹干扰他人，必要时应当采取为犬戴嘴套等约束措施；
（七）不得在住宅小区的公共通道、楼道、楼顶、绿地、地下室等公共区域或者公共部位养犬；
（八）单位饲养烈性犬、大型犬的，必须实行圈养或者拴养，不得在公共场所遛犬，并在饲养场所外显著位置张贴警示标牌，因工作需要携烈性犬、大型犬出户或者从一般管理区进入重点管理区的，应当采取将犬只装入犬笼或者为犬只戴嘴套等约束措施；
（九）饲养犬只不得干扰他人正常生活、工作和学习，不得放任、驱使犬只恐吓、攻击他人，犬吠影响他人休息的，养犬人应当采取措施予以制止；
（十）采取约束措施避免犬只伤害他人，犬只给他人造成伤害的，养犬人或者管理人应当立即将受害人送至医疗卫生机构诊治并先行垫付必要的费用，依法承担相应的民事责任；
（十一）履行养犬义务，遵守居住地养犬自律公约；
（十二）养犬人不得遗弃犬只，任何人不得虐待犬只。
分项义务 · 「饲养犬只应当遵守下列规定：」
-/
def check_95c68c1d4b17_22 := review .obligation 12
theorem rule_95c68c1d4b17_22 (xs : List Item) :
    check_95c68c1d4b17_22 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_95c68c1d4b17_22 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_95c68c1d4b17_22 (List.replicate 12 .yes) = .clear := by decide
example : check_95c68c1d4b17_22 (List.replicate 12 .unknown) = .pending := by decide
example : check_95c68c1d4b17_22 (List.replicate 11 .no) = .wrongCount := by decide

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文
第二十五条　从事犬只交易，应当遵守下列规定：
（一）重点管理区内，在规定的交易市场进行；
（二）对所交易的犬只进行有效约束；
（三）出售犬只的，向买受人出具相关证明文件；
（四）犬只有动物检疫合格证明，从境外进口的有入境检验检疫证明；
（五）发现犬只染疫或者疑似染疫的，应当立即向当地农业农村部门或者动物疫病预防控制机构报告，并迅速采取隔离等控制措施，防止动物疫情扩散，不得擅自转移、出售和屠宰。
分项义务 · 「从事犬只交易，应当遵守下列规定：」
-/
def check_95c68c1d4b17_25 := review .obligation 5
theorem rule_95c68c1d4b17_25 (xs : List Item) :
    check_95c68c1d4b17_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95c68c1d4b17_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95c68c1d4b17_25 (List.replicate 5 .yes) = .clear := by decide
example : check_95c68c1d4b17_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_95c68c1d4b17_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文
第二条　本市行政区域内农村公路的规划、建设、养护、筹资、使用和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内农村公路的规划、建设、养护、筹资、使用和管理等活动，适用本条例。」
-/
def domain_ac3e881e7463_2 : Domain := ⟨"河北省", "唐山市", "农村公路的规划、建设、养护、筹资、使用和管理等活动", false⟩
def check_ac3e881e7463_2 := route domain_ac3e881e7463_2
theorem rule_ac3e881e7463_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac3e881e7463_2 p c fact other = .included ↔ territory domain_ac3e881e7463_2 p c ∧
    fact domain_ac3e881e7463_2.subject = .yes ∧ (domain_ac3e881e7463_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac3e881e7463_2 p c fact other
example : check_ac3e881e7463_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_ac3e881e7463_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac3e881e7463_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文
第三条　本条例适用于本市行政区域内乡（镇）、村集体经济组织的集体资产管理。
地域和事项 · 「本条例适用于本市行政区域内乡（镇）、村集体经济组织的集体资产管理。」
-/
def domain_0ddfff664a6d_3 : Domain := ⟨"河北省", "唐山市", "乡（镇）、村集体经济组织的集体资产管理", false⟩
def check_0ddfff664a6d_3 := route domain_0ddfff664a6d_3
theorem rule_0ddfff664a6d_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ddfff664a6d_3 p c fact other = .included ↔ territory domain_0ddfff664a6d_3 p c ∧
    fact domain_0ddfff664a6d_3.subject = .yes ∧ (domain_0ddfff664a6d_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ddfff664a6d_3 p c fact other
example : check_0ddfff664a6d_3 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_0ddfff664a6d_3 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ddfff664a6d_3 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第二条　本市行政区域内出租汽车的经营服务、监督管理等活动，适用本条例。
本条例所称出租汽车，是指经许可根据乘客意愿提供客运服务并收取费用的七座以下乘用车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本市行政区域内出租汽车的经营服务、监督管理等活动，适用本条例。」
-/
def domain_339beb2e424b_2 : Domain := ⟨"河北省", "唐山市", "出租汽车的经营服务、监督管理等活动", false⟩
def check_339beb2e424b_2 := route domain_339beb2e424b_2
theorem rule_339beb2e424b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_339beb2e424b_2 p c fact other = .included ↔ territory domain_339beb2e424b_2 p c ∧
    fact domain_339beb2e424b_2.subject = .yes ∧ (domain_339beb2e424b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_339beb2e424b_2 p c fact other
example : check_339beb2e424b_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_339beb2e424b_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_339beb2e424b_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第十六条　申请参加巡游车驾驶员从业资格考试的，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历，最近连续三个记分周期内无记满十二分记录；
（二）自申请之日起前五年内，无被吊销道路运输驾驶员从业资格证的记录；
（三）无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录等；
（四）年龄在六十五周岁以下，身体健康，无职业禁忌症；
（五）法律、法规和部门规章规定的其他条件。
市交通运输主管部门对符合申请条件的申请人，按照出租汽车驾驶员从业资格考试工作规范及时安排考试。考试合格的，由市行政审批部门核发巡游出租汽车驾驶员证。
分项义务 · 「申请参加巡游车驾驶员从业资格考试的，应当符合下列条件：」
-/
def check_339beb2e424b_16 := review .obligation 5
theorem rule_339beb2e424b_16 (xs : List Item) :
    check_339beb2e424b_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_339beb2e424b_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_339beb2e424b_16 (List.replicate 5 .yes) = .clear := by decide
example : check_339beb2e424b_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_339beb2e424b_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第二十一条　网约车平台公司有下列情形之一的，市交通运输主管部门收回网络预约出租汽车经营许可证：
（一）取得网络预约出租汽车经营许可证后，无正当理由连续一百八十日以上未从事经营的，或者运营后无正当理由连续一百八十天以上停运的；
（二）经营权期限届满未申请延续或者未被准予延续的；
（三）终止经营的；
（四）法律、法规和部门规章规定的其他情形。
网约车平台公司不再具备线上线下服务能力或者有严重违法行为的，责令停业整顿；逾期不整改或者整改不合格的，由交通运输主管部门吊销网络预约出租汽车经营许可证。
列举情形之一 · 「网约车平台公司有下列情形之一的，市交通运输主管部门收回网络预约出租汽车经营许可证：」
-/
def check_339beb2e424b_21 := review .alternative 4
theorem rule_339beb2e424b_21 (xs : List Item) :
    check_339beb2e424b_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_339beb2e424b_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_339beb2e424b_21 (List.replicate 4 .no) = .clear := by decide
example : check_339beb2e424b_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_339beb2e424b_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第三十二条　出租汽车经营企业、服务企业应当遵守下列规定：
（一）与从业人员签订劳动合同或者服务合同、协议等，明确双方权利义务；
（二）建立健全与经营方式相配套的管理制度；
（三）按照规定对车辆进行维护、年度审验，保证车辆技术状况良好，依照法律、行政法规规定购买相关保险；
（四）及时处理或者协助处理投诉举报；
（五）定期向交通运输主管部门填报管理档案和营运数据等资料，并接受服务质量信誉考核；
（六）定期组织驾驶员参加有关法律法规、安全运营、服务规范、职业道德、治安防范、设备使用等方面的培训和继续教育培训；
（七）法律、法规和部门规章的其他规定。
分项义务 · 「出租汽车经营企业、服务企业应当遵守下列规定：」
-/
def check_339beb2e424b_32 := review .obligation 7
theorem rule_339beb2e424b_32 (xs : List Item) :
    check_339beb2e424b_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_339beb2e424b_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_339beb2e424b_32 (List.replicate 7 .yes) = .clear := by decide
example : check_339beb2e424b_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_339beb2e424b_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第三十三条　出租汽车驾驶员在营运服务过程中应当遵守下列规定：
（一）完成从业资格注册，巡游车驾驶员还应当办理服务监督卡；
（二）按照规定收费，出具发票；
（三）行驶路线合理，不得擅自绕道行驶；
（四）不得损坏或者擅自拆除、改装车载设施设备、营运标识等；
（五）无正当理由不得拒绝载客，未经乘客同意不得另载他人；
（六）着装整洁、文明用语，车内卫生环境符合规定，不得在车内吸烟，不得有拨打接听手持电话或者观看视频等妨碍安全驾驶的行为；
（七）参加有关法律法规、安全运营、服务规范、职业道德等方面的培训和继续教育培训，接受服务信誉质量考核；
（八）配合相关部门监督检查、调查；
（九）法律、法规和部门规章规定的其他要求。
分项义务 · 「出租汽车驾驶员在营运服务过程中应当遵守下列规定：」
-/
def check_339beb2e424b_33 := review .obligation 9
theorem rule_339beb2e424b_33 (xs : List Item) :
    check_339beb2e424b_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_339beb2e424b_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_339beb2e424b_33 (List.replicate 9 .yes) = .clear := by decide
example : check_339beb2e424b_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_339beb2e424b_33 (List.replicate 8 .no) = .wrongCount := by decide

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文
第三十六条　依托互联网技术、与网约车平台公司合作、面向乘客并匹配供需信息，共同提供网络预约出租汽车服务的聚合平台，应当遵守下列规定：
（一）对接入的网约车平台经营企业进行核验登记，不得接入未在当地取得网约车经营许可的网约车经营企业；
（二）在移动互联网应用程序及相关网页显著位置，展示合作网约车经营企业名称、网约车经营许可、车辆牌照、驾驶员基本信息、计价规则、投诉举报方式，以及聚合平台用户协议、服务规则、投诉举报方式、纠纷处理程序等信息；
（三）建立健全咨询服务和投诉处理的首问负责制度，及时处理乘客和驾驶员的咨询、投诉；
（四）维护公平竞争市场秩序，不得干预接入的网约车平台公司的价格行为，不得直接参与车辆调度及驾驶员管理，不得利用服务协议、交易规则以及技术等手段从事或者变相从事网约车经营服务活动；
（五）落实网络安全防范措施，加强数据安全保护和管理，防止驾驶员和乘客等个人信息泄露、损毁、丢失；
（六）法律、法规、部门规章规定的其他要求。
乘客因安全责任事故受到损害并要求网约车聚合平台承担先行赔偿责任的，网约车聚合平台应当按照《中华人民共和国消费者权益保护法》有关规定，承担相关责任。
分项义务 · 「依托互联网技术、与网约车平台公司合作、面向乘客并匹配供需信息，共同提供网络预约出租汽车服务的聚合平台，应当遵守下列规定：」
-/
def check_339beb2e424b_36 := review .obligation 6
theorem rule_339beb2e424b_36 (xs : List Item) :
    check_339beb2e424b_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_339beb2e424b_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_339beb2e424b_36 (List.replicate 6 .yes) = .clear := by decide
example : check_339beb2e424b_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_339beb2e424b_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第二条　本条例适用于本市行政区域内地名的命名、更名、使用、标志设置、文化保护及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内地名的命名、更名、使用、标志设置、文化保护及其相关的管理活动。」
-/
def domain_314aa3062457_2 : Domain := ⟨"河北省", "唐山市", "地名的命名、更名、使用、标志设置、文化保护及其相关的管理活动", false⟩
def check_314aa3062457_2 := route domain_314aa3062457_2
theorem rule_314aa3062457_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_314aa3062457_2 p c fact other = .included ↔ territory domain_314aa3062457_2 p c ∧
    fact domain_314aa3062457_2.subject = .yes ∧ (domain_314aa3062457_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_314aa3062457_2 p c fact other
example : check_314aa3062457_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_314aa3062457_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_314aa3062457_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第七条　地名命名应当遵循下列原则：
（一）遵守法律、法规和国家有关规定；
（二）维护国家统一、民族团结、主权和领土完整；
（三）有利于弘扬社会主义核心价值观、传承发展中华优秀文化；
（四）有利于推进国家治理体系和治理能力现代化；
（五）符合当地的历史、地理、文化和经济特征；
（六）尊重当地群众习俗，方便生产生活。
分项义务 · 「地名命名应当遵循下列原则：」
-/
def check_314aa3062457_7 := review .obligation 6
theorem rule_314aa3062457_7 (xs : List Item) :
    check_314aa3062457_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_314aa3062457_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_314aa3062457_7 (List.replicate 6 .yes) = .clear := by decide
example : check_314aa3062457_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_314aa3062457_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文
第八条　地名由专名和通名两部分组成。地名的命名应当遵循下列规定：
（一）含义明确、健康，不违背公序良俗；
（二）符合地理实体的实际地域、规模、性质等特征；
（三）使用国家通用语言文字，避免使用生僻字；
（四）一般不以人名作地名，不以国家领导人的名字作地名；
（五）不以外国人名、地名作地名；
（六）不以企业名称或者商标名称作地名；
（七）本市行政区域内著名自然地理实体名称与国内著名自然地理实体名称，县级以上行政区划名称与全国范围内县级以上行政区划名称，不应重名，并避免同音；
（八）本市行政区域内与本省行政区域内的乡、镇名称，同一个县级行政区域内的村民委员会、居民委员会所在地名称，同一个建成区内的道、路、街、巷、桥梁等名称，同一个建成区内的具有重要地理方位意义的住宅区、楼宇名称，不应重名，并避免同音；
（九）不以国内著名的自然地理实体、历史文化遗产遗址、超出本行政区域范围的地理实体名称作行政区划专名；
（十）具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施名称，一般应当与所在地地名统一。
法律、法规对地名命名规则另有规定的，从其规定。
分项义务 · 「地名的命名应当遵循下列规定：」
-/
def check_314aa3062457_8 := review .obligation 10
theorem rule_314aa3062457_8 (xs : List Item) :
    check_314aa3062457_8 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_314aa3062457_8 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_314aa3062457_8 (List.replicate 10 .yes) = .clear := by decide
example : check_314aa3062457_8 (List.replicate 10 .unknown) = .pending := by decide
example : check_314aa3062457_8 (List.replicate 9 .no) = .wrongCount := by decide

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文
第五十六条　有关专门委员会、常委会工作机构根据工作计划，可以对法规进行立法后评估。
法规有下列情形之一的，可以进行立法后评估：
（一）实施满三年的；
（二）拟废止或者作重大修改的；
（三）公民、法人和其他组织反映问题较多的；
（四）主任会议认为需要评估的。
立法后评估，应当提出评估报告，并向主任会议报告。
列举情形之一 · 「法规有下列情形之一的，可以进行立法后评估：」
-/
def check_f42f8f9dbd44_56 := review .alternative 4
theorem rule_f42f8f9dbd44_56 (xs : List Item) :
    check_f42f8f9dbd44_56 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f42f8f9dbd44_56 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f42f8f9dbd44_56 (List.replicate 4 .no) = .clear := by decide
example : check_f42f8f9dbd44_56 (List.replicate 4 .unknown) = .pending := by decide
example : check_f42f8f9dbd44_56 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第十六条　有下列情形之一的，组织编制机关方可按照规定的权限和程序组织修改县域村镇体系规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改要求的；
（二）行政区划调整确需修改的；
（三）经评估确需修改的；
（四）城乡规划的审批机关认为应当修改的其他情形。
修改县域村镇体系规划，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告。
县级市、区的村镇体系规划的修改，参照县域村镇体系规划修改的规定执行。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定的权限和程序组织修改县域村镇体系规划：」
-/
def check_67ab0d795a1d_16 := review .alternative 4
theorem rule_67ab0d795a1d_16 (xs : List Item) :
    check_67ab0d795a1d_16 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_67ab0d795a1d_16 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_67ab0d795a1d_16 (List.replicate 4 .no) = .clear := by decide
example : check_67ab0d795a1d_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_67ab0d795a1d_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文
第四十一条　申请核发建设项目选址意见书，应当提交下列材料：
（一）建设项目选址申请；
（二）批准类建设项目的项目建议书批准文件以及项目可行性研究报告，核准类建设项目的拟报批的项目申请报告以及项目可行性研究报告；
（三）以划拨方式取得国有土地使用权的相关文件；
（四）标明建设项目拟选址位置的地形图；
（五）国家、省规定的其他材料。
使用拟选址用地，对城市和乡村安全、周边环境可能产生不利影响的建设项目，还应当提供建设项目选址论证报告。市、县（市）人民政府城乡规划主管部门应当组织有关部门和专家对建设项目选址论证报告进行论证。
分项义务 · 「申请核发建设项目选址意见书，应当提交下列材料：」
-/
def check_67ab0d795a1d_41 := review .obligation 5
theorem rule_67ab0d795a1d_41 (xs : List Item) :
    check_67ab0d795a1d_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_67ab0d795a1d_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_67ab0d795a1d_41 (List.replicate 5 .yes) = .clear := by decide
example : check_67ab0d795a1d_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_67ab0d795a1d_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第二条　本市行政区域内的城市供水用水和相关活动，适用本条例。
地域和事项 · 「本市行政区域内的城市供水用水和相关活动，适用本条例。」
-/
def domain_8f7c494d0a49_2 : Domain := ⟨"河北省", "唐山市", "的城市供水用水和相关活动", false⟩
def check_8f7c494d0a49_2 := route domain_8f7c494d0a49_2
theorem rule_8f7c494d0a49_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8f7c494d0a49_2 p c fact other = .included ↔ territory domain_8f7c494d0a49_2 p c ∧
    fact domain_8f7c494d0a49_2.subject = .yes ∧ (domain_8f7c494d0a49_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8f7c494d0a49_2 p c fact other
example : check_8f7c494d0a49_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_8f7c494d0a49_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8f7c494d0a49_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第十九条　新建、改建、扩建居民住宅小区的供水设施应当符合下列要求：
（一）新建住宅应当按照一户一表、水表出户、计量到户进行设计和施工；已建住宅应当进行水表出户改造，计量水表应当推行智能化管理；
（二）供水工程使用的供水设施和设备应当符合国家标准，禁止使用国家明令禁用或者不合格材料；
（三）既有建筑新装、增装、改装供水设施的，用户需凭权属证明到供水单位办理手续。
分项义务 · 「新建、改建、扩建居民住宅小区的供水设施应当符合下列要求：」
-/
def check_8f7c494d0a49_19 := review .obligation 3
theorem rule_8f7c494d0a49_19 (xs : List Item) :
    check_8f7c494d0a49_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8f7c494d0a49_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8f7c494d0a49_19 (List.replicate 3 .yes) = .clear := by decide
example : check_8f7c494d0a49_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_8f7c494d0a49_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文
第二十六条　用户应当履行下列义务：
（一）采取节水措施，实行科学用水；
（二）与供水单位签订供水用水合同，按期足额缴纳水费；
（三）需改变用水性质、更名、转户以及中止和终止用水的，应当到供水单位办理相关手续，结清所欠水费等费用；
（四）需要迁移水表的，应当向供水单位提出申请，根据情况办理相关手续后，由供水单位设计、施工，所需费用由用户承担；
（五）有特殊需求不能中断用水的，应当自备贮水设施，并确保用水卫生安全；
（六）法律、法规规定的其他义务。
分项义务 · 「用户应当履行下列义务：」
-/
def check_8f7c494d0a49_26 := review .obligation 6
theorem rule_8f7c494d0a49_26 (xs : List Item) :
    check_8f7c494d0a49_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8f7c494d0a49_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8f7c494d0a49_26 (List.replicate 6 .yes) = .clear := by decide
example : check_8f7c494d0a49_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_8f7c494d0a49_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第二条　本条例适用于本市行政区域内的市政工程设施的建设、使用和管理。
地域和事项 · 「本条例适用于本市行政区域内的市政工程设施的建设、使用和管理。」
-/
def domain_935e61382b9c_2 : Domain := ⟨"河北省", "唐山市", "的市政工程设施的建设、使用和管理", false⟩
def check_935e61382b9c_2 := route domain_935e61382b9c_2
theorem rule_935e61382b9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_935e61382b9c_2 p c fact other = .included ↔ territory domain_935e61382b9c_2 p c ∧
    fact domain_935e61382b9c_2.subject = .yes ∧ (domain_935e61382b9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_935e61382b9c_2 p c fact other
example : check_935e61382b9c_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_935e61382b9c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_935e61382b9c_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第十七条　经批准占用、挖掘城市道路的单位或者个人，应当遵守下列规定：
（一）地下管线穿越城市道路的，应当顶进施工，不具备条件的，应当分段开挖；
（二）纵向挖掘城市道路应当分段进行，每段控制在二百米以内；
（三）施工现场应当围栏作业并设置安全防护设施和明显标志；
（四）机具、物料以及弃土不得超出批准的占用范围；
（五）凡是危及地下设施及周边建筑物、公共设施安全的，应当立即停止作业，通知该设施的产权管理单位，经妥善处理后再行作业。
分项义务 · 「经批准占用、挖掘城市道路的单位或者个人，应当遵守下列规定：」
-/
def check_935e61382b9c_17 := review .obligation 5
theorem rule_935e61382b9c_17 (xs : List Item) :
    check_935e61382b9c_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_935e61382b9c_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_935e61382b9c_17 (List.replicate 5 .yes) = .clear := by decide
example : check_935e61382b9c_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_935e61382b9c_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第二十九条　管廊运营管理单位负责管廊本体及其附属设施的维护和日常管理工作，应当履行下列义务：
（一）制定地下综合管廊安全管理制度，组织制定应急预案并定期组织演练；
（二）建立值班、巡查、维修、档案管理等制度；配备建筑、机电、给排水等专业技术人员；定期检测、评估，保障管廊本体和管廊附属设施正常运转；
（三）统筹安排入廊管线单位进行日常维护管理，协助配合入廊管线单位施工、巡查、养护、维修；
（四）及时消除安全隐患；
（五）法律、法规规定的其他义务。
分项义务 · 「管廊运营管理单位负责管廊本体及其附属设施的维护和日常管理工作，应当履行下列义务：」
-/
def check_935e61382b9c_29 := review .obligation 5
theorem rule_935e61382b9c_29 (xs : List Item) :
    check_935e61382b9c_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_935e61382b9c_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_935e61382b9c_29 (List.replicate 5 .yes) = .clear := by decide
example : check_935e61382b9c_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_935e61382b9c_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文
第三十条　入廊管线单位负责所属入廊管线及其附属设施的维护和日常管理工作，应当履行下列义务：
（一）建立安全责任制，确定安全责任人，配合管廊运营管理单位做好管廊的安全运行，并接受其监督检查；
（二）建立入廊管线维护和巡查制度，及时清除廊内废弃管线并向管廊运营管理单位报告，执行相关安全技术规程，及时消除安全隐患；
（三）廊内从事明火作业时应当取得管廊运营管理单位同意，并制定符合消防安全要求的施工方案；
（四）制定管线应急预案，并配合管廊运营管理单位开展应急演练；
（五）管线入廊后，按时缴纳入廊费和管廊日常维护费；
（六）法律、法规规定的其他义务。
分项义务 · 「入廊管线单位负责所属入廊管线及其附属设施的维护和日常管理工作，应当履行下列义务：」
-/
def check_935e61382b9c_30 := review .obligation 6
theorem rule_935e61382b9c_30 (xs : List Item) :
    check_935e61382b9c_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_935e61382b9c_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_935e61382b9c_30 (List.replicate 6 .yes) = .clear := by decide
example : check_935e61382b9c_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_935e61382b9c_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第十条　办理房地产转让时，当事人（含其他共有人）应当提交下列材料：
（一）当事人身份证明；
（二）房地产权属证书；
（三）房地产转让合同或者其他证明房地产权属发生转移的材料；
（四）法律、法规规定的其他材料。
当事人无法到场的，应当委托他人持公证委托书代为办理。
分项义务 · 「办理房地产转让时，当事人（含其他共有人）应当提交下列材料：」
-/
def check_988c0010ec3c_10 := review .obligation 4
theorem rule_988c0010ec3c_10 (xs : List Item) :
    check_988c0010ec3c_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_988c0010ec3c_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_988c0010ec3c_10 (List.replicate 4 .yes) = .clear := by decide
example : check_988c0010ec3c_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_988c0010ec3c_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第二十条　房地产开发企业现售商品房，应当符合下列条件：
（一）具有营业执照和资质证书；
（二）取得国有土地不动产权属证书、建设工程规划许可证和建筑工程施工许可证；
（三）通过竣工验收，或者完成房屋所有权首次登记；
（四）供水、供电、供热、燃气、通讯等配套基础设施具备交付使用条件，其他配套基础设施和公共设施具备交付使用条件或者已经确定施工进度和交付日期；
（五）征收拆迁安置已经落实；
（六）物业管理方案已经落实；
（七）法律、法规规定的其他条件。
房地产开发企业在现售前，应当将相关材料报送房地产主管部门。
分项义务 · 「房地产开发企业现售商品房，应当符合下列条件：」
-/
def check_988c0010ec3c_20 := review .obligation 7
theorem rule_988c0010ec3c_20 (xs : List Item) :
    check_988c0010ec3c_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_988c0010ec3c_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_988c0010ec3c_20 (List.replicate 7 .yes) = .clear := by decide
example : check_988c0010ec3c_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_988c0010ec3c_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第三十二条　当事人申请办理商品房在建工程抵押，应当提交下列材料：
（一）当事人身份证明；
（二）国有土地不动产权属证书、建设项目的批准文件、建设工程规划许可证、建筑工程施工许可证；
（三）建筑面积预测绘成果；
（四）抵押合同；
（五）可以确认抵押房地产价值的资料；
（六）抵押人有权设定抵押的证明文件和材料；
（七）法律、法规规定的其他材料。
分项义务 · 「当事人申请办理商品房在建工程抵押，应当提交下列材料：」
-/
def check_988c0010ec3c_32 := review .obligation 7
theorem rule_988c0010ec3c_32 (xs : List Item) :
    check_988c0010ec3c_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_988c0010ec3c_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_988c0010ec3c_32 (List.replicate 7 .yes) = .clear := by decide
example : check_988c0010ec3c_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_988c0010ec3c_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文
第三十八条　当事人办理房屋租赁登记备案，应当提交下列材料：
（一）当事人身份证明；
（二）房地产权属证书或者其他合法权属证明；
（三）房屋租赁合同；
（四）法律、法规规定的其他材料。
分项义务 · 「当事人办理房屋租赁登记备案，应当提交下列材料：」
-/
def check_988c0010ec3c_38 := review .obligation 4
theorem rule_988c0010ec3c_38 (xs : List Item) :
    check_988c0010ec3c_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_988c0010ec3c_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_988c0010ec3c_38 (List.replicate 4 .yes) = .clear := by decide
example : check_988c0010ec3c_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_988c0010ec3c_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文
第十八条　未经县级以上人民政府水行政主管部门批准，在水利工程管理范围内任何单位和个人不得从事下列行为：
（一）在河堤（道）上开口；
（二）移动水文、测量监测设施及界桩标牌；
（三）在水库、河道、渠道及其他水体设置、扩大排污口；
（四）在堤防、护堤地进行考古挖掘、垦植、养殖、种植高秆作物、栽植林木等；
（五）砍伐水利工程绿化、防护林木。
分项禁止 · 「未经县级以上人民政府水行政主管部门批准，在水利工程管理范围内任何单位和个人不得从事下列行为：」
-/
def check_1e9999bb8be1_18 := review .prohibition 5
theorem rule_1e9999bb8be1_18 (xs : List Item) :
    check_1e9999bb8be1_18 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_1e9999bb8be1_18 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_1e9999bb8be1_18 (List.replicate 5 .no) = .clear := by decide
example : check_1e9999bb8be1_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_1e9999bb8be1_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文
第二条　本市行政区域内消防车通道的规划、建设、维护和管理工作，适用本规定。
本规定所称消防车通道，是指满足消防救援车辆通行和作业要求，在火灾扑救和应急救援时供消防救援人员、车辆、装备通行的道路。
地域和事项 · 「本市行政区域内消防车通道的规划、建设、维护和管理工作，适用本规定。」
-/
def domain_aabb976844c2_2 : Domain := ⟨"河北省", "唐山市", "消防车通道的规划、建设、维护和管理工作", false⟩
def check_aabb976844c2_2 := route domain_aabb976844c2_2
theorem rule_aabb976844c2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aabb976844c2_2 p c fact other = .included ↔ territory domain_aabb976844c2_2 p c ∧
    fact domain_aabb976844c2_2.subject = .yes ∧ (domain_aabb976844c2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aabb976844c2_2 p c fact other
example : check_aabb976844c2_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_aabb976844c2_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aabb976844c2_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文
第五条　在城乡建设规划编制和建设工程消防设计审查、消防验收、备案抽查以及施工现场管理、城市更新改造时，消防车通道的设置应当符合国家相关标准，满足消防救援车辆通行要求。
消防车通道的设置，还应当符合下列要求：
（一）消防车通道上不得设置停车泊位、构筑物、固定隔离桩等障碍物；
（二）消防车通道与建筑物之间，种植树木或者设置架空管线、广告牌、灯杆、装饰物等，不得妨碍消防车举高操作；
（三）新建、改建、扩建城市地道桥和高架桥，净空高度应当不低于4.5米；
（四）转弯半径满足消防救援车辆转弯要求；
（五）商业步行街口的路障应当是自动或者人工可移动式路障；
（六）城市道路、乡村道路依据相关规定设置的限高、限宽、路障等设施，在消防车通行时应当能够便利打开或者挪移。
分项义务 · 「消防车通道的设置，还应当符合下列要求：」
-/
def check_aabb976844c2_5 := review .obligation 6
theorem rule_aabb976844c2_5 (xs : List Item) :
    check_aabb976844c2_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aabb976844c2_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aabb976844c2_5 (List.replicate 6 .yes) = .clear := by decide
example : check_aabb976844c2_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_aabb976844c2_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文
第八条　市、县级爱卫会主要履行下列职责：
（一）宣传、贯彻、实施有关法律、法规和规章；
（二）统一规划、部署、协调和指导本行政区域内的爱国卫生与健康促进工作；
（三）组织实施爱国卫生与健康促进工作监督检查、考核鉴定和效果评价；
（四）动员全社会参加爱国卫生与健康促进活动，组织开展全民健康教育、病媒生物预防控制、“门前三包”等工作；
（五）组织开展爱国卫生与健康促进工作交流和科学研究；
（六）承办同级人民政府交办的其他爱国卫生与健康促进工作。
分项义务 · 「市、县级爱卫会主要履行下列职责：」
-/
def check_7a147b275d23_8 := review .obligation 6
theorem rule_7a147b275d23_8 (xs : List Item) :
    check_7a147b275d23_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7a147b275d23_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7a147b275d23_8 (List.replicate 6 .yes) = .clear := by decide
example : check_7a147b275d23_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_7a147b275d23_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第二条　本市行政区域内的物业管理活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的物业管理活动及其监督管理，适用本条例。」
-/
def domain_25c00395baee_2 : Domain := ⟨"河北省", "唐山市", "的物业管理活动及其监督管理", false⟩
def check_25c00395baee_2 := route domain_25c00395baee_2
theorem rule_25c00395baee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_25c00395baee_2 p c fact other = .included ↔ territory domain_25c00395baee_2 p c ∧
    fact domain_25c00395baee_2.subject = .yes ∧ (domain_25c00395baee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_25c00395baee_2 p c fact other
example : check_25c00395baee_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_25c00395baee_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_25c00395baee_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第二十一条　前期物业服务企业在物业服务期间应当履行下列职责：
（一）建立共用部位、共用设施设备等工程信息资料和日常管理档案；
（二）根据前期物业服务合同，向业主提供物业服务，并引导业主遵守临时管理规约，维护公共利益和管理秩序；
（三）配合街道办事处、乡镇人民政府做好业主大会成立工作。
分项义务 · 「前期物业服务企业在物业服务期间应当履行下列职责：」
-/
def check_25c00395baee_21 := review .obligation 3
theorem rule_25c00395baee_21 (xs : List Item) :
    check_25c00395baee_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_25c00395baee_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_25c00395baee_21 (List.replicate 3 .yes) = .clear := by decide
example : check_25c00395baee_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_25c00395baee_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第二十五条　业主应当履行下列义务：
（一）遵守管理规约和业主大会议事规则；
（二）遵守物业管理区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度要求；
（三）执行业主大会和业主大会授权业主委员会作出的决定；
（四）配合物业服务人实施物业服务；
（五）按照规定交纳住宅专项维修资金；
（六）按时足额交纳物业服务费；
（七）履行房屋安全使用责任；
（八）按照规定分类投放生活垃圾；
（九）法律、法规、规章规定的其他义务。
业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利为由不履行义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_25c00395baee_25 := review .obligation 9
theorem rule_25c00395baee_25 (xs : List Item) :
    check_25c00395baee_25 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_25c00395baee_25 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_25c00395baee_25 (List.replicate 9 .yes) = .clear := by decide
example : check_25c00395baee_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_25c00395baee_25 (List.replicate 8 .no) = .wrongCount := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第三十六条　业主委员会执行业主大会的决定事项，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况、业主委员会工作情况；
（二）根据业主大会的决定，代表业主与业主大会选聘或者续聘的物业服务人签订物业服务合同；
（三）监督和协助物业服务合同的履行，监督管理规约、物业管理制度的实施；
（四）根据需要，组织编制物业共用部位、共用设施设备维修、更新、改造的年度计划和方案，提请业主大会审议；
（五）组织和监督住宅专项维修资金的筹集和使用；
（六）监督管理公共收入、公共收益及其使用；
（七）审核需要业主分摊的费用；
（八）督促业主按照规定或者约定交纳物业服务费及其他相关费用；
（九）制作和保管会议记录、共有部分档案、会计凭证和账簿、财务报表等有关文件；
（十）听取和了解业主、物业使用人的意见和建议，接受并及时处理有关咨询、投诉；
（十一）协调处理物业管理活动中产生的纠纷；
（十二）法律、法规规定和业主大会赋予的其他职责。
业主委员会未按照规定履行职责的，县级住房城乡建设主管部门或者街道办事处、乡镇人民政府应当责令限期改正；拒不改正的，由街道办事处、乡镇人民政府指导、协助召开业主大会会议，调整或者重新选举产生业主委员会。罢免或者重新选举产生的业主委员会成员名单应当在物业管理区域内显著位置公示。
业主委员会超越职权、滥用职权作出的决定造成损失的，签名同意该决定的委员须承担与其过错相应的责任。
分项义务 · 「业主委员会执行业主大会的决定事项，履行下列职责：」
-/
def check_25c00395baee_36 := review .obligation 12
theorem rule_25c00395baee_36 (xs : List Item) :
    check_25c00395baee_36 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_25c00395baee_36 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_25c00395baee_36 (List.replicate 12 .yes) = .clear := by decide
example : check_25c00395baee_36 (List.replicate 12 .unknown) = .pending := by decide
example : check_25c00395baee_36 (List.replicate 11 .no) = .wrongCount := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第四十七条　物业服务人按照合同的约定提供物业服务，应当遵守下列规定：
（一）物业服务符合国家、省、市规定的标准、规范；
（二）为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等；
（三）告知业主安全、合理使用建筑物的注意事项；
（四）听取业主的意见和建议，接受业主监督，改进和完善服务；
（五）对违法建设、侵占绿地、私拉电线、占用消防车通道等行为进行劝阻、制止，劝阻、制止无效的及时报告街道办事处、乡镇人民政府或者有关行政执法部门；
（六）发现安全隐患，及时设置警示标识，采取措施排除隐患或者向有关专业机构报告；
（七）劝阻、制止业主违反管理规约的行为，及时报告业主委员会或者物业管理委员会；
（八）不得泄露在物业服务活动中获取的业主信息；
（九）履行生活垃圾分类管理责任人责任，指导业主进行生活垃圾分类；
（十）配合行政执法部门和街道办事处、乡镇人民政府、居民委员会、村民委员会做好物业管理相关工作。
分项义务 · 「物业服务人按照合同的约定提供物业服务，应当遵守下列规定：」
-/
def check_25c00395baee_47 := review .obligation 10
theorem rule_25c00395baee_47 (xs : List Item) :
    check_25c00395baee_47 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_25c00395baee_47 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_25c00395baee_47 (List.replicate 10 .yes) = .clear := by decide
example : check_25c00395baee_47 (List.replicate 10 .unknown) = .pending := by decide
example : check_25c00395baee_47 (List.replicate 9 .no) = .wrongCount := by decide

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文
第五十九条　物业服务合同终止的，原物业服务人不得实施下列行为：
（一）以业主欠交物业服务相关费用，或者垫支物业共用部位、共用设施设备维修费用为由，拒绝办理交接手续；
（二）以业主大会决定存在瑕疵为由，拒绝办理交接手续；
（三）故意损坏或者妨碍新选聘的物业服务人使用物业共用部位、共用设施设备等；
（四）在办理物业服务交接手续期间或者物业服务合同终止前，停止提供物业服务；
（五）阻挠新选聘的物业服务人按照物业服务合同约定进场提供物业服务；
（六）损毁、隐匿本条例第十九条规定的有关资料；
（七）法律、法规、规章规定的其他违法行为。
分项禁止 · 「物业服务合同终止的，原物业服务人不得实施下列行为：」
-/
def check_25c00395baee_59 := review .prohibition 7
theorem rule_25c00395baee_59 (xs : List Item) :
    check_25c00395baee_59 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_25c00395baee_59 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_25c00395baee_59 (List.replicate 7 .no) = .clear := by decide
example : check_25c00395baee_59 (List.replicate 7 .unknown) = .pending := by decide
example : check_25c00395baee_59 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第二条　本市行政区域内的生态环境保护及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的生态环境保护及其监督管理活动，适用本条例。」
-/
def domain_f9474c35c808_2 : Domain := ⟨"河北省", "唐山市", "的生态环境保护及其监督管理活动", false⟩
def check_f9474c35c808_2 := route domain_f9474c35c808_2
theorem rule_f9474c35c808_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9474c35c808_2 p c fact other = .included ↔ territory domain_f9474c35c808_2 p c ∧
    fact domain_f9474c35c808_2.subject = .yes ∧ (domain_f9474c35c808_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9474c35c808_2 p c fact other
example : check_f9474c35c808_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_f9474c35c808_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9474c35c808_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文
第三十一条　推行环境污染防治协议制度。有下列情形之一的，生态环境主管部门可以与排放污染物的企业事业单位和其他生产经营者签订污染防治协议，明确污染物排放要求以及相应的权利和义务：
（一）根据本市生态环境治理、污染防治要求，对排放污染物的企业事业单位和其他生产经营者提出严于国家和省有关标准，以及排污许可证规定的排放要求的；
（二）排放污染物的企业事业单位和其他生产经营者根据自身技术改进情况和污染防治水平，主动提出削减排放要求的；
（三）排放污染物的企业事业单位和其他生产经营者申请排放国家、省和本市尚未制定排放标准的污染物的。
排放污染物的企业事业单位和其他生产经营者与生态环境主管部门签订污染防治协议，并实现约定的污染物减排目标的，生态环境主管部门应当给予奖励和支持；违反协议约定的，依法依约承担法律责任。
列举情形之一 · 「有下列情形之一的，生态环境主管部门可以与排放污染物的企业事业单位和其他生产经营者签订污染防治协议，明确污染物排放要求以及相应的权利和义务：」
-/
def check_f9474c35c808_31 := review .alternative 3
theorem rule_f9474c35c808_31 (xs : List Item) :
    check_f9474c35c808_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f9474c35c808_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f9474c35c808_31 (List.replicate 3 .no) = .clear := by decide
example : check_f9474c35c808_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_f9474c35c808_31 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文
第二条　本市行政区域内促进社会信用环境建设、信用信息应用、信用监管与服务、信用主体权益保护等相关活动，适用本条例。
本条例所称社会信用，是指信用主体在社会和经济活动中履行法定义务或者约定义务的状态。
地域和事项 · 「本市行政区域内促进社会信用环境建设、信用信息应用、信用监管与服务、信用主体权益保护等相关活动，适用本条例。」
-/
def domain_a34b40b41280_2 : Domain := ⟨"河北省", "唐山市", "促进社会信用环境建设、信用信息应用、信用监管与服务、信用主体权益保护等相关活动", false⟩
def check_a34b40b41280_2 := route domain_a34b40b41280_2
theorem rule_a34b40b41280_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a34b40b41280_2 p c fact other = .included ↔ territory domain_a34b40b41280_2 p c ∧
    fact domain_a34b40b41280_2.subject = .yes ∧ (domain_a34b40b41280_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a34b40b41280_2 p c fact other
example : check_a34b40b41280_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_a34b40b41280_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a34b40b41280_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第二条　本市行政区域内各类企业、行业依法开展工资集体协商，签订、履行工资集体合同，适用本条例。
本条例所称工资集体协商，可以分为企业工资集体协商、行业工资集体协商、区域工资集体协商等形式。
地域和事项 · 「本市行政区域内各类企业、行业依法开展工资集体协商，签订、履行工资集体合同，适用本条例。」
-/
def domain_eebbfd0624f9_2 : Domain := ⟨"河北省", "唐山市", "各类企业、行业依法开展工资集体协商，签订、履行工资集体合同", false⟩
def check_eebbfd0624f9_2 := route domain_eebbfd0624f9_2
theorem rule_eebbfd0624f9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eebbfd0624f9_2 p c fact other = .included ↔ territory domain_eebbfd0624f9_2 p c ∧
    fact domain_eebbfd0624f9_2.subject = .yes ∧ (domain_eebbfd0624f9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eebbfd0624f9_2 p c fact other
example : check_eebbfd0624f9_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_eebbfd0624f9_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eebbfd0624f9_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文
第十九条　工资集体协商代表履行下列职责：
（一）代表本方参加工资集体协商；
（二）征求本方人员的意见，并向其报告协商情况和回答询问；
（三）提供与工资集体协商相关的真实情况和资料；
（四）代表本方参加工资集体协商争议的处理；
（五）监督工资集体合同的履行；
（六）法律、法规和规章规定的其他职责。
分项义务 · 「工资集体协商代表履行下列职责：」
-/
def check_eebbfd0624f9_19 := review .obligation 6
theorem rule_eebbfd0624f9_19 (xs : List Item) :
    check_eebbfd0624f9_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_eebbfd0624f9_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_eebbfd0624f9_19 (List.replicate 6 .yes) = .clear := by decide
example : check_eebbfd0624f9_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_eebbfd0624f9_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文
第二条　本市行政区域内节约用水及其监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内节约用水及其监督管理活动，适用本规定。」
-/
def domain_70c5c3eef338_2 : Domain := ⟨"河北省", "唐山市", "节约用水及其监督管理活动", false⟩
def check_70c5c3eef338_2 := route domain_70c5c3eef338_2
theorem rule_70c5c3eef338_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70c5c3eef338_2 p c fact other = .included ↔ territory domain_70c5c3eef338_2 p c ∧
    fact domain_70c5c3eef338_2.subject = .yes ∧ (domain_70c5c3eef338_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70c5c3eef338_2 p c fact other
example : check_70c5c3eef338_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_70c5c3eef338_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70c5c3eef338_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第二条　本市行政区域内的邮政普遍服务、快递服务及监督管理，适用本条例。
地域和事项 · 「本市行政区域内的邮政普遍服务、快递服务及监督管理，适用本条例。」
-/
def domain_6489091798a8_2 : Domain := ⟨"河北省", "唐山市", "的邮政普遍服务、快递服务及监督管理", false⟩
def check_6489091798a8_2 := route domain_6489091798a8_2
theorem rule_6489091798a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6489091798a8_2 p c fact other = .included ↔ territory domain_6489091798a8_2 p c ∧
    fact domain_6489091798a8_2.subject = .yes ∧ (domain_6489091798a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6489091798a8_2 p c fact other
example : check_6489091798a8_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_6489091798a8_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6489091798a8_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第十二条　邮政企业及其从业人员不得实施下列行为：
（一）无故拒办邮政业务或者擅自中止对用户的服务；
（二）强行搭售邮品及其他商品；
（三）擅自增加收费项目，强迫、误导用户使用高资费邮政业务；
（四）违法向他人提供用户使用邮政服务的信息；
（五）冒领、扣压用户汇款或者强迫用户将汇款转为储蓄；
（六）出租、出借带有邮政专用标志的车辆或者利用带有邮政专用标志的车辆从事邮件运递以外的活动；
（七）法律、法规禁止的其他行为。
分项禁止 · 「邮政企业及其从业人员不得实施下列行为：」
-/
def check_6489091798a8_12 := review .prohibition 7
theorem rule_6489091798a8_12 (xs : List Item) :
    check_6489091798a8_12 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_6489091798a8_12 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_6489091798a8_12 (List.replicate 7 .no) = .clear := by decide
example : check_6489091798a8_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_6489091798a8_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文
第二十四条　快递企业不得实施下列行为：
（一）未向市邮政管理部门报告擅自中止快递业务的；
（二）未签订安全保障协议从事代收货款业务的；
（三）未如实上传快件跟踪信息的；
（四）非法使用、泄露、买卖用户信息的；
（五）未按照国家有关规定处理无法投递又无法退回寄件人的快件的；
（六）法律、法规禁止的其他行为。
分项禁止 · 「快递企业不得实施下列行为：」
-/
def check_6489091798a8_24 := review .prohibition 6
theorem rule_6489091798a8_24 (xs : List Item) :
    check_6489091798a8_24 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_6489091798a8_24 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_6489091798a8_24 (List.replicate 6 .no) = .clear := by decide
example : check_6489091798a8_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_6489091798a8_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文
第二条　本市行政区域内自然灾害的预防与应急准备、监测与预警、应急响应与处置、灾后救助与恢复重建等防灾减灾救灾活动，适用本条例。
本条例所称的自然灾害，是指洪涝、干旱等水旱灾害，台风、风雹、低温冷冻、雪灾、沙尘暴等气象灾害，地震灾害，崩塌、滑坡、泥石流等地质灾害，风暴潮、海啸等海洋灾害，森林火灾和重大生物灾害等。
地域和事项 · 「本市行政区域内自然灾害的预防与应急准备、监测与预警、应急响应与处置、灾后救助与恢复重建等防灾减灾救灾活动，适用本条例。」
-/
def domain_bd806be771ec_2 : Domain := ⟨"河北省", "唐山市", "自然灾害的预防与应急准备、监测与预警、应急响应与处置、灾后救助与恢复重建等防灾减灾救灾活动", false⟩
def check_bd806be771ec_2 := route domain_bd806be771ec_2
theorem rule_bd806be771ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd806be771ec_2 p c fact other = .included ↔ territory domain_bd806be771ec_2 p c ∧
    fact domain_bd806be771ec_2.subject = .yes ∧ (domain_bd806be771ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd806be771ec_2 p c fact other
example : check_bd806be771ec_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_bd806be771ec_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd806be771ec_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文
第二条　本市行政区域内防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、防震减灾宣传教育等防震减灾活动，适用本条例。
地域和事项 · 「本市行政区域内防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、防震减灾宣传教育等防震减灾活动，适用本条例。」
-/
def domain_514c960d3cd1_2 : Domain := ⟨"河北省", "唐山市", "防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、防震减灾宣传教育等防震减灾活动", false⟩
def check_514c960d3cd1_2 := route domain_514c960d3cd1_2
theorem rule_514c960d3cd1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_514c960d3cd1_2 p c fact other = .included ↔ territory domain_514c960d3cd1_2 p c ∧
    fact domain_514c960d3cd1_2.subject = .yes ∧ (domain_514c960d3cd1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_514c960d3cd1_2 p c fact other
example : check_514c960d3cd1_2 "河北省" "唐山市" (fun _ => .yes) .no = .included := by decide
example : check_514c960d3cd1_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_514c960d3cd1_2 "河北省" "唐山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文
第十七条　在准保护区内，应当遵守下列规定：
（一）禁止新建、扩建对水体污染严重的建设项目，改建建设项目不得增加排污量；
（二）禁止直接或者间接排入不符合国家和地方规定标准的废水、污水；
（三）禁止使用剧毒、高毒、高残留农药；
（四）禁止设置易溶性、有毒有害废弃物和危险废物的集中收集和利用处置场所，禁止设置生活垃圾和工业固体废物的填埋处置场所，生活垃圾转运站和工业固体废物暂存场所应当设置防护设施。
排放总量不能保证准保护区内水质符合规定的标准时，所在地人民政府应当组织排污单位削减排污总量。
分项义务 · 「在准保护区内，应当遵守下列规定：」
-/
def check_481b91635ff2_17 := review .obligation 4
theorem rule_481b91635ff2_17 (xs : List Item) :
    check_481b91635ff2_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_481b91635ff2_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_481b91635ff2_17 (List.replicate 4 .yes) = .clear := by decide
example : check_481b91635ff2_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_481b91635ff2_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文
第十八条　在二级保护区内，除适用本条例第十七条规定外，还应当遵守下列规定：
（一）禁止设置排污口；
（二）禁止新建、改建、扩建排放污染物的建设项目，已建成的由县级以上人民政府责令拆除或者关闭；
（三）禁止从事网箱养殖等可能污染饮用水水体的活动；
（四）禁止建设规模化畜禽养殖场、养殖小区；
（五）禁止从事经营性取土和采石、采砂等活动；
（六）禁止建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所以及生活垃圾填埋场；
（七）禁止铺设输送有毒有害物品的管道，铺设生活污水、油类输送管道及贮存设施应当采取防护措施；
（八）严禁使用农药，禁止丢弃农药、农药包装物或者在河道内清洗施药器械；
（九）法律、法规规定的其他禁止行为。
在二级保护区内从事旅游等活动的，应当按照规定采取措施，防止污染水体。
分项义务 · 「在二级保护区内，除适用本条例第十七条规定外，还应当遵守下列规定：」
-/
def check_481b91635ff2_18 := review .obligation 9
theorem rule_481b91635ff2_18 (xs : List Item) :
    check_481b91635ff2_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_481b91635ff2_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_481b91635ff2_18 (List.replicate 9 .yes) = .clear := by decide
example : check_481b91635ff2_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_481b91635ff2_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文
第十九条　在一级保护区内，除适用本条例第十七条、第十八条规定外，还应当遵守下列规定：
（一）禁止新建、改建、扩建与供水设施和保护水源无关的建设项目，已建成的由县级以上人民政府责令拆除或者关闭；
（二）禁止铺设输送污水的管道及输油管道；
（三）禁止其他可能污染饮用水水体的行为。
对一级保护区内的居民，市、县级人民政府应当根据集中式饮用水水源地保护需要，有计划地实施搬迁，妥善安置，并依法给予补偿。保护区划定前已有的农业种植和经济林，应当严格控制化肥、农药等非点源污染，并逐步退出。
分项义务 · 「在一级保护区内，除适用本条例第十七条、第十八条规定外，还应当遵守下列规定：」
-/
def check_481b91635ff2_19 := review .obligation 3
theorem rule_481b91635ff2_19 (xs : List Item) :
    check_481b91635ff2_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_481b91635ff2_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_481b91635ff2_19 (List.replicate 3 .yes) = .clear := by decide
example : check_481b91635ff2_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_481b91635ff2_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文
第二十条　在作为地表水源的水库一级保护区内，除适用本条例第十七条、第十八条、第十九条规定外，还应当遵守下列规定：
（一）禁止组织旅游、野炊、露营、非法捕捞、游泳、垂钓或者其他可能污染水体的活动；
（二）禁止造田、养殖、放牧；
（三）禁止在水体清洗机动车辆；
（四）禁止在水库库区倾倒垃圾或者排放含油污水、生活污水；
（五）禁止与供水设施和保护水源无关的车辆、船舶行驶、停靠、装卸。
分项义务 · 「在作为地表水源的水库一级保护区内，除适用本条例第十七条、第十八条、第十九条规定外，还应当遵守下列规定：」
-/
def check_481b91635ff2_20 := review .obligation 5
theorem rule_481b91635ff2_20 (xs : List Item) :
    check_481b91635ff2_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_481b91635ff2_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_481b91635ff2_20 (List.replicate 5 .yes) = .clear := by decide
example : check_481b91635ff2_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_481b91635ff2_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文
第二十一条　在地下水饮用水水源准保护区内从事地下勘探、兴建地下工程设施等活动的，应当采取防护性措施，防止破坏和污染地下水。
在地下水饮用水水源保护区内，除适用本条例第十七条、第十八条、第十九条和前款规定外，还应当遵守下列规定：
（一）禁止利用渗坑、渗井、裂隙等排放污水和其他有害废弃物；
（二）禁止利用渗坑、渗井、裂隙及废弃矿坑储存石油、天然气、放射性物质、有毒有害化工原料、农药等；
（三）禁止使用不符合农田灌溉水质标准的水进行灌溉；
（四）实行人工回灌地下水时不得污染地下水源。
分项义务 · 「在地下水饮用水水源保护区内，除适用本条例第十七条、第十八条、第十九条和前款规定外，还应当遵守下列规定：」
-/
def check_481b91635ff2_21 := review .obligation 4
theorem rule_481b91635ff2_21 (xs : List Item) :
    check_481b91635ff2_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_481b91635ff2_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_481b91635ff2_21 (List.replicate 4 .yes) = .clear := by decide
example : check_481b91635ff2_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_481b91635ff2_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第五条　市、县级人民政府应当为预防未成年人犯罪工作提供政策支持和经费保障，并履行下列职责：
（一）组织制定实施预防未成年人犯罪工作规划，定期召开专题会议研究部署辖区内预防未成年人犯罪工作；
（二）组织公安、司法行政、教育、民政、文化广电和旅游、市场监督管理、网信、卫生健康等有关部门开展预防未成年人犯罪工作；
（三）建立健全标准引领、专业保障、基层联动、社会协同、公众参与的预防未成年人犯罪工作支持体系，组织协调人民检察院、人民法院、监察委员会和有关人民团体、社会组织共同做好预防未成年人犯罪工作，提高专业化、社会化、智能化水平；
（四）推进实施预防未成年人犯罪相关法律法规，组织对实施情况开展检查、监测评估和考核；
（五）组织开展预防未成年人犯罪宣传教育；
（六）其他预防未成年人犯罪工作职责。
分项义务 · 「市、县级人民政府应当为预防未成年人犯罪工作提供政策支持和经费保障，并履行下列职责：」
-/
def check_81ba530044de_5 := review .obligation 6
theorem rule_81ba530044de_5 (xs : List Item) :
    check_81ba530044de_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_81ba530044de_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_81ba530044de_5 (List.replicate 6 .yes) = .clear := by decide
example : check_81ba530044de_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_81ba530044de_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第六条　乡镇人民政府和街道办事处在预防未成年人犯罪工作中，应当履行下列职责：
（一）建立健全预防未成年人犯罪工作协调制度，整合各方资源，制定重点个案研究和快速处置预案，保障相关经费，做好本辖区内的预防未成年人犯罪工作；
（二）掌握未成年人监护、就学、就业等数据信息，对出现失学、辍学、失业等情况的，及时上报相关部门并给予帮助；
（三）引导和帮助未成年人的父母或者其他监护人对有不良行为、严重不良行为的未成年人进行指导和教育；
（四）组织协调公安、文化广电和旅游、市场监督管理等部门开展校园周边综合治理；
（五）组织协调司法机关以及有关部门做好接受社区矫正或者刑满释放未成年人的安置帮教工作。
分项义务 · 「乡镇人民政府和街道办事处在预防未成年人犯罪工作中，应当履行下列职责：」
-/
def check_81ba530044de_6 := review .obligation 5
theorem rule_81ba530044de_6 (xs : List Item) :
    check_81ba530044de_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_81ba530044de_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_81ba530044de_6 (List.replicate 5 .yes) = .clear := by decide
example : check_81ba530044de_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_81ba530044de_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第七条　村（居）民委员会在预防未成年人犯罪工作中应当履行下列职责：
（一）积极开展有针对性的预防未成年人犯罪宣传教育活动；
（二）掌握本辖区内未成年人的监护、就学、就业等情况；
（三）组织、引导社会组织参与预防未成年人犯罪工作；
（四）对有不良行为、严重不良行为的未成年人，配合其父母或者其他监护人进行指导和教育。
分项义务 · 「村（居）民委员会在预防未成年人犯罪工作中应当履行下列职责：」
-/
def check_81ba530044de_7 := review .obligation 4
theorem rule_81ba530044de_7 (xs : List Item) :
    check_81ba530044de_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_81ba530044de_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_81ba530044de_7 (List.replicate 4 .yes) = .clear := by decide
example : check_81ba530044de_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_81ba530044de_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第十五条　未成年人的父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当依法履行下列职责：
（一）树立优良家风，积极提升自我素质，以自身的良好品德和行为习惯教育影响未成年人，以文明的方式进行家庭教育，不得实施家庭暴力，为未成年人创造良好的家庭环境；
（二）学习家庭教育、法律法规、心理健康等有利于未成年人成长的知识，主动接受家庭教育指导；
（三）与未成年人保持经常性的沟通交流，了解未成年人日常的生活、交友、学习和兴趣爱好等情况，用科学的方法教育和引导未成年人养成积极进取、健康向上的品格和良好的行为习惯；
（四）发现未成年人心理或者行为异常的，及时进行教育、引导和劝诫，特别关注未成年人青春期身心变化，帮助未成年人解决成长过程中遇到的问题；
（五）主动与学校联系和沟通，了解未成年人在校情况，配合学校对未成年人开展的各项教育，支持未成年人参加学校和其他单位组织的预防未成年人犯罪的各种活动；
（六）引导和监督未成年人合理使用手机、电脑等智能终端设备，避免未成年人沉迷网络，教育和引导未成年人收听收看阅读健康向上的影视节目、音像制品、图书、报刊、电子出版物和网络信息，抵制不良信息的侵害；
（七）处理和解决婚姻家庭矛盾时，坚持最有利于未成年人的原则；
（八）其他有利于未成年人成长的监护和教育职责。
分项义务 · 「未成年人的父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当依法履行下列职责：」
-/
def check_81ba530044de_15 := review .obligation 8
theorem rule_81ba530044de_15 (xs : List Item) :
    check_81ba530044de_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_81ba530044de_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_81ba530044de_15 (List.replicate 8 .yes) = .clear := by decide
example : check_81ba530044de_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_81ba530044de_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第十六条　有下列情形之一的，各级人民政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会、残疾人联合会、关心下一代工作委员会、村（居）民委员会、学校和社会组织可以提供家庭教育指导服务：
（一）未成年人的父母或者其他监护人有学习家庭教育知识意愿的；
（二）未成年人有沉迷网络、实施学生欺凌等行为的；
（三）离异或者重组家庭、父母长期分居家庭、收养家庭、留守未成年人家庭、强制戒毒人员家庭、服刑人员家庭、残疾人家庭、曾遭受违法犯罪侵害的未成年人家庭等对家庭教育指导有特殊需求的；
（四）未成年人的父母或者其他监护人侵犯未成年人合法权益的；
（五）未成年人的父母或者其他监护人对未成年人存在失管失教或者监护教育不当的其他情形。
列举情形之一 · 「有下列情形之一的，各级人民政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会、残疾人联合会、关心下一代工作委员会、村（居）民委员会、学校和社会组织可以提供家庭教育指导服务：」
-/
def check_81ba530044de_16 := review .alternative 5
theorem rule_81ba530044de_16 (xs : List Item) :
    check_81ba530044de_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_81ba530044de_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_81ba530044de_16 (List.replicate 5 .no) = .clear := by decide
example : check_81ba530044de_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_81ba530044de_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文
第十七条　学校是预防未成年人犯罪的重要阵地，应当依法履行下列职责：
（一）将预防未成年人犯罪教育纳入日常教育管理工作，制定工作计划，开展道德法治、心理健康、网络安全、青春期健康、防毒禁毒、自我保护、防治学生欺凌等教育教学活动；
（二）建立健全与未成年学生父母或者其他监护人的联系制度，通过家长委员会、家长学校等形式，向未成年学生的父母或者其他监护人传授家庭教育方法和预防未成年人犯罪的相关知识；
（三）建立心理辅导室，配备专职或者兼职心理健康教育教师，为学生提供心理咨询和辅导，可以根据实际情况与专业心理健康机构合作，建立心理健康筛查和早期干预机制，及时预防、发现和解决学生心理、行为异常问题；
（四）聘任从事法治教育的专职或者兼职教师，并可以从司法和执法机关、法学教育和法律服务单位等组织聘请法治副校长、校外法治辅导员。
分项义务 · 「学校是预防未成年人犯罪的重要阵地，应当依法履行下列职责：」
-/
def check_81ba530044de_17 := review .obligation 4
theorem rule_81ba530044de_17 (xs : List Item) :
    check_81ba530044de_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_81ba530044de_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_81ba530044de_17 (List.replicate 4 .yes) = .clear := by decide
example : check_81ba530044de_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_81ba530044de_17 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
