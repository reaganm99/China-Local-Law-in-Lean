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

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文
第四十五条　在饮用水水源二级保护区内禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置排污口；
（三）处置城镇生活垃圾；
（四）建设未采取防渗漏措施的城镇生活垃圾转运站；
（五）建设易溶性、有毒有害废弃物暂存和转运站，化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所。
在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内禁止下列行为：」
-/
def check_13905b1b4cad_45 := review .prohibition 5
theorem rule_13905b1b4cad_45 (xs : List Item) :
    check_13905b1b4cad_45 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_13905b1b4cad_45 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_13905b1b4cad_45 (List.replicate 5 .no) = .clear := by decide
example : check_13905b1b4cad_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_13905b1b4cad_45 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文
第二条　在本省行政区域内开发、利用、节约、保护、管理水资源，适用本条例。
本条例所称水资源，包括地表水和地下水。
水资源属于国家所有，对水资源依法实行取水许可制度和有偿使用制度。
地域和事项 · 「在本省行政区域内开发、利用、节约、保护、管理水资源，适用本条例。」
-/
def domain_1afa8a0a96d5_2 : Domain := ⟨"山西省", "", "开发、利用、节约、保护、管理水资源", false⟩
def check_1afa8a0a96d5_2 := route domain_1afa8a0a96d5_2
theorem rule_1afa8a0a96d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1afa8a0a96d5_2 p c fact other = .included ↔ territory domain_1afa8a0a96d5_2 p c ∧
    fact domain_1afa8a0a96d5_2.subject = .yes ∧ (domain_1afa8a0a96d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1afa8a0a96d5_2 p c fact other
example : check_1afa8a0a96d5_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_1afa8a0a96d5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1afa8a0a96d5_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文
第三条　在本省行政区域内从事永久性生态公益林的规划划定、保护补偿、培育利用和监督管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事永久性生态公益林的规划划定、保护补偿、培育利用和监督管理等活动，适用本条例。」
-/
def domain_52ff6c746df4_3 : Domain := ⟨"山西省", "", "从事永久性生态公益林的规划划定、保护补偿、培育利用和监督管理等活动", false⟩
def check_52ff6c746df4_3 := route domain_52ff6c746df4_3
theorem rule_52ff6c746df4_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52ff6c746df4_3 p c fact other = .included ↔ territory domain_52ff6c746df4_3 p c ∧
    fact domain_52ff6c746df4_3.subject = .yes ∧ (domain_52ff6c746df4_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_52ff6c746df4_3 p c fact other
example : check_52ff6c746df4_3 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_52ff6c746df4_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52ff6c746df4_3 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文
第二条　本省行政区域内由我省实施管理的河道（包括湖泊、水库库区、人工水道、行洪区、蓄洪区、滞洪区）的整治与建设、保护、利用、监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内由我省实施管理的河道（包括湖泊、水库库区、人工水道、行洪区、蓄洪区、滞洪区）的整治与建设、保护、利用、监督管理等活动，适用本条例。」
-/
def domain_5fd285067b00_2 : Domain := ⟨"山西省", "", "由我省实施管理的河道（包括湖泊、水库库区、人工水道、行洪区、蓄洪区、滞洪区）的整治与建设、保护、利用、监督管理等活动", false⟩
def check_5fd285067b00_2 := route domain_5fd285067b00_2
theorem rule_5fd285067b00_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5fd285067b00_2 p c fact other = .included ↔ territory domain_5fd285067b00_2 p c ∧
    fact domain_5fd285067b00_2.subject = .yes ∧ (domain_5fd285067b00_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5fd285067b00_2 p c fact other
example : check_5fd285067b00_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5fd285067b00_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5fd285067b00_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文
第十六条　在泉域重点保护区内，不得从事下列行为：
（一）采煤、开矿、开山采石；
（二）擅自打井、挖泉、截流、引水；
（三）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（四）排放、倾倒工业废水、生活污水；
（五）将已污染含水层与未污染含水层的地下水混合开采；
（六）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（七）法律、法规禁止从事的其他行为。
前款第六项规定的建设项目，属于国家、省大型建设项目和重点工程因地形原因无法避让，或者重要民生工程确需经过或者进入泉域重点保护区，经专家充分论证采取严格保护措施后不会对泉域水资源造成污染和影响，由省人民政府水行政主管部门决定批准的除外。
分项禁止 · 「在泉域重点保护区内，不得从事下列行为：」
-/
def check_24e5e4512db4_16 := review .prohibition 7
theorem rule_24e5e4512db4_16 (xs : List Item) :
    check_24e5e4512db4_16 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_24e5e4512db4_16 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_24e5e4512db4_16 (List.replicate 7 .no) = .clear := by decide
example : check_24e5e4512db4_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_24e5e4512db4_16 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第三十二条　消费者协会除履行《中华人民共和国消费者权益保护法》规定的公益性职责外，还应当履行下列职责：
（一）开展保护消费者权益的法律、法规和消费知识的宣传；
（二）对下级消费者协会的业务工作进行指导；
（三）对商品和服务的质量、价格、售后服务以及消费者的意见进行调查、比较分析，并向社会公布结果；
（四）及时发布消费提示警示信息和消费投诉情况；
（五）引导、协调行业组织和经营者就商品售后服务或者经营性服务作出自律性规范。
其他消费者组织依照法律、法规及其章程的规定，开展保护消费者合法权益的活动。
分项义务 · 「消费者协会除履行《中华人民共和国消费者权益保护法》规定的公益性职责外，还应当履行下列职责：」
-/
def check_1e40c6ff9d63_32 := review .obligation 5
theorem rule_1e40c6ff9d63_32 (xs : List Item) :
    check_1e40c6ff9d63_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1e40c6ff9d63_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1e40c6ff9d63_32 (List.replicate 5 .yes) = .clear := by decide
example : check_1e40c6ff9d63_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_1e40c6ff9d63_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第三十六条　消费者向有关部门投诉的，应当提供下列材料：
（一）投诉人的身份证明、通讯地址和联系方式；
（二）被投诉人的名称（姓名）、地址等相关信息；
（三）具体的投诉请求、事实和理由；
（四）购物凭证、服务单据等能够证明消费关系存在的证据。
分项义务 · 「消费者向有关部门投诉的，应当提供下列材料：」
-/
def check_1e40c6ff9d63_36 := review .obligation 4
theorem rule_1e40c6ff9d63_36 (xs : List Item) :
    check_1e40c6ff9d63_36 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1e40c6ff9d63_36 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1e40c6ff9d63_36 (List.replicate 4 .yes) = .clear := by decide
example : check_1e40c6ff9d63_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e40c6ff9d63_36 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文
第二条　本省行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
地域和事项 · 「本省行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。」
-/
def domain_926a84e4ae54_2 : Domain := ⟨"山西省", "", "的火灾预防、扑救和相关应急救援工作", false⟩
def check_926a84e4ae54_2 := route domain_926a84e4ae54_2
theorem rule_926a84e4ae54_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_926a84e4ae54_2 p c fact other = .included ↔ territory domain_926a84e4ae54_2 p c ∧
    fact domain_926a84e4ae54_2.subject = .yes ∧ (domain_926a84e4ae54_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_926a84e4ae54_2 p c fact other
example : check_926a84e4ae54_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_926a84e4ae54_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_926a84e4ae54_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文
第二条　本省行政区域内涉及国家安全事项建设项目的国家安全审查以及监督管理等活动，适用本条例。
本条例所称涉及国家安全事项建设项目，是指在重要国家机关、国防军工单位和其他重要涉密单位以及重要军事设施的周边安全控制区域内新建、改建、扩建的建设项目，以及国家规定的其他涉及国家安全事项建设项目。
地域和事项 · 「本省行政区域内涉及国家安全事项建设项目的国家安全审查以及监督管理等活动，适用本条例。」
-/
def domain_7d93b769f2d4_2 : Domain := ⟨"山西省", "", "涉及国家安全事项建设项目的国家安全审查以及监督管理等活动", false⟩
def check_7d93b769f2d4_2 := route domain_7d93b769f2d4_2
theorem rule_7d93b769f2d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d93b769f2d4_2 p c fact other = .included ↔ territory domain_7d93b769f2d4_2 p c ∧
    fact domain_7d93b769f2d4_2.subject = .yes ∧ (domain_7d93b769f2d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d93b769f2d4_2 p c fact other
example : check_7d93b769f2d4_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_7d93b769f2d4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d93b769f2d4_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文
第十条　申请涉及国家安全事项建设项目许可应当提交下列材料：
（一）涉及国家安全事项建设项目许可申请书；
（二）申请人为法人或者非法人组织的，应当提交企业营业执照或者组织注册登记证书以及法定代表人或者组织负责人的有效身份证明；申请人为自然人的，应当提交个人有效身份证明；申请人委托代理人提出申请的，应当提供授权材料以及受委托人的有效身份证明；
（三）建设项目的功能、用途、地址以及投资人、所有人股权结构、实际控制人情况说明；
（四）建设项目规划红线范围内的1∶2000地形图或者1∶500总平面图；
（五）建设项目整体规划设计方案以及内部智能化集成系统、办公自动化系统、信息网络系统等设计方案；
（六）建设项目已经取得的审批、核准、备案文件；
（七）法律、法规规定应当提交的其他材料。
设区的市国家安全机关可以通过信息共享方式获取相关申请材料的，不得要求申请人重复提供。
分项义务 · 「申请涉及国家安全事项建设项目许可应当提交下列材料：」
-/
def check_7d93b769f2d4_10 := review .obligation 7
theorem rule_7d93b769f2d4_10 (xs : List Item) :
    check_7d93b769f2d4_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7d93b769f2d4_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7d93b769f2d4_10 (List.replicate 7 .yes) = .clear := by decide
example : check_7d93b769f2d4_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_7d93b769f2d4_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文
第二条　本条例适用于本省行政区域内清真食品的生产经营及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内清真食品的生产经营及其监督管理活动。」
-/
def domain_81b35950058a_2 : Domain := ⟨"山西省", "", "清真食品的生产经营及其监督管理活动", false⟩
def check_81b35950058a_2 := route domain_81b35950058a_2
theorem rule_81b35950058a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81b35950058a_2 p c fact other = .included ↔ territory domain_81b35950058a_2 p c ∧
    fact domain_81b35950058a_2.subject = .yes ∧ (domain_81b35950058a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81b35950058a_2 p c fact other
example : check_81b35950058a_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_81b35950058a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81b35950058a_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第十九条　业主委员会及其成员不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）抬高、虚增、截留由业主共同支付的建筑物及其附属设施的维修费用等；
（三）索取、收受建设单位、物业服务企业或者利害关系人的财物或者其他利益；
（四）要求物业服务企业减免其物业费、停车服务管理费等；
（五）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（六）转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（七）擅自使用业主大会、业主委员会印章；
（八）拒不执行业主共同决定的事项；
（九）其他违反法律、法规规定或者侵害业主合法权益的行为。
业主委员会成员违反前款规定的，由业主委员会三分之一以上成员或者百分之五以上的业主提请业主大会决定是否终止其成员资格。成员出现空缺时，应当及时补选。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_17b1f4937134_19 := review .prohibition 9
theorem rule_17b1f4937134_19 (xs : List Item) :
    check_17b1f4937134_19 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_17b1f4937134_19 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_17b1f4937134_19 (List.replicate 9 .no) = .clear := by decide
example : check_17b1f4937134_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_17b1f4937134_19 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第五十二条　物业服务区域内禁止下列行为：
（一）擅自拆除、改变建筑物承重结构、主体结构等影响建筑结构和安全的行为；
（二）违法搭建建筑物、构筑物或者挖掘地下空间；
（三）擅自拆改供电、供水、排水、供热和供气等设施；
（四）违规存放易燃、易爆、剧毒、放射性物品，排放有毒、有害物质，或者存放、铺设超负荷物品；
（五）在非指定位置堆放、倾倒或者抛弃垃圾、杂物；
（六）占用、堵塞、封闭消防车通道、疏散通道等共用部位，或者损坏消防设施等共用设施设备；
（七）侵占绿地、毁坏绿化植物和绿化设施；
（八）擅自改变按照规划建设的公共建筑和共用设施用途；
（九）违反规定出租房屋；
（十）在公共门厅、疏散通道、楼梯间、安全出口以及其他不符合消防安全要求的场所停放电动自行车、电动摩托车或者为其充电；
（十一）携带电动自行车、电动摩托车或者其电池进入电梯轿厢或者入户充电，违反用电安全要求私拉电线充电；
（十二）制造超过规定标准的噪音、振动；
（十三）从建筑物中抛掷物品；
（十四）违反规定饲养动物；
（十五）法律、法规和临时管理规约、管理规约禁止的其他行为。
发现前款规定行为的，可以向业主委员会或者物业管理委员会、物业服务企业反映，也可以向有关部门、街道办事处或者乡镇人民政府报告或者投诉。
分项禁止 · 「物业服务区域内禁止下列行为：」
-/
def check_17b1f4937134_52 := review .prohibition 15
theorem rule_17b1f4937134_52 (xs : List Item) :
    check_17b1f4937134_52 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_17b1f4937134_52 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_17b1f4937134_52 (List.replicate 15 .no) = .clear := by decide
example : check_17b1f4937134_52 (List.replicate 15 .unknown) = .pending := by decide
example : check_17b1f4937134_52 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第六十二条　设区的市、县级人民政府物业管理主管部门应当履行下列职责：
（一）制定、实施物业管理相关政策；
（二）指导和监督前期物业服务项目招标投标、物业承接查验、物业服务企业退出交接等活动；
（三）监督住宅专项维修资金交存、管理和使用情况；
（四）使用、完善物业管理数字化信息平台和物业服务信用管理体系，对物业服务项目的服务达标情况进行监督管理，开展星级评价；
（五）监督供水、供热、供气等专业经营单位在物业服务区域内的服务活动；
（六）法律、法规规定的其他职责。
分项义务 · 「设区的市、县级人民政府物业管理主管部门应当履行下列职责：」
-/
def check_17b1f4937134_62 := review .obligation 6
theorem rule_17b1f4937134_62 (xs : List Item) :
    check_17b1f4937134_62 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_17b1f4937134_62 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_17b1f4937134_62 (List.replicate 6 .yes) = .clear := by decide
example : check_17b1f4937134_62 (List.replicate 6 .unknown) = .pending := by decide
example : check_17b1f4937134_62 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文
第二条　本省行政区域内生态环境保护及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内生态环境保护及其监督管理活动，适用本条例。」
-/
def domain_56943767deaf_2 : Domain := ⟨"山西省", "", "生态环境保护及其监督管理活动", false⟩
def check_56943767deaf_2 := route domain_56943767deaf_2
theorem rule_56943767deaf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56943767deaf_2 p c fact other = .included ↔ territory domain_56943767deaf_2 p c ∧
    fact domain_56943767deaf_2.subject = .yes ∧ (domain_56943767deaf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56943767deaf_2 p c fact other
example : check_56943767deaf_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_56943767deaf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56943767deaf_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第二条　本省行政区域内在建和已建的电力设施保护，适用本条例。
本条例所称电力设施是指火力、水力、风力、光伏等发电设施，变电设施，电力线路设施，电力交易设施和有关辅助设施。
地域和事项 · 「本省行政区域内在建和已建的电力设施保护，适用本条例。」
-/
def domain_4992678c1e0e_2 : Domain := ⟨"山西省", "", "在建和已建的电力设施保护", false⟩
def check_4992678c1e0e_2 := route domain_4992678c1e0e_2
theorem rule_4992678c1e0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4992678c1e0e_2 p c fact other = .included ↔ territory domain_4992678c1e0e_2 p c ∧
    fact domain_4992678c1e0e_2.subject = .yes ∧ (domain_4992678c1e0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4992678c1e0e_2 p c fact other
example : check_4992678c1e0e_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_4992678c1e0e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4992678c1e0e_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第二十四条　任何单位或者个人不得从事下列危害电力线路设施的行为：
（一）在杆塔上悬挂广告牌；
（二）擅自在杆塔上搭挂通信、广播等缆线；
（三）擅自攀爬变压器台架、杆塔或者拉线；
（四）破坏、损毁、擅自移动电力线路上的电气设备及电力通信设施；
（五）在架空电力线路导线两侧各三百米的区域内升放飞行器、风筝、气球；
（六）其他危害电力线路设施安全的行为。
分项禁止 · 「任何单位或者个人不得从事下列危害电力线路设施的行为：」
-/
def check_4992678c1e0e_24 := review .prohibition 6
theorem rule_4992678c1e0e_24 (xs : List Item) :
    check_4992678c1e0e_24 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_4992678c1e0e_24 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_4992678c1e0e_24 (List.replicate 6 .no) = .clear := by decide
example : check_4992678c1e0e_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_4992678c1e0e_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第二十七条　在电力线路保护区外进行可能危及架空电力线路、杆塔、拉线安全的取土、打桩、钻探、开挖等作业的，应当遵守下列规定：
（一）预留电力设施维护、检修和事故抢修人员、车辆通行道路；
（二）可能导致杆塔、拉线基础不稳定的，应当修建符合技术标准或者安全要求的防护加固设施；
（三）不得损害电力设施接地装置或者改变其埋设深度。
分项义务 · 「在电力线路保护区外进行可能危及架空电力线路、杆塔、拉线安全的取土、打桩、钻探、开挖等作业的，应当遵守下列规定：」
-/
def check_4992678c1e0e_27 := review .obligation 3
theorem rule_4992678c1e0e_27 (xs : List Item) :
    check_4992678c1e0e_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4992678c1e0e_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4992678c1e0e_27 (List.replicate 3 .yes) = .clear := by decide
example : check_4992678c1e0e_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_4992678c1e0e_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第二条　本省行政区域内电动自行车的生产、销售、登记、通行、停放、充换电、消防安全及其监督管理等活动，适用本条例。
本条例所称电动自行车，是指以车载电池为能源，实现电驱动、电助力功能，符合国家标准的两轮自行车。
地域和事项 · 「本省行政区域内电动自行车的生产、销售、登记、通行、停放、充换电、消防安全及其监督管理等活动，适用本条例。」
-/
def domain_dadaa28b07cc_2 : Domain := ⟨"山西省", "", "电动自行车的生产、销售、登记、通行、停放、充换电、消防安全及其监督管理等活动", false⟩
def check_dadaa28b07cc_2 := route domain_dadaa28b07cc_2
theorem rule_dadaa28b07cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dadaa28b07cc_2 p c fact other = .included ↔ territory domain_dadaa28b07cc_2 p c ∧
    fact domain_dadaa28b07cc_2.subject = .yes ∧ (domain_dadaa28b07cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dadaa28b07cc_2 p c fact other
example : check_dadaa28b07cc_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_dadaa28b07cc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dadaa28b07cc_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第二条　本条例适用于本省行政区域内的畜禽屠宰及其监督管理活动。
本条例所称畜禽，是指人工饲养的猪、牛、羊、鸡。
本条例所称畜禽产品，是指畜禽屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头、颈、蹄（爪）、尾、翅、皮等。
地域和事项 · 「本条例适用于本省行政区域内的畜禽屠宰及其监督管理活动。」
-/
def domain_0bf1c96b9d2f_2 : Domain := ⟨"山西省", "", "的畜禽屠宰及其监督管理活动", false⟩
def check_0bf1c96b9d2f_2 := route domain_0bf1c96b9d2f_2
theorem rule_0bf1c96b9d2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bf1c96b9d2f_2 p c fact other = .included ↔ territory domain_0bf1c96b9d2f_2 p c ∧
    fact domain_0bf1c96b9d2f_2.subject = .yes ∧ (domain_0bf1c96b9d2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bf1c96b9d2f_2 p c fact other
example : check_0bf1c96b9d2f_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_0bf1c96b9d2f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bf1c96b9d2f_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文
第二条　在本省行政区域内开展社会信用信息管理、守信激励和失信惩戒、信用服务行业发展、信用主体权益保护等活动，适用本条例。
地域和事项 · 「在本省行政区域内开展社会信用信息管理、守信激励和失信惩戒、信用服务行业发展、信用主体权益保护等活动，适用本条例。」
-/
def domain_6a9c7b1d79ed_2 : Domain := ⟨"山西省", "", "开展社会信用信息管理、守信激励和失信惩戒、信用服务行业发展、信用主体权益保护等活动", false⟩
def check_6a9c7b1d79ed_2 := route domain_6a9c7b1d79ed_2
theorem rule_6a9c7b1d79ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a9c7b1d79ed_2 p c fact other = .included ↔ territory domain_6a9c7b1d79ed_2 p c ∧
    fact domain_6a9c7b1d79ed_2.subject = .yes ∧ (domain_6a9c7b1d79ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a9c7b1d79ed_2 p c fact other
example : check_6a9c7b1d79ed_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_6a9c7b1d79ed_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a9c7b1d79ed_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文
第六条　县级以上人民政府发展改革部门是本行政区域社会信用工作主管部门，负责社会信用工作的综合协调和监督管理，依法履行下列职责：
（一）起草社会信用工作规划草案；
（二）组织制定社会信用工作的管理制度和标准规范；
（三）指导协调有关部门和行业开展社会信用工作；
（四）加强公共信用信息系统建设，推动信息收集、共享、应用；
（五）培育发展信用服务行业；
（六）组织开展社会信用宣传、社会信用教育等活动；
（七）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府发展改革部门是本行政区域社会信用工作主管部门，负责社会信用工作的综合协调和监督管理，依法履行下列职责：」
-/
def check_6a9c7b1d79ed_6 := review .obligation 7
theorem rule_6a9c7b1d79ed_6 (xs : List Item) :
    check_6a9c7b1d79ed_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6a9c7b1d79ed_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6a9c7b1d79ed_6 (List.replicate 7 .yes) = .clear := by decide
example : check_6a9c7b1d79ed_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_6a9c7b1d79ed_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文
第二十八条　有下列行为之一的，应当认定为严重失信行为**：
（一）严重危害自然人身体健康和生命安全的；
（二）严重破坏市场公平竞争秩序和社会正常秩序的；
（三）拒不履行法定义务严重影响司法机关和行政机关
公信力的；
（四）拒不履行国防义务，危害国防利益，破坏国防设
施的。
严重失信主体名单的认定标准依照法律、法规或者国家
规定执行。
列举情形之一 · 「有下列行为之一的，应当认定为严重失信行为**：」
-/
def check_6a9c7b1d79ed_28 := review .alternative 4
theorem rule_6a9c7b1d79ed_28 (xs : List Item) :
    check_6a9c7b1d79ed_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_6a9c7b1d79ed_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_6a9c7b1d79ed_28 (List.replicate 4 .no) = .clear := by decide
example : check_6a9c7b1d79ed_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_6a9c7b1d79ed_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文
第二条　本规定适用于本省行政区域内公共场所随地吐痰行为的教育、引导、监督和管理。
地域和事项 · 「本规定适用于本省行政区域内公共场所随地吐痰行为的教育、引导、监督和管理。」
-/
def domain_9e62fb888857_2 : Domain := ⟨"山西省", "", "公共场所随地吐痰行为的教育、引导、监督和管理", false⟩
def check_9e62fb888857_2 := route domain_9e62fb888857_2
theorem rule_9e62fb888857_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e62fb888857_2 p c fact other = .included ↔ territory domain_9e62fb888857_2 p c ∧
    fact domain_9e62fb888857_2.subject = .yes ∧ (domain_9e62fb888857_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e62fb888857_2 p c fact other
example : check_9e62fb888857_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_9e62fb888857_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e62fb888857_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文
第二条　本条例适用于本省行政区域内的私营企业。
地域和事项 · 「本条例适用于本省行政区域内的私营企业。」
-/
def domain_8ebf19f43179_2 : Domain := ⟨"山西省", "", "的私营企业", false⟩
def check_8ebf19f43179_2 := route domain_8ebf19f43179_2
theorem rule_8ebf19f43179_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ebf19f43179_2 p c fact other = .included ↔ territory domain_8ebf19f43179_2 p c ∧
    fact domain_8ebf19f43179_2.subject = .yes ∧ (domain_8ebf19f43179_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ebf19f43179_2 p c fact other
example : check_8ebf19f43179_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_8ebf19f43179_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ebf19f43179_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文
第二条　本省行政区域内开展科学技术进步以及相关服务和管理等活动，适用本条例。
地域和事项 · 「本省行政区域内开展科学技术进步以及相关服务和管理等活动，适用本条例。」
-/
def domain_ffcac9ec235b_2 : Domain := ⟨"山西省", "", "开展科学技术进步以及相关服务和管理等活动", false⟩
def check_ffcac9ec235b_2 := route domain_ffcac9ec235b_2
theorem rule_ffcac9ec235b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffcac9ec235b_2 p c fact other = .included ↔ territory domain_ffcac9ec235b_2 p c ∧
    fact domain_ffcac9ec235b_2.subject = .yes ∧ (domain_ffcac9ec235b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffcac9ec235b_2 p c fact other
example : check_ffcac9ec235b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ffcac9ec235b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffcac9ec235b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文
第二条　本条例适用于本省行政区域内突发事件的预防与应急准备、信息报告与监测预警、应急处置与救援、事后恢复与重建等应对活动。
地域和事项 · 「本条例适用于本省行政区域内突发事件的预防与应急准备、信息报告与监测预警、应急处置与救援、事后恢复与重建等应对活动。」
-/
def domain_3b529a425401_2 : Domain := ⟨"山西省", "", "突发事件的预防与应急准备、信息报告与监测预警、应急处置与救援、事后恢复与重建等应对活动", false⟩
def check_3b529a425401_2 := route domain_3b529a425401_2
theorem rule_3b529a425401_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b529a425401_2 p c fact other = .included ↔ territory domain_3b529a425401_2 p c ∧
    fact domain_3b529a425401_2.subject = .yes ∧ (domain_3b529a425401_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b529a425401_2 p c fact other
example : check_3b529a425401_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3b529a425401_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b529a425401_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文
第二条　本省行政区域内从事粮食生产、储备、流通、加工、应急以及监督管理等粮食安全保障活动，适用本条例。
地域和事项 · 「本省行政区域内从事粮食生产、储备、流通、加工、应急以及监督管理等粮食安全保障活动，适用本条例。」
-/
def domain_1921ee1cca1e_2 : Domain := ⟨"山西省", "", "从事粮食生产、储备、流通、加工、应急以及监督管理等粮食安全保障活动", false⟩
def check_1921ee1cca1e_2 := route domain_1921ee1cca1e_2
theorem rule_1921ee1cca1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1921ee1cca1e_2 p c fact other = .included ↔ territory domain_1921ee1cca1e_2 p c ∧
    fact domain_1921ee1cca1e_2.subject = .yes ∧ (domain_1921ee1cca1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1921ee1cca1e_2 p c fact other
example : check_1921ee1cca1e_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_1921ee1cca1e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1921ee1cca1e_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文
第二十条　承储政府粮食储备的企业或者其他组织应当遵守下列规定：
（一）建立健全内部管理制度，配备必要的安全防护设施，落实安全生产责任和消防安全责任，定期检查粮食管理状况，实施粮食安全风险事项报告制度；
（二）实行专仓储存、专人保管、专账记载，保证粮食储备账实相符、账账相符，数量真实、质量良好、储存安全；
（三）建立健全粮食仓储设施管理和使用制度，定期检查评估、维护保养粮食仓储设施，建立档案；
（四）保证粮食储备达到收购、销售、轮换计划规定的质量等级，按时完成轮换任务；
（五）实行收购、销售、轮换、动用以及日常管理全过程记录，实现粮食储备信息实时采集、处理、传输、共享，确保信息可查询、可追溯；
（六）法律、法规的其他规定。
承储政府粮食储备的企业或者其他组织不得虚报、瞒报政府粮食储备数量、质量和品种。
分项义务 · 「承储政府粮食储备的企业或者其他组织应当遵守下列规定：」
-/
def check_1921ee1cca1e_20 := review .obligation 6
theorem rule_1921ee1cca1e_20 (xs : List Item) :
    check_1921ee1cca1e_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1921ee1cca1e_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1921ee1cca1e_20 (List.replicate 6 .yes) = .clear := by decide
example : check_1921ee1cca1e_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_1921ee1cca1e_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文
第二十四条　未经本级人民政府批准，任何单位和个人不得动用政府粮食储备。
有下列情形之一的，可以动用政府粮食储备：
（一）本行政区域市场粮食供给明显紧张或者市场粮食价格出现异常波动；
（二）发生重大自然灾害、重大公共卫生事件或者其他突发公共事件，需要动用政府粮食储备应急；
（三）县级以上人民政府认为需要动用的其他情形。
动用政府粮食储备后，应当按照有关规定按时、足额恢复库存。
列举情形之一 · 「有下列情形之一的，可以动用政府粮食储备：」
-/
def check_1921ee1cca1e_24 := review .alternative 3
theorem rule_1921ee1cca1e_24 (xs : List Item) :
    check_1921ee1cca1e_24 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_1921ee1cca1e_24 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_1921ee1cca1e_24 (List.replicate 3 .no) = .clear := by decide
example : check_1921ee1cca1e_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_1921ee1cca1e_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文
第二条　在本省行政区域内开展红十字会工作及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内开展红十字会工作及其相关活动，适用本条例。」
-/
def domain_ff18f64d3188_2 : Domain := ⟨"山西省", "", "开展红十字会工作及其相关活动", false⟩
def check_ff18f64d3188_2 := route domain_ff18f64d3188_2
theorem rule_ff18f64d3188_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff18f64d3188_2 p c fact other = .included ↔ territory domain_ff18f64d3188_2 p c ∧
    fact domain_ff18f64d3188_2.subject = .yes ∧ (domain_ff18f64d3188_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff18f64d3188_2 p c fact other
example : check_ff18f64d3188_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ff18f64d3188_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff18f64d3188_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文
第二条　本条例适用于本省行政区域内红色文化遗址的调查、认定、保护、管理和利用。
地域和事项 · 「本条例适用于本省行政区域内红色文化遗址的调查、认定、保护、管理和利用。」
-/
def domain_22c37e5f6dd7_2 : Domain := ⟨"山西省", "", "红色文化遗址的调查、认定、保护、管理和利用", false⟩
def check_22c37e5f6dd7_2 := route domain_22c37e5f6dd7_2
theorem rule_22c37e5f6dd7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22c37e5f6dd7_2 p c fact other = .included ↔ territory domain_22c37e5f6dd7_2 p c ∧
    fact domain_22c37e5f6dd7_2.subject = .yes ∧ (domain_22c37e5f6dd7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22c37e5f6dd7_2 p c fact other
example : check_22c37e5f6dd7_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_22c37e5f6dd7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22c37e5f6dd7_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文
第二十一条　保护责任人履行下列职责：
（一）落实保护规划中涉及该红色文化遗址的保护要求；
（二）按照日常保养、维护办法，做好红色文化遗址的日常保养、维护；
（三）配合有关部门进行日常监测、监督检查、维修保养、宣传教育等工作；
（四）采取防火、防盗、防坍塌等安全措施，发现重大安全隐患，立即向有关部门报告并采取相应抢救保护措施；
（五）发生危及红色文化遗址安全的突发事件，及时采取有效抢救保护措施；
（六）法律、法规规定的其他保护责任。
保护责任人承担日常养护费用确有困难的，可以由核定公布该红色文化遗址的人民政府给予补助。
分项义务 · 「保护责任人履行下列职责：」
-/
def check_22c37e5f6dd7_21 := review .obligation 6
theorem rule_22c37e5f6dd7_21 (xs : List Item) :
    check_22c37e5f6dd7_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_22c37e5f6dd7_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_22c37e5f6dd7_21 (List.replicate 6 .yes) = .clear := by decide
example : check_22c37e5f6dd7_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_22c37e5f6dd7_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文
第二条　在本省行政区域内从事经济林及其产品生产、经营、管理等活动，适用本条例。
本条例所称经济林是指以生产果品、油料、饮料、调料、工业原料和药材等林产品为主要目的的商品林。
地域和事项 · 「在本省行政区域内从事经济林及其产品生产、经营、管理等活动，适用本条例。」
-/
def domain_9ec36233b1da_2 : Domain := ⟨"山西省", "", "从事经济林及其产品生产、经营、管理等活动", false⟩
def check_9ec36233b1da_2 := route domain_9ec36233b1da_2
theorem rule_9ec36233b1da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9ec36233b1da_2 p c fact other = .included ↔ territory domain_9ec36233b1da_2 p c ∧
    fact domain_9ec36233b1da_2.subject = .yes ∧ (domain_9ec36233b1da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9ec36233b1da_2 p c fact other
example : check_9ec36233b1da_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_9ec36233b1da_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9ec36233b1da_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文
第二条　本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动，适用本条例。
地域和事项 · 「本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动，适用本条例。」
-/
def domain_53e5fc70fc1e_2 : Domain := ⟨"山西省", "", "各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动", false⟩
def check_53e5fc70fc1e_2 := route domain_53e5fc70fc1e_2
theorem rule_53e5fc70fc1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53e5fc70fc1e_2 p c fact other = .included ↔ territory domain_53e5fc70fc1e_2 p c ∧
    fact domain_53e5fc70fc1e_2.subject = .yes ∧ (domain_53e5fc70fc1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53e5fc70fc1e_2 p c fact other
example : check_53e5fc70fc1e_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_53e5fc70fc1e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53e5fc70fc1e_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文
第二条　本省行政区域内，城镇民用绿色建筑的规划、设计、建设、认定、运行、改造、支持及其监督管理等活动，适用本条例。
本条例所称绿色建筑，是指在建筑全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、适用、高效的使用空间，最大限度地实现人与自然和谐共生的高质量建筑。
地域和事项 · 「本省行政区域内，城镇民用绿色建筑的规划、设计、建设、认定、运行、改造、支持及其监督管理等活动，适用本条例。」
-/
def domain_604cbc00275b_2 : Domain := ⟨"山西省", "", "，城镇民用绿色建筑的规划、设计、建设、认定、运行、改造、支持及其监督管理等活动", false⟩
def check_604cbc00275b_2 := route domain_604cbc00275b_2
theorem rule_604cbc00275b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_604cbc00275b_2 p c fact other = .included ↔ territory domain_604cbc00275b_2 p c ∧
    fact domain_604cbc00275b_2.subject = .yes ∧ (domain_604cbc00275b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_604cbc00275b_2 p c fact other
example : check_604cbc00275b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_604cbc00275b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_604cbc00275b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文
第二十六条　绿色建筑的运行应当符合下列要求：
(一)运行管理制度完备；
(二)屋顶、外墙、外门窗等建筑围护结构完好；
(三)供暖、通风、空调、照明、水、电、燃气等设备系统运行正常；
(四)节电、节水指标符合国家和本省的规定；
(五)室内的温度、湿度、噪声、空气品质等环境指标达标；
(六)废气、污水、固体废弃物以及其他有害物质排放和处置符合有关标准要求。
分项义务 · 「绿色建筑的运行应当符合下列要求：」
-/
def check_604cbc00275b_26 := review .obligation 6
theorem rule_604cbc00275b_26 (xs : List Item) :
    check_604cbc00275b_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_604cbc00275b_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_604cbc00275b_26 (List.replicate 6 .yes) = .clear := by decide
example : check_604cbc00275b_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_604cbc00275b_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文
第二条　本省行政区域内节约用水及其监督管理等活动，适用本条例。
本条例所称节约用水（以下简称节水），是指通过加强用水管理、转变用水方式，采取技术上可行、经济上合理的措施，降低水资源消耗、减少水资源损失、防止水资源浪费，合理、有效利用水资源的活动。
地域和事项 · 「本省行政区域内节约用水及其监督管理等活动，适用本条例。」
-/
def domain_5aade6f0fe33_2 : Domain := ⟨"山西省", "", "节约用水及其监督管理等活动", false⟩
def check_5aade6f0fe33_2 := route domain_5aade6f0fe33_2
theorem rule_5aade6f0fe33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5aade6f0fe33_2 p c fact other = .included ↔ territory domain_5aade6f0fe33_2 p c ∧
    fact domain_5aade6f0fe33_2.subject = .yes ∧ (domain_5aade6f0fe33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5aade6f0fe33_2 p c fact other
example : check_5aade6f0fe33_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5aade6f0fe33_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5aade6f0fe33_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文
第二条　本省行政区域内的节能管理、能源使用和节能技术的开发推广、利用等活动，适用本条例。
地域和事项 · 「本省行政区域内的节能管理、能源使用和节能技术的开发推广、利用等活动，适用本条例。」
-/
def domain_97994a3462b1_2 : Domain := ⟨"山西省", "", "的节能管理、能源使用和节能技术的开发推广、利用等活动", false⟩
def check_97994a3462b1_2 := route domain_97994a3462b1_2
theorem rule_97994a3462b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97994a3462b1_2 p c fact other = .included ↔ territory domain_97994a3462b1_2 p c ∧
    fact domain_97994a3462b1_2.subject = .yes ∧ (domain_97994a3462b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97994a3462b1_2 p c fact other
example : check_97994a3462b1_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_97994a3462b1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97994a3462b1_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文
第十七条　辅警应当履行下列义务：
（一）拥护宪法，遵守法律、法规；
（二）服从公安机关管理，听从人民警察指挥；
（三）忠于职守，文明履职；
（四）严守工作纪律，保守工作秘密；
（五）法律、法规规定的其他义务。
分项义务 · 「辅警应当履行下列义务：」
-/
def check_ffd170fc038b_17 := review .obligation 5
theorem rule_ffd170fc038b_17 (xs : List Item) :
    check_ffd170fc038b_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ffd170fc038b_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ffd170fc038b_17 (List.replicate 5 .yes) = .clear := by decide
example : check_ffd170fc038b_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_ffd170fc038b_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文
第二十九条　辅警有下列情形之一的，公安机关可以依法解除劳动合同：
（一）双方协商一致的；
（二）试用期考核不合格的；
（三）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（四）严重违反辅警管理规章制度的；
（五）严重失职给公安机关造成重大损害或者不良影响的；
（六）被依法追究刑事责任的；
（七）法律、法规规定可以解除劳动合同的其他情形。
劳动合同的终止，按照劳动合同法律、法规的规定执行。
列举情形之一 · 「辅警有下列情形之一的，公安机关可以依法解除劳动合同：」
-/
def check_ffd170fc038b_29 := review .alternative 7
theorem rule_ffd170fc038b_29 (xs : List Item) :
    check_ffd170fc038b_29 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_ffd170fc038b_29 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_ffd170fc038b_29 (List.replicate 7 .no) = .clear := by decide
example : check_ffd170fc038b_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_ffd170fc038b_29 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文
第四条　公安机关主管本行政区域内的计算机信息系统安全保护工作，履行下列职责：
（一）宣传有关计算机信息系统安全保护的法律、法规；
（二）指导、监督、检查信息安全等级保护工作；
（三）办理有关计算机信息系统的备案手续；
（四）组织信息网络安全人员培训；
（五）检查计算机信息系统安全保护法律、法规的执行情况；
（六）查处危害计算机信息系统安全的违法犯罪案件；
（七）依法维护互联网安全秩序；
（八）法律、法规规定的其他职责。
国家安全机关、保密工作部门、密码管理部门和其他有关部门，在各自的职责范围内，依照《中华人民共和国国家安全法》、《中华人民共和国保守国家秘密法》等法律、法规，做好计算机信息系统安全保护工作。
公安机关、国家安全机关、保密工作部门、密码管理部门和其他有关部门应当共享计算机信息系统运营、使用单位的有关信息。
分项义务 · 「公安机关主管本行政区域内的计算机信息系统安全保护工作，履行下列职责：」
-/
def check_8412fa87a1a9_4 := review .obligation 8
theorem rule_8412fa87a1a9_4 (xs : List Item) :
    check_8412fa87a1a9_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_8412fa87a1a9_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_8412fa87a1a9_4 (List.replicate 8 .yes) = .clear := by decide
example : check_8412fa87a1a9_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_8412fa87a1a9_4 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第二条　本省行政区域内通信设施的规划与建设、保护与管理等活动，适用本条例。
本条例所称通信设施，是指组成通信网络系统的所有设施，包括通信设备、通信线路和配套设备。
地域和事项 · 「本省行政区域内通信设施的规划与建设、保护与管理等活动，适用本条例。」
-/
def domain_c877cf91a0ca_2 : Domain := ⟨"山西省", "", "通信设施的规划与建设、保护与管理等活动", false⟩
def check_c877cf91a0ca_2 := route domain_c877cf91a0ca_2
theorem rule_c877cf91a0ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c877cf91a0ca_2 p c fact other = .included ↔ territory domain_c877cf91a0ca_2 p c ∧
    fact domain_c877cf91a0ca_2.subject = .yes ∧ (domain_c877cf91a0ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c877cf91a0ca_2 p c fact other
example : check_c877cf91a0ca_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c877cf91a0ca_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c877cf91a0ca_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第二条　在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动，适用本条例。
本条例所称道路运输经营包括道路旅客运输经营（以下简称客运经营）和道路货物运输经营（以下简称货运经营）。道路运输相关业务包括道路运输站（场）经营、机动车维修经营、机动车驾驶员培训。
地域和事项 · 「在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动，适用本条例。」
-/
def domain_299b4f41a4cb_2 : Domain := ⟨"山西省", "", "从事道路运输经营、道路运输相关业务和道路运输管理活动", false⟩
def check_299b4f41a4cb_2 := route domain_299b4f41a4cb_2
theorem rule_299b4f41a4cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_299b4f41a4cb_2 p c fact other = .included ↔ territory domain_299b4f41a4cb_2 p c ∧
    fact domain_299b4f41a4cb_2.subject = .yes ∧ (domain_299b4f41a4cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_299b4f41a4cb_2 p c fact other
example : check_299b4f41a4cb_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_299b4f41a4cb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_299b4f41a4cb_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第二十一条　道路客运站经营者应当遵守下列规定：
（一）公平、合理地安排发车时间；
（二）在经营场所公示收费项目和标准；
（三）按月与客运经营者结算并支付；
（四）建立健全安全生产责任制，保障安全生产经费投入；
（五）法律、法规的其他规定。
分项义务 · 「道路客运站经营者应当遵守下列规定：」
-/
def check_299b4f41a4cb_21 := review .obligation 5
theorem rule_299b4f41a4cb_21 (xs : List Item) :
    check_299b4f41a4cb_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_299b4f41a4cb_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_299b4f41a4cb_21 (List.replicate 5 .yes) = .clear := by decide
example : check_299b4f41a4cb_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_299b4f41a4cb_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第二十二条　道路货运站（场）经营者应当遵守下列规定：
（一）按照货物的性质、保管要求进行分类存放、堆放整齐，保证货物完好无损；
（二）危险货物按照国家规定装卸、存放；
（三）搬运货物时轻装、轻卸，防止混杂、撒漏、破损；
（四）仓储等经营场所符合消防安全条件，消防器材、设施配备齐全有效；
（五）法律、法规的其他规定。
分项义务 · 「道路货运站（场）经营者应当遵守下列规定：」
-/
def check_299b4f41a4cb_22 := review .obligation 5
theorem rule_299b4f41a4cb_22 (xs : List Item) :
    check_299b4f41a4cb_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_299b4f41a4cb_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_299b4f41a4cb_22 (List.replicate 5 .yes) = .clear := by decide
example : check_299b4f41a4cb_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_299b4f41a4cb_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第三十条　道路运输经营者应当履行下列职责：
（一）建立健全并落实道路运输安全责任制度；
（二）加强道路运输安全生产标准化、信息化建设；
（三）组织从业人员安全生产教育培训和考核上岗；
（四）组织建立并落实道路运输安全事故隐患排查治理和风险管控机制；
（五）组织实施营运车辆安全检查；
（六）组织制定并实施本单位的道路运输安全事故应急救援预案；
（七）法律、法规规定的其他职责。
分项义务 · 「道路运输经营者应当履行下列职责：」
-/
def check_299b4f41a4cb_30 := review .obligation 7
theorem rule_299b4f41a4cb_30 (xs : List Item) :
    check_299b4f41a4cb_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_299b4f41a4cb_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_299b4f41a4cb_30 (List.replicate 7 .yes) = .clear := by decide
example : check_299b4f41a4cb_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_299b4f41a4cb_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第二条　在本省行政区域内从事邮政设施规划和建设、邮政服务、快递业务及其监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事邮政设施规划和建设、邮政服务、快递业务及其监督管理活动，适用本条例。」
-/
def domain_0a109722ec7b_2 : Domain := ⟨"山西省", "", "从事邮政设施规划和建设、邮政服务、快递业务及其监督管理活动", false⟩
def check_0a109722ec7b_2 := route domain_0a109722ec7b_2
theorem rule_0a109722ec7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a109722ec7b_2 p c fact other = .included ↔ territory domain_0a109722ec7b_2 p c ∧
    fact domain_0a109722ec7b_2.subject = .yes ∧ (domain_0a109722ec7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a109722ec7b_2 p c fact other
example : check_0a109722ec7b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_0a109722ec7b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a109722ec7b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文
第十一条　县级以上人民政府各部门在防震减灾工作中应履行下列职责：
（一）拟订本部门、本行业的地震应急预案，承担同级人民政府部署的应急救灾任务；
（二）落实生命线工程、易产生次生灾害工程的抗震减灾措施，组织岗位应急反应训练；
（三）检查、监督本行业建设工程的抗震设防；
（四）配合地震工作主管部门进行地震监测预报、震害预测和地震灾害损失评估。
分项义务 · 「县级以上人民政府各部门在防震减灾工作中应履行下列职责：」
-/
def check_b45f786b6136_11 := review .obligation 4
theorem rule_b45f786b6136_11 (xs : List Item) :
    check_b45f786b6136_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b45f786b6136_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b45f786b6136_11 (List.replicate 4 .yes) = .clear := by decide
example : check_b45f786b6136_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_b45f786b6136_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文
第二条　本省行政区域内非物质文化遗产的保护工作，适用本条例。
本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药和历法；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规等有关规定。
地域和事项 · 「本省行政区域内非物质文化遗产的保护工作，适用本条例。」
-/
def domain_44f8e6b58630_2 : Domain := ⟨"山西省", "", "非物质文化遗产的保护工作", false⟩
def check_44f8e6b58630_2 := route domain_44f8e6b58630_2
theorem rule_44f8e6b58630_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44f8e6b58630_2 p c fact other = .included ↔ territory domain_44f8e6b58630_2 p c ∧
    fact domain_44f8e6b58630_2.subject = .yes ∧ (domain_44f8e6b58630_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44f8e6b58630_2 p c fact other
example : check_44f8e6b58630_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_44f8e6b58630_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44f8e6b58630_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文
第三十七条　决算草案的报告应当包括下列内容：
（一）贯彻落实国家以及本地区国民经济和社会发展重大方针政策、决策部署的主要情况；
（二）重大收支政策落实情况；
（三）收入和支出预算调整以及决算情况，收支平衡情况及其与本级人民代表大会批准的上一年度预算执行情况报告所反映情况的差异以及原因；
（四）政府债务规模、结构、使用、偿还、项目实施绩效情况，重大建设项目资金到位、项目实施、资金管理等阶段性情况；
（五）重点支出和重大投资项目预算的执行情况以及资金使用绩效总体情况；
（六）上级财政补助资金的安排和使用情况；
（七）其他需要报告的事项。
分项义务 · 「决算草案的报告应当包括下列内容：」
-/
def check_b4b156ea0d40_37 := review .obligation 7
theorem rule_b4b156ea0d40_37 (xs : List Item) :
    check_b4b156ea0d40_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b4b156ea0d40_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b4b156ea0d40_37 (List.replicate 7 .yes) = .clear := by decide
example : check_b4b156ea0d40_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_b4b156ea0d40_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文
第四十五条　审计查出问题整改情况的报告应当包括下列内容：
（一）本级人民代表大会常务委员会有关决议以及审议意见的落实情况；
（二）审计查出问题的整改情况以及突出问题的整改详细清单；
（三）被审计单位建立健全财务管理以及相关规章制度情况；
（四）尚未完成整改的问题、原因，进一步落实整改的建议；
（五）其他需要报告的重要情况。
分项义务 · 「审计查出问题整改情况的报告应当包括下列内容：」
-/
def check_b4b156ea0d40_45 := review .obligation 5
theorem rule_b4b156ea0d40_45 (xs : List Item) :
    check_b4b156ea0d40_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b4b156ea0d40_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b4b156ea0d40_45 (List.replicate 5 .yes) = .clear := by decide
example : check_b4b156ea0d40_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4b156ea0d40_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文
第二条　本规定适用于本省行政区域内预防和制止餐饮浪费的宣传、教育、监督、管理等活动。
地域和事项 · 「本规定适用于本省行政区域内预防和制止餐饮浪费的宣传、教育、监督、管理等活动。」
-/
def domain_d1ab33cc2c2b_2 : Domain := ⟨"山西省", "", "预防和制止餐饮浪费的宣传、教育、监督、管理等活动", false⟩
def check_d1ab33cc2c2b_2 := route domain_d1ab33cc2c2b_2
theorem rule_d1ab33cc2c2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1ab33cc2c2b_2 p c fact other = .included ↔ territory domain_d1ab33cc2c2b_2 p c ∧
    fact domain_d1ab33cc2c2b_2.subject = .yes ∧ (domain_d1ab33cc2c2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1ab33cc2c2b_2 p c fact other
example : check_d1ab33cc2c2b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d1ab33cc2c2b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1ab33cc2c2b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文
第二条　本省行政区域内未成年人犯罪的预防，适用本条例。
地域和事项 · 「本省行政区域内未成年人犯罪的预防，适用本条例。」
-/
def domain_e2e5ce352c7f_2 : Domain := ⟨"山西省", "", "未成年人犯罪的预防", false⟩
def check_e2e5ce352c7f_2 := route domain_e2e5ce352c7f_2
theorem rule_e2e5ce352c7f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2e5ce352c7f_2 p c fact other = .included ↔ territory domain_e2e5ce352c7f_2 p c ∧
    fact domain_e2e5ce352c7f_2.subject = .yes ∧ (domain_e2e5ce352c7f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2e5ce352c7f_2 p c fact other
example : check_e2e5ce352c7f_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e2e5ce352c7f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2e5ce352c7f_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文
第五条　各级人民政府在预防未成年人犯罪工作中应当履行下列职责：
（一）制定预防未成年人犯罪工作规划；
（二）将预防未成年人犯罪工作相关经费列入同级财政预算；
（三）组织公安、教育、民政、文化和旅游、市场监督管理、网信、卫生健康、新闻出版、电影、广播电视、司法行政等有关部门开展预防未成年人犯罪工作；
（四）推进实施预防未成年人犯罪相关法律、法规、规划、计划，制定完善相关政策，组织开展检查、监测和评估；
（五）建立健全预防未成年人犯罪工作支持体系；
（六）组织开展预防未成年人犯罪宣传教育；
（七）其他预防未成年人犯罪工作职责。
分项义务 · 「各级人民政府在预防未成年人犯罪工作中应当履行下列职责：」
-/
def check_e2e5ce352c7f_5 := review .obligation 7
theorem rule_e2e5ce352c7f_5 (xs : List Item) :
    check_e2e5ce352c7f_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e2e5ce352c7f_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e2e5ce352c7f_5 (List.replicate 7 .yes) = .clear := by decide
example : check_e2e5ce352c7f_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_e2e5ce352c7f_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文
第二条　本条例适用于本省行政区域内风景名胜区的设立、规划、保护、建设、利用和管理。
地域和事项 · 「本条例适用于本省行政区域内风景名胜区的设立、规划、保护、建设、利用和管理。」
-/
def domain_3b799e172a21_2 : Domain := ⟨"山西省", "", "风景名胜区的设立、规划、保护、建设、利用和管理", false⟩
def check_3b799e172a21_2 := route domain_3b799e172a21_2
theorem rule_3b799e172a21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b799e172a21_2 p c fact other = .included ↔ territory domain_3b799e172a21_2 p c ∧
    fact domain_3b799e172a21_2.subject = .yes ∧ (domain_3b799e172a21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b799e172a21_2 p c fact other
example : check_3b799e172a21_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3b799e172a21_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b799e172a21_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第二条　本省行政区域内食品小作坊、小经营店和小摊点的生产经营及其管理活动，适用本条例。
地域和事项 · 「本省行政区域内食品小作坊、小经营店和小摊点的生产经营及其管理活动，适用本条例。」
-/
def domain_e87f9fb5337d_2 : Domain := ⟨"山西省", "", "食品小作坊、小经营店和小摊点的生产经营及其管理活动", false⟩
def check_e87f9fb5337d_2 := route domain_e87f9fb5337d_2
theorem rule_e87f9fb5337d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e87f9fb5337d_2 p c fact other = .included ↔ territory domain_e87f9fb5337d_2 p c ∧
    fact domain_e87f9fb5337d_2.subject = .yes ∧ (domain_e87f9fb5337d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e87f9fb5337d_2 p c fact other
example : check_e87f9fb5337d_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e87f9fb5337d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e87f9fb5337d_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第十八条　申请食品小作坊许可证，应当提供下列材料：
（一）申请书；
（二）营业执照、申请人身份证、从业人员健康证明复印件；
（三）主要食品原辅料、食品添加剂、设施和设备的清单；
（四）生产加工场所及其周边位置平面图、生产工艺流程图；
（五）食品安全管理人员名单和食品安全管理制度。
分项义务 · 「申请食品小作坊许可证，应当提供下列材料：」
-/
def check_e87f9fb5337d_18 := review .obligation 5
theorem rule_e87f9fb5337d_18 (xs : List Item) :
    check_e87f9fb5337d_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e87f9fb5337d_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e87f9fb5337d_18 (List.replicate 5 .yes) = .clear := by decide
example : check_e87f9fb5337d_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_e87f9fb5337d_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第二十条　食品小作坊从事生产经营活动，除应当遵守第十二条规定以外，还应当遵守下列规定：
（一）生产区与生活区有效隔离，生产工具与个人生活用品分开；
（二）生产加工过程符合食品安全的要求；
（三）贮存、运输食品应当保证食品安全所需的温度、湿度等特殊要求，不得将食品与有毒、有害物品一同贮存、运输。
分项义务 · 「食品小作坊从事生产经营活动，除应当遵守第十二条规定以外，还应当遵守下列规定：」
-/
def check_e87f9fb5337d_20 := review .obligation 3
theorem rule_e87f9fb5337d_20 (xs : List Item) :
    check_e87f9fb5337d_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e87f9fb5337d_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e87f9fb5337d_20 (List.replicate 3 .yes) = .clear := by decide
example : check_e87f9fb5337d_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_e87f9fb5337d_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第二十六条　食品小经营店从事生产经营活动，除应当遵守第十二条规定以外，还应当遵守下列规定：
（一）食品处理区各功能区布局合理，粗加工、烹饪和餐具、饮具的清洗消毒、食品原辅材料贮存等场所分区明确；
（二）加工操作场所设置专用清洗设施，其数量或者容量应当与加工食品的品种、数量相适应；
（三）无专用餐具、饮具清洗消毒设施的，应当使用符合规定的采用集中消毒的或者一次性的餐具、饮具；
（四）销售散装食品的，应当在散装食品的容器、外包装上清晰标明食品的名称、生产日期或者生产批号、保质期以及生产经营者或者上游供应商名称、生产经营地址、联系方式等内容。
分项义务 · 「食品小经营店从事生产经营活动，除应当遵守第十二条规定以外，还应当遵守下列规定：」
-/
def check_e87f9fb5337d_26 := review .obligation 4
theorem rule_e87f9fb5337d_26 (xs : List Item) :
    check_e87f9fb5337d_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e87f9fb5337d_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e87f9fb5337d_26 (List.replicate 4 .yes) = .clear := by decide
example : check_e87f9fb5337d_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_e87f9fb5337d_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第三十条　食品小摊点从事生产经营活动，除应当遵守第十二条规定以外，还应当遵守下列规定：
（一）所使用的炊具、用具和餐具、饮具清洁、卫生；
（二）包装食品的容器和材料无毒、无害；
（三）遵守环境卫生管理的相关规定，及时清理场地，保持环境整洁、卫生。
分项义务 · 「食品小摊点从事生产经营活动，除应当遵守第十二条规定以外，还应当遵守下列规定：」
-/
def check_e87f9fb5337d_30 := review .obligation 3
theorem rule_e87f9fb5337d_30 (xs : List Item) :
    check_e87f9fb5337d_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e87f9fb5337d_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e87f9fb5337d_30 (List.replicate 3 .yes) = .clear := by decide
example : check_e87f9fb5337d_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_e87f9fb5337d_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文
第二条　本省行政区域内高速公路的养护、经营、服务、使用和管理，适用本条例。
本条例所称高速公路，是指按照公路工程技术标准建设的分方向、分车道行驶，并全部控制出入的多车道公路。
地域和事项 · 「本省行政区域内高速公路的养护、经营、服务、使用和管理，适用本条例。」
-/
def domain_bc3d1024eb4a_2 : Domain := ⟨"山西省", "", "高速公路的养护、经营、服务、使用和管理", false⟩
def check_bc3d1024eb4a_2 := route domain_bc3d1024eb4a_2
theorem rule_bc3d1024eb4a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc3d1024eb4a_2 p c fact other = .included ↔ territory domain_bc3d1024eb4a_2 p c ∧
    fact domain_bc3d1024eb4a_2.subject = .yes ∧ (domain_bc3d1024eb4a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc3d1024eb4a_2 p c fact other
example : check_bc3d1024eb4a_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_bc3d1024eb4a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc3d1024eb4a_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
