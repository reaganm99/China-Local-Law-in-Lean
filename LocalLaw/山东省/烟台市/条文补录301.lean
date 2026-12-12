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

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文
第二十九条　经营性公共停车场的经营者或者管理者应当遵守下列规定：
（一）制定并落实经营服务、车辆停放、安全保障、卫生保洁等管理制度和突发事件应急预案；
（二）实行智能化停车管理，动态显示泊位状况，提供电子计费、在线支付等智能化服务，并接入全市智慧停车管理平台，实时上传停车位使用等信息；
（三）确保交通标志、交通标线、停车位标线清晰完整，智能化管理、照明、排水、通风、消防、电动汽车充电等设施正常运行；
（四）维护停车场内环境卫生、车辆停放和通行秩序，协助疏导停车场出入口的交通；
（五）做好停车场安全隐患防范工作，发生火灾、水淹、盗窃以及场内交通事故等情况，应当采取相应紧急措施并及时向有关部门报告；
（六）对车辆停放在场地内发生损坏、物品丢失等情形，积极配合处理；
（七）法律、法规的其他规定。
分项义务 · 「经营性公共停车场的经营者或者管理者应当遵守下列规定：」
-/
def check_1bd7a1e7e2e0_29 := review .obligation 7
theorem rule_1bd7a1e7e2e0_29 (xs : List Item) :
    check_1bd7a1e7e2e0_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1bd7a1e7e2e0_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1bd7a1e7e2e0_29 (List.replicate 7 .yes) = .clear := by decide
example : check_1bd7a1e7e2e0_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_1bd7a1e7e2e0_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文
第三十五条　在公共停车场或者道路停车泊位停放车辆，应当遵守下列规定：
（一）在允许停放的时段停放车辆；
（二）遵守管理规定，服从管理人员指挥，按照交通标志和标线的指示行驶或者停放，不得占用消防车通道、疏散通道、安全出口等；
（三）不得故意损坏停车设施、设备；
（四）按照规定标准缴纳机动车停放服务费；
（五）因突发事件、交通管制、应急抢险等特殊情况需要车辆立即驶离的，应当驶离；
（六）在非充电状态下不得占用充电停车位；
（七）车辆不得装载易燃、易爆、剧毒、放射性或者其他危险物品；
（八）法律、法规规定的其他情形。
分项义务 · 「在公共停车场或者道路停车泊位停放车辆，应当遵守下列规定：」
-/
def check_1bd7a1e7e2e0_35 := review .obligation 8
theorem rule_1bd7a1e7e2e0_35 (xs : List Item) :
    check_1bd7a1e7e2e0_35 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1bd7a1e7e2e0_35 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1bd7a1e7e2e0_35 (List.replicate 8 .yes) = .clear := by decide
