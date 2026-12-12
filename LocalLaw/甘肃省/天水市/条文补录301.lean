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

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文
第三条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作和从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本市治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_ff11cf0aafc1_3 := review .obligation 7
theorem rule_ff11cf0aafc1_3 (xs : List Item) :
    check_ff11cf0aafc1_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ff11cf0aafc1_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ff11cf0aafc1_3 (List.replicate 7 .yes) = .clear := by decide
example : check_ff11cf0aafc1_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_ff11cf0aafc1_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文
第二条　本市行政区域内伏羲文化的保护管理、传承利用等活动，适用本条例。
地域和事项 · 「本市行政区域内伏羲文化的保护管理、传承利用等活动，适用本条例。」
-/
def domain_ca3df2e419b8_2 : Domain := ⟨"甘肃省", "天水市", "伏羲文化的保护管理、传承利用等活动", false⟩
def check_ca3df2e419b8_2 := route domain_ca3df2e419b8_2
theorem rule_ca3df2e419b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca3df2e419b8_2 p c fact other = .included ↔ territory domain_ca3df2e419b8_2 p c ∧
    fact domain_ca3df2e419b8_2.subject = .yes ∧ (domain_ca3df2e419b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca3df2e419b8_2 p c fact other
example : check_ca3df2e419b8_2 "甘肃省" "天水市" (fun _ => .yes) .no = .included := by decide
example : check_ca3df2e419b8_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca3df2e419b8_2 "甘肃省" "天水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第十条　农业农村（畜牧兽医）部门履行下列职责：
（一）负责犬只检疫、免疫工作，并建立免疫档案；
（二）设置便民犬只免疫点，出具免疫证明；
（三）监管犬只诊疗、养殖等活动；
（四）审查监督犬只留检收容场所动物防疫工作；
（五）其他依法应当履行的职责。
分项义务 · 「农业农村（畜牧兽医）部门履行下列职责：」
-/
def check_00d8551127d1_10 := review .obligation 5
theorem rule_00d8551127d1_10 (xs : List Item) :
    check_00d8551127d1_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_00d8551127d1_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_00d8551127d1_10 (List.replicate 5 .yes) = .clear := by decide
example : check_00d8551127d1_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_00d8551127d1_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第十八条　严格管理区内单位和个人申请办理养犬登记的，应当提供下列材料：
（一）单位主体资格证明、法定代表人或者单位负责人身份证明；
（二）养犬人身份证明；
（三）房屋产权证或者房屋租赁合同，单位独立的养犬设施证明；
（四）犬只免疫证明；
（五）犬只站立侧面全身彩色照片。
委托他人办理的提供委托书和被委托人身份证明，饲养扶助犬、导盲犬的提供养犬人残疾证明。
分项义务 · 「严格管理区内单位和个人申请办理养犬登记的，应当提供下列材料：」
-/
def check_00d8551127d1_18 := review .obligation 5
theorem rule_00d8551127d1_18 (xs : List Item) :
    check_00d8551127d1_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_00d8551127d1_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_00d8551127d1_18 (List.replicate 5 .yes) = .clear := by decide
example : check_00d8551127d1_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_00d8551127d1_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第二十九条　养犬人应当遵守下列规定：
（一）按照规定进行犬只免疫并办理养犬登记；
（二）饲养犬只不得干扰他人生活，不得放任、驱使犬只恐吓、伤害他人；
（三）不得涂改、倒卖、出租、出借或者以其他形式非法转让养犬登记证及相关证明；
（四）不得遗弃、虐待或者擅自处死犬只；
（五）一般管理区内饲养烈性犬只的，应当拴养、圈养，因免疫、诊疗等原因需要进入严格管理区的，应当将其装入犬袋或者犬笼；
（六）法律法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_00d8551127d1_29 := review .obligation 6
theorem rule_00d8551127d1_29 (xs : List Item) :
    check_00d8551127d1_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_00d8551127d1_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_00d8551127d1_29 (List.replicate 6 .yes) = .clear := by decide
example : check_00d8551127d1_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_00d8551127d1_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文
第三十条　携犬出户时，在严格管理区内应当遵守下列规定：
（一）在犬只颈部佩戴智能犬牌；
（二）用一点五米以内的犬绳牵领犬只，并为大型犬只佩戴嘴套；
（三）在楼道、电梯及其他拥挤场合，怀抱犬只或者收紧犬绳、贴身携带犬只；
（四）不得由十四周岁以下未成年人单独携带大型犬只；
（五）注意避让老年人、残疾人、孕妇和儿童；
（六）即时清理犬只排泄的粪便；
（七）有效制止犬只持续吠叫；
（八）不得携带犬只进入禁止进入的区域；
（九）不得乘坐除小型出租汽车以外的公共交通工具；乘坐小型出租汽车的，应当征得驾驶人员同意，并将犬只装入犬袋、犬笼，或者怀抱；
（十）不得放任犬只影响城市道路交通秩序和安全；
（十一）法律法规的其他规定。
盲人携带导盲犬、肢体重度残疾人携带扶助犬的，不受前款第五项、第六项、第八项、第九项的限制。
分项义务 · 「携犬出户时，在严格管理区内应当遵守下列规定：」
-/
def check_00d8551127d1_30 := review .obligation 11
theorem rule_00d8551127d1_30 (xs : List Item) :
    check_00d8551127d1_30 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_00d8551127d1_30 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_00d8551127d1_30 (List.replicate 11 .yes) = .clear := by decide
example : check_00d8551127d1_30 (List.replicate 11 .unknown) = .pending := by decide
example : check_00d8551127d1_30 (List.replicate 10 .no) = .wrongCount := by decide

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文
第二条　本市行政区域内古树名木的保护管理，适用本条例。
地域和事项 · 「本市行政区域内古树名木的保护管理，适用本条例。」
-/
def domain_218e73942c8d_2 : Domain := ⟨"甘肃省", "天水市", "古树名木的保护管理", false⟩
def check_218e73942c8d_2 := route domain_218e73942c8d_2
theorem rule_218e73942c8d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_218e73942c8d_2 p c fact other = .included ↔ territory domain_218e73942c8d_2 p c ∧
    fact domain_218e73942c8d_2.subject = .yes ∧ (domain_218e73942c8d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_218e73942c8d_2 p c fact other
example : check_218e73942c8d_2 "甘肃省" "天水市" (fun _ => .yes) .no = .included := by decide
example : check_218e73942c8d_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_218e73942c8d_2 "甘肃省" "天水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文
第八条　大地湾遗址保护管理机构负责遗址日常保护管理、展示利用等工作，并履行下列职责：
（一）参与大地湾遗址保护规划的编制，并负责实施；
（二）做好文物资源调查、登记，建立文物遗址保护记录档案；
（三）协助开展大地湾遗址的考古调查、勘探、发掘等工作；
（四）组织遗址内出土文物的征集、收藏和展示，开展学术研究、宣传教育和文化交流等工作；
（五）配备并维护防火、防盗、防洪、防震、防自然损坏等设施设备；
（六）对大地湾遗址保护区划内的规划建设项目提出意见；
（七）其他与遗址保护、管理和利用有关的工作。
分项义务 · 「大地湾遗址保护管理机构负责遗址日常保护管理、展示利用等工作，并履行下列职责：」
-/
def check_a1631e0166f2_8 := review .obligation 7
theorem rule_a1631e0166f2_8 (xs : List Item) :
    check_a1631e0166f2_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a1631e0166f2_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a1631e0166f2_8 (List.replicate 7 .yes) = .clear := by decide
example : check_a1631e0166f2_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_a1631e0166f2_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文
第二条　本条例适用于本市行政区域内文明行为的促进及相关工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内文明行为的促进及相关工作。」
-/
def domain_0b7f46101442_2 : Domain := ⟨"甘肃省", "天水市", "文明行为的促进及相关工作", false⟩
def check_0b7f46101442_2 := route domain_0b7f46101442_2
theorem rule_0b7f46101442_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b7f46101442_2 p c fact other = .included ↔ territory domain_0b7f46101442_2 p c ∧
    fact domain_0b7f46101442_2.subject = .yes ∧ (domain_0b7f46101442_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b7f46101442_2 p c fact other
example : check_0b7f46101442_2 "甘肃省" "天水市" (fun _ => .yes) .no = .included := by decide
example : check_0b7f46101442_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b7f46101442_2 "甘肃省" "天水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文
第二条　本市行政区域内武山旋鼓舞的保护传承活动，适用本条例。
本条例所称武山旋鼓舞，是指流传在武山县域内以击打羊皮鼓为表现形式的民间舞蹈。
武山旋鼓舞保护传承对象包括：武山旋鼓舞的表演技艺、舞谱、鼓具制作技艺、器乐及相关的民俗、口头传说和文字记录等。
地域和事项 · 「本市行政区域内武山旋鼓舞的保护传承活动，适用本条例。」
-/
def domain_d69c52f8a0f0_2 : Domain := ⟨"甘肃省", "天水市", "武山旋鼓舞的保护传承活动", false⟩
def check_d69c52f8a0f0_2 := route domain_d69c52f8a0f0_2
theorem rule_d69c52f8a0f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d69c52f8a0f0_2 p c fact other = .included ↔ territory domain_d69c52f8a0f0_2 p c ∧
    fact domain_d69c52f8a0f0_2.subject = .yes ∧ (domain_d69c52f8a0f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d69c52f8a0f0_2 p c fact other
example : check_d69c52f8a0f0_2 "甘肃省" "天水市" (fun _ => .yes) .no = .included := by decide
example : check_d69c52f8a0f0_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d69c52f8a0f0_2 "甘肃省" "天水市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文
第五条　武山县人民政府文化和旅游主管部门负责武山旋鼓舞保护传承工作，并履行下列职责：
（一）会同有关部门编制武山旋鼓舞保护传承专项规划；
（二）建立武山旋鼓舞档案及相关数据库，档案及数据信息除依法保密的外，应当公开，便于公众查阅；
（三）开展武山旋鼓舞的调查、认定、记录、建档等工作；
（四）建立保护传承专家库和工作机制，并组织专家参与武山旋鼓舞的调查、评审、政策咨询等工作。
市、武山县人民政府发展改革、财政、教育、商务等部门在职责范围内做好武山旋鼓舞保护传承工作。
分项义务 · 「武山县人民政府文化和旅游主管部门负责武山旋鼓舞保护传承工作，并履行下列职责：」
-/
def check_d69c52f8a0f0_5 := review .obligation 4
theorem rule_d69c52f8a0f0_5 (xs : List Item) :
    check_d69c52f8a0f0_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d69c52f8a0f0_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d69c52f8a0f0_5 (List.replicate 4 .yes) = .clear := by decide
example : check_d69c52f8a0f0_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_d69c52f8a0f0_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文
第十一条　武山旋鼓舞代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善整理、保存与武山旋鼓舞相关的实物、资料；
（三）配合有关部门开展相关的调查和记录；
（四）参与公益性宣传、展示、交流等活动。
分项义务 · 「武山旋鼓舞代表性传承人应当履行下列义务：」
-/
def check_d69c52f8a0f0_11 := review .obligation 4
theorem rule_d69c52f8a0f0_11 (xs : List Item) :
    check_d69c52f8a0f0_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d69c52f8a0f0_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d69c52f8a0f0_11 (List.replicate 4 .yes) = .clear := by decide
example : check_d69c52f8a0f0_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_d69c52f8a0f0_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文
第二条　本市行政区域内渭河流域的生态保护和高质量发展各类活动，适用本条例。
本条例所称渭河流域，是指渭河干流、支流、湖泊、水库的集水区域所涉及本市的秦州、麦积、武山、甘谷、秦安、清水、张家川县级行政区域。
法律、法规对渭河流域生态保护和高质量发展各类活动已有规定的，依照其规定执行。
地域和事项 · 「本市行政区域内渭河流域的生态保护和高质量发展各类活动，适用本条例。」
-/
def domain_0deb042d1e21_2 : Domain := ⟨"甘肃省", "天水市", "渭河流域的生态保护和高质量发展各类活动", false⟩
def check_0deb042d1e21_2 := route domain_0deb042d1e21_2
theorem rule_0deb042d1e21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0deb042d1e21_2 p c fact other = .included ↔ territory domain_0deb042d1e21_2 p c ∧
    fact domain_0deb042d1e21_2.subject = .yes ∧ (domain_0deb042d1e21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0deb042d1e21_2 p c fact other
example : check_0deb042d1e21_2 "甘肃省" "天水市" (fun _ => .yes) .no = .included := by decide
example : check_0deb042d1e21_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0deb042d1e21_2 "甘肃省" "天水市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
