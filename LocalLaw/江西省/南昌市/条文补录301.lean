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

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文
第十一条　有下列情形之一的，市人民代表大会常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整以及本省、本市重点工作；
（二）涉及重要法律、行政法规和本省、本市地方性法规实施；
（三）涉及教育、医疗、社会保障、公共安全和生态环境保护等人民群众切身利益和社会普遍关注的重大问题；
（四）涉及营商环境、数字经济、城市更新、乡村振兴、基层治理和红色资源保护等城市建设管理和经济社会发展的重大问题；
（五）发现特定领域或者相关类别的规范性文件存在共性问题；
（六）其他需要进行专项审查的情形。
备案审查工作机构应当向市人民代表大会常务委员会主任会议（以下简称主任会议）报告专项审查有关情况，并根据主任会议的意见形成处理意见，转交制定机关办理。制定机关应当按照处理意见办理并反馈相关情况。
列举情形之一 · 「有下列情形之一的，市人民代表大会常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_9c1d506c6f19_11 := review .alternative 6
theorem rule_9c1d506c6f19_11 (xs : List Item) :
    check_9c1d506c6f19_11 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9c1d506c6f19_11 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9c1d506c6f19_11 (List.replicate 6 .no) = .clear := by decide
example : check_9c1d506c6f19_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_9c1d506c6f19_11 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文
第二条　本条例适用于本市行政区域内低碳发展促进的相关活动。
地域和事项 · 「本条例适用于本市行政区域内低碳发展促进的相关活动。」
-/
def domain_ee196aaff2f9_2 : Domain := ⟨"江西省", "南昌市", "低碳发展促进的相关活动", false⟩
def check_ee196aaff2f9_2 := route domain_ee196aaff2f9_2
theorem rule_ee196aaff2f9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee196aaff2f9_2 p c fact other = .included ↔ territory domain_ee196aaff2f9_2 p c ∧
    fact domain_ee196aaff2f9_2.subject = .yes ∧ (domain_ee196aaff2f9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee196aaff2f9_2 p c fact other
example : check_ee196aaff2f9_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_ee196aaff2f9_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee196aaff2f9_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_f9e05c0efb2a_2 : Domain := ⟨"江西省", "南昌市", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_f9e05c0efb2a_2 := route domain_f9e05c0efb2a_2
theorem rule_f9e05c0efb2a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9e05c0efb2a_2 p c fact other = .included ↔ territory domain_f9e05c0efb2a_2 p c ∧
    fact domain_f9e05c0efb2a_2.subject = .yes ∧ (domain_f9e05c0efb2a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9e05c0efb2a_2 p c fact other
example : check_f9e05c0efb2a_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_f9e05c0efb2a_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9e05c0efb2a_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文
第二十二条　职工有下列情形之一的，也可以申请提取本人住房公积金：
（一）离休、退休的；
（二）完全或者部分丧失劳动能力，并与单位终止劳动关系未再就业的；
（三）与单位终止劳动关系且户口迁出本市或者户口不在本市的；
（四）出境定居的；
（五）享受城镇居民最低生活保障的；
（六）本人、配偶或者子女因重大疾病造成家庭生活特别困难的；
（七）遇到其他突发事件造成家庭生活特别困难的。
依照前款第一项至第四项规定，提取住房公积金的，应当同时注销职工住房公积金账户。
职工死亡或者被宣告死亡的，其继承人或者受遗赠人可以申请提取职工住房公积金账户内的存储余额；无继承人也无受遗赠人的，职工住房公积金账户内的存储余额纳入住房公积金的增值收益。
列举情形之一 · 「职工有下列情形之一的，也可以申请提取本人住房公积金：」
-/
def check_f9e05c0efb2a_22 := review .alternative 7
theorem rule_f9e05c0efb2a_22 (xs : List Item) :
    check_f9e05c0efb2a_22 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_f9e05c0efb2a_22 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_f9e05c0efb2a_22 (List.replicate 7 .no) = .clear := by decide
example : check_f9e05c0efb2a_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_f9e05c0efb2a_22 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文
第三条　本市行政区域内墙体材料的研究、开发、生产、销售、使用和监督管理，适用本条例。
地域和事项 · 「本市行政区域内墙体材料的研究、开发、生产、销售、使用和监督管理，适用本条例。」
-/
def domain_7bbd16edca40_3 : Domain := ⟨"江西省", "南昌市", "墙体材料的研究、开发、生产、销售、使用和监督管理", false⟩
def check_7bbd16edca40_3 := route domain_7bbd16edca40_3
theorem rule_7bbd16edca40_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7bbd16edca40_3 p c fact other = .included ↔ territory domain_7bbd16edca40_3 p c ∧
    fact domain_7bbd16edca40_3.subject = .yes ∧ (domain_7bbd16edca40_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_7bbd16edca40_3 p c fact other
example : check_7bbd16edca40_3 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_7bbd16edca40_3 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7bbd16edca40_3 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文
第二十九条　养犬人饲养犬只，应当遵守下列规定：
（一）不得影响他人正常生产生活，犬吠影响他人时，应当采取有效措施予以制止；
（二）不得放任、驱使犬只恐吓、伤害他人，不得组织"斗犬"活动；
（三）不得污染环境卫生；
（四）不得在住宅小区的共用区域养犬；
（五）不得虐待、遗弃饲养的犬只；
（六）不得随意抛弃犬只尸体，应当按照有关规定进行无害化处理；
（七）法律、法规的其他规定。
分项义务 · 「养犬人饲养犬只，应当遵守下列规定：」
-/
def check_9646b249413f_29 := review .obligation 7
theorem rule_9646b249413f_29 (xs : List Item) :
    check_9646b249413f_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9646b249413f_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9646b249413f_29 (List.replicate 7 .yes) = .clear := by decide
example : check_9646b249413f_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_9646b249413f_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文
第二条　本市行政区域内历史文化名城的规划、保护、利用和管理，适用本条例。
本条例所称的历史文化名城的保护对象包括历史城区、历史文化街区、历史文化名镇、历史文化名村、历史风貌区、历史建筑、传统村落、文物保护单位、不可移动文物、古树名木、历史地名和非物质文化遗产等。
地域和事项 · 「本市行政区域内历史文化名城的规划、保护、利用和管理，适用本条例。」
-/
def domain_1b54e1fab548_2 : Domain := ⟨"江西省", "南昌市", "历史文化名城的规划、保护、利用和管理", false⟩
def check_1b54e1fab548_2 := route domain_1b54e1fab548_2
theorem rule_1b54e1fab548_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b54e1fab548_2 p c fact other = .included ↔ territory domain_1b54e1fab548_2 p c ∧
    fact domain_1b54e1fab548_2.subject = .yes ∧ (domain_1b54e1fab548_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b54e1fab548_2 p c fact other
example : check_1b54e1fab548_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_1b54e1fab548_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b54e1fab548_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文
第二十七条　街道和公共场所禁止下列行为：
（一）随地吐痰、便溺和乱扔果皮、烟蒂、纸屑、口香糖、塑料袋、快餐盒等废弃物；
（二）乱倒乱扔垃圾、粪便等废弃物或者抛弃动物尸体；
（三）乱倒、乱排放污水；
（四）随地填埋、焚烧垃圾等废弃物；
（五）焚烧、丢撒冥纸。
禁止在公共楼道、屋面堆放物品。
禁止占用街道冲洗机动车辆。
分项禁止 · 「街道和公共场所禁止下列行为：」
-/
def check_839286ba6fc9_27 := review .prohibition 5
theorem rule_839286ba6fc9_27 (xs : List Item) :
    check_839286ba6fc9_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_839286ba6fc9_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_839286ba6fc9_27 (List.replicate 5 .no) = .clear := by decide
example : check_839286ba6fc9_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_839286ba6fc9_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第十八条　运输单位在运输建筑垃圾过程中应当遵守下列规定：
（一）随车携带运输单等证件；
（二）实行分类运输；
（三）按照规定的时间和路线运输；
（四）运输至经许可的建筑垃圾消纳场或者综合利用场地；
（五）保持车辆整洁，密闭装载运输，不得沿途遗撒、泄漏。
分项义务 · 「运输单位在运输建筑垃圾过程中应当遵守下列规定：」
-/
def check_d6e0ab594e11_18 := review .obligation 5
theorem rule_d6e0ab594e11_18 (xs : List Item) :
    check_d6e0ab594e11_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d6e0ab594e11_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d6e0ab594e11_18 (List.replicate 5 .yes) = .clear := by decide
example : check_d6e0ab594e11_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_d6e0ab594e11_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文
第二十五条　建筑垃圾消纳场应当遵守下列规定：
（一）按照规定消纳建筑垃圾，不得消纳工业垃圾、生活垃圾和其他有毒有害垃圾；
（二）设置符合相关标准的围挡以及洗车槽、车辆冲洗设备、沉淀池，保持建筑垃圾消纳场相关设备、设施完好；
（三）保持建筑垃圾消纳场周边环境整洁；
（四）记录进入建筑垃圾消纳场的运输车辆、消纳建筑垃圾数量，定期报告区城市管理主管部门；
（五）出入口道路硬化；
（六）配置专人管理。
分项义务 · 「建筑垃圾消纳场应当遵守下列规定：」
-/
def check_d6e0ab594e11_25 := review .obligation 6
theorem rule_d6e0ab594e11_25 (xs : List Item) :
    check_d6e0ab594e11_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d6e0ab594e11_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d6e0ab594e11_25 (List.replicate 6 .yes) = .clear := by decide
example : check_d6e0ab594e11_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_d6e0ab594e11_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文
第二条　本市行政区域内居家养老服务及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_4883b5fc2504_2 : Domain := ⟨"江西省", "南昌市", "居家养老服务及其监督管理工作", false⟩
def check_4883b5fc2504_2 := route domain_4883b5fc2504_2
theorem rule_4883b5fc2504_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4883b5fc2504_2 p c fact other = .included ↔ territory domain_4883b5fc2504_2 p c ∧
    fact domain_4883b5fc2504_2.subject = .yes ∧ (domain_4883b5fc2504_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4883b5fc2504_2 p c fact other
example : check_4883b5fc2504_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_4883b5fc2504_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4883b5fc2504_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文
第五条　市、县（区）人民政府在居家养老服务中应当履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划；
（二）建立与老年人口增长和经济社会发展水平相适应的居家养老服务财政保障机制；
（三）完善与居家养老服务相关的基本养老保险、基本医疗保险、最低生活保障等社会保障制度，并根据国民经济和社会发展情况，逐步提高老年人的社会保障水平；
（四）将居家养老服务设施建设用地纳入国土空间总体规划，统筹规划和配置居家养老服务设施；
（五）加强对居家养老服务工作的统筹协调，明确各相关部门的职责、任务，完善工作机制，加强监督检查和考核；
（六）培育养老服务产业，完善扶持政策，引导、鼓励、支持企业、社会组织和个人参与居家养老服务；
（七）制定居家养老服务规范、标准，加强养老服务市场监管和养老服务信息化、智能化建设。
开发区、新区管理委员会应当按照市人民政府的要求，做好本辖区居家养老服务工作。
分项义务 · 「市、县（区）人民政府在居家养老服务中应当履行下列职责：」
-/
def check_4883b5fc2504_5 := review .obligation 7
theorem rule_4883b5fc2504_5 (xs : List Item) :
    check_4883b5fc2504_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4883b5fc2504_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4883b5fc2504_5 (List.replicate 7 .yes) = .clear := by decide
example : check_4883b5fc2504_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_4883b5fc2504_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文
第七条　乡（镇）人民政府、街道办事处应当协调和落实辖区内居家养老服务工作，并履行下列职责：
（一）管理居家养老服务设施用房；
（二）落实政府购买服务、经费补贴等扶持政策，协助做好居家养老服务需求评估、服务质量评估等工作；
（三）组织、指导村（居）民委员会、企业、社会组织和个人参与居家养老服务，并协助做好监督管理工作；
（四）开展居家养老服务志愿者登记工作，并配合做好志愿者表彰和回馈工作。
分项义务 · 「乡（镇）人民政府、街道办事处应当协调和落实辖区内居家养老服务工作，并履行下列职责：」
-/
def check_4883b5fc2504_7 := review .obligation 4
theorem rule_4883b5fc2504_7 (xs : List Item) :
    check_4883b5fc2504_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4883b5fc2504_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4883b5fc2504_7 (List.replicate 4 .yes) = .clear := by decide
example : check_4883b5fc2504_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_4883b5fc2504_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文
第二条　在本市行政区域内实施工业节约能源监察，适用本条例。
本条例所称工业节约能源（以下简称节能）监察，是指对从事工业领域能源生产、使用、经营、节能技术服务等相关活动的单位（以下简称被监察单位）执行节能法律、法规、规章和标准的情况进行监督检查，并对违法行为依法处理的行为。
地域和事项 · 「在本市行政区域内实施工业节约能源监察，适用本条例。」
-/
def domain_91690f3dd64b_2 : Domain := ⟨"江西省", "南昌市", "实施工业节约能源监察", false⟩
def check_91690f3dd64b_2 := route domain_91690f3dd64b_2
theorem rule_91690f3dd64b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91690f3dd64b_2 p c fact other = .included ↔ territory domain_91690f3dd64b_2 p c ∧
    fact domain_91690f3dd64b_2.subject = .yes ∧ (domain_91690f3dd64b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91690f3dd64b_2 p c fact other
example : check_91690f3dd64b_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_91690f3dd64b_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91690f3dd64b_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文
第三条　本市行政区域内的工会劳动法律监督，适用本条例。
地域和事项 · 「本市行政区域内的工会劳动法律监督，适用本条例。」
-/
def domain_e02a24ca1f51_3 : Domain := ⟨"江西省", "南昌市", "的工会劳动法律监督", false⟩
def check_e02a24ca1f51_3 := route domain_e02a24ca1f51_3
theorem rule_e02a24ca1f51_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e02a24ca1f51_3 p c fact other = .included ↔ territory domain_e02a24ca1f51_3 p c ∧
    fact domain_e02a24ca1f51_3.subject = .yes ∧ (domain_e02a24ca1f51_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_e02a24ca1f51_3 p c fact other
example : check_e02a24ca1f51_3 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_e02a24ca1f51_3 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e02a24ca1f51_3 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文
第二条　在本市行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本规定。
本规定所称建筑市场活动，是指在建设工程新建、扩建、改建和既有建筑物、构筑物的装修、拆除过程中，建筑市场主体进行发包、承包、中介服务、订立并履行合同等活动。
本规定所称建设工程，是指土木工程、建筑工程、线路管道和设备安装工程、装修工程、城市雕塑公共艺术工程、园林绿化工程。
地域和事项 · 「在本市行政区域内从事建筑市场活动，实施建筑市场监督管理，适用本规定。」
-/
def domain_dd59a274bea0_2 : Domain := ⟨"江西省", "南昌市", "从事建筑市场活动，实施建筑市场监督管理", false⟩
def check_dd59a274bea0_2 := route domain_dd59a274bea0_2
theorem rule_dd59a274bea0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dd59a274bea0_2 p c fact other = .included ↔ territory domain_dd59a274bea0_2 p c ∧
    fact domain_dd59a274bea0_2.subject = .yes ∧ (domain_dd59a274bea0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dd59a274bea0_2 p c fact other
example : check_dd59a274bea0_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_dd59a274bea0_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dd59a274bea0_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为,是指遵守宪法和法律、法规规定,符合社会主义道德要求,践行社会主义核心价值观,维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_ba6bf778f9ca_2 : Domain := ⟨"江西省", "南昌市", "的文明行为促进工作", false⟩
def check_ba6bf778f9ca_2 := route domain_ba6bf778f9ca_2
theorem rule_ba6bf778f9ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba6bf778f9ca_2 p c fact other = .included ↔ territory domain_ba6bf778f9ca_2 p c ∧
    fact domain_ba6bf778f9ca_2.subject = .yes ∧ (domain_ba6bf778f9ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba6bf778f9ca_2 p c fact other
example : check_ba6bf778f9ca_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_ba6bf778f9ca_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba6bf778f9ca_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文
第四条　市、县（区）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
市、县（区）精神文明建设工作机构具体负责文明行为促进的日常工作，履行下列职责：
（一）制定文明行为促进工作相关规划和计划；
（二）指导、协调有关部门开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）定期评估和通报本条例的实施情况；
（五）其他有关文明行为促进工作。
分项义务 · 「市、县（区）精神文明建设工作机构具体负责文明行为促进的日常工作，履行下列职责：」
-/
def check_ba6bf778f9ca_4 := review .obligation 5
theorem rule_ba6bf778f9ca_4 (xs : List Item) :
    check_ba6bf778f9ca_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ba6bf778f9ca_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ba6bf778f9ca_4 (List.replicate 5 .yes) = .clear := by decide
example : check_ba6bf778f9ca_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_ba6bf778f9ca_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文
第二条　本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。
本条例所称水资源，包括地表水和地下水。
地域和事项 · 「本市行政区域内开发、利用、节约、保护和管理水资源，适用本条例。」
-/
def domain_05eb593f5e0d_2 : Domain := ⟨"江西省", "南昌市", "开发、利用、节约、保护和管理水资源", false⟩
def check_05eb593f5e0d_2 := route domain_05eb593f5e0d_2
theorem rule_05eb593f5e0d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05eb593f5e0d_2 p c fact other = .included ↔ territory domain_05eb593f5e0d_2 p c ∧
    fact domain_05eb593f5e0d_2.subject = .yes ∧ (domain_05eb593f5e0d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05eb593f5e0d_2 p c fact other
example : check_05eb593f5e0d_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_05eb593f5e0d_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05eb593f5e0d_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第二条　本市行政区域内的消防工作和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的消防工作和相关应急救援工作，适用本条例。」
-/
def domain_41fd782ea5b0_2 : Domain := ⟨"江西省", "南昌市", "的消防工作和相关应急救援工作", false⟩
def check_41fd782ea5b0_2 := route domain_41fd782ea5b0_2
theorem rule_41fd782ea5b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41fd782ea5b0_2 p c fact other = .included ↔ territory domain_41fd782ea5b0_2 p c ∧
    fact domain_41fd782ea5b0_2.subject = .yes ∧ (domain_41fd782ea5b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41fd782ea5b0_2 p c fact other
example : check_41fd782ea5b0_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_41fd782ea5b0_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41fd782ea5b0_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文
第二十条　机关、团体、企业、事业等单位应当结合实际制定灭火和应急疏散预案。预案应当包括下列内容：
（一）确定灭火行动、通讯联络、疏散引导、安全防护救护等人员分工；
（二）报警和接警处置措施；
（三）扑救初起火灾和应急疏散措施；
（四）通信联络、安全防护救护措施；
（五）法律、法规规定的其他内容。
分项义务 · 「预案应当包括下列内容：」
-/
def check_41fd782ea5b0_20 := review .obligation 5
theorem rule_41fd782ea5b0_20 (xs : List Item) :
    check_41fd782ea5b0_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_41fd782ea5b0_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_41fd782ea5b0_20 (List.replicate 5 .yes) = .clear := by decide
example : check_41fd782ea5b0_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_41fd782ea5b0_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文
第三条　本市行政区域内涉及国家安全事项建设项目的建设、使用及其管理，适用本条例。
地域和事项 · 「本市行政区域内涉及国家安全事项建设项目的建设、使用及其管理，适用本条例。」
-/
def domain_34ea27415a29_3 : Domain := ⟨"江西省", "南昌市", "涉及国家安全事项建设项目的建设、使用及其管理", false⟩
def check_34ea27415a29_3 := route domain_34ea27415a29_3
theorem rule_34ea27415a29_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34ea27415a29_3 p c fact other = .included ↔ territory domain_34ea27415a29_3 p c ∧
    fact domain_34ea27415a29_3.subject = .yes ∧ (domain_34ea27415a29_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_34ea27415a29_3 p c fact other
example : check_34ea27415a29_3 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_34ea27415a29_3 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34ea27415a29_3 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第二条　本市行政区域内燃气发展规划与建设、经营与服务、燃气使用、燃气设施保护、燃气安全与应急处置以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内燃气发展规划与建设、经营与服务、燃气使用、燃气设施保护、燃气安全与应急处置以及相关管理活动，适用本条例。」
-/
def domain_dfc427545f59_2 : Domain := ⟨"江西省", "南昌市", "燃气发展规划与建设、经营与服务、燃气使用、燃气设施保护、燃气安全与应急处置以及相关管理活动", false⟩
def check_dfc427545f59_2 := route domain_dfc427545f59_2
theorem rule_dfc427545f59_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfc427545f59_2 p c fact other = .included ↔ territory domain_dfc427545f59_2 p c ∧
    fact domain_dfc427545f59_2.subject = .yes ∧ (domain_dfc427545f59_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfc427545f59_2 p c fact other
example : check_dfc427545f59_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_dfc427545f59_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfc427545f59_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第十七条　燃气经营企业应当遵守下列规定：
（一）落实企业安全管理制度，确保安全投入比例不少于国家规定的标准；
（二）建立健全燃气质量检测制度，确保供应的燃气质量符合国家标准；
（三）燃气价格和服务项目的收费应当符合价格主管部门的有关规定，并公示其收费标准；
（四）法律、法规的其他规定。
分项义务 · 「燃气经营企业应当遵守下列规定：」
-/
def check_dfc427545f59_17 := review .obligation 4
theorem rule_dfc427545f59_17 (xs : List Item) :
    check_dfc427545f59_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dfc427545f59_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dfc427545f59_17 (List.replicate 4 .yes) = .clear := by decide
example : check_dfc427545f59_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_dfc427545f59_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第十八条　管道燃气经营企业除遵守本条例第十七条规定外，还应当遵守下列规定：
（一）按照燃气发展规划和用户需求，制定中长期发展计划，每年向燃气主管部门报告发展计划和实施情况；
（二）公布管道燃气报装、改装条件，不得拒绝管道燃气覆盖范围内符合用气条件的单位和个人的报装、改装申请；
（三）设立并公布二十四小时用户服务电话，并为用户缴纳、查询燃气收费和其他服务提供便利。
分项义务 · 「管道燃气经营企业除遵守本条例第十七条规定外，还应当遵守下列规定：」
-/
def check_dfc427545f59_18 := review .obligation 3
theorem rule_dfc427545f59_18 (xs : List Item) :
    check_dfc427545f59_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dfc427545f59_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dfc427545f59_18 (List.replicate 3 .yes) = .clear := by decide
example : check_dfc427545f59_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_dfc427545f59_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第十九条　瓶装燃气经营企业除遵守本条例第十七条规定外，还应当遵守下列规定：
（一）对自有气瓶喷涂权属单位标记并按照规定标明专用的识别标识；
（二）建立气瓶管理台账制度，对进出站气瓶实行登记管理；
（三）不得为非自有气瓶或者不符合国家标准的、过期未检测的、报废的气瓶充装燃气；
（四）充装燃气质量符合国家标准，不得给残液量超过标准的气瓶充装燃气。
分项义务 · 「瓶装燃气经营企业除遵守本条例第十七条规定外，还应当遵守下列规定：」
-/
def check_dfc427545f59_19 := review .obligation 4
theorem rule_dfc427545f59_19 (xs : List Item) :
    check_dfc427545f59_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dfc427545f59_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dfc427545f59_19 (List.replicate 4 .yes) = .clear := by decide
example : check_dfc427545f59_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_dfc427545f59_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文
第二十六条　餐饮行业燃气用户应当遵守下列规定：
（一）不得在地下室、人员密集场所的用餐区、城区范围内建筑面积三百平方米以上餐饮场所的厨房等不具备安全条件的场所使用瓶装燃气；
（二）使用瓶装燃气应当与燃气经营企业签订安全供气合同，并留存记载气瓶注册登记代码的购气凭证；
（三）安装燃气气体浓度报警装置，并配备干粉灭火器等消防器材；
（四）定期进行燃气安全检查，并制定燃气安全应急处置方案。
分项义务 · 「餐饮行业燃气用户应当遵守下列规定：」
-/
def check_dfc427545f59_26 := review .obligation 4
theorem rule_dfc427545f59_26 (xs : List Item) :
    check_dfc427545f59_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dfc427545f59_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dfc427545f59_26 (List.replicate 4 .yes) = .clear := by decide
example : check_dfc427545f59_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_dfc427545f59_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文
第二条　本市行政区域内开展爱国卫生工作，适用本条例。
本条例所称爱国卫生工作是指强化公众卫生意识，改善城乡环境卫生，预防和控制疾病，控制并消除危害人类健康因素，提高全民健康水平的群众性、社会性公共卫生活动。
地域和事项 · 「本市行政区域内开展爱国卫生工作，适用本条例。」
-/
def domain_467c592e8ec3_2 : Domain := ⟨"江西省", "南昌市", "开展爱国卫生工作", false⟩
def check_467c592e8ec3_2 := route domain_467c592e8ec3_2
theorem rule_467c592e8ec3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_467c592e8ec3_2 p c fact other = .included ↔ territory domain_467c592e8ec3_2 p c ∧
    fact domain_467c592e8ec3_2.subject = .yes ∧ (domain_467c592e8ec3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_467c592e8ec3_2 p c fact other
example : check_467c592e8ec3_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_467c592e8ec3_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_467c592e8ec3_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第二条　本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动，适用本条例。」
-/
def domain_fc47150c1b83_2 : Domain := ⟨"江西省", "南昌市", "电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动", false⟩
def check_fc47150c1b83_2 := route domain_fc47150c1b83_2
theorem rule_fc47150c1b83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc47150c1b83_2 p c fact other = .included ↔ territory domain_fc47150c1b83_2 p c ∧
    fact domain_fc47150c1b83_2.subject = .yes ∧ (domain_fc47150c1b83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc47150c1b83_2 p c fact other
example : check_fc47150c1b83_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_fc47150c1b83_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc47150c1b83_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第二十四条　驾驶电动自行车，应当遵守下列规定：
（一）保持电动自行车的制动器、反射器、照明灯性能良好；
（二）按照交通信号、交通标志指示通行，服从交通警察的指挥；
（三）在夜间或者遇有雨、雪、雾、霾等低能见度情况时，开启照明灯，减速慢行；
（四）转弯前减速慢行，注意观察，提前示意；设有转向灯的，提前开启；
（五）行经人行横道时，减速行驶；遇行人正在通过人行横道或者横过没有交通信号道路的，予以避让；
（六）在路段上横过机动车道，下车推行，有人行横道或者行人过街设施的，从人行横道或者行人过街设施通过；没有人行横道、没有行人过街设施或者不便使用行人过街设施的，在确认安全后直行通过；
（七）载物高度从地面起不得超过1.5米，宽度左右各不得超出车把0.15米，长度前端不得超出车轮，后端不得超出车身0.3米；
（八）法律、法规规定的其他情形。
分项义务 · 「驾驶电动自行车，应当遵守下列规定：」
-/
def check_fc47150c1b83_24 := review .obligation 8
theorem rule_fc47150c1b83_24 (xs : List Item) :
    check_fc47150c1b83_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fc47150c1b83_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fc47150c1b83_24 (List.replicate 8 .yes) = .clear := by decide
example : check_fc47150c1b83_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_fc47150c1b83_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文
第三十一条　在居民住宅区内使用电动自行车，不得有下列行为：
（一）在建筑物的首层门厅、楼梯间、楼道等共用部位和疏散通道、安全出口、消防车通道等公共区域停放或者充电；
（二）进入载人电梯；
（三）违反用电安全要求，私拉电线和插座为电动自行车充电；
（四）其他违反消防安全规定的行为。
对违反前款规定的行为，物业服务企业和居民有权予以劝阻；对不听劝阻的，可以向消防救援机构、公安派出所或者乡（镇）人民政府、街道办事处等负有消防监督管理职责的部门或者单位报告。消防救援机构、公安派出所或者乡（镇）人民政府、街道办事处接到报告后，应当依法处理。
分项禁止 · 「在居民住宅区内使用电动自行车，不得有下列行为：」
-/
def check_fc47150c1b83_31 := review .prohibition 4
theorem rule_fc47150c1b83_31 (xs : List Item) :
    check_fc47150c1b83_31 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_fc47150c1b83_31 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_fc47150c1b83_31 (List.replicate 4 .no) = .clear := by decide
example : check_fc47150c1b83_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_fc47150c1b83_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第二十条　电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，不得有下列行为：
（一）乘用明示处于停用状态的电梯；
（二）超过电梯额定载重量使用电梯；
（三）倚靠电梯门或者自动扶梯扶手；
（四）在自动扶梯、自动人行道上攀爬、逆行，或者在出入口滞留；
（五）强行开启或者阻挡关闭电梯门；
（六）携带易燃易爆物品或者危险化学品搭乘电梯；
（七）拆除、损坏电梯部件、附属设施或者电梯安全相关的标志、标识；
（八）未采取安全防护、防洒漏措施运送装修材料以及其他易造成电梯损坏的物品；
（九）在电梯轿厢内打闹、蹦跳、吸烟、便溺或者遗撒垃圾；
（十）将电动自行车带入载人电梯；
（十一）携带犬只乘坐载人电梯时未怀抱犬只或者未给犬只佩戴嘴套；
（十二）非紧急状态下使用紧急停止装置；
（十三）其他危及人身安全或者电梯安全运行的行为。
发现乘用人有前款规定行为的，其他乘用人有权进行劝阻；电梯使用管理人应当予以劝阻，不听劝阻的，应当报告有关部门依法处理。
分项禁止 · 「电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，不得有下列行为：」
-/
def check_0b990ed5de5e_20 := review .prohibition 13
theorem rule_0b990ed5de5e_20 (xs : List Item) :
    check_0b990ed5de5e_20 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_0b990ed5de5e_20 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_0b990ed5de5e_20 (List.replicate 13 .no) = .clear := by decide
example : check_0b990ed5de5e_20 (List.replicate 13 .unknown) = .pending := by decide
example : check_0b990ed5de5e_20 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第二十二条　自首次办理使用登记之日起满十五年或者发生一般事故以上的电梯，应当进行安全评估。安全评估后继续使用满五年的，应当再次进行安全评估。
受电梯使用管理人委托实施安全评估的机构应当遵守下列规定：
（一）将设备注册代码、实施时间、实施地点事先告知县（区）人民政府市场监督管理部门；
（二）按照法律、法规和国家安全技术规范，对电梯质量状况、安全性能和能效水平进行全面检查；
（三）在实施过程中发现存在安全隐患的，及时书面告知电梯使用管理人；发现存在严重事故隐患的，立即书面告知电梯使用管理人暂停使用电梯，并向县（区）人民政府市场监督管理部门报告；
（四）评估结束后出具电梯安全评估报告，对出具的评估报告结论负责，并抄送县（区）人民政府市场监督管理部门；
（五）视频记录评估实施过程，并至少保存六年。
分项义务 · 「受电梯使用管理人委托实施安全评估的机构应当遵守下列规定：」
-/
def check_0b990ed5de5e_22 := review .obligation 5
theorem rule_0b990ed5de5e_22 (xs : List Item) :
    check_0b990ed5de5e_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0b990ed5de5e_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0b990ed5de5e_22 (List.replicate 5 .yes) = .clear := by decide
example : check_0b990ed5de5e_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_0b990ed5de5e_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第二十五条　电梯维护保养单位应当履行下列职责：
（一）依法配备质量安全总监和质量安全员，并明确其岗位职责；
（二）按照规定的维护保养项目、方法和周期要求，制定电梯日常维护保养方案，落实安全防护措施；
（三）发现电梯存在安全隐患的，及时书面告知电梯使用管理人，并说明有关情况和提出处理建议；
（四）公布应急救援电话，实行二十四小时值班制度，电梯应急救援责任人员电话应当保持通信畅通；
（五）配合电梯应急处置服务平台的应急指挥调度；
（六）不得故意设置电梯故障或者技术屏障，影响电梯安全正常运行和检验、检测；
（七）法律、法规和国家安全技术规范规定的其他职责。
电梯维护保养单位在本市从事日常维护保养，应当如实将本单位维护保养的电梯基本信息、应急救援责任人员和联系方式、日常维护保养过程记录、故障记录等信息录入电梯应急处置服务平台，并对信息真实性、完整性负责。
分项义务 · 「电梯维护保养单位应当履行下列职责：」
-/
def check_0b990ed5de5e_25 := review .obligation 7
theorem rule_0b990ed5de5e_25 (xs : List Item) :
    check_0b990ed5de5e_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0b990ed5de5e_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0b990ed5de5e_25 (List.replicate 7 .yes) = .clear := by decide
example : check_0b990ed5de5e_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_0b990ed5de5e_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文
第三十三条　电梯检验、检测机构从事电梯检验、检测活动，应当履行下列职责：
（一）在检验、检测中发现存在安全隐患的，及时书面告知电梯使用管理人；发现存在严重事故隐患的，立即书面告知电梯使用管理人暂停使用电梯，并向县（区）人民政府市场监督管理部门报告；
（二）在检验、检测中发现机房、井道、底坑、导轨支架预埋等土建结构发生改变，或者出现渗水、墙体剥落、坍塌等情况，可能影响电梯安全运行的，及时书面告知电梯使用管理人；
（三）配合、协助市场监督管理部门开展监督检查和事故调查工作；
（四）视频记录检验、检测实施过程，并至少保存一年；
（五）法律、法规和国家安全技术规范规定的其他职责。
分项义务 · 「电梯检验、检测机构从事电梯检验、检测活动，应当履行下列职责：」
-/
def check_0b990ed5de5e_33 := review .obligation 5
theorem rule_0b990ed5de5e_33 (xs : List Item) :
    check_0b990ed5de5e_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0b990ed5de5e_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0b990ed5de5e_33 (List.replicate 5 .yes) = .clear := by decide
example : check_0b990ed5de5e_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_0b990ed5de5e_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文
第十二条　荣誉市民有下列情形之一的，原受理部门应当及时提出撤销意见，并报市人民政府外事主管部门，由市人民政府外事主管部门报请市人民政府提出撤销称号的议案：
（一）在申报过程中弄虚作假的；
（二）违背社会公德，影响恶劣的；
（三）损害社会公共利益，影响恶劣的；
（四）被认定为犯罪的；
（五）有其他不宜保持荣誉市民称号情形的。
荣誉市民主动放弃荣誉市民称号的，可以向市人民政府外事主管部门提出申请，市人民政府外事主管部门应当及时报请市人民政府提出终止称号的议案。
列举情形之一 · 「荣誉市民有下列情形之一的，原受理部门应当及时提出撤销意见，并报市人民政府外事主管部门，由市人民政府外事主管部门报请市人民政府提出撤销称号的议案：」
-/
def check_84a2604601ac_12 := review .alternative 5
theorem rule_84a2604601ac_12 (xs : List Item) :
    check_84a2604601ac_12 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_84a2604601ac_12 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_84a2604601ac_12 (List.replicate 5 .no) = .clear := by decide
example : check_84a2604601ac_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_84a2604601ac_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第二条　本市行政区域内轨道交通的规划、建设、运营及其相关的管理活动，适用本条例。
本条例所称轨道交通，是指地铁、轻轨等城市轨道公共客运系统。
地域和事项 · 「本市行政区域内轨道交通的规划、建设、运营及其相关的管理活动，适用本条例。」
-/
def domain_28c96519ed73_2 : Domain := ⟨"江西省", "南昌市", "轨道交通的规划、建设、运营及其相关的管理活动", false⟩
def check_28c96519ed73_2 := route domain_28c96519ed73_2
theorem rule_28c96519ed73_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28c96519ed73_2 p c fact other = .included ↔ territory domain_28c96519ed73_2 p c ∧
    fact domain_28c96519ed73_2.subject = .yes ∧ (domain_28c96519ed73_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28c96519ed73_2 p c fact other
example : check_28c96519ed73_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_28c96519ed73_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28c96519ed73_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文
第三十四条　乘客应当遵守乘客守则，遵守公共秩序和社会公德，文明乘车。在轨道交通设施范围内禁止下列行为：
（一）拦截列车；
（二）强行上下车；
（三）攀爬或者跨越围墙、护栏、护网、闸机；
（四）擅自进入轨道、隧道等禁止进入的区域；
（五）携带易燃、易爆、有毒、有放射性、有腐蚀性以及其他有可能危及人身和财产安全的危险物品乘车；
（六）擅自摆摊设点、停放车辆、堆放杂物、散发宣传品或者从事销售活动；
（七）乞讨、卖艺、收捡废旧物品、揽客拉客；
（八）使用滑轮鞋、滑板乘车；
（九）携带自行车等交通工具或者充气气球乘车；
（十）携带有严重异味、易污损设施的物品、食品乘车；
（十一）携带宠物、畜禽等动物乘车，但军警人员执行公务携带军警犬、盲人携带导盲犬或者肢体重残人携带扶助犬除外；
（十二）在运行的自动扶梯上逆行；
（十三）刻画、涂写，擅自张贴、悬挂物品；
（十四）躺卧、踩踏座椅；
（十五）吸烟、随地吐痰、便溺，乱吐、乱扔果皮纸屑等废弃物；
（十六）违反法律、法规规定的其他行为。
分项禁止 · 「在轨道交通设施范围内禁止下列行为：」
-/
def check_28c96519ed73_34 := review .prohibition 16
theorem rule_28c96519ed73_34 (xs : List Item) :
    check_28c96519ed73_34 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_28c96519ed73_34 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_28c96519ed73_34 (List.replicate 16 .no) = .clear := by decide
example : check_28c96519ed73_34 (List.replicate 16 .unknown) = .pending := by decide
example : check_28c96519ed73_34 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护和相关管理活动。
本条例所称饮用水水源，是指通过输水管网送到用户，且供水人口在一千人以上的地表水水源和地下水水源，包括在用、备用、应急和规划饮用水水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护和相关管理活动。」
-/
def domain_acf80030145a_2 : Domain := ⟨"江西省", "南昌市", "饮用水水源的保护和相关管理活动", false⟩
def check_acf80030145a_2 := route domain_acf80030145a_2
theorem rule_acf80030145a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_acf80030145a_2 p c fact other = .included ↔ territory domain_acf80030145a_2 p c ∧
    fact domain_acf80030145a_2.subject = .yes ∧ (domain_acf80030145a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_acf80030145a_2 p c fact other
example : check_acf80030145a_2 "江西省" "南昌市" (fun _ => .yes) .no = .included := by decide
example : check_acf80030145a_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_acf80030145a_2 "江西省" "南昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第二十三条　饮用水水源二级保护区内除适用本条例第二十二条外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设立装卸垃圾、粪便、油类或者有毒有害物品的码头；
（四）使用农药；
（五）开采砂石、取土；
（六）丢弃或者掩埋动物尸体；
（七）法律、法规禁止的其他行为。
已建成的排放污染物的建设项目，由市或者县（区）人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源二级保护区内除适用本条例第二十二条外，还禁止下列行为：」
-/
def check_acf80030145a_23 := review .prohibition 7
theorem rule_acf80030145a_23 (xs : List Item) :
    check_acf80030145a_23 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_acf80030145a_23 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_acf80030145a_23 (List.replicate 7 .no) = .clear := by decide
example : check_acf80030145a_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_acf80030145a_23 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文
第二十四条　饮用水水源一级保护区内除适用本条例第二十三条外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓、种植、放养畜禽或者其他可能污染饮用水水体的活动；
（三）堆置和存放工业废渣、垃圾、粪便和其他废弃物；
（四）法律、法规禁止的其他行为。
已建成的与供水设施和保护水源无关的建设项目，由市或者县（区）人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源一级保护区内除适用本条例第二十三条外，还禁止下列行为：」
-/
def check_acf80030145a_24 := review .prohibition 4
theorem rule_acf80030145a_24 (xs : List Item) :
    check_acf80030145a_24 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_acf80030145a_24 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_acf80030145a_24 (List.replicate 4 .no) = .clear := by decide
example : check_acf80030145a_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_acf80030145a_24 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