example : check_1bd7a1e7e2e0_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_1bd7a1e7e2e0_35 (List.replicate 7 .no) = .wrongCount := by decide

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文
第二条　本市行政区域内的全民阅读促进工作，适用本条例。
地域和事项 · 「本市行政区域内的全民阅读促进工作，适用本条例。」
-/
def domain_0c6c2b6f14c4_2 : Domain := ⟨"山东省", "烟台市", "的全民阅读促进工作", false⟩
def check_0c6c2b6f14c4_2 := route domain_0c6c2b6f14c4_2
theorem rule_0c6c2b6f14c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c6c2b6f14c4_2 p c fact other = .included ↔ territory domain_0c6c2b6f14c4_2 p c ∧
    fact domain_0c6c2b6f14c4_2.subject = .yes ∧ (domain_0c6c2b6f14c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c6c2b6f14c4_2 p c fact other
example : check_0c6c2b6f14c4_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_0c6c2b6f14c4_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c6c2b6f14c4_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第十六条　养犬人应当依法文明养犬，尊重社会公德，遵守公共秩序。
养犬应当遵守下列规定：
（一）不得放任犬只恐吓他人，不得驱使犬只伤害他人；
（二）不得放任犬吠干扰他人正常生活；
（三）不得占用楼道、楼顶、绿地等住宅小区物业共用部位、区域；
（四）不得破坏公共环境卫生；
（五）法律、法规的其他规定。
养犬人不得遗弃犬只。任何人不得虐待犬只。
分项义务 · 「养犬应当遵守下列规定：」
-/
def check_65ac9a69cffc_16 := review .obligation 5
theorem rule_65ac9a69cffc_16 (xs : List Item) :
    check_65ac9a69cffc_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_65ac9a69cffc_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_65ac9a69cffc_16 (List.replicate 5 .yes) = .clear := by decide
example : check_65ac9a69cffc_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_65ac9a69cffc_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第十八条　重点管理区的养犬人携犬出户，应当遵守下列规定：
（一）由完全民事行为能力人束不长于一点五米的犬绳（链）牵领或者将犬只装入犬袋、犬笼；
（二）为允许饲养的大型犬只佩戴嘴罩；
（三）主动避让他人；
（四）即时清除犬粪；
（五）法律、法规的其他规定。
分项义务 · 「重点管理区的养犬人携犬出户，应当遵守下列规定：」
-/
def check_65ac9a69cffc_18 := review .obligation 5
theorem rule_65ac9a69cffc_18 (xs : List Item) :
    check_65ac9a69cffc_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_65ac9a69cffc_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_65ac9a69cffc_18 (List.replicate 5 .yes) = .clear := by decide
example : check_65ac9a69cffc_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_65ac9a69cffc_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文
第二十二条　从事犬只诊疗与经营活动的，应当遵守下列规定：
（一）不得随意将犬只带出经营场所；
（二）对经营的犬只进行免疫接种狂犬病疫苗；
（三）不得干扰他人正常工作和生活，不得污染环境，对干扰他人正常工作和生活的犬吠，应当采取有效措施即时制止；
（四）不得经营列入禁养名录的犬只。
禁止在住宅楼、办公楼从事犬只销售、展览、美容、寄养、训练等经营活动。
分项义务 · 「从事犬只诊疗与经营活动的，应当遵守下列规定：」
-/
def check_65ac9a69cffc_22 := review .obligation 4
theorem rule_65ac9a69cffc_22 (xs : List Item) :
    check_65ac9a69cffc_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_65ac9a69cffc_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_65ac9a69cffc_22 (List.replicate 4 .yes) = .clear := by decide
example : check_65ac9a69cffc_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_65ac9a69cffc_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文
第二条　本条例适用于本市行政区域内的养老服务及其监督管理等活动。
本条例所称的养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本条例适用于本市行政区域内的养老服务及其监督管理等活动。」
-/
def domain_bd1639866ec0_2 : Domain := ⟨"山东省", "烟台市", "的养老服务及其监督管理等活动", false⟩
def check_bd1639866ec0_2 := route domain_bd1639866ec0_2
theorem rule_bd1639866ec0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bd1639866ec0_2 p c fact other = .included ↔ territory domain_bd1639866ec0_2 p c ∧
    fact domain_bd1639866ec0_2.subject = .yes ∧ (domain_bd1639866ec0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bd1639866ec0_2 p c fact other
example : check_bd1639866ec0_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_bd1639866ec0_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bd1639866ec0_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文
第二条　本条例适用于本市行政区域内城市供水、用水和相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水和相关监督管理活动。」
-/
def domain_331ac3496683_2 : Domain := ⟨"山东省", "烟台市", "城市供水、用水和相关监督管理活动", false⟩
def check_331ac3496683_2 := route domain_331ac3496683_2
theorem rule_331ac3496683_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_331ac3496683_2 p c fact other = .included ↔ territory domain_331ac3496683_2 p c ∧
    fact domain_331ac3496683_2.subject = .yes ∧ (domain_331ac3496683_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_331ac3496683_2 p c fact other
example : check_331ac3496683_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_331ac3496683_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_331ac3496683_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文
第二十九条　生产经营单位应当制定本单位的生产安全事故应急救援预案，并履行下列职责：
（一）配备专职或者兼职的应急救援人员；
（二）配备必要的应急救援设备和器材；
（三）对容易发生事故的场所和环节加强监管；
（四）开展应急救援培训，组织从业人员按照应急救援预案进行演练；
（五）法律、法规规定的其他职责。
高危生产经营单位和人员密集场所经营单位的应急救援预案，应当依法向社会公布，并报送负有安全生产监督管理职责的部门备案。
分项义务 · 「生产经营单位应当制定本单位的生产安全事故应急救援预案，并履行下列职责：」
-/
def check_a3518b1c0700_29 := review .obligation 5
theorem rule_a3518b1c0700_29 (xs : List Item) :
    check_a3518b1c0700_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a3518b1c0700_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a3518b1c0700_29 (List.replicate 5 .yes) = .clear := by decide
example : check_a3518b1c0700_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_a3518b1c0700_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《烟台市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
原文
第四条　从事客运出租汽车服务的驾驶员应当取得客运出租汽车驾驶员从业资格。申请参加客运出租汽车驾驶员从业资格考试的，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证，并具有三年以上驾驶经历；
（二）无暴力犯罪记录，无交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录，最近连续三个记分周期内没有记满十二分记录；
（三）年龄不超过六十五周岁；
（四）法律、法规规定的其他条件。
通过客运出租汽车驾驶员从业资格考试的，可以同时申领《巡游出租汽车驾驶员证》和《网络预约出租汽车驾驶员证》。
客运出租汽车驾驶员不再符合第一款规定条件的，许可机关应当依法注销并收回客运出租汽车驾驶员从业资格证件；无法收回的，由许可机关公告作废。
分项义务 · 「申请参加客运出租汽车驾驶员从业资格考试的，应当符合下列条件：」
-/
def check_d84e3e4c5e29_4 := review .obligation 4
theorem rule_d84e3e4c5e29_4 (xs : List Item) :
    check_d84e3e4c5e29_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d84e3e4c5e29_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d84e3e4c5e29_4 (List.replicate 4 .yes) = .clear := by decide
example : check_d84e3e4c5e29_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_d84e3e4c5e29_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文
第二条　本市行政区域内的山体保护以及其他相关活动，适用本条例。
本条例所称山体保护，是指对山体的地质地貌、生态系统、自然景观、人文遗迹等方面的保护。
地域和事项 · 「本市行政区域内的山体保护以及其他相关活动，适用本条例。」
-/
def domain_7fc810291c8b_2 : Domain := ⟨"山东省", "烟台市", "的山体保护以及其他相关活动", false⟩
def check_7fc810291c8b_2 := route domain_7fc810291c8b_2
theorem rule_7fc810291c8b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7fc810291c8b_2 p c fact other = .included ↔ territory domain_7fc810291c8b_2 p c ∧
    fact domain_7fc810291c8b_2.subject = .yes ∧ (domain_7fc810291c8b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7fc810291c8b_2 p c fact other
example : check_7fc810291c8b_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_7fc810291c8b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7fc810291c8b_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文
第十七条　在重点保护名录山体保护控制线内，除依法批准的公共服务设施、公共基础设施和特殊用途设施外，不得进行与山体保护无关的生产和开发建设活动。禁止下列行为：
（一）开山采石、探矿采矿；
（二）挖砂、取土；
（三）修坟立碑或者建设经营性墓地；
（四）对既有建筑物、构筑物进行改建、扩建；
（五）建设工业固体废物集中贮存、处置的设施、场所；
（六）毁林开荒、乱砍滥伐林木；
（七）乱搭乱建建筑物、构筑物；
（八）倾倒、堆放生活垃圾或者建筑垃圾；
（九）倾倒、堆放、填埋工业固体废物和危险废物；
（十）法律、法规规定的其他侵占、破坏山体的行为。
在重点保护名录山体保护控制线内，属于风景名胜区、自然保护区、森林公园、湿地公园、地质公园、国有林场、饮用水水源保护区等有相关法律法规作出更为严格的保护规定的，从其规定。
分项禁止 · 「禁止下列行为：」
-/
def check_7fc810291c8b_17 := review .prohibition 10
theorem rule_7fc810291c8b_17 (xs : List Item) :
    check_7fc810291c8b_17 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_7fc810291c8b_17 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_7fc810291c8b_17 (List.replicate 10 .no) = .clear := by decide
example : check_7fc810291c8b_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_7fc810291c8b_17 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文
第十九条　有下列情形之一的，房屋使用安全责任人应当委托依法设立的房屋安全鉴定机构进行房屋安全鉴定：
（一）超过房屋设计使用年限，需要继续使用的；
（二）房屋基础、墙体或者其他承重结构出现下沉、倾斜、裂缝、变形等安全隐患情形的；
（三）遭受地面沉陷、地震、台风、洪涝等重大自然灾害损坏，或者因火灾、爆炸等事故造成一定区域内房屋受损，需要继续使用的；
（四）房屋围护结构、房屋外装饰物、外挂物等附属设施、建筑幕墙或者外墙外保温系统出现异常变形、脱落、爆裂等安全隐患，可能危及公共安全的；
（五）其他依法应当进行房屋安全鉴定的。
属于前款第三项情形的，可以由房屋所在地的乡镇人民政府、街道办事处委托。
学校、医院、体育场馆、商场、车（港）站等公共建筑使用年限达到设计使用年限三分之二时，应当委托安全鉴定。超过设计使用年限继续使用的公共建筑，应当至少每五年委托一次房屋安全鉴定。
本条例所称房屋安全鉴定机构，是指具有相应资质等级的勘察设计单位；需要进行检测的，应当由具有相应资质的建设工程质量检测机构实施。
列举情形之一 · 「有下列情形之一的，房屋使用安全责任人应当委托依法设立的房屋安全鉴定机构进行房屋安全鉴定：」
-/
def check_07aa9b60418a_19 := review .alternative 5
theorem rule_07aa9b60418a_19 (xs : List Item) :
    check_07aa9b60418a_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_07aa9b60418a_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_07aa9b60418a_19 (List.replicate 5 .no) = .clear := by decide
example : check_07aa9b60418a_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_07aa9b60418a_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_b4325cb4e769_2 : Domain := ⟨"山东省", "烟台市", "文明行为促进工作", false⟩
def check_b4325cb4e769_2 := route domain_b4325cb4e769_2
theorem rule_b4325cb4e769_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b4325cb4e769_2 p c fact other = .included ↔ territory domain_b4325cb4e769_2 p c ∧
    fact domain_b4325cb4e769_2.subject = .yes ∧ (domain_b4325cb4e769_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b4325cb4e769_2 p c fact other
example : check_b4325cb4e769_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_b4325cb4e769_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b4325cb4e769_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文
第二条　本市行政区域内促进民营经济发展工作，适用本条例。
地域和事项 · 「本市行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_e5b0635233d0_2 : Domain := ⟨"山东省", "烟台市", "促进民营经济发展工作", false⟩
def check_e5b0635233d0_2 := route domain_e5b0635233d0_2
theorem rule_e5b0635233d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5b0635233d0_2 p c fact other = .included ↔ territory domain_e5b0635233d0_2 p c ∧
    fact domain_e5b0635233d0_2.subject = .yes ∧ (domain_e5b0635233d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5b0635233d0_2 p c fact other
example : check_e5b0635233d0_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_e5b0635233d0_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5b0635233d0_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文
第三十条　计划连续停泊三十天以上的客运船舶，应当与所停靠码头、泊位的管理人签订安全管理协议，并向海事管理机构报告，海事管理机构应当对船舶、人员、保障方案等进行核实，必要时进行现场核查。
上述船舶在停泊期间船员值班应当满足下列要求：
（一）五百总吨以上或者七百五十千瓦以上的，应当至少由一名驾驶员、一名值班水手、一名轮机员和一名值班机工值班；
（二）一百总吨以上不足五百总吨的或者二百二十千瓦以上不足七百五十千瓦的，应当至少由一名驾驶员、一名值班水手和一名轮机员值班；
（三）不足一百总吨或者二百二十千瓦的，应当至少由一名持有适任证书的船员值班。
在避风条件良好的港口，采用集中方式进行停靠的船舶，可以由航运公司制定停泊期间安全保障方案，经海事管理机构评估后，满足安全靠泊条件的，按照方案安排适任的船员值班。
分项义务 · 「上述船舶在停泊期间船员值班应当满足下列要求：」
-/
def check_f8f28f0c95a6_30 := review .obligation 3
theorem rule_f8f28f0c95a6_30 (xs : List Item) :
    check_f8f28f0c95a6_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f8f28f0c95a6_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f8f28f0c95a6_30 (List.replicate 3 .yes) = .clear := by decide
example : check_f8f28f0c95a6_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_f8f28f0c95a6_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文
第三十一条　搭乘滚装客船的车辆以及司机、乘客应当遵守下列规定：
（一）车辆应当将所载货物绑扎牢固，进入船舱指定位置，在船舶航行期间关闭发动机、电源并处于制动状态；
（二）司机在船舶航行期间不得留在车内，不得在装货处所和装车处所随意走动、停留；
（三）乘客在上下船、船舶航行过程中不得留在车内，不得在装货处所和装车处所随意走动、停留。
旅客列车、救护车、押运车、冷藏车、活鲜运输车辆等特殊车辆除外。
分项义务 · 「搭乘滚装客船的车辆以及司机、乘客应当遵守下列规定：」
-/
def check_f8f28f0c95a6_31 := review .obligation 3
theorem rule_f8f28f0c95a6_31 (xs : List Item) :
    check_f8f28f0c95a6_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f8f28f0c95a6_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f8f28f0c95a6_31 (List.replicate 3 .yes) = .clear := by decide
example : check_f8f28f0c95a6_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_f8f28f0c95a6_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文
第二条　本市行政区域内海岸带的保护、管理以及其他相关活动，适用本条例。
本条例所称海岸带,是指海洋与陆地的交汇地带，包括海岸线向陆地侧延伸的滨海陆地和向海洋侧延伸的近岸海域。
海岸带的具体范围由市人民政府划定并向社会公布。
地域和事项 · 「本市行政区域内海岸带的保护、管理以及其他相关活动，适用本条例。」
-/
def domain_3b89890049c7_2 : Domain := ⟨"山东省", "烟台市", "海岸带的保护、管理以及其他相关活动", false⟩
def check_3b89890049c7_2 := route domain_3b89890049c7_2
theorem rule_3b89890049c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b89890049c7_2 p c fact other = .included ↔ territory domain_3b89890049c7_2 p c ∧
    fact domain_3b89890049c7_2.subject = .yes ∧ (domain_3b89890049c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b89890049c7_2 p c fact other
example : check_3b89890049c7_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_3b89890049c7_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b89890049c7_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文
第二条　本条例适用于本市行政区域内海洋牧场的规划建设、开发运营、生态保护和监督管理等相关活动。
本条例所称海洋牧场，是指在特定海域，通过人工鱼礁、增殖放流、生态养殖等措施，构建或者修复海洋生物繁殖、生长、索饵或者避敌所需场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式。
本条例所称人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，在自然海域中设置的人工构筑物。
地域和事项 · 「本条例适用于本市行政区域内海洋牧场的规划建设、开发运营、生态保护和监督管理等相关活动。」
-/
def domain_2775d25e9fc9_2 : Domain := ⟨"山东省", "烟台市", "海洋牧场的规划建设、开发运营、生态保护和监督管理等相关活动", false⟩
def check_2775d25e9fc9_2 := route domain_2775d25e9fc9_2
theorem rule_2775d25e9fc9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2775d25e9fc9_2 p c fact other = .included ↔ territory domain_2775d25e9fc9_2 p c ∧
    fact domain_2775d25e9fc9_2.subject = .yes ∧ (domain_2775d25e9fc9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2775d25e9fc9_2 p c fact other
example : check_2775d25e9fc9_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_2775d25e9fc9_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2775d25e9fc9_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文
第十三条　海洋牧场平台经营人应当遵守下列规定：
（一）配备符合标准的船舶自动识别终端，正确显示号灯、号型；
（二）保持进出通道畅通，配备与其规模相适应的救生、消防、通信、定位、视频监控以及防漏电、防雷击等安全设施，且保持完好状态；
（三）建立日常维护保养、安全生产培训等制度，制定岗位安全操作规程，完善安全营运档案，定期排查安全隐患；
（四）在显著位置悬挂或者张贴安全须知、警示标牌，设置并适时开启夜间和大风、大雾、大浪等恶劣气象条件警示信号；
（五）配备垃圾分类回收设备设施，及时清理打捞平台周边垃圾，禁止海洋牧场平台向海洋排放固体垃圾、生活污水、含油污水以及其他污染物；
（六）法律、法规规定的其他要求。
分项义务 · 「海洋牧场平台经营人应当遵守下列规定：」
-/
def check_2775d25e9fc9_13 := review .obligation 6
theorem rule_2775d25e9fc9_13 (xs : List Item) :
    check_2775d25e9fc9_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2775d25e9fc9_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2775d25e9fc9_13 (List.replicate 6 .yes) = .clear := by decide
example : check_2775d25e9fc9_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_2775d25e9fc9_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文
第十四条　利用海洋牧场平台从事休闲活动除遵守本条例第十三条规定外，还应当遵守下列规定：
（一）配备掌握救生、消防、通信、避碰等专业技能的人员，且符合最低安全配员要求；
（二）经营活动时保持人员值守瞭望；
（三）建立临时登乘人员登离台账；
（四）实际承载人数不得超过船舶检验机构核定人数；
（五）法律、法规规定的其他要求。
分项义务 · 「利用海洋牧场平台从事休闲活动除遵守本条例第十三条规定外，还应当遵守下列规定：」
-/
def check_2775d25e9fc9_14 := review .obligation 5
theorem rule_2775d25e9fc9_14 (xs : List Item) :
    check_2775d25e9fc9_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2775d25e9fc9_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2775d25e9fc9_14 (List.replicate 5 .yes) = .clear := by decide
example : check_2775d25e9fc9_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_2775d25e9fc9_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文
第二条　本条例适用于本市行政区域内海绵城市的建设和管理活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，综合采用渗、滞、蓄、净、用、排等技术措施，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，最大限度地减少城市开发建设行为对原有自然水文特征和生态环境造成的破坏，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的建设和管理活动。」
-/
def domain_dc5d019adc77_2 : Domain := ⟨"山东省", "烟台市", "海绵城市的建设和管理活动", false⟩
def check_dc5d019adc77_2 := route domain_dc5d019adc77_2
theorem rule_dc5d019adc77_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dc5d019adc77_2 p c fact other = .included ↔ territory domain_dc5d019adc77_2 p c ∧
    fact domain_dc5d019adc77_2.subject = .yes ∧ (domain_dc5d019adc77_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dc5d019adc77_2 p c fact other
example : check_dc5d019adc77_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_dc5d019adc77_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dc5d019adc77_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662
原文
第二条　本市行政区域内燃放烟花爆竹及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内燃放烟花爆竹及其监督管理活动，适用本条例。」
-/
def domain_06939bf37118_2 : Domain := ⟨"山东省", "烟台市", "燃放烟花爆竹及其监督管理活动", false⟩
def check_06939bf37118_2 := route domain_06939bf37118_2
theorem rule_06939bf37118_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_06939bf37118_2 p c fact other = .included ↔ territory domain_06939bf37118_2 p c ∧
    fact domain_06939bf37118_2.subject = .yes ∧ (domain_06939bf37118_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_06939bf37118_2 p c fact other
example : check_06939bf37118_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_06939bf37118_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_06939bf37118_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文
第二条　本市行政区域内的科技创新促进活动，适用本条例。
地域和事项 · 「本市行政区域内的科技创新促进活动，适用本条例。」
-/
def domain_fe5095ff7cc8_2 : Domain := ⟨"山东省", "烟台市", "的科技创新促进活动", false⟩
def check_fe5095ff7cc8_2 := route domain_fe5095ff7cc8_2
theorem rule_fe5095ff7cc8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe5095ff7cc8_2 p c fact other = .included ↔ territory domain_fe5095ff7cc8_2 p c ∧
    fact domain_fe5095ff7cc8_2.subject = .yes ∧ (domain_fe5095ff7cc8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe5095ff7cc8_2 p c fact other
example : check_fe5095ff7cc8_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_fe5095ff7cc8_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe5095ff7cc8_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文
第二条　本市行政区域内节约用水及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内节约用水及其监督管理活动，适用本条例。」
-/
def domain_6401d47f0ce9_2 : Domain := ⟨"山东省", "烟台市", "节约用水及其监督管理活动", false⟩
def check_6401d47f0ce9_2 := route domain_6401d47f0ce9_2
theorem rule_6401d47f0ce9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6401d47f0ce9_2 p c fact other = .included ↔ territory domain_6401d47f0ce9_2 p c ∧
    fact domain_6401d47f0ce9_2.subject = .yes ∧ (domain_6401d47f0ce9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6401d47f0ce9_2 p c fact other
example : check_6401d47f0ce9_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_6401d47f0ce9_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6401d47f0ce9_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文
第十三条　饮用水水源二级保护区内禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（四）设置油库、危险化学品仓库以及有毒有害废弃物贮存、堆放场所；
（五）设置畜禽养殖场；
（六）未采取污染防治措施从事水产养殖、水上训练、旅游等活动；
（七）设置旅游码头、旅游娱乐设施以及餐饮服务项目；
（八）在水库、河道等采石、采砂、取土、弃置砂石；
（九）未经批准擅自取水或者未依照取水许可取水；
（十）销售剧毒、高毒农药；
（十一）毁坏护岸林、水源涵养林、水源保护植被；
（十二）法律、法规规定的其他禁止行为。
已建成的排放污染物的建设项目，由市、区（市）人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源二级保护区内禁止下列行为：」
-/
def check_d9ce413369ea_13 := review .prohibition 12
theorem rule_d9ce413369ea_13 (xs : List Item) :
    check_d9ce413369ea_13 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_d9ce413369ea_13 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_d9ce413369ea_13 (List.replicate 12 .no) = .clear := by decide
example : check_d9ce413369ea_13 (List.replicate 12 .unknown) = .pending := by decide
example : check_d9ce413369ea_13 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文
第十四条　饮用水水源一级保护区内除禁止本条例第十三条规定的行为外，还应当禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）水产养殖、畜禽养殖；
（三）游泳、垂钓、水上训练、旅游或者其他可能污染饮用水水体的活动；
（四）法律、法规规定的其他禁止行为。
已建成的与供水设施和保护水源无关的建设项目，由市、区（市）人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源一级保护区内除禁止本条例第十三条规定的行为外，还应当禁止下列行为：」
-/
def check_d9ce413369ea_14 := review .prohibition 4
theorem rule_d9ce413369ea_14 (xs : List Item) :
    check_d9ce413369ea_14 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d9ce413369ea_14 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d9ce413369ea_14 (List.replicate 4 .no) = .clear := by decide
example : check_d9ce413369ea_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_d9ce413369ea_14 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文
第二条　本条例适用于本市行政区域内烟台葡萄酒产区保护及相关管理活动。
本条例所称的烟台葡萄酒产区，是指烟台葡萄酒地理标志产品国家标准确定的保护范围，与本市行政区域相同。
本条例所称的烟台葡萄酒，是指采用产自烟台葡萄酒产区并符合特定标准的新鲜葡萄为原料，在产区内经特定工艺发酵酿制或者蒸馏而成，并获得国家地理标志产品专用标志的葡萄酒。
前款规定的特定标准、特定工艺，按照烟台葡萄酒地理标志产品国家标准确定。
地域和事项 · 「本条例适用于本市行政区域内烟台葡萄酒产区保护及相关管理活动。」
-/
def domain_20a4169b798d_2 : Domain := ⟨"山东省", "烟台市", "烟台葡萄酒产区保护及相关管理活动", false⟩
def check_20a4169b798d_2 := route domain_20a4169b798d_2
theorem rule_20a4169b798d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20a4169b798d_2 p c fact other = .included ↔ territory domain_20a4169b798d_2 p c ∧
    fact domain_20a4169b798d_2.subject = .yes ∧ (domain_20a4169b798d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20a4169b798d_2 p c fact other
example : check_20a4169b798d_2 "山东省" "烟台市" (fun _ => .yes) .no = .included := by decide
example : check_20a4169b798d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20a4169b798d_2 "山东省" "烟台市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文
第二十一条　取得烟台葡萄酒地理标志产品专用标志、烟台葡萄酒地理标志证明商标使用权的生产者，应当遵守下列规定：
（一）规范、完整地使用烟台葡萄酒地理标志产品专用标志、证明商标；
（二）按照烟台葡萄酒地理标志产品专用标志核准公告和证明商标准用证中所列产品的品种使用；
（三）使用产区外的酿酒葡萄生产的葡萄酒，或者在产区外的分厂、联营厂和灌装厂生产的葡萄酒，不得使用烟台葡萄酒地理标志产品专用标志、证明商标；
（四）不得转让、出租、出借或者买卖烟台葡萄酒地理标志产品专用标志、证明商标；
（五）不得改变烟台葡萄酒地理标志产品专用标志、证明商标的表述方式、标识、字体、图案或者颜色。
分项义务 · 「取得烟台葡萄酒地理标志产品专用标志、烟台葡萄酒地理标志证明商标使用权的生产者，应当遵守下列规定：」
-/
def check_20a4169b798d_21 := review .obligation 5
theorem rule_20a4169b798d_21 (xs : List Item) :
    check_20a4169b798d_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_20a4169b798d_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_20a4169b798d_21 (List.replicate 5 .yes) = .clear := by decide
example : check_20a4169b798d_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_20a4169b798d_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文
第二十二条　未取得烟台葡萄酒地理标志产品专用标志、烟台葡萄酒地理标志证明商标使用权的单位和个人，不得从事下列行为：
（一）在葡萄酒产品上使用的标识、文字，与烟台葡萄酒地理标志产品专用标志、证明商标相同或者近似，导致混淆的；
（二）在葡萄酒产品上将与烟台葡萄酒地理标志产品专用标志、证明商标相同或者近似的标识作为商品名称或者商品装潢使用，引人误解的；
（三）广告、宣传所用文字、图案、名称等仿冒烟台葡萄酒地理标志产品专用标志、证明商标的；
（四）其他侵犯烟台葡萄酒知识产权的行为。
分项禁止 · 「未取得烟台葡萄酒地理标志产品专用标志、烟台葡萄酒地理标志证明商标使用权的单位和个人，不得从事下列行为：」
-/
def check_20a4169b798d_22 := review .prohibition 4
theorem rule_20a4169b798d_22 (xs : List Item) :
    check_20a4169b798d_22 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_20a4169b798d_22 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_20a4169b798d_22 (List.replicate 4 .no) = .clear := by decide
example : check_20a4169b798d_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_20a4169b798d_22 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
