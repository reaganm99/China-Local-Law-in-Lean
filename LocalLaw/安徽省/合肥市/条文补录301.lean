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

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文
第六条　三河镇人民政府在三河历史文化名镇保护和管理工作中履行下列职责：
（一）实施三河历史文化名镇保护规划；
（二）维护三河历史文化名镇基础设施和公共服务设施；
（三）组织或者协调有关机构进行三河传统文化的调查、收集、整理和研究工作；
（四）组织三河历史文化名镇保护的宣传、教育、培训、学术研究和对外交流工作；
（五）查处损害三河历史文化名镇传统格局、历史风貌和空间尺度的违法行为；
（六）其他有关保护和管理工作。
肥西县人民政府有关部门可以依法将有关行政执法权委托三河镇人民政府行使。
分项义务 · 「三河镇人民政府在三河历史文化名镇保护和管理工作中履行下列职责：」
-/
def check_bc246a44de47_6 := review .obligation 6
theorem rule_bc246a44de47_6 (xs : List Item) :
    check_bc246a44de47_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bc246a44de47_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bc246a44de47_6 (List.replicate 6 .yes) = .clear := by decide
example : check_bc246a44de47_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_bc246a44de47_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第二条　在本市行政区域内的中小学校（以下简称学校）实施的教育教学活动期间，以及在学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内，在校学生人身伤害事故的预防与处理，适用本条例。
地域和事项 · 「在本市行政区域内的中小学校（以下简称学校）实施的教育教学活动期间，以及在学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内，在校学生人身伤害事故的预防与处理，适用本条例。」
-/
def domain_44043b58d5e1_2 : Domain := ⟨"安徽省", "合肥市", "的中小学校（以下简称学校）实施的教育教学活动期间，以及在学校负有管理责任的校舍、场地、其他教育教学设施、生活设施内，在校学生人身伤害事故的预防与处理", false⟩
def check_44043b58d5e1_2 := route domain_44043b58d5e1_2
theorem rule_44043b58d5e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44043b58d5e1_2 p c fact other = .included ↔ territory domain_44043b58d5e1_2 p c ∧
    fact domain_44043b58d5e1_2.subject = .yes ∧ (domain_44043b58d5e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44043b58d5e1_2 p c fact other
example : check_44043b58d5e1_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_44043b58d5e1_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44043b58d5e1_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第八条　公安机关应当加强学校及其周边地区治安、消防、交通管理，协助学校开展治安、消防、交通安全知识教育，指导和监督学校做好校内防火和安全保卫工作，并履行下列职责：
（一）在学生上学和放学时段，加强对学校周边地区的巡逻，及时制止和查处危害学生人身安全的违法犯罪活动；
（二）定期对学校进行消防安全工作和消防设施监督检查，督促学校消除消防安全隐患，预防火灾事故发生；
（三）在学校附近设立学校标志，并在学校门前路段设置车辆禁停、警示、限速等标志标线，没有行人过街设施的，应当施划人行横道线，设置提示标志，维护交通繁忙路段学校出入口道路的交通秩序。
公安机关、交通部门应当加强对载运学生的车辆、船舶的安全管理，取缔无牌无证、不符合安全标准的车辆、船舶，及时制止和查处超载等违法行为。
分项义务 · 「公安机关应当加强学校及其周边地区治安、消防、交通管理，协助学校开展治安、消防、交通安全知识教育，指导和监督学校做好校内防火和安全保卫工作，并履行下列职责：」
-/
def check_44043b58d5e1_8 := review .obligation 3
theorem rule_44043b58d5e1_8 (xs : List Item) :
    check_44043b58d5e1_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_44043b58d5e1_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_44043b58d5e1_8 (List.replicate 3 .yes) = .clear := by decide
example : check_44043b58d5e1_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_44043b58d5e1_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文
第十三条　学校应当加强对学生人身伤害事故的预防，并履行下列职责：
（一）建立健全学校安全管理制度，制定各类突发事件应急预案，落实学校安全管理和学生人身伤害事故的预防措施；
（二）采取多种形式，对学生进行法制、安全、心理健康以及自救自护知识等教育；
（三）按照国家有关规定加强学校卫生安全管理，落实疾病预防措施，及时向疾病预防控制机构报告学校传染病疫情及其他突发公共卫生事件；
（四）对已知或者监护人书面告知有特异体质、特定疾病或者其他异常心理状况等不适宜参加某种教育教学活动的学生，应当给予必要的照顾，涉及学生隐私的，学校应当保密；
（五）学生非正常缺席或者擅自离校，应当及时告知其父母或者其他监护人，发现或者知道危及学生人身安全情形时，应当及时采取相应措施；
（六）开展体育、实验和其他教育教学活动，应当符合国家及省课程计划、课程标准和教学要求，并采取必要的安全防护措施；
（七）组织学生参加劳动、实习、考察等社会实践活动以及文化娱乐和其他集体活动，应当与学生生理、心理特点相适应，符合安全、卫生要求，专人负责，并采取必要的安全防护措施；
（八）发现存在安全隐患的设施设备，应当立即停止使用，及时采取防护、警示措施并予以维修或者更换；
（九）按照规定配备能够有效使用的消防设备和器材，保持疏散通道、安全出口畅通；
（十）加强门卫管理，健全门卫制度，建立校外人员入校登记或者验证制度，未经许可，无关人员和校外机动车辆不得进入校园；禁止将非教学用易燃易爆物品、有毒物品、动物和管制器具等危险物品带入校园；
（十一）建立健全住宿学生管理制度和安全保护措施，做好住宿学生的生活管理和安全保护工作；
（十二）加强校车安全管理，校车及其驾驶人应当符合国家和省市有关规定；
（十三）不得聘用曾经因故意犯罪被依法剥夺政治权利或者其他不适合从事教育工作的人担任工作人员；
（十四）发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发公共事件时，启动应急预案，及时采取抢险、救助、防护措施，优先保护学生人身安全；
（十五）法律、法规规定的其他职责。
分项义务 · 「学校应当加强对学生人身伤害事故的预防，并履行下列职责：」
-/
def check_44043b58d5e1_13 := review .obligation 15
theorem rule_44043b58d5e1_13 (xs : List Item) :
    check_44043b58d5e1_13 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_44043b58d5e1_13 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_44043b58d5e1_13 (List.replicate 15 .yes) = .clear := by decide
example : check_44043b58d5e1_13 (List.replicate 15 .unknown) = .pending := by decide
example : check_44043b58d5e1_13 (List.replicate 14 .no) = .wrongCount := by decide

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文
第三十四条　实施行政事业性收费，应当遵守下列规定：
（一）按照规定的项目、范围、期限和标准收费；
（二）使用省财政部门统一印制的政府非税收入票据；
（三）出示收费依据。
违反前款规定收费的，企业有权拒绝缴纳。
分项义务 · 「实施行政事业性收费，应当遵守下列规定：」
-/
def check_ff2f8f34ec24_34 := review .obligation 3
theorem rule_ff2f8f34ec24_34 (xs : List Item) :
    check_ff2f8f34ec24_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ff2f8f34ec24_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ff2f8f34ec24_34 (List.replicate 3 .yes) = .clear := by decide
example : check_ff2f8f34ec24_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_ff2f8f34ec24_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_b99e924cb398_2 : Domain := ⟨"安徽省", "合肥市", "优化营商环境工作", false⟩
def check_b99e924cb398_2 := route domain_b99e924cb398_2
theorem rule_b99e924cb398_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b99e924cb398_2 p c fact other = .included ↔ territory domain_b99e924cb398_2 p c ∧
    fact domain_b99e924cb398_2.subject = .yes ∧ (domain_b99e924cb398_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b99e924cb398_2 p c fact other
example : check_b99e924cb398_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_b99e924cb398_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b99e924cb398_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理工作。」
-/
def domain_acefd529c497_2 : Domain := ⟨"安徽省", "合肥市", "住宅小区物业管理活动及其监督管理工作", false⟩
def check_acefd529c497_2 := route domain_acefd529c497_2
theorem rule_acefd529c497_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_acefd529c497_2 p c fact other = .included ↔ territory domain_acefd529c497_2 p c ∧
    fact domain_acefd529c497_2.subject = .yes ∧ (domain_acefd529c497_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_acefd529c497_2 p c fact other
example : check_acefd529c497_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_acefd529c497_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_acefd529c497_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第十五条　未经业主大会表决通过，业主委员会不得有下列行为：
（一）制定或者修改管理规约、业主大会议事规则；
（二）制定共有资产和公共收益管理与使用办法；
（三）制定物业服务内容、标准以及收费方案或者需要由全体业主分摊费用的收取标准；
（四）选聘、续聘、解聘物业服务企业；
（五）向有关部门申请改建、重建建筑物、构筑物及其附属设施；
（六）改变共有物业用途。
业主委员会违反前款规定的，物业管理部门或者街道办事处、乡镇人民政府应当责令限期改正，拒不改正的依法撤销，并向全体业主通告；严重损害业主权益的，街道办事处、乡镇人民政府可以应五分之一以上业主要求，在三个月内指导召开业主大会会议，重新选举业主委员会。
分项禁止 · 「未经业主大会表决通过，业主委员会不得有下列行为：」
-/
def check_acefd529c497_15 := review .prohibition 6
theorem rule_acefd529c497_15 (xs : List Item) :
    check_acefd529c497_15 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_acefd529c497_15 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_acefd529c497_15 (List.replicate 6 .no) = .clear := by decide
example : check_acefd529c497_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_acefd529c497_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第二十六条　物业服务企业不得有下列行为：
（一）违反物业服务合同约定降低物业服务标准；
（二）违反物业服务合同约定提高物业服务收费标准、增加收费内容；
（三）未经业主大会同意或者物业服务合同中无相关约定，处分属于业主共有的财产；
（四）采取停止供电、供水、供热、供燃气，改换门禁、设置道闸限制业主进入小区等方式催交物业服务费；
（五）违反规定对建筑物及其附属设施进行改造；
（六）提供或者编造虚假信息，影响正常的物业管理秩序；
（七）干扰业主大会成立、业主大会会议召开和业主委员会选举；
（八）损坏、擅自停用公共安全防护设施设备；
（九）强制业主、使用人通过指纹、人脸识别等生物信息方式使用共用设施设备；
（十）擅自撤离物业管理区域，停止物业服务。
有前款规定情形之一的，业主可以向县（市）区物业管理部门或者街道办事处、乡镇人民政府投诉。县（市）区物业管理部门或者街道办事处、乡镇人民政府应当进行核查，依法作出处理并告知业主。
分项禁止 · 「物业服务企业不得有下列行为：」
-/
def check_acefd529c497_26 := review .prohibition 10
theorem rule_acefd529c497_26 (xs : List Item) :
    check_acefd529c497_26 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_acefd529c497_26 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_acefd529c497_26 (List.replicate 10 .no) = .clear := by decide
example : check_acefd529c497_26 (List.replicate 10 .unknown) = .pending := by decide
example : check_acefd529c497_26 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文
第四十四条　在物业管理区域，不得有下列行为：
（一）将没有防水要求的房间或者阳台改为卫生间、厨房间；
（二）擅自在房屋地下挖掘增加空间；
（三）擅自在建筑物外墙新增门窗、破坏外立面；
（四）损坏公共绿化及其附属设施；
（五）损坏公共安全防护设施设备；
（六）不按照规定停放机动车、非机动车，或者占用公共区域长期停放车辆；
（七）擅自设置电动汽车、电动自行车充电装置，违反用电安全要求私拉电线和插座为电动汽车及电动自行车充电；
（八）占用、堵塞、封闭消防车通道、疏散通道、安全出口，或者有其他妨碍消防车通行及安全疏散行为的；
（九）擅自将住宅、车位、储藏间等改变为经营性用房；
（十）不遵守应急管理规定，妨碍社区和物业服务企业开展相关工作；
（十一）违反规定饲养、遗弃动物；
（十二）法律、法规规定的其他禁止行为。
违反前款规定的，物业服务企业、业主委员会应当予以制止；制止无效的，应当及时报告街道办事处、乡镇人民政府或者有关部门依法处理。
分项禁止 · 「在物业管理区域，不得有下列行为：」
-/
def check_acefd529c497_44 := review .prohibition 12
theorem rule_acefd529c497_44 (xs : List Item) :
    check_acefd529c497_44 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_acefd529c497_44 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_acefd529c497_44 (List.replicate 12 .no) = .clear := by decide
example : check_acefd529c497_44 (List.replicate 12 .unknown) = .pending := by decide
example : check_acefd529c497_44 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文
第十五条　鼓励和支持民营经济组织建立研发机构，加大对新技术、新产品、新工艺的投入。
民营经济组织具有下列情形之一的，市、县（市）区人民政府应当给予奖励：
（一）研发投入达到规定比例的；
（二）研发拥有自主知识产权技术和产品并经国家认定的；
（三）与各类高等院校和科研院所联合进行技术研究和开发，取得重大科技成果或者实现科技成果转化的；
（四）主导或者参与制订国际标准、国家标准、行业标准的。
对于技术改造项目符合国家主导产业政策要求的，应当纳入重点技术改造项目，给予贷款贴息扶持。
列举情形之一 · 「民营经济组织具有下列情形之一的，市、县（市）区人民政府应当给予奖励：」
-/
def check_a9054735f30c_15 := review .alternative 4
theorem rule_a9054735f30c_15 (xs : List Item) :
    check_a9054735f30c_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a9054735f30c_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a9054735f30c_15 (List.replicate 4 .no) = .clear := by decide
example : check_a9054735f30c_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_a9054735f30c_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文
第二十条　市、县（市）区人民政府有关部门应当拓宽融资渠道，为民营经济组织进行股权融资、项目融资、发行债券和上市融资等提供支持，符合条件的应当给予奖励。
民营经济组织具有下列情形之一的，市人民政府应当给予奖励：
（一）因上市而改制的；
（二）在省证监部门办理上市辅导备案登记以及获得境外上市监管部门受理函的；
（三）成功上市、上市再融资的，在全国中小企业股份转让系统或者省级股权托管交易中心挂牌的；
（四）成功发行企业债、公司债、债务融资工具、中小企业私募债的。
鼓励以大中型企业为主体发行民营小微企业增信集合债券，支持发行创业投资类企业债券。
列举情形之一 · 「民营经济组织具有下列情形之一的，市人民政府应当给予奖励：」
-/
def check_a9054735f30c_20 := review .alternative 4
theorem rule_a9054735f30c_20 (xs : List Item) :
    check_a9054735f30c_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a9054735f30c_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a9054735f30c_20 (List.replicate 4 .no) = .clear := by decide
example : check_a9054735f30c_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_a9054735f30c_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文
第二条　本条例适用于本市行政区域内全民健身场地设施的规划、建设及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内全民健身场地设施的规划、建设及其监督管理活动。」
-/
def domain_f42f52b7c44c_2 : Domain := ⟨"安徽省", "合肥市", "全民健身场地设施的规划、建设及其监督管理活动", false⟩
def check_f42f52b7c44c_2 := route domain_f42f52b7c44c_2
theorem rule_f42f52b7c44c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f42f52b7c44c_2 p c fact other = .included ↔ territory domain_f42f52b7c44c_2 p c ∧
    fact domain_f42f52b7c44c_2.subject = .yes ∧ (domain_f42f52b7c44c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f42f52b7c44c_2 p c fact other
example : check_f42f52b7c44c_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_f42f52b7c44c_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f42f52b7c44c_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文
第二十一条　全民健身场地设施管理单位应当履行下列职责：
（一）建立管理和服务制度；
（二）在醒目位置标明场地设施的名称、使用方法、注意事项、开放时间、联系方式，对可能危及人身安全的设施作出明确警示说明；
（三）使用符合国家安全标准的设施设备，定期进行巡查并及时维修、保养；
（四）维护开放时的公共秩序；
（五）法律、法规明确的其他职责。
分项义务 · 「全民健身场地设施管理单位应当履行下列职责：」
-/
def check_f42f52b7c44c_21 := review .obligation 5
theorem rule_f42f52b7c44c_21 (xs : List Item) :
    check_f42f52b7c44c_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f42f52b7c44c_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f42f52b7c44c_21 (List.replicate 5 .yes) = .clear := by decide
example : check_f42f52b7c44c_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_f42f52b7c44c_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第二条　本条例适用于本市行政区域内的公共资源交易及其监督管理活动。
本条例所称公共资源交易，是指涉及公共利益、公众安全的具有公有性、公益性的资源交易活动，包括应当进行招标的工程建设项目招标投标、政府采购、国有土地使用权和矿业权出让、国有资产交易等。
地域和事项 · 「本条例适用于本市行政区域内的公共资源交易及其监督管理活动。」
-/
def domain_8d9ba4f5e1fb_2 : Domain := ⟨"安徽省", "合肥市", "的公共资源交易及其监督管理活动", false⟩
def check_8d9ba4f5e1fb_2 := route domain_8d9ba4f5e1fb_2
theorem rule_8d9ba4f5e1fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d9ba4f5e1fb_2 p c fact other = .included ↔ territory domain_8d9ba4f5e1fb_2 p c ∧
    fact domain_8d9ba4f5e1fb_2.subject = .yes ∧ (domain_8d9ba4f5e1fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d9ba4f5e1fb_2 p c fact other
example : check_8d9ba4f5e1fb_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_8d9ba4f5e1fb_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d9ba4f5e1fb_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第六条　市、县（市）区人民政府公共资源交易监督管理部门，是公共资源交易的行政主管部门，对本行政区域内公共资源交易实行统一指导、协调和监督管理，应当依据法律、法规和有关规定履行下列职责：
（一）制定公共资源交易工作程序和管理规定；
（二）推动公共资源交易全过程信息公开；
（三）监督公共资源交易中心的工作；
（四）受理公共资源交易中的投诉，查处公共资源交易中的违法行为；
（五）实施公共资源交易信用管理和联合奖惩；
（六）法律、法规规定的其他职责。
分项义务 · 「市、县（市）区人民政府公共资源交易监督管理部门，是公共资源交易的行政主管部门，对本行政区域内公共资源交易实行统一指导、协调和监督管理，应当依据法律、法规和有关规定履行下列职责：」
-/
def check_8d9ba4f5e1fb_6 := review .obligation 6
theorem rule_8d9ba4f5e1fb_6 (xs : List Item) :
    check_8d9ba4f5e1fb_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8d9ba4f5e1fb_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8d9ba4f5e1fb_6 (List.replicate 6 .yes) = .clear := by decide
example : check_8d9ba4f5e1fb_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_8d9ba4f5e1fb_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文
第九条　公共资源交易中心应当按照有关规定，履行下列职责：
（一）受理符合条件的公共资源交易项目；
（二）为公共资源交易提供见证、场所、信息、档案、专家抽取等服务；
（三）向公共资源交易行政主管部门报告公共资源交易活动中发现的违法行为；
（四）法律、法规规定的其他职责。
分项义务 · 「公共资源交易中心应当按照有关规定，履行下列职责：」
-/
def check_8d9ba4f5e1fb_9 := review .obligation 4
theorem rule_8d9ba4f5e1fb_9 (xs : List Item) :
    check_8d9ba4f5e1fb_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8d9ba4f5e1fb_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8d9ba4f5e1fb_9 (List.replicate 4 .yes) = .clear := by decide
example : check_8d9ba4f5e1fb_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_8d9ba4f5e1fb_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文
第十条　编制公园建设与保护规划应当符合下列要求：
（一）适应历史人文、自然保护和防灾避险以及公众多样化需求；
（二）与道路、交通、排水、照明、管线、环境卫生等基础设施相协调，统筹地下空间合理利用等发展需求；
（三）公园周边的建设不得影响其景观和功能，严格控制公园地下空间的商业性开发；
（四）预留公交车停靠站点，限制公交车之外的机动车通行，保障公园内交通微循环与城市绿道绿廊等慢行交通系统有效衔接；
（五）合理规划建设机动车和非机动车停车场，并按照规定配建一定数量的充电设施；
（六）综合运用新技术、新材料、新方法；
（七）法律、法规规定的其他要求。
分项义务 · 「编制公园建设与保护规划应当符合下列要求：」
-/
def check_d615cb1ded8d_10 := review .obligation 7
theorem rule_d615cb1ded8d_10 (xs : List Item) :
    check_d615cb1ded8d_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d615cb1ded8d_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d615cb1ded8d_10 (List.replicate 7 .yes) = .clear := by decide
example : check_d615cb1ded8d_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_d615cb1ded8d_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第二十条　养犬人应当依法养犬、文明养犬，不得有下列行为：
（一）在住宅共用区域饲养犬只；
（二）干扰他人工作、生活；
（三）放任、驱使犬只恐吓、伤害他人；
（四）影响公共环境卫生；
（五）虐待、遗弃犬只；
（六）擅自掩埋或者随意抛弃犬只尸体；
（七）伪造、变造、买卖养犬有关证件；
（八）法律、法规禁止的其他行为。
犬只因病死亡或者死因不明的，应当按照动物防疫相关规定处理。
分项禁止 · 「养犬人应当依法养犬、文明养犬，不得有下列行为：」
-/
def check_0ed234e1bec3_20 := review .prohibition 8
theorem rule_0ed234e1bec3_20 (xs : List Item) :
    check_0ed234e1bec3_20 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_0ed234e1bec3_20 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_0ed234e1bec3_20 (List.replicate 8 .no) = .clear := by decide
example : check_0ed234e1bec3_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_0ed234e1bec3_20 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文
第二十一条　携带犬只外出，应当遵守下列规定：
（一）为犬只佩戴标识；
（二）为犬只束犬绳并牵引，犬绳长度不得超过一点五米；
（三）主动避让行人；
（四）乘坐电梯或者上下楼梯时，主动避让他人；
（五）在人群拥挤场合怀抱犬只或者为犬只佩戴嘴套；
（六）即时清理犬只排泄物；
（七）不得由未成年人单独携带犬只；
（八）单位饲养的犬只因诊疗、免疫等原因需要离开饲养场所的，应当将其装入犬笼。
分项义务 · 「携带犬只外出，应当遵守下列规定：」
-/
def check_0ed234e1bec3_21 := review .obligation 8
theorem rule_0ed234e1bec3_21 (xs : List Item) :
    check_0ed234e1bec3_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0ed234e1bec3_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0ed234e1bec3_21 (List.replicate 8 .yes) = .clear := by decide
example : check_0ed234e1bec3_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_0ed234e1bec3_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文
第二条　本条例适用于本市行政区域内制止餐饮浪费及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内制止餐饮浪费及其监督管理工作。」
-/
def domain_19c55b744c7d_2 : Domain := ⟨"安徽省", "合肥市", "制止餐饮浪费及其监督管理工作", false⟩
def check_19c55b744c7d_2 := route domain_19c55b744c7d_2
theorem rule_19c55b744c7d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_19c55b744c7d_2 p c fact other = .included ↔ territory domain_19c55b744c7d_2 p c ∧
    fact domain_19c55b744c7d_2.subject = .yes ∧ (domain_19c55b744c7d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_19c55b744c7d_2 p c fact other
example : check_19c55b744c7d_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_19c55b744c7d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_19c55b744c7d_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文
第二条　本条例适用于本市行政区域内的劳动用工行为。
地域和事项 · 「本条例适用于本市行政区域内的劳动用工行为。」
-/
def domain_6b6e6808be09_2 : Domain := ⟨"安徽省", "合肥市", "的劳动用工行为", false⟩
def check_6b6e6808be09_2 := route domain_6b6e6808be09_2
theorem rule_6b6e6808be09_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b6e6808be09_2 p c fact other = .included ↔ territory domain_6b6e6808be09_2 p c ∧
    fact domain_6b6e6808be09_2.subject = .yes ∧ (domain_6b6e6808be09_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b6e6808be09_2 p c fact other
example : check_6b6e6808be09_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_6b6e6808be09_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b6e6808be09_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文
第二条　本条例适用于本市行政区域内噪声污染的防治。
地域和事项 · 「本条例适用于本市行政区域内噪声污染的防治。」
-/
def domain_c18dfeedc321_2 : Domain := ⟨"安徽省", "合肥市", "噪声污染的防治", false⟩
def check_c18dfeedc321_2 := route domain_c18dfeedc321_2
theorem rule_c18dfeedc321_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c18dfeedc321_2 p c fact other = .included ↔ territory domain_c18dfeedc321_2 p c ∧
    fact domain_c18dfeedc321_2.subject = .yes ∧ (domain_c18dfeedc321_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c18dfeedc321_2 p c fact other
example : check_c18dfeedc321_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_c18dfeedc321_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c18dfeedc321_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文
第二条　本条例适用于本市行政区域内的城市和县人民政府所在地镇的地下管线的建设和管理等活动。
本条例所称地下管线，是指建设于地下的供水、排水、燃气、热力、电力、通信、交通信号、视频监控、广播电视、工业等管线及其附属设施，以及用于集中铺设上述管线的综合管廊及其附属设施。
地域和事项 · 「本条例适用于本市行政区域内的城市和县人民政府所在地镇的地下管线的建设和管理等活动。」
-/
def domain_7e4dea7042cf_2 : Domain := ⟨"安徽省", "合肥市", "的城市和县人民政府所在地镇的地下管线的建设和管理等活动", false⟩
def check_7e4dea7042cf_2 := route domain_7e4dea7042cf_2
theorem rule_7e4dea7042cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e4dea7042cf_2 p c fact other = .included ↔ territory domain_7e4dea7042cf_2 p c ∧
    fact domain_7e4dea7042cf_2.subject = .yes ∧ (domain_7e4dea7042cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e4dea7042cf_2 p c fact other
example : check_7e4dea7042cf_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_7e4dea7042cf_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e4dea7042cf_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文
第二条　本条例适用于本市行政区域内地下综合管廊的规划、建设、运营及其监督管理等活动。
本条例所称地下综合管廊，是指建于城市地下用于集中敷设电力、通信、广播电视、给水、排水、热力、燃气等市政管线的公共隧道。
地域和事项 · 「本条例适用于本市行政区域内地下综合管廊的规划、建设、运营及其监督管理等活动。」
-/
def domain_b6de4ce093af_2 : Domain := ⟨"安徽省", "合肥市", "地下综合管廊的规划、建设、运营及其监督管理等活动", false⟩
def check_b6de4ce093af_2 := route domain_b6de4ce093af_2
theorem rule_b6de4ce093af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6de4ce093af_2 p c fact other = .included ↔ territory domain_b6de4ce093af_2 p c ∧
    fact domain_b6de4ce093af_2.subject = .yes ∧ (domain_b6de4ce093af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6de4ce093af_2 p c fact other
example : check_b6de4ce093af_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_b6de4ce093af_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6de4ce093af_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文
第二条　本条例适用于本市行政区域内的城乡网格化服务管理以及相关活动。
本条例所称网格，是指在城乡社区、农村以及其他特定区域之内划分的基层综合服务管理单元。
本条例所称网格化服务管理，是指以网格为依托，综合运用各类资源、信息化技术等多种手段，提供服务、实施管理。
地域和事项 · 「本条例适用于本市行政区域内的城乡网格化服务管理以及相关活动。」
-/
def domain_82f0cc302c97_2 : Domain := ⟨"安徽省", "合肥市", "的城乡网格化服务管理以及相关活动", false⟩
def check_82f0cc302c97_2 := route domain_82f0cc302c97_2
theorem rule_82f0cc302c97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_82f0cc302c97_2 p c fact other = .included ↔ territory domain_82f0cc302c97_2 p c ∧
    fact domain_82f0cc302c97_2.subject = .yes ∧ (domain_82f0cc302c97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_82f0cc302c97_2 p c fact other
example : check_82f0cc302c97_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_82f0cc302c97_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_82f0cc302c97_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文
第二条　本条例适用于本市行政区域内制定和实施城乡规划，在规划区内进行的各项建设活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内制定和实施城乡规划，在规划区内进行的各项建设活动及其监督管理。」
-/
def domain_17f0adbb0342_2 : Domain := ⟨"安徽省", "合肥市", "制定和实施城乡规划，在规划区内进行的各项建设活动及其监督管理", false⟩
def check_17f0adbb0342_2 := route domain_17f0adbb0342_2
theorem rule_17f0adbb0342_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17f0adbb0342_2 p c fact other = .included ↔ territory domain_17f0adbb0342_2 p c ∧
    fact domain_17f0adbb0342_2.subject = .yes ∧ (domain_17f0adbb0342_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17f0adbb0342_2 p c fact other
example : check_17f0adbb0342_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_17f0adbb0342_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17f0adbb0342_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第二条　本条例适用于本市行政区域内城市供水、用水以及其相关监督管理活动。
本条例所称城市供水是指城市公共供水和自建设施供水。
地域和事项 · 「本条例适用于本市行政区域内城市供水、用水以及其相关监督管理活动。」
-/
def domain_26073ceee461_2 : Domain := ⟨"安徽省", "合肥市", "城市供水、用水以及其相关监督管理活动", false⟩
def check_26073ceee461_2 := route domain_26073ceee461_2
theorem rule_26073ceee461_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26073ceee461_2 p c fact other = .included ↔ territory domain_26073ceee461_2 p c ∧
    fact domain_26073ceee461_2.subject = .yes ∧ (domain_26073ceee461_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_26073ceee461_2 p c fact other
example : check_26073ceee461_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_26073ceee461_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26073ceee461_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文
第三十九条　任何单位或者个人不得有下列行为：
（一）在城市公共供水管道上直接装泵抽水；
（二）擅自在城市公共供水管网系统上取水；
（三）擅自转供城市公共供水或者将居民生活用水改作其他用水；
（四）绕过结算水表接管取水；
（五）拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印；
（六）擅自安装、毁坏结算水表或者干扰结算水表正常计量；
（七）违反规定动用市政及其他城市公共消火栓取水；
（八）法律、法规禁止的其他情形。
有前款行为之一的，由城市供水单位按照取水管道口径常用流量和实际用水时间计算取水量。实际用水时间无法确定的，按照十二个月的行业或者个人平均用水时间计算。
分项禁止 · 「任何单位或者个人不得有下列行为：」
-/
def check_26073ceee461_39 := review .prohibition 8
theorem rule_26073ceee461_39 (xs : List Item) :
    check_26073ceee461_39 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_26073ceee461_39 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_26073ceee461_39 (List.replicate 8 .no) = .clear := by decide
example : check_26073ceee461_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_26073ceee461_39 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文
第二条　本条例适用于本市行政区域内的城市更新及其监督管理。
本条例所称城市更新，是指在城镇开发边界以内，对城市空间形态、城市功能的优化调整和持续完善，包括以下内容：
（一）既有建筑改造利用；
（二）老旧小区整治改造；
（三）完整社区建设；
（四）老旧街区、老旧厂区、城中村等更新改造；
（五）城市功能完善；
（六）城市基础设施建设改造；
（七）城市生态系统修复；
（八）城市历史文化保护传承；
（九）国家和省、市确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新及其监督管理。」
-/
def domain_efbf6f3cbffc_2 : Domain := ⟨"安徽省", "合肥市", "的城市更新及其监督管理", false⟩
def check_efbf6f3cbffc_2 := route domain_efbf6f3cbffc_2
theorem rule_efbf6f3cbffc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efbf6f3cbffc_2 p c fact other = .included ↔ territory domain_efbf6f3cbffc_2 p c ∧
    fact domain_efbf6f3cbffc_2.subject = .yes ∧ (domain_efbf6f3cbffc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efbf6f3cbffc_2 p c fact other
example : check_efbf6f3cbffc_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_efbf6f3cbffc_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efbf6f3cbffc_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文
第十三条　实施城市更新项目应当遵循下列要求：
（一）加强土地节约集约利用，统筹地上地下空间，合理配置生产生活功能；
（二）提升建筑安全性能，持续改善建筑功能，提升人居环境品质；
（三）优先利用存量闲置房屋和低效用地，补齐市政基础设施、公共服务设施短板；
（四）落实无障碍环境建设要求，推进全龄友好型城市建设；
（五）落实韧性城市建设要求，持续推进城市基础设施生命线安全工程建设，提升城市安全水平和防范重大风险能力；
（六）推进城市生态空间修复和环境治理，加强污染源头管控，提升城市生态环境品质；
（七）注重城市历史文化保护传承，加强重点更新区域城市设计，提升城市风貌；
（八）支持科技创新，注重科技成果在城市更新项目中的推广应用；
（九）强化城市更新项目全生命周期管理，健全长效运营维护机制；
（十）国家和省、市的其他要求。
分项义务 · 「实施城市更新项目应当遵循下列要求：」
-/
def check_efbf6f3cbffc_13 := review .obligation 10
theorem rule_efbf6f3cbffc_13 (xs : List Item) :
    check_efbf6f3cbffc_13 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_efbf6f3cbffc_13 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_efbf6f3cbffc_13 (List.replicate 10 .yes) = .clear := by decide
example : check_efbf6f3cbffc_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_efbf6f3cbffc_13 (List.replicate 9 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第十三条　建设项目应当符合下列要求：
（一）依法取得建设工程规划许可证或者乡村建设规划许可证；
（二）按照建设工程规划许可证或者乡村建设规划许可证的规定进行建设；
（三）不得擅自下挖建筑物内底层地面，不得擅自封堵建筑物公共区域；
（四）不得擅自改变房屋使用性质；
（五）法律、法规的其他规定。
违反前款第三项、第四项规定的，有关行政主管部门应当责令改正，并依法予以处罚，有违法所得的，没收违法所得。
分项义务 · 「建设项目应当符合下列要求：」
-/
def check_c30e87c6a164_13 := review .obligation 5
theorem rule_c30e87c6a164_13 (xs : List Item) :
    check_c30e87c6a164_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c30e87c6a164_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c30e87c6a164_13 (List.replicate 5 .yes) = .clear := by decide
example : check_c30e87c6a164_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_c30e87c6a164_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第十四条　城市的道路、桥梁应当符合下列要求：
（一）保持设施完好、路面整洁；主干道有盲道、缘石等无障碍设施并保持完好通畅；名称及公共标识设置合理、规范；
（二）交通信号、技术监控设备以及护栏、隔离桩等安全设施的设置，符合有关标准和道路交通安全的有关规定；
（三）临时占用或者挖掘城市道路、桥涵以及在桥梁上架设各类管线的，应当经过批准。
分项义务 · 「城市的道路、桥梁应当符合下列要求：」
-/
def check_c30e87c6a164_14 := review .obligation 3
theorem rule_c30e87c6a164_14 (xs : List Item) :
    check_c30e87c6a164_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c30e87c6a164_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c30e87c6a164_14 (List.replicate 3 .yes) = .clear := by decide
example : check_c30e87c6a164_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_c30e87c6a164_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第十五条　在实施城市化管理的区域内，不得有下列行为：
（一）在车行道上停留、乞讨、兜售、散发物品；
（二）在主要道路两侧和重点地区散发宣传品；
（三）向车外抛洒物品；
（四）其他妨碍道路交通安全的行为。
违反前款规定的，有关行政主管部门应当依法查处，并没收宣传品。民政部门应当做好对乞讨人员的救助。
分项禁止 · 「在实施城市化管理的区域内，不得有下列行为：」
-/
def check_c30e87c6a164_15 := review .prohibition 4
theorem rule_c30e87c6a164_15 (xs : List Item) :
    check_c30e87c6a164_15 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c30e87c6a164_15 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c30e87c6a164_15 (List.replicate 4 .no) = .clear := by decide
example : check_c30e87c6a164_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_c30e87c6a164_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第十六条　城市公共排水设施应当符合下列要求：
（一）排水管网完整，井（沟）盖规范、齐全、完好；
（二）排水泵站设备完好，运行正常，无污水外溢；
（三）管道保持畅通，定期维护，并及时排放污水和雨后积水；
（四）排水设施损坏的，应当及时修复。
分项义务 · 「城市公共排水设施应当符合下列要求：」
-/
def check_c30e87c6a164_16 := review .obligation 4
theorem rule_c30e87c6a164_16 (xs : List Item) :
    check_c30e87c6a164_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c30e87c6a164_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c30e87c6a164_16 (List.replicate 4 .yes) = .clear := by decide
example : check_c30e87c6a164_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_c30e87c6a164_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第十七条　城市管线建设应当符合下列要求：
（一）新建、改建、扩建城市道路、广场，实行管线入地，其附属设施设置为隐蔽方式，但按照设计施工规范不能入地或者现场不具备入地条件的除外；
（二）设置规范，标识清晰、明显，不得妨碍城市道路交通、影响城市道路整体景观；有完整的档案资料；
（三）出现脱落、断裂、损坏等，应当及时修复。
分项义务 · 「城市管线建设应当符合下列要求：」
-/
def check_c30e87c6a164_17 := review .obligation 3
theorem rule_c30e87c6a164_17 (xs : List Item) :
    check_c30e87c6a164_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c30e87c6a164_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c30e87c6a164_17 (List.replicate 3 .yes) = .clear := by decide
example : check_c30e87c6a164_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_c30e87c6a164_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第十八条　城市停车设施应当符合下列要求：
（一）在城市道路范围内划定的临时停车泊位，不得妨碍行人、车辆正常通行；
（二）停车指引标识清晰、醒目；
（三）车辆在泊位线内有序停放；
（四）不得影响公共充电设施的使用。
分项义务 · 「城市停车设施应当符合下列要求：」
-/
def check_c30e87c6a164_18 := review .obligation 4
theorem rule_c30e87c6a164_18 (xs : List Item) :
    check_c30e87c6a164_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c30e87c6a164_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c30e87c6a164_18 (List.replicate 4 .yes) = .clear := by decide
example : check_c30e87c6a164_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_c30e87c6a164_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第二十条　功能照明和景观照明设施应当符合下列要求：
（一）功能完好，节能环保；
（二）开闭时间、开启率、完好率符合相关规定；
（三）出现损坏的，应当及时修复。
分项义务 · 「功能照明和景观照明设施应当符合下列要求：」
-/
def check_c30e87c6a164_20 := review .obligation 3
theorem rule_c30e87c6a164_20 (xs : List Item) :
    check_c30e87c6a164_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c30e87c6a164_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c30e87c6a164_20 (List.replicate 3 .yes) = .clear := by decide
example : check_c30e87c6a164_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_c30e87c6a164_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第二十三条　城市的园林绿化应当符合下列要求：
（一）园林绿化工程的设计、建设符合相关规范，注重景观、生态、游憩、防灾等功能，兼顾城市区域功能和生物多样性；
（二）道路两侧的绿地、绿化隔离带布局合理，与周边环境相协调，绿地率符合国家、省和本市要求；
（三）新栽行道树按照规范的要求栽种，不得影响交通信号和路灯等设施的使用，不得妨碍道路交通安全；
（四）保持植物生长良好；绿地内出现缺株、枯死树木、杂草、垃圾的，应当及时进行补植、清理；
（五）园林绿化施工、养护作业产生的垃圾、渣土、枯枝、落叶及时清理，不得就地堆放、焚烧。
分项义务 · 「城市的园林绿化应当符合下列要求：」
-/
def check_c30e87c6a164_23 := review .obligation 5
theorem rule_c30e87c6a164_23 (xs : List Item) :
    check_c30e87c6a164_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c30e87c6a164_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c30e87c6a164_23 (List.replicate 5 .yes) = .clear := by decide
example : check_c30e87c6a164_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_c30e87c6a164_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第二十五条　建（构）筑物应当符合下列要求：
（一）县（市）区人民政府应当按照城市综合管理目标，制定建（构）筑物外立面综合整修方案，并组织实施；
（二）主要道路两侧建(构)筑物的所有权人、使用人或者管理人应当每三至五年对建(构)筑物的外立面进行清洗或者修缮一次；用于个人居住房屋外立面的清洗、修缮费用由县（市）区人民政府承担，其他建(构)筑物的清洗、修缮费用由业主承担；
（三）临街商店门面应当保持美观,
采用透视的防护设施，并与周边环境相协调；不得擅自改变原设计色调、风格；现有防护设施不符合要求的，应当逐步改造；
（四）不得擅自在外墙面开门、开窗或者改变原有门窗位置和大小；
（五）信鸽会员搭建鸽舍应当美观、整洁、牢固，符合搭建鸽舍的规范，不得妨碍居民生活。
违反前款第四、第五项规定的，城市管理、房产、建设等行政主管部门应当依法查处。
分项义务 · 「建（构）筑物应当符合下列要求：」
-/
def check_c30e87c6a164_25 := review .obligation 5
theorem rule_c30e87c6a164_25 (xs : List Item) :
    check_c30e87c6a164_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c30e87c6a164_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c30e87c6a164_25 (List.replicate 5 .yes) = .clear := by decide
example : check_c30e87c6a164_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_c30e87c6a164_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第二十六条　住宅区内不得有下列行为：
（一）侵占、损坏物业的公共部分和共用设施、设备；
（二）违反规定摆摊设点、占道经营；
（三）违反规定停放非机动车和机动车辆；
（四）擅自采摘花草，移植、砍伐树木；
（五）占用公用绿地从事种植活动或者用于其他活动；
（六）违反规定饲养犬只、家禽；
（七）乱扔垃圾或者高空抛物；
（八）其他影响住宅区环境卫生的行为。
违反前款规定的，公安机关、城市管理、房产等行政主管部门应当依法查处。
分项禁止 · 「住宅区内不得有下列行为：」
-/
def check_c30e87c6a164_26 := review .prohibition 8
theorem rule_c30e87c6a164_26 (xs : List Item) :
    check_c30e87c6a164_26 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_c30e87c6a164_26 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_c30e87c6a164_26 (List.replicate 8 .no) = .clear := by decide
example : check_c30e87c6a164_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_c30e87c6a164_26 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第二十七条　环境卫生应当符合下列要求：
（一）生活垃圾的收集、运输和处理实行分类收集、密闭运输和无害化处理；
（二）不得随意倾倒、抛洒或者堆放生活垃圾；
（三）在住宅区适当区域设置生活垃圾收集器具，保持清洁完好，并按照规定的时间运送至生活垃圾收集点；
（四）居民因装饰、维修等产生的垃圾，应当实行袋装，并投放到物业管理单位或者社区、居民委员会指定的地点，由物业管理单位或者社区、居民委员会委托具有专业运输资格的单位统一运送到临时建筑垃圾中转场所；
（五）单位和个人应当按照有关规定缴纳城市生活垃圾处理费；
（六）从事经营性生活垃圾包括餐厨垃圾收集、运输、处理的企业，应当依法向城市管理行政主管部门申请办理许可手续；
（七）工业、医疗垃圾的收集、运送、贮存、处置符合国家、省和本市的要求。
违反前款第一至第六项规定的，城市管理行政主管部门应当依法查处；违反前款第七项规定的，环境保护行政主管部门应当依法查处。
分项义务 · 「环境卫生应当符合下列要求：」
-/
def check_c30e87c6a164_27 := review .obligation 7
theorem rule_c30e87c6a164_27 (xs : List Item) :
    check_c30e87c6a164_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c30e87c6a164_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c30e87c6a164_27 (List.replicate 7 .yes) = .clear := by decide
example : check_c30e87c6a164_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_c30e87c6a164_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第三十七条　县（市）区人民政府在不影响城市交通、环境卫生和居民生活的前提下，按照市城市管理行政主管部门制定的有关规范，可以划定临时设摊经营区域，报市城市管理行政主管部门备案。
进入临时设摊经营区域摆设摊点的经营者应当符合下列要求：
（一）按照规定的地点、范围、时间经营；
（二）按照规定配备经营设施和卫生设施，保持整洁完好、摆放有序；
（三）按照规定处理废弃物和污水，保持地面清洁；
（四）不得使用音响器材招揽生意；
（五）使用电、燃气等清洁能源，不得使用炭火等易产生油烟的方式进行烧烤。
违反本条第二款规定的，城市管理行政主管部门应当依法查处；使用炭火烧烤的，没收其经营工具。
分项义务 · 「进入临时设摊经营区域摆设摊点的经营者应当符合下列要求：」
-/
def check_c30e87c6a164_37 := review .obligation 5
theorem rule_c30e87c6a164_37 (xs : List Item) :
    check_c30e87c6a164_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c30e87c6a164_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c30e87c6a164_37 (List.replicate 5 .yes) = .clear := by decide
example : check_c30e87c6a164_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_c30e87c6a164_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第三十八条　县（市）区人民政府在不影响城市交通、环境卫生和居民生活的前提下，可以划定一定的区域，供市民进行健身活动。
市民进行广场舞等健身活动应当符合下列要求：
（一）保持活动场所及周边环境卫生整洁；
（二）有音乐伴奏活动的，应当控制活动时段和音量，不得影响居民生活。
违反本条第二款第一项规定的，城市管理行政主管部门应当依法查处；违反第二项规定的，公安机关应当依法查处。
分项义务 · 「市民进行广场舞等健身活动应当符合下列要求：」
-/
def check_c30e87c6a164_38 := review .obligation 2
theorem rule_c30e87c6a164_38 (xs : List Item) :
    check_c30e87c6a164_38 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_c30e87c6a164_38 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_c30e87c6a164_38 (List.replicate 2 .yes) = .clear := by decide
example : check_c30e87c6a164_38 (List.replicate 2 .unknown) = .pending := by decide
example : check_c30e87c6a164_38 (List.replicate 1 .no) = .wrongCount := by decide

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文
第四十一条　街道办事处或者物业服务企业应当在公众集中区域或者居民居住区域设置统一的公开信息张贴栏，并负责日常维护和保洁。
在公共场所散发、张贴、悬挂宣传品的，应当符合下列要求：
（一）内容健康、文字规范，保持完好、美观，摆放安全；
（二）不得设置过街横条幅；
（三）不得在城市建（构）筑物和其他设施以及树木上涂写、刻画；
（四）不得影响城市交通、环境卫生和市容市貌。
违反本条规定涉及办理假证、伪造发票等违法行为的，公安机关、税务部门应当依法查处。
分项义务 · 「在公共场所散发、张贴、悬挂宣传品的，应当符合下列要求：」
-/
def check_c30e87c6a164_41 := review .obligation 4
theorem rule_c30e87c6a164_41 (xs : List Item) :
    check_c30e87c6a164_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c30e87c6a164_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c30e87c6a164_41 (List.replicate 4 .yes) = .clear := by decide
example : check_c30e87c6a164_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_c30e87c6a164_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文
第二条　本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内城市绿化的规划、建设、保护和管理。」
-/
def domain_b01603cd0151_2 : Domain := ⟨"安徽省", "合肥市", "城市绿化的规划、建设、保护和管理", false⟩
def check_b01603cd0151_2 := route domain_b01603cd0151_2
theorem rule_b01603cd0151_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b01603cd0151_2 p c fact other = .included ↔ territory domain_b01603cd0151_2 p c ∧
    fact domain_b01603cd0151_2.subject = .yes ∧ (domain_b01603cd0151_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b01603cd0151_2 p c fact other
example : check_b01603cd0151_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_b01603cd0151_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b01603cd0151_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第二条　本条例适用于本市行政区域内城市轨道交通的规划、建设、运营、综合开发、设施保护以及相关监督管理活动。
本条例所称城市轨道交通，是指地铁等采用专用轨道导向运行的城市公共客运系统。
地域和事项 · 「本条例适用于本市行政区域内城市轨道交通的规划、建设、运营、综合开发、设施保护以及相关监督管理活动。」
-/
def domain_e1d4b77b5a38_2 : Domain := ⟨"安徽省", "合肥市", "城市轨道交通的规划、建设、运营、综合开发、设施保护以及相关监督管理活动", false⟩
def check_e1d4b77b5a38_2 := route domain_e1d4b77b5a38_2
theorem rule_e1d4b77b5a38_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e1d4b77b5a38_2 p c fact other = .included ↔ territory domain_e1d4b77b5a38_2 p c ∧
    fact domain_e1d4b77b5a38_2.subject = .yes ∧ (domain_e1d4b77b5a38_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e1d4b77b5a38_2 p c fact other
example : check_e1d4b77b5a38_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_e1d4b77b5a38_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e1d4b77b5a38_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第三十一条　乘客应当遵守下列规定：
（一）购票或者持有效凭证乘车；
（二）接受必要的安全检查；
（三）越站乘车的，应当在出站前主动补交超过部分的票款；
（四）持单程车票出站时应当交还车票。
现役军人免费乘车。符合有关规定条件的老年人、儿童、中小学生和残疾人等可以按照规定享受优惠乘车待遇。
乘客不得冒用他人优惠乘车凭证乘车。
乘客不得持伪造、变造的乘车凭证乘车。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_e1d4b77b5a38_31 := review .obligation 4
theorem rule_e1d4b77b5a38_31 (xs : List Item) :
    check_e1d4b77b5a38_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e1d4b77b5a38_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e1d4b77b5a38_31 (List.replicate 4 .yes) = .clear := by decide
example : check_e1d4b77b5a38_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_e1d4b77b5a38_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文
第三十六条　在车站、列车车厢和城市轨道交通设施内，禁止下列行为：
（一）在车厢内进食，婴儿、特殊疾病病人进食除外；
（二）点燃明火、吸烟、随地吐痰、便溺，乱扔各种废弃物；
（三）拉客、乞讨、表演、拾荒、兜售或者散发物品、广告、宣传品等；
（四）携带宠物、畜禽等活体动物或者有严重异味、易污易损、易伤害他人的物品；
（五）躺卧、多占、踩踏座位，追逐打闹，使用电子设备时外放声音；
（六）使用滑板、滑轮鞋、平衡车、独轮车、自行车、电动车等代步工具，符合规定的残疾人代步车除外；
（七）擅自涂写、刻画、张贴或者悬挂宣传品；
（八）损坏消防、灯箱、多媒体屏、墙贴、玻璃贴、看板等设施；
（九）制作、传播违反社会公德、扰乱运营秩序的视频、图片等；
（十）进行封建迷信活动；
（十一）进行非法宗教活动；
（十二）其他影响城市轨道交通运营秩序、设施和环境卫生的行为。
分项禁止 · 「在车站、列车车厢和城市轨道交通设施内，禁止下列行为：」
-/
def check_e1d4b77b5a38_36 := review .prohibition 12
theorem rule_e1d4b77b5a38_36 (xs : List Item) :
    check_e1d4b77b5a38_36 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_e1d4b77b5a38_36 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_e1d4b77b5a38_36 (List.replicate 12 .no) = .clear := by decide
example : check_e1d4b77b5a38_36 (List.replicate 12 .unknown) = .pending := by decide
example : check_e1d4b77b5a38_36 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文
第二条　本条例适用于本市行政区域内城市集中供热的规划、建设、经营、使用及其监督管理活动。
本条例所称集中供热，是指利用热电联产、区域锅炉、工业余热、地热、分布式能源等集中热源所产生的热水、蒸汽，通过管网向用户有偿提供生产和生活用热或者用冷的行为。
地域和事项 · 「本条例适用于本市行政区域内城市集中供热的规划、建设、经营、使用及其监督管理活动。」
-/
def domain_ee7cbd50941c_2 : Domain := ⟨"安徽省", "合肥市", "城市集中供热的规划、建设、经营、使用及其监督管理活动", false⟩
def check_ee7cbd50941c_2 := route domain_ee7cbd50941c_2
theorem rule_ee7cbd50941c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee7cbd50941c_2 p c fact other = .included ↔ territory domain_ee7cbd50941c_2 p c ∧
    fact domain_ee7cbd50941c_2.subject = .yes ∧ (domain_ee7cbd50941c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee7cbd50941c_2 p c fact other
example : check_ee7cbd50941c_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_ee7cbd50941c_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee7cbd50941c_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文
第二十条　热源企业应当遵守下列规定：
（一）向供热企业提供符合合同约定的热水、蒸汽等介质，并及时提供热源参数；
（二）按照规定安装必要的计量仪表、监测系统，定期维护和检修；
（三）发生生产故障影响供热时，及时组织抢修，同时采取保护供热管网的措施，并立即通知供热企业；
（四）法律、法规的其他规定。
分项义务 · 「热源企业应当遵守下列规定：」
-/
def check_ee7cbd50941c_20 := review .obligation 4
theorem rule_ee7cbd50941c_20 (xs : List Item) :
    check_ee7cbd50941c_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ee7cbd50941c_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ee7cbd50941c_20 (List.replicate 4 .yes) = .clear := by decide
example : check_ee7cbd50941c_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_ee7cbd50941c_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文
第二十一条　供热企业应当遵守下列规定：
（一）按照规定和约定向用户供热；
（二）定期对供热设施维护检修，建立和保存供热设施档案；
（三）建立供热管线信息系统，并定期向城乡建设行政主管部门报送符合统一技术标准的供热管线信息；
（四）及时处理用户反映的相关情况和投诉；
（五）因重大设备事故不能正常供热时，立即组织抢修，报告市城乡建设行政主管部门，并及时通知受到影响的用户；
（六）法律、法规的其他规定。
分项义务 · 「供热企业应当遵守下列规定：」
-/
def check_ee7cbd50941c_21 := review .obligation 6
theorem rule_ee7cbd50941c_21 (xs : List Item) :
    check_ee7cbd50941c_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ee7cbd50941c_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ee7cbd50941c_21 (List.replicate 6 .yes) = .clear := by decide
example : check_ee7cbd50941c_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_ee7cbd50941c_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文
第二条　本条例适用于本市行政区域内基本农田的保护工作。
地域和事项 · 「本条例适用于本市行政区域内基本农田的保护工作。」
-/
def domain_3f953737490f_2 : Domain := ⟨"安徽省", "合肥市", "基本农田的保护工作", false⟩
def check_3f953737490f_2 := route domain_3f953737490f_2
theorem rule_3f953737490f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f953737490f_2 p c fact other = .included ↔ territory domain_3f953737490f_2 p c ∧
    fact domain_3f953737490f_2.subject = .yes ∧ (domain_3f953737490f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f953737490f_2 p c fact other
example : check_3f953737490f_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_3f953737490f_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f953737490f_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文
第二十九条　上一级人民政府应当与下一级人民政府签订基本农田保护责任书；乡（镇）人民政府应当根据与县级人民政府签订的基本农田保护责任书的要求，与农村集体经济组织或者村民委员会签订基本农田保护责任书。
基本农田保护责任书应当包括下列内容：
（一）基本农田的范围、面积、地块；
（二）基本农田的地力等级；
（三）保护措施；
（四）当事人的权利与义务；
（五）奖励与处罚。
分项义务 · 「基本农田保护责任书应当包括下列内容：」
-/
def check_3f953737490f_29 := review .obligation 5
theorem rule_3f953737490f_29 (xs : List Item) :
    check_3f953737490f_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3f953737490f_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3f953737490f_29 (List.replicate 5 .yes) = .clear := by decide
example : check_3f953737490f_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_3f953737490f_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文
第二条　本条例适用于本市行政区域内大气污染的防治。
地域和事项 · 「本条例适用于本市行政区域内大气污染的防治。」
-/
def domain_efcd18cdaea5_2 : Domain := ⟨"安徽省", "合肥市", "大气污染的防治", false⟩
def check_efcd18cdaea5_2 := route domain_efcd18cdaea5_2
theorem rule_efcd18cdaea5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efcd18cdaea5_2 p c fact other = .included ↔ territory domain_efcd18cdaea5_2 p c ∧
    fact domain_efcd18cdaea5_2.subject = .yes ∧ (domain_efcd18cdaea5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efcd18cdaea5_2 p c fact other
example : check_efcd18cdaea5_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_efcd18cdaea5_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efcd18cdaea5_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文
第二条　本条例适用于本市行政区域内居家养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务及其监督管理工作。」
-/
def domain_de787ca0874e_2 : Domain := ⟨"安徽省", "合肥市", "居家养老服务及其监督管理工作", false⟩
def check_de787ca0874e_2 := route domain_de787ca0874e_2
theorem rule_de787ca0874e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de787ca0874e_2 p c fact other = .included ↔ territory domain_de787ca0874e_2 p c ∧
    fact domain_de787ca0874e_2.subject = .yes ∧ (domain_de787ca0874e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de787ca0874e_2 p c fact other
example : check_de787ca0874e_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_de787ca0874e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de787ca0874e_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文
第六十一条　市容和环境卫生行政执法人员不得有下列行为：
（一）不按照法定程序进行行政执法；
（二）收缴罚款不出具专用收据；
（三）打骂、侮辱当事人；
（四）故意损坏、擅自处理或者侵占当事人物品；
（五）其他违法行为。
违反前款规定的，依法予以处分。
分项禁止 · 「市容和环境卫生行政执法人员不得有下列行为：」
-/
def check_de04d8fbddfd_61 := review .prohibition 5
theorem rule_de04d8fbddfd_61 (xs : List Item) :
    check_de04d8fbddfd_61 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_de04d8fbddfd_61 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_de04d8fbddfd_61 (List.replicate 5 .no) = .clear := by decide
example : check_de04d8fbddfd_61 (List.replicate 5 .unknown) = .pending := by decide
example : check_de04d8fbddfd_61 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文
第二十六条　经批准临时占用或挖掘城市道路、桥涵的施工单位和个人，应当遵守下列规定：
（一）施工现场应当悬挂占用、挖掘城市道路许可证；
（二）严格按照规划许可证指定的位置、深度、用途和批准的时限占用或挖掘；
（三）临时占用的市政设施范围内不得搭盖永久性的建（构）筑物；
（四）占用、挖掘现场应当设置明显标志和采取安全措施；
（五）需临时封闭交通的，应当报经公安交通管理部门批准，并提前公告；
（六）工程竣工后应及时清理现场，恢复设施原状。
分项义务 · 「经批准临时占用或挖掘城市道路、桥涵的施工单位和个人，应当遵守下列规定：」
-/
def check_bf2c6b460b4e_26 := review .obligation 6
theorem rule_bf2c6b460b4e_26 (xs : List Item) :
    check_bf2c6b460b4e_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bf2c6b460b4e_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bf2c6b460b4e_26 (List.replicate 6 .yes) = .clear := by decide
example : check_bf2c6b460b4e_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_bf2c6b460b4e_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文
第八条　担任科级领导职务的公务员有下列情形之一的，应当进行跨部门转任：
（一）在同一部门担任同一层级领导职务满八年的；
（二）在同一部门连续担任正副科级领导职务满十年的。
科级及科级以下非领导职务公务员在同一部门工作满十二年的，应当进行跨部门转任。
列举情形之一 · 「担任科级领导职务的公务员有下列情形之一的，应当进行跨部门转任：」
-/
def check_0f53aeecd945_8 := review .alternative 2
theorem rule_0f53aeecd945_8 (xs : List Item) :
    check_0f53aeecd945_8 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_0f53aeecd945_8 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_0f53aeecd945_8 (List.replicate 2 .no) = .clear := by decide
example : check_0f53aeecd945_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_0f53aeecd945_8 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文
第九条　担任科级领导职务的公务员有下列情形之一的，应当进行部门内转任或者系统内转任：
（一）在同一内设机构担任同一岗位领导职务满五年的；
（二）在同一内设机构连续担任正副科级领导职务满七年的。
科级及科级以下非领导职务公务员在同一部门同一岗位工作满五年的，应当进行部门内转任或者系统内转任。
列举情形之一 · 「担任科级领导职务的公务员有下列情形之一的，应当进行部门内转任或者系统内转任：」
-/
def check_0f53aeecd945_9 := review .alternative 2
theorem rule_0f53aeecd945_9 (xs : List Item) :
    check_0f53aeecd945_9 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_0f53aeecd945_9 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_0f53aeecd945_9 (List.replicate 2 .no) = .clear := by decide
example : check_0f53aeecd945_9 (List.replicate 2 .unknown) = .pending := by decide
example : check_0f53aeecd945_9 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第二条　本条例适用于本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
地域和事项 · 「本条例适用于本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理。」
-/
def domain_5a8f058c4f93_2 : Domain := ⟨"安徽省", "合肥市", "建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理", false⟩
def check_5a8f058c4f93_2 := route domain_5a8f058c4f93_2
theorem rule_5a8f058c4f93_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a8f058c4f93_2 p c fact other = .included ↔ territory domain_5a8f058c4f93_2 p c ∧
    fact domain_5a8f058c4f93_2.subject = .yes ∧ (domain_5a8f058c4f93_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a8f058c4f93_2 p c fact other
example : check_5a8f058c4f93_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_5a8f058c4f93_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a8f058c4f93_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第十五条　装修垃圾管理责任人应当履行下列义务：
（一）设置装修垃圾堆放场所，确因客观条件无法设置的，报请乡镇人民政府、街道办事处指定；
（二）保持装修垃圾堆放场所周边环境整洁；
（三）制定装修垃圾投放规范，明确投放时间、监督投诉方式等内容；
（四）委托符合规定的运输单位清运装修垃圾，并向县（市）区城市管理主管部门报送有关信息；
（五）劝阻、制止未按照规定投放、运输装修垃圾的行为，制止无效的，及时向有关部门报告；
（六）法律、法规规定的其他义务。
分项义务 · 「装修垃圾管理责任人应当履行下列义务：」
-/
def check_5a8f058c4f93_15 := review .obligation 6
theorem rule_5a8f058c4f93_15 (xs : List Item) :
    check_5a8f058c4f93_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5a8f058c4f93_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5a8f058c4f93_15 (List.replicate 6 .yes) = .clear := by decide
example : check_5a8f058c4f93_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_5a8f058c4f93_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第二十条　建筑垃圾运输单位及其车辆驾驶员运输建筑垃圾，应当遵守下列规定：
（一）分类装载、倾倒，实行密闭化运输，不得泄漏、散落；
（二）按照核定的时间、线路以及规定速度行驶；
（三）车辆冲洗干净后方可上路行驶；
（四）不得故意关闭、损坏、干扰车辆行驶及装载记录、卫星定位装置，保持相关装置正常使用；
（五）法律、法规的其他规定。
分项义务 · 「建筑垃圾运输单位及其车辆驾驶员运输建筑垃圾，应当遵守下列规定：」
-/
def check_5a8f058c4f93_20 := review .obligation 5
theorem rule_5a8f058c4f93_20 (xs : List Item) :
    check_5a8f058c4f93_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5a8f058c4f93_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5a8f058c4f93_20 (List.replicate 5 .yes) = .clear := by decide
example : check_5a8f058c4f93_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_5a8f058c4f93_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文
第二十五条　建筑垃圾利用、处置场所的经营管理单位应当遵守下列规定：
（一）接收、利用、处置的建筑垃圾种类和数量符合建筑垃圾处置核准文件；
（二）有符合规定的围挡和经过硬化处理的出入口道路，出入口位置配备车辆冲洗设施，保持场区以及周边环境整洁；
（三）按照规定在出入口设置并使用视频监控系统；
（四）按照规定处理资源化利用后的残余物；
（五）落实环境保护和安全生产主体责任，开展安全风险管控和隐患排查治理，定期组织应急处置演练；
（六）法律、法规的其他规定。
分项义务 · 「建筑垃圾利用、处置场所的经营管理单位应当遵守下列规定：」
-/
def check_5a8f058c4f93_25 := review .obligation 6
theorem rule_5a8f058c4f93_25 (xs : List Item) :
    check_5a8f058c4f93_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5a8f058c4f93_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5a8f058c4f93_25 (List.replicate 6 .yes) = .clear := by decide
example : check_5a8f058c4f93_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_5a8f058c4f93_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文
第十一条　志愿者应当履行下列义务：
（一）遵守法律、法规，以及志愿服务组织的章程和制度；
（二）参加志愿服务组织的教育和培训，接受志愿服务组织的指导和安排，履行志愿服务承诺，完成志愿服务工作；
（三）尊重志愿服务对象的意愿和人格、隐私等权利，不得泄露在参加志愿服务过程中获悉的个人隐私、商业秘密和其他依法受保护的信息，不得损害志愿服务对象的合法权益；
（四）因故不能继续从事志愿服务活动时，应当提前告知志愿服务组织；
（五）不得向志愿服务对象收取、变相收取报酬、财物或者牟取其他利益；
（六）不得利用志愿者身份从事与志愿服务活动要求不符的行为；
（七）维护志愿服务组织和志愿者的声誉和形象；
（八）其他应当履行的义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_badc40058ed6_11 := review .obligation 8
theorem rule_badc40058ed6_11 (xs : List Item) :
    check_badc40058ed6_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_badc40058ed6_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_badc40058ed6_11 (List.replicate 8 .yes) = .clear := by decide
example : check_badc40058ed6_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_badc40058ed6_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文
第二十二条　志愿服务组织与志愿者、志愿服务组织与志愿服务对象之间签订的志愿服务协议，应当包括下列内容：
（一）双方姓名、身份证号码或者单位名称和地址；
（二）志愿服务的内容、时间、地点和方式；
（三）双方的权利、义务；
（四）风险以及保障措施；
（五）协议的变更和解除；
（六）争议解决方式；
（七）其他需要协议的事项。
分项义务 · 「志愿服务组织与志愿者、志愿服务组织与志愿服务对象之间签订的志愿服务协议，应当包括下列内容：」
-/
def check_badc40058ed6_22 := review .obligation 7
theorem rule_badc40058ed6_22 (xs : List Item) :
    check_badc40058ed6_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_badc40058ed6_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_badc40058ed6_22 (List.replicate 7 .yes) = .clear := by decide
example : check_badc40058ed6_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_badc40058ed6_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文
第二条　本条例适用于本市行政区域内技术经理人的培育发展活动。
本条例所称技术经理人，是指在科技成果转移、转化和产业化过程中，从事成果挖掘、培育、孵化、熟化、评价、推广、交易并提供金融、法律、知识产权等相关服务的专业人员。
地域和事项 · 「本条例适用于本市行政区域内技术经理人的培育发展活动。」
-/
def domain_efe234ed0d7d_2 : Domain := ⟨"安徽省", "合肥市", "技术经理人的培育发展活动", false⟩
def check_efe234ed0d7d_2 := route domain_efe234ed0d7d_2
theorem rule_efe234ed0d7d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efe234ed0d7d_2 p c fact other = .included ↔ territory domain_efe234ed0d7d_2 p c ∧
    fact domain_efe234ed0d7d_2.subject = .yes ∧ (domain_efe234ed0d7d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efe234ed0d7d_2 p c fact other
example : check_efe234ed0d7d_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_efe234ed0d7d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efe234ed0d7d_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文
第二条　本条例适用于本市行政区域内的文明行为规范及其促进工作。
本条例所称文明行为，是指遵守宪法、法律、法规以及文明公约规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为规范及其促进工作。」
-/
def domain_78a127bf9176_2 : Domain := ⟨"安徽省", "合肥市", "的文明行为规范及其促进工作", false⟩
def check_78a127bf9176_2 := route domain_78a127bf9176_2
theorem rule_78a127bf9176_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78a127bf9176_2 p c fact other = .included ↔ territory domain_78a127bf9176_2 p c ∧
    fact domain_78a127bf9176_2.subject = .yes ∧ (domain_78a127bf9176_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_78a127bf9176_2 p c fact other
example : check_78a127bf9176_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_78a127bf9176_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78a127bf9176_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文
第二条　本办法适用于本市行政区域内文物保护、利用和管理等活动。
地域和事项 · 「本办法适用于本市行政区域内文物保护、利用和管理等活动。」
-/
def domain_c88ce677dfa7_2 : Domain := ⟨"安徽省", "合肥市", "文物保护、利用和管理等活动", false⟩
def check_c88ce677dfa7_2 := route domain_c88ce677dfa7_2
theorem rule_c88ce677dfa7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c88ce677dfa7_2 p c fact other = .included ↔ territory domain_c88ce677dfa7_2 p c ∧
    fact domain_c88ce677dfa7_2.subject = .yes ∧ (domain_c88ce677dfa7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c88ce677dfa7_2 p c fact other
example : check_c88ce677dfa7_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_c88ce677dfa7_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c88ce677dfa7_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文
第二条　本条例适用于本市行政区域内智能网联汽车以及功能型无人车的道路测试和示范应用及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内智能网联汽车以及功能型无人车的道路测试和示范应用及其监督管理活动。」
-/
def domain_58d4255729b2_2 : Domain := ⟨"安徽省", "合肥市", "智能网联汽车以及功能型无人车的道路测试和示范应用及其监督管理活动", false⟩
def check_58d4255729b2_2 := route domain_58d4255729b2_2
theorem rule_58d4255729b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58d4255729b2_2 p c fact other = .included ↔ territory domain_58d4255729b2_2 p c ∧
    fact domain_58d4255729b2_2.subject = .yes ∧ (domain_58d4255729b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58d4255729b2_2 p c fact other
example : check_58d4255729b2_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_58d4255729b2_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58d4255729b2_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文
第二条　本条例适用于本市行政区域内配套建设、独立建设的机动车公共停车场以及路内停车泊位的规划、建设及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内配套建设、独立建设的机动车公共停车场以及路内停车泊位的规划、建设及其监督管理活动。」
-/
def domain_f48c7f0b6012_2 : Domain := ⟨"安徽省", "合肥市", "配套建设、独立建设的机动车公共停车场以及路内停车泊位的规划、建设及其监督管理活动", false⟩
def check_f48c7f0b6012_2 := route domain_f48c7f0b6012_2
theorem rule_f48c7f0b6012_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f48c7f0b6012_2 p c fact other = .included ↔ territory domain_f48c7f0b6012_2 p c ∧
    fact domain_f48c7f0b6012_2.subject = .yes ∧ (domain_f48c7f0b6012_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f48c7f0b6012_2 p c fact other
example : check_f48c7f0b6012_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_f48c7f0b6012_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f48c7f0b6012_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文
第二条　本条例适用于本市行政区域内机动车和非道路移动机械排放大气污染物的防治。
地域和事项 · 「本条例适用于本市行政区域内机动车和非道路移动机械排放大气污染物的防治。」
-/
def domain_9fa3009e1518_2 : Domain := ⟨"安徽省", "合肥市", "机动车和非道路移动机械排放大气污染物的防治", false⟩
def check_9fa3009e1518_2 := route domain_9fa3009e1518_2
theorem rule_9fa3009e1518_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9fa3009e1518_2 p c fact other = .included ↔ territory domain_9fa3009e1518_2 p c ∧
    fact domain_9fa3009e1518_2.subject = .yes ∧ (domain_9fa3009e1518_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9fa3009e1518_2 p c fact other
example : check_9fa3009e1518_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_9fa3009e1518_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9fa3009e1518_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文
第二十一条　机动车排放检验机构应当遵守下列规定：
（一）依法通过计量认证；
（二）使用经依法检定合格的机动车排放检验设备，配备符合规定的专业检验技术人员；
（三）保证监控设备的正常、有效运转，不得遮挡或者擅自调整监控设备位置，不得损坏或者删除视频录像资料；
（四）按照国家制定的规范进行排放检验，并与生态环境行政主管部门联网，实现检验数据实时共享；
（五）检验机构及其负责人对检验数据的真实性和准确性负责；
（六）检测的结果应当告知用户；
（七）建立机动车排放检验档案，按照规定对排放检验的信息数据进行保存；
（八）法律、法规规定的其他事项。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_9fa3009e1518_21 := review .obligation 8
theorem rule_9fa3009e1518_21 (xs : List Item) :
    check_9fa3009e1518_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9fa3009e1518_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9fa3009e1518_21 (List.replicate 8 .yes) = .clear := by decide
example : check_9fa3009e1518_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_9fa3009e1518_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文
第二条　本条例适用于本市行政区域内国家、集体、其他组织和个人兴建的水工程及附属设施的建设、利用、保护和管理。
地域和事项 · 「本条例适用于本市行政区域内国家、集体、其他组织和个人兴建的水工程及附属设施的建设、利用、保护和管理。」
-/
def domain_5f508ca6ec35_2 : Domain := ⟨"安徽省", "合肥市", "国家、集体、其他组织和个人兴建的水工程及附属设施的建设、利用、保护和管理", false⟩
def check_5f508ca6ec35_2 := route domain_5f508ca6ec35_2
theorem rule_5f508ca6ec35_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f508ca6ec35_2 p c fact other = .included ↔ territory domain_5f508ca6ec35_2 p c ∧
    fact domain_5f508ca6ec35_2.subject = .yes ∧ (domain_5f508ca6ec35_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f508ca6ec35_2 p c fact other
example : check_5f508ca6ec35_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_5f508ca6ec35_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f508ca6ec35_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文
第二条　本条例适用于本市行政区域内河流、湖泊、水库、池塘、渠道、湿地等地表水体和地下水体的水环境保护。
地域和事项 · 「本条例适用于本市行政区域内河流、湖泊、水库、池塘、渠道、湿地等地表水体和地下水体的水环境保护。」
-/
def domain_9dc5c5065217_2 : Domain := ⟨"安徽省", "合肥市", "河流、湖泊、水库、池塘、渠道、湿地等地表水体和地下水体的水环境保护", false⟩
def check_9dc5c5065217_2 := route domain_9dc5c5065217_2
theorem rule_9dc5c5065217_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9dc5c5065217_2 p c fact other = .included ↔ territory domain_9dc5c5065217_2 p c ∧
    fact domain_9dc5c5065217_2.subject = .yes ∧ (domain_9dc5c5065217_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9dc5c5065217_2 p c fact other
example : check_9dc5c5065217_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_9dc5c5065217_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9dc5c5065217_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文
第二条　本办法适用于本市行政区域内水资源的开发、利用、节约、保护、管理和水害的防治。
本办法所称水资源，包括地表水和地下水。
地域和事项 · 「本办法适用于本市行政区域内水资源的开发、利用、节约、保护、管理和水害的防治。」
-/
def domain_c6737056e579_2 : Domain := ⟨"安徽省", "合肥市", "水资源的开发、利用、节约、保护、管理和水害的防治", false⟩
def check_c6737056e579_2 := route domain_c6737056e579_2
theorem rule_c6737056e579_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6737056e579_2 p c fact other = .included ↔ territory domain_c6737056e579_2 p c ∧
    fact domain_c6737056e579_2.subject = .yes ∧ (domain_c6737056e579_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6737056e579_2 p c fact other
example : check_c6737056e579_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_c6737056e579_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6737056e579_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文
第二条　本条例适用于本市行政区域内河道的规划、整治、保护和利用及其监督管理活动。
本条例所称河道，包括河流、湖泊、人工水道、沟渠、行洪区、蓄洪区、滞洪区。
地域和事项 · 「本条例适用于本市行政区域内河道的规划、整治、保护和利用及其监督管理活动。」
-/
def domain_537a7c9d3a5a_2 : Domain := ⟨"安徽省", "合肥市", "河道的规划、整治、保护和利用及其监督管理活动", false⟩
def check_537a7c9d3a5a_2 := route domain_537a7c9d3a5a_2
theorem rule_537a7c9d3a5a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_537a7c9d3a5a_2 p c fact other = .included ↔ territory domain_537a7c9d3a5a_2 p c ∧
    fact domain_537a7c9d3a5a_2.subject = .yes ∧ (domain_537a7c9d3a5a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_537a7c9d3a5a_2 p c fact other
example : check_537a7c9d3a5a_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_537a7c9d3a5a_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_537a7c9d3a5a_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文
第十八条　在河道管理范围内，禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）种植阻碍行洪的高杆农作物、芦苇、杞柳、荻柴和树木，堤防防护林除外；
（三）设置拦河渔具；
（四）堆放、倾倒、掩埋、排放污染水体的物体；
（五）在河道内清洗装贮过油类或者有毒污染物的车辆和容器；
（六）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（七）在堤防和护堤地放牧、打井、挖窖、葬坟、晒粮；
（八）在堤防和护堤地建房、开渠、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（九）损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施；
（十）非管理人员操作河道上的涵闸闸门；
（十一）法律、法规禁止的其他行为。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_537a7c9d3a5a_18 := review .prohibition 11
theorem rule_537a7c9d3a5a_18 (xs : List Item) :
    check_537a7c9d3a5a_18 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_537a7c9d3a5a_18 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_537a7c9d3a5a_18 (List.replicate 11 .no) = .clear := by decide
example : check_537a7c9d3a5a_18 (List.replicate 11 .unknown) = .pending := by decide
example : check_537a7c9d3a5a_18 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文
第二条　本条例适用于本市行政区域内的防火、灭火等消防工作和相关应急救援工作。
地域和事项 · 「本条例适用于本市行政区域内的防火、灭火等消防工作和相关应急救援工作。」
-/
def domain_d236f17a97c9_2 : Domain := ⟨"安徽省", "合肥市", "的防火、灭火等消防工作和相关应急救援工作", false⟩
def check_d236f17a97c9_2 := route domain_d236f17a97c9_2
theorem rule_d236f17a97c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d236f17a97c9_2 p c fact other = .included ↔ territory domain_d236f17a97c9_2 p c ∧
    fact domain_d236f17a97c9_2.subject = .yes ∧ (domain_d236f17a97c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d236f17a97c9_2 p c fact other
example : check_d236f17a97c9_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_d236f17a97c9_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d236f17a97c9_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
原文
第十二条　在允许燃放烟花爆竹时间、区域，燃放烟花爆竹应当遵守下列规定：
（一）不得在建筑物、构筑物内燃放或者从阳台、窗户向外抛掷燃放烟花爆竹；
（二）不得向烟花爆竹零售网点、行人、车辆、建筑物、构筑物、在建工地、树木、河道、公共绿地、窨井等投掷燃放烟花爆竹；
（三）不得影响道路交通安全；
（四）不得采用其他危害公共安全和公民人身、财产安全的方式燃放。
分项义务 · 「在允许燃放烟花爆竹时间、区域，燃放烟花爆竹应当遵守下列规定：」
-/
def check_4538fa36d0d2_12 := review .obligation 4
theorem rule_4538fa36d0d2_12 (xs : List Item) :
    check_4538fa36d0d2_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4538fa36d0d2_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4538fa36d0d2_12 (List.replicate 4 .yes) = .clear := by decide
example : check_4538fa36d0d2_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_4538fa36d0d2_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文
第二条　本条例适用于本市行政区域内的献血及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内的献血及其相关管理活动。」
-/
def domain_4563cd8632d4_2 : Domain := ⟨"安徽省", "合肥市", "的献血及其相关管理活动", false⟩
def check_4563cd8632d4_2 := route domain_4563cd8632d4_2
theorem rule_4563cd8632d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4563cd8632d4_2 p c fact other = .included ↔ territory domain_4563cd8632d4_2 p c ∧
    fact domain_4563cd8632d4_2.subject = .yes ∧ (domain_4563cd8632d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4563cd8632d4_2 p c fact other
example : check_4563cd8632d4_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_4563cd8632d4_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4563cd8632d4_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文
第二条　本条例适用于本市行政区域内知识产权保护、促进及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内知识产权保护、促进及其相关活动。」
-/
def domain_f5d3abf38a96_2 : Domain := ⟨"安徽省", "合肥市", "知识产权保护、促进及其相关活动", false⟩
def check_f5d3abf38a96_2 := route domain_f5d3abf38a96_2
theorem rule_f5d3abf38a96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5d3abf38a96_2 p c fact other = .included ↔ territory domain_f5d3abf38a96_2 p c ∧
    fact domain_f5d3abf38a96_2.subject = .yes ∧ (domain_f5d3abf38a96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5d3abf38a96_2 p c fact other
example : check_f5d3abf38a96_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_f5d3abf38a96_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5d3abf38a96_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文
第六条　市、县（市）区科学技术协会应当依法组织开展群众性、社会性、经常性的科普活动，履行下列职责：
（一）协助编制并组织实施科普工作规划和实施方案；
（二）组织、协调、指导公民科学素质调查和科普工作评估；
（三）指导、协调有关单位和个人开展科普活动；
（四）组织科普资源普查，建立科普资源共享信息平台；
（五）推动科普人才队伍建设，组织、协调、指导开展业务培训；
（六）指导科普志愿者开展科普志愿服务；
（七）推动科普合作与交流；
（八）组织评选优秀科普作品、科普产品、科普平台；
（九）负责科普基地、科普示范点的培育、认定、管理和评估；
（十）开展针对社会重大事件、公众关注热点的专题科普活动；
（十一）依法开展其他科普工作。
分项义务 · 「市、县（市）区科学技术协会应当依法组织开展群众性、社会性、经常性的科普活动，履行下列职责：」
-/
def check_b98b59b26b32_6 := review .obligation 11
theorem rule_b98b59b26b32_6 (xs : List Item) :
    check_b98b59b26b32_6 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_b98b59b26b32_6 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_b98b59b26b32_6 (List.replicate 11 .yes) = .clear := by decide
example : check_b98b59b26b32_6 (List.replicate 11 .unknown) = .pending := by decide
example : check_b98b59b26b32_6 (List.replicate 10 .no) = .wrongCount := by decide

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文
第二条　本条例适用于本市行政区域内的科技创新活动。
地域和事项 · 「本条例适用于本市行政区域内的科技创新活动。」
-/
def domain_9f4cb42d018c_2 : Domain := ⟨"安徽省", "合肥市", "的科技创新活动", false⟩
def check_9f4cb42d018c_2 := route domain_9f4cb42d018c_2
theorem rule_9f4cb42d018c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9f4cb42d018c_2 p c fact other = .included ↔ territory domain_9f4cb42d018c_2 p c ∧
    fact domain_9f4cb42d018c_2.subject = .yes ∧ (domain_9f4cb42d018c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9f4cb42d018c_2 p c fact other
example : check_9f4cb42d018c_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_9f4cb42d018c_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9f4cb42d018c_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文
第二条　本条例适用于本市行政区域内的统计活动和对统计工作的监督管理。
地域和事项 · 「本条例适用于本市行政区域内的统计活动和对统计工作的监督管理。」
-/
def domain_5a98621ecafb_2 : Domain := ⟨"安徽省", "合肥市", "的统计活动和对统计工作的监督管理", false⟩
def check_5a98621ecafb_2 := route domain_5a98621ecafb_2
theorem rule_5a98621ecafb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a98621ecafb_2 p c fact other = .included ↔ territory domain_5a98621ecafb_2 p c ∧
    fact domain_5a98621ecafb_2.subject = .yes ∧ (domain_5a98621ecafb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a98621ecafb_2 p c fact other
example : check_5a98621ecafb_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_5a98621ecafb_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a98621ecafb_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第二条　本条例适用于本市行政区域内绿色建筑的规划、建设、运营及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内绿色建筑的规划、建设、运营及其监督管理等活动。」
-/
def domain_70211215ceab_2 : Domain := ⟨"安徽省", "合肥市", "绿色建筑的规划、建设、运营及其监督管理等活动", false⟩
def check_70211215ceab_2 := route domain_70211215ceab_2
theorem rule_70211215ceab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70211215ceab_2 p c fact other = .included ↔ territory domain_70211215ceab_2 p c ∧
    fact domain_70211215ceab_2.subject = .yes ∧ (domain_70211215ceab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70211215ceab_2 p c fact other
example : check_70211215ceab_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_70211215ceab_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70211215ceab_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文
第二十二条　绿色建筑的运营应当符合下列要求：
（一）节能、节水、室内外环境维护等管理制度完备；
（二）节能、节水和建筑用能分项计量及建筑能耗实时监测设备等设施运行正常；
（三）供暖、通风、空调、照明等设备的自动监控系统运行正常，空调使用符合国家规定的温度控制标准；
（四）废气、污水等污染物达标排放；
（五）垃圾收集容器规范设置，分类收集生活垃圾。
分项义务 · 「绿色建筑的运营应当符合下列要求：」
-/
def check_70211215ceab_22 := review .obligation 5
theorem rule_70211215ceab_22 (xs : List Item) :
    check_70211215ceab_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_70211215ceab_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_70211215ceab_22 (List.replicate 5 .yes) = .clear := by decide
example : check_70211215ceab_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_70211215ceab_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第十四条　单位和个人不得有下列行为：
（一）擅自改变机动车和非机动车已登记的结构、构造；
（二）改动、拆除电动自行车限速装置或者对人力三轮车、自行车加装动力装置；
（三）伪造、变造或者使用伪造、变造的非机动车号牌或者非机动车登记证、非标准车的临时通行标志或者临时通行证；
（四）使用其他车辆的号牌、非机动车登记证、临时通行标志或者临时通行证；
（五）驾驶设置电子广告装置或者其他影响安全驾驶标识的机动车在道路上行驶；
（六）在车辆上加装射灯、遮阳伞等影响交通安全的设备。
前款第五项所规定的具体内容由公安机关交通管理部门会同城市管理等部门另行制定。
分项禁止 · 「单位和个人不得有下列行为：」
-/
def check_c8b59d605363_14 := review .prohibition 6
theorem rule_c8b59d605363_14 (xs : List Item) :
    check_c8b59d605363_14 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_c8b59d605363_14 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_c8b59d605363_14 (List.replicate 6 .no) = .clear := by decide
example : check_c8b59d605363_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8b59d605363_14 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第三十条　车辆驾驶人应当遵守下列规定：
（一）不得转借或者使用他人机动车驾驶证；
（二）听从交通警察的指令，接受检查，不得驾车驶离现场；
（三）不得有吸烟、饮食、穿着拖鞋、拨打接听手持电话、查看手机信息、观看电视、视频以及其他妨碍安全驾驶的行为；
（四）机动车确需借用非机动车道、人行道行驶的，时速应低于二十公里，并确保安全；
（五）不得用非牵引车牵引货运用途的挂车；
（六）不得用全挂车、载运危险物品的机动车牵引故障机动车；
（七）不得用摩托车、非标准车和电动自行车牵引、助推其他车辆；
（八）携带儿童时应当使用与其年龄相适应的儿童安全座椅；
（九）单位接送职工上下班的机动车辆，应当在公安机关交通管理部门指定的地点停靠；
（十）叉车、轮式专用机械车上道路，应当按照公安机关交通管理部门指定的时间和路线行驶；
（十一）机动车等待通行信号或者前方受阻临时停车时，不得允许乘车人上下车辆；
（十二）不得在城市禁鸣区域内鸣喇叭；
（十三）主动避让校车和执行任务的警车、消防车、救护车、工程救险车，不得有阻碍、穿插、尾追等行为；
（十四）夜间在有路灯照明的城市道路上行驶时，不得使用远光灯，但遇有雨雾等恶劣气象条件的除外。
分项义务 · 「车辆驾驶人应当遵守下列规定：」
-/
def check_c8b59d605363_30 := review .obligation 14
theorem rule_c8b59d605363_30 (xs : List Item) :
    check_c8b59d605363_30 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_c8b59d605363_30 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_c8b59d605363_30 (List.replicate 14 .yes) = .clear := by decide
example : check_c8b59d605363_30 (List.replicate 14 .unknown) = .pending := by decide
example : check_c8b59d605363_30 (List.replicate 13 .no) = .wrongCount := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文
第三十八条　行人或者乘车人应当遵守下列规定：
（一）不得移动、钻爬、跨越、倚坐道路隔离设施；
（二）不得在车行道上停留、乞讨、兜售物品、散发宣传品以及有其他妨碍道路交通安全的行为；
（三）不得在禁止停车的路段和逆行方向的道路一侧拦乘车辆；
（四）不得在未设置人行道的下穿道路通行；
（五）妥善看管携带的宠物或者其他动物，不得妨碍交通；
（六）不得乘坐明知驾驶人未取得驾驶证或者饮酒后驾驶的机动车。
分项义务 · 「行人或者乘车人应当遵守下列规定：」
-/
def check_c8b59d605363_38 := review .obligation 6
theorem rule_c8b59d605363_38 (xs : List Item) :
    check_c8b59d605363_38 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c8b59d605363_38 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c8b59d605363_38 (List.replicate 6 .yes) = .clear := by decide
example : check_c8b59d605363_38 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8b59d605363_38 (List.replicate 5 .no) = .wrongCount := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文
第二条　本市行政区域内的地震监测、地震灾害预防、地震应急救援等防震减灾活动，适用本条例。
地域和事项 · 「本市行政区域内的地震监测、地震灾害预防、地震应急救援等防震减灾活动，适用本条例。」
-/
def domain_4c977261ece8_2 : Domain := ⟨"安徽省", "合肥市", "的地震监测、地震灾害预防、地震应急救援等防震减灾活动", false⟩
def check_4c977261ece8_2 := route domain_4c977261ece8_2
theorem rule_4c977261ece8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c977261ece8_2 p c fact other = .included ↔ territory domain_4c977261ece8_2 p c ∧
    fact domain_4c977261ece8_2.subject = .yes ∧ (domain_4c977261ece8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c977261ece8_2 p c fact other
example : check_4c977261ece8_2 "安徽省" "合肥市" (fun _ => .yes) .no = .included := by decide
example : check_4c977261ece8_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c977261ece8_2 "安徽省" "合肥市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文
第十三条　驾驶电动自行车、残疾人机动轮椅车上道路行驶，应当按照规定安装号牌，并保持号牌完整、清晰，不得污损、遮挡、倒置。
驾驶非机动车上道路行驶，应当遵守下列规定：
（一）遵守交通信号，服从交通管理人员的指挥；
（二）在非机动车道内行驶，没有非机动车道的，靠车行道的右侧行驶；
（三）遇红灯时，在非机动车停止线内有序等候；
（四）电动自行车驾驶人和乘坐人佩戴安全头盔；
（五）遇行人正在通过人行横道时，停车让行；
（六）载物时采取加固措施，防止物品散落；
（七）电动自行车、残疾人机动轮椅车在夜间或者遇有雨、雪、雾、沙尘、冰雹等低能见度情况下行驶时，开启照明装置；
（八）法律、法规的其他通行规定。
分项义务 · 「驾驶非机动车上道路行驶，应当遵守下列规定：」
-/
def check_a761f4bb454d_13 := review .obligation 8
theorem rule_a761f4bb454d_13 (xs : List Item) :
    check_a761f4bb454d_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a761f4bb454d_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a761f4bb454d_13 (List.replicate 8 .yes) = .clear := by decide
example : check_a761f4bb454d_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_a761f4bb454d_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文
第十三条　在饮用水水源一级保护区，禁止下列行为：
（一）排放污水、废液，倾倒垃圾、渣土和其他固体废弃物；
（二）从事网箱养殖、旅游、游泳、垂钓、水上训练等可能污染水体的活动；
（三）养殖、放养畜禽；
（四）洗刷车辆和其他物品；
（五）投放饵料，使用化肥、农药；
（六）毒鱼、炸鱼和电鱼；
（七）露营、野炊等活动；
（八）除环境执法、水政监察、渔政监察、水文及水质监测、应急救援和饮用水水源管理专用的船只以外的其他船只下水；
（九）筑坝拦汊、填占水库；
（十）设置商业、饮食等服务网点；
（十一）翻越、破坏防护网；
（十二）新建、改建、扩建与供水设施和保护饮用水水源无关的建设项目；
（十三）法律、法规规定的其他污染水源环境的行为。
已建成的与供水设施和保护饮用水水源无关的建设项目，由市、县（市）区人民政府依法责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区，禁止下列行为：」
-/
def check_a377b3df02c0_13 := review .prohibition 13
theorem rule_a377b3df02c0_13 (xs : List Item) :
    check_a377b3df02c0_13 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_a377b3df02c0_13 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_a377b3df02c0_13 (List.replicate 13 .no) = .clear := by decide
example : check_a377b3df02c0_13 (List.replicate 13 .unknown) = .pending := by decide
example : check_a377b3df02c0_13 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文
第十四条　在饮用水水源二级保护区，禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）堆放废弃物、化工原料、危险化学品、矿物油类以及有毒有害矿产品；
（三）从事规模化畜禽养殖；
（四）从事经营性取土和采石（砂）等活动；
（五）法律、法规规定的其他污染水源环境的行为。
已建成的排放污染物的建设项目，由市、县（市）区人民政府依法责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区，禁止下列行为：」
-/
def check_a377b3df02c0_14 := review .prohibition 5
theorem rule_a377b3df02c0_14 (xs : List Item) :
    check_a377b3df02c0_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_a377b3df02c0_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_a377b3df02c0_14 (List.replicate 5 .no) = .clear := by decide
example : check_a377b3df02c0_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_a377b3df02c0_14 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
