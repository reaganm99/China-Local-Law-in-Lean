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

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文
第十三条　市人民政府设立扬州古城保护委员会，负责扬州古城保护工作的统筹、指导、协调、监督。
扬州古城保护委员会履行下列职责：
（一）研究扬州古城保护、管理和利用的政策；
（二）审查扬州古城保护相关规划；
（三）督促扬州古城保护专项资金的落实和使用；
（四）审查扬州古城保护名录；
（五）审查扬州古城保护年度建设项目计划；
（六）指导、协调扬州古城保护方面重大突发事件的处理；
（七）检查、督促广陵区人民政府、邗江区人民政府、蜀冈—瘦西湖风景名胜区管理委员会和市人民政府相关部门的扬州古城保护工作；
（八）市人民政府赋予的有关扬州古城保护的其他职责。
扬州古城保护委员会由市人民政府和广陵区人民政府、邗江区人民政府、蜀冈-瘦西湖风景名胜区管理委员会以及市人民政府相关部门的负责人组成，其产生、任期和议事规则由市人民政府确定。
分项义务 · 「扬州古城保护委员会履行下列职责：」
-/
def check_234192e19514_13 := review .obligation 8
theorem rule_234192e19514_13 (xs : List Item) :
    check_234192e19514_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_234192e19514_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_234192e19514_13 (List.replicate 8 .yes) = .clear := by decide
example : check_234192e19514_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_234192e19514_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文
第十四条　扬州市古城保护办公室（以下简称市古城办）负责扬州古城保护委员会的日常工作，履行下列职责：
（一）组织编制扬州古城保护名录；
（二）编制扬州古城保护年度建设项目计划；
（三）开展扬州古城保护工作的监督检查；
（四）宣传、贯彻有关法律法规；
（五）市人民政府明确的与扬州古城保护相关的其他职责。
分项义务 · 「扬州市古城保护办公室（以下简称市古城办）负责扬州古城保护委员会的日常工作，履行下列职责：」
-/
def check_234192e19514_14 := review .obligation 5
theorem rule_234192e19514_14 (xs : List Item) :
    check_234192e19514_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_234192e19514_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_234192e19514_14 (List.replicate 5 .yes) = .clear := by decide
example : check_234192e19514_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_234192e19514_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文
第二十八条　明清历史城区建设活动应当遵守下列规定：
（一）历史文化街区内确需建设的基础设施和公共服务设施应尽可能利用原有建筑物；
（二）建设项目的功能、建筑风格、空间布局、高度、体量、色调等，符合扬州古城的传统格局和历史风貌；
（三）列入扬州古城保护名录的街巷修缮时保持其原有特征；
（四）新建和改造房屋、埋设管线、开挖道路等，依法办理规划、建设、文物保护等手续。
分项义务 · 「明清历史城区建设活动应当遵守下列规定：」
-/
def check_234192e19514_28 := review .obligation 4
theorem rule_234192e19514_28 (xs : List Item) :
    check_234192e19514_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_234192e19514_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_234192e19514_28 (List.replicate 4 .yes) = .clear := by decide
example : check_234192e19514_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_234192e19514_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文
第二十九条　古城遗址区建设活动应当遵守下列规定：
（一）工程选址避开探明的重要地下文物遗址、遗迹；
（二）工程建设施工前按照有关规定报请市文物主管部门组织考古调查、勘探和发掘；
（三）工程建设施工中发现文物或者重要历史遗迹的，立即停止施工，保护现场，并向市文物主管部门报告。
分项义务 · 「古城遗址区建设活动应当遵守下列规定：」
-/
def check_234192e19514_29 := review .obligation 3
theorem rule_234192e19514_29 (xs : List Item) :
    check_234192e19514_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_234192e19514_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_234192e19514_29 (List.replicate 3 .yes) = .clear := by decide
