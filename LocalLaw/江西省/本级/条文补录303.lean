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

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文
第二条　本省行政区域内电动自行车生产、销售、使用、维修、停放、充电、报废回收等涉及消防安全管理的活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池为能源实现电驱动或者电助力功能的两轮自行车。
电动摩托车、电动轻便摩托车、电动三轮车停放、充电的消防安全管理活动，参照适用本条例有关规定。
地域和事项 · 「本省行政区域内电动自行车生产、销售、使用、维修、停放、充电、报废回收等涉及消防安全管理的活动，适用本条例。」
-/
def domain_f06651661462_2 : Domain := ⟨"江西省", "", "电动自行车生产、销售、使用、维修、停放、充电、报废回收等涉及消防安全管理的活动", false⟩
def check_f06651661462_2 := route domain_f06651661462_2
theorem rule_f06651661462_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f06651661462_2 p c fact other = .included ↔ territory domain_f06651661462_2 p c ∧
    fact domain_f06651661462_2.subject = .yes ∧ (domain_f06651661462_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f06651661462_2 p c fact other
example : check_f06651661462_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_f06651661462_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f06651661462_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文
第十一条　电动自行车充电设施经营者、电动自行车用蓄电池组集中充（换）电设施经营者应当履行下列职责：
（一）建立消防安全管理制度，履行消防安全主体责任；
（二）使用符合国家标准的充（换）电设施和产品；
（三）每月对充电设施及其线路进行检查、检测和维护，做好充电设施的日常维护工作，并公示故障报修电话；
（四）依法应当履行的其他消防安全职责。
鼓励电动自行车充电设施经营者、电动自行车用蓄电池组集中充（换）电设施经营者建立数据平台，对电动自行车及充电设施安全情况实时监控。
分项义务 · 「电动自行车充电设施经营者、电动自行车用蓄电池组集中充（换）电设施经营者应当履行下列职责：」
-/
def check_f06651661462_11 := review .obligation 4
theorem rule_f06651661462_11 (xs : List Item) :
    check_f06651661462_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f06651661462_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f06651661462_11 (List.replicate 4 .yes) = .clear := by decide
example : check_f06651661462_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_f06651661462_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文
第二十八条　人民调解委员会、商事调解组织、行业调解组织或者其他具有调解职能的组织可以就自然人之间、法人之间、非法人组织之间以及他们相互之间因财产关系和人身关系发生的纠纷，依法进行调解。
调解应当遵循下列原则：
（一）在当事人自愿、平等的基础上进行调解；
（二）不违背法律法规和国家政策；
（三）尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利。
人民调解委员会依法调解民间纠纷，综合运用法律、政策、经济、行政、教育、心理疏导等多种手段，可以依据自治章程、行业惯例、交易习惯、风俗习惯、村规民约和居民公约等进行调解。
鼓励人大代表、政协委员、乡贤、亲友、邻里等当事人认可的人员参与调解民间纠纷。
分项义务 · 「调解应当遵循下列原则：」
-/
def check_0c592052d1b8_28 := review .obligation 3
theorem rule_0c592052d1b8_28 (xs : List Item) :
    check_0c592052d1b8_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0c592052d1b8_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0c592052d1b8_28 (List.replicate 3 .yes) = .clear := by decide
example : check_0c592052d1b8_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_0c592052d1b8_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文
第二条　本省行政区域内开展社会科学普及活动，适用本条例。
本条例所称社会科学普及，是指采用公众易于理解、接受和参与的方式，普及社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神和人文精神的活动。
地域和事项 · 「本省行政区域内开展社会科学普及活动，适用本条例。」
-/
def domain_3812f88f3c4d_2 : Domain := ⟨"江西省", "", "开展社会科学普及活动", false⟩
def check_3812f88f3c4d_2 := route domain_3812f88f3c4d_2
theorem rule_3812f88f3c4d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3812f88f3c4d_2 p c fact other = .included ↔ territory domain_3812f88f3c4d_2 p c ∧
    fact domain_3812f88f3c4d_2.subject = .yes ∧ (domain_3812f88f3c4d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3812f88f3c4d_2 p c fact other
example : check_3812f88f3c4d_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3812f88f3c4d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3812f88f3c4d_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第四十条　吸毒成瘾人员有下列情形之一的，由县级以上人民政府公安机关作出强制隔离戒毒的决定：
（一）拒绝接受社区戒毒的；
（二）在社区戒毒期间吸食、注射毒品的；
（三）严重违反社区戒毒协议的；
（四）经社区戒毒、强制隔离戒毒后再次吸食、注射毒品的。
对于吸毒成瘾严重，通过社区戒毒难以戒除毒瘾的人员，县级以上人民政府公安机关可以直接作出强制隔离戒毒的决定。
吸毒成瘾人员被依法决定强制隔离戒毒的，由作出决定的公安机关送交强制隔离戒毒场所执行，强制隔离戒毒场所应当依法予以接收。
列举情形之一 · 「吸毒成瘾人员有下列情形之一的，由县级以上人民政府公安机关作出强制隔离戒毒的决定：」
-/
def check_e7b1b9dea823_40 := review .alternative 4
theorem rule_e7b1b9dea823_40 (xs : List Item) :
    check_e7b1b9dea823_40 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e7b1b9dea823_40 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e7b1b9dea823_40 (List.replicate 4 .no) = .clear := by decide
example : check_e7b1b9dea823_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_e7b1b9dea823_40 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文
第二条　本省行政区域内的国家机关、社会团体、企业事业单位、城乡基层组织及其他组织开展科学技术普及（以下简称科普）活动，适用本条例。
本条例所称科普，是指采用公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地域和事项 · 「本省行政区域内的国家机关、社会团体、企业事业单位、城乡基层组织及其他组织开展科学技术普及（以下简称科普）活动，适用本条例。」
-/
def domain_3e9b7ef3c1a1_2 : Domain := ⟨"江西省", "", "的国家机关、社会团体、企业事业单位、城乡基层组织及其他组织开展科学技术普及（以下简称科普）活动", false⟩
def check_3e9b7ef3c1a1_2 := route domain_3e9b7ef3c1a1_2
theorem rule_3e9b7ef3c1a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e9b7ef3c1a1_2 p c fact other = .included ↔ territory domain_3e9b7ef3c1a1_2 p c ∧
    fact domain_3e9b7ef3c1a1_2.subject = .yes ∧ (domain_3e9b7ef3c1a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e9b7ef3c1a1_2 p c fact other
example : check_3e9b7ef3c1a1_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3e9b7ef3c1a1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e9b7ef3c1a1_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文
第二条　本省行政区域内的科学研究、技术创新及其成果转化推广应用等活动以及促进工作，适用本条例。
地域和事项 · 「本省行政区域内的科学研究、技术创新及其成果转化推广应用等活动以及促进工作，适用本条例。」
-/
def domain_c0971a342a03_2 : Domain := ⟨"江西省", "", "的科学研究、技术创新及其成果转化推广应用等活动以及促进工作", false⟩
def check_c0971a342a03_2 := route domain_c0971a342a03_2
theorem rule_c0971a342a03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c0971a342a03_2 p c fact other = .included ↔ territory domain_c0971a342a03_2 p c ∧
    fact domain_c0971a342a03_2.subject = .yes ∧ (domain_c0971a342a03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c0971a342a03_2 p c fact other
example : check_c0971a342a03_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c0971a342a03_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c0971a342a03_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文
第二条　在本省行政区域内开展税费服务、征管协作、信息共享以及税费监督等活动，适用本条例。
本条例所称税费，是指由本省税务机关负责征收的各项税收、社会保险费和非税收入。
地域和事项 · 「在本省行政区域内开展税费服务、征管协作、信息共享以及税费监督等活动，适用本条例。」
-/
def domain_10edd4804f41_2 : Domain := ⟨"江西省", "", "开展税费服务、征管协作、信息共享以及税费监督等活动", false⟩
def check_10edd4804f41_2 := route domain_10edd4804f41_2
theorem rule_10edd4804f41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10edd4804f41_2 p c fact other = .included ↔ territory domain_10edd4804f41_2 p c ∧
    fact domain_10edd4804f41_2.subject = .yes ∧ (domain_10edd4804f41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10edd4804f41_2 p c fact other
example : check_10edd4804f41_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_10edd4804f41_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10edd4804f41_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文
第二十八条　各级人民政府、县级以上人民政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关、单位或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：
（一）自行修改统计资料、编造虚假数据的；
（二）要求统计机构、统计人员或者其他机构、人员伪造、篡改统计资料的；
（三）明示、暗示下级单位及其人员或者统计调查对象填报虚假统计数据的；
（四）对本地方、本部门、本单位发生的统计数据严重失实情况和严重统计违法行为失察的；
（五）有其他统计造假、弄虚作假行为的。
对依法履行职责或者拒绝、抵制统计违法行为的单位和个人打击报复的，依照前款规定给予处分和予以通报。
列举情形之一 · 「各级人民政府、县级以上人民政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关、单位或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：」
-/
def check_a56f8a6a5c0d_28 := review .alternative 5
theorem rule_a56f8a6a5c0d_28 (xs : List Item) :
    check_a56f8a6a5c0d_28 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_a56f8a6a5c0d_28 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_a56f8a6a5c0d_28 (List.replicate 5 .no) = .clear := by decide
example : check_a56f8a6a5c0d_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_a56f8a6a5c0d_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文
第二条　在本省行政区域内，开展职业技能考核鉴定活动和职业资格证书的核发、管理工作，适用本条例。
地域和事项 · 「在本省行政区域内，开展职业技能考核鉴定活动和职业资格证书的核发、管理工作，适用本条例。」
-/
def domain_1ca409835cf5_2 : Domain := ⟨"江西省", "", "，开展职业技能考核鉴定活动和职业资格证书的核发、管理工作", false⟩
def check_1ca409835cf5_2 := route domain_1ca409835cf5_2
theorem rule_1ca409835cf5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1ca409835cf5_2 p c fact other = .included ↔ territory domain_1ca409835cf5_2 p c ∧
    fact domain_1ca409835cf5_2.subject = .yes ∧ (domain_1ca409835cf5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1ca409835cf5_2 p c fact other
example : check_1ca409835cf5_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_1ca409835cf5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1ca409835cf5_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文
第十二条　设立考核鉴定机构，应当具备下列条件：
（一）具有与拟考核鉴定的职业和等级相适应的场地、设备、检测仪器和设施；
（二）有专职的管理人员，每种考核鉴定的职业有与拟考核鉴定等级相适应的三名以上考评人员；
（三）有必要的管理办法、考核鉴定工作制度和工作流程。
国家对考核鉴定机构的设立条件另有规定的，从其规定。
分项义务 · 「设立考核鉴定机构，应当具备下列条件：」
-/
def check_1ca409835cf5_12 := review .obligation 3
theorem rule_1ca409835cf5_12 (xs : List Item) :
    check_1ca409835cf5_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1ca409835cf5_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1ca409835cf5_12 (List.replicate 3 .yes) = .clear := by decide
example : check_1ca409835cf5_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_1ca409835cf5_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文
第四十条　经考核鉴定成绩合格的劳动者，可以依照本条例第八条、第九条、第十条的规定，向有相应核发权限的劳动保障行政部门申请领取职业资格证书。
劳动者申请领取职业资格证书，应当提交下列材料：
（一）职业资格证书申请表；
（二）本人身份证件；
（三）与本条例第五章规定的申请条件相对应的有关证明材料；
（四）考核鉴定机构出具的考核鉴定成绩通知书。
分项义务 · 「劳动者申请领取职业资格证书，应当提交下列材料：」
-/
def check_1ca409835cf5_40 := review .obligation 4
theorem rule_1ca409835cf5_40 (xs : List Item) :
    check_1ca409835cf5_40 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1ca409835cf5_40 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1ca409835cf5_40 (List.replicate 4 .yes) = .clear := by decide
example : check_1ca409835cf5_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_1ca409835cf5_40 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文
第二条　本条例适用于本省行政区域内的企业、事业单位以及其他组织。
地域和事项 · 「本条例适用于本省行政区域内的企业、事业单位以及其他组织。」
-/
def domain_e4717c4274ad_2 : Domain := ⟨"江西省", "", "的企业、事业单位以及其他组织", false⟩
def check_e4717c4274ad_2 := route domain_e4717c4274ad_2
theorem rule_e4717c4274ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4717c4274ad_2 p c fact other = .included ↔ territory domain_e4717c4274ad_2 p c ∧
    fact domain_e4717c4274ad_2.subject = .yes ∧ (domain_e4717c4274ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4717c4274ad_2 p c fact other
example : check_e4717c4274ad_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e4717c4274ad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4717c4274ad_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第三条　设立股份合作企业应当遵循下列原则：
(一)劳动群众自愿组合，全员入股，股权平等，同股同利，利益共享，风险共担；
(二)实行联合劳动，民主管理，留有公共积累；
(三)维护投资者的利益；
(四)实行按劳分配与按股分红相结合的分配方式；
(五)独立核算，自主经营，自负盈亏。
分项义务 · 「设立股份合作企业应当遵循下列原则：」
-/
def check_05dc7d1961b0_3 := review .obligation 5
theorem rule_05dc7d1961b0_3 (xs : List Item) :
    check_05dc7d1961b0_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_05dc7d1961b0_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_05dc7d1961b0_3 (List.replicate 5 .yes) = .clear := by decide
example : check_05dc7d1961b0_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_05dc7d1961b0_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第十二条　企业章程必须载明下列事项：
(一)企业名称和住所；
(二)企业的宗旨、经营范围；
(三)企业注册资本、股金来源和股权设置；
(四)收益分配及亏损分担办法；
(五)企业的机构及其产生办法、职权、议事规则；
(六)职工(股东)的权利和义务；
(七)企业的法定代表人；
(八)企业终止的条件和程序；
(九)章程修订程序；
(十)职工(股东)大会认为需要规定的其他事项。
分项义务 · 「企业章程必须载明下列事项：」
-/
def check_05dc7d1961b0_12 := review .obligation 10
theorem rule_05dc7d1961b0_12 (xs : List Item) :
    check_05dc7d1961b0_12 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_05dc7d1961b0_12 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_05dc7d1961b0_12 (List.replicate 10 .yes) = .clear := by decide
example : check_05dc7d1961b0_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_05dc7d1961b0_12 (List.replicate 9 .no) = .wrongCount := by decide

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文
第二条　本省行政区域内开展对土地、矿产、森林、草地、湿地、水等自然资源监督检查活动，适用本条例。
地域和事项 · 「本省行政区域内开展对土地、矿产、森林、草地、湿地、水等自然资源监督检查活动，适用本条例。」
-/
def domain_b5ac868be2cc_2 : Domain := ⟨"江西省", "", "开展对土地、矿产、森林、草地、湿地、水等自然资源监督检查活动", false⟩
def check_b5ac868be2cc_2 := route domain_b5ac868be2cc_2
theorem rule_b5ac868be2cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5ac868be2cc_2 p c fact other = .included ↔ territory domain_b5ac868be2cc_2 p c ∧
    fact domain_b5ac868be2cc_2.subject = .yes ∧ (domain_b5ac868be2cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5ac868be2cc_2 p c fact other
example : check_b5ac868be2cc_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b5ac868be2cc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5ac868be2cc_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文
第五条　血防区县级以上人民政府卫生健康主管部门负责本行政区域内的血防及其监督管理工作，履行下列职责：
（一）宣传贯彻并组织实施有关血防工作的法律、法规和方针政策；
（二）组织起草本行政区域血防规划；
（三）对人的血吸虫病筛查、治疗、疫情监测、防治进行技术指导；
（四）组织、指导调查钉螺分布和实施药物杀灭钉螺；
（五）调查、处理血吸虫病疫情；
（六）受理有关血防工作的举报和投诉，负责调查处理血防违法行为；
（七）其他应当履行的职责。
分项义务 · 「血防区县级以上人民政府卫生健康主管部门负责本行政区域内的血防及其监督管理工作，履行下列职责：」
-/
def check_aa4bd11ffd86_5 := review .obligation 7
theorem rule_aa4bd11ffd86_5 (xs : List Item) :
    check_aa4bd11ffd86_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_aa4bd11ffd86_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_aa4bd11ffd86_5 (List.replicate 7 .yes) = .clear := by decide
example : check_aa4bd11ffd86_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_aa4bd11ffd86_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文
第十条　财政监督检查人员有下列情形之一的，应当回避：
（一）与被监督对象负责人或者有关主管人员之间有夫妻关系、直系血亲关系、三代以内旁系血亲以及近姻亲关系的；
（二）与被监督对象或者财政监督事项有利害关系的；
（三）其他可能影响公正执行公务的。
被监督对象认为财政监督检查人员与自己有利害关系的，有权以口头或者书面方式申请其回避。
财政监督检查人员的回避，由财政主管部门负责人决定。在决定财政监督检查人员回避之前，财政监督检查人员不停止监督检查工作。
列举情形之一 · 「财政监督检查人员有下列情形之一的，应当回避：」
-/
def check_423aa4a7cf33_10 := review .alternative 3
theorem rule_423aa4a7cf33_10 (xs : List Item) :
    check_423aa4a7cf33_10 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_423aa4a7cf33_10 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_423aa4a7cf33_10 (List.replicate 3 .no) = .clear := by decide
example : check_423aa4a7cf33_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_423aa4a7cf33_10 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文
第二十一条　财政监督检查报告应当包括下列内容：
（一）被监督对象的基本情况；
（二）检查范围、内容、方式和时间；
（三）被监督对象执行财税法规情况以及财政、财务、会计等管理事项的基本情况；
（四）被监督对象存在财政违法行为的基本事实以及认定依据、证据；
（五）被监督对象的意见或者说明；
（六）应当向财政主管部门报告的其他事项；
财政监督检查报告应当由检查组组长签名，并注明财政监督检查报告日期。
分项义务 · 「财政监督检查报告应当包括下列内容：」
-/
def check_423aa4a7cf33_21 := review .obligation 6
theorem rule_423aa4a7cf33_21 (xs : List Item) :
    check_423aa4a7cf33_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_423aa4a7cf33_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_423aa4a7cf33_21 (List.replicate 6 .yes) = .clear := by decide
example : check_423aa4a7cf33_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_423aa4a7cf33_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文
第二十四条　被监督对象有下列情形之一的，应当依法从轻或者减轻处罚：
（一）主动自查并及时纠正自查出的问题的；
（二）对财政主管部门检查出的问题，能认真检查错误并及时纠正的；
（三）其他应当依法从轻或者减轻处罚的。
财政违法行为轻微并及时纠正，没有造成危害后果的，不予处罚。
列举情形之一 · 「被监督对象有下列情形之一的，应当依法从轻或者减轻处罚：」
-/
def check_423aa4a7cf33_24 := review .alternative 3
theorem rule_423aa4a7cf33_24 (xs : List Item) :
    check_423aa4a7cf33_24 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_423aa4a7cf33_24 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_423aa4a7cf33_24 (List.replicate 3 .no) = .clear := by decide
example : check_423aa4a7cf33_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_423aa4a7cf33_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文
第二十五条　企业申请认定时，应当提交下列材料：
(一)书面申请报告；
(二)资源综合利用申报材料；
(三)计量和质量检验及环保合格证明；
(四)资源综合利用证明。
分项义务 · 「企业申请认定时，应当提交下列材料：」
-/
def check_2df9c29578e6_25 := review .obligation 4
theorem rule_2df9c29578e6_25 (xs : List Item) :
    check_2df9c29578e6_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2df9c29578e6_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2df9c29578e6_25 (List.replicate 4 .yes) = .clear := by decide
example : check_2df9c29578e6_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_2df9c29578e6_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第十五条　班线客运、包车客运经营者及驾驶员应当遵守下列规定：
（一）在运输车辆外部适当位置喷印经营者名称或者标识，在车厢内显著位置公示监督投诉电话；
（二）为旅客提供良好的乘车环境，保持车辆清洁、卫生；
（三）运输过程中发生侵害旅客人身、财产安全的治安违法行为时，应当及时制止并向公安机关报告；
（四）不得超过核定载客人数载客或者违反规定载货；
（五）不得强迫旅客乘车、擅自变更运输车辆或者将旅客移交他人运输以及甩客、敲诈旅客；
（六）运输车辆因故障不能正常行驶，需要更换其他车辆或者将旅客移交他人运输的，不得加收费用；
（七）依法应当遵守的其他规定。
分项义务 · 「班线客运、包车客运经营者及驾驶员应当遵守下列规定：」
-/
def check_27675f8628bd_15 := review .obligation 7
theorem rule_27675f8628bd_15 (xs : List Item) :
    check_27675f8628bd_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_27675f8628bd_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_27675f8628bd_15 (List.replicate 7 .yes) = .clear := by decide
example : check_27675f8628bd_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_27675f8628bd_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第二十二条　城市公共汽（电）车客运经营者应当遵守下列规定：
（一）为车辆配备线路走向示意图、乘客须知、禁烟标志、特殊乘客专用座位、监督投诉电话等服务设施和标识；
（二）在车辆和场站醒目位置设置安全警示标志、安全疏散示意图，公布禁止携带的违禁物品目录等；
（三）为车辆设置消防、安全锤、报警等安全装置和音视频监控等设施设备；
（四）保持运输车辆车况良好、车容整洁，随车携带车辆营运证；
（五）按照规定向市、县道路运输管理机构报送有关统计报表；
（六）执行价格主管部门核定的收费标准；
（七）依法应当遵守的其他规定。
城市公共汽（电）车客运经营者应当聘用符合国家规定要求的驾驶员。
分项义务 · 「城市公共汽（电）车客运经营者应当遵守下列规定：」
-/
def check_27675f8628bd_22 := review .obligation 7
theorem rule_27675f8628bd_22 (xs : List Item) :
    check_27675f8628bd_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_27675f8628bd_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_27675f8628bd_22 (List.replicate 7 .yes) = .clear := by decide
example : check_27675f8628bd_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_27675f8628bd_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第二十三条　城市公共汽（电）车驾驶员、乘务员从事客运服务时应当遵守下列规定：
（一）衣着整洁、文明礼貌、服务规范，为老、幼、病、残、孕乘客提供必要的帮助；
（二）在规定的站点上下客，不得无故拒载、中途甩客、滞站揽客、到站不停或者擅自改变线路；
（三）及时告知线路名称、车辆行驶方向和停靠站点名称；
（四）车辆因故障不能正常行驶，及时组织乘客免费转乘同线路的其他车辆；
（五）执行价格主管部门核定的收费标准，向乘客提供有效票据；
（六）依法应当遵守的其他规定。
发现携带易燃、易爆、有毒等危险品的乘客，驾驶员、乘务员应当进行劝止；劝止无效的，应当拒绝提供服务。
分项义务 · 「城市公共汽（电）车驾驶员、乘务员从事客运服务时应当遵守下列规定：」
-/
def check_27675f8628bd_23 := review .obligation 6
theorem rule_27675f8628bd_23 (xs : List Item) :
    check_27675f8628bd_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_27675f8628bd_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_27675f8628bd_23 (List.replicate 6 .yes) = .clear := by decide
example : check_27675f8628bd_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_27675f8628bd_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第四十六条　机动车驾驶员培训机构应当遵守下列规定：
（一）与学员签订书面的培训服务合同，明确培训方式和内容、收费项目和标准以及双方的权利义务等内容；
（二）在核定的教练场地进行驾驶培训，用于教学的车辆应当符合国家标准、取得牌证、具有统一标识，并按照有关规定维护和检测；
（三）按照国家统一的教学大纲规定的培训内容和学时进行培训，并向考核合格的学员颁发国家统一式样的培训结业证书；
（四）使用符合国家技术规范的计时培训系统，如实记录、储存培训信息，并向当地县级道路运输管理机构上传培训记录。
分项义务 · 「机动车驾驶员培训机构应当遵守下列规定：」
-/
def check_27675f8628bd_46 := review .obligation 4
theorem rule_27675f8628bd_46 (xs : List Item) :
    check_27675f8628bd_46 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_27675f8628bd_46 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_27675f8628bd_46 (List.replicate 4 .yes) = .clear := by decide
example : check_27675f8628bd_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_27675f8628bd_46 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第五十一条　汽车租赁经营者应当遵守下列规定：
（一）对承租人身份、拟驾驶人的机动车驾驶证进行查验并实名登记，对身份不明或者拒绝身份查验的，不得提供服务；
（二）与承租人签订汽车租赁合同，提供符合有关标准和证件齐全有效的车辆；
（三）按照规定对车辆进行安全技术检测、维护，保持车辆技术性能良好、符合安全行驶条件；
（四）不得以提供驾驶劳务等方式从事或者变相从事道路运输经营；
（五）依法应当遵守的其他规定。
分项义务 · 「汽车租赁经营者应当遵守下列规定：」
-/
def check_27675f8628bd_51 := review .obligation 5
theorem rule_27675f8628bd_51 (xs : List Item) :
    check_27675f8628bd_51 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_27675f8628bd_51 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_27675f8628bd_51 (List.replicate 5 .yes) = .clear := by decide
example : check_27675f8628bd_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_27675f8628bd_51 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第二十四条　邮政企业及其从业人员不得有下列行为：
（一）不建立或者不执行邮件收寄验视制度，收寄禁止寄递或者限制寄递的物品；
（二）擅自变更邮政普遍服务的资费标准或者增加收费项目，强迫、误导用户使用高资费邮政业务；
（三）拒绝办理或者擅自拖延、中止应当办理的邮政业务；
（四）冒领、扣压、延付、挪用用户汇款；
（五）强行搭售邮品及其他商品或者强迫订阅报刊；
（六）违法提供用户使用邮政业务的信息；
（七）刁难用户或者对投诉的用户予以打击报复；
（八）法律、法规禁止的其他行为。
前款规定适用于代办邮政业务的单位和个人以及负有投递义务的人员。
分项禁止 · 「邮政企业及其从业人员不得有下列行为：」
-/
def check_16f0dc247c9c_24 := review .prohibition 8
theorem rule_16f0dc247c9c_24 (xs : List Item) :
    check_16f0dc247c9c_24 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_16f0dc247c9c_24 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_16f0dc247c9c_24 (List.replicate 8 .no) = .clear := by decide
example : check_16f0dc247c9c_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_16f0dc247c9c_24 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文
第二条　本省行政区域内鄱阳湖流域总磷污染防治及其相关活动，适用本条例。
本条例所称鄱阳湖流域，是指鄱阳湖和汇入鄱阳湖的干流、支流和湖泊形成的集水区域所涉及的本省县级行政区域。
本条例所称总磷，是指水体中所有有机磷和无机磷的总和。
地域和事项 · 「本省行政区域内鄱阳湖流域总磷污染防治及其相关活动，适用本条例。」
-/
def domain_cee3b18c0e6e_2 : Domain := ⟨"江西省", "", "鄱阳湖流域总磷污染防治及其相关活动", false⟩
def check_cee3b18c0e6e_2 := route domain_cee3b18c0e6e_2
theorem rule_cee3b18c0e6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cee3b18c0e6e_2 p c fact other = .included ↔ territory domain_cee3b18c0e6e_2 p c ∧
    fact domain_cee3b18c0e6e_2.subject = .yes ∧ (domain_cee3b18c0e6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cee3b18c0e6e_2 p c fact other
example : check_cee3b18c0e6e_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_cee3b18c0e6e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cee3b18c0e6e_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文
第二条　在本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。」
-/
def domain_ee0c0e3e8790_2 : Domain := ⟨"江西省", "", "从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动", false⟩
def check_ee0c0e3e8790_2 := route domain_ee0c0e3e8790_2
theorem rule_ee0c0e3e8790_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee0c0e3e8790_2 p c fact other = .included ↔ territory domain_ee0c0e3e8790_2 p c ∧
    fact domain_ee0c0e3e8790_2.subject = .yes ∧ (domain_ee0c0e3e8790_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee0c0e3e8790_2 p c fact other
example : check_ee0c0e3e8790_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ee0c0e3e8790_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee0c0e3e8790_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第二条　本条例适用于本省行政区域内的各类企业以及实行企业化管理的事业单位（以下统称为企业）。
地域和事项 · 「本条例适用于本省行政区域内的各类企业以及实行企业化管理的事业单位（以下统称为企业）。」
-/
def domain_a9f5c93d8fb4_2 : Domain := ⟨"江西省", "", "的各类企业以及实行企业化管理的事业单位（以下统称为企业）", false⟩
def check_a9f5c93d8fb4_2 := route domain_a9f5c93d8fb4_2
theorem rule_a9f5c93d8fb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9f5c93d8fb4_2 p c fact other = .included ↔ territory domain_a9f5c93d8fb4_2 p c ∧
    fact domain_a9f5c93d8fb4_2.subject = .yes ∧ (domain_a9f5c93d8fb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9f5c93d8fb4_2 p c fact other
example : check_a9f5c93d8fb4_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a9f5c93d8fb4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9f5c93d8fb4_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第二条　本省行政区域内非物质文化遗产的保护、保存工作，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护、保存工作，适用本条例。」
-/
def domain_116bace29055_2 : Domain := ⟨"江西省", "", "非物质文化遗产的保护、保存工作", false⟩
def check_116bace29055_2 := route domain_116bace29055_2
theorem rule_116bace29055_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_116bace29055_2 p c fact other = .included ↔ territory domain_116bace29055_2 p c ∧
    fact domain_116bace29055_2.subject = .yes ∧ (domain_116bace29055_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_116bace29055_2 p c fact other
example : check_116bace29055_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_116bace29055_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_116bace29055_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第十四条　县级以上人民政府可以从本级非物质文化遗产代表性项目名录中，向上一级人民政府文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。推荐项目应当提交下列材料：
（一）项目介绍，包括项目的名称、历史、现状和价值；
（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；
（三）保护要求，包括保护应当达到的目标和应当采取的措施、步骤、管理制度；
（四）有助于说明项目的视听资料等材料。
省人民政府统筹协调各有关方面，可以向国务院文化主管部门推荐列入国家级非物质文化遗产代表性项目和联合国非物质文化遗产名录项目。
分项义务 · 「推荐项目应当提交下列材料：」
-/
def check_116bace29055_14 := review .obligation 4
theorem rule_116bace29055_14 (xs : List Item) :
    check_116bace29055_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_116bace29055_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_116bace29055_14 (List.replicate 4 .yes) = .clear := by decide
example : check_116bace29055_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_116bace29055_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第二十二条　非物质文化遗产代表性项目保护单位应当履行下列职责：
（一）依据项目保护规划制定年度保护计划；
（二）收集实物、资料，并登记、整理、建档；
（三）保护相关场所；
（四）开展传承、展示、交流和利用活动；
（五）按照规定使用项目保护资金，为项目保护提供保障；
（六）推荐本项目代表性传承人，支持其开展传承活动；
（七）定期报告项目保护实施情况。
项目保护单位不履行前款职责的，县级以上人民政府文化主管部门责令限期整改。连续两年被责令整改的，可以取消其项目保护单位资格，重新确定项目保护单位。
分项义务 · 「非物质文化遗产代表性项目保护单位应当履行下列职责：」
-/
def check_116bace29055_22 := review .obligation 7
theorem rule_116bace29055_22 (xs : List Item) :
    check_116bace29055_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_116bace29055_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_116bace29055_22 (List.replicate 7 .yes) = .clear := by decide
example : check_116bace29055_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_116bace29055_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第二十八条　符合条件的个人可以向非物质文化遗产项目所在地县级人民政府文化主管部门申请为代表性传承人。
非物质文化遗产代表性项目保护单位在征得被推荐人书面同意的基础上，可以向本级人民政府文化主管部门推荐代表性传承人。
推荐和申请代表性传承人应当提交下列材料：
（一）被推荐人或者申请人的基本情况；
（二）该项目的传承谱系以及被推荐人或者申请人的学艺与传承经历；
（三）被推荐人或者申请人的技艺特点、成就及相关的证明材料；
（四）被推荐人或者申请人持有该项目的相关实物、资料的情况；
（五）其他说明被推荐人或者申请人代表性的材料。
分项义务 · 「推荐和申请代表性传承人应当提交下列材料：」
-/
def check_116bace29055_28 := review .obligation 5
theorem rule_116bace29055_28 (xs : List Item) :
    check_116bace29055_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_116bace29055_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_116bace29055_28 (List.replicate 5 .yes) = .clear := by decide
example : check_116bace29055_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_116bace29055_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第三十一条　代表性传承人应当履行下列义务：
（一）采取收徒、培训、办学等方式传授技艺，培养传承人；
（二）妥善整理、保存相关的实物、资料；
（三）配合文化主管部门和其他有关部门开展非物质文化遗产调查；
（四）在开发利用过程中有效传承非物质文化遗产的文化内涵，保持传统工艺流程整体性和核心技艺真实性；
（五）参与非物质文化遗产公益性宣传。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_116bace29055_31 := review .obligation 5
theorem rule_116bace29055_31 (xs : List Item) :
    check_116bace29055_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_116bace29055_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_116bace29055_31 (List.replicate 5 .yes) = .clear := by decide
example : check_116bace29055_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_116bace29055_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文
第十三条　预算草案初步方案及上一年度预算执行情况应当包括下列内容：
（一）上一年度预算执行情况和本年度预算草案报告；
（二）一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算安排情况；
（三）部门预算安排及绩效目标情况；
（四）转移支付安排情况；
（五）重点支出和重大投资项目预算安排及绩效目标情况；
（六）专项资金安排及绩效目标情况；
（七）地方政府债务情况；
（八）其他与预算有关的重要事项。
分项义务 · 「预算草案初步方案及上一年度预算执行情况应当包括下列内容：」
-/
def check_3bed69c150c6_13 := review .obligation 8
theorem rule_3bed69c150c6_13 (xs : List Item) :
    check_3bed69c150c6_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_3bed69c150c6_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_3bed69c150c6_13 (List.replicate 8 .yes) = .clear := by decide
example : check_3bed69c150c6_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_3bed69c150c6_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文
第三十四条　决算草案应当与预算相对应，按照本级人民代表大会批准的预算所列科目编制，并按预算数、调整预算数以及决算数分别列出。一般公共预算支出应当按其功能分类编列到项，按其经济性质分类编列到款；本级政府性基金预算、国有资本经营预算、社会保险基金预算支出，按其功能分类应当编列到项，变化较大的应当作出说明。
决算草案报告应当包括下列内容：
（一）贯彻落实国家及本地区国民经济和社会发展重大方针政策和决策部署的主要情况；
（二）预算调整以及收支变动情况；
（三）地方政府债务规模、结构、使用、偿还情况；
（四）重点支出和重大投资项目预算的执行情况；
（五）重点审查的部门决算草案和专项资金管理使用情况；
（六）其他与决算有关的重要事项。
分项义务 · 「决算草案报告应当包括下列内容：」
-/
def check_3bed69c150c6_34 := review .obligation 6
theorem rule_3bed69c150c6_34 (xs : List Item) :
    check_3bed69c150c6_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3bed69c150c6_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3bed69c150c6_34 (List.replicate 6 .yes) = .clear := by decide
example : check_3bed69c150c6_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_3bed69c150c6_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文
第四十八条　审计工作报告应当包括下列内容：
（一）审计机关对本级预算执行和其他财政收支情况作出的审计评价；
（二）重点审查的部门预算执行和专项资金管理使用的审计情况；
（三）审计查出的问题及整改情况；
（四）审计机关提出的改进本级预算执行和其他财政收支管理工作的建议；
（五）其他需要报告的事项。
审计工作报告涉及的本级财政管理、部门预算执行、专项资金等方面审计报告及问题清单应当作为附件，提交本级人民代表大会常务委员会会议审议。
分项义务 · 「审计工作报告应当包括下列内容：」
-/
def check_3bed69c150c6_48 := review .obligation 5
theorem rule_3bed69c150c6_48 (xs : List Item) :
    check_3bed69c150c6_48 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3bed69c150c6_48 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3bed69c150c6_48 (List.replicate 5 .yes) = .clear := by decide
example : check_3bed69c150c6_48 (List.replicate 5 .unknown) = .pending := by decide
example : check_3bed69c150c6_48 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第二十一条　食品小作坊除遵守本条例第十条规定之外，还应当遵守下列规定：
（一）在登记证载明的范围内生产加工食品；
（二）生产过程中防止待加工食品与直接入口食品、原料与成品交叉污染，避免食品接触有毒物、不洁物；
（三）食品生产加工场所与个人生活场所分开，食品用具、容器、设备与个人生活用品分开；
（四）定期检查、及时处理变质或者超过保质期的食品、食品原料。
分项义务 · 「食品小作坊除遵守本条例第十条规定之外，还应当遵守下列规定：」
-/
def check_b335a1bc4d0c_21 := review .obligation 4
theorem rule_b335a1bc4d0c_21 (xs : List Item) :
    check_b335a1bc4d0c_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b335a1bc4d0c_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b335a1bc4d0c_21 (List.replicate 4 .yes) = .clear := by decide
example : check_b335a1bc4d0c_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_b335a1bc4d0c_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第九条　省人民政府领导鄱阳湖生态经济区的环境保护工作，成立由生态环境、发展改革、财政、工业和信息化、农业农村、林业、水利、自然资源、住房和城乡建设、交通运输、科学技术、文化和旅游、统计等部门组成的鄱阳湖生态经济区环境保护综合协调机构（以下简称综合协调机构）。综合协调机构履行下列职责：
（一）宣传贯彻环境保护有关法律法规；
（二）组织拟定鄱阳湖生态经济区环境保护相关制度，协调鄱阳湖生态经济区环境保护中的重大事项和行政执法争议；
（三）组织拟定鄱阳湖生态经济区环境保护工作计划，检查和督促鄱阳湖生态经济区内各设区的市、县（市、区）人民政府和有关部门依法开展环境保护工作；
（四）组织拟定鄱阳湖生态经济区环境保护实绩考核目标责任，并组织对鄱阳湖生态经济区内各设区的市、县（市、区）人民政府和有关部门目标责任的完成情况进行检查、督促和考核。
综合协调机构设在省人民政府生态环境主管部门。
分项义务 · 「综合协调机构履行下列职责：」
-/
def check_ec50cc93b5b7_9 := review .obligation 4
theorem rule_ec50cc93b5b7_9 (xs : List Item) :
    check_ec50cc93b5b7_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ec50cc93b5b7_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ec50cc93b5b7_9 (List.replicate 4 .yes) = .clear := by decide
example : check_ec50cc93b5b7_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_ec50cc93b5b7_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第十二条　鄱阳湖生态经济区内县级以上人民政府有关主管部门对鄱阳湖生态经济区环境保护主要履行下列职责：
（一）发展改革主管部门负责产业布局规划和权限内建设项目的审批、核准、备案，指导工业园区污水处理设施的建设和管理，负责循环经济和资源综合利用工作，推进生态工业园建设，会同有关部门负责城镇生活污水处理设施、污水管网配套设施、生活垃圾处理设施的规划布局工作，鄱阳湖生态经济区建设办公室负责鄱阳湖生态经济区建设的综合协调及建设专项资金的筹集、安排和管理；
（二）财政主管部门负责办理本级财政涉及鄱阳湖生态环境保护方面的支出和有关政策性补贴、专项资金的监督管理；
（三）工业和信息化主管部门负责工业和信息化技术改造投资项目的审批、核准、备案，会同有关部门根据产业政策组织实施落后生产能力、工艺和设备的淘汰工作，推进工业清洁生产；
（四）农业农村主管部门负责农业面源污染控制、耕地质量保护、草地资源建设与保护和农业动植物资源的保护；
（五）林业主管部门负责植树造林，森林资源、陆生野生动植物资源及相关湿地资源的保护，自然保护区、湿地公园和森林公园的建设管理；
（六）水利主管部门负责水资源保护和管理、水域及岸线防洪安全管理、河道采砂监管和水土流失防治；
（七）自然资源主管部门负责土地资源的保护和合理利用、矿产资源勘查开采及地质环境保护的监督管理；
（八）住房和城乡建设主管部门负责指导城乡规划的实施和指导城乡生活污水处理设施、管网配套设施、生活垃圾处理设施的建设及风景名胜资源的保护和监督管理；
（九）交通运输主管部门负责正常的航道疏浚养护、防治船舶污染水域环境的监督管理；
（十）文化和旅游主管部门负责旅游资源的开发、监督管理和保护；
（十一）统计主管部门负责国民经济核算制度和经济、社会、科技和资源环境统计调查，定期发布国民经济和社会发展情况的统计信息；
（十二）科学技术主管部门负责组织环保技术研究和环保技术成果推广。
其他有关部门和自然保护区、风景名胜区、森林公园、湿地公园管理机构依照相关法律、法规的规定履行鄱阳湖生态经济区环境保护职责。
分项义务 · 「鄱阳湖生态经济区内县级以上人民政府有关主管部门对鄱阳湖生态经济区环境保护主要履行下列职责：」
-/
def check_ec50cc93b5b7_12 := review .obligation 12
theorem rule_ec50cc93b5b7_12 (xs : List Item) :
    check_ec50cc93b5b7_12 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_ec50cc93b5b7_12 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_ec50cc93b5b7_12 (List.replicate 12 .yes) = .clear := by decide
example : check_ec50cc93b5b7_12 (List.replicate 12 .unknown) = .pending := by decide
example : check_ec50cc93b5b7_12 (List.replicate 11 .no) = .wrongCount := by decide

end LocalLaw.Supplement
