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

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文
第十五条　对严重精神障碍患者负有监护职责的个人或者组织应当履行下列职责：
（一）发现严重精神障碍患者出现危害公共安全、危害他人安全或者有伤害自身行为时，立即采取措施制止并向当地公安部门和村（居）民委员会报告；
（二）督促、协助未住院治疗的严重精神障碍患者按时服药、接受随访或者治疗，为严重精神障碍患者办理入院、出院手续，办理医保、精神残疾等相关证件；
（三）参加严重精神障碍患者护理、自我防护、意外事件预防应对处置能力等培训，协助严重精神障碍患者接受康复治疗、康复训练和职业技能训练；
（四）法律、法规规定的其他责任。
分项义务 · 「对严重精神障碍患者负有监护职责的个人或者组织应当履行下列职责：」
-/
def check_4941c8b91a10_15 := review .obligation 4
theorem rule_4941c8b91a10_15 (xs : List Item) :
    check_4941c8b91a10_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4941c8b91a10_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4941c8b91a10_15 (List.replicate 4 .yes) = .clear := by decide
example : check_4941c8b91a10_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_4941c8b91a10_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文
第六条　县（市、区）人民政府履行下列职责：
（一）制定完善乡村清洁长效机制，加强督促、检查、考核，确保乡村清洁工作有序推进；
（二）统筹规划建设乡村污水处理设施及配套管网，固体废物收集、运输和处置，垃圾无害化处置，乡村卫生厕所等乡村清洁设施，并履行监管职责；
（三）推动技术创新，推广垃圾、污水处理先进技术运用，推广控肥减药、种养结合等循环模式，减少废弃物排放，提高废弃物利用率；
（四）其他有关乡村清洁工作的职责。
分项义务 · 「县（市、区）人民政府履行下列职责：」
-/
def check_7eb5eaa6fd6e_6 := review .obligation 4
theorem rule_7eb5eaa6fd6e_6 (xs : List Item) :
    check_7eb5eaa6fd6e_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7eb5eaa6fd6e_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7eb5eaa6fd6e_6 (List.replicate 4 .yes) = .clear := by decide
example : check_7eb5eaa6fd6e_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_7eb5eaa6fd6e_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文
第八条　乡（镇）人民政府、街道办事处履行下列职责：
（一）制定和组织实施乡村清洁工作计划，建立、落实乡村清洁巡查、监督等制度；
（二）组织实施乡村卫生厕所、垃圾无害化处置和污水收集处理等乡村清洁设施建设，科学设置生活垃圾转运站点，配备收集、清运、处理等设施、设备，并进行维护和管理；
（三）组织开展乡村清洁宣传教育和群众性卫生健康活动；
（四）督促、指导村（居）民委员会和有关单位开展乡村清洁工作，划分乡村清洁责任区，整治乡村面源污染、残垣断壁，规范乡村粪堆、草堆、柴堆等的管理，组织开展村庄绿化美化工作；
（五）组织开展垃圾清扫、分类收集、转运和处理工作；
（六）其他有关乡村清洁工作的职责。
分项义务 · 「乡（镇）人民政府、街道办事处履行下列职责：」
-/
def check_7eb5eaa6fd6e_8 := review .obligation 6
theorem rule_7eb5eaa6fd6e_8 (xs : List Item) :
    check_7eb5eaa6fd6e_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7eb5eaa6fd6e_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7eb5eaa6fd6e_8 (List.replicate 6 .yes) = .clear := by decide
example : check_7eb5eaa6fd6e_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_7eb5eaa6fd6e_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文
第四十三条　列入市人大常委会会议第一次审议的地方性法规案，由有关委员会对其政治性、合法性、必要性、可行性、专业性进行重点审议和研究。
有关委员会提出审议意见的报告应当包括下列内容：
（一）立法必要性；
（二）主要立法依据；
（三）地方性法规草案中主要制度的合法性、合理性和可执行性；
（四）地方性法规草案征求意见情况及主要争议问题；
（五）主要修改建议；
（六）其他需要说明的问题。
分项义务 · 「有关委员会提出审议意见的报告应当包括下列内容：」
-/
def check_79d7e9ae22cb_43 := review .obligation 6
theorem rule_79d7e9ae22cb_43 (xs : List Item) :
    check_79d7e9ae22cb_43 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_79d7e9ae22cb_43 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_79d7e9ae22cb_43 (List.replicate 6 .yes) = .clear := by decide