example : check_234192e19514_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_234192e19514_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文
第二条　本市行政区域内产教融合以及相关活动，适用本条例。
本条例所称产教融合，是指政府、行业组织、职业学校、企业、事业单位、群团组织等协同推进，促进产业需求侧和教育供给侧双向融合，服务经济社会高质量发展的活动。
地域和事项 · 「本市行政区域内产教融合以及相关活动，适用本条例。」
-/
def domain_ff80da77009e_2 : Domain := ⟨"江苏省", "扬州市", "产教融合以及相关活动", false⟩
def check_ff80da77009e_2 := route domain_ff80da77009e_2
theorem rule_ff80da77009e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff80da77009e_2 p c fact other = .included ↔ territory domain_ff80da77009e_2 p c ∧
    fact domain_ff80da77009e_2.subject = .yes ∧ (domain_ff80da77009e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff80da77009e_2 p c fact other
example : check_ff80da77009e_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_ff80da77009e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff80da77009e_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_e58a39aaac9d_2 : Domain := ⟨"江苏省", "扬州市", "优化营商环境工作", false⟩
def check_e58a39aaac9d_2 := route domain_e58a39aaac9d_2
theorem rule_e58a39aaac9d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e58a39aaac9d_2 p c fact other = .included ↔ territory domain_e58a39aaac9d_2 p c ∧
    fact domain_e58a39aaac9d_2.subject = .yes ∧ (domain_e58a39aaac9d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e58a39aaac9d_2 p c fact other
example : check_e58a39aaac9d_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_e58a39aaac9d_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e58a39aaac9d_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第二条　本市行政区域内住宅物业管理和相关监督管理活动，以及老旧住宅小区基本物业服务活动，适用本条例。
本条例所称住宅物业管理，是指住宅物业管理区域内的业主通过选聘物业服务企业对物业管理区域内的建筑物、构筑物及其配套设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内住宅物业管理和相关监督管理活动，以及老旧住宅小区基本物业服务活动，适用本条例。」
-/
def domain_e2d6534afc19_2 : Domain := ⟨"江苏省", "扬州市", "住宅物业管理和相关监督管理活动，以及老旧住宅小区基本物业服务活动", false⟩
def check_e2d6534afc19_2 := route domain_e2d6534afc19_2
theorem rule_e2d6534afc19_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2d6534afc19_2 p c fact other = .included ↔ territory domain_e2d6534afc19_2 p c ∧
    fact domain_e2d6534afc19_2.subject = .yes ∧ (domain_e2d6534afc19_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2d6534afc19_2 p c fact other
example : check_e2d6534afc19_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_e2d6534afc19_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2d6534afc19_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十条　业主委员会执行业主大会的决定，履行法律、法规规定的职责和业主大会赋予的职责。
业主委员会成员应当是本物业管理区域内具有完全民事行为能力的业主，遵守法律、法规和业主大会议事规则、管理规约或者临时管理规约，模范履行业主义务，热心服务公益事业，责任心强，公道正派。
业主有下列情形之一的，不得担任业主委员会成员：
（一）不具备与业主委员会工作相适应的健康条件的；
（二）本人及其配偶、直系亲属与本物业管理区域内的物业服务企业有利害关系的；
（三）被人民法院列为失信被执行人的；
（四）法律、法规规定的其他不宜担任业主委员会成员的情形。
鼓励业主中的中共党员、社区居（村）民委员会成员以及具有财会、管理、法律等工作经验的人员参加业主委员会选举。
列举情形之一 · 「业主有下列情形之一的，不得担任业主委员会成员：」
-/
def check_e2d6534afc19_10 := review .alternative 4
theorem rule_e2d6534afc19_10 (xs : List Item) :
    check_e2d6534afc19_10 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e2d6534afc19_10 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e2d6534afc19_10 (List.replicate 4 .no) = .clear := by decide
example : check_e2d6534afc19_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_e2d6534afc19_10 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十七条　物业管理区域有下列情形之一的，可以由街道办事处（乡镇人民政府）及时组织成立物业管理委员会，代行业主大会、业主委员会的职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经街道办事处（乡镇人民政府）指导后仍不能成立的；
（三）业主委员会长期不能正常开展工作，需要重新选举业主委员会，经街道办事处（乡镇人民政府）多次指导后仍不能选举产生新一届业主委员会的。
属于前款第三项情形的，由物业管理委员会代行业主委员会的职责，执行业主大会的决定。
列举情形之一 · 「物业管理区域有下列情形之一的，可以由街道办事处（乡镇人民政府）及时组织成立物业管理委员会，代行业主大会、业主委员会的职责：」
-/
def check_e2d6534afc19_17 := review .alternative 3
theorem rule_e2d6534afc19_17 (xs : List Item) :
    check_e2d6534afc19_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e2d6534afc19_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e2d6534afc19_17 (List.replicate 3 .no) = .clear := by decide
example : check_e2d6534afc19_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_e2d6534afc19_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第三十六条　物业管理区域内禁止下列行为：
（一）损坏或者擅自变动建筑主体结构和承重结构；
（二）损坏房屋原有节能设施，降低节能效果；
（三）擅自改变物业的规划用途，违法搭建建筑物、构筑物、设施，违法挖掘地下空间，破坏或者擅自改变房屋外观；
（四）损坏或者擅自占用、改建物业共有部分，损坏或者擅自占用、移装共用设施设备；
（五）存放易燃、易爆、剧毒、放射性物质或者超过楼面荷载等违反安全规定的物品；
（六）制造超过规定标准的噪音、振动，制造影响邻居的异味、光污染等，或者妨碍邻居采光、通风；
（七）任意弃置垃圾、排放污水、抛掷杂物和露天焚烧；
（八）侵占绿地、毁坏绿化和绿化设施；
（九）擅自摆摊设点、占道经营；
（十）擅自设置停车泊位，在车库出入口等处乱停乱放机动车辆，或者在物业管理区域共用道路上设置路障；
（十一）在疏散通道、安全出口、消防车通道停放车辆、堆放杂物，损坏、挪用消防设施设备；
（十二）擅自在公共设施、公共部位悬挂、张贴、涂写、刻画；
（十三）违反用电安全规定私拉电线和插座为电动车辆充电等；
（十四）违反规定饲养动物，或者饲养动物影响公共环境和他人居住环境；
（十五）法律、法规和管理规约或者临时管理规约禁止的其他行为。
发生前款所列行为之一的，物业服务企业、业主委员会应当及时劝阻、制止；劝阻、制止无效的，应当及时报告有关行政机关，并配合行政机关依法处理。业主、物业使用人有权向有关行政机关投诉；对侵害自己合法权益的行为，有权要求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失。
业主大会可以授权业主委员会对物业管理区域内违反管理规约但尚不构成违法的行为，予以批评、教育。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_e2d6534afc19_36 := review .prohibition 15
theorem rule_e2d6534afc19_36 (xs : List Item) :
    check_e2d6534afc19_36 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_e2d6534afc19_36 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_e2d6534afc19_36 (List.replicate 15 .no) = .clear := by decide
example : check_e2d6534afc19_36 (List.replicate 15 .unknown) = .pending := by decide
example : check_e2d6534afc19_36 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第五十四条　物业管理主管部门应当履行下列职责：
（一）会同有关部门研究制定住宅物业管理的相关政策和物业服务行业规范并组织实施，负责物业服务行业培训；
（二）负责对建设单位、物业服务企业有关物业管理的活动进行监督管理，依法查处有关违法行为；
（三）建立和管理物业管理公共服务平台和物业服务行业信用管理体系；
（四）负责物业管理区域、前期物业管理招投标、承接查验和物业服务合同等相关备案工作；
（五）负责住宅专项维修资金的托管，并监督其使用；
（六）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同、承接查验协议等物业管理相关示范文本；
（七）法律、法规规定的其他职责。
分项义务 · 「物业管理主管部门应当履行下列职责：」
-/
def check_e2d6534afc19_54 := review .obligation 7
theorem rule_e2d6534afc19_54 (xs : List Item) :
    check_e2d6534afc19_54 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e2d6534afc19_54 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e2d6534afc19_54 (List.replicate 7 .yes) = .clear := by decide
example : check_e2d6534afc19_54 (List.replicate 7 .unknown) = .pending := by decide
example : check_e2d6534afc19_54 (List.replicate 6 .no) = .wrongCount := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第五十六条　街道办事处（乡镇人民政府）具体负责本辖区内住宅物业管理工作的指导、协助和监督，履行下列职责：
（一）指导、督促、帮助业主大会筹建、业主委员会选举和换届等工作，指导、协助和监督业主自治组织召开会议、作出决定或者决议等工作；
（二）组建物业管理委员会，并做好相关工作；
（三）监督物业服务项目移交和接管工作；
（四）组织实施老旧住宅小区基本物业服务工作；
（五）法律、法规规定的其他职责。
社区居（村）民委员会应当在街道办事处（乡镇人民政府）的指导下建立物业管理工作机制，指导和监督业主自治，及时协调处理物业管理矛盾纠纷，以及做好法律、法规规定应当由社区居（村）民委员会承担的其他工作。
分项义务 · 「街道办事处（乡镇人民政府）具体负责本辖区内住宅物业管理工作的指导、协助和监督，履行下列职责：」
-/
def check_e2d6534afc19_56 := review .obligation 5
theorem rule_e2d6534afc19_56 (xs : List Item) :
    check_e2d6534afc19_56 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e2d6534afc19_56 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e2d6534afc19_56 (List.replicate 5 .yes) = .clear := by decide
example : check_e2d6534afc19_56 (List.replicate 5 .unknown) = .pending := by decide
example : check_e2d6534afc19_56 (List.replicate 4 .no) = .wrongCount := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第二十二条　有下列情形之一，电梯使用单位应当委托电梯检验、检测机构开展安全评估，并根据评估报告对电梯进行修理、改造或者更新：
（一）电梯主要零部件达到设计使用年限的；
（二）因电梯故障导致人员伤亡的；
（三）因人为因素造成电梯严重损坏停止使用的；
（四）因受水灾、火灾、地震等灾害影响停止使用的；
（五）故障频率高、举报投诉多且经确认属实的；
（六）使用年限超过十五年的；
（七）法律、法规规定应当评估的其他情形。
有前款第一项情形的，应当在电梯主要零部件达到设计使用年限之前完成安全评估；有前款第二项至第四项情形的，应当在电梯恢复使用之前完成安全评估。经安全评估后，应当将评估结果张贴在电梯出入口处的显著位置。
列举情形之一 · 「有下列情形之一，电梯使用单位应当委托电梯检验、检测机构开展安全评估，并根据评估报告对电梯进行修理、改造或者更新：」
-/
def check_a3a0b2eb69ac_22 := review .alternative 7
theorem rule_a3a0b2eb69ac_22 (xs : List Item) :
    check_a3a0b2eb69ac_22 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_a3a0b2eb69ac_22 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_a3a0b2eb69ac_22 (List.replicate 7 .no) = .clear := by decide
example : check_a3a0b2eb69ac_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_a3a0b2eb69ac_22 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第二十四条　电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，不得有下列行为：
（一）乘用明示处于非正常状态的电梯；
（二）超过额定载重量乘用电梯；
（三）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品乘用电梯；
（四）在电梯轿厢内打闹、蹦跳、吸烟、倚靠轿门；
（五）强行开启电梯层门、轿厢门或者强行阻挡关门；
（六）拆除、损坏电梯的零部件、紧急报警装置、安全注意事项或者电梯安全相关的标志、标识；
（七）使用电梯运载摩托车、电动自行车或者其蓄电池；
（八）在电梯轿厅轿门地坎处和轿厢内遗撒建筑（装修）垃圾、生活垃圾等；
（九）其他影响电梯使用安全或者人身安全的行为。
监护人应当依法履行对被监护人安全、文明使用电梯的监护义务。
分项禁止 · 「电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，不得有下列行为：」
-/
def check_a3a0b2eb69ac_24 := review .prohibition 9
theorem rule_a3a0b2eb69ac_24 (xs : List Item) :
    check_a3a0b2eb69ac_24 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_a3a0b2eb69ac_24 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_a3a0b2eb69ac_24 (List.replicate 9 .no) = .clear := by decide
example : check_a3a0b2eb69ac_24 (List.replicate 9 .unknown) = .pending := by decide
example : check_a3a0b2eb69ac_24 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第二十八条　电梯维护保养单位应当履行下列义务：
（一）确保其维护保养、修理后投入使用的电梯满足相关安全技术规范要求；
（二）根据电梯安全技术规范、相关标准和电梯使用的实际情况，制定管理制度、维护保养质量计划和方案，不得以紧急维修代替日常维护保养；
（三）对维护保养人员进行安全教育和技能培训，现场作业人员应当具有相应资格，维护保养现场应当采取必要的警示标志和安全防护措施；
（四）监督维护保养人员严格按照维护保养质量计划和方案实施维护保养，如实填写维护保养记录，并经电梯使用单位确认；
（五）在物业管理区域内显著位置公示维护保养内容、时间、责任人、联系方式等信息；
（六）发现电梯故障或者接到故障通知后应当及时排除故障，故障难以排除的，应当书面告知电梯使用单位；
（七）建立应急救援和故障处置等记录台账，如实记载应急救援和故障处置等情况，记录至少保存十年；
（八）不得采用任何技术手段限制电梯正常的修理、维护保养或者影响电梯正常使用；
（九）不得将国家明令淘汰或者已经报废的零部件用于电梯修理；
（十）不得将业务转包、分包，或者以授权、委托、挂靠等方式变相转包、分包；
（十一）法律、法规以及安全技术规范规定的其他义务。
分项义务 · 「电梯维护保养单位应当履行下列义务：」
-/
def check_a3a0b2eb69ac_28 := review .obligation 11
theorem rule_a3a0b2eb69ac_28 (xs : List Item) :
    check_a3a0b2eb69ac_28 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_a3a0b2eb69ac_28 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_a3a0b2eb69ac_28 (List.replicate 11 .yes) = .clear := by decide
example : check_a3a0b2eb69ac_28 (List.replicate 11 .unknown) = .pending := by decide
example : check_a3a0b2eb69ac_28 (List.replicate 10 .no) = .wrongCount := by decide

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文
第二条　本市行政区域内儿童友好城市建设工作，适用本条例。
本条例所称儿童友好城市建设，是指遵循儿童优先理念，为儿童成长发展提供适宜的条件、环境和服务，切实保障儿童的生存权、发展权、受保护权和参与权的城市建设相关活动。
地域和事项 · 「本市行政区域内儿童友好城市建设工作，适用本条例。」
-/
def domain_f52c6c48e12c_2 : Domain := ⟨"江苏省", "扬州市", "儿童友好城市建设工作", false⟩
def check_f52c6c48e12c_2 := route domain_f52c6c48e12c_2
theorem rule_f52c6c48e12c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f52c6c48e12c_2 p c fact other = .included ↔ territory domain_f52c6c48e12c_2 p c ∧
    fact domain_f52c6c48e12c_2.subject = .yes ∧ (domain_f52c6c48e12c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f52c6c48e12c_2 p c fact other
example : check_f52c6c48e12c_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_f52c6c48e12c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f52c6c48e12c_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文
第二十二条　公园管护单位负责公园的日常管理、维护，履行下列职责：
（一）建立健全公园管护制度；
（二）建立、管理公园档案；
（三）管理公园内文化健身娱乐、配套服务等活动；
（四）执行安全管理规范，落实公园内安全管理措施；
（五）组织公园志愿服务活动；
（六）公园行政主管部门规定的其他职责。
分项义务 · 「公园管护单位负责公园的日常管理、维护，履行下列职责：」
-/
def check_8f2a63b7cb35_22 := review .obligation 6
theorem rule_8f2a63b7cb35_22 (xs : List Item) :
    check_8f2a63b7cb35_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8f2a63b7cb35_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8f2a63b7cb35_22 (List.replicate 6 .yes) = .clear := by decide
example : check_8f2a63b7cb35_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_8f2a63b7cb35_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文
第二条　本市行政区域内的居家养老服务及其监督管理工作，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以城乡社区为依托，以社会保障制度为支撑，为居家老年人提供的基本公共服务、市场化服务和公益服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理工作，适用本条例。」
-/
def domain_4c8ef561e37f_2 : Domain := ⟨"江苏省", "扬州市", "的居家养老服务及其监督管理工作", false⟩
def check_4c8ef561e37f_2 := route domain_4c8ef561e37f_2
theorem rule_4c8ef561e37f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c8ef561e37f_2 p c fact other = .included ↔ territory domain_4c8ef561e37f_2 p c ∧
    fact domain_4c8ef561e37f_2.subject = .yes ∧ (domain_4c8ef561e37f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c8ef561e37f_2 p c fact other
example : check_4c8ef561e37f_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_4c8ef561e37f_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c8ef561e37f_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文
第五条　市人民政府统筹协调、指导管理全市居家养老服务工作。
市、县（市、区）人民政府履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划以及年度计划；
（二）建立与人口老龄化和本地经济社会发展水平相适应的财政保障机制；
（三）完善与居家养老服务相关的社会保障制度；
（四）统筹规划和配置社区养老服务设施，推动颐养社区建设；
（五）完善扶持政策，构建居家养老现代服务产业体系，引导、支持社会力量参与居家养老服务；
（六）加强对政府部门履行居家养老服务工作职责的协调、监督、检查和考核；
（七）其他依法应当履行的职责。
分项义务 · 「市、县（市、区）人民政府履行下列职责：」
-/
def check_4c8ef561e37f_5 := review .obligation 7
theorem rule_4c8ef561e37f_5 (xs : List Item) :
    check_4c8ef561e37f_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4c8ef561e37f_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4c8ef561e37f_5 (List.replicate 7 .yes) = .clear := by decide
example : check_4c8ef561e37f_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_4c8ef561e37f_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第七条　市人民政府、区人民政府有关部门履行下列职责：
（一）公安机关负责公共停车场的备案和管理、道路停车秩序管理、停车信息综合管理服务平台的建设和管理等工作；
（二）自然资源和规划主管部门负责停车场规划管理、用地管理以及不动产登记等工作；
（三）住房和城乡建设主管部门负责将公共停车场年度建设计划纳入城建目标管理，督查、推进停车场建设等工作；
（四）城市管理主管部门负责公共场所的非机动车停放管理等工作；
（五）发展和改革主管部门负责政府定价、政府指导价的停车收费标准制定等工作；
（六）市场监管主管部门负责对收费停车场价格行为进行监督管理等工作；
（七）工业和信息化主管部门负责指导停车场信息化建设和改造，统一停车信息综合管理服务平台数据标准等工作。
其他有关部门按照各自职责做好停车场建设和管理相关工作。
分项义务 · 「市人民政府、区人民政府有关部门履行下列职责：」
-/
def check_0512061ac914_7 := review .obligation 7
theorem rule_0512061ac914_7 (xs : List Item) :
    check_0512061ac914_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0512061ac914_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0512061ac914_7 (List.replicate 7 .yes) = .clear := by decide
example : check_0512061ac914_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_0512061ac914_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第二十三条　公共停车场管理者应当遵守下列规定：
（一）制定经营、车辆停放、环境卫生、设施和设备维护保养等管理制度；
（二）标志、标线清晰、醒目、规范，设施、设备运行正常；
（三）工作人员佩戴统一标志上岗；
（四）将停车泊位使用信息实时上传停车信息综合管理服务平台；
（五）在停车场出入口的显著位置设置公示牌，明示停车场名称、车位数量和监督电话等事项，收费停车场还应当明示收费依据、收费标准、计费方式、免费时间等信息，实行电子计费，并提供合法票据；
（六）法律、法规以及国家、省、市其他有关规定。
分项义务 · 「公共停车场管理者应当遵守下列规定：」
-/
def check_0512061ac914_23 := review .obligation 6
theorem rule_0512061ac914_23 (xs : List Item) :
    check_0512061ac914_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0512061ac914_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0512061ac914_23 (List.replicate 6 .yes) = .clear := by decide
example : check_0512061ac914_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_0512061ac914_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第二十四条　在公共停车场停放机动车应当遵守下列规定：
（一）听从工作人员引导，规范有序停车；
（二）按照规定交纳停车费；
（三）不得损坏停车场设施、设备；
（四）非肢体残疾人驾驶或者乘坐的机动车不得占用无障碍停车泊位；
（五）非电动汽车不得占用电动汽车停车位；
（六）法律、法规以及国家、省、市其他有关规定。
分项义务 · 「在公共停车场停放机动车应当遵守下列规定：」
-/
def check_0512061ac914_24 := review .obligation 6
theorem rule_0512061ac914_24 (xs : List Item) :
    check_0512061ac914_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0512061ac914_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0512061ac914_24 (List.replicate 6 .yes) = .clear := by decide
example : check_0512061ac914_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_0512061ac914_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第三十二条　道路停车泊位管理者应当遵守下列规定：
（一）制定相关管理制度；
（二）标志、标线清晰、醒目、规范，设施、设备运行正常；
（三）工作人员佩戴统一标志上岗；
（四）将停车泊位使用信息实时上传停车信息综合管理服务平台；
（五）在显著位置设置公示牌，明示道路停车泊位名称、车位数量和监督电话等事项，收费道路停车泊位还应当明示收费依据、收费标准、计费方式等信息，提供合法票据，采用电子计费的，在显著位置明示使用说明；
（六）法律、法规以及国家、省、市其他有关规定。
分项义务 · 「道路停车泊位管理者应当遵守下列规定：」
-/
def check_0512061ac914_32 := review .obligation 6
theorem rule_0512061ac914_32 (xs : List Item) :
    check_0512061ac914_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0512061ac914_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0512061ac914_32 (List.replicate 6 .yes) = .clear := by decide
example : check_0512061ac914_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_0512061ac914_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_6a78c034ec17_2 : Domain := ⟨"江苏省", "扬州市", "扬尘污染防治及其监督管理活动", false⟩
def check_6a78c034ec17_2 := route domain_6a78c034ec17_2
theorem rule_6a78c034ec17_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a78c034ec17_2 p c fact other = .included ↔ territory domain_6a78c034ec17_2 p c ∧
    fact domain_6a78c034ec17_2.subject = .yes ∧ (domain_6a78c034ec17_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a78c034ec17_2 p c fact other
example : check_6a78c034ec17_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_6a78c034ec17_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a78c034ec17_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文
第二条　本市行政区域内有关促进旅游发展的规划引导、资源保护、产业发展、服务保障和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内有关促进旅游发展的规划引导、资源保护、产业发展、服务保障和监督管理等活动，适用本条例。」
-/
def domain_b96a6069c042_2 : Domain := ⟨"江苏省", "扬州市", "有关促进旅游发展的规划引导、资源保护、产业发展、服务保障和监督管理等活动", false⟩
def check_b96a6069c042_2 := route domain_b96a6069c042_2
theorem rule_b96a6069c042_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b96a6069c042_2 p c fact other = .included ↔ territory domain_b96a6069c042_2 p c ∧
    fact domain_b96a6069c042_2.subject = .yes ∧ (domain_b96a6069c042_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b96a6069c042_2 p c fact other
example : check_b96a6069c042_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_b96a6069c042_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b96a6069c042_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文
第二条　本市行政区域内的海绵城市规划建设、运行维护和监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强国土空间规划和管理，充分发挥建筑、道路、绿地、水系等对雨水的吸纳和缓释作用，提升城市蓄水、渗水和涵养水的能力，实现水的自然积存、自然渗透、自然净化，建设生态、安全、可持续水循环系统的城市。
本条例所称海绵城市设施，是指具有“渗、滞、蓄、净、用、排”功能的绿色雨水设施、城镇排水与污水处理设施、河湖水体设施等的统称，包括雨水渗透设施、转输设施、调蓄设施、集蓄利用设施、截污净化设施以及附属设施等。
地域和事项 · 「本市行政区域内的海绵城市规划建设、运行维护和监督管理等活动，适用本条例。」
-/
def domain_1085ac98ba93_2 : Domain := ⟨"江苏省", "扬州市", "的海绵城市规划建设、运行维护和监督管理等活动", false⟩
def check_1085ac98ba93_2 := route domain_1085ac98ba93_2
theorem rule_1085ac98ba93_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1085ac98ba93_2 p c fact other = .included ↔ territory domain_1085ac98ba93_2 p c ∧
    fact domain_1085ac98ba93_2.subject = .yes ∧ (domain_1085ac98ba93_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1085ac98ba93_2 p c fact other
example : check_1085ac98ba93_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_1085ac98ba93_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1085ac98ba93_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文
第二条　本市行政区域内的消防工作和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的消防工作和相关应急救援工作，适用本条例。」
-/
def domain_7479e7864e22_2 : Domain := ⟨"江苏省", "扬州市", "的消防工作和相关应急救援工作", false⟩
def check_7479e7864e22_2 := route domain_7479e7864e22_2
theorem rule_7479e7864e22_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7479e7864e22_2 p c fact other = .included ↔ territory domain_7479e7864e22_2 p c ∧
    fact domain_7479e7864e22_2.subject = .yes ∧ (domain_7479e7864e22_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7479e7864e22_2 p c fact other
example : check_7479e7864e22_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_7479e7864e22_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7479e7864e22_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文
第十条　有下列情形之一的，应当确定为区域性火灾隐患：
（一）住宿与生产、储存、经营等一种或者几种用途混合设置在同一连通空间，相对集中、数量较多的区域；
（二）擅自改变房屋使用性质、违法搭建等行为相对集中、数量较多，严重危及消防安全的区域；
（三）建（构）筑物密集、耐火等级低、公共消防设施不符合消防安全要求的城中村、厂中厂、老旧小区等区域；
（四）生产、储存、装卸易燃易爆危险品的工厂、仓库、专用车站、码头和易燃易爆气体、液体的充装站、供应站、调压站不符合消防安全布局的区域；
（五）其他消防安全布局不符合消防安全要求的区域。
消防救援机构发现本地区存在区域性火灾隐患的，应当书面报告本级人民政府。本级人民政府应当及时核实情况，组织有关部门制定综合整治方案，督促有关责任单位和个人采取措施消除火灾隐患。
列举情形之一 · 「有下列情形之一的，应当确定为区域性火灾隐患：」
-/
def check_7479e7864e22_10 := review .alternative 5
theorem rule_7479e7864e22_10 (xs : List Item) :
    check_7479e7864e22_10 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7479e7864e22_10 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7479e7864e22_10 (List.replicate 5 .no) = .clear := by decide
example : check_7479e7864e22_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_7479e7864e22_10 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第二条　本市行政区域内生活垃圾的源头减量、分类投放、收集、运输、处置以及相关规划建设、监督管理等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、分类投放、收集、运输、处置以及相关规划建设、监督管理等活动，适用本条例。」
-/
def domain_de53272b50a8_2 : Domain := ⟨"江苏省", "扬州市", "生活垃圾的源头减量、分类投放、收集、运输、处置以及相关规划建设、监督管理等活动", false⟩
def check_de53272b50a8_2 := route domain_de53272b50a8_2
theorem rule_de53272b50a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de53272b50a8_2 p c fact other = .included ↔ territory domain_de53272b50a8_2 p c ∧
    fact domain_de53272b50a8_2.subject = .yes ∧ (domain_de53272b50a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de53272b50a8_2 p c fact other
example : check_de53272b50a8_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_de53272b50a8_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de53272b50a8_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第六条　相关部门应当依法履行下列职责：
（一）城市管理部门主管生活垃圾分类管理工作，负责生活垃圾分类管理工作的组织、协调、指导、监督、违法案件查处和有关规划编制、设施建设等；
（二）发展和改革部门负责将生活垃圾分类工作纳入循环经济发展等规划；
（三）自然资源和规划部门负责生活垃圾分类收集、转运、处置等设施建设的用地和规划管理工作；
（四）生态环境部门负责指导和监督生活垃圾处置污染防治工作，对生活垃圾中分拣出的危险废物存放和处置进行监督管理；
（五）住房和城乡建设部门负责指导、督促物业服务企业开展生活垃圾分类工作；
（六）农业农村部门负责农村有机易腐垃圾肥料化等资源化利用的技术指导和服务。
教育、科技、工业和信息化、司法行政、财政、商务、文化广电和旅游、卫生健康、市场监督管理、机关事务管理、邮政管理等部门按照各自职责，做好生活垃圾分类管理工作。
分项义务 · 「相关部门应当依法履行下列职责：」
-/
def check_de53272b50a8_6 := review .obligation 6
theorem rule_de53272b50a8_6 (xs : List Item) :
    check_de53272b50a8_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_de53272b50a8_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_de53272b50a8_6 (List.replicate 6 .yes) = .clear := by decide
example : check_de53272b50a8_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_de53272b50a8_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第二十五条　管理责任人应当履行下列义务：
（一）建立生活垃圾分类日常管理制度，公示本单位、区域、场所内生活垃圾的投放地点、方式等；
（二）开展生活垃圾分类宣传和投放指导，对不符合分类投放要求的行为进行劝阻。
管理责任人发现生活垃圾投放不符合分类规定的，可以要求投放人进行分拣；对拒不分拣的，可以向城市管理部门报告，城市管理部门应当依法处理。
分项义务 · 「管理责任人应当履行下列义务：」
-/
def check_de53272b50a8_25 := review .obligation 2
theorem rule_de53272b50a8_25 (xs : List Item) :
    check_de53272b50a8_25 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_de53272b50a8_25 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_de53272b50a8_25 (List.replicate 2 .yes) = .clear := by decide
example : check_de53272b50a8_25 (List.replicate 2 .unknown) = .pending := by decide
example : check_de53272b50a8_25 (List.replicate 1 .no) = .wrongCount := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第二十八条　城市管理部门应当组织对生活垃圾进行分类收集、运输，可以通过公开招标等方式选择具备条件的单位从事生活垃圾的收集、运输。
收集、运输单位应当遵守下列规定：
（一）根据生活垃圾的收集量、分类方法、作业时间等，配备符合标准的收集工具、运输车辆以及符合要求的作业人员；
（二）按照规定的时间、路线和要求，分类收集、运输生活垃圾，不得将已分类的生活垃圾混合收集、运输；
（三）不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
收集、运输单位发现投放的生活垃圾不符合分类规定的，可以要求管理责任人按照规定进行分拣；对拒不分拣的，可以向城市管理部门报告，城市管理部门应当依法处理。
分项义务 · 「收集、运输单位应当遵守下列规定：」
-/
def check_de53272b50a8_28 := review .obligation 3
theorem rule_de53272b50a8_28 (xs : List Item) :
    check_de53272b50a8_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_de53272b50a8_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_de53272b50a8_28 (List.replicate 3 .yes) = .clear := by decide
example : check_de53272b50a8_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_de53272b50a8_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第三十条　生活垃圾处置单位应当遵守下列规定：
（一）按照国家、省有关规定和技术标准分类处置生活垃圾；
（二）按照规定处理生活垃圾处置过程中产生的废水、废气、废渣、粉尘等；
（三）将生活垃圾来源、种类、数量以及可回收物去向等信息纳入信息化管理；
（四）建立健全环境信息公开制度，依法公开污染排放数据等信息；
（五）法律、法规的其他规定。
生活垃圾处置单位发现收集、运输的生活垃圾不符合分类规定的，可以要求生活垃圾收集、运输单位进行分拣；对拒不分拣的，可以向城市管理部门报告，城市管理部门应当依法处理。
分项义务 · 「生活垃圾处置单位应当遵守下列规定：」
-/
def check_de53272b50a8_30 := review .obligation 5
theorem rule_de53272b50a8_30 (xs : List Item) :
    check_de53272b50a8_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_de53272b50a8_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_de53272b50a8_30 (List.replicate 5 .yes) = .clear := by decide
example : check_de53272b50a8_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_de53272b50a8_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文
第二条　本市行政区域内非物质文化遗产的保护和管理，适用本条例。
本条例所称非物质文化遗产，是指在扬州世代相传并被公认为文化遗产组成部分的各种传统文化表现形式，以及与其相关的实物和场所。包括下列非物质文化遗产：
（一）扬州八怪传奇故事、史可法传说、扬州古街巷传说等传统口头文学以及作为其载体的语言；
（二）扬州剪纸、扬州玉雕、扬派盆景、古琴艺术、扬州民歌、傩舞、扬剧、杖头木偶戏、扬州清曲、扬州弹词、扬州评话等传统美术、音乐、舞蹈、戏剧和曲艺；
（三）雕版印刷技艺、扬州漆器髹饰技艺、扬州园林营造技艺、茶点制作技艺、扬州炒饭制作技艺、金银细工制作技艺、扬州毛笔制作技艺等传统技艺；
（四）扬州中秋拜月、十五巧板等民俗、传统体育和游艺；
（五）其他非物质文化遗产。
地域和事项 · 「本市行政区域内非物质文化遗产的保护和管理，适用本条例。」
-/
def domain_c75f1b44cabf_2 : Domain := ⟨"江苏省", "扬州市", "非物质文化遗产的保护和管理", false⟩
def check_c75f1b44cabf_2 := route domain_c75f1b44cabf_2
theorem rule_c75f1b44cabf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c75f1b44cabf_2 p c fact other = .included ↔ territory domain_c75f1b44cabf_2 p c ∧
    fact domain_c75f1b44cabf_2.subject = .yes ∧ (domain_c75f1b44cabf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c75f1b44cabf_2 p c fact other
example : check_c75f1b44cabf_2 "江苏省" "扬州市" (fun _ => .yes) .no = .included := by decide
example : check_c75f1b44cabf_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c75f1b44cabf_2 "江苏省" "扬州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
