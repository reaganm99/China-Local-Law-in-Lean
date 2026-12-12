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

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文
第二条　本市行政区域内的乡村清洁活动，适用本条例。
本条例所称乡村清洁，是指乡村生活污水、生活垃圾、厕所粪污、畜禽粪污、农业废弃物等的收集处置和环境卫生的日常维护。
法律、法规对乡村清洁工作已有规定的，依照其规定执行。
地域和事项 · 「本市行政区域内的乡村清洁活动，适用本条例。」
-/
def domain_5a0cacbf064b_2 : Domain := ⟨"甘肃省", "金昌市", "的乡村清洁活动", false⟩
def check_5a0cacbf064b_2 := route domain_5a0cacbf064b_2
theorem rule_5a0cacbf064b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a0cacbf064b_2 p c fact other = .included ↔ territory domain_5a0cacbf064b_2 p c ∧
    fact domain_5a0cacbf064b_2.subject = .yes ∧ (domain_5a0cacbf064b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a0cacbf064b_2 p c fact other
example : check_5a0cacbf064b_2 "甘肃省" "金昌市" (fun _ => .yes) .no = .included := by decide
example : check_5a0cacbf064b_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a0cacbf064b_2 "甘肃省" "金昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第三条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；
（五）坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（六）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（七）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本市实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（八）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_a7ab5fc4ae73_3 := review .obligation 8
theorem rule_a7ab5fc4ae73_3 (xs : List Item) :
    check_a7ab5fc4ae73_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a7ab5fc4ae73_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a7ab5fc4ae73_3 (List.replicate 8 .yes) = .clear := by decide
example : check_a7ab5fc4ae73_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_a7ab5fc4ae73_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第十七条　起草的法规草案说明应当包括下列事项：
（一）立法的必要性和可行性；
（二）法规案的起草、论证和征求意见情况；
（三）解决的具体问题和补充细化上位法的内容；
（四）涉及合法性问题的相关意见；
（五）对涉及两个以上部门行政管理权限或者有分歧意见的其他重大问题的协调处理情况；
（六）法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况；
（七）应当向市人民代表大会或者常务委员会说明的其他重要问题。
分项义务 · 「起草的法规草案说明应当包括下列事项：」
-/
def check_a7ab5fc4ae73_17 := review .obligation 7
theorem rule_a7ab5fc4ae73_17 (xs : List Item) :
    check_a7ab5fc4ae73_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a7ab5fc4ae73_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a7ab5fc4ae73_17 (List.replicate 7 .yes) = .clear := by decide
example : check_a7ab5fc4ae73_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_a7ab5fc4ae73_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文
第五十七条　地方性法规有下列情形之一的，应当进行修订：
（一）法规与国家已经颁布的相关法律、行政法规和省级地方性法规内容不一致的；
（二）实施性法规所依据的上位法有重要修改或者废止的；
（三）法规所依据的国家政策发生重大调整的；
（四）法规名称需要变更的；
（五）法规重要规范内容发生变化的；
（六）法规的法律责任调整幅度较大的；
（七）需要修改的法规条款数量较多的。
采用修订形式对法规进行修改的，重新规定修订后的施行日期，并将修订后的法规文本重新公布。
列举情形之一 · 「地方性法规有下列情形之一的，应当进行修订：」
-/
def check_a7ab5fc4ae73_57 := review .alternative 7
theorem rule_a7ab5fc4ae73_57 (xs : List Item) :
    check_a7ab5fc4ae73_57 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_a7ab5fc4ae73_57 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_a7ab5fc4ae73_57 (List.replicate 7 .no) = .clear := by decide
example : check_a7ab5fc4ae73_57 (List.replicate 7 .unknown) = .pending := by decide
example : check_a7ab5fc4ae73_57 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第七条　县（区）城市管理部门履行下列职责：
（一）办理养犬登记，核发《养犬登记证》，建立养犬管理服务电子信息系统；
（二）查处影响市容环境卫生和犬吠扰民等养犬行为；
（三）查处占道售犬、流动售犬等影响市容环境卫生的行为；
（四）负责建设、管理犬只收容留检场所；
（五）负责会同乡（镇）人民政府、街道办事处做好流浪犬的捕捉和弃养犬的收留，对犬只尸体实施无害化处理；
（六）查处严格管理区内繁殖、饲养、经营禁养犬的行为；
（七）其他依法应当履行的职责。
县（区）城市管理部门受理本条第一款第一项至第六项所列违法养犬行为的举报、投诉。
分项义务 · 「县（区）城市管理部门履行下列职责：」
-/
def check_2f4a81e183ee_7 := review .obligation 7
theorem rule_2f4a81e183ee_7 (xs : List Item) :
    check_2f4a81e183ee_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2f4a81e183ee_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2f4a81e183ee_7 (List.replicate 7 .yes) = .clear := by decide
example : check_2f4a81e183ee_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_2f4a81e183ee_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第八条　公安部门履行下列职责：
（一）查处犬只扰民、伤人等引起的治安案件；
（二）协助城市管理部门捕捉狂犬、没收投送禁养犬；
（三）其他依法应当履行的职责。
公安部门受理本条第一款第一项、第二项所列违法养犬行为的举报、投诉。
分项义务 · 「公安部门履行下列职责：」
-/
def check_2f4a81e183ee_8 := review .obligation 3
theorem rule_2f4a81e183ee_8 (xs : List Item) :
    check_2f4a81e183ee_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f4a81e183ee_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f4a81e183ee_8 (List.replicate 3 .yes) = .clear := by decide
example : check_2f4a81e183ee_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f4a81e183ee_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第九条　农业农村部门履行下列职责：
（一）负责犬只免疫和产地检疫，建立犬只免疫档案，核发《动物免疫证》和动物检疫证明，协助城市管理部门建立养犬管理服务电子信息系统；
（二）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预防和控制；
（三）按照国家有关规定和实际需要确定禁养犬的名录和大中型犬的标准，并向社会公布；
（四）监督管理犬只养殖、诊疗等活动；
（五）按照方便群众原则合理设置犬只免疫点；
（六）其他依法应当履行的职责。
分项义务 · 「农业农村部门履行下列职责：」
-/
def check_2f4a81e183ee_9 := review .obligation 6
theorem rule_2f4a81e183ee_9 (xs : List Item) :
    check_2f4a81e183ee_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2f4a81e183ee_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2f4a81e183ee_9 (List.replicate 6 .yes) = .clear := by decide
example : check_2f4a81e183ee_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_2f4a81e183ee_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第十八条　单位在办理犬只登记时应当提供下列材料：
（一）单位统一社会信用代码证；
（二）犬只看管人员身份证明；
（三）独立场所及犬笼、犬舍、围墙等设施的相关证明；
（四）犬只《动物免疫证》；
（五）养犬安全管理制度。
分项义务 · 「单位在办理犬只登记时应当提供下列材料：」
-/
def check_2f4a81e183ee_18 := review .obligation 5
theorem rule_2f4a81e183ee_18 (xs : List Item) :
    check_2f4a81e183ee_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2f4a81e183ee_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2f4a81e183ee_18 (List.replicate 5 .yes) = .clear := by decide
example : check_2f4a81e183ee_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_2f4a81e183ee_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第十九条　个人在办理养犬登记时应当提供下列材料：
（一）犬只饲养人、管理人的身份证明；
（二）具有固定养犬场所证明；
（三）犬只《动物免疫证》。
分项义务 · 「个人在办理养犬登记时应当提供下列材料：」
-/
def check_2f4a81e183ee_19 := review .obligation 3
theorem rule_2f4a81e183ee_19 (xs : List Item) :
    check_2f4a81e183ee_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f4a81e183ee_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f4a81e183ee_19 (List.replicate 3 .yes) = .clear := by decide
example : check_2f4a81e183ee_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f4a81e183ee_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文
第二十四条　犬只饲养人、管理人应当遵守下列规定：
（一）按时携带犬只进行免疫和登记；
（二）不得因犬吠影响他人正常生活；
（三）不得放任、驱使犬只恐吓、伤害他人；
（四）不得组织、参与“斗犬”活动；
（五）不得遗弃、虐待或者擅自处死犬只；
（六）不得擅自掩埋或者随意抛弃犬只尸体；
（七）不得伪造、变造、涂改、冒用、转让、买卖《养犬登记证》《动物免疫证》和动物检疫证明；
（八）法律、法规的有关规定。
分项义务 · 「犬只饲养人、管理人应当遵守下列规定：」
-/
def check_2f4a81e183ee_24 := review .obligation 8
theorem rule_2f4a81e183ee_24 (xs : List Item) :
    check_2f4a81e183ee_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2f4a81e183ee_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2f4a81e183ee_24 (List.replicate 8 .yes) = .clear := by decide
example : check_2f4a81e183ee_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_2f4a81e183ee_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文
第二条　本条例适用于本市行政区域内的市、县（区）、乡（镇）和开发区规划区内的市政公用设施的规划、建设、管理、养护、维修、使用等活动。
地域和事项 · 「本条例适用于本市行政区域内的市、县（区）、乡（镇）和开发区规划区内的市政公用设施的规划、建设、管理、养护、维修、使用等活动。」
-/
def domain_cf855e6c3864_2 : Domain := ⟨"甘肃省", "金昌市", "的市、县（区）、乡（镇）和开发区规划区内的市政公用设施的规划、建设、管理、养护、维修、使用等活动", false⟩
def check_cf855e6c3864_2 := route domain_cf855e6c3864_2
theorem rule_cf855e6c3864_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf855e6c3864_2 p c fact other = .included ↔ territory domain_cf855e6c3864_2 p c ∧
    fact domain_cf855e6c3864_2.subject = .yes ∧ (domain_cf855e6c3864_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf855e6c3864_2 p c fact other
example : check_cf855e6c3864_2 "甘肃省" "金昌市" (fun _ => .yes) .no = .included := by decide
example : check_cf855e6c3864_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf855e6c3864_2 "甘肃省" "金昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_50a9c0b106b1_2 : Domain := ⟨"甘肃省", "金昌市", "的文明行为促进工作", false⟩
def check_50a9c0b106b1_2 := route domain_50a9c0b106b1_2
theorem rule_50a9c0b106b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50a9c0b106b1_2 p c fact other = .included ↔ territory domain_50a9c0b106b1_2 p c ∧
    fact domain_50a9c0b106b1_2.subject = .yes ∧ (domain_50a9c0b106b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50a9c0b106b1_2 p c fact other
example : check_50a9c0b106b1_2 "甘肃省" "金昌市" (fun _ => .yes) .no = .included := by decide
example : check_50a9c0b106b1_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50a9c0b106b1_2 "甘肃省" "金昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二条　本市行政区域内的物业管理和监督活动，适用本条例。
本条例所称物业管理，是指业主通过自行管理或者共同决定委托物业服务人的形式，对物业管理区域内的房屋及配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业管理和监督活动，适用本条例。」
-/
def domain_376494846322_2 : Domain := ⟨"甘肃省", "金昌市", "的物业管理和监督活动", false⟩
def check_376494846322_2 := route domain_376494846322_2
theorem rule_376494846322_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_376494846322_2 p c fact other = .included ↔ territory domain_376494846322_2 p c ∧
    fact domain_376494846322_2.subject = .yes ∧ (domain_376494846322_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_376494846322_2 p c fact other
example : check_376494846322_2 "甘肃省" "金昌市" (fun _ => .yes) .no = .included := by decide
example : check_376494846322_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_376494846322_2 "甘肃省" "金昌市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二十一条　业主委员会委员应当符合下列条件：
（一）遵纪守法、热心公益事业、责任心强、具有一定组织能力；
（二）具有完全民事行为能力；
（三）本人、配偶及其直系亲属与物业服务人无直接的利益关系；
（四）未在为物业管理区域提供物业服务的机构任职；
（五）未有法律、法规规定的其他不宜担任业主委员会委员的情形。
业主委员会主任、副主任在业主委员会成员中推选产生。
分项义务 · 「业主委员会委员应当符合下列条件：」
-/
def check_376494846322_21 := review .obligation 5
theorem rule_376494846322_21 (xs : List Item) :
    check_376494846322_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_376494846322_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_376494846322_21 (List.replicate 5 .yes) = .clear := by decide
example : check_376494846322_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_376494846322_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二十二条　业主委员会执行业主大会决定的事项，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（四）督促管理规约的实施；
（五）组织和监督建筑物及其附属设施的维修资金的筹集和使用；
（六）业主大会决定的其他职责。
业主委员会会议应有过半数的委员出席，作出的决定必须经全体委员过半数同意。业主委员会委员不得委托他人出席业主委员会会议。
分项义务 · 「业主委员会执行业主大会决定的事项，履行下列职责：」
-/
def check_376494846322_22 := review .obligation 6
theorem rule_376494846322_22 (xs : List Item) :
    check_376494846322_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_376494846322_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_376494846322_22 (List.replicate 6 .yes) = .clear := by decide
example : check_376494846322_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_376494846322_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二十五条　业主委员会委员不得实施下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业服务管理活动中形成的文件资料；
（三）拒绝、拖延提供物业服务管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）将业主共有财产借给他人或者设定担保等挪用、侵占业主共有财产；
（七）与物业服务人有可能影响其公正履行职务的经济往来或者利益交换；
（八）泄露业主信息；
（九）其他侵害业主合法权益的行为。
业主委员会委员有前款所列行为的，业主、（乡）镇人民政府、街道办事处提议业主委员会提请业主大会罢免有关委员资格。在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。
分项禁止 · 「业主委员会委员不得实施下列行为：」
-/
def check_376494846322_25 := review .prohibition 9
theorem rule_376494846322_25 (xs : List Item) :
    check_376494846322_25 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_376494846322_25 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_376494846322_25 (List.replicate 9 .no) = .clear := by decide
example : check_376494846322_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_376494846322_25 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第二十六条　有下列情形之一的，可以组建物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件，但是确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会。
已成立业主大会但是尚未成立业主委员会的，物业管理委员会组织业主大会按照本条例第十九条的规定履行职责，并组织执行业主大会的决定。
未成立业主大会的，物业管理委员会组织业主行使业主大会和业主委员会的职责。
列举情形之一 · 「有下列情形之一的，可以组建物业管理委员会：」
-/
def check_376494846322_26 := review .alternative 3
theorem rule_376494846322_26 (xs : List Item) :
    check_376494846322_26 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_376494846322_26 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_376494846322_26 (List.replicate 3 .no) = .clear := by decide
example : check_376494846322_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_376494846322_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文
第五十八条　物业管理区域内禁止下列行为：
（一）擅自改变物业管理区域内按照规划建设的公共建筑和共用设施用途；
（二）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
（三）擅自利用物业共用部位、共用设施设备进行经营；
（四）擅自变动房屋建筑主体和承重结构，对阳台、天台、屋面等进行凿、拆、搭占，擅自改变房屋用途；
（五）违法搭建建（构）筑物或者私挖地下空间；
（六）违反规定存放易燃、易爆、剧毒、放射性危险物品和超过荷载的物品；
（七）私拉电线、电缆为电动自行车、电动摩托车、电动三轮车、电动汽车等充电；
（八）违反规定饲养动物；
（九）违反城市环境卫生管理和文明行为促进相关规定任意弃置垃圾、排放污染物；
（十）制造、发出严重干扰周围居民生活的环境噪声；
（十一）从建筑物中抛掷物品；
（十二）损坏、挪用或者擅自拆除、停用消防设施、器材，占用、堵塞、封闭消防车通道，妨碍消防车通行，占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为；
（十三）侵占绿地、毁坏绿化植物和绿化设施；
（十四）法律、法规禁止的其他行为。
违反前款规定的，物业服务人、业主委员会或者物业管理委员会有权根据物业服务合同，或者依照法律法规以及管理规约，要求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失；劝阻、制止无效的，物业服务人、业主委员会或者物业管理委员会应当及时报告有关行政主管部门，有关行政主管部门应当依法及时处理，相关业主和物业使用人应当积极予以配合。
专有物业部分有危害或者可能危害公共安全、公共利益以及他人合法权益的，所有权人应当及时修缮。业主委员会或者物业管理委员会、物业服务人通知后，仍未进行修缮的，经业主委员会或者物业管理委员会同意，由物业服务人进行修缮，费用由所有权人承担。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_376494846322_58 := review .prohibition 14
theorem rule_376494846322_58 (xs : List Item) :
    check_376494846322_58 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_376494846322_58 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_376494846322_58 (List.replicate 14 .no) = .clear := by decide
example : check_376494846322_58 (List.replicate 14 .unknown) = .pending := by decide
example : check_376494846322_58 (List.replicate 13 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