example : check_79d7e9ae22cb_43 (List.replicate 6 .unknown) = .pending := by decide
example : check_79d7e9ae22cb_43 (List.replicate 5 .no) = .wrongCount := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文
第五条　名城保护委员会履行下列职责：
（一）宣传、贯彻有关法律、法规；
（二）监督名城保护规划和控制性详细规划的具体实施；
（三）研究制定古城保护的相关措施和实施方案，参与重大项目实施的审查；
（四）组织编制、修改完善房屋修缮导则和修缮方案、广告设置导则、业态发展规划和名城保护名录；
（五）指导、协调、督促相关单位对名城的保护、管理和利用工作；
（六）配合相关部门做好名城非物质文化遗产的保护传承和展示；
（七）组织挖掘名城传统文化，开展学术研究、对外宣传和对外交流工作；
（八）县人民政府赋予的其他职责。
分项义务 · 「名城保护委员会履行下列职责：」
-/
def check_0fee583408cd_5 := review .obligation 8
theorem rule_0fee583408cd_5 (xs : List Item) :
    check_0fee583408cd_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0fee583408cd_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0fee583408cd_5 (List.replicate 8 .yes) = .clear := by decide
example : check_0fee583408cd_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_0fee583408cd_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文
第二条　本市行政区域内的养老服务及其扶持保障、监督管理等活动，适用本条例。
本条例所称的养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、康复护理、医疗保健、安宁疗护、精神慰藉、文体娱乐、紧急救援等服务。
地域和事项 · 「本市行政区域内的养老服务及其扶持保障、监督管理等活动，适用本条例。」
-/
def domain_05e5cb713eb2_2 : Domain := ⟨"云南省", "曲靖市", "的养老服务及其扶持保障、监督管理等活动", false⟩
def check_05e5cb713eb2_2 := route domain_05e5cb713eb2_2
theorem rule_05e5cb713eb2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05e5cb713eb2_2 p c fact other = .included ↔ territory domain_05e5cb713eb2_2 p c ∧
    fact domain_05e5cb713eb2_2.subject = .yes ∧ (domain_05e5cb713eb2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05e5cb713eb2_2 p c fact other
example : check_05e5cb713eb2_2 "云南省" "曲靖市" (fun _ => .yes) .no = .included := by decide
example : check_05e5cb713eb2_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05e5cb713eb2_2 "云南省" "曲靖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文
第十八条　城市综合管理行政执法人员有下列情形之一的，应当回避：
（一）执法人员与本案有直接利害关系或者有其他关系，可能影响公正执法的；
（二）当事人认为执法人员与案件有直接利害关系或者有其他关系可能影响公正执法的。
当事人提出回避申请的，城市综合管理部门应当依法审查，但不停止调查或者实施行政处罚。
列举情形之一 · 「城市综合管理行政执法人员有下列情形之一的，应当回避：」
-/
def check_41f9608dc501_18 := review .alternative 2
theorem rule_41f9608dc501_18 (xs : List Item) :
    check_41f9608dc501_18 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_41f9608dc501_18 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_41f9608dc501_18 (List.replicate 2 .no) = .clear := by decide
example : check_41f9608dc501_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_41f9608dc501_18 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文
第二条　本市行政区域内的多元化解纠纷工作和活动，适用本条例。
本条例所称多元化解纠纷，是指通过和解、调解、公证、仲裁、行政裁决、行政复议、诉讼等方式和途径，形成多方参与、协调配合、衔接联动的纠纷化解体系，为当事人提供便捷、高效的化解纠纷服务。
地域和事项 · 「本市行政区域内的多元化解纠纷工作和活动，适用本条例。」
-/
def domain_4a84919ae7a7_2 : Domain := ⟨"云南省", "曲靖市", "的多元化解纠纷工作和活动", false⟩
def check_4a84919ae7a7_2 := route domain_4a84919ae7a7_2
theorem rule_4a84919ae7a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a84919ae7a7_2 p c fact other = .included ↔ territory domain_4a84919ae7a7_2 p c ∧
    fact domain_4a84919ae7a7_2.subject = .yes ∧ (domain_4a84919ae7a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a84919ae7a7_2 p c fact other
example : check_4a84919ae7a7_2 "云南省" "曲靖市" (fun _ => .yes) .no = .included := by decide
example : check_4a84919ae7a7_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a84919ae7a7_2 "云南省" "曲靖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文
第三十六条　有下列情形之一的，行政复议机关按照自愿、合法的原则可以进行调解：
（一）公民、法人或者其他组织对行政机关行使自由裁量权作出的具体行政行为不服申请行政复议的纠纷；
（二）行政赔偿或者行政补偿纠纷。
经调解达成协议的，行政复议机关应当制作行政复议调解书；调解不成或者调解书生效前一方反悔的，行政复议机关应当及时作出行政复议决定。
列举情形之一 · 「有下列情形之一的，行政复议机关按照自愿、合法的原则可以进行调解：」
-/
def check_4a84919ae7a7_36 := review .alternative 2
theorem rule_4a84919ae7a7_36 (xs : List Item) :
    check_4a84919ae7a7_36 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_4a84919ae7a7_36 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_4a84919ae7a7_36 (List.replicate 2 .no) = .clear := by decide
example : check_4a84919ae7a7_36 (List.replicate 2 .unknown) = .pending := by decide
example : check_4a84919ae7a7_36 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文
第七条　市、县（市、区）人民政府有关部门应当依法履行下列职责：
（一）水行政主管部门负责统筹河湖岸线保护管理，组织编制河湖岸线保护和利用规划，做好河湖疏浚清淤、防洪安全、河势稳定、水资源保护、水土保持、水利工程保护管理等工作；
（二）自然资源主管部门负责河湖岸线范围内土地资源、矿产资源的保护、利用和管理，地质灾害防治等工作；
（三）生态环境主管部门负责河湖岸线范围内大气、水、土壤污染防治监管、生态修复等工作；
（四）林业和草原主管部门负责河湖岸线范围内林地、草地、自然保护地、陆生野生动植物等保护管理工作；
（五）住房和城乡建设主管部门负责河湖岸线范围内城镇污（雨）水管网的规划、建设和运行管理；
（六）农业农村主管部门负责河湖岸线范围内畜禽养殖废弃物排放管理以及资源化利用的指导服务、农业面源污染防治等工作，对农村沿河湖建设住宅进行管理；
（七）交通运输主管部门负责河湖岸线范围内公路、铁路跨河湖桥梁以及码头等交通工程的规划、建设监管和管理维护。
发展和改革、工业和信息化、财政、公安、文化和旅游、城市综合管理、能源等部门，按照各自职责做好河湖岸线保护管理工作。
分项义务 · 「市、县（市、区）人民政府有关部门应当依法履行下列职责：」
-/
def check_619024c77c1d_7 := review .obligation 7
theorem rule_619024c77c1d_7 (xs : List Item) :
    check_619024c77c1d_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_619024c77c1d_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_619024c77c1d_7 (List.replicate 7 .yes) = .clear := by decide
example : check_619024c77c1d_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_619024c77c1d_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文
第十七条　河湖岸线控制利用区内禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物，或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（二）弃置、堆放阻碍行洪的物体，种植高秆（杆）农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；
（三）修建围堤、阻水渠道、阻水道路；
（四）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（五）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（六）违反相关规划建设厕所、垃圾池、垃圾站、污水收集池；
（七）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量；
（八）擅自猎捕、采集列入保护名录的野生动植物；
（九）法律、法规禁止的其他行为。
分项禁止 · 「河湖岸线控制利用区内禁止下列行为：」
-/
def check_619024c77c1d_17 := review .prohibition 9
theorem rule_619024c77c1d_17 (xs : List Item) :
    check_619024c77c1d_17 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_619024c77c1d_17 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_619024c77c1d_17 (List.replicate 9 .no) = .clear := by decide
example : check_619024c77c1d_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_619024c77c1d_17 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文
第十七条　红色资源保护责任人应当履行下列职责：
（一）开展日常巡查、保养、维护，依法实施修复、修缮；
（二）采取防火、防盗、防损坏等安全措施；
（三）发现重大隐患、险情，立即采取相应抢救保护措施，并向市、县（市、区）文化和旅游（文物）等部门或者乡（镇）人民政府、街道办事处报告；
（四）配合有关部门进行监督检查、宣传教育；
（五）法律、法规规定的其他职责。
分项义务 · 「红色资源保护责任人应当履行下列职责：」
-/
def check_aa0101900a5b_17 := review .obligation 5
theorem rule_aa0101900a5b_17 (xs : List Item) :
    check_aa0101900a5b_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aa0101900a5b_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aa0101900a5b_17 (List.replicate 5 .yes) = .clear := by decide
example : check_aa0101900a5b_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_aa0101900a5b_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源地的保护和管理工作。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源地的保护和管理工作。」
-/
def domain_d30f74bd1776_2 : Domain := ⟨"云南省", "曲靖市", "集中式饮用水水源地的保护和管理工作", false⟩
def check_d30f74bd1776_2 := route domain_d30f74bd1776_2
theorem rule_d30f74bd1776_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d30f74bd1776_2 p c fact other = .included ↔ territory domain_d30f74bd1776_2 p c ∧
    fact domain_d30f74bd1776_2.subject = .yes ∧ (domain_d30f74bd1776_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d30f74bd1776_2 p c fact other
example : check_d30f74bd1776_2 "云南省" "曲靖市" (fun _ => .yes) .no = .included := by decide
example : check_d30f74bd1776_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d30f74bd1776_2 "云南省" "曲靖市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
