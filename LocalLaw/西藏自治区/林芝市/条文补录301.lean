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

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文
第二十一条　承租人、实际居住人应当遵守下列规定：
（一）向出租人提供合法有效身份证明；
（二）非本市户籍的，按照有关规定及时办理流动人口居住登记；
（三）不得留宿无合法有效身份证明的人员；
（四）遵守与出租房安全管理相关规范，不得影响他人正常生活；
（五）发现治安安全隐患或者其他承租人、实际居住人涉嫌利用出租房进行违法犯罪活动的，应当立即报告公安机关；
（六）法律、法规的其他规定。
分项义务 · 「承租人、实际居住人应当遵守下列规定：」
-/
def check_f4fe4f2bf951_21 := review .obligation 6
theorem rule_f4fe4f2bf951_21 (xs : List Item) :
    check_f4fe4f2bf951_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f4fe4f2bf951_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f4fe4f2bf951_21 (List.replicate 6 .yes) = .clear := by decide
example : check_f4fe4f2bf951_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_f4fe4f2bf951_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第十一条　市容和环境卫生主管部门应当履行下列职责：
（一）编制本行政区域内市容和环境卫生专项规划；
（二）编制本行政区域内市容和环境卫生质量标准和城市容貌标准；
（三）编制城市道路和公共区域清扫、保洁以及生活垃圾收集、运输、处理等环境卫生作业规范；
（四）编制突发事件、重大自然灾害垃圾处理应急预案；
（五）组织落实、监督检查本行政区域内的市容和环境卫生管理工作；
（六）开展市容和环境卫生管理相关法律、法规、规章、政策和科学知识的宣传教育工作；
（七）法律法规规定的其他职责。
专项规划、相关标准应当面向社会公众征求意见，报同级人民政府审批后公布实施，并接受社会监督。
分项义务 · 「市容和环境卫生主管部门应当履行下列职责：」
-/
def check_c6fdfacb15a4_11 := review .obligation 7
theorem rule_c6fdfacb15a4_11 (xs : List Item) :
    check_c6fdfacb15a4_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c6fdfacb15a4_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c6fdfacb15a4_11 (List.replicate 7 .yes) = .clear := by decide
example : check_c6fdfacb15a4_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_c6fdfacb15a4_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第十四条　市容和环境卫生责任区的责任人应当履行下列义务：
（一）保持市容和环境卫生整洁；
（二）保持市容和环境卫生设施整洁、完好；
（三）法律法规规定的其他义务。
分项义务 · 「市容和环境卫生责任区的责任人应当履行下列义务：」
-/
def check_c6fdfacb15a4_14 := review .obligation 3
theorem rule_c6fdfacb15a4_14 (xs : List Item) :
    check_c6fdfacb15a4_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c6fdfacb15a4_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c6fdfacb15a4_14 (List.replicate 3 .yes) = .clear := by decide
example : check_c6fdfacb15a4_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_c6fdfacb15a4_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第二十二条　任何单位和个人都应当保护照明亮化设施，不得实施下列行为：
（一）在照明亮化设施上刻划、涂污，张贴、悬挂广告、宣传品，架设线缆，接用电源或者安装其他设施；
（二）在照明亮化设施安全范围内搭设炉灶或者使用明火；
（三）在照明亮化设施杆塔基础或者地下管线安全地带堆放杂物、挖掘取土、倾倒腐蚀性废液（渣）；
（四）未经批准迁移、拆除、改动照明亮化设施；
（五）盗窃照明亮化设施；
（六）其他可能影响照明亮化设施正常运行的行为。
分项禁止 · 「任何单位和个人都应当保护照明亮化设施，不得实施下列行为：」
-/
def check_c6fdfacb15a4_22 := review .prohibition 6
theorem rule_c6fdfacb15a4_22 (xs : List Item) :
    check_c6fdfacb15a4_22 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_c6fdfacb15a4_22 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_c6fdfacb15a4_22 (List.replicate 6 .no) = .clear := by decide
example : check_c6fdfacb15a4_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_c6fdfacb15a4_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文
第二十八条　在城市建成区和建成区以外其他实行城市化管理的区域内，禁止下列行为：
（一） 流散、放养、拴养牛、羊、猪、鸡等家畜家禽；
（二） 从事家畜家禽经营性养殖活动；
（三） 在城市道路、公共场所屠宰牲畜。
因教学、科研以及其他特殊需要饲养的除外。
分项禁止 · 「在城市建成区和建成区以外其他实行城市化管理的区域内，禁止下列行为：」
-/
def check_c6fdfacb15a4_28 := review .prohibition 3
theorem rule_c6fdfacb15a4_28 (xs : List Item) :
    check_c6fdfacb15a4_28 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_c6fdfacb15a4_28 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_c6fdfacb15a4_28 (List.replicate 3 .no) = .clear := by decide
