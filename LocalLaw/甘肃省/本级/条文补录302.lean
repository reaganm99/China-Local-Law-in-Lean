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

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文
第三十七条　任何单位或者个人在电力电缆线路保护区内，应当遵守下列规定：
（一）不得在电力电缆保护区内堆放垃圾、矿渣、易燃物、易爆物，倾倒酸、碱、盐及其他有害化学物品，兴建建筑物、构筑物或者种植可能危及电力设施安全的植物；
（二）不得在江河电缆保护区内抛锚、拖锚、炸鱼、挖沙；
（三）不得实施其他可能危害电力电缆线路设施的行为。
分项义务 · 「任何单位或者个人在电力电缆线路保护区内，应当遵守下列规定：」
-/
def check_24a561237054_37 := review .obligation 3
theorem rule_24a561237054_37 (xs : List Item) :
    check_24a561237054_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_24a561237054_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_24a561237054_37 (List.replicate 3 .yes) = .clear := by decide
example : check_24a561237054_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_24a561237054_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文
第二条　本省行政区域内矛盾纠纷多元预防化解工作和有关活动，适用本条例。
本条例所称矛盾纠纷多元预防化解，是指通过协同治理，从源头上防范和减少矛盾纠纷产生，运用和解、调解、公证、行政裁决、行政复议、仲裁、诉讼或者法律法规规定的其他方式分层递进、有效处置矛盾纠纷的活动。
法律、行政法规对矛盾纠纷多元预防化解已有规定的，依照其规定。
地域和事项 · 「本省行政区域内矛盾纠纷多元预防化解工作和有关活动，适用本条例。」
-/
def domain_0a64da2d4846_2 : Domain := ⟨"甘肃省", "", "矛盾纠纷多元预防化解工作和有关活动", false⟩
def check_0a64da2d4846_2 := route domain_0a64da2d4846_2
theorem rule_0a64da2d4846_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a64da2d4846_2 p c fact other = .included ↔ territory domain_0a64da2d4846_2 p c ∧
    fact domain_0a64da2d4846_2.subject = .yes ∧ (domain_0a64da2d4846_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a64da2d4846_2 p c fact other
example : check_0a64da2d4846_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_0a64da2d4846_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a64da2d4846_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文
第二条　本省行政区域内知识产权的促进和保护以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
法律、行政法规对知识产权的促进和保护已有规定的，依照其规定。
地域和事项 · 「本省行政区域内知识产权的促进和保护以及相关活动，适用本条例。」
-/
def domain_564b468649c5_2 : Domain := ⟨"甘肃省", "", "知识产权的促进和保护以及相关活动", false⟩
def check_564b468649c5_2 := route domain_564b468649c5_2
theorem rule_564b468649c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_564b468649c5_2 p c fact other = .included ↔ territory domain_564b468649c5_2 p c ∧
    fact domain_564b468649c5_2.subject = .yes ∧ (domain_564b468649c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_564b468649c5_2 p c fact other
example : check_564b468649c5_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_564b468649c5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_564b468649c5_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文
第二条　本省行政区域内的最低生活保障、特困人员供养、受灾人员救助、医疗救助、教育救助、住房救助、就业救助、临时救助以及社会力量参与救助等工作，适用本条例。
地域和事项 · 「本省行政区域内的最低生活保障、特困人员供养、受灾人员救助、医疗救助、教育救助、住房救助、就业救助、临时救助以及社会力量参与救助等工作，适用本条例。」
-/
def domain_341d47226214_2 : Domain := ⟨"甘肃省", "", "的最低生活保障、特困人员供养、受灾人员救助、医疗救助、教育救助、住房救助、就业救助、临时救助以及社会力量参与救助等工作", false⟩
def check_341d47226214_2 := route domain_341d47226214_2
theorem rule_341d47226214_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_341d47226214_2 p c fact other = .included ↔ territory domain_341d47226214_2 p c ∧
    fact domain_341d47226214_2.subject = .yes ∧ (domain_341d47226214_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_341d47226214_2 p c fact other
example : check_341d47226214_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_341d47226214_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_341d47226214_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文
第二条　本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务以及禁毒工作保障等，适用本条例。
本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
法律、行政法规对禁毒工作已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务以及禁毒工作保障等，适用本条例。」
-/
def domain_1856cfe5cbc9_2 : Domain := ⟨"甘肃省", "", "的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务以及禁毒工作保障等", false⟩
def check_1856cfe5cbc9_2 := route domain_1856cfe5cbc9_2
theorem rule_1856cfe5cbc9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1856cfe5cbc9_2 p c fact other = .included ↔ territory domain_1856cfe5cbc9_2 p c ∧
    fact domain_1856cfe5cbc9_2.subject = .yes ∧ (domain_1856cfe5cbc9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1856cfe5cbc9_2 p c fact other
example : check_1856cfe5cbc9_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_1856cfe5cbc9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1856cfe5cbc9_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文
第六条　县级以上人民政府的禁毒委员会，负责组织、协调、指导本行政区域禁毒工作，履行下列职责：
（一）制定禁毒工作规划、计划和工作措施；
（二）宣传禁毒法律、法规和规章，并对实施情况进行检查；
（三）建立健全毒情监测评估和毒情研判通报机制，定期发布毒情形势和变化动态；
（四）督促本级禁毒委员会成员单位和下级禁毒委员会履行禁毒工作职责并组织考核；
（五）协调解决禁毒工作中的重大问题；
（六）执行上级禁毒委员会和本级人民政府赋予的其他职责。
禁毒委员会下设办公室，明确专职工作人员，承担禁毒委员会的日常工作。
分项义务 · 「县级以上人民政府的禁毒委员会，负责组织、协调、指导本行政区域禁毒工作，履行下列职责：」
-/
def check_1856cfe5cbc9_6 := review .obligation 6
theorem rule_1856cfe5cbc9_6 (xs : List Item) :
    check_1856cfe5cbc9_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1856cfe5cbc9_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1856cfe5cbc9_6 (List.replicate 6 .yes) = .clear := by decide
example : check_1856cfe5cbc9_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_1856cfe5cbc9_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文
第三十七条　吸毒成瘾人员有下列情形之一的，由县级以上人民政府公安机关依法作出强制隔离戒毒的决定：
（一）拒绝接受社区戒毒的；
（二）在社区戒毒期间吸食、注射毒品的；
（三）严重违反社区戒毒协议的；
（四）经社区戒毒、强制隔离戒毒后再次吸食、注射毒品的。
对于吸毒成瘾严重，通过社区戒毒难以戒除毒瘾的人员，公安机关可以直接作出强制隔离戒毒的决定。吸毒成瘾人员自愿接受强制隔离戒毒的，经公安机关同意，可以进入强制隔离戒毒场所戒毒。
吸毒成瘾人员被依法决定强制隔离戒毒的，由作出决定的公安机关送交强制隔离戒毒场所执行。
列举情形之一 · 「吸毒成瘾人员有下列情形之一的，由县级以上人民政府公安机关依法作出强制隔离戒毒的决定：」
-/
def check_1856cfe5cbc9_37 := review .alternative 4
theorem rule_1856cfe5cbc9_37 (xs : List Item) :
    check_1856cfe5cbc9_37 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1856cfe5cbc9_37 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1856cfe5cbc9_37 (List.replicate 4 .no) = .clear := by decide
example : check_1856cfe5cbc9_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_1856cfe5cbc9_37 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文
第二条　本省行政区域内开展科学技术普及活动，适用本条例。
本条例所称科学技术普及（以下简称科普）是指以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地域和事项 · 「本省行政区域内开展科学技术普及活动，适用本条例。」
-/
def domain_2745e50a0608_2 : Domain := ⟨"甘肃省", "", "开展科学技术普及活动", false⟩
def check_2745e50a0608_2 := route domain_2745e50a0608_2
theorem rule_2745e50a0608_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2745e50a0608_2 p c fact other = .included ↔ territory domain_2745e50a0608_2 p c ∧
    fact domain_2745e50a0608_2.subject = .yes ∧ (domain_2745e50a0608_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2745e50a0608_2 p c fact other
example : check_2745e50a0608_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_2745e50a0608_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2745e50a0608_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文
第二条　在本省行政区域内开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动，适用本条例。
地域和事项 · 「在本省行政区域内开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动，适用本条例。」
-/
def domain_306315bf40c7_2 : Domain := ⟨"甘肃省", "", "开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动", false⟩
def check_306315bf40c7_2 := route domain_306315bf40c7_2
theorem rule_306315bf40c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_306315bf40c7_2 p c fact other = .included ↔ territory domain_306315bf40c7_2 p c ∧
    fact domain_306315bf40c7_2.subject = .yes ∧ (domain_306315bf40c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_306315bf40c7_2 p c fact other
example : check_306315bf40c7_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_306315bf40c7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_306315bf40c7_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文
第十三条　心理咨询机构及其从业人员提供心理咨询服务，应当遵守下列规定：
(一)向心理咨询来访者告知心理咨询服务的性质以及相关的权利和义务；
(二)发现心理咨询来访者有伤害自身或者危害他人安全倾向的，应当及时通知其监护人或者其他近亲属，并建议其到精神卫生医疗机构就诊；
（三）尊重心理咨询来访者的隐私，不得泄露其相关信息。
分项义务 · 「心理咨询机构及其从业人员提供心理咨询服务，应当遵守下列规定：」
-/
def check_306315bf40c7_13 := review .obligation 3
theorem rule_306315bf40c7_13 (xs : List Item) :
    check_306315bf40c7_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_306315bf40c7_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_306315bf40c7_13 (List.replicate 3 .yes) = .clear := by decide
example : check_306315bf40c7_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_306315bf40c7_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文
第十五条　精神障碍患者的监护人不得虐待、遗弃精神障碍患者，并履行下列职责：
(一)主动督促、陪护疑似精神障碍患者到精神卫生医疗机构就诊，接受治疗；
(二)妥善看护未住院治疗的精神障碍患者，避免其伤害自身或者危害他人安全；
(三)发现精神障碍患者有肇事肇祸行为，立即向所在地居民委员会、村民委员会和派出所报告；
(四)协助精神障碍患者进行康复治疗或者职业技能培训，帮助其融入社会；
(五)支持和配合精神卫生服务机构随访；
(六)及时为符合出院条件的住院精神障碍患者办理出院手续。
分项义务 · 「精神障碍患者的监护人不得虐待、遗弃精神障碍患者，并履行下列职责：」
-/
def check_306315bf40c7_15 := review .obligation 6
theorem rule_306315bf40c7_15 (xs : List Item) :
    check_306315bf40c7_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_306315bf40c7_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_306315bf40c7_15 (List.replicate 6 .yes) = .clear := by decide
example : check_306315bf40c7_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_306315bf40c7_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文
第二条　本条例适用于本省行政区域内的红十字会工作及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的红十字会工作及其相关活动。」
-/
def domain_1fd4b000f950_2 : Domain := ⟨"甘肃省", "", "的红十字会工作及其相关活动", false⟩
def check_1fd4b000f950_2 := route domain_1fd4b000f950_2
theorem rule_1fd4b000f950_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1fd4b000f950_2 p c fact other = .included ↔ territory domain_1fd4b000f950_2 p c ∧
    fact domain_1fd4b000f950_2.subject = .yes ∧ (domain_1fd4b000f950_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1fd4b000f950_2 p c fact other
example : check_1fd4b000f950_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_1fd4b000f950_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1fd4b000f950_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文
第二十三条　保护责任人应当履行下列责任：
（一）开展保养、维护和修缮、修复；
（二）采取日常巡查、防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向有关部门或者所在地乡镇人民政府、街道办事处报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修、宣传；
（五）法律、法规规定的其他职责。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_746700117999_23 := review .obligation 5
theorem rule_746700117999_23 (xs : List Item) :
    check_746700117999_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_746700117999_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_746700117999_23 (List.replicate 5 .yes) = .clear := by decide
example : check_746700117999_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_746700117999_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文
第三十四条　县级以上人民政府统计机构或者有关部门、乡镇人民政府有下列行为之一的，对直接负责的主管人员和其他直接责任人员由任免机关或者监察机关依法给予处分：
（一）违法公布统计资料的；
（二）泄露统计调查对象的商业秘密、个人信息或者提供、泄露在统计调查中获得的能够识别或者推断单个统计调查对象身份的资料的；
（三）违反国家有关规定，造成统计资料毁损、灭失的。
统计人员有前款所列行为之一的，依法给予处分。
列举情形之一 · 「县级以上人民政府统计机构或者有关部门、乡镇人民政府有下列行为之一的，对直接负责的主管人员和其他直接责任人员由任免机关或者监察机关依法给予处分：」
-/
def check_2072d20e77dd_34 := review .alternative 3
theorem rule_2072d20e77dd_34 (xs : List Item) :
    check_2072d20e77dd_34 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_2072d20e77dd_34 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_2072d20e77dd_34 (List.replicate 3 .no) = .clear := by decide
example : check_2072d20e77dd_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_2072d20e77dd_34 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文
第二条　本省行政区域内老年人权益保障以及相关工作，适用本条例。
本条例所称老年人是指六十周岁以上的公民。
法律、行政法规对老年人权益保障已有规定的，依照其规定执行。
地域和事项 · 「本省行政区域内老年人权益保障以及相关工作，适用本条例。」
-/
def domain_7f384622ee36_2 : Domain := ⟨"甘肃省", "", "老年人权益保障以及相关工作", false⟩
def check_7f384622ee36_2 := route domain_7f384622ee36_2
theorem rule_7f384622ee36_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7f384622ee36_2 p c fact other = .included ↔ territory domain_7f384622ee36_2 p c ∧
    fact domain_7f384622ee36_2.subject = .yes ∧ (domain_7f384622ee36_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7f384622ee36_2 p c fact other
example : check_7f384622ee36_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_7f384622ee36_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7f384622ee36_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文
第二条　本条例适用于本省行政区域内各级各类职业学校教育和各种形式的职业培训活动。
地域和事项 · 「本条例适用于本省行政区域内各级各类职业学校教育和各种形式的职业培训活动。」
-/
def domain_19d7ba6ff740_2 : Domain := ⟨"甘肃省", "", "各级各类职业学校教育和各种形式的职业培训活动", false⟩
def check_19d7ba6ff740_2 := route domain_19d7ba6ff740_2
theorem rule_19d7ba6ff740_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_19d7ba6ff740_2 p c fact other = .included ↔ territory domain_19d7ba6ff740_2 p c ∧
    fact domain_19d7ba6ff740_2.subject = .yes ∧ (domain_19d7ba6ff740_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_19d7ba6ff740_2 p c fact other
example : check_19d7ba6ff740_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_19d7ba6ff740_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_19d7ba6ff740_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文
第二条　本省行政区域内自然保护区建设和管理的相关活动，适用本条例。
地域和事项 · 「本省行政区域内自然保护区建设和管理的相关活动，适用本条例。」
-/
def domain_a20a495ffee9_2 : Domain := ⟨"甘肃省", "", "自然保护区建设和管理的相关活动", false⟩
def check_a20a495ffee9_2 := route domain_a20a495ffee9_2
theorem rule_a20a495ffee9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a20a495ffee9_2 p c fact other = .included ↔ territory domain_a20a495ffee9_2 p c ∧
    fact domain_a20a495ffee9_2.subject = .yes ∧ (domain_a20a495ffee9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a20a495ffee9_2 p c fact other
example : check_a20a495ffee9_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_a20a495ffee9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a20a495ffee9_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文
第二条　本条例适用于本省行政区域内的行政执法监督工作。
地域和事项 · 「本条例适用于本省行政区域内的行政执法监督工作。」
-/
def domain_36cd3de60d74_2 : Domain := ⟨"甘肃省", "", "的行政执法监督工作", false⟩
def check_36cd3de60d74_2 := route domain_36cd3de60d74_2
theorem rule_36cd3de60d74_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36cd3de60d74_2 p c fact other = .included ↔ territory domain_36cd3de60d74_2 p c ∧
    fact domain_36cd3de60d74_2.subject = .yes ∧ (domain_36cd3de60d74_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36cd3de60d74_2 p c fact other
example : check_36cd3de60d74_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_36cd3de60d74_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36cd3de60d74_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文
第二条　在本省行政区域内从事计量活动及其监督管理，适用本条例。
本条例所称计量活动，是指制造、修理、安装、进口、销售计量器具，进行计量检定或者校准，使用计量器具、计量单位对商品或者服务进行的计量行为。
法律、行政法规对计量活动及其监督管理已有规定的，依照其规定执行。
地域和事项 · 「在本省行政区域内从事计量活动及其监督管理，适用本条例。」
-/
def domain_93924bd2c634_2 : Domain := ⟨"甘肃省", "", "从事计量活动及其监督管理", false⟩
def check_93924bd2c634_2 := route domain_93924bd2c634_2
theorem rule_93924bd2c634_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93924bd2c634_2 p c fact other = .included ↔ territory domain_93924bd2c634_2 p c ∧
    fact domain_93924bd2c634_2.subject = .yes ∧ (domain_93924bd2c634_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93924bd2c634_2 p c fact other
example : check_93924bd2c634_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_93924bd2c634_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93924bd2c634_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文
第十二条　生产、销售、使用放射性同位素和射线装置的单位，应当遵守下列规定：
（一）成立专门的安全和防护管理机构或者配备专职、兼职安全和防护管理人员，负责辐射安全与防护工作；
（二）建立健全辐射安全与防护管理制度、辐射工作档案和台账，配备必需的监测仪器、辐射防护和应急用品；
（三）按照辐射实践正当化、防护最优化、剂量限制的辐射防护原则，采取必要措施，确保人员和环境安全；
（四）对工作人员进行辐射安全与防护知识培训，经考核合格后方可上岗；
（五）组织有资质的机构进行职业健康体检和个人剂量监测，建立个人剂量档案和健康档案；
（六）向生态环境主管部门提交年度辐射安全与防护自我评估报告。
分项义务 · 「生产、销售、使用放射性同位素和射线装置的单位，应当遵守下列规定：」
-/
def check_45366ff3a45e_12 := review .obligation 6
theorem rule_45366ff3a45e_12 (xs : List Item) :
    check_45366ff3a45e_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_45366ff3a45e_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_45366ff3a45e_12 (List.replicate 6 .yes) = .clear := by decide
example : check_45366ff3a45e_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_45366ff3a45e_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第六十条　车辆变更车道不得影响其他车辆、行人正常通行，并应当遵守下列规定：
（一）让车道内行驶的车辆或者行人先行；
（二）不得一次连续变更二条以上机动车道；
（三）从左右两侧车道向同一车道变更时，右侧车道的车辆让左侧车道的车辆先行。
分项义务 · 「车辆变更车道不得影响其他车辆、行人正常通行，并应当遵守下列规定：」
-/
def check_00d78b626194_60 := review .obligation 3
theorem rule_00d78b626194_60 (xs : List Item) :
    check_00d78b626194_60 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_00d78b626194_60 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_00d78b626194_60 (List.replicate 3 .yes) = .clear := by decide
example : check_00d78b626194_60 (List.replicate 3 .unknown) = .pending := by decide
example : check_00d78b626194_60 (List.replicate 2 .no) = .wrongCount := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第七十条　机动车在道路上停放、临时停车，应当遵守下列规定：
（一）在交通标志、标线规定的道路停车泊位内，按顺行方向依次停放，车身不得超出停车泊位；
（二）借道进出道路停车泊位的，不得妨碍其他车辆或者行人正常通行。
在夜间无路灯照明或者在风、雪、雨、雾、沙尘等低能见度气象条件下，机动车在道路上停放、临时停车的，还应当开启危险报警闪光灯、示廓灯和后位灯。
分项义务 · 「机动车在道路上停放、临时停车，应当遵守下列规定：」
-/
def check_00d78b626194_70 := review .obligation 2
theorem rule_00d78b626194_70 (xs : List Item) :
    check_00d78b626194_70 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_00d78b626194_70 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_00d78b626194_70 (List.replicate 2 .yes) = .clear := by decide
example : check_00d78b626194_70 (List.replicate 2 .unknown) = .pending := by decide
example : check_00d78b626194_70 (List.replicate 1 .no) = .wrongCount := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第七十二条　机动车试车应当遵守下列规定：
（一）按照规定悬挂公安机关交通管理部门核发的试车号牌；
（二）按照公安机关交通管理部门规定的时间、路线进行；
（三）由取得机动车驾驶证一年以上的驾驶人驾驶；
（四）不得搭乘与试车无关的人员；
（五）不得在道路上进行制动测试。
分项义务 · 「机动车试车应当遵守下列规定：」
-/
def check_00d78b626194_72 := review .obligation 5
theorem rule_00d78b626194_72 (xs : List Item) :
    check_00d78b626194_72 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_00d78b626194_72 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_00d78b626194_72 (List.replicate 5 .yes) = .clear := by decide
example : check_00d78b626194_72 (List.replicate 5 .unknown) = .pending := by decide
example : check_00d78b626194_72 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第七十五条　非机动车在道路上行驶应当遵守下列规定：
（一）在非机动车道内行驶；在没有非机动车道的道路上，靠车行道的右侧行驶；
（二）通过有交通信号灯控制的交叉路口，遇有放行信号时，让先于本放行信号放行的车辆、行人先行；
（三）不得在机动车辆之间穿插通行；
（四）不得在车行道上停车滞留；
（五）与相邻行驶的非机动车保持安全距离，在与行人混行的道路上避让行人；
（六）设有转向灯的，应当保持转向灯良好，掉头、转弯前开启转向灯；没有转向灯的，掉头、转弯时，应当采取适当方式进行示意；
（七）人力客运三轮车按照核定的人数载人，人力货运三轮车不得载人。
分项义务 · 「非机动车在道路上行驶应当遵守下列规定：」
-/
def check_00d78b626194_75 := review .obligation 7
theorem rule_00d78b626194_75 (xs : List Item) :
    check_00d78b626194_75 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_00d78b626194_75 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_00d78b626194_75 (List.replicate 7 .yes) = .clear := by decide
example : check_00d78b626194_75 (List.replicate 7 .unknown) = .pending := by decide
example : check_00d78b626194_75 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第八十七条　机动车驾驶人肇事后有下列情形之一的，认定为交通肇事逃逸：
（一）驾驶车辆或者遗弃车辆逃离事故现场的；
（二）报案后不及时抢救伤者或者保护现场，逃离事故现场后又返回的；
（三）将伤者送到医院后，未报案或者未留下真实联系信息离开的；
（四）在接受调查期间逃匿的；
（五）其他应当认定为交通肇事逃逸的。
机动车驾驶人肇事后逃逸，事故现场目击人员和其他知情人员应当向公安机关交通管理部门或者交通警察举报。举报属实的，公安机关交通管理部门应当给予奖励。
列举情形之一 · 「机动车驾驶人肇事后有下列情形之一的，认定为交通肇事逃逸：」
-/
def check_00d78b626194_87 := review .alternative 5
theorem rule_00d78b626194_87 (xs : List Item) :
    check_00d78b626194_87 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_00d78b626194_87 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_00d78b626194_87 (List.replicate 5 .no) = .clear := by decide
example : check_00d78b626194_87 (List.replicate 5 .unknown) = .pending := by decide
example : check_00d78b626194_87 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百一十五条　有下列行为之一的，按以下规定处罚：
（一）未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣期间仍驾驶摩托车、拖拉机、低速载货汽车、三轮汽车的，处五百元罚款；
（二）未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣期间驾驶营运客车的，处二千元罚款；
（三）未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣期间仍驾驶其他机动车的，处一千元罚款。
将三轮汽车、摩托车、拖拉机交由未取得驾驶证或者相应驾驶证被吊销、暂扣的人驾驶的，处二百元罚款；将其他机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的，处五百元罚款。
驾驶与驾驶证载明的准驾车型不相符合的车辆的，按未取得机动车驾驶证给予罚款。
列举情形之一 · 「有下列行为之一的，按以下规定处罚：」
-/
def check_00d78b626194_115 := review .alternative 3
theorem rule_00d78b626194_115 (xs : List Item) :
    check_00d78b626194_115 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_00d78b626194_115 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_00d78b626194_115 (List.replicate 3 .no) = .clear := by decide
example : check_00d78b626194_115 (List.replicate 3 .unknown) = .pending := by decide
example : check_00d78b626194_115 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百二十三条　交通警察有下列行为之一的，依法给予处分：
（一）为不符合法定条件的机动车发放机动车登记证书、号牌、行驶证、检验合格标志的；
（二）批准不符合法定条件的机动车安装、使用警车、消防车、救护车、工程救险车的警报器、标志灯具，喷涂标志图案的；
（三）为不符合驾驶许可条件、未经考试或者考试不合格人员发放机动车驾驶证的；
（四）不执行罚款决定与罚款收缴分离制度或者不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的；
（五）举办或者参与举办驾驶学校或者驾驶培训班、机动车修理厂或者收费停车场等经营活动的；
（六）利用职务上的便利收受他人财物或者谋取其他利益的；
（七）违法扣留车辆、机动车行驶证、驾驶证、车辆号牌的；
（八）使用依法扣留的车辆的；
（九）当场收取罚款不开具罚款收据或者不如实填写罚款额的；
（十）徇私舞弊，不公正处理交通事故的；
（十一）故意刁难，拖延办理机动车牌证的；
（十二）非执行紧急任务时使用警报器、标志灯具的；
（十三）违反规定拦截、检查正常行驶的车辆的；
（十四）非执行紧急公务时拦截搭乘机动车的；
（十五）不履行法定职责的。
公安机关交通管理部门有前款所列行为之一的，对直接负责的主管人员和其他直接责任人员给予相应的处分。
列举情形之一 · 「交通警察有下列行为之一的，依法给予处分：」
-/
def check_00d78b626194_123 := review .alternative 15
theorem rule_00d78b626194_123 (xs : List Item) :
    check_00d78b626194_123 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_00d78b626194_123 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_00d78b626194_123 (List.replicate 15 .no) = .clear := by decide
example : check_00d78b626194_123 (List.replicate 15 .unknown) = .pending := by decide
example : check_00d78b626194_123 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第二十八条　公共汽（电）车客运经营者应当遵守下列规定：
（一）按照核定的线路、站点、车次和时间运营；
（二）为车辆配备线路走向示意图、价格表、乘客须知、禁烟标志、特殊乘客专用座位、监督投诉电话等服务设施和标识；
（三）制定安全运行、进出站台提示、乘运秩序和车辆保洁等服务规范并监督实施；
（四）保持灭火器、安全锤、车门紧急开启装置等安全应急设施齐备完好；
（五）依法应当遵守的其他规定。
分项义务 · 「公共汽（电）车客运经营者应当遵守下列规定：」
-/
def check_1e792596ecdc_28 := review .obligation 5
theorem rule_1e792596ecdc_28 (xs : List Item) :
    check_1e792596ecdc_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1e792596ecdc_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1e792596ecdc_28 (List.replicate 5 .yes) = .clear := by decide
example : check_1e792596ecdc_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_1e792596ecdc_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第二条　本省行政区域内邮政业的规划、建设、服务、市场、安全及监督管理，适用本条例。
地域和事项 · 「本省行政区域内邮政业的规划、建设、服务、市场、安全及监督管理，适用本条例。」
-/
def domain_8bdce6e75612_2 : Domain := ⟨"甘肃省", "", "邮政业的规划、建设、服务、市场、安全及监督管理", false⟩
def check_8bdce6e75612_2 := route domain_8bdce6e75612_2
theorem rule_8bdce6e75612_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8bdce6e75612_2 p c fact other = .included ↔ territory domain_8bdce6e75612_2 p c ∧
    fact domain_8bdce6e75612_2.subject = .yes ∧ (domain_8bdce6e75612_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8bdce6e75612_2 p c fact other
example : check_8bdce6e75612_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_8bdce6e75612_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8bdce6e75612_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第四十一条　快递从业人员驾驶快递专用车辆，除遵守非机动车通行、车辆停放等相关法律法规规定外，还应当遵守下列规定：
（一）按照规定使用实时定位监控装置；
（二）佩戴安全头盔；
（三）不得搭载其他人员；
（四）不得在驾驶室放置货物或者在厢体边侧加挂货物。
禁止驾驶无号牌、行驶证或者伪造、变造、冒用号牌、行驶证的快递专用车辆上道路行驶；禁止驾驶改装、拼装、加装的快递专用车辆上道路行驶。
分项义务 · 「快递从业人员驾驶快递专用车辆，除遵守非机动车通行、车辆停放等相关法律法规规定外，还应当遵守下列规定：」
-/
def check_8bdce6e75612_41 := review .obligation 4
theorem rule_8bdce6e75612_41 (xs : List Item) :
    check_8bdce6e75612_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8bdce6e75612_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8bdce6e75612_41 (List.replicate 4 .yes) = .clear := by decide
example : check_8bdce6e75612_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_8bdce6e75612_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文
第二十六条　将长城段落辟为参观游览区，应当具备下列条件：
（一）安全状况适宜公众参观游览；
（二）有明确的保护机构，已依法划定保护范围、建设控制地带，并已建立保护标志、档案；
（三）有游客承载量评估结果；
（四）符合长城保护规划展示利用要求。
将长城段落辟为参观游览区，应当按照规定向国务院文物主管部门备案。
在参观游览区内举行活动，其人数不得超过核定的游客承载量。
在参观游览区内设置服务项目，应当符合长城保护总体规划和全省长城保护规划的要求。
分项义务 · 「将长城段落辟为参观游览区，应当具备下列条件：」
-/
def check_3652e865cf0c_26 := review .obligation 4
theorem rule_3652e865cf0c_26 (xs : List Item) :
    check_3652e865cf0c_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3652e865cf0c_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3652e865cf0c_26 (List.replicate 4 .yes) = .clear := by decide
example : check_3652e865cf0c_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_3652e865cf0c_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文
第二条　本省行政区域内陇剧的保护传承、人才培养、传播交流、创新发展等活动，适用本条例。
本条例所称陇剧，是指以庆阳市环县一带陇东道情皮影戏为基础，吸收当地以板腔体与曲牌体结合为特征的民间音乐等艺术发展形成的唱腔抒情婉转、嘛簧浑厚悠长的戏曲剧种。
地域和事项 · 「本省行政区域内陇剧的保护传承、人才培养、传播交流、创新发展等活动，适用本条例。」
-/
def domain_41afca0ff24d_2 : Domain := ⟨"甘肃省", "", "陇剧的保护传承、人才培养、传播交流、创新发展等活动", false⟩
def check_41afca0ff24d_2 := route domain_41afca0ff24d_2
theorem rule_41afca0ff24d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41afca0ff24d_2 p c fact other = .included ↔ territory domain_41afca0ff24d_2 p c ∧
    fact domain_41afca0ff24d_2.subject = .yes ∧ (domain_41afca0ff24d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41afca0ff24d_2 p c fact other
example : check_41afca0ff24d_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_41afca0ff24d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41afca0ff24d_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文
第二十条　列入非物质文化遗产代表性项目名录的项目，文化和旅游主管部门应当确定相应的项目保护单位。项目保护单位应当履行下列职责：
（一）制定并实施项目保护与传承计划；
（二）收集项目的实物、资料，并登记、整理、建档；
（三）保护项目相关的实物、资料和场所；
（四）开展项目传承、展示、展演、学术研究等活动；
（五）培养、推荐项目代表性传承人；
（六）为项目传承及相关活动提供必要条件；
（七）定期报告项目保护实施情况，并接受监督；
（八）依法应当履行的其他职责。
分项义务 · 「项目保护单位应当履行下列职责：」
-/
def check_3ff8b573fae6_20 := review .obligation 8
theorem rule_3ff8b573fae6_20 (xs : List Item) :
    check_3ff8b573fae6_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3ff8b573fae6_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3ff8b573fae6_20 (List.replicate 8 .yes) = .clear := by decide
example : check_3ff8b573fae6_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_3ff8b573fae6_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文
第二十八条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关实物、资料；
（三）配合文化和旅游主管部门以及其他有关部门进行非物质文化遗产调查和记录；
（四）参与非物质文化遗产公益性宣传、展示、交流等活动。
代表性传承人无正当理由不履行前款规定义务的，文化和旅游主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人；丧失传承能力的，文化和旅游主管部门可以重新认定该项目的代表性传承人。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_3ff8b573fae6_28 := review .obligation 4
theorem rule_3ff8b573fae6_28 (xs : List Item) :
    check_3ff8b573fae6_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3ff8b573fae6_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3ff8b573fae6_28 (List.replicate 4 .yes) = .clear := by decide
example : check_3ff8b573fae6_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_3ff8b573fae6_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第十五条　县级以上人民政府在本级人民代表大会举行会议时，向大会作关于总预算草案和总预算执行情况的报告。
预算草案及其报告应当包括下列内容：
（一）上一年度预算执行情况；
（二）贯彻落实国家以及本地区国民经济和社会发展重大方针政策、决策部署的主要情况；
（三）一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算安排情况；
（四）部门预算草案情况；
（五）重点支出和重大投资项目预算安排的政策依据、标准、绩效目标和实现措施等情况；
（六）税收返还和转移支付情况；
（七）上一年度政府债券发行、资金使用和偿还、债务风险等情况，本年度举借债务的主要用途、偿债计划以及财政中长期可持续性等情况；
（八）财政管理与改革相关情况；
（九）其他与预算有关的重要情况。
分项义务 · 「预算草案及其报告应当包括下列内容：」
-/
def check_82d8b8c1f167_15 := review .obligation 9
theorem rule_82d8b8c1f167_15 (xs : List Item) :
    check_82d8b8c1f167_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_82d8b8c1f167_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_82d8b8c1f167_15 (List.replicate 9 .yes) = .clear := by decide
example : check_82d8b8c1f167_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_82d8b8c1f167_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第十八条　县级以上人民代表大会会议期间，本级人大财政经济委员会应当根据各代表团和有关专门委员会的审查意见对预算草案进行审查，向本级人民代表大会主席团提出关于总预算草案及上一年总预算执行情况的审查结果报告。
审查结果报告应当包括下列内容：
（一）上一年预算执行的基本情况；
（二）上一年预算执行中存在的主要问题；
（三）对上一年预算执行和落实本级人民代表大会预算决议情况的评价；
（四）本年度预算草案的基本情况；
（五）对本年度预算草案的合法性和可行性的评价；
（六）对本级人民代表大会批准预算草案和预算报告提出建议；
（七）对执行年度预算、改进预算管理、提高预算绩效、加强预算监督等提出意见和建议。
审查结果报告经本级人民代表大会主席团审议通过后，印发全体代表，并在本地主要媒体上公布。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_82d8b8c1f167_18 := review .obligation 7
theorem rule_82d8b8c1f167_18 (xs : List Item) :
    check_82d8b8c1f167_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_82d8b8c1f167_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_82d8b8c1f167_18 (List.replicate 7 .yes) = .clear := by decide
example : check_82d8b8c1f167_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_82d8b8c1f167_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第二十六条　县级以上人大财政经济委员会对预算调整初步方案初步审查后，向本级人大常委会提出关于预算调整的审查报告。
审查报告应当包括下列内容：
（一）预算调整收入和支出的基本情况；
（二）调整方案是否符合有关法律法规的规定；
（三）对调整的理由是否充分作出评价；
（四）对调整的项目和资金安排是否合理作出评价；
（五）涉及政府举借债务的，对本级人民政府和本级人民政府对下分配的新增政府债务限额总规模的合理性作出评价；
（六）对本级人大常委会批准预算调整方案提出建议；
（七）对本级人民政府执行预算调整方案提出意见建议。
分项义务 · 「审查报告应当包括下列内容：」
-/
def check_82d8b8c1f167_26 := review .obligation 7
theorem rule_82d8b8c1f167_26 (xs : List Item) :
    check_82d8b8c1f167_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_82d8b8c1f167_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_82d8b8c1f167_26 (List.replicate 7 .yes) = .clear := by decide
example : check_82d8b8c1f167_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_82d8b8c1f167_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第三十三条　县级以上人大财政经济委员会对决算草案初步审查后，应当向本级人大常委会提出关于决算草案的审查结果报告。报告经常委会会议审议后，在本地主要媒体上公布。
审查结果报告应当包括下列内容：
（一）本级决算收入和支出的基本情况；
（二）对本级决算的总体评价；
（三）对本级人大常委会批准决算提出建议；
（四）本级决算中存在的主要问题；
（五）针对本级决算中存在的问题提出改进意见建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_82d8b8c1f167_33 := review .obligation 5
theorem rule_82d8b8c1f167_33 (xs : List Item) :
    check_82d8b8c1f167_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_82d8b8c1f167_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_82d8b8c1f167_33 (List.replicate 5 .yes) = .clear := by decide
example : check_82d8b8c1f167_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_82d8b8c1f167_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第三十四条　决算草案的报告应当包括下列内容：
（一）贯彻落实国家及本地区国民经济和社会发展重大方针政策和决策部署的主要情况；
（二）重大收支政策落实情况；
（三）收入和支出预算调整及决算情况，收支平衡情况及其与本级人民代表大会批准的上一年预算执行情况报告所反映情况的差异及原因；
（四）政府债务规模、结构、使用、偿还、项目实施绩效情况，重大建设项目资金到位、项目实施、资金管理等阶段性情况；
（五）重点支出和重大投资项目预算的执行情况及资金使用绩效总体情况；
（六）财政管理与改革的推进情况；
（七）其他需要报告的事项。
分项义务 · 「决算草案的报告应当包括下列内容：」
-/
def check_82d8b8c1f167_34 := review .obligation 7
theorem rule_82d8b8c1f167_34 (xs : List Item) :
    check_82d8b8c1f167_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_82d8b8c1f167_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_82d8b8c1f167_34 (List.replicate 7 .yes) = .clear := by decide
example : check_82d8b8c1f167_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_82d8b8c1f167_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第四十条　预算执行情况报告应当包括下列内容：
（一）预算批复情况；
（二）预算收支完成情况；
（三）财政政策执行情况；
（四）重点支出和重大投资项目预算执行情况；
（五）政府债务管理情况；
（六）落实本级人民代表大会批准预算的决议和审议意见情况；
（七）预算执行和管理中存在的主要问题；
（八）下一步拟采取的主要措施；
（九）其他与预算执行相关的情况。
分项义务 · 「预算执行情况报告应当包括下列内容：」
-/
def check_82d8b8c1f167_40 := review .obligation 9
theorem rule_82d8b8c1f167_40 (xs : List Item) :
    check_82d8b8c1f167_40 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_82d8b8c1f167_40 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_82d8b8c1f167_40 (List.replicate 9 .yes) = .clear := by decide
example : check_82d8b8c1f167_40 (List.replicate 9 .unknown) = .pending := by decide
example : check_82d8b8c1f167_40 (List.replicate 8 .no) = .wrongCount := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第二条　本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。」
-/
def domain_32153ea0e1b6_2 : Domain := ⟨"甘肃省", "", "风景名胜区的设立、规划、保护、利用和管理", false⟩
def check_32153ea0e1b6_2 := route domain_32153ea0e1b6_2
theorem rule_32153ea0e1b6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32153ea0e1b6_2 p c fact other = .included ↔ territory domain_32153ea0e1b6_2 p c ∧
    fact domain_32153ea0e1b6_2.subject = .yes ∧ (domain_32153ea0e1b6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32153ea0e1b6_2 p c fact other
example : check_32153ea0e1b6_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_32153ea0e1b6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32153ea0e1b6_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第六条　国家级、省级风景名胜区所在地县级以上人民政府确定的风景名胜区管理机构，负责风景名胜区的保护、利用和统一管理工作，并履行下列职责：
（一）宣传贯彻国家相关法律法规；
（二）保护风景名胜资源和生态环境，维护风景名胜区的自然风貌和人文景观；
（三）协助编制风景名胜区总体规划和详细规划并组织实施；
（四）建设、维护、管理风景名胜区基础设施和公共设施，规范设立风景名胜区标志、安全警示等标牌；
（五）制定风景名胜区管理制度和应急预案，建立健全安全事故和突发事件预防机制，负责风景名胜区游览安全、环境卫生、治安和服务业管理等工作；
（六）做好风景名胜区监管信息系统建设和管理工作；及时发布风景名胜区天气、能见度以及游客流量控制等与旅游相关的信息；
（七）按照规划组织和扶助风景名胜区居民发展具有地方特色的生产和服务事业，保护民族民间传统文化，制止破坏景观、污染环境的行为；
（八）法律法规规定的其他职责。
分项义务 · 「国家级、省级风景名胜区所在地县级以上人民政府确定的风景名胜区管理机构，负责风景名胜区的保护、利用和统一管理工作，并履行下列职责：」
-/
def check_32153ea0e1b6_6 := review .obligation 8
theorem rule_32153ea0e1b6_6 (xs : List Item) :
    check_32153ea0e1b6_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_32153ea0e1b6_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_32153ea0e1b6_6 (List.replicate 8 .yes) = .clear := by decide
example : check_32153ea0e1b6_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_32153ea0e1b6_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第二十六条　食品小摊点从事食品经营，应当遵守下列规定：
（一）具有符合食品卫生条件的食品制作销售设施及密闭的废弃物容器；
（二）使用的食品包装容器、工具和接触食品的售货设施无毒、无害，符合卫生要求；
（三）制作和销售直接入口食品的，应当配备防雨、防尘、防蝇、防虫等设施；
（四）销售散装食品应当在散装食品的容器、外包装标明食品的名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等内容；
（五）生产经营过程中应当保持生熟隔离，防止原辅料、半成品、成品交叉污染；
（六）切配、制作、盛装食品的刀、案、容器等设施设备应当及时清洗、消毒；
（七）及时清理场地，保持环境整洁、卫生，遵守城市市容和环境卫生管理的相关规定。
分项义务 · 「食品小摊点从事食品经营，应当遵守下列规定：」
-/
def check_7331dedaea1a_26 := review .obligation 7
theorem rule_7331dedaea1a_26 (xs : List Item) :
    check_7331dedaea1a_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7331dedaea1a_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7331dedaea1a_26 (List.replicate 7 .yes) = .clear := by decide
example : check_7331dedaea1a_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_7331dedaea1a_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第五条　天水市人民政府设立的麦积山风景名胜区管理委员会（以下简称“管委会”），行使行政管理职权，具体负责麦积山风景名胜区的保护、利用和统一管理工作，履行下列职责：
（一）保护风景名胜资源和生态环境，维护风景名胜区自然风貌和人文景观；
（二）协助有关部门编制风景名胜区规划并组织实施；
（三）会同有关部门和单位做好植树造林、护林防火、草原管护、防治病虫害、防止外来物种入侵、防治地质灾害等工作；
（四）监督风景名胜区内文物保护、森林管理、草原管护、村镇建设、道路建设、水利建设等专项规划的实施；
（五）建设、维护和管理风景名胜区内的基础设施和公共设施，改善交通、服务和游览条件；
（六）依照有关法律、法规和风景名胜区规划，采用招标等公平竞争的方式确定交通、服务、旅游等项目的经营者；
（七）维护风景名胜区游览秩序，负责安全保障管理；
（八）法律和法规规定的其他职责。
分项义务 · 「天水市人民政府设立的麦积山风景名胜区管理委员会（以下简称“管委会”），行使行政管理职权，具体负责麦积山风景名胜区的保护、利用和统一管理工作，履行下列职责：」
-/
def check_d24f97614274_5 := review .obligation 8
theorem rule_d24f97614274_5 (xs : List Item) :
    check_d24f97614274_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d24f97614274_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d24f97614274_5 (List.replicate 8 .yes) = .clear := by decide
example : check_d24f97614274_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_d24f97614274_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第十一条　在风景名胜区内禁止从事下列行为：
（一）乱扔垃圾或者未按规定倾倒、堆放建筑垃圾和生活垃圾；
（二）散放牲畜，违法放牧；
（三）在禁火区域内燃放带有明火的空中飘移物、焚烧垃圾秸秆、户外生火烧炭、吸烟、燃放烟花爆竹等行为；
（四）建设畜禽养殖场、养殖小区；
（五）开山、采石、采砂、取土、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（六）向水体、土地排放污水或者倾倒有毒、有害物质，污染环境；
（七）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（八）猎捕、伤害野生保护动物，破坏野生植物资源；
（九）在景观或者设施上刻划、涂污；
（十）非法占用风景名胜区土地；
（十一）采伐、毁坏古树名木；
（十二）未经许可进入非开放区和封闭轮休区游览或者进行露营、探险、攀岩等活动；
（十三）其他损害风景名胜区景观、文物古迹、生态环境和公共服务设施的行为。
分项禁止 · 「在风景名胜区内禁止从事下列行为：」
-/
def check_d24f97614274_11 := review .prohibition 13
theorem rule_d24f97614274_11 (xs : List Item) :
    check_d24f97614274_11 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_d24f97614274_11 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_d24f97614274_11 (List.replicate 13 .no) = .clear := by decide
example : check_d24f97614274_11 (List.replicate 13 .unknown) = .pending := by decide
example : check_d24f97614274_11 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文
第二条　本省行政区域内的鼠疫预防和控制工作，适用本条例。
地域和事项 · 「本省行政区域内的鼠疫预防和控制工作，适用本条例。」
-/
def domain_56fc0a052800_2 : Domain := ⟨"甘肃省", "", "的鼠疫预防和控制工作", false⟩
def check_56fc0a052800_2 := route domain_56fc0a052800_2
theorem rule_56fc0a052800_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56fc0a052800_2 p c fact other = .included ↔ territory domain_56fc0a052800_2 p c ∧
    fact domain_56fc0a052800_2.subject = .yes ∧ (domain_56fc0a052800_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56fc0a052800_2 p c fact other
example : check_56fc0a052800_2 "甘肃省" "" (fun _ => .yes) .no = .included := by decide
example : check_56fc0a052800_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56fc0a052800_2 "甘肃省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
