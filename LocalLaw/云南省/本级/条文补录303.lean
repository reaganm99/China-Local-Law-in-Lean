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

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文
第二条　在本省行政区域内从事防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。」
-/
def domain_d4cbab675a47_2 : Domain := ⟨"云南省", "", "从事防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动", false⟩
def check_d4cbab675a47_2 := route domain_d4cbab675a47_2
theorem rule_d4cbab675a47_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4cbab675a47_2 p c fact other = .included ↔ territory domain_d4cbab675a47_2 p c ∧
    fact domain_d4cbab675a47_2.subject = .yes ∧ (domain_d4cbab675a47_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4cbab675a47_2 p c fact other
example : check_d4cbab675a47_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d4cbab675a47_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4cbab675a47_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第十二条　昆明市人民政府承担阳宗海保护治理主体责任，统筹推进阳宗海保护区生态保护与经济社会的协调发展，并履行下列职责：
（一）组织实施水污染防治规划以及落实重点水污染物排放总量控制制度；
（二）指导、协调、督促有关部门履行保护和管理职责；
（三）建立保护投入机制和落实生态产品价值实现机制、生态保护补偿机制；
（四）安排下达综合治理工作任务，建立并组织实施保护、管理和生态修复目标责任制、考核奖惩制、责任追究制；
（五）批准阳宗海保护治理规划、阳宗海流域国土空间保护和科学利用等专项规划；
（六）负责土地、森林等自然资源的保护和管理；
（七）法律、法规和省人民政府规定的其他职责。
分项义务 · 「昆明市人民政府承担阳宗海保护治理主体责任，统筹推进阳宗海保护区生态保护与经济社会的协调发展，并履行下列职责：」
-/
def check_a6c1c93fcfac_12 := review .obligation 7
theorem rule_a6c1c93fcfac_12 (xs : List Item) :
    check_a6c1c93fcfac_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a6c1c93fcfac_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a6c1c93fcfac_12 (List.replicate 7 .yes) = .clear := by decide
example : check_a6c1c93fcfac_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_a6c1c93fcfac_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第十三条　昆明阳宗海管理机构（以下简称管理机构）由昆明市人民政府领导和管理，履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策，制定有关管理制度和措施；
（二）编制并组织实施阳宗海保护区的经济社会发展规划、阳宗海保护治理规划以及阳宗海流域国土空间保护和科学利用等专项规划；
（三）拟定国土空间规划，依法按照程序报批实施；
（四）负责阳宗海保护区的经济、社会事务和城乡建设等各项行政管理工作，具体办理涉及昆明市宜良县汤池街道、呈贡区七甸街道和玉溪市澄江市阳宗镇的土地、森林资源等审批事项，并按照程序依法报批；
（五）负责阳宗海保护区水污染防治及生态环境的保护治理；
（六）组织开展阳宗海保护、治理、生态修复和合理开发利用的科学技术研究和成果应用；
（七）负责阳宗海保护区社会管理和为民服务体系建设；
（八）法律、法规和昆明市人民政府规定的其他职责。
分项义务 · 「昆明阳宗海管理机构（以下简称管理机构）由昆明市人民政府领导和管理，履行下列职责：」
-/
def check_a6c1c93fcfac_13 := review .obligation 8
theorem rule_a6c1c93fcfac_13 (xs : List Item) :
    check_a6c1c93fcfac_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a6c1c93fcfac_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a6c1c93fcfac_13 (List.replicate 8 .yes) = .clear := by decide
example : check_a6c1c93fcfac_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_a6c1c93fcfac_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第十五条　阳宗海保护区内各镇人民政府、街道办事处按照属地管理原则，在本行政区域内履行下列职责：
（一）宣传与阳宗海保护有关的法律、法规、规章和政策；
（二）实施阳宗海保护治理的规划、方案和措施；
（三）协助开展阳宗海保护区内行政执法工作，配合查处有关违法行为；
（四）防治面源污染、控制阳宗海及入湖河道沿岸污染源；
（五）按照规定处理污水、生活垃圾及其他固体废物；
（六）负责入湖河道、沟渠的管护和保洁工作；
（七）法律、法规和管理机构规定的其他职责。
指导阳宗海保护区内的村（居）民委员会协助开展阳宗海保护工作，及时上报所发现的污染或者破坏湖泊生态环境的行为。
鼓励将阳宗海保护要求纳入村规民约（居民公约），引导村（居）民遵守阳宗海保护有关法律法规，参与阳宗海保护活动。
分项义务 · 「阳宗海保护区内各镇人民政府、街道办事处按照属地管理原则，在本行政区域内履行下列职责：」
-/
def check_a6c1c93fcfac_15 := review .obligation 7
theorem rule_a6c1c93fcfac_15 (xs : List Item) :
    check_a6c1c93fcfac_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a6c1c93fcfac_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a6c1c93fcfac_15 (List.replicate 7 .yes) = .clear := by decide
example : check_a6c1c93fcfac_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_a6c1c93fcfac_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文
第二十一条　在生态保护核心区内的区域、生态保护缓冲区和绿色发展区内的主要入湖河道及其两侧水平外延20米以内的区域，禁止下列行为：
（一）新建、改建、扩建建（构）筑物或者设施，符合本条例第二十条规定的除外；
（二）填湖、围湖造田造地等侵占水体、缩小水面的行为；
（三）违法利用、占用河湖岸线；
（四）露营、野炊、烧烤、篝火；
（五）在划定区域外搭棚、摆摊、设点经营；
（六）围堰、网箱、围栏（网）养殖，暂养水生生物；
（七）使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法捕捞，或者使用禁用的渔具、捕捞方法和不符合规定的网具捕捞；
（八）擅自采捞对净化水质有益的水草、底栖生物和其他水生生物；
（九）乱扔垃圾，设置、张贴商业广告；
（十）在阳宗海水体、入湖河道、湿地清洗车辆、宠物、畜禽、农产品、生产生活用具和其他可能污染水体的物品；
（十一）违反规定垂钓；
（十二）生态保护缓冲区禁止的行为。
分项禁止 · 「在生态保护核心区内的区域、生态保护缓冲区和绿色发展区内的主要入湖河道及其两侧水平外延20米以内的区域，禁止下列行为：」
-/
def check_a6c1c93fcfac_21 := review .prohibition 12
theorem rule_a6c1c93fcfac_21 (xs : List Item) :
    check_a6c1c93fcfac_21 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_a6c1c93fcfac_21 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_a6c1c93fcfac_21 (List.replicate 12 .no) = .clear := by decide
example : check_a6c1c93fcfac_21 (List.replicate 12 .unknown) = .pending := by decide
example : check_a6c1c93fcfac_21 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文
第二条　本省行政区域内非物质文化遗产的保护，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护，适用本条例。」
-/
def domain_f5ea3bef7e3b_2 : Domain := ⟨"云南省", "", "非物质文化遗产的保护", false⟩
def check_f5ea3bef7e3b_2 := route domain_f5ea3bef7e3b_2
theorem rule_f5ea3bef7e3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5ea3bef7e3b_2 p c fact other = .included ↔ territory domain_f5ea3bef7e3b_2 p c ∧
    fact domain_f5ea3bef7e3b_2.subject = .yes ∧ (domain_f5ea3bef7e3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5ea3bef7e3b_2 p c fact other
example : check_f5ea3bef7e3b_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f5ea3bef7e3b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5ea3bef7e3b_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文
第二条　本省行政区域内非税收入的征收管理、资金管理、票据管理及其监督检查等活动，适用本条例。
地域和事项 · 「本省行政区域内非税收入的征收管理、资金管理、票据管理及其监督检查等活动，适用本条例。」
-/
def domain_177328e32259_2 : Domain := ⟨"云南省", "", "非税收入的征收管理、资金管理、票据管理及其监督检查等活动", false⟩
def check_177328e32259_2 := route domain_177328e32259_2
theorem rule_177328e32259_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_177328e32259_2 p c fact other = .included ↔ territory domain_177328e32259_2 p c ∧
    fact domain_177328e32259_2.subject = .yes ∧ (domain_177328e32259_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_177328e32259_2 p c fact other
example : check_177328e32259_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_177328e32259_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_177328e32259_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文
第十条　执收单位应当履行下列职责：
（一）依法公告非税收入的征收项目、依据、范围、标准、时间、程序和举报电话；
（二）及时足额征收和上缴非税收入；
（三）办理相关退付手续；
（四）按照规定编制、报送非税收入年度预算草案；
（五）报送非税收入征收的基础信息等情况；
（六）接受财政、审计等有关部门的监督，如实反映情况，并提供相关账证、报表、票据等资料。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_177328e32259_10 := review .obligation 6
theorem rule_177328e32259_10 (xs : List Item) :
    check_177328e32259_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_177328e32259_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_177328e32259_10 (List.replicate 6 .yes) = .clear := by decide
example : check_177328e32259_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_177328e32259_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文
第三十八条　人大财经委向本级人大常委会提出关于本级预算调整方案的审查结果报告。
审查结果报告应当包括下列内容：
（一）对预算调整方案是否符合预算法作出评价；
（二）对预算调整的事项是否可行作出评价；
（三）对本级人大常委会批准预算调整方案提出建议；
（四）对执行调整预算提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_e7cdf2e70fbc_38 := review .obligation 4
theorem rule_e7cdf2e70fbc_38 (xs : List Item) :
    check_e7cdf2e70fbc_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e7cdf2e70fbc_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e7cdf2e70fbc_38 (List.replicate 4 .yes) = .clear := by decide
example : check_e7cdf2e70fbc_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_e7cdf2e70fbc_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文
第四十六条　人大财经委向本级人大常委会提出关于本级决算草案的审查结果报告。
审查结果报告应当包括下列内容：
（一）对上一年预算执行和落实本级人民代表大会有关预算决议的情况作出评价；
（二）对审计部门开展上一年预算执行、决算草案和其他财政收支审计工作情况作出评价；
（三）对本级人大常委会批准决算草案提出建议；
（四）对改进预决算管理、提高预算绩效、加强审计监督和审计查出问题整改等方面提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_e7cdf2e70fbc_46 := review .obligation 4
theorem rule_e7cdf2e70fbc_46 (xs : List Item) :
    check_e7cdf2e70fbc_46 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e7cdf2e70fbc_46 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e7cdf2e70fbc_46 (List.replicate 4 .yes) = .clear := by decide
example : check_e7cdf2e70fbc_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_e7cdf2e70fbc_46 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文
第三十九条　有下列情形之一的，公安机关、人民检察院、人民法院应当对未成年人的家庭教育情况进行评估，并根据评估结果对未成年人的父母或者其他监护人提出改进家庭教育意见，必要时可责令其接受家庭教育指导：
（一）因犯罪情节轻微被人民检察院作出不起诉决定，或者被人民检察院依法作出附条件不起诉决定的；
（二）被依法追究刑事责任或者因未达到刑事责任年龄不予刑事处罚的；
（三）未成年人遭受父母或者其他监护人侵害的；
（四）应当接受家庭教育指导的其他情形。
在案件办理过程中发现父母或者其他监护人存在管教不严、监护缺位等问题导致未成年人违法犯罪或者受到侵害的，可以向监护人发出督促监护令。
列举情形之一 · 「有下列情形之一的，公安机关、人民检察院、人民法院应当对未成年人的家庭教育情况进行评估，并根据评估结果对未成年人的父母或者其他监护人提出改进家庭教育意见，必要时可责令其接受家庭教育指导：」
-/
def check_ad2cf94bfbcd_39 := review .alternative 4
theorem rule_ad2cf94bfbcd_39 (xs : List Item) :
    check_ad2cf94bfbcd_39 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ad2cf94bfbcd_39 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ad2cf94bfbcd_39 (List.replicate 4 .no) = .clear := by decide
example : check_ad2cf94bfbcd_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_ad2cf94bfbcd_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文
第四十五条　社区矫正机构应当对接受社区矫正的未成年人履行下列职责：
（一）针对未成年人的年龄、心理特点、成长经历、犯罪原因、家庭监护教育条件等情况，采取有益其身心健康的监督管理措施，开展思想、法治、道德教育和心理辅导；
（二）协调教育行政、人力资源和社会保障等相关部门，为未成年人在就学、就业创业等方面提供帮助和指导；
（三）督促、帮助未成年人父母或者其他监护人履行监护职责，承担抚养、管教等义务；
（四）其他有利于未成年人融入社会的必要措施。
接受社区矫正的未成年人父母或者其他监护人、学校、村（居）民委员会等，应当协助做好社区矫正工作。
分项义务 · 「社区矫正机构应当对接受社区矫正的未成年人履行下列职责：」
-/
def check_ad2cf94bfbcd_45 := review .obligation 4
theorem rule_ad2cf94bfbcd_45 (xs : List Item) :
    check_ad2cf94bfbcd_45 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ad2cf94bfbcd_45 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ad2cf94bfbcd_45 (List.replicate 4 .yes) = .clear := by decide
example : check_ad2cf94bfbcd_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_ad2cf94bfbcd_45 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文
第二条　本省行政区域内风景名胜区的规划和建设、保护和利用、监督和管理等活动，适用本条例。
本条例所称风景名胜区，是指经国务院和省人民政府批准的具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行科学、文化活动的区域。
地域和事项 · 「本省行政区域内风景名胜区的规划和建设、保护和利用、监督和管理等活动，适用本条例。」
-/
def domain_4527826d65d0_2 : Domain := ⟨"云南省", "", "风景名胜区的规划和建设、保护和利用、监督和管理等活动", false⟩
def check_4527826d65d0_2 := route domain_4527826d65d0_2
theorem rule_4527826d65d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4527826d65d0_2 p c fact other = .included ↔ territory domain_4527826d65d0_2 p c ∧
    fact domain_4527826d65d0_2.subject = .yes ∧ (domain_4527826d65d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4527826d65d0_2 p c fact other
example : check_4527826d65d0_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4527826d65d0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4527826d65d0_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
