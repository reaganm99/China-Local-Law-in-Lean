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

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文
第九条　中国（天津）自由贸易试验区管理委员会（以下简称自贸试验区管委会），履行下列职责：
（一）推动落实《中国（天津）自由贸易试验区总体方案》《进一步深化中国（天津）自由贸易试验区改革开放方案》和各项改革创新措施；
（二）组织研究自贸试验区深化改革创新的政策措施；
（三）总结评估自贸试验区形成的改革创新经验，提出可复制、可推广创新成果建议；
（四）协调研究和解决自贸试验区改革创新中的难点和问题；
（五）组织推介自贸试验区改革创新发展政策，发布自贸试验区重要信息；
（六）市人民政府赋予的其他职责。
自贸试验区各片区的管理机构，承担相应片区的管理责任。
分项义务 · 「中国（天津）自由贸易试验区管理委员会（以下简称自贸试验区管委会），履行下列职责：」
-/
def check_fa197034e485_9 := review .obligation 6
theorem rule_fa197034e485_9 (xs : List Item) :
    check_fa197034e485_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fa197034e485_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fa197034e485_9 (List.replicate 6 .yes) = .clear := by decide
example : check_fa197034e485_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_fa197034e485_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第二条　本市行政区域内的不动产登记，适用本条例。
本条例所称不动产登记，是指不动产登记机构依法将不动产权利归属和其他法定事项记载于不动产登记簿的行为，包括不动产首次登记、变更登记、转移登记、注销登记、更正登记、异议登记、预告登记、查封登记等。
地域和事项 · 「本市行政区域内的不动产登记，适用本条例。」
-/
def domain_33d26e8efb13_2 : Domain := ⟨"天津市", "", "的不动产登记", false⟩
def check_33d26e8efb13_2 := route domain_33d26e8efb13_2
theorem rule_33d26e8efb13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_33d26e8efb13_2 p c fact other = .included ↔ territory domain_33d26e8efb13_2 p c ∧
    fact domain_33d26e8efb13_2.subject = .yes ∧ (domain_33d26e8efb13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_33d26e8efb13_2 p c fact other
example : check_33d26e8efb13_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_33d26e8efb13_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_33d26e8efb13_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第二十九条　有下列情形之一的，当事人可以申请办理注销登记：
(一)不动产灭失的；
(二)权利人放弃不动产权利的；
(三)不动产被依法没收、征收或者收回的；
(四)因人民法院、仲裁委员会生效的法律文书导致不动产权利消灭的；
(五)法律、行政法规规定的其他情形。
不动产上已经设立地役权、抵押权或者已经办理预告登记，所有权人、使用权人因放弃权利申请注销登记的，申请人应当提供地役权人、抵押权人、预告登记权利人同意的书面材料。
列举情形之一 · 「有下列情形之一的，当事人可以申请办理注销登记：」
-/
def check_33d26e8efb13_29 := review .alternative 5
theorem rule_33d26e8efb13_29 (xs : List Item) :
    check_33d26e8efb13_29 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_33d26e8efb13_29 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_33d26e8efb13_29 (List.replicate 5 .no) = .clear := by decide
example : check_33d26e8efb13_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_33d26e8efb13_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第四十六条　已经登记的土地承包经营权有下列情形之一的，应当持互换协议、转让合同等材料申请土地承包经营权不动产转移登记：
(一)互换；
(二)转让；
(三)因家庭关系、婚姻关系变化等原因导致土地承包经营权分割或者合并的；
(四)其他依法导致土地承包经营权转移的情形。
以家庭承包方式取得的土地承包经营权采取转让方式流转的，申请土地承包经营权不动产转移登记还应当提供发包方同意的书面证明。
列举情形之一 · 「已经登记的土地承包经营权有下列情形之一的，应当持互换协议、转让合同等材料申请土地承包经营权不动产转移登记：」
-/
def check_33d26e8efb13_46 := review .alternative 4
theorem rule_33d26e8efb13_46 (xs : List Item) :
    check_33d26e8efb13_46 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_33d26e8efb13_46 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_33d26e8efb13_46 (List.replicate 4 .no) = .clear := by decide
example : check_33d26e8efb13_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_33d26e8efb13_46 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文
第二条　本条例适用于本市行政区域内专利的创造、运用、服务与保障等相关活动。
地域和事项 · 「本条例适用于本市行政区域内专利的创造、运用、服务与保障等相关活动。」
-/
def domain_2e1a026705c4_2 : Domain := ⟨"天津市", "", "专利的创造、运用、服务与保障等相关活动", false⟩
def check_2e1a026705c4_2 := route domain_2e1a026705c4_2
theorem rule_2e1a026705c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2e1a026705c4_2 p c fact other = .included ↔ territory domain_2e1a026705c4_2 p c ∧
    fact domain_2e1a026705c4_2.subject = .yes ∧ (domain_2e1a026705c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2e1a026705c4_2 p c fact other
example : check_2e1a026705c4_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_2e1a026705c4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2e1a026705c4_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文
第二条　本条例适用于本市行政区域内中医药医疗、预防、保健、产业、教育、科研、文化、交流合作以及相关监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内中医药医疗、预防、保健、产业、教育、科研、文化、交流合作以及相关监督管理等活动。」
-/
def domain_fe8bfe3d2452_2 : Domain := ⟨"天津市", "", "中医药医疗、预防、保健、产业、教育、科研、文化、交流合作以及相关监督管理等活动", false⟩
def check_fe8bfe3d2452_2 := route domain_fe8bfe3d2452_2
theorem rule_fe8bfe3d2452_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe8bfe3d2452_2 p c fact other = .included ↔ territory domain_fe8bfe3d2452_2 p c ∧
    fact domain_fe8bfe3d2452_2.subject = .yes ∧ (domain_fe8bfe3d2452_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe8bfe3d2452_2 p c fact other
example : check_fe8bfe3d2452_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_fe8bfe3d2452_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe8bfe3d2452_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文
第二条　本条例适用于本市行政区域内机关、团体、企业事业单位及其他组织（以下称单位）和适龄公民的义务植树活动。
地域和事项 · 「本条例适用于本市行政区域内机关、团体、企业事业单位及其他组织（以下称单位）和适龄公民的义务植树活动。」
-/
def domain_89eb8488d368_2 : Domain := ⟨"天津市", "", "机关、团体、企业事业单位及其他组织（以下称单位）和适龄公民的义务植树活动", false⟩
def check_89eb8488d368_2 := route domain_89eb8488d368_2
theorem rule_89eb8488d368_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89eb8488d368_2 p c fact other = .included ↔ territory domain_89eb8488d368_2 p c ∧
    fact domain_89eb8488d368_2.subject = .yes ∧ (domain_89eb8488d368_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_89eb8488d368_2 p c fact other
example : check_89eb8488d368_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_89eb8488d368_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89eb8488d368_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文
第十三条　乡、民族乡、镇人民代表大会主席团履行下列职责：
（一）召集和主持本级人民代表大会会议；
（二）本级人民代表大会会议举行前，提出会议议程草案，主席团和秘书长名单草案，列席会议人员名单草案；
（三）本级人民代表大会会议举行的五日前，将开会日期和建议会议审议的主要议题通知代表，临时召集的本级人民代表大会会议，不适用本项规定；
（四）每届本级人民代表大会第一次会议举行前，提出本级人民代表大会代表资格审查委员会等名单草案；
（五）听取代表资格审查委员会关于代表资格审查结果的报告，确认代表资格是否有效，并予以公告。
分项义务 · 「乡、民族乡、镇人民代表大会主席团履行下列职责：」
-/
def check_97138df545c7_13 := review .obligation 5
theorem rule_97138df545c7_13 (xs : List Item) :
    check_97138df545c7_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_97138df545c7_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_97138df545c7_13 (List.replicate 5 .yes) = .clear := by decide
example : check_97138df545c7_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_97138df545c7_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文
第十六条　乡、民族乡、镇人民代表大会主席、副主席在大会闭会期间履行下列职责：
（一）召集并主持主席团会议，负责处理主席团的日常工作；
（二）联系本级和本行政区域内的上级人民代表大会代表；
（三）根据主席团安排组织代表开展执法情况的监督检查，进行视察、调研和其他活动；
（四）听取、反映代表和群众对本级人民政府工作的建议、批评和意见；
（五）协助各选区做好本级人民代表大会代表的选举、补选和罢免工作；
（六）办理主席团以及上一级人民代表大会常务委员会交付的其他事项。
分项义务 · 「乡、民族乡、镇人民代表大会主席、副主席在大会闭会期间履行下列职责：」
-/
def check_97138df545c7_16 := review .obligation 6
theorem rule_97138df545c7_16 (xs : List Item) :
    check_97138df545c7_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_97138df545c7_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_97138df545c7_16 (List.replicate 6 .yes) = .clear := by decide
example : check_97138df545c7_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_97138df545c7_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文
第二条　本条例适用于本市行政区域内开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动。
地域和事项 · 「本条例适用于本市行政区域内开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动。」
-/
def domain_a8975c7c9aa4_2 : Domain := ⟨"天津市", "", "开展促进乡村产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，推进城乡融合发展等活动", false⟩
def check_a8975c7c9aa4_2 := route domain_a8975c7c9aa4_2
theorem rule_a8975c7c9aa4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8975c7c9aa4_2 p c fact other = .included ↔ territory domain_a8975c7c9aa4_2 p c ∧
    fact domain_a8975c7c9aa4_2.subject = .yes ∧ (domain_a8975c7c9aa4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8975c7c9aa4_2 p c fact other
example : check_a8975c7c9aa4_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_a8975c7c9aa4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8975c7c9aa4_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第十条　经过加工制作用于销售的农产品，必须符合下列要求：
（一）危害人体健康的物质含量不得超出标准或者规定；
（二）杂质含量不得超过规定标准；
（三）有特殊要求的产品应当符合有关规定。
国家和本市对其他农产品另有规定的，从其规定。
分项义务 · 「经过加工制作用于销售的农产品，必须符合下列要求：」
-/
def check_c412e2e5f2d1_10 := review .obligation 3
theorem rule_c412e2e5f2d1_10 (xs : List Item) :
    check_c412e2e5f2d1_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c412e2e5f2d1_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c412e2e5f2d1_10 (List.replicate 3 .yes) = .clear := by decide
example : check_c412e2e5f2d1_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_c412e2e5f2d1_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文
第十二条　任何单位和个人不得实施下列行为：
（一）非法侵占或者破坏人工影响天气作业场地；
（二）损毁或者擅自移动人工影响天气专用设备、设施；
（三）挤占、干扰人工影响天气作业通讯频道；
（四）其他对人工影响天气作业有不利影响的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_f6cb13ad1e55_12 := review .prohibition 4
theorem rule_f6cb13ad1e55_12 (xs : List Item) :
    check_f6cb13ad1e55_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f6cb13ad1e55_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f6cb13ad1e55_12 (List.replicate 4 .no) = .clear := by decide
example : check_f6cb13ad1e55_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_f6cb13ad1e55_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文
第十三条　市人大专门委员会或者常委会工作机构应当在深入调查研究的基础上，针对法律、法规或者相关法律制度实施中的重点问题，拟定执法检查方案。
执法检查方案应当包括下列内容：
（一）执法检查的目的和要求；
（二）执法检查的对象和重点内容；
（三）执法检查的时间、方法和步骤；
（四）执法检查组组成情况；
（五）对法律、法规或者相关法律制度实施主管机关的自查要求；
（六）其他事项。
执法检查方案经主任会议同意后，应当通知法律、法规或者相关法律制度实施主管机关。
分项义务 · 「执法检查方案应当包括下列内容：」
-/
def check_9b878f7b56ad_13 := review .obligation 6
theorem rule_9b878f7b56ad_13 (xs : List Item) :
    check_9b878f7b56ad_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9b878f7b56ad_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9b878f7b56ad_13 (List.replicate 6 .yes) = .clear := by decide
example : check_9b878f7b56ad_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_9b878f7b56ad_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文
第二十二条　执法检查组应当召开全体会议，在研究分析检查情况的基础上，集体研究讨论执法检查报告。
执法检查报告应当包括下列内容：
（一）执法检查的基本情况；
（二）法律、法规或者相关法律制度实施情况的总体评价；
（三）执法检查发现的主要问题和原因分析；
（四）改进工作的建议；
（五）其他内容。
执法检查组认为需要修改有关地方性法规的，可以提出修改建议。
分项义务 · 「执法检查报告应当包括下列内容：」
-/
def check_9b878f7b56ad_22 := review .obligation 5
theorem rule_9b878f7b56ad_22 (xs : List Item) :
    check_9b878f7b56ad_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9b878f7b56ad_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9b878f7b56ad_22 (List.replicate 5 .yes) = .clear := by decide
example : check_9b878f7b56ad_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_9b878f7b56ad_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文
第十一条　协商代表应当真实反映和代表本方的意愿,履行下列职责：
(一)参加工资集体协商，提出协商意见；
(二)收集、提供与工资集体协商有关的情况和资料；
(三)参加工资集体协商争议的处理；
(四)监督工资集体协议的履行；
(五)法律、法规规定的其他职责。
分项义务 · 「协商代表应当真实反映和代表本方的意愿,履行下列职责：」
-/
def check_47fa301e08d2_11 := review .obligation 5
theorem rule_47fa301e08d2_11 (xs : List Item) :
    check_47fa301e08d2_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_47fa301e08d2_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_47fa301e08d2_11 (List.replicate 5 .yes) = .clear := by decide
example : check_47fa301e08d2_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_47fa301e08d2_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
本条例所称营商环境，是指市场主体在准入、生产经营、退出等过程中涉及的政务环境、市场环境、法治环境、人文环境等有关外部因素和条件的总和。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_f1fa9058ea0b_2 : Domain := ⟨"天津市", "", "的优化营商环境工作", false⟩
def check_f1fa9058ea0b_2 := route domain_f1fa9058ea0b_2
theorem rule_f1fa9058ea0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1fa9058ea0b_2 p c fact other = .included ↔ territory domain_f1fa9058ea0b_2 p c ∧
    fact domain_f1fa9058ea0b_2.subject = .yes ∧ (domain_f1fa9058ea0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1fa9058ea0b_2 p c fact other
example : check_f1fa9058ea0b_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_f1fa9058ea0b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1fa9058ea0b_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_545467a8a381_2 : Domain := ⟨"天津市", "", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_545467a8a381_2 := route domain_545467a8a381_2
theorem rule_545467a8a381_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_545467a8a381_2 p c fact other = .included ↔ territory domain_545467a8a381_2 p c ∧
    fact domain_545467a8a381_2.subject = .yes ∧ (domain_545467a8a381_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_545467a8a381_2 p c fact other
example : check_545467a8a381_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_545467a8a381_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_545467a8a381_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第七条　市住房公积金管理委员会是本市住房公积金管理的决策机构，按照国家有关规定组成，依法履行下列职责：
（一）依据有关法律、法规和政策，制定和调整本市住房公积金的具体管理措施，并监督实施；
（二）拟订本市住房公积金的缴存比例，规定单位提高、降低住房公积金缴存比例或者缓缴住房公积金的条件；
（三）确定住房公积金的最高贷款额度；
（四）审议批准住房公积金贷款呆账、坏账核销的申请；
（五）审议批准住房公积金归集、使用计划和计划执行情况的报告；
（六）审议批准住房公积金增值收益分配方案；
（七）审议通过住房公积金年度报告。
分项义务 · 「市住房公积金管理委员会是本市住房公积金管理的决策机构，按照国家有关规定组成，依法履行下列职责：」
-/
def check_545467a8a381_7 := review .obligation 7
theorem rule_545467a8a381_7 (xs : List Item) :
    check_545467a8a381_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_545467a8a381_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_545467a8a381_7 (List.replicate 7 .yes) = .clear := by decide
example : check_545467a8a381_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_545467a8a381_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第八条　市住房公积金管理中心负责本市住房公积金的管理和运作，依法履行下列职责：
（一）编制和执行住房公积金的归集、使用计划；
（二）负责办理住房公积金的缴存登记、变更登记和注销登记；
（三）负责记载职工住房公积金的缴存、提取、使用等情况；
（四）负责住房公积金的核算；
（五）审批住房公积金的提取；
（六）审批职工个人住房公积金贷款的申请；
（七）负责住房公积金的保值和归还；
（八）监督、检查单位住房公积金账户的设立和缴存情况；
（九）编制住房公积金归集、使用计划执行情况的报告；
（十）拟订住房公积金增值收益分配方案；
（十一）编制住房公积金年度报告；
（十二）承办住房公积金管理委员会决定的其他事项。
市住房公积金管理中心可以设立住房公积金管理分支机构，实行统一管理、统一核算。
分项义务 · 「市住房公积金管理中心负责本市住房公积金的管理和运作，依法履行下列职责：」
-/
def check_545467a8a381_8 := review .obligation 12
theorem rule_545467a8a381_8 (xs : List Item) :
    check_545467a8a381_8 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_545467a8a381_8 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_545467a8a381_8 (List.replicate 12 .yes) = .clear := by decide
example : check_545467a8a381_8 (List.replicate 12 .unknown) = .pending := by decide
example : check_545467a8a381_8 (List.replicate 11 .no) = .wrongCount := by decide

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文
第二条　本市行政区域内会展业的规划与引导、促进与发展、服务与保障，适用本条例。
本条例所称会展业，是指通过举办会展活动，促进工业、科技、贸易、旅游、文化、体育、教育、医疗、农业、能源、物流等领域发展的综合性产业。
本条例所称会展活动，是指举办单位通过招展方式，在特定场所和一定期限内，按照特定主题，进行物品、技术、服务等展示，或者以举办与展示主题相关的会议形式，为参与者提供技术推介、商务洽谈、交流合作、营销展示和现场体验等服务的商务性活动。
地域和事项 · 「本市行政区域内会展业的规划与引导、促进与发展、服务与保障，适用本条例。」
-/
def domain_cadd6af4b158_2 : Domain := ⟨"天津市", "", "会展业的规划与引导、促进与发展、服务与保障", false⟩
def check_cadd6af4b158_2 := route domain_cadd6af4b158_2
theorem rule_cadd6af4b158_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cadd6af4b158_2 p c fact other = .included ↔ territory domain_cadd6af4b158_2 p c ∧
    fact domain_cadd6af4b158_2.subject = .yes ∧ (domain_cadd6af4b158_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cadd6af4b158_2 p c fact other
example : check_cadd6af4b158_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_cadd6af4b158_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cadd6af4b158_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文
第二条　本市行政区域内推进天开高教科创园建设和发展的相关活动，适用本条例。
地域和事项 · 「本市行政区域内推进天开高教科创园建设和发展的相关活动，适用本条例。」
-/
def domain_02801c824f6b_2 : Domain := ⟨"天津市", "", "推进天开高教科创园建设和发展的相关活动", false⟩
def check_02801c824f6b_2 := route domain_02801c824f6b_2
theorem rule_02801c824f6b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_02801c824f6b_2 p c fact other = .included ↔ territory domain_02801c824f6b_2 p c ∧
    fact domain_02801c824f6b_2.subject = .yes ∧ (domain_02801c824f6b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_02801c824f6b_2 p c fact other
example : check_02801c824f6b_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_02801c824f6b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_02801c824f6b_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文
第二条　本条例适用于本市行政区域内促进智能制造发展的相关活动。
本条例所称智能制造，是指基于新一代信息技术与先进制造技术深度融合，贯穿于设计、生产、管理、服务等制造活动各个环节，具有自感知、自决策、自执行、自适应、自学习等特征，旨在提高制造业质量、效益和核心竞争力的先进生产方式。
地域和事项 · 「本条例适用于本市行政区域内促进智能制造发展的相关活动。」
-/
def domain_e318fffd971c_2 : Domain := ⟨"天津市", "", "促进智能制造发展的相关活动", false⟩
def check_e318fffd971c_2 := route domain_e318fffd971c_2
theorem rule_e318fffd971c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e318fffd971c_2 p c fact other = .included ↔ territory domain_e318fffd971c_2 p c ∧
    fact domain_e318fffd971c_2.subject = .yes ∧ (domain_e318fffd971c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e318fffd971c_2 p c fact other
example : check_e318fffd971c_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_e318fffd971c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e318fffd971c_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文
第二条　本市行政区域内智能网联汽车技术创新和产业发展、基础设施建设和创新应用等活动，适用本条例。
本条例所称智能网联汽车，是指搭载车载传感器、控制器、执行器等装置，融合通信与网络、人工智能等技术，实现车与人、车、路、云等智能信息交换、共享，具备复杂环境感知、智能决策、协同控制等功能的汽车，包括有条件自动驾驶汽车、高度自动驾驶汽车和完全自动驾驶汽车。
本条例所称智能网联汽车创新应用，包括智能网联汽车道路测试、示范应用、商业化应用试点等活动。
地域和事项 · 「本市行政区域内智能网联汽车技术创新和产业发展、基础设施建设和创新应用等活动，适用本条例。」
-/
def domain_2deb94a4c7e5_2 : Domain := ⟨"天津市", "", "智能网联汽车技术创新和产业发展、基础设施建设和创新应用等活动", false⟩
def check_2deb94a4c7e5_2 := route domain_2deb94a4c7e5_2
theorem rule_2deb94a4c7e5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2deb94a4c7e5_2 p c fact other = .included ↔ territory domain_2deb94a4c7e5_2 p c ∧
    fact domain_2deb94a4c7e5_2.subject = .yes ∧ (domain_2deb94a4c7e5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2deb94a4c7e5_2 p c fact other
example : check_2deb94a4c7e5_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_2deb94a4c7e5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2deb94a4c7e5_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文
第三十条　在本市开展智能网联汽车商业化应用试点活动，应当符合下列条件：
（一）具备相应业务类别的运行运营能力；
（二）具备相应责任承担能力、网络安全和数据安全保障等能力；
（三）经安全评估符合相关要求；
（四）安全员、平台安全监控人员和其他从业人员符合规定的条件；
（五）有完善的商业化应用试点活动方案、运行安全保障制度和应急处理机制；
（六）国家和本市规定的其他条件。
符合前款规定条件的创新应用活动主体，可以向市交通运输部门提出申请，经市交通运输部门会同市工业和信息化、公安部门确认并依法取得试验用机动车临时行驶车号牌后，方可开展智能网联汽车商业化应用试点活动。擅自开展智能网联汽车商业化应用试点活动的，市交通运输部门应当责令停止试点活动，由市交通运输、工业和信息化、公安部门进行约谈并要求整改；拒不整改的，收回试验用机动车临时行驶车号牌。
智能网联汽车商业化应用试点活动的管理办法由市交通运输部门会同市工业和信息化、公安等部门制定，报市人民政府批准。
分项义务 · 「在本市开展智能网联汽车商业化应用试点活动，应当符合下列条件：」
-/
def check_2deb94a4c7e5_30 := review .obligation 6
theorem rule_2deb94a4c7e5_30 (xs : List Item) :
    check_2deb94a4c7e5_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2deb94a4c7e5_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2deb94a4c7e5_30 (List.replicate 6 .yes) = .clear := by decide
example : check_2deb94a4c7e5_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_2deb94a4c7e5_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文
第三十二条　开展智能网联汽车商业化应用试点活动应当按照规定配备安全员、平台安全监控人员。安全员、平台安全监控人员应当掌握、遵守道路交通安全法律法规，并履行下列职责：
（一）按照操作规范监测、保障智能网联汽车安全运行；
（二）掌握车辆运行时的交通环境，根据平台安全监测、智能网联汽车系统提示和道路交通突发情况，采取及时发出预警、接管车辆控制权等相应处置措施；
（三）发生交通事故时，配合公安部门做好事故责任认定、处理等工作；
（四）其他应当履行的安全职责。
智能网联汽车商业化应用试点活动主体应当加强安全员和平台安全监控人员的培训、考核及管理。
分项义务 · 「安全员、平台安全监控人员应当掌握、遵守道路交通安全法律法规，并履行下列职责：」
-/
def check_2deb94a4c7e5_32 := review .obligation 4
theorem rule_2deb94a4c7e5_32 (xs : List Item) :
    check_2deb94a4c7e5_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2deb94a4c7e5_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2deb94a4c7e5_32 (List.replicate 4 .yes) = .clear := by decide
example : check_2deb94a4c7e5_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_2deb94a4c7e5_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文
第二条　本条例适用于本市行政区域内开展和促进精神文明建设工作。
地域和事项 · 「本条例适用于本市行政区域内开展和促进精神文明建设工作。」
-/
def domain_11b3d906f18f_2 : Domain := ⟨"天津市", "", "开展和促进精神文明建设工作", false⟩
def check_11b3d906f18f_2 := route domain_11b3d906f18f_2
theorem rule_11b3d906f18f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11b3d906f18f_2 p c fact other = .included ↔ territory domain_11b3d906f18f_2 p c ∧
    fact domain_11b3d906f18f_2.subject = .yes ∧ (domain_11b3d906f18f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11b3d906f18f_2 p c fact other
example : check_11b3d906f18f_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_11b3d906f18f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11b3d906f18f_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文
第二条　本市行政区域内全民健身活动、全民健身服务与保障等工作，适用本条例。
地域和事项 · 「本市行政区域内全民健身活动、全民健身服务与保障等工作，适用本条例。」
-/
def domain_ccea61a72eec_2 : Domain := ⟨"天津市", "", "全民健身活动、全民健身服务与保障等工作", false⟩
def check_ccea61a72eec_2 := route domain_ccea61a72eec_2
theorem rule_ccea61a72eec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ccea61a72eec_2 p c fact other = .included ↔ territory domain_ccea61a72eec_2 p c ∧
    fact domain_ccea61a72eec_2.subject = .yes ∧ (domain_ccea61a72eec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ccea61a72eec_2 p c fact other
example : check_ccea61a72eec_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_ccea61a72eec_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ccea61a72eec_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文
第二条　本条例适用于本市行政区域内的全民阅读服务、推广、保障等促进工作。
地域和事项 · 「本条例适用于本市行政区域内的全民阅读服务、推广、保障等促进工作。」
-/
def domain_9bfd96fc31c7_2 : Domain := ⟨"天津市", "", "的全民阅读服务、推广、保障等促进工作", false⟩
def check_9bfd96fc31c7_2 := route domain_9bfd96fc31c7_2
theorem rule_9bfd96fc31c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9bfd96fc31c7_2 p c fact other = .included ↔ territory domain_9bfd96fc31c7_2 p c ∧
    fact domain_9bfd96fc31c7_2.subject = .yes ∧ (domain_9bfd96fc31c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9bfd96fc31c7_2 p c fact other
example : check_9bfd96fc31c7_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_9bfd96fc31c7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9bfd96fc31c7_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文
第八条　公共交通经营单位应当履行下列职责：
（一）建立治安保卫组织或者配备专、兼职治安保卫人员，并向公交治安管理部门备案；
（二）接受公交治安管理部门的指导、监督、检查；
（三）对从业人员进行治安防范和遵纪守法教育；
（四）组织治安安全检查，及时发现和消除治安安全隐患，落实治安防范措施，对公交治安管理部门指出的治安安全隐患及时整改；
（五）协助公交治安管理部门预防危害公共安全和扰乱公共交通治安秩序的行为。
分项义务 · 「公共交通经营单位应当履行下列职责：」
-/
def check_3e00f0a7cfa9_8 := review .obligation 5
theorem rule_3e00f0a7cfa9_8 (xs : List Item) :
    check_3e00f0a7cfa9_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3e00f0a7cfa9_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3e00f0a7cfa9_8 (List.replicate 5 .yes) = .clear := by decide
example : check_3e00f0a7cfa9_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_3e00f0a7cfa9_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文
第十五条　乘客应当遵守下列规定：
（一）遵守治安管理规定；
（二）携带、托运、寄存物品时，接受治安安全检查；
（三）精神病患者乘车时，应当有专人监护；
（四）定员座位六人以下的客运出租汽车出市区登记时，乘客随之登记。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_3e00f0a7cfa9_15 := review .obligation 4
theorem rule_3e00f0a7cfa9_15 (xs : List Item) :
    check_3e00f0a7cfa9_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3e00f0a7cfa9_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3e00f0a7cfa9_15 (List.replicate 4 .yes) = .clear := by decide
example : check_3e00f0a7cfa9_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_3e00f0a7cfa9_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文
第二条　本条例适用于本市行政区域内公共电信基础设施的建设、保护和管理活动。
地域和事项 · 「本条例适用于本市行政区域内公共电信基础设施的建设、保护和管理活动。」
-/
def domain_ee90328799ee_2 : Domain := ⟨"天津市", "", "公共电信基础设施的建设、保护和管理活动", false⟩
def check_ee90328799ee_2 := route domain_ee90328799ee_2
theorem rule_ee90328799ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee90328799ee_2 p c fact other = .included ↔ territory domain_ee90328799ee_2 p c ∧
    fact domain_ee90328799ee_2.subject = .yes ∧ (domain_ee90328799ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee90328799ee_2 p c fact other
example : check_ee90328799ee_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_ee90328799ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee90328799ee_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文
第十一条　新建、改建、扩建公园的规划设计，应当符合下列要求：
（一）公园设计符合设计规范的要求；
（二）公园功能定位符合城市绿地系统规划的要求；
（三）绿化用地面积、建筑物占地面积与公园面积的比例符合相关设计标准；
（四）园林景观设计具有较高文化品位；
（五）公园内基础设施的设置符合相关设计标准；
（六）公园周围具备与其游人流量相适应的交通集散条件。
分项义务 · 「新建、改建、扩建公园的规划设计，应当符合下列要求：」
-/
def check_f36e820925ef_11 := review .obligation 6
theorem rule_f36e820925ef_11 (xs : List Item) :
    check_f36e820925ef_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f36e820925ef_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f36e820925ef_11 (List.replicate 6 .yes) = .clear := by decide
example : check_f36e820925ef_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_f36e820925ef_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文
第二十八条　游人应当履行下列义务：
（一）文明游园，遵守公园管理规定，不得妨碍公园正常管理活动；
（二）爱护公园环境卫生，不得随地吐痰、便溺，不得乱扔果皮、纸屑、烟蒂、口香糖及其他物品；
（三）爱护公园各类设施设备，不得损毁公园花草树木，不得损坏设施设备或者乱刻乱画；
（四）维护公园游览秩序，不得携带危险品、宠物入园，不得驾驶机动车、非机动车入园，不得擅自散发宣传品、贩卖物品；
（五）维护公园休憩环境，不得妨碍他人游览，不得噪声影响公共安宁；
（六）注意公园安全提示，不得在非游泳、垂钓、烧烤区域游泳、垂钓、烧烤。
分项义务 · 「游人应当履行下列义务：」
-/
def check_f36e820925ef_28 := review .obligation 6
theorem rule_f36e820925ef_28 (xs : List Item) :
    check_f36e820925ef_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f36e820925ef_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f36e820925ef_28 (List.replicate 6 .yes) = .clear := by decide
example : check_f36e820925ef_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_f36e820925ef_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
原文
第二十一条　警务辅助人员应当履行下列义务：
（一）遵守法律、法规和规章；
（二）服从公安机关管理，听从人民警察指挥；
（三）忠于职守，勤勉尽责，文明履职；
（四）保守国家秘密和工作秘密；
（五）法律、法规规定和劳动合同约定的其他义务。
分项义务 · 「警务辅助人员应当履行下列义务：」
-/
def check_46b7a8148646_21 := review .obligation 5
theorem rule_46b7a8148646_21 (xs : List Item) :
    check_46b7a8148646_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_46b7a8148646_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_46b7a8148646_21 (List.replicate 5 .yes) = .clear := by decide
example : check_46b7a8148646_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_46b7a8148646_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文
第四十四条　车辆通行收费公路，不得有下列行为：
（一）无通行卡、倒卡、使用伪造通行卡；
（二）假冒法定减免通行费车辆；
（三）干扰联网收费系统正常运行；
（四）其他偷逃车辆通行费的行为。
违反前款规定，通行车辆应当按照车辆出站点距联网内入市最远端的最短路径距离交纳车辆通行费。
分项禁止 · 「车辆通行收费公路，不得有下列行为：」
-/
def check_14204e7dde11_44 := review .prohibition 4
theorem rule_14204e7dde11_44 (xs : List Item) :
    check_14204e7dde11_44 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_14204e7dde11_44 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_14204e7dde11_44 (List.replicate 4 .no) = .clear := by decide
example : check_14204e7dde11_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_14204e7dde11_44 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文
第二条　本条例适用于本市行政区域内养老服务及其监督管理活动。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、文体娱乐、精神慰藉、医疗保健、康复护理、安宁疗护、紧急救援等服务。
地域和事项 · 「本条例适用于本市行政区域内养老服务及其监督管理活动。」
-/
def domain_c1f051990a50_2 : Domain := ⟨"天津市", "", "养老服务及其监督管理活动", false⟩
def check_c1f051990a50_2 := route domain_c1f051990a50_2
theorem rule_c1f051990a50_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1f051990a50_2 p c fact other = .included ↔ territory domain_c1f051990a50_2 p c ∧
    fact domain_c1f051990a50_2.subject = .yes ∧ (domain_c1f051990a50_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1f051990a50_2 p c fact other
example : check_c1f051990a50_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_c1f051990a50_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1f051990a50_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第二条　本条例适用于本市行政区域内的农业机械化促进及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内的农业机械化促进及相关管理活动。」
-/
def domain_140d55b85f46_2 : Domain := ⟨"天津市", "", "的农业机械化促进及相关管理活动", false⟩
def check_140d55b85f46_2 := route domain_140d55b85f46_2
theorem rule_140d55b85f46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_140d55b85f46_2 p c fact other = .included ↔ territory domain_140d55b85f46_2 p c ∧
    fact domain_140d55b85f46_2.subject = .yes ∧ (domain_140d55b85f46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_140d55b85f46_2 p c fact other
example : check_140d55b85f46_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_140d55b85f46_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_140d55b85f46_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文
第五条　农村集体资产管理工作行政主管部门履行下列职责：
（一）贯彻执行农村集体资产管理的法律、法规和规章；
（二）指导村集体经济组织建立健全集体资产管理机构；
（三）指导、监督村集体资产管理机构依法对集体资产进行管理；
（四）指导、监督村集体经济组织建立健全集体资产的登记、统计、考核、审计等管理制度；
（五）负责民主理财监督小组的工作指导和业务培训；
（六）法律、法规规定的其他职责。
分项义务 · 「农村集体资产管理工作行政主管部门履行下列职责：」
-/
def check_3983896a840e_5 := review .obligation 6
theorem rule_3983896a840e_5 (xs : List Item) :
    check_3983896a840e_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3983896a840e_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3983896a840e_5 (List.replicate 6 .yes) = .clear := by decide
example : check_3983896a840e_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_3983896a840e_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文
第九条　村集体经济组织管理机构履行下列职责：
（一）贯彻执行农村集体资产管理的法律、法规和规章；
（二）执行本集体经济组织的章程、决议和决定；
（三）负责集体资产的日常管理工作；
（四）制定集体资产的管理制度，保证集体资产的保值增值；
（五）派员参加投资企业的管理工作；
（六）依法与集体资产的经营者、使用者签订承包、租赁、使用等合同；
（七）定期报告集体资产管理工作情况；
（八）负责组织对集体资产的评估和对经营者、使用者进行定期审计以及离任审计。
分项义务 · 「村集体经济组织管理机构履行下列职责：」
-/
def check_3983896a840e_9 := review .obligation 8
theorem rule_3983896a840e_9 (xs : List Item) :
    check_3983896a840e_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3983896a840e_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3983896a840e_9 (List.replicate 8 .yes) = .clear := by decide
example : check_3983896a840e_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_3983896a840e_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文
第十五条　村集体资产有下列情形之一的，应当进行资产评估：
（一）承包、租赁集体资产的；
（二）以集体资产进行参股、联营、合资和合作经营的；
（三）以拍卖、转让、出售等方式变更集体资产产权的；
（四）其他需要进行资产评估的。
集体资产评估结果应当经村集体经济组织成员大会或者村集体经济组织成员代表大会确认，并向乡、镇人民政府备案。
列举情形之一 · 「村集体资产有下列情形之一的，应当进行资产评估：」
-/
def check_3983896a840e_15 := review .alternative 4
theorem rule_3983896a840e_15 (xs : List Item) :
    check_3983896a840e_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_3983896a840e_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_3983896a840e_15 (List.replicate 4 .no) = .clear := by decide
example : check_3983896a840e_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_3983896a840e_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文
第十八条　民主理财监督小组履行下列职责：
（一）对村集体经济组织管理机构执行集体经济组织成员大会或者集体经济组织成员代表大会决定事项的情况进行监督；
（二）检查、监督村集体经济组织管理机构的资产管理和财务活动；
（三）监督集体资产招标、投标活动以及合同的签订和履行；
（四）听取和反映集体经济组织成员对集体资产管理工作的意见和建议；
（五）集体经济组织成员大会或者集体经济组织成员代表大会赋予的其他职责。
分项义务 · 「民主理财监督小组履行下列职责：」
-/
def check_3983896a840e_18 := review .obligation 5
theorem rule_3983896a840e_18 (xs : List Item) :
    check_3983896a840e_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3983896a840e_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3983896a840e_18 (List.replicate 5 .yes) = .clear := by decide
example : check_3983896a840e_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_3983896a840e_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第二条　本条例适用于本市行政区域内的动物防疫及其监督管理活动。
本条例所称动物防疫，是指动物疫病的预防、控制、诊疗、净化、消灭和动物、动物产品的检疫，以及病死动物、病害动物产品的无害化处理。
地域和事项 · 「本条例适用于本市行政区域内的动物防疫及其监督管理活动。」
-/
def domain_1be1187dbca8_2 : Domain := ⟨"天津市", "", "的动物防疫及其监督管理活动", false⟩
def check_1be1187dbca8_2 := route domain_1be1187dbca8_2
theorem rule_1be1187dbca8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1be1187dbca8_2 p c fact other = .included ↔ territory domain_1be1187dbca8_2 p c ∧
    fact domain_1be1187dbca8_2.subject = .yes ∧ (domain_1be1187dbca8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1be1187dbca8_2 p c fact other
example : check_1be1187dbca8_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_1be1187dbca8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1be1187dbca8_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第二条　本条例适用于本市行政区域内的劳动和社会保障监察活动。
地域和事项 · 「本条例适用于本市行政区域内的劳动和社会保障监察活动。」
-/
def domain_fdd56c4e47df_2 : Domain := ⟨"天津市", "", "的劳动和社会保障监察活动", false⟩
def check_fdd56c4e47df_2 := route domain_fdd56c4e47df_2
theorem rule_fdd56c4e47df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fdd56c4e47df_2 p c fact other = .included ↔ territory domain_fdd56c4e47df_2 p c ∧
    fact domain_fdd56c4e47df_2.subject = .yes ∧ (domain_fdd56c4e47df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fdd56c4e47df_2 p c fact other
example : check_fdd56c4e47df_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_fdd56c4e47df_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fdd56c4e47df_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第九条　劳动保障行政部门应当履行下列职责：
（一）宣传贯彻劳动保障法律、法规和政策；
（二）监察用人单位遵守和执行劳动保障法律、法规的情况；
（三）受理对违反劳动保障法律、法规行为的投诉和举报；
（四）依法查处和纠正违反劳动保障法律、法规的行为；
（五）负责劳动保障监察人员的培训、任命、考核、监督和管理。
分项义务 · 「劳动保障行政部门应当履行下列职责：」
-/
def check_fdd56c4e47df_9 := review .obligation 5
theorem rule_fdd56c4e47df_9 (xs : List Item) :
    check_fdd56c4e47df_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fdd56c4e47df_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fdd56c4e47df_9 (List.replicate 5 .yes) = .clear := by decide
example : check_fdd56c4e47df_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_fdd56c4e47df_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文
第六条　人大街道工委应当在街道辖区内履行下列职责：
（一）宣传贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定；
（二）联系人大代表，听取和反映人大代表的意见和建议，帮助人大代表解决执行代表职务中遇到的问题和困难；
（三）服务和组织区人大代表围绕经济社会发展和关系群众切身利益、社会普遍关注的问题，开展调研、考察等活动；
（四）服务和组织人大代表开展联系选民和群众活动，听取和反映群众的意见和要求；
（五）为区人大代表出席人民代表大会会议、参加闭会期间活动提供服务保障，协助代表提出议案及建议、批评和意见；
（六）开展对人民代表大会制度、人大工作、人大代表履职的宣传；
（七）法律法规规定的其他工作。
分项义务 · 「人大街道工委应当在街道辖区内履行下列职责：」
-/
def check_ce5d489fbbe3_6 := review .obligation 7
theorem rule_ce5d489fbbe3_6 (xs : List Item) :
    check_ce5d489fbbe3_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ce5d489fbbe3_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ce5d489fbbe3_6 (List.replicate 7 .yes) = .clear := by decide
example : check_ce5d489fbbe3_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_ce5d489fbbe3_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文
第二十一条　市医疗纠纷人民调解委员会调解医疗纠纷应当遵守下列规定：
(一)指定一名人民调解员为调解主持人，医患双方当事人对调解主持人提出回避要求且有正当理由的，市医疗纠纷人民调解委员会应当予以调换；
(二)召集医患双方当事人到市医疗纠纷人民调解委员会进行调解；
(三)告知医患双方当事人可以委托一至二名代理人参加调解。
分项义务 · 「市医疗纠纷人民调解委员会调解医疗纠纷应当遵守下列规定：」
-/
def check_d66391822e46_21 := review .obligation 3
theorem rule_d66391822e46_21 (xs : List Item) :
    check_d66391822e46_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d66391822e46_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d66391822e46_21 (List.replicate 3 .yes) = .clear := by decide
example : check_d66391822e46_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_d66391822e46_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文
第五条　卫生计生行政部门负责监督、指导本行政区域内医院安全秩序管理工作，履行下列职责：
（一）制定医院安全秩序管理工作规范和考核办法，督促医院建立健全相关管理制度；
（二）组织指导医院开展安全教育和培训；
（三）对医院安全秩序管理工作进行检查，发现问题提出整改意见，督促医院及时整改，消除安全隐患；
（四）指导、协助医院及时处置有关安全秩序的重大事件；
（五）对有较大影响的安全秩序事件会同有关部门做好信息发布。
分项义务 · 「卫生计生行政部门负责监督、指导本行政区域内医院安全秩序管理工作，履行下列职责：」
-/
def check_2fec6f709158_5 := review .obligation 5
theorem rule_2fec6f709158_5 (xs : List Item) :
    check_2fec6f709158_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2fec6f709158_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2fec6f709158_5 (List.replicate 5 .yes) = .clear := by decide
example : check_2fec6f709158_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_2fec6f709158_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文
第六条　公安机关对医院安全秩序管理工作履行下列职责：
（一）会同卫生计生行政部门指导、督促医院按照有关规定做好安全防范系统建设；
（二）指导医院进行安全保卫的技能培训；
（三）在三级医院和有条件的二级医院设立警务室，配备相应的警力，并加强对医院的日常巡逻；
（四）在医院门前道路设置交通警示标志，施划交通标线，根据道路交通安全需要设置相关的交通安全设施，并在医院周围交通易堵部位和时段加强疏导，确保急救通道畅通；
（五）在医院发生聚众滋事、侵害患者和医务人员人身安全等扰乱医院安全秩序情况时，迅速出警，依法处置。
分项义务 · 「公安机关对医院安全秩序管理工作履行下列职责：」
-/
def check_2fec6f709158_6 := review .obligation 5
theorem rule_2fec6f709158_6 (xs : List Item) :
    check_2fec6f709158_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2fec6f709158_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2fec6f709158_6 (List.replicate 5 .yes) = .clear := by decide
example : check_2fec6f709158_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_2fec6f709158_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文
第二条　本条例适用于本市行政区域内历史文化名城保护及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内历史文化名城保护及其相关活动。」
-/
def domain_cb0a147a2168_2 : Domain := ⟨"天津市", "", "历史文化名城保护及其相关活动", false⟩
def check_cb0a147a2168_2 := route domain_cb0a147a2168_2
theorem rule_cb0a147a2168_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cb0a147a2168_2 p c fact other = .included ↔ territory domain_cb0a147a2168_2 p c ∧
    fact domain_cb0a147a2168_2.subject = .yes ∧ (domain_cb0a147a2168_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cb0a147a2168_2 p c fact other
example : check_cb0a147a2168_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_cb0a147a2168_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cb0a147a2168_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文
第二十二条　编制本市历史文化名城保护规划应当符合国土空间总体规划的要求，与相关专项规划相衔接，并广泛征求有关部门、专家和公众的意见。
本市历史文化名城保护规划应当包括下列内容：
（一）保护原则、保护对象、保护内容和保护范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局和历史风貌保护要求；
（四）历史文化名镇、名村、街区的核心保护范围和建设控制地带；
（五）保护规划分期实施方案；
（六）国家和本市规定的其他内容。
分项义务 · 「本市历史文化名城保护规划应当包括下列内容：」
-/
def check_cb0a147a2168_22 := review .obligation 6
theorem rule_cb0a147a2168_22 (xs : List Item) :
    check_cb0a147a2168_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cb0a147a2168_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cb0a147a2168_22 (List.replicate 6 .yes) = .clear := by decide
example : check_cb0a147a2168_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_cb0a147a2168_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文
第二条　本条例适用于本市行政区域内的历史风貌建筑和历史风貌建筑区的确定、保护、利用和管理。
地域和事项 · 「本条例适用于本市行政区域内的历史风貌建筑和历史风貌建筑区的确定、保护、利用和管理。」
-/
def domain_69180cb24895_2 : Domain := ⟨"天津市", "", "的历史风貌建筑和历史风貌建筑区的确定、保护、利用和管理", false⟩
def check_69180cb24895_2 := route domain_69180cb24895_2
theorem rule_69180cb24895_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_69180cb24895_2 p c fact other = .included ↔ territory domain_69180cb24895_2 p c ∧
    fact domain_69180cb24895_2.subject = .yes ∧ (domain_69180cb24895_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_69180cb24895_2 p c fact other
example : check_69180cb24895_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_69180cb24895_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_69180cb24895_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文
第二条　本规定适用于本市行政区域内反食品浪费的宣传教育、监督管理及其相关活动。
地域和事项 · 「本规定适用于本市行政区域内反食品浪费的宣传教育、监督管理及其相关活动。」
-/
def domain_6a6e1f1f0643_2 : Domain := ⟨"天津市", "", "反食品浪费的宣传教育、监督管理及其相关活动", false⟩
def check_6a6e1f1f0643_2 := route domain_6a6e1f1f0643_2
theorem rule_6a6e1f1f0643_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a6e1f1f0643_2 p c fact other = .included ↔ territory domain_6a6e1f1f0643_2 p c ∧
    fact domain_6a6e1f1f0643_2.subject = .yes ∧ (domain_6a6e1f1f0643_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a6e1f1f0643_2 p c fact other
example : check_6a6e1f1f0643_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_6a6e1f1f0643_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a6e1f1f0643_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第二条　本市行政区域内的司法鉴定活动及相关监督管理，适用本条例。
地域和事项 · 「本市行政区域内的司法鉴定活动及相关监督管理，适用本条例。」
-/
def domain_ee98dc9bc782_2 : Domain := ⟨"天津市", "", "的司法鉴定活动及相关监督管理", false⟩
def check_ee98dc9bc782_2 := route domain_ee98dc9bc782_2
theorem rule_ee98dc9bc782_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee98dc9bc782_2 p c fact other = .included ↔ territory domain_ee98dc9bc782_2 p c ∧
    fact domain_ee98dc9bc782_2.subject = .yes ∧ (domain_ee98dc9bc782_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee98dc9bc782_2 p c fact other
example : check_ee98dc9bc782_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_ee98dc9bc782_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee98dc9bc782_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第二十条　司法鉴定人应当履行下列义务：
（一）受所在司法鉴定机构指派按照规定时限独立完成鉴定工作，并出具鉴定意见；
（二）对鉴定意见负责；
（三）依法回避；
（四）妥善保管鉴定材料；
（五）依法出庭作证，回答与鉴定有关的询问；
（六）自觉接受司法行政部门的管理和监督、检查；
（七）执行司法鉴定信息化业务流程管理要求；
（八）参加教育培训；
（九）依法承办司法鉴定援助事项；
（十）法律、法规规定的其他义务。
司法鉴定人应当在一个司法鉴定机构中从事司法鉴定业务。
分项义务 · 「司法鉴定人应当履行下列义务：」
-/
def check_ee98dc9bc782_20 := review .obligation 10
theorem rule_ee98dc9bc782_20 (xs : List Item) :
    check_ee98dc9bc782_20 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ee98dc9bc782_20 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ee98dc9bc782_20 (List.replicate 10 .yes) = .clear := by decide
example : check_ee98dc9bc782_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_ee98dc9bc782_20 (List.replicate 9 .no) = .wrongCount := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第二十八条　司法鉴定人有下列情形之一的，应当回避：
（一）是鉴定事项涉及案件当事人或者当事人、诉讼代理人的近亲属的；
（二）与鉴定事项涉及案件有利害关系的；
（三）与鉴定事项涉及案件当事人、诉讼代理人有其他关系，可能影响鉴定客观、公正的；
（四）参加过同一鉴定事项鉴定，或者作为专家提供过咨询意见，或者作为有专门知识的人参与过同一鉴定事项法庭质证的。
委托人要求有前款规定情形的司法鉴定人回避，应当向该司法鉴定人所在的司法鉴定机构提出，由司法鉴定机构作出决定。委托人对司法鉴定机构作出不回避决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_ee98dc9bc782_28 := review .alternative 4
theorem rule_ee98dc9bc782_28 (xs : List Item) :
    check_ee98dc9bc782_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ee98dc9bc782_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ee98dc9bc782_28 (List.replicate 4 .no) = .clear := by decide
example : check_ee98dc9bc782_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_ee98dc9bc782_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第三十一条　司法鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）委托人撤销鉴定委托或者要求终止鉴定的；
（二）发现鉴定材料不完整、不充分或者鉴定材料耗尽、损毁或者自然损坏，委托人不能在约定时限内补充或者拒绝补充符合要求的鉴定材料的；
（三）委托人不履行司法鉴定委托书约定的义务或者被鉴定人不予配合，致使鉴定无法继续进行的；
（四）因不可抗力致使鉴定无法进行的；
（五）委托人或者当事人拒绝支付鉴定费用的；
（六）发现委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；
（七）法律、法规和规章规定的其他情形。
司法鉴定过程中，发现有本条例第二十六条第一项至第三项规定情形的，司法鉴定机构应当终止鉴定。
列举情形之一 · 「司法鉴定过程中有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_ee98dc9bc782_31 := review .alternative 7
theorem rule_ee98dc9bc782_31 (xs : List Item) :
    check_ee98dc9bc782_31 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_ee98dc9bc782_31 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_ee98dc9bc782_31 (List.replicate 7 .no) = .clear := by decide
example : check_ee98dc9bc782_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_ee98dc9bc782_31 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第二十条　房地产开发企业销售商品房时，应当遵守下列规定：
（一）向购房人出示商品房销售许可证；
（二）不得在商品房买卖合同约定的价格之外，另行收取其他费用；
（三）不得在未解除商品房买卖合同前，将作为合同标的物的商品房再行销售给他人；
（四）出售已经设定抵押的商品房，应当书面征得抵押权人同意，并书面告知购房人。
分项义务 · 「房地产开发企业销售商品房时，应当遵守下列规定：」
-/
def check_9e9379235293_20 := review .obligation 4
theorem rule_9e9379235293_20 (xs : List Item) :
    check_9e9379235293_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9e9379235293_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9e9379235293_20 (List.replicate 4 .yes) = .clear := by decide
example : check_9e9379235293_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_9e9379235293_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第二条　在本市行政区域内从事图书、报刊出版经营活动，适用本条例。
本条例所称出版经营活动，包括图书、报刊的出版、印刷和发行。
内部资料性图书、报刊的委印、承印活动，适用本条例。
地域和事项 · 「在本市行政区域内从事图书、报刊出版经营活动，适用本条例。」
-/
def domain_b45572ad6059_2 : Domain := ⟨"天津市", "", "从事图书、报刊出版经营活动", false⟩
def check_b45572ad6059_2 := route domain_b45572ad6059_2
theorem rule_b45572ad6059_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b45572ad6059_2 p c fact other = .included ↔ territory domain_b45572ad6059_2 p c ∧
    fact domain_b45572ad6059_2.subject = .yes ∧ (domain_b45572ad6059_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b45572ad6059_2 p c fact other
example : check_b45572ad6059_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_b45572ad6059_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b45572ad6059_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第二十一条　委印内部资料性图书、报刊应当遵守下列规定：
（一）不得含有法律、法规禁止的内容和国家明令禁止的内容；
（二）严格按照准印证核准的项目印刷，不得擅自更改，不得使用准印证印刷其他图书、报刊；
（三）严格限定在本系统、本行业、本单位内部交流，不得收取任何费用，不得刊登广告，不得在社会上征订发行，不得发行到境外，不得搞有偿经营性活动，不得与外单位以“合作”形式进行印刷、发行；
（四）必须在图书、报刊印刷企业印刷，注明内部资料，并在明显位置完整地印出准印证编号、委印和承印单位名称，不得省略或者伪造。
分项义务 · 「委印内部资料性图书、报刊应当遵守下列规定：」
-/
def check_b45572ad6059_21 := review .obligation 4
theorem rule_b45572ad6059_21 (xs : List Item) :
    check_b45572ad6059_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b45572ad6059_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b45572ad6059_21 (List.replicate 4 .yes) = .clear := by decide
example : check_b45572ad6059_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_b45572ad6059_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第三十二条　从事图书、报刊发行业务的单位和个人，必须遵守下列规定：
（一）不得从非图书、报刊出版、发行单位进货；
（二）不得以任何形式参与买卖书号、刊号、版号；
（三）不得超出出版行政部门核准的范围经营；
（四）不得搭配销售和强行推销图书、报刊；
（五）不得擅自更改图书、报刊的版权页；
（六）不得以任何形式出卖、出借、出租、转让经营许可证。
分项义务 · 「从事图书、报刊发行业务的单位和个人，必须遵守下列规定：」
-/
def check_b45572ad6059_32 := review .obligation 6
theorem rule_b45572ad6059_32 (xs : List Item) :
    check_b45572ad6059_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b45572ad6059_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b45572ad6059_32 (List.replicate 6 .yes) = .clear := by decide
example : check_b45572ad6059_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_b45572ad6059_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第二条　本条例适用于本市行政区域内土地的保护、开发、利用、经营以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内土地的保护、开发、利用、经营以及相关监督管理活动。」
-/
def domain_a4b35057b5bb_2 : Domain := ⟨"天津市", "", "土地的保护、开发、利用、经营以及相关监督管理活动", false⟩
def check_a4b35057b5bb_2 := route domain_a4b35057b5bb_2
theorem rule_a4b35057b5bb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a4b35057b5bb_2 p c fact other = .included ↔ territory domain_a4b35057b5bb_2 p c ∧
    fact domain_a4b35057b5bb_2.subject = .yes ∧ (domain_a4b35057b5bb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a4b35057b5bb_2 p c fact other
example : check_a4b35057b5bb_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_a4b35057b5bb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a4b35057b5bb_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文
第二条　本条例适用于本市行政区域内的土壤污染防治及相关活动。
地域和事项 · 「本条例适用于本市行政区域内的土壤污染防治及相关活动。」
-/
def domain_3edf90c2581f_2 : Domain := ⟨"天津市", "", "的土壤污染防治及相关活动", false⟩
def check_3edf90c2581f_2 := route domain_3edf90c2581f_2
theorem rule_3edf90c2581f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3edf90c2581f_2 p c fact other = .included ↔ territory domain_3edf90c2581f_2 p c ∧
    fact domain_3edf90c2581f_2.subject = .yes ∧ (domain_3edf90c2581f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3edf90c2581f_2 p c fact other
example : check_3edf90c2581f_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_3edf90c2581f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3edf90c2581f_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文
第九条　编制地下空间规划，应当符合下列要求：
（一）适应本市经济社会发展水平，统筹协调近期建设和远景发展、局部利益和整体利益、开发利用和生态环境的关系；
（二）平战结合，处理好地下人民防空设施的平战转化和非人民防空设施的兼容，保障平时合理利用和战时以及突发事件、防灾抗灾的应急使用；
（三）地上、地下空间资源统筹规划、综合开发利用，确定竖向分层、横向连通，规定不同层次的宜建项目、禁建项目，明确同一层次不同建设项目的优先规则；
（四）保证地上、地下必要的通道联系。地下空间的建设、使用不得影响地上建筑物、构筑物的安全。
分项义务 · 「编制地下空间规划，应当符合下列要求：」
-/
def check_d03b7849f840_9 := review .obligation 4
theorem rule_d03b7849f840_9 (xs : List Item) :
    check_d03b7849f840_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d03b7849f840_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d03b7849f840_9 (List.replicate 4 .yes) = .clear := by decide
example : check_d03b7849f840_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_d03b7849f840_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文
第二条　本条例适用于本市行政区域内标准地名的命名、更名、公布、使用、标志设置以及相关管理工作。
地域和事项 · 「本条例适用于本市行政区域内标准地名的命名、更名、公布、使用、标志设置以及相关管理工作。」
-/
def domain_1deeda4d6617_2 : Domain := ⟨"天津市", "", "标准地名的命名、更名、公布、使用、标志设置以及相关管理工作", false⟩
def check_1deeda4d6617_2 := route domain_1deeda4d6617_2
theorem rule_1deeda4d6617_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1deeda4d6617_2 p c fact other = .included ↔ territory domain_1deeda4d6617_2 p c ∧
    fact domain_1deeda4d6617_2.subject = .yes ∧ (domain_1deeda4d6617_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1deeda4d6617_2 p c fact other
example : check_1deeda4d6617_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_1deeda4d6617_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1deeda4d6617_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文
第九条　地名命名应当符合下列规定：
（一）有利于维护国家主权、领土完整、民族尊严和人民团结；
（二）有利于弘扬社会主义核心价值观和中华传统文化；
（三）符合地名规划要求，反映历史、文化和地理特征，含义健康、方便使用；
（四）一般不以人名作地名，禁止用国家领导人的名字作地名；
（五）禁止以外国地名以及同音字作地名；
（六）禁止用企业名称、商标名称为道路、桥梁、机场、火车站、轨道交通站点、隧道、港口、码头、公园、广场等公共设施和居住区命名，本市已有地名除外；
（七）由专名和通名组成，用字规范，简洁易读，不使用生僻字，同类地名不使用同音字、近音字以及与其他地名相近似、容易引起混淆的字；
（八）派生地名与主地名相统一；
（九）法律、行政法规的其他规定。
地名的定性词语应当与事实相符，以楼、厦、苑、广场、花园、公寓、别墅、中心、山庄等形象名称作通名的，应当符合本市有关规定。
分项义务 · 「地名命名应当符合下列规定：」
-/
def check_1deeda4d6617_9 := review .obligation 9
theorem rule_1deeda4d6617_9 (xs : List Item) :
    check_1deeda4d6617_9 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1deeda4d6617_9 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1deeda4d6617_9 (List.replicate 9 .yes) = .clear := by decide
example : check_1deeda4d6617_9 (List.replicate 9 .unknown) = .pending := by decide
example : check_1deeda4d6617_9 (List.replicate 8 .no) = .wrongCount := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文
第十一条　门楼牌号的编排，应当符合下列规定：
（一）使用阿拉伯数字编号；
（二）同一标准地名范围内的建筑物，按照坐落顺序统一编排，不得跳号、同号；
（三）门号、楼栋号、楼单元号按照统一序列编排；
（四）道路两侧的建筑物按照规定的间距标准编排，相邻建筑间距超过规定标准的，预留备用门牌号。
分项义务 · 「门楼牌号的编排，应当符合下列规定：」
-/
def check_1deeda4d6617_11 := review .obligation 4
theorem rule_1deeda4d6617_11 (xs : List Item) :
    check_1deeda4d6617_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1deeda4d6617_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1deeda4d6617_11 (List.replicate 4 .yes) = .clear := by decide
example : check_1deeda4d6617_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_1deeda4d6617_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文
第五十四条　提出地方性法规案，应当具备下列内容：
（一）提请审议地方性法规草案的议案；
（二）地方性法规草案；
（三）关于地方性法规草案的说明。
提案人提出地方性法规案时，应当同时提供必要的参阅资料；以修正案或者修改决定的形式修改地方性法规的，还应当附修改前后的对照文本。
关于地方性法规草案的说明应当包括制定或者修改地方性法规的必要性、可行性、起草过程和主要内容，以及起草过程中对重大分歧意见的协调处理情况。
分项义务 · 「提出地方性法规案，应当具备下列内容：」
-/
def check_2f5eb3d9452c_54 := review .obligation 3
theorem rule_2f5eb3d9452c_54 (xs : List Item) :
    check_2f5eb3d9452c_54 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f5eb3d9452c_54 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f5eb3d9452c_54 (List.replicate 3 .yes) = .clear := by decide
example : check_2f5eb3d9452c_54 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f5eb3d9452c_54 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文
第十四条　城市供水企业和自建供水设施对外供水的企业(以下统称供水企业)，应当经市场监督管理部门市场主体登记后，方可从事经营活动。
供水企业应当符合下列条件：
（一）有稳定的供水水源；
（二）有符合设计要求的制水和输水配水设施；
（三）有符合国家城市供水水质标准的供水水质检测报告；
（四）有原水水质和供水水质检测能力；
（五）有卫生行政管理部门核发的卫生许可证；
（六）有合格的从业人员；
（七）有保证安全、稳定供水的规章制度；
（八）符合法律、法规规定的其他条件。
自建供水设施的单位向本单位内部提供生活饮用水的，应当符合本条第二款规定的条件，接受市供水管理部门的监督。
供水企业无法继续经营的，应当对用户用水作出妥善安置。
分项义务 · 「供水企业应当符合下列条件：」
-/
def check_bbd99c4fbf77_14 := review .obligation 8
theorem rule_bbd99c4fbf77_14 (xs : List Item) :
    check_bbd99c4fbf77_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bbd99c4fbf77_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bbd99c4fbf77_14 (List.replicate 8 .yes) = .clear := by decide
example : check_bbd99c4fbf77_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_bbd99c4fbf77_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文
第二条　本市行政区域内的城市更新及其监督管理，适用本条例。
本条例所称城市更新，是指在本市城镇开发边界内，对城市空间形态和城市功能持续完善和优化调整的活动。
地域和事项 · 「本市行政区域内的城市更新及其监督管理，适用本条例。」
-/
def domain_b8083ba54a43_2 : Domain := ⟨"天津市", "", "的城市更新及其监督管理", false⟩
def check_b8083ba54a43_2 := route domain_b8083ba54a43_2
theorem rule_b8083ba54a43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8083ba54a43_2 p c fact other = .included ↔ territory domain_b8083ba54a43_2 p c ∧
    fact domain_b8083ba54a43_2.subject = .yes ∧ (domain_b8083ba54a43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8083ba54a43_2 p c fact other
example : check_b8083ba54a43_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_b8083ba54a43_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8083ba54a43_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文
第二十条　实施城市更新应当遵守下列要求：
（一）稳妥推进危险住房改造，消除既有建筑各类安全隐患，提升抗震、消防安全性能，持续改善建筑功能；
（二）整治老旧小区及周边环境，完善小区停车、供电、充电、消防、通信等配套基础设施，持续提升老旧小区居住环境、设施条件、服务功能；
（三）完善社区基本公共服务设施、便民商业服务设施、公共活动场地等，提升社区养老、托育、医疗等公共服务水平，建设安全健康、设施完善、管理有序的完整社区；
（四）推动老旧商业街区改造提升，完善配套设施，优化交通组织，提升公共空间品质，丰富商业业态，创新消费场景，促进老旧商业街区功能转换、业态升级、活力提升；
（五）盘活利用闲置低效厂区、厂房和设施，推动老旧厂区更新改造，加强工业遗产保护利用，植入新业态新功能；
（六）推进城中村改造，采取拆除新建、整治提升、拆整结合等方式，切实消除安全风险隐患，改善居住条件和生活环境；
（七）充分利用存量闲置房屋和低效用地，完善民生领域公共服务设施，推进适老化、适儿化改造，加快公共场所无障碍环境建设改造，因地制宜完善全民健身场地设施，科学布局新型公共文化空间，加强公共停车设施建设；
（八）加强韧性安全城市建设，推进城市燃气、供水、排水、污水、供热、供电等管线管网改造，完善城市防洪、防涝、防灾等设施，推进海绵城市建设，提升城市安全水平和防范重大风险能力；
（九）推动城市发展绿色低碳转型，推进城市生态空间修复和环境治理，推进城市绿环绿廊绿楔绿道建设，完善城市滨水空间、慢行系统，因地制宜建设社区公园和口袋公园；
（十）加强城市历史文化保护传承，推进历史文化街区修复和不可移动文物、历史风貌建筑修缮，加强城市更新重点地区、重要地段风貌管控，严格管理超大体量公共建筑、超高层建筑；
（十一）国家和本市规定的其他要求。
分项义务 · 「实施城市更新应当遵守下列要求：」
-/
def check_b8083ba54a43_20 := review .obligation 11
theorem rule_b8083ba54a43_20 (xs : List Item) :
    check_b8083ba54a43_20 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_b8083ba54a43_20 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_b8083ba54a43_20 (List.replicate 11 .yes) = .clear := by decide
example : check_b8083ba54a43_20 (List.replicate 11 .unknown) = .pending := by decide
example : check_b8083ba54a43_20 (List.replicate 10 .no) = .wrongCount := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第二条　本市行政区域内城镇排水和再生水利用的规划、管理、运营，城镇排水设施、污水处理设施和再生水利用设施的建设、维护与保护，以及城镇内涝防治，适用本条例。
本条例所称城镇排水，是指对城镇污水和雨水的接纳、输送、排放，以及城镇污水的处理。
本条例所称再生水，是指城镇污水经处理净化后，达到国家和本市规定相关水质标准，满足相应使用功能的非饮用水。
地域和事项 · 「本市行政区域内城镇排水和再生水利用的规划、管理、运营，城镇排水设施、污水处理设施和再生水利用设施的建设、维护与保护，以及城镇内涝防治，适用本条例。」
-/
def domain_4973dc53ebc4_2 : Domain := ⟨"天津市", "", "城镇排水和再生水利用的规划、管理、运营，城镇排水设施、污水处理设施和再生水利用设施的建设、维护与保护，以及城镇内涝防治", false⟩
def check_4973dc53ebc4_2 := route domain_4973dc53ebc4_2
theorem rule_4973dc53ebc4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4973dc53ebc4_2 p c fact other = .included ↔ territory domain_4973dc53ebc4_2 p c ∧
    fact domain_4973dc53ebc4_2.subject = .yes ∧ (domain_4973dc53ebc4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4973dc53ebc4_2 p c fact other
example : check_4973dc53ebc4_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_4973dc53ebc4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4973dc53ebc4_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第二十二条　排水户申请领取排水许可证应当具备下列条件：
（一）污水排放口的设置符合城镇排水规划的要求；
（二）排放污水的水质符合国家或者本市规定的有关排放标准；
（三）按照国家有关规定建设相应的预处理设施；
（四）按照国家有关规定在排放口设置便于采样和水量计量的专用检测井和计量设备；实行排污许可重点管理的排水户已按照规定安装自动监测设备；
（五）法律、法规规定的其他条件。
符合前款规定条件的，由城镇排水主管部门核发排水许可证。
分项义务 · 「排水户申请领取排水许可证应当具备下列条件：」
-/
def check_4973dc53ebc4_22 := review .obligation 5
theorem rule_4973dc53ebc4_22 (xs : List Item) :
    check_4973dc53ebc4_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4973dc53ebc4_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4973dc53ebc4_22 (List.replicate 5 .yes) = .clear := by decide
example : check_4973dc53ebc4_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_4973dc53ebc4_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文
第二条　在本市行政区域内，以提升医疗服务水平为目的，开展基因和细胞技术及产品（含药品和医疗器械）的研发、生产和服务以及相关的产业促进、监督管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内，以提升医疗服务水平为目的，开展基因和细胞技术及产品（含药品和医疗器械）的研发、生产和服务以及相关的产业促进、监督管理等活动，适用本条例。」
-/
def domain_1b004e01d568_2 : Domain := ⟨"天津市", "", "，以提升医疗服务水平为目的，开展基因和细胞技术及产品（含药品和医疗器械）的研发、生产和服务以及相关的产业促进、监督管理等活动", false⟩
def check_1b004e01d568_2 := route domain_1b004e01d568_2
theorem rule_1b004e01d568_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b004e01d568_2 p c fact other = .included ↔ territory domain_1b004e01d568_2 p c ∧
    fact domain_1b004e01d568_2.subject = .yes ∧ (domain_1b004e01d568_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b004e01d568_2 p c fact other
example : check_1b004e01d568_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_1b004e01d568_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b004e01d568_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文
第三条　本条例适用于本市行政区域内基本农田保护区的规划、划定、保护和监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内基本农田保护区的规划、划定、保护和监督管理工作。」
-/
def domain_b05ff8383ac8_3 : Domain := ⟨"天津市", "", "基本农田保护区的规划、划定、保护和监督管理工作", false⟩
def check_b05ff8383ac8_3 := route domain_b05ff8383ac8_3
theorem rule_b05ff8383ac8_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b05ff8383ac8_3 p c fact other = .included ↔ territory domain_b05ff8383ac8_3 p c ∧
    fact domain_b05ff8383ac8_3.subject = .yes ∧ (domain_b05ff8383ac8_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_b05ff8383ac8_3 p c fact other
example : check_b05ff8383ac8_3 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_b05ff8383ac8_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b05ff8383ac8_3 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文
第二条　本条例适用于本市行政区域内基本医疗保险的参保、缴费、待遇保障、经办服务及监督管理等活动。
本条例所称基本医疗保险包括职工基本医疗保险和城乡居民基本医疗保险。
地域和事项 · 「本条例适用于本市行政区域内基本医疗保险的参保、缴费、待遇保障、经办服务及监督管理等活动。」
-/
def domain_83ad3ddb4c04_2 : Domain := ⟨"天津市", "", "基本医疗保险的参保、缴费、待遇保障、经办服务及监督管理等活动", false⟩
def check_83ad3ddb4c04_2 := route domain_83ad3ddb4c04_2
theorem rule_83ad3ddb4c04_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83ad3ddb4c04_2 p c fact other = .included ↔ territory domain_83ad3ddb4c04_2 p c ∧
    fact domain_83ad3ddb4c04_2.subject = .yes ∧ (domain_83ad3ddb4c04_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83ad3ddb4c04_2 p c fact other
example : check_83ad3ddb4c04_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_83ad3ddb4c04_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83ad3ddb4c04_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文
第二条　本条例适用于本市行政区域内大运河文化遗产的保护、传承和利用等工作。
本条例所称大运河文化遗产，包括：
（一）全国重点文物保护单位大运河天津段，北起武清区河西务镇木厂闸，南至静海区唐官屯镇九宣闸，其中包含列入世界遗产名录的北、南运河天津三岔口段；
（二）全国重点文物保护单位大运河天津段相关联的水工遗存，各类伴生历史遗存、历史文化名镇名村、历史文化街区，以及相关联的环境景观等；
（三）与大运河相关联的非物质文化遗产。
地域和事项 · 「本条例适用于本市行政区域内大运河文化遗产的保护、传承和利用等工作。」
-/
def domain_3456a7933764_2 : Domain := ⟨"天津市", "", "大运河文化遗产的保护、传承和利用等工作", false⟩
def check_3456a7933764_2 := route domain_3456a7933764_2
theorem rule_3456a7933764_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3456a7933764_2 p c fact other = .included ↔ territory domain_3456a7933764_2 p c ∧
    fact domain_3456a7933764_2.subject = .yes ∧ (domain_3456a7933764_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3456a7933764_2 p c fact other
example : check_3456a7933764_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_3456a7933764_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3456a7933764_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文
第十九条　妇女的人格尊严不受侵犯。禁止下列行为：
（一）通过报刊、图书、广播、电视、电影、网络、人工智能技术等制作、传播贬低损害妇女人格尊严的内容；
（二）在广告、商业宣传以及其他商业经营活动中贬低损害妇女人格尊严；
（三）以刺探、侵扰、泄露、公开等方式侵害妇女隐私权；
（四）侮辱、诽谤、性骚扰妇女；
（五）其他侵犯妇女人格尊严的行为。
妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等人格权益受法律保护。媒体报道涉及妇女事件应当客观、适度，不得侵害妇女的人格权益。
分项禁止 · 「禁止下列行为：」
-/
def check_a245b9d067f2_19 := review .prohibition 5
theorem rule_a245b9d067f2_19 (xs : List Item) :
    check_a245b9d067f2_19 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a245b9d067f2_19 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a245b9d067f2_19 (List.replicate 5 .no) = .clear := by decide
example : check_a245b9d067f2_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_a245b9d067f2_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文
第二十条　妇女的生命权、身体权、健康权不受侵犯。禁止下列行为：
（一）虐待、遗弃、残害、买卖妇女；
（二）进行非医学需要的胎儿性别鉴定和选择性别的人工终止妊娠；
（三）其他侵害妇女生命健康权益的行为。
医疗机构施行生育手术、特殊检查或者特殊治疗时，应当征得妇女本人同意；在妇女与其家属或者关系人意见不一致时，应当尊重妇女本人意愿。
分项禁止 · 「禁止下列行为：」
-/
def check_a245b9d067f2_20 := review .prohibition 3
theorem rule_a245b9d067f2_20 (xs : List Item) :
    check_a245b9d067f2_20 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_a245b9d067f2_20 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_a245b9d067f2_20 (List.replicate 3 .no) = .clear := by decide
example : check_a245b9d067f2_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_a245b9d067f2_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文
第二条　本市行政区域内学前教育的实施与管理，适用本条例。
本条例所称学前教育，是指幼儿园对三周岁以上学龄前儿童实施的保育和教育。
地域和事项 · 「本市行政区域内学前教育的实施与管理，适用本条例。」
-/
def domain_14e681cbdce0_2 : Domain := ⟨"天津市", "", "学前教育的实施与管理", false⟩
def check_14e681cbdce0_2 := route domain_14e681cbdce0_2
theorem rule_14e681cbdce0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_14e681cbdce0_2 p c fact other = .included ↔ territory domain_14e681cbdce0_2 p c ∧
    fact domain_14e681cbdce0_2.subject = .yes ∧ (domain_14e681cbdce0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_14e681cbdce0_2 p c fact other
example : check_14e681cbdce0_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_14e681cbdce0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_14e681cbdce0_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文
第二十八条　教育行政部门、人力资源和社会保障行政部门，在各自职责范围内对学校安全管理工作履行下列职责：
（一）制定学校安全管理工作考核标准和办法，加强对学校安全管理工作的监督、检查和考核，督促学校建立并落实安全管理制度；
（二）定期组织学校安全检查，按照有关规定委托有资质的专业机构对校舍进行安全鉴定，督促学校及时消除安全隐患，落实整改措施；
（三）指导学校安全教育工作，定期组织学校负责人、学校安全管理人员，进行安全管理教育和培训；
（四）指导学校制定突发事件应急预案，督促学校定期演练；
（五）建立学校安全管理工作责任制和事故责任追究制，指导、协助学校进行安全事故处理；
（六）及时向本级人民政府报告学校及其周边存在的重大安全隐患，提出改进建议和措施。
分项义务 · 「教育行政部门、人力资源和社会保障行政部门，在各自职责范围内对学校安全管理工作履行下列职责：」
-/
def check_3812ede41d41_28 := review .obligation 6
theorem rule_3812ede41d41_28 (xs : List Item) :
    check_3812ede41d41_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3812ede41d41_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3812ede41d41_28 (List.replicate 6 .yes) = .clear := by decide
example : check_3812ede41d41_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_3812ede41d41_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文
第二十九条　公安机关对学校安全管理工作履行下列职责：
（一）指导学校建立健全保安管理、突发事件处置等安全制度，依法对学校保安服务工作情况以及技防设施使用情况进行监督检查；
（二）及时制止和查处危害师生人身、财产安全的违法行为，协助学校处理突发事件，加强对学校周边的治安巡逻，在治安情况复杂的学校周边设置报警点或者治安岗亭；
（三）依法对学校遵守消防法律、法规、规章情况进行监督检查，加强日常消防监督检查，开展消防宣传教育；
（四）在学校门前道路设置交通警示标志，施划交通标线，根据需要设置交通信号灯、减速带等交通安全设施；
（五）在学校上学和放学时段，安排警力维护学校周边治安和交通秩序。
分项义务 · 「公安机关对学校安全管理工作履行下列职责：」
-/
def check_3812ede41d41_29 := review .obligation 5
theorem rule_3812ede41d41_29 (xs : List Item) :
    check_3812ede41d41_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3812ede41d41_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3812ede41d41_29 (List.replicate 5 .yes) = .clear := by decide
example : check_3812ede41d41_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_3812ede41d41_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文
第三十条　卫生健康行政部门对学校安全管理工作履行下列职责：
（一）指导学校做好传染病、常见病的预防控制工作，依法对学校疾病预防控制和卫生保健工作进行监督检查；
（二）对学校教学及生活环境、饮用水和游泳池等设施的卫生状况进行监督检查；
（三）指导学校制定突发公共卫生事件应急预案，依法调查处理学校突发公共卫生事件。
分项义务 · 「卫生健康行政部门对学校安全管理工作履行下列职责：」
-/
def check_3812ede41d41_30 := review .obligation 3
theorem rule_3812ede41d41_30 (xs : List Item) :
    check_3812ede41d41_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3812ede41d41_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3812ede41d41_30 (List.replicate 3 .yes) = .clear := by decide
example : check_3812ede41d41_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_3812ede41d41_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文
第三十一条　市场监管行政部门对学校安全管理工作履行下列职责：
（一）加强对学校食堂和学校医务室药品、医疗器械的监督管理；
（二）依法对学校使用的特种设备实施安全监督检查；
（三）加强对学校周边食品经营者经营活动的监督管理，对学校周边从事娱乐场所、互联网上网服务经营活动的，依法予以查处。
分项义务 · 「市场监管行政部门对学校安全管理工作履行下列职责：」
-/
def check_3812ede41d41_31 := review .obligation 3
theorem rule_3812ede41d41_31 (xs : List Item) :
    check_3812ede41d41_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3812ede41d41_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3812ede41d41_31 (List.replicate 3 .yes) = .clear := by decide
example : check_3812ede41d41_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_3812ede41d41_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文
第四十一条　负有安全生产监督管理职责的部门应当加强安全生产监管力量建设，并履行下列职责：
（一）法律、法规规定涉及安全生产的事项需要审查批准（包括批准、核准、许可、注册、认证、颁发证照等）或者验收的，严格依照有关法律、法规和国家标准或者行业标准规定的安全生产条件和程序进行审查；
（二）在各自职权范围内依法对生产经营单位进行监督检查，对检查中发现的安全生产违法行为，当场予以纠正或者要求限期改正；对依法应当给予行政处罚的行为，依法作出行政处罚决定；
（三）健全完善安全风险分级管控和隐患排查治理双重预防机制的政府监管体系，督促本行业、领域生产经营单位对各类事故隐患及时采取有效措施进行整治；
（四）指导、督促本行业、本领域有关生产经营单位制定生产安全事故应急救援预案，组织本行业、本领域安全生产应急处置和救援，组织、参与或者配合做好事故调查处理工作；
（五）开展安全生产宣传工作，依法组织和监督生产经营单位开展安全生产教育培训，提高从业人员的安全素质；组织推动企业开展安全文化建设；
（六）法律、法规、规章规定的其他职责。
分项义务 · 「负有安全生产监督管理职责的部门应当加强安全生产监管力量建设，并履行下列职责：」
-/
def check_7628bfb9f148_41 := review .obligation 6
theorem rule_7628bfb9f148_41 (xs : List Item) :
    check_7628bfb9f148_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7628bfb9f148_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7628bfb9f148_41 (List.replicate 6 .yes) = .clear := by decide
example : check_7628bfb9f148_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_7628bfb9f148_41 (List.replicate 5 .no) = .wrongCount := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第二条　本条例适用于本市行政区域内的宗教事务及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内的宗教事务及相关管理活动。」
-/
def domain_8b3b780d39d7_2 : Domain := ⟨"天津市", "", "的宗教事务及相关管理活动", false⟩
def check_8b3b780d39d7_2 := route domain_8b3b780d39d7_2
theorem rule_8b3b780d39d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b3b780d39d7_2 p c fact other = .included ↔ territory domain_8b3b780d39d7_2 p c ∧
    fact domain_8b3b780d39d7_2.subject = .yes ∧ (domain_8b3b780d39d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b3b780d39d7_2 p c fact other
example : check_8b3b780d39d7_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_8b3b780d39d7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b3b780d39d7_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第十九条　宗教活动场所管理组织应当在宗教团体指导下履行下列职责：
（一）宣传宪法和社会主义核心价值观，团结和引导信教公民遵守法律、法规、规章和政策，维护民族团结与宗教和睦；
（二）执行本宗教团体制定的规章制度；
（三）建立健全人员、财务、资产、会计、治安、消防、生态环境保护、档案、文物保护、卫生防疫等管理制度，并接受监督；
（四）安排本场所的教务活动和日常事务；
（五）管理本场所常住和暂住人员，按照本市有关规定依法办理户口登记或者居住登记；
（六）管理本场所财产，执行国家有关财务、会计制度，健全账目，定期公布收支情况；
（七）负责本场所建筑设施的修缮、文物的保护和环境的绿化；
（八）法律、法规、规章规定的其他职责。
分项义务 · 「宗教活动场所管理组织应当在宗教团体指导下履行下列职责：」
-/
def check_8b3b780d39d7_19 := review .obligation 8
theorem rule_8b3b780d39d7_19 (xs : List Item) :
    check_8b3b780d39d7_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8b3b780d39d7_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8b3b780d39d7_19 (List.replicate 8 .yes) = .clear := by decide
example : check_8b3b780d39d7_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_8b3b780d39d7_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_05ecc0f8c64e_8 := review .obligation 8
theorem rule_05ecc0f8c64e_8 (xs : List Item) :
    check_05ecc0f8c64e_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_05ecc0f8c64e_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_05ecc0f8c64e_8 (List.replicate 8 .yes) = .clear := by decide
example : check_05ecc0f8c64e_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_05ecc0f8c64e_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文
第五十七条　有下列情形之一的，代表、代表所在单位或者代表的近亲属应当及时报告：
（一）代表在任期内迁出、调离本行政区域的；
（二）丧失中华人民共和国国籍的；
（三）丧失行为能力或者死亡的。
市和区人民代表大会代表，应当向本级人民代表大会常务委员会和原选举单位报告。乡、民族乡、镇的人民代表大会代表，应当向本级人民代表大会主席团报告。
列举情形之一 · 「有下列情形之一的，代表、代表所在单位或者代表的近亲属应当及时报告：」
-/
def check_05ecc0f8c64e_57 := review .alternative 3
theorem rule_05ecc0f8c64e_57 (xs : List Item) :
    check_05ecc0f8c64e_57 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_05ecc0f8c64e_57 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_05ecc0f8c64e_57 (List.replicate 3 .no) = .clear := by decide
example : check_05ecc0f8c64e_57 (List.replicate 3 .unknown) = .pending := by decide
example : check_05ecc0f8c64e_57 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文
第六十条　代表有下列情形之一的，其代表资格终止：
（一）代表迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
市和区人民代表大会代表资格终止，由代表资格审查委员会报本级人民代表大会常务委员会，由本级人民代表大会常务委员会予以公告。
乡、民族乡、镇的人民代表大会代表资格终止，由代表资格审查委员会报本级人民代表大会予以公告。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_05ecc0f8c64e_60 := review .alternative 7
theorem rule_05ecc0f8c64e_60 (xs : List Item) :
    check_05ecc0f8c64e_60 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_05ecc0f8c64e_60 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_05ecc0f8c64e_60 (List.replicate 7 .no) = .clear := by decide
example : check_05ecc0f8c64e_60 (List.replicate 7 .unknown) = .pending := by decide
example : check_05ecc0f8c64e_60 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文
第十一条　各级国家农业技术推广机构应当履行下列职责：
(一)市和区人民政府确定的关键农业技术的引进、试验、示范；
(二)绿色、环保、可持续农业技术的推广；
(三)植物病虫害、动物疫病及农业灾害的监测、预报和预防；
(四)农产品质量的检验、检测、监测服务，协助做好农产品质量安全工作；
(五)农产品生产过程中的检验、检测、监测咨询技术服务；
(六)农业资源、森林资源、农业生态安全和农业投入品使用的监测服务；
(七)水资源管理、防汛抗旱和农田水利建设技术服务；
(八)农业公共信息和农业技术宣传教育、培训服务；
(九)对下级国家农业技术推广机构实行业务指导；
(十)法律、法规规定的其他职责。
分项义务 · 「各级国家农业技术推广机构应当履行下列职责：」
-/
def check_dbe5e9489fa4_11 := review .obligation 10
theorem rule_dbe5e9489fa4_11 (xs : List Item) :
    check_dbe5e9489fa4_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_dbe5e9489fa4_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_dbe5e9489fa4_11 (List.replicate 10 .yes) = .clear := by decide
example : check_dbe5e9489fa4_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_dbe5e9489fa4_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文
第七条　村民委员会应当履行下列职责：
  （一）宣传贯彻宪法、法律、法规和政策，组织村民走共同富裕的社会主义道路；
  （二）执行村民会议和村民代表会议的决定、决议；
  （三）参加编制本村的经济社会发展规划和年度计划草案，由村民会议讨论决定后组织实施；
（四）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；
  （五）尊重并支持集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益；
（六）依法管理本村属于村农民集体所有的土地和其他财产，引导村民合理利用自然资源，保护和改善生态环境；
  （七）兴办和管理本村的公共事务和公益事业，协助有关部门做好优抚、救济、扶贫等相关工作；
  （八）教育和推动村民履行法定义务、实行计划生育、接受义务教育、服兵役、完成国家征购任务、依法纳税；
  （九）建立健全村务公开和民主管理制度，管理本村财务，定期向村民报告财务收支情况；
  （十）教育村民移风易俗、破除迷信、尊老爱幼、爱护公共财产，调解民间纠纷，协助维护社会治安，促进民族之间、村民之间、村庄之间的团结互助，宣传科学文化知识，开展多种形式的社会主义精神文明建设活动；
  （十一）支持服务性、公益性、互助性社会组织依法开展活动，推动农村社区建设；
  （十二）向人民政府和有关部门反映村民的意见、建议和要求；
  （十三）依法完成其他应当由村民委员会承担的工作。
分项义务 · 「村民委员会应当履行下列职责：」
-/
def check_0cb8576f97a7_7 := review .obligation 13
theorem rule_0cb8576f97a7_7 (xs : List Item) :
    check_0cb8576f97a7_7 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_0cb8576f97a7_7 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_0cb8576f97a7_7 (List.replicate 13 .yes) = .clear := by decide
example : check_0cb8576f97a7_7 (List.replicate 13 .unknown) = .pending := by decide
example : check_0cb8576f97a7_7 (List.replicate 12 .no) = .wrongCount := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第十条　水资源开发、利用、配置应当遵循下列原则：
（一）兴利与除害相结合，兼顾上下游、左右岸和有关地区之间的利益，充分发挥水资源的综合效益，服从全市防洪、抗旱总体安排；
（二）优先满足城乡居民生活用水，统筹兼顾工业、农业、生态环境和其他用水需要；
（三）优先开发利用地表水，限制开采地下水，防止地面沉降；
（四）保护生态环境，防止水体污染；
（五）有条件的地区，应当使用海水、再生水和雨（洪）水。
分项义务 · 「水资源开发、利用、配置应当遵循下列原则：」
-/
def check_47bcc89184c6_10 := review .obligation 5
theorem rule_47bcc89184c6_10 (xs : List Item) :
    check_47bcc89184c6_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_47bcc89184c6_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_47bcc89184c6_10 (List.replicate 5 .yes) = .clear := by decide
example : check_47bcc89184c6_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_47bcc89184c6_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文
第五条　市和区、县人民政府采取组织措施，领导和协调有关部门做好老年人权益保障工作。街道办事处和乡、镇人民政府配备专职或者兼职老年人工作人员。
各级老年人工作机构履行下列职责：
（一）宣传、贯彻保障老年人合法权益的法律、法规，对保障老年人合法权益的法律、法规实施情况进行督促、检查；
（二）协调有关老年人合法权益的保障工作；
（三）为老年人提供咨询服务和法律帮助；
（四）推动社会各方面兴办老年公益福利设施；
（五）组织、推动社会各方面开展老年人文化、体育、卫生保健等有益于老年人身心健康的活动；
（六）调查研究老年人工作情况，对老年人工作中的问题提出意见和建议；
（七）为老年人参与社会主义物质文明和精神文明建设创造条件。
分项义务 · 「各级老年人工作机构履行下列职责：」
-/
def check_cfb3ec064d78_5 := review .obligation 7
theorem rule_cfb3ec064d78_5 (xs : List Item) :
    check_cfb3ec064d78_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_cfb3ec064d78_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_cfb3ec064d78_5 (List.replicate 7 .yes) = .clear := by decide
example : check_cfb3ec064d78_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_cfb3ec064d78_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文
第二十三条　审计项目审计结束后，审计机关应当向被审计的对象出具审计报告。
审计报告应当包括下列内容：
（一）审计依据；
（二）被审计单位的会计责任；
（三）对审计事项的审计评价意见；
（四）对违反财政收支、财务收支规定行为的认定、处理、处罚意见和依据；
（五）移送有关主管部门的意见；
（六）有关改进财政收支、财务收支管理的意见和建议；
（七）与审计有关的其他内容。
分项义务 · 「审计报告应当包括下列内容：」
-/
def check_6a4c89ac941f_23 := review .obligation 7
theorem rule_6a4c89ac941f_23 (xs : List Item) :
    check_6a4c89ac941f_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6a4c89ac941f_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6a4c89ac941f_23 (List.replicate 7 .yes) = .clear := by decide
example : check_6a4c89ac941f_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_6a4c89ac941f_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第二十六条　客运公共交通线路经营者应当遵守下列规定：
(一)按照规定要求编制线路行车作业计划，报市客运公共交通管理机构或者区县交通运输行政管理部门备案，并组织运营；
(二)配备符合规定标准的车辆及信息监控系统，并按照规定报送运营数据；
(三)建立安全管理制度，配备专职安全管理人员，定期进行运营安全检查；
(四)加强驾驶员职业道德、服务标准、安全运行培训教育，定期检查考核；
(五)定期对驾驶员进行身体健康检查，发现有不适宜驾驶工作的疾病或者有心理疾患的，暂停其驾驶工作；
(六)车辆出现故障不能继续运行时，及时安排乘客免费转乘同线路同方向车辆；
(七)按照核定的运营收费标准收费并出具车票凭证。
分项义务 · 「客运公共交通线路经营者应当遵守下列规定：」
-/
def check_1c2db3962bd1_26 := review .obligation 7
theorem rule_1c2db3962bd1_26 (xs : List Item) :
    check_1c2db3962bd1_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1c2db3962bd1_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1c2db3962bd1_26 (List.replicate 7 .yes) = .clear := by decide
example : check_1c2db3962bd1_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_1c2db3962bd1_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第二十七条　运营车辆应当符合下列要求：
(一)车辆设施性能完好，车容整洁、车厢干净；
(二)在明显位置标明线路经营者名称和车辆编号；
(三)按照规定设置线路标志牌、运行线路图、收费标准、乘车守则、投诉电话等标识；
(四)配备卫星定位车载终端、视频监控和语音报站装置，保持性能完好；
(五)设置老、幼、残、孕乘客专用座位；
(六)设置安全警示标识，保持灭火器、安全锤、车门紧急开启装置等安全设施完好；
(七)空调运营车辆根据季节变化在车厢内温度高于二十八摄氏度或者低于十六摄氏度时，开启车辆空调设备。
分项义务 · 「运营车辆应当符合下列要求：」
-/
def check_1c2db3962bd1_27 := review .obligation 7
theorem rule_1c2db3962bd1_27 (xs : List Item) :
    check_1c2db3962bd1_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1c2db3962bd1_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1c2db3962bd1_27 (List.replicate 7 .yes) = .clear := by decide
example : check_1c2db3962bd1_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_1c2db3962bd1_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第二十八条　驾驶员应当遵守下列规定：
(一)遵守交通法律法规，执行服务标准，恪守职业道德，使用文明用语，安全文明行车、停靠；
(二)按照核准的线路、站点、时间、间隔运营；
(三)在规定的站点上下乘客；
(四)按照规定使用语音报站装置；
(五)不得在车厢内吸烟、接打手机、使用非车载视听设备；
(六)不得拒绝持免费乘车证件的乘客乘车；
(七)不得疲劳驾驶。
分项义务 · 「驾驶员应当遵守下列规定：」
-/
def check_1c2db3962bd1_28 := review .obligation 7
theorem rule_1c2db3962bd1_28 (xs : List Item) :
    check_1c2db3962bd1_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1c2db3962bd1_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1c2db3962bd1_28 (List.replicate 7 .yes) = .clear := by decide
example : check_1c2db3962bd1_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_1c2db3962bd1_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第三十三条　乘客应当遵守下列规定：
(一)遵守乘车守则和乘车秩序，文明乘车；
(二)按照规定支付车费，或者主动出示免费乘车证件；
(三)不得携带管制器具以及易燃、易爆、有毒、放射性、腐蚀性等危险物品乘车；
(四)不得携带宠物乘车；
(五)不得在车厢内吸烟、随地吐痰、乱扔废弃物；
(六)不得强行上下车，或者妨碍驾驶员的正常工作；
(七)醉酒者、精神病患者、学龄前儿童及行动不便者，应当有成年人陪同乘车。
乘车守则由市交通运输行政管理部门制定并公布。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_1c2db3962bd1_33 := review .obligation 7
theorem rule_1c2db3962bd1_33 (xs : List Item) :
    check_1c2db3962bd1_33 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1c2db3962bd1_33 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1c2db3962bd1_33 (List.replicate 7 .yes) = .clear := by decide
example : check_1c2db3962bd1_33 (List.replicate 7 .unknown) = .pending := by decide
example : check_1c2db3962bd1_33 (List.replicate 6 .no) = .wrongCount := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第二条　本条例适用于本市行政区域内客运出租汽车经营活动以及相关行政管理活动。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车经营活动以及相关行政管理活动。」
-/
def domain_1dfc1a041c05_2 : Domain := ⟨"天津市", "", "客运出租汽车经营活动以及相关行政管理活动", false⟩
def check_1dfc1a041c05_2 := route domain_1dfc1a041c05_2
theorem rule_1dfc1a041c05_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1dfc1a041c05_2 p c fact other = .included ↔ territory domain_1dfc1a041c05_2 p c ∧
    fact domain_1dfc1a041c05_2.subject = .yes ∧ (domain_1dfc1a041c05_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1dfc1a041c05_2 p c fact other
example : check_1dfc1a041c05_2 "天津市" "" (fun _ => .yes) .no = .included := by decide
example : check_1dfc1a041c05_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1dfc1a041c05_2 "天津市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第八条　从事客运出租汽车运营服务的驾驶员，应当符合下列条件：
（一）有初中以上文化程度；
（二）男60周岁以下，女55周岁以下，身体健康；
（三）有三年以上的实际驾驶经历和符合要求的机动车驾驶证；
（四）经客运出租汽车职业培训考试合格；
（五）申请日前五年内没有被吊销驾驶员客运资格证记录；
（六）有客运出租汽车运营服务的岗位。
对符合本条第一款规定从业条件的申请人，交通运输管理部门应当在法定期限内核发驾驶员客运资格证。
分项义务 · 「从事客运出租汽车运营服务的驾驶员，应当符合下列条件：」
-/
def check_1dfc1a041c05_8 := review .obligation 6
theorem rule_1dfc1a041c05_8 (xs : List Item) :
    check_1dfc1a041c05_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1dfc1a041c05_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1dfc1a041c05_8 (List.replicate 6 .yes) = .clear := by decide
example : check_1dfc1a041c05_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_1dfc1a041c05_8 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
