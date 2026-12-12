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

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文
第二条　本市行政区域内平遥推光漆器髹饰技艺的传承、保存、传播和发展等活动，适用本条例。
本条例所称平遥推光漆器髹饰技艺，是指选用生漆、桐油、矿物质颜料为基本原料，采用裱布、上漆、打磨、推光、擦漆等髹漆工序，运用描金彩绘、堆鼓罩漆、骨石镶嵌、擦色等装饰技法，制作漆器的传统手工技艺。
地域和事项 · 「本市行政区域内平遥推光漆器髹饰技艺的传承、保存、传播和发展等活动，适用本条例。」
-/
def domain_bee3c3390662_2 : Domain := ⟨"山西省", "晋中市", "平遥推光漆器髹饰技艺的传承、保存、传播和发展等活动", false⟩
def check_bee3c3390662_2 := route domain_bee3c3390662_2
theorem rule_bee3c3390662_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bee3c3390662_2 p c fact other = .included ↔ territory domain_bee3c3390662_2 p c ∧
    fact domain_bee3c3390662_2.subject = .yes ∧ (domain_bee3c3390662_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bee3c3390662_2 p c fact other
example : check_bee3c3390662_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_bee3c3390662_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bee3c3390662_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第十六条　个人申请办理养犬登记的，应当提供下列材料：
（一）居民身份证、户口簿或者居住证等身份证明；
（二）房产证明或者租赁证明等住所证明；
（三）农业农村部门印发的犬只免疫证明。
分项义务 · 「个人申请办理养犬登记的，应当提供下列材料：」
-/
def check_f11c667e11e8_16 := review .obligation 3
theorem rule_f11c667e11e8_16 (xs : List Item) :
    check_f11c667e11e8_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f11c667e11e8_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f11c667e11e8_16 (List.replicate 3 .yes) = .clear := by decide
example : check_f11c667e11e8_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_f11c667e11e8_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第十八条　单位申请办理养犬登记的，应当提供下列材料：
（一）统一社会信用代码证或者营业执照等证明；
（二）单位法定代表人或者负责人身份证明；
（三）农业农村部门印发的犬只免疫证明。
分项义务 · 「单位申请办理养犬登记的，应当提供下列材料：」
-/
def check_f11c667e11e8_18 := review .obligation 3
theorem rule_f11c667e11e8_18 (xs : List Item) :
    check_f11c667e11e8_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f11c667e11e8_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f11c667e11e8_18 (List.replicate 3 .yes) = .clear := by decide
example : check_f11c667e11e8_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_f11c667e11e8_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第二十三条　重点管理区携犬出户的，应当遵守下列规定：
（一）遛犬时间为二十点至次日七点；
（二）为犬只佩戴犬牌；
（三）为犬只束牵引带并牵引，牵引带长度不得超过1.5米；
（四）为犬只佩戴口嚼或者嘴套；
（五）主动避让行人尤其是老年人、残疾人、孕妇和儿童；
（六）乘坐电梯时，避开高峰期；
（七）在人群拥挤场合怀抱犬只；
（八）即时清理犬只排泄的粪便；
（九）未成年人不得单独携犬出户。
分项义务 · 「重点管理区携犬出户的，应当遵守下列规定：」
-/
def check_f11c667e11e8_23 := review .obligation 9
theorem rule_f11c667e11e8_23 (xs : List Item) :
    check_f11c667e11e8_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f11c667e11e8_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f11c667e11e8_23 (List.replicate 9 .yes) = .clear := by decide
example : check_f11c667e11e8_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_f11c667e11e8_23 (List.replicate 8 .no) = .wrongCount := by decide

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文
第三条　本条例适用于本市行政区域内医疗废物的收集、运送、贮存、处置以及监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内医疗废物的收集、运送、贮存、处置以及监督管理等活动。」
-/
def domain_d9b4fb1db304_3 : Domain := ⟨"山西省", "晋中市", "医疗废物的收集、运送、贮存、处置以及监督管理等活动", false⟩
def check_d9b4fb1db304_3 := route domain_d9b4fb1db304_3
theorem rule_d9b4fb1db304_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d9b4fb1db304_3 p c fact other = .included ↔ territory domain_d9b4fb1db304_3 p c ∧
    fact domain_d9b4fb1db304_3.subject = .yes ∧ (domain_d9b4fb1db304_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d9b4fb1db304_3 p c fact other
example : check_d9b4fb1db304_3 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_d9b4fb1db304_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d9b4fb1db304_3 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文
第二条　本市行政区域内国家湿地公园的保护、修复、利用及其管理等活动，适用本条例。
地域和事项 · 「本市行政区域内国家湿地公园的保护、修复、利用及其管理等活动，适用本条例。」
-/
def domain_fab9b548bbe1_2 : Domain := ⟨"山西省", "晋中市", "国家湿地公园的保护、修复、利用及其管理等活动", false⟩
def check_fab9b548bbe1_2 := route domain_fab9b548bbe1_2
theorem rule_fab9b548bbe1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fab9b548bbe1_2 p c fact other = .included ↔ territory domain_fab9b548bbe1_2 p c ∧
    fact domain_fab9b548bbe1_2.subject = .yes ∧ (domain_fab9b548bbe1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fab9b548bbe1_2 p c fact other
example : check_fab9b548bbe1_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_fab9b548bbe1_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fab9b548bbe1_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文
第三条　本市立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动本市法治建设；
（二）符合宪法的规定、原则和精神，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威，不得与宪法、法律、行政法规、山西省的地方性法规相抵触；
（三）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（四）倡导和弘扬社会主义核心价值观，推动社会主义精神文明建设；
（五）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用；
（六）科学合理地规定公民、法人和其他组织的权利与义务、地方国家机关的权力与责任，防止地方保护主义和部门利益倾向。
分项义务 · 「本市立法应当遵循下列原则：」
-/
def check_f3155e3327e6_3 := review .obligation 6
theorem rule_f3155e3327e6_3 (xs : List Item) :
    check_f3155e3327e6_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f3155e3327e6_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f3155e3327e6_3 (List.replicate 6 .yes) = .clear := by decide
example : check_f3155e3327e6_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_f3155e3327e6_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第二条　本市行政区域内城市集中供热的规划、建设、经营、用热及其监督管理活动，适用本条例。
本条例所称集中供热，是指利用热电联产、区域锅炉、工业余热等集中热源所产生的热水、蒸汽，通过管网向用户提供生产、生活用热的行为。
地域和事项 · 「本市行政区域内城市集中供热的规划、建设、经营、用热及其监督管理活动，适用本条例。」
-/
def domain_68e3f826fcbd_2 : Domain := ⟨"山西省", "晋中市", "城市集中供热的规划、建设、经营、用热及其监督管理活动", false⟩
def check_68e3f826fcbd_2 := route domain_68e3f826fcbd_2
theorem rule_68e3f826fcbd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_68e3f826fcbd_2 p c fact other = .included ↔ territory domain_68e3f826fcbd_2 p c ∧
    fact domain_68e3f826fcbd_2.subject = .yes ∧ (domain_68e3f826fcbd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_68e3f826fcbd_2 p c fact other
example : check_68e3f826fcbd_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_68e3f826fcbd_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_68e3f826fcbd_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第二十一条　供热企业不得实施下列行为：
（一）擅自停业、歇业、弃管；
（二）擅自转让供热经营许可证；
（三）擅自为建设单位接入供热管网；
（四）擅自推迟供热或者提前停热；
（五）超出供热经营许可范围供热；
（六）法律、法规禁止的其他行为。
分项禁止 · 「供热企业不得实施下列行为：」
-/
def check_68e3f826fcbd_21 := review .prohibition 6
theorem rule_68e3f826fcbd_21 (xs : List Item) :
    check_68e3f826fcbd_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_68e3f826fcbd_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_68e3f826fcbd_21 (List.replicate 6 .no) = .clear := by decide
example : check_68e3f826fcbd_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_68e3f826fcbd_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第三十一条　用户不得实施下列行为：
（一）擅自接通管网、改动共用管网；
（二）擅自改变供热运行方式、扩大用热面积；
（三）在供热设备上安装水嘴、水泵、水箱等取水装置或者排放、取用供热管道内循环水；
（四）破坏或者移除供热控制装置、计量器具、铅封；
（五）私自锁闭管道井、堆放杂物等，妨碍对供热设施检查、维护和管理。
分项禁止 · 「用户不得实施下列行为：」
-/
def check_68e3f826fcbd_31 := review .prohibition 5
theorem rule_68e3f826fcbd_31 (xs : List Item) :
    check_68e3f826fcbd_31 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_68e3f826fcbd_31 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_68e3f826fcbd_31 (List.replicate 5 .no) = .clear := by decide
example : check_68e3f826fcbd_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_68e3f826fcbd_31 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文
第十五条　保护责任人履行下列职责：
（一）落实保护规划中的保护要求；
（二）做好红色文化遗址的日常保养、维护；
（三）配合有关部门进行日常监测、监督检查、维修保养、宣传教育等工作；
（四）采取防火、防盗、防坍塌等安全措施，发现重大安全隐患，及时向有关部门报告并采取抢救保护措施；
（五）发生危及红色文化遗址安全的突发事件，立即采取抢救保护措施并向有关部门报告；
（六）法律、法规规定的其他保护责任。
分项义务 · 「保护责任人履行下列职责：」
-/
def check_833689853cc3_15 := review .obligation 6
theorem rule_833689853cc3_15 (xs : List Item) :
    check_833689853cc3_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_833689853cc3_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_833689853cc3_15 (List.replicate 6 .yes) = .clear := by decide
example : check_833689853cc3_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_833689853cc3_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文
第二条　本市行政区域内平遥牛肉的保护、发展及其相关监督管理等活动，适用本条例。
本条例所称平遥牛肉，是指采用传统加工技艺并结合现代生产工艺加工，符合地理标志产品平遥牛肉国家标准的牛肉制品。
地域和事项 · 「本市行政区域内平遥牛肉的保护、发展及其相关监督管理等活动，适用本条例。」
-/
def domain_57375bba726f_2 : Domain := ⟨"山西省", "晋中市", "平遥牛肉的保护、发展及其相关监督管理等活动", false⟩
def check_57375bba726f_2 := route domain_57375bba726f_2
theorem rule_57375bba726f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57375bba726f_2 p c fact other = .included ↔ territory domain_57375bba726f_2 p c ∧
    fact domain_57375bba726f_2.subject = .yes ∧ (domain_57375bba726f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57375bba726f_2 p c fact other
example : check_57375bba726f_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_57375bba726f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57375bba726f_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_8ae9c336785c_2 : Domain := ⟨"山西省", "晋中市", "扬尘污染防治及其监督管理活动", false⟩
def check_8ae9c336785c_2 := route domain_8ae9c336785c_2
theorem rule_8ae9c336785c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ae9c336785c_2 p c fact other = .included ↔ territory domain_8ae9c336785c_2 p c ∧
    fact domain_8ae9c336785c_2.subject = .yes ∧ (domain_8ae9c336785c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ae9c336785c_2 p c fact other
example : check_8ae9c336785c_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_8ae9c336785c_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ae9c336785c_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第八条　市人民政府负责组织领导全市扬尘污染防治工作，建立扬尘污染防治统筹协调、长效管理和信息共享机制，制定扬尘污染防治总体方案，建立扬尘污染防治目标责任制考核、挂牌督办、约谈等制度。
县（市、区）人民政府负责本辖区内的扬尘污染防治工作，履行下列职责：
（一）制定扬尘污染防治专项规划和具体的防治方案，明确扬尘污染防治的目标和措施，并组织落实；
（二）建立扬尘污染防治联席会议、信息共享、资金投入保障机制；
（三）建立应对重污染天气扬尘防治应急机制；
（四）对扬尘污染防治做出显著成绩的单位和个人给予表彰奖励。
乡（镇）人民政府、街道办事处按照各自职责开展辖区内扬尘污染防治相关工作。
分项义务 · 「县（市、区）人民政府负责本辖区内的扬尘污染防治工作，履行下列职责：」
-/
def check_8ae9c336785c_8 := review .obligation 4
theorem rule_8ae9c336785c_8 (xs : List Item) :
    check_8ae9c336785c_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8ae9c336785c_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8ae9c336785c_8 (List.replicate 4 .yes) = .clear := by decide
example : check_8ae9c336785c_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_8ae9c336785c_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第十四条　房屋建筑及其附属设施建设工程施工除符合本条例第十三条的规定外，还应当遵守下列规定：
（一）建筑施工脚手架外侧设置符合标准的密目防尘网，拆除时采取洒水喷雾等防尘措施；
（二）对楼层、高处平台等进行建筑垃圾清理时，采取洒水、喷淋等防尘措施。楼层内清扫出的建筑垃圾，应当密封清运，禁止高空抛掷、扬撒。
分项义务 · 「房屋建筑及其附属设施建设工程施工除符合本条例第十三条的规定外，还应当遵守下列规定：」
-/
def check_8ae9c336785c_14 := review .obligation 2
theorem rule_8ae9c336785c_14 (xs : List Item) :
    check_8ae9c336785c_14 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_8ae9c336785c_14 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_8ae9c336785c_14 (List.replicate 2 .yes) = .clear := by decide
example : check_8ae9c336785c_14 (List.replicate 2 .unknown) = .pending := by decide
example : check_8ae9c336785c_14 (List.replicate 1 .no) = .wrongCount := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第十五条　市政基础设施、道路维修以及管线铺设施工除符合本条例第十三条的规定外，还应当遵守下列规定：
（一）实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施；
（二）采取分段开挖、分段回填的方式施工，开挖出的土堆及时清运或使用防尘布、防尘网覆盖，回填后的沟槽采取覆盖、洒水等防尘措施；
（三）使用风钻挖掘地面或者清扫施工现场时，进行洒水防尘；
（四）道路或者绿地内各类管线敷设工程完工后，及时修复破损路面或者绿化。
分项义务 · 「市政基础设施、道路维修以及管线铺设施工除符合本条例第十三条的规定外，还应当遵守下列规定：」
-/
def check_8ae9c336785c_15 := review .obligation 4
theorem rule_8ae9c336785c_15 (xs : List Item) :
    check_8ae9c336785c_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8ae9c336785c_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8ae9c336785c_15 (List.replicate 4 .yes) = .clear := by decide
example : check_8ae9c336785c_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_8ae9c336785c_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第十七条　绿化施工和养护作业除符合本条例第十三条的规定外，还应当遵守下列规定：
（一）绿化作业土壤不得直接倾倒在道路上，种植土、弃土及时清运，不能及时清运的采取覆盖、洒水等降尘抑尘措施；
（二）栽植行道树所挖树穴在四十八小时内不能栽植的，对种植土和树穴采取覆盖、洒水等降尘抑尘措施；
（三）道路中心隔离带、分车带以及路边绿化时，回填土边缘低于道牙；
（四）绿化带、行道树下的裸露土地覆盖或者绿化；
（五）实施翻土施肥、消毒等工序导致裸露土地的，采取有效措施防治扬尘污染。
分项义务 · 「绿化施工和养护作业除符合本条例第十三条的规定外，还应当遵守下列规定：」
-/
def check_8ae9c336785c_17 := review .obligation 5
theorem rule_8ae9c336785c_17 (xs : List Item) :
    check_8ae9c336785c_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8ae9c336785c_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8ae9c336785c_17 (List.replicate 5 .yes) = .clear := by decide
example : check_8ae9c336785c_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_8ae9c336785c_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第十八条　道路运输扬尘污染防治应当遵守下列规定：
（一）建筑材料、建筑垃圾和工程渣土运输车辆按照规定时间和路线行驶，禁止未采取密闭措施和未加装卫星定位系统的渣土运输车辆上路行驶；
（二）禁止在道路路面及其两侧建筑控制区内堆放粉状物料；
（三）及时养护道路，保持路面平整、清洁；
（四）高速公路出口、城区过境路段、工业园区道路等重要路段、路口安装扬尘智能监控设施。
分项义务 · 「道路运输扬尘污染防治应当遵守下列规定：」
-/
def check_8ae9c336785c_18 := review .obligation 4
theorem rule_8ae9c336785c_18 (xs : List Item) :
    check_8ae9c336785c_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8ae9c336785c_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8ae9c336785c_18 (List.replicate 4 .yes) = .clear := by decide
example : check_8ae9c336785c_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_8ae9c336785c_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_57b87593fd10_2 : Domain := ⟨"山西省", "晋中市", "文明行为促进工作", false⟩
def check_57b87593fd10_2 := route domain_57b87593fd10_2
theorem rule_57b87593fd10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_57b87593fd10_2 p c fact other = .included ↔ territory domain_57b87593fd10_2 p c ∧
    fact domain_57b87593fd10_2.subject = .yes ∧ (domain_57b87593fd10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_57b87593fd10_2 p c fact other
example : check_57b87593fd10_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_57b87593fd10_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_57b87593fd10_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文
第二条　本市行政区域内极端天气应对工作，适用本条例。
本条例所称极端天气，是指由气象主管机构所属的气象台发布的，达到橙色、红色预警信号标准的暴雨、暴雪、大风、雷暴大风、干旱，达到红色预警信号标准的寒潮、高温、冰雹、大雾，达到橙色预警信号标准的霜冻等特殊天气。
地域和事项 · 「本市行政区域内极端天气应对工作，适用本条例。」
-/
def domain_1c19816269e7_2 : Domain := ⟨"山西省", "晋中市", "极端天气应对工作", false⟩
def check_1c19816269e7_2 := route domain_1c19816269e7_2
theorem rule_1c19816269e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1c19816269e7_2 p c fact other = .included ↔ territory domain_1c19816269e7_2 p c ∧
    fact domain_1c19816269e7_2.subject = .yes ∧ (domain_1c19816269e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1c19816269e7_2 p c fact other
example : check_1c19816269e7_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_1c19816269e7_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1c19816269e7_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文
第九条　极端天气应对重点单位应当履行下列职责：
（一）建立极端天气应对工作制度，明确责任部门、责任人及其职责，并及时报备责任人信息；
（二）制定和完善极端天气应急预案，开展培训，并定期组织应急演练和隐患排查；
（三）确定极端天气灾害防御重点部位，配备防御设施设备和应急物资，设置安全警示标志；
（四）定期开展防御重点部位的巡查；
（五）配备必要的救援装备，根据需要组建应急救援队伍；
（六）及时向本级人民政府有关部门报送本单位灾情；
（七）法律、法规、规章规定的其他职责。
分项义务 · 「极端天气应对重点单位应当履行下列职责：」
-/
def check_1c19816269e7_9 := review .obligation 7
theorem rule_1c19816269e7_9 (xs : List Item) :
    check_1c19816269e7_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1c19816269e7_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1c19816269e7_9 (List.replicate 7 .yes) = .clear := by decide
example : check_1c19816269e7_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_1c19816269e7_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文
第二条　本市行政区域内海绵城市规划、建设、运行维护及其监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，保护和利用城市生态空间，发挥建筑、道路、绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，提升城市蓄水、渗水和涵养水的能力，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市规划、建设、运行维护及其监督管理等活动，适用本条例。」
-/
def domain_f015a54d8ddb_2 : Domain := ⟨"山西省", "晋中市", "海绵城市规划、建设、运行维护及其监督管理等活动", false⟩
def check_f015a54d8ddb_2 := route domain_f015a54d8ddb_2
theorem rule_f015a54d8ddb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f015a54d8ddb_2 p c fact other = .included ↔ territory domain_f015a54d8ddb_2 p c ∧
    fact domain_f015a54d8ddb_2.subject = .yes ∧ (domain_f015a54d8ddb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f015a54d8ddb_2 p c fact other
example : check_f015a54d8ddb_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_f015a54d8ddb_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f015a54d8ddb_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文
第十一条　建设、设计、施工、监理等单位应当遵守下列规定：
（一）海绵城市设施应当与建设工程项目主体工程同步设计、同步施工、同步验收、同步交付使用；
（二）建设单位应当在设计招标文件中明确海绵城市建设相关要求；
（三）设计单位在项目方案设计、初步设计和施工图设计中应当设置海绵城市建设专篇；
（四）施工单位应当严格按图施工，对海绵城市建设使用的原材料、半成品、构配件和设备进行检验，隐蔽工程在隐蔽前应当通知建设单位和建设工程质量监督机构进行检查；
（五）监理单位应当依照法律法规以及设计文件、建设工程承包合同，对施工质量实施监理。
分项义务 · 「建设、设计、施工、监理等单位应当遵守下列规定：」
-/
def check_f015a54d8ddb_11 := review .obligation 5
theorem rule_f015a54d8ddb_11 (xs : List Item) :
    check_f015a54d8ddb_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f015a54d8ddb_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f015a54d8ddb_11 (List.replicate 5 .yes) = .clear := by decide
example : check_f015a54d8ddb_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_f015a54d8ddb_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文
第二条　本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理及其监督管理等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、法规规定为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、分类收集、分类运输、分类处理及其监督管理等活动，适用本条例。」
-/
def domain_9dc24a9dc065_2 : Domain := ⟨"山西省", "晋中市", "生活垃圾的分类投放、分类收集、分类运输、分类处理及其监督管理等活动", false⟩
def check_9dc24a9dc065_2 := route domain_9dc24a9dc065_2
theorem rule_9dc24a9dc065_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9dc24a9dc065_2 p c fact other = .included ↔ territory domain_9dc24a9dc065_2 p c ∧
    fact domain_9dc24a9dc065_2.subject = .yes ∧ (domain_9dc24a9dc065_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9dc24a9dc065_2 p c fact other
example : check_9dc24a9dc065_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_9dc24a9dc065_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9dc24a9dc065_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文
第十八条　生活垃圾处理单位应当遵守下列规定：
（一）按照要求配备管理人员、操作人员；
（二）按照规定的时间、要求接收生活垃圾；
（三）按照技术规范、操作规程和污染控制标准要求处理生活垃圾，保证各类污染物达标排放；
（四）建立管理台账，定期向市、县（市、区）人民政府相关主管部门报送接收、处理生活垃圾的种类、数量以及资源化利用产品质量检验报告、销售量等情况；
（五）按照国家有关规定，安装使用监测设备，实时监测污染物排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（六）法律、法规的其他规定。
鼓励生活垃圾处理单位配套建设相应的宣传教育设施，在公众开放日接待社会公众参观。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_9dc24a9dc065_18 := review .obligation 6
theorem rule_9dc24a9dc065_18 (xs : List Item) :
    check_9dc24a9dc065_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9dc24a9dc065_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9dc24a9dc065_18 (List.replicate 6 .yes) = .clear := by decide
example : check_9dc24a9dc065_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_9dc24a9dc065_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第二条　本市行政区域内电动自行车的销售、登记、道路通行、停放、充电等行为及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内电动自行车的销售、登记、道路通行、停放、充电等行为及其监督管理活动，适用本条例。」
-/
def domain_3bd5ade0056f_2 : Domain := ⟨"山西省", "晋中市", "电动自行车的销售、登记、道路通行、停放、充电等行为及其监督管理活动", false⟩
def check_3bd5ade0056f_2 := route domain_3bd5ade0056f_2
theorem rule_3bd5ade0056f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3bd5ade0056f_2 p c fact other = .included ↔ territory domain_3bd5ade0056f_2 p c ∧
    fact domain_3bd5ade0056f_2.subject = .yes ∧ (domain_3bd5ade0056f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3bd5ade0056f_2 p c fact other
example : check_3bd5ade0056f_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_3bd5ade0056f_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3bd5ade0056f_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第九条　任何单位、个人不得有下列行为：
（一）拼装电动自行车；
（二）改装电动自行车的动力装置和限速装置；
（三）在电动自行车上加装车篷、伞具、座位(儿童安全座椅除外)、车厢、支架等改变外形结构影响驾驶安全的装置；
（四）其他影响电动自行车通行安全的加装、改装行为。
分项禁止 · 「任何单位、个人不得有下列行为：」
-/
def check_3bd5ade0056f_9 := review .prohibition 4
theorem rule_3bd5ade0056f_9 (xs : List Item) :
    check_3bd5ade0056f_9 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_3bd5ade0056f_9 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_3bd5ade0056f_9 (List.replicate 4 .no) = .clear := by decide
example : check_3bd5ade0056f_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_3bd5ade0056f_9 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第二十一条　乘客乘用电梯时，不得有下列行为：
（一）乘用明示禁止使用状态的电梯，违反安全警示乘用电梯；
（二）超过额定载荷使用电梯；
（三）携带易燃易爆或者其他可能影响电梯安全的物品；
（四）将摩托车、电动自行车或者其蓄电池带入电梯；
（五）强行开启层门、轿门，长时间阻碍电梯关门；
（六）拆除或者损坏电梯的安全警示标志、特种设备使用标志、统一应急救援标识、报警装置和电梯安全部件；
（七）在电梯内吸烟、嬉戏、打闹、蹦跳，拍打轿厢；
（八）在运行的自动扶梯、自动人行道攀爬、逆行以及在其出入口滞留或者将头、手等身体部位伸出安全区域外；
（九）发生火灾、地震时乘用电梯；
（十）其他危及人身安全或者电梯安全运行的行为。
使用电梯运送装饰装修材料、建筑废弃物或者大件物品的，应当及时与电梯使用单位联系。电梯使用单位应当采取防护措施或者派员进行现场管理。
分项禁止 · 「乘客乘用电梯时，不得有下列行为：」
-/
def check_8d97717d95e4_21 := review .prohibition 10
theorem rule_8d97717d95e4_21 (xs : List Item) :
    check_8d97717d95e4_21 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_8d97717d95e4_21 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_8d97717d95e4_21 (List.replicate 10 .no) = .clear := by decide
example : check_8d97717d95e4_21 (List.replicate 10 .unknown) = .pending := by decide
example : check_8d97717d95e4_21 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第三十条　电梯有下列情形之一的，电梯使用单位可以委托电梯检验、检测等机构开展安全评估，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新：
（一）故障频率高、影响正常使用的；
（二）曾遭遇水浸、火灾、雷击、地震等灾害的；
（三）投入使用超过十五年的；
（四）其他需要进行安全评估的。
电梯使用单位应当将评估结论在电梯轿厢内或者出入口处的显著位置公示。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位可以委托电梯检验、检测等机构开展安全评估，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新：」
-/
def check_8d97717d95e4_30 := review .alternative 4
theorem rule_8d97717d95e4_30 (xs : List Item) :
    check_8d97717d95e4_30 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_8d97717d95e4_30 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_8d97717d95e4_30 (List.replicate 4 .no) = .clear := by decide
example : check_8d97717d95e4_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_8d97717d95e4_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文
第十五条　集中式饮用水水源二级保护区内，除准保护区禁止的行为以外，禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）处置生活垃圾；
（四）建设未采取防渗、防漏措施的生活垃圾转运站；
（五）建设化工原料、危险化学品、矿物油类和其他有毒有害物的堆放场所；
（六）建设畜禽养殖场、养殖小区；
（七）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（八）未采取防止污染饮用水水体措施从事网箱养殖、旅游等活动；
（九）建造坟墓；
（十）法律、法规禁止的其他行为。
已建成的排放污染物的建设项目，由县（市、区）人民政府依法拆除或者关闭。
分项禁止 · 「集中式饮用水水源二级保护区内，除准保护区禁止的行为以外，禁止下列行为：」
-/
def check_a0f77e9bab36_15 := review .prohibition 10
theorem rule_a0f77e9bab36_15 (xs : List Item) :
    check_a0f77e9bab36_15 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_a0f77e9bab36_15 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_a0f77e9bab36_15 (List.replicate 10 .no) = .clear := by decide
example : check_a0f77e9bab36_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_a0f77e9bab36_15 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文
第十六条　集中式饮用水水源一级保护区内，除准保护区和二级保护区禁止的行为以外，禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）放养畜禽、网箱养殖、旅游、游泳、垂钓、露营、野炊或者清洗车辆、衣物等可能污染水体的其他活动；
（三）新增农业种植和经济林；
（四）丢弃和掩埋动物尸体；
（五）法律、法规禁止的其他行为。
已建成的与供水设施和保护水源无关的建设项目，由县（市、区）人民政府依法拆除或者关闭。
分项禁止 · 「集中式饮用水水源一级保护区内，除准保护区和二级保护区禁止的行为以外，禁止下列行为：」
-/
def check_a0f77e9bab36_16 := review .prohibition 5
theorem rule_a0f77e9bab36_16 (xs : List Item) :
    check_a0f77e9bab36_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a0f77e9bab36_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a0f77e9bab36_16 (List.replicate 5 .no) = .clear := by decide
example : check_a0f77e9bab36_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_a0f77e9bab36_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第十一条　餐厨废弃物产生单位应当遵守下列规定：
（一）每年12月底前向所在地市容环境卫生管理部门申报本单位下一年度预计产生的餐厨废弃物的种类和数量；新设立的餐厨废弃物产生单位应当在开业前向所在地市容环境卫生管理部门申报本单位餐厨废弃物的种类和预测数量；
（二）设置符合规定要求的油水分离装置或者设置隔油池等设施，对油水实施分离处理、贮存；
（三）将餐厨废弃物投放于处理单位提供的专用收集容器内；
（四）禁止将餐厨废弃物和非餐厨废弃物混合投放；
（五）禁止将餐厨废弃物直接排入城市排水管网或者乱泼乱倒油水混合物；
（六）与取得餐厨废弃物收集、运输许可的单位签订收集、运输服务协议；
（七）建立餐厨废弃物产生台账，真实、完整记录餐厨废弃物的产生时间、种类、数量、去向等情况；
（八）将餐厨废弃物在产生后24小时内交付取得服务许可的收集、运输单位；
（九）禁止将未经无害化处理的餐厨废弃物交由畜禽养殖企业或者个人作为畜禽饲料。
分项义务 · 「餐厨废弃物产生单位应当遵守下列规定：」
-/
def check_ec05bfbecb8b_11 := review .obligation 9
theorem rule_ec05bfbecb8b_11 (xs : List Item) :
    check_ec05bfbecb8b_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ec05bfbecb8b_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ec05bfbecb8b_11 (List.replicate 9 .yes) = .clear := by decide
example : check_ec05bfbecb8b_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_ec05bfbecb8b_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第十四条　餐厨废弃物收集、运输单位应当遵守下列规定：
（一）与餐厨废弃物产生单位、处理单位签订服务协议；
（二）严格按照协议约定的时间和频次收运，种类数量由交接双方当事人签字确认；
（三）将废弃油脂与其他餐厨废弃物分类收集、运输；
（四）餐厨废弃物应当实行密闭化运输，运输车辆和设备应具有明显标识，并按照规定的时间和路线行驶，沿途不得滴漏、撒落；
（五）作业期间保持收集容器周边环境干净整洁，及时清理作业场地；
（六）确保行驶、装卸计量系统准确运行，定期进行检验、校准，接受监管部门的监督；
（七）建立餐厨废弃物收运台账，真实、完整记录餐厨废弃物的收运时间、来源、种类、数量、去向等情况，按季度上报所在地市容环境卫生管理部门；
（八）制定餐厨废弃物收运突发事件应急预案，并报市容环境卫生管理部门备案；
（九）建立安全、技术管理制度；
（十）法律、法规规定的其他要求。
分项义务 · 「餐厨废弃物收集、运输单位应当遵守下列规定：」
-/
def check_ec05bfbecb8b_14 := review .obligation 10
theorem rule_ec05bfbecb8b_14 (xs : List Item) :
    check_ec05bfbecb8b_14 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ec05bfbecb8b_14 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ec05bfbecb8b_14 (List.replicate 10 .yes) = .clear := by decide
example : check_ec05bfbecb8b_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_ec05bfbecb8b_14 (List.replicate 9 .no) = .wrongCount := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第十六条　餐厨废弃物处理单位应当遵守下列规定：
（一）餐厨废弃物处理场的设置应符合城市规划和土地利用总体规划，并按照国家相关技术标准进行建设，配置相应的环保处理设施，经处理后的废水、废气、废渣各项指标应符合相关环保规定；
（二）与餐厨废弃物收运单位签订服务协议，按照协议约定的时间和频次接受餐厨废弃物；
（三）建立餐厨废弃物处理台账，真实、完整记录所接收的餐厨废弃物的时间、来源、种类、数量以及处理结果、产品流向等情况，按季度上报所在地市容环境卫生管理部门；
（四）制定餐厨废弃物突发事件应急预案，并报市容环境卫生管理部门备案；
（五）按照相关规定和技术标准对餐厨废弃物进行资源化和无害化处理，利用餐厨废弃物生产、加工的产品应当符合国家相关标准；
（六）法律、法规规定的其他要求。
分项义务 · 「餐厨废弃物处理单位应当遵守下列规定：」
-/
def check_ec05bfbecb8b_16 := review .obligation 6
theorem rule_ec05bfbecb8b_16 (xs : List Item) :
    check_ec05bfbecb8b_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ec05bfbecb8b_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ec05bfbecb8b_16 (List.replicate 6 .yes) = .clear := by decide
example : check_ec05bfbecb8b_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_ec05bfbecb8b_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
原文
第二条　本规定适用于本市行政区域内的餐饮服务提供者和餐饮服务从业人员。
本规定所称餐饮服务提供者，是指酒店、餐馆、烘焙店、饮品店、食品小经营店、食品小摊点等通过即时加工制作、商业销售和服务性劳动等，向消费者提供食品或者食品和消费设施的经营主体，以及集中用餐单位、中央厨房和集体用餐配送单位等。
本规定所称餐饮服务从业人员，是指从事加工、备餐、传菜、预包装食品拆封和装盘等接触直接入口食品的工作人员，以及进入专间和专用操作区的工作人员。
地域和事项 · 「本规定适用于本市行政区域内的餐饮服务提供者和餐饮服务从业人员。」
-/
def domain_855b6cf2819d_2 : Domain := ⟨"山西省", "晋中市", "的餐饮服务提供者和餐饮服务从业人员", false⟩
def check_855b6cf2819d_2 := route domain_855b6cf2819d_2
theorem rule_855b6cf2819d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_855b6cf2819d_2 p c fact other = .included ↔ territory domain_855b6cf2819d_2 p c ∧
    fact domain_855b6cf2819d_2.subject = .yes ∧ (domain_855b6cf2819d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_855b6cf2819d_2 p c fact other
example : check_855b6cf2819d_2 "山西省" "晋中市" (fun _ => .yes) .no = .included := by decide
example : check_855b6cf2819d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_855b6cf2819d_2 "山西省" "晋中市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