example : check_c6fdfacb15a4_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_c6fdfacb15a4_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文
第二条　本市行政区域内民宿的促进发展、规范经营及监督管理等活动，适用本条例。
本条例所称民宿，是指经营者利用当地乡村民居等相关资源开办的，为消费者提供体验当地自然景观、特色文化及生产生活方式的小型住宿场所，主要包括宅院、客栈、驿站、庄园、山庄、农家乐、家庭旅馆等。
民宿规模的界定标准，依照国家和自治区有关规定执行。
地域和事项 · 「本市行政区域内民宿的促进发展、规范经营及监督管理等活动，适用本条例。」
-/
def domain_1a0c1522651b_2 : Domain := ⟨"西藏自治区", "林芝市", "民宿的促进发展、规范经营及监督管理等活动", false⟩
def check_1a0c1522651b_2 := route domain_1a0c1522651b_2
theorem rule_1a0c1522651b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1a0c1522651b_2 p c fact other = .included ↔ territory domain_1a0c1522651b_2 p c ∧
    fact domain_1a0c1522651b_2.subject = .yes ∧ (domain_1a0c1522651b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1a0c1522651b_2 p c fact other
example : check_1a0c1522651b_2 "西藏自治区" "林芝市" (fun _ => .yes) .no = .included := by decide
example : check_1a0c1522651b_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1a0c1522651b_2 "西藏自治区" "林芝市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文
第十四条　民宿的选址与建筑应当符合下列要求：
（一）符合国土空间规划，避开灾害易发区、生态保护红线、饮用水水源保护区等禁止开发区域；
（二）符合国家和自治区建筑质量安全及防火规范；
（三）建筑设计、空间布局和装修装饰体现本地特色，保持房屋建筑风貌与当地村落风貌、景观环境相协调；
（四）利用老旧房屋改建的，不得破坏建筑主体和承重结构，采取加固措施，并进行安全鉴定。
鼓励民宿建设采用新型建造技术、新型绿色节能建材。
涉及文物建筑的，依照文物保护法律法规的有关规定执行。
分项义务 · 「民宿的选址与建筑应当符合下列要求：」
-/
def check_1a0c1522651b_14 := review .obligation 4
theorem rule_1a0c1522651b_14 (xs : List Item) :
    check_1a0c1522651b_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1a0c1522651b_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1a0c1522651b_14 (List.replicate 4 .yes) = .clear := by decide
example : check_1a0c1522651b_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_1a0c1522651b_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文
第二十四条　专业管护员应当履行下列职责：
（一）负责对管护区域进行日常巡查、填写巡查日志、记录野生动物肇事损失情况；
（二）负责对护林组长和村级护林员履职情况监督检查、业务指导、提出考核和补助资金分配方案建议；
（三）法律法规规定的其他管护职责。
分项义务 · 「专业管护员应当履行下列职责：」
-/
def check_f5e18b26812c_24 := review .obligation 3
theorem rule_f5e18b26812c_24 (xs : List Item) :
    check_f5e18b26812c_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f5e18b26812c_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f5e18b26812c_24 (List.replicate 3 .yes) = .clear := by decide
example : check_f5e18b26812c_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_f5e18b26812c_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文
第二条　本市行政区域内红色文化资源的调查认定、保护管理、传承利用等活动，适用本条例。
地域和事项 · 「本市行政区域内红色文化资源的调查认定、保护管理、传承利用等活动，适用本条例。」
-/
def domain_baf2b0814e43_2 : Domain := ⟨"西藏自治区", "林芝市", "红色文化资源的调查认定、保护管理、传承利用等活动", false⟩
def check_baf2b0814e43_2 := route domain_baf2b0814e43_2
theorem rule_baf2b0814e43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_baf2b0814e43_2 p c fact other = .included ↔ territory domain_baf2b0814e43_2 p c ∧
    fact domain_baf2b0814e43_2.subject = .yes ∧ (domain_baf2b0814e43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_baf2b0814e43_2 p c fact other
example : check_baf2b0814e43_2 "西藏自治区" "林芝市" (fun _ => .yes) .no = .included := by decide
example : check_baf2b0814e43_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_baf2b0814e43_2 "西藏自治区" "林芝市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文
第二十二条　保护责任人应当履行下列责任：
（一）开展日常巡查、保养、维护；
（二）采取防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向有关部门报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修、宣传；
（五）法律、法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_baf2b0814e43_22 := review .obligation 5
theorem rule_baf2b0814e43_22 (xs : List Item) :
    check_baf2b0814e43_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_baf2b0814e43_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_baf2b0814e43_22 (List.replicate 5 .yes) = .clear := by decide
example : check_baf2b0814e43_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_baf2b0814e43_22 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
