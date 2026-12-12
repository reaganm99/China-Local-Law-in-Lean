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

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第三条　本市行政区域内城墙的规划、保护、利用及管理，适用本条例。
地域和事项 · 「本市行政区域内城墙的规划、保护、利用及管理，适用本条例。」
-/
def domain_36ace71d0dac_3 : Domain := ⟨"江苏省", "南京市", "城墙的规划、保护、利用及管理", false⟩
def check_36ace71d0dac_3 := route domain_36ace71d0dac_3
theorem rule_36ace71d0dac_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36ace71d0dac_3 p c fact other = .included ↔ territory domain_36ace71d0dac_3 p c ∧
    fact domain_36ace71d0dac_3.subject = .yes ∧ (domain_36ace71d0dac_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_36ace71d0dac_3 p c fact other
example : check_36ace71d0dac_3 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_36ace71d0dac_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36ace71d0dac_3 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第二十六条　市文化遗产保护行政主管部门履行下列职责：
（一）会同有关部门具体负责编制城墙保护规划，依法报批后公布实施；
（二）会同有关部门具体负责编制城墙利用方案、城墙参观游览区游客承载标准和游客分流预案，报市人民政府批准后公布实施；
（三）负责审查批准城墙合理利用活动的方案；
（四）依法查处违反城墙保护的行为；
（五）制定并监督实施城墙日常维修保养计划和重点修缮计划，组织城墙安全检查工作；
（六）指导和监督城墙保护管理机构开展保护、管理和利用工作；
（七）受理单位和个人对违反城墙保护行为的举报；
（八）法律、法规规定的其他职责。
分项义务 · 「市文化遗产保护行政主管部门履行下列职责：」
-/
def check_36ace71d0dac_26 := review .obligation 8
theorem rule_36ace71d0dac_26 (xs : List Item) :
    check_36ace71d0dac_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_36ace71d0dac_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_36ace71d0dac_26 (List.replicate 8 .yes) = .clear := by decide
example : check_36ace71d0dac_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_36ace71d0dac_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文
第二十八条　城墙保护管理机构履行下列职责：
（一）负责城墙的巡查、养护和保洁等管理工作；
（二）组织实施城墙修缮方案；
（三）组织城墙本体监测，对城墙保护范围和建设控制地带内可能影响城墙安全的活动进行风险评估并建立管理档案；
（四）制定城墙安全事故防范预案，落实安全防护措施；
（五）搜集、整理与城墙有关的文物、资料、实物并予以分类保护；
（六）开展城墙保护研究和交流。
分项义务 · 「城墙保护管理机构履行下列职责：」
-/
def check_36ace71d0dac_28 := review .obligation 6
theorem rule_36ace71d0dac_28 (xs : List Item) :
    check_36ace71d0dac_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_36ace71d0dac_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_36ace71d0dac_28 (List.replicate 6 .yes) = .clear := by decide
example : check_36ace71d0dac_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_36ace71d0dac_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文
第二条　本市行政区域内中小学、幼儿园用地的规划、建设和管理，适用本条例。
地域和事项 · 「本市行政区域内中小学、幼儿园用地的规划、建设和管理，适用本条例。」
-/
def domain_2b08650ee011_2 : Domain := ⟨"江苏省", "南京市", "中小学、幼儿园用地的规划、建设和管理", false⟩
def check_2b08650ee011_2 := route domain_2b08650ee011_2
theorem rule_2b08650ee011_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b08650ee011_2 p c fact other = .included ↔ territory domain_2b08650ee011_2 p c ∧
    fact domain_2b08650ee011_2.subject = .yes ∧ (domain_2b08650ee011_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b08650ee011_2 p c fact other
example : check_2b08650ee011_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_2b08650ee011_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b08650ee011_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文
第五条　国资监管机构履行下列职责：
（一）依法对国家出资企业履行资产收益、参与重大决策和选择管理者等出资人职责；
（二）指导和推进国有资本布局结构优化和国有及国有控股企业改革重组；
（三）指导和促进国有及国有控股企业建立健全现代企业制度，完善企业治理机制；
（四）建立健全企业国有资产监督管理制度，对制度的实施情况进行监督和评价；
（五）推进国有及国有控股企业落实经营投资责任，促进企业国有资产保值增值；
（六）向本级人民政府报告履行出资人职责和企业国有资产的运营、管理情况，接受其监督、评价和考核；
（七）法律、法规和本级人民政府确定的其他职责。
财政、监察、审计等部门按照职责，做好有关监督工作。
分项义务 · 「国资监管机构履行下列职责：」
-/
def check_7eb19cb50f17_5 := review .obligation 7
theorem rule_7eb19cb50f17_5 (xs : List Item) :
    check_7eb19cb50f17_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7eb19cb50f17_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7eb19cb50f17_5 (List.replicate 7 .yes) = .clear := by decide
example : check_7eb19cb50f17_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_7eb19cb50f17_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第二条　本市行政区域内的住宅物业管理及其监督活动，适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指住宅区内的业主，通过选聘物业服务企业对物业管理区域内的建筑物、构筑物及配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理及其监督活动，适用本条例。」
-/
def domain_0d36b2fd5de1_2 : Domain := ⟨"江苏省", "南京市", "的住宅物业管理及其监督活动", false⟩
def check_0d36b2fd5de1_2 := route domain_0d36b2fd5de1_2
theorem rule_0d36b2fd5de1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d36b2fd5de1_2 p c fact other = .included ↔ territory domain_0d36b2fd5de1_2 p c ∧
    fact domain_0d36b2fd5de1_2.subject = .yes ∧ (domain_0d36b2fd5de1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d36b2fd5de1_2 p c fact other
example : check_0d36b2fd5de1_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_0d36b2fd5de1_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d36b2fd5de1_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第十三条　筹备组成员应当符合下列条件：
（一）本人、配偶及其他直系亲属未在同一物业管理区域提供物业服务的企业任职；
（二）无索取、非法收受建设单位、物业服务企业的利益或者报酬等的不当行为；
（三）无不宜担任的其他情形。
筹备组中的业主成员还应当符合本条例第二十一条第一款规定的条件。
分项义务 · 「筹备组成员应当符合下列条件：」
-/
def check_0d36b2fd5de1_13 := review .obligation 3
theorem rule_0d36b2fd5de1_13 (xs : List Item) :
    check_0d36b2fd5de1_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0d36b2fd5de1_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0d36b2fd5de1_13 (List.replicate 3 .yes) = .clear := by decide
example : check_0d36b2fd5de1_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_0d36b2fd5de1_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第十九条　业主代表履行下列职责：
（一）在业主大会会议召开前就会议议题征集本小组业主意见，出席业主大会会议；
（二）组织开展本条例第十七条规定的业主小组议事权限所确定的活动，并将结果告知业主委员会；
（三）告知业主委员会本小组业主的有关意见和建议；
（四）建立本小组工作档案；
（五）业主大会议事规则规定的其他职责。
分项义务 · 「业主代表履行下列职责：」
-/
def check_0d36b2fd5de1_19 := review .obligation 5
theorem rule_0d36b2fd5de1_19 (xs : List Item) :
    check_0d36b2fd5de1_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0d36b2fd5de1_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0d36b2fd5de1_19 (List.replicate 5 .yes) = .clear := by decide
example : check_0d36b2fd5de1_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_0d36b2fd5de1_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第二十二条　业主委员会履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，定期书面向业主大会报告工作并在物业管理区域内显著位置向全体业主公布，接受业主质询；
（三）根据业主大会决定代表业主与业主大会选聘或者续聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督物业服务企业履行物业服务合同，协调处理物业管理活动中的相关问题；
（五）督促业主、物业使用人遵守管理规约，调解因物业使用、维护和管理产生的纠纷；
（六）组织和监督住宅专项维修资金的筹集和使用；
（七）根据管理规约和业主大会议事规则，决定共用部位、共用设施设备的经营方式，管理、使用并公布经营所得收益情况；
（八）配合街道办事处（镇人民政府）、居（村）民委员会、公安机关等做好住宅物业管理区域的社区建设、社会治安等工作；
（九）法律、法规规定或者业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_0d36b2fd5de1_22 := review .obligation 9
theorem rule_0d36b2fd5de1_22 (xs : List Item) :
    check_0d36b2fd5de1_22 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0d36b2fd5de1_22 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0d36b2fd5de1_22 (List.replicate 9 .yes) = .clear := by decide
example : check_0d36b2fd5de1_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_0d36b2fd5de1_22 (List.replicate 8 .no) = .wrongCount := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第三十七条　临时管理规约由建设单位按照市物业管理行政主管部门制发的统一示范文本制定，物业买受人在购房时签署。临时管理规约中应当载明下列事项：
（一）业主定期交纳物业费的义务；
（二）业主对房屋使用以及出租等规定；
（三）建设单位履行监督物业服务企业服务质量的义务；
（四）建设单位对物业服务企业服务质量的评估标准和评估办法等；
（五）建设单位更换前期物业服务企业的条件；
（六）共用部位、共用设施设备产生的供水、供电、供气、供热等费用的分摊方式；
（七）与住宅物业管理有关的其他事项。
临时管理规约应当报物业所在地的街道办事处（镇人民政府）备案。
分项义务 · 「临时管理规约中应当载明下列事项：」
-/
def check_0d36b2fd5de1_37 := review .obligation 7
theorem rule_0d36b2fd5de1_37 (xs : List Item) :
    check_0d36b2fd5de1_37 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0d36b2fd5de1_37 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0d36b2fd5de1_37 (List.replicate 7 .yes) = .clear := by decide
example : check_0d36b2fd5de1_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_0d36b2fd5de1_37 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第六十八条　市物业管理行政主管部门履行下列职责：
（一）负责全市物业管理活动的相关政策研究，建立和完善专业化、社会化、市场化、法治化的物业管理机制；
（二）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同、承接查验协议、装饰装修管理服务协议示范文本，会同专业经营单位制定相关委托协议示范文本；
（三）统筹全市住宅专项维修资金监管工作；
（四）建立完善分级培训辅导体系，促进业主自治和物业行业技术进步；
（五）指导、服务和监督各区开展物业管理行政监管工作；
（六）组建全市物业管理矛盾纠纷调解专家库，指导物业行业协会成立行业性专业性调解组织；
（七）建立并完善全市物业管理信息平台；
（八）制定业主大会指导规则、物业服务标准、首次业主大会会议筹备经费管理、统一招标投标、业主议事决策、信息公开公示、物业服务企业和项目负责人信用管理等配套实施办法；
（九）法律、法规规定的其他职责。
分项义务 · 「市物业管理行政主管部门履行下列职责：」
-/
def check_0d36b2fd5de1_68 := review .obligation 9
theorem rule_0d36b2fd5de1_68 (xs : List Item) :
    check_0d36b2fd5de1_68 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0d36b2fd5de1_68 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0d36b2fd5de1_68 (List.replicate 9 .yes) = .clear := by decide
example : check_0d36b2fd5de1_68 (List.replicate 9 .unknown) = .pending := by decide
example : check_0d36b2fd5de1_68 (List.replicate 8 .no) = .wrongCount := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第六十九条　区、江北新区物业管理行政主管部门履行下列职责：
（一）负责物业管理区域的划分、物业管理项目的区域备案、前期物业承接查验备案和物业服务合同备案；
（二）负责前期物业管理项目招标投标管理和住宅专项维修资金使用监管；
（三）定期开展物业服务质量专项检查，做好物业服务企业及从业人员的信用信息征集、核查和监管工作，并接受查询；
（四）组织开展辖区内物业管理项目调查，建立相关物业管理档案；
（五）指导、服务和监督辖区内街道办事处（镇人民政府）调处物业管理矛盾纠纷；
（六）责令限期改正或者撤销业主大会、业主委员会和物业管理委员会的违法决定；
（七）法律、法规规定的其他职责。
分项义务 · 「区、江北新区物业管理行政主管部门履行下列职责：」
-/
def check_0d36b2fd5de1_69 := review .obligation 7
theorem rule_0d36b2fd5de1_69 (xs : List Item) :
    check_0d36b2fd5de1_69 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0d36b2fd5de1_69 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0d36b2fd5de1_69 (List.replicate 7 .yes) = .clear := by decide
example : check_0d36b2fd5de1_69 (List.replicate 7 .unknown) = .pending := by decide
example : check_0d36b2fd5de1_69 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第七十条　街道办事处（镇人民政府）应当配备专门的管理人员，并履行下列职责：
（一）负责业主委员会备案；
（二）建立物业管理矛盾投诉调解机制，调解物业管理矛盾纠纷；
（三）指导、协助和监督辖区内业主组织开展业主大会筹备、业主委员会选举、物业服务企业选聘等自治活动，组织成立物业管理委员会；
（四）指导、协助和监督辖区内物业管理项目的移交和接管工作；
（五）责令限期改正或者撤销业主大会、业主委员会的违法决定；
（六）法律、法规规定的其他职责。
分项义务 · 「街道办事处（镇人民政府）应当配备专门的管理人员，并履行下列职责：」
-/
def check_0d36b2fd5de1_70 := review .obligation 6
theorem rule_0d36b2fd5de1_70 (xs : List Item) :
    check_0d36b2fd5de1_70 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0d36b2fd5de1_70 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0d36b2fd5de1_70 (List.replicate 6 .yes) = .clear := by decide
example : check_0d36b2fd5de1_70 (List.replicate 6 .unknown) = .pending := by decide
example : check_0d36b2fd5de1_70 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_3bb4f3e4859a_2 : Domain := ⟨"江苏省", "南京市", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_3bb4f3e4859a_2 := route domain_3bb4f3e4859a_2
theorem rule_3bb4f3e4859a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3bb4f3e4859a_2 p c fact other = .included ↔ territory domain_3bb4f3e4859a_2 p c ∧
    fact domain_3bb4f3e4859a_2.subject = .yes ∧ (domain_3bb4f3e4859a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3bb4f3e4859a_2 p c fact other
example : check_3bb4f3e4859a_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_3bb4f3e4859a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3bb4f3e4859a_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
原文
第九条　从事体育经营活动应当遵守下列规定：
（一）遵守法律法规，合法、合规经营；
（二）在经营场所显著位置公示项目或者服务的名称、收费标准、内容；
（三）落实安全主体责任，防范化解安全风险；
（四）做好体育设施和器材的维修保养；
（五）保护消费者知情权、隐私权和个人信息权益；
（六）为参加体育活动的老年人、残疾人等提供必要的帮助；
（七）及时制止违反体育经营场所规定的行为，维护体育经营场所的秩序；
（八）配合行政检查、执法。
分项义务 · 「从事体育经营活动应当遵守下列规定：」
-/
def check_74cb355ed501_9 := review .obligation 8
theorem rule_74cb355ed501_9 (xs : List Item) :
    check_74cb355ed501_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_74cb355ed501_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_74cb355ed501_9 (List.replicate 8 .yes) = .clear := by decide
example : check_74cb355ed501_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_74cb355ed501_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文
第二条　本市行政区域内供节水及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内供节水及其相关监督管理活动，适用本条例。」
-/
def domain_489c86034bc0_2 : Domain := ⟨"江苏省", "南京市", "供节水及其相关监督管理活动", false⟩
def check_489c86034bc0_2 := route domain_489c86034bc0_2
theorem rule_489c86034bc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_489c86034bc0_2 p c fact other = .included ↔ territory domain_489c86034bc0_2 p c ∧
    fact domain_489c86034bc0_2.subject = .yes ∧ (domain_489c86034bc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_489c86034bc0_2 p c fact other
example : check_489c86034bc0_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_489c86034bc0_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_489c86034bc0_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文
第四十六条　供水设施维护责任主体应当履行下列职责：
（一）对供水设施进行日常管理，保障设施完好；
（二）按照有关技术标准和规范对供水设施进行维护，保障设施正常运行；
（三）供水设施发生故障时，进行及时处置；
（四）法律、法规规定的其他职责。
分项义务 · 「供水设施维护责任主体应当履行下列职责：」
-/
def check_489c86034bc0_46 := review .obligation 4
theorem rule_489c86034bc0_46 (xs : List Item) :
    check_489c86034bc0_46 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_489c86034bc0_46 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_489c86034bc0_46 (List.replicate 4 .yes) = .clear := by decide
example : check_489c86034bc0_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_489c86034bc0_46 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文
第二条　本市行政区域内促进中医药传承创新发展等活动，适用本条例。
地域和事项 · 「本市行政区域内促进中医药传承创新发展等活动，适用本条例。」
-/
def domain_afaf7c9fd468_2 : Domain := ⟨"江苏省", "南京市", "促进中医药传承创新发展等活动", false⟩
def check_afaf7c9fd468_2 := route domain_afaf7c9fd468_2
theorem rule_afaf7c9fd468_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_afaf7c9fd468_2 p c fact other = .included ↔ territory domain_afaf7c9fd468_2 p c ∧
    fact domain_afaf7c9fd468_2.subject = .yes ∧ (domain_afaf7c9fd468_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_afaf7c9fd468_2 p c fact other
example : check_afaf7c9fd468_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_afaf7c9fd468_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_afaf7c9fd468_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第十六条　公共汽车停靠站的设置应当符合下列要求：
（一）同一线路站点间距一般为五百米至八百米，镇村公共汽车站点间距根据当地情况设置；
（二）同一站名的上、下行站点间距一般在一百米左右；
（三）在有条件的路段设置港湾式停靠站；
（四）不同线路的同一站点使用同一站名；
（五）站牌应当标明线路名称、首末班车时间、所在站点和沿途停靠站点的名称、开往方向等。
分项义务 · 「公共汽车停靠站的设置应当符合下列要求：」
-/
def check_ea838167428b_16 := review .obligation 5
theorem rule_ea838167428b_16 (xs : List Item) :
    check_ea838167428b_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ea838167428b_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ea838167428b_16 (List.replicate 5 .yes) = .clear := by decide
example : check_ea838167428b_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_ea838167428b_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第二十三条　企业申请参加公共客运经营权招标的，应当符合下列条件：
（一）具有符合运营要求的车辆或者相应的车辆购置资金；
（二）具有与运营业务相适应的驾驶员、管理人员和其他专业人员；
（三）具有与经营规模相适应的停车场所和配套设施或者具备相应的资金等保障条件；
（四）具有健全的运营服务和安全管理制度；
（五）法律、法规规定的其他条件。
个人申请参加出租汽车经营权招标的，应当符合国家规定的相应条件，并具有相应车辆购置资金或者符合运营要求的车辆。
分项义务 · 「企业申请参加公共客运经营权招标的，应当符合下列条件：」
-/
def check_ea838167428b_23 := review .obligation 5
theorem rule_ea838167428b_23 (xs : List Item) :
    check_ea838167428b_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ea838167428b_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ea838167428b_23 (List.replicate 5 .yes) = .clear := by decide
example : check_ea838167428b_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_ea838167428b_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第三十五条　公共汽车经营者应当遵守下列规定：
（一）按照运营协议组织运营；
（二）配备符合机动车安全运行要求和污染物排放标准的运营车辆；
（三）按照规定设置醒目的头牌、腰牌、尾牌；
（四）保持车辆整洁、设施完好；
（五）配置救生锤、灭火器等安全设备；
（六）在车厢内部醒目位置张贴线路示意图、乘客守则、禁烟标志和监督标签；
（七）装有空调设施的车辆在显著位置设置温度计，公布空调开启条件，定期维护车辆空调设施，保持空调正常使用；
（八）设置老、弱、病、残、孕专座；
（九）按照规定配备车辆智能化运营调度设施，并及时向运输管理机构提供运营数据。
分项义务 · 「公共汽车经营者应当遵守下列规定：」
-/
def check_ea838167428b_35 := review .obligation 9
theorem rule_ea838167428b_35 (xs : List Item) :
    check_ea838167428b_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ea838167428b_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ea838167428b_35 (List.replicate 9 .yes) = .clear := by decide
example : check_ea838167428b_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_ea838167428b_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第三十六条　公共汽车运营中，驾驶员应当遵守下列规定：
（一）按照核准的运营线路，正确及时播报线路名称、走向、停靠站点和相关提示语，依次进站，规范停靠；
（二）不得滞站、站外带客、溜站、拒载、中途甩客；
（三）因故不能继续运营时，及时向乘客说明原因，并安排乘客免费换乘同线路车辆；
（四）引导乘客有序乘车、文明让座；
（五）不得吸烟。
分项义务 · 「公共汽车运营中，驾驶员应当遵守下列规定：」
-/
def check_ea838167428b_36 := review .obligation 5
theorem rule_ea838167428b_36 (xs : List Item) :
    check_ea838167428b_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ea838167428b_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ea838167428b_36 (List.replicate 5 .yes) = .clear := by decide
example : check_ea838167428b_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_ea838167428b_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第三十九条　出租汽车经营者应当遵守下列规定：
（一）按照运营协议从事运营活动；
（二）不得擅自转让出租汽车经营权；
（三）按照规定和要求安装顶灯、计价器、电子货币刷卡器、车载定位终端、安全防护设施和音像采集设备，公布监督投诉电话；
（四）按照规定统一设置车身识别色、门标和头座套款式以及服务资格证展示位置；在车身外部规定位置标明经营者的名称、标识、编号；
（五）定期送检计价器；
（六）执行价格主管部门核定的收费标准并明码标价，使用税务部门制发的票据；
（七）保证车辆技术状况完好，建立车辆技术档案，按时进行车辆审验和车辆检测。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_ea838167428b_39 := review .obligation 7
theorem rule_ea838167428b_39 (xs : List Item) :
    check_ea838167428b_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ea838167428b_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ea838167428b_39 (List.replicate 7 .yes) = .clear := by decide
example : check_ea838167428b_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_ea838167428b_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第四十条　出租汽车运营中，驾驶员应当遵守下列规定：
（一）随车携带公共客运营运证，展示服务资格证；
（二）保持车容整洁卫生，禁止吸烟；
（三）使用计价器，并主动向乘客出具合法有效的车费票据；
（四）按照规定使用标志牌、标志灯，运营时间内不得拒载；
（五）在运营站点按照规定进站排队，服从调度，按序带客，不得私自揽客、站外带客；在出租汽车停靠站或者允许停车的路段停车上下客，不得滞留候客；
（六）按照合理路线或者乘客要求的路线行驶，未经乘客同意不得绕道行驶；
（七）严格执行合乘规定，正确折算车费；
（八）按照乘客意愿采用现金或者刷卡方式结算车费；
（九）使用按照规定安装的设备，并保持完好，损坏后及时报修；
（十）有违法行为或被投诉时，在规定期限内到指定地点接受调查处理。
分项义务 · 「出租汽车运营中，驾驶员应当遵守下列规定：」
-/
def check_ea838167428b_40 := review .obligation 10
theorem rule_ea838167428b_40 (xs : List Item) :
    check_ea838167428b_40 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ea838167428b_40 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ea838167428b_40 (List.replicate 10 .yes) = .clear := by decide
example : check_ea838167428b_40 (List.replicate 10 .unknown) = .pending := by decide
example : check_ea838167428b_40 (List.replicate 9 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第五十一条　交通运输行政主管部门履行下列职责：
（一）负责公共客运的资质管理；
（二）制定公共客运运营服务规范、设施管理规范；
（三）制定公共汽车乘客守则；
（四）建立服务质量考核制度，定期考核公共客运经营者并建立信用档案；
（五）法律、法规规定的其他职责。
分项义务 · 「交通运输行政主管部门履行下列职责：」
-/
def check_ea838167428b_51 := review .obligation 5
theorem rule_ea838167428b_51 (xs : List Item) :
    check_ea838167428b_51 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ea838167428b_51 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ea838167428b_51 (List.replicate 5 .yes) = .clear := by decide
example : check_ea838167428b_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_ea838167428b_51 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第五十四条　公安机关负责客运治安、道路交通安全管理，履行下列职责：
（一）指导和监督公共客运治安、道路交通安全防范工作，督促整改安全隐患；
（二）制定公共客运治安安全防范规章制度，指导公共客运从业人员的治安技能培训；
（三）调解公共客运治安纠纷，查处公共客运治安和刑事案件；
（四）督促公共客运经营者落实交通安全责任；
（五）设立警务查报站；
（六）查处妨碍公共客运驾驶的行为；
（七）查处利用摩托车违法从事公共客运经营的活动；
（八）法律、法规规定的其他职责。
分项义务 · 「公安机关负责客运治安、道路交通安全管理，履行下列职责：」
-/
def check_ea838167428b_54 := review .obligation 8
theorem rule_ea838167428b_54 (xs : List Item) :
    check_ea838167428b_54 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ea838167428b_54 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ea838167428b_54 (List.replicate 8 .yes) = .clear := by decide
example : check_ea838167428b_54 (List.replicate 8 .unknown) = .pending := by decide
example : check_ea838167428b_54 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文
第五十六条　运输管理机构履行下列职责：
（一）加强执法队伍建设，规范执法行为，提高执法人员业务素质；
（二）对公共客运运营情况和安全进行检查；
（三）负责公共客运设施维护保养的监督检查；
（四）查处公共客运市场违法运营行为；
（五）推行电子政务，实行信息公开，方便信息查询；
（六）法律、法规规定的其他职责。
分项义务 · 「运输管理机构履行下列职责：」
-/
def check_ea838167428b_56 := review .obligation 6
theorem rule_ea838167428b_56 (xs : List Item) :
    check_ea838167428b_56 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ea838167428b_56 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ea838167428b_56 (List.replicate 6 .yes) = .clear := by decide
example : check_ea838167428b_56 (List.replicate 6 .unknown) = .pending := by decide
example : check_ea838167428b_56 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文
第三十条　从事犬只养殖、交易、培训等经营活动，应当遵守下列规定：
（一）场所应当符合国家规定的防疫条件；
（二）除免疫、诊疗、培训、配种和交易外，不得将所养犬只带出饲养场所；
（三）除出生未满九十日的幼犬外，销售的犬只应当具有合法有效的犬只免疫证明；
（四）记载养殖、交易犬只的品种、数量和流向，并向公安部门备案；
（五）发现犬只染疫或者疑似染疫的，应当立即向当地畜牧兽医主管部门或者公安部门报告，并监护好现场，不得转移、出售和屠宰。
分项义务 · 「从事犬只养殖、交易、培训等经营活动，应当遵守下列规定：」
-/
def check_7856588b0f28_30 := review .obligation 5
theorem rule_7856588b0f28_30 (xs : List Item) :
    check_7856588b0f28_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7856588b0f28_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7856588b0f28_30 (List.replicate 5 .yes) = .clear := by decide
example : check_7856588b0f28_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_7856588b0f28_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文
第二条　本市行政区域内养老服务及其监督管理工作，适用本条例。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、家政服务、健康管理、康复护理、精神慰藉、文体娱乐以及紧急救援等服务。
地域和事项 · 「本市行政区域内养老服务及其监督管理工作，适用本条例。」
-/
def domain_bec7f38206cb_2 : Domain := ⟨"江苏省", "南京市", "养老服务及其监督管理工作", false⟩
def check_bec7f38206cb_2 := route domain_bec7f38206cb_2
theorem rule_bec7f38206cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bec7f38206cb_2 p c fact other = .included ↔ territory domain_bec7f38206cb_2 p c ∧
    fact domain_bec7f38206cb_2.subject = .yes ∧ (domain_bec7f38206cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bec7f38206cb_2 p c fact other
example : check_bec7f38206cb_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_bec7f38206cb_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bec7f38206cb_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文
第二条　本市行政区域内农村公路的规划、建设、养护和管理，适用本条例。
地域和事项 · 「本市行政区域内农村公路的规划、建设、养护和管理，适用本条例。」
-/
def domain_a7603b28a18e_2 : Domain := ⟨"江苏省", "南京市", "农村公路的规划、建设、养护和管理", false⟩
def check_a7603b28a18e_2 := route domain_a7603b28a18e_2
theorem rule_a7603b28a18e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a7603b28a18e_2 p c fact other = .included ↔ territory domain_a7603b28a18e_2 p c ∧
    fact domain_a7603b28a18e_2.subject = .yes ∧ (domain_a7603b28a18e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a7603b28a18e_2 p c fact other
example : check_a7603b28a18e_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_a7603b28a18e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a7603b28a18e_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文
第二条　本市行政区域内农田水利规划、建设、管理、保护等活动，适用本条例。
本条例所称农田水利，是指为防治农田旱、涝、渍等灾害，改善农业生产条件，实现农田高产、稳产，采取的灌溉、排涝、降渍等工程措施及其他相关措施。
地域和事项 · 「本市行政区域内农田水利规划、建设、管理、保护等活动，适用本条例。」
-/
def domain_48671c1c494c_2 : Domain := ⟨"江苏省", "南京市", "农田水利规划、建设、管理、保护等活动", false⟩
def check_48671c1c494c_2 := route domain_48671c1c494c_2
theorem rule_48671c1c494c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48671c1c494c_2 p c fact other = .included ↔ territory domain_48671c1c494c_2 p c ∧
    fact domain_48671c1c494c_2.subject = .yes ∧ (domain_48671c1c494c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48671c1c494c_2 p c fact other
example : check_48671c1c494c_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_48671c1c494c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48671c1c494c_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文
第十九条　农田水利工程管理主体履行下列职责：
（一）筹集农田水利工程的运行和管护经费；
（二）负责农田水利工程运行、管理、维修和养护并建立管护档案；
（三）开展农田水利工程日常巡查，及时制止违法行为；
（四）落实农田水利工程安全防护措施；
（五）法律、法规规定的其他职责。
分项义务 · 「农田水利工程管理主体履行下列职责：」
-/
def check_48671c1c494c_19 := review .obligation 5
theorem rule_48671c1c494c_19 (xs : List Item) :
    check_48671c1c494c_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_48671c1c494c_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_48671c1c494c_19 (List.replicate 5 .yes) = .clear := by decide
example : check_48671c1c494c_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_48671c1c494c_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文
第二条　本市行政区域内动物重大疫病强制免疫的活动，适用本条例。
本条例所称动物，是指家畜家禽和人工饲养、合法捕获的其他动物。
本条例所称动物重大疫病，是指禽流感、口蹄疫、猪瘟、猪蓝耳病、鸡新城疫、狂犬病等国家和省规定的严重危害养殖业生产和人体健康的动物疫病。
地域和事项 · 「本市行政区域内动物重大疫病强制免疫的活动，适用本条例。」
-/
def domain_7d869faea8dd_2 : Domain := ⟨"江苏省", "南京市", "动物重大疫病强制免疫的活动", false⟩
def check_7d869faea8dd_2 := route domain_7d869faea8dd_2
theorem rule_7d869faea8dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d869faea8dd_2 p c fact other = .included ↔ territory domain_7d869faea8dd_2 p c ∧
    fact domain_7d869faea8dd_2.subject = .yes ∧ (domain_7d869faea8dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d869faea8dd_2 p c fact other
example : check_7d869faea8dd_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_7d869faea8dd_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d869faea8dd_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文
第二条　本市行政区域内的华侨合法权益保护，适用本条例。
地域和事项 · 「本市行政区域内的华侨合法权益保护，适用本条例。」
-/
def domain_1e1b99f27bb0_2 : Domain := ⟨"江苏省", "南京市", "的华侨合法权益保护", false⟩
def check_1e1b99f27bb0_2 := route domain_1e1b99f27bb0_2
theorem rule_1e1b99f27bb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e1b99f27bb0_2 p c fact other = .included ↔ territory domain_1e1b99f27bb0_2 p c ∧
    fact domain_1e1b99f27bb0_2.subject = .yes ∧ (domain_1e1b99f27bb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e1b99f27bb0_2 p c fact other
example : check_1e1b99f27bb0_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_1e1b99f27bb0_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e1b99f27bb0_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文
第二条　本市行政区域内南朝陵墓石刻的保护、管理、利用、研究和文化传承等活动，适用本条例。
本条例所称南朝陵墓石刻，是指南朝帝后陵、王侯墓等的石刻、墓葬和相关陵园遗址等不可移动文物。保护对象具体包括：
（一）石兽、石柱、石碑等遗存；
（二）墓葬、神道、陵墙以及相关附属建（构）筑物等遗存；
（三）周边环境和历史风貌。
地域和事项 · 「本市行政区域内南朝陵墓石刻的保护、管理、利用、研究和文化传承等活动，适用本条例。」
-/
def domain_d871679cdd1c_2 : Domain := ⟨"江苏省", "南京市", "南朝陵墓石刻的保护、管理、利用、研究和文化传承等活动", false⟩
def check_d871679cdd1c_2 := route domain_d871679cdd1c_2
theorem rule_d871679cdd1c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d871679cdd1c_2 p c fact other = .included ↔ territory domain_d871679cdd1c_2 p c ∧
    fact domain_d871679cdd1c_2.subject = .yes ∧ (domain_d871679cdd1c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d871679cdd1c_2 p c fact other
example : check_d871679cdd1c_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_d871679cdd1c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d871679cdd1c_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第三条　本市行政区域内市场的规划、建设、开办、经营管理以及相关的监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内市场的规划、建设、开办、经营管理以及相关的监督管理活动，适用本条例。」
-/
def domain_6b0c94a089c5_3 : Domain := ⟨"江苏省", "南京市", "市场的规划、建设、开办、经营管理以及相关的监督管理活动", false⟩
def check_6b0c94a089c5_3 := route domain_6b0c94a089c5_3
theorem rule_6b0c94a089c5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b0c94a089c5_3 p c fact other = .included ↔ territory domain_6b0c94a089c5_3 p c ∧
    fact domain_6b0c94a089c5_3.subject = .yes ∧ (domain_6b0c94a089c5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b0c94a089c5_3 p c fact other
example : check_6b0c94a089c5_3 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_6b0c94a089c5_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b0c94a089c5_3 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文
第十六条　市场经营者应当履行下列义务：
（一）制定商品质量安全、环境卫生、消防安全、消费投诉处理、突发事件应急处置等市场管理制度并组织实施；
（二）查看场内经营者的营业执照、许可证件和其他有关证明文件是否齐全；
（三）督促场内经营者建立并执行进货检查验收、索票索证、进销货台账登记等制度；
（四）按照城市容貌标准和城市环境卫生质量标准履行市容环卫责任；
（五）督促场内经营者守法经营，维护市场经营秩序；
（六）法律、法规规定的其他义务。
分项义务 · 「市场经营者应当履行下列义务：」
-/
def check_6b0c94a089c5_16 := review .obligation 6
theorem rule_6b0c94a089c5_16 (xs : List Item) :
    check_6b0c94a089c5_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6b0c94a089c5_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6b0c94a089c5_16 (List.replicate 6 .yes) = .clear := by decide
example : check_6b0c94a089c5_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_6b0c94a089c5_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文
第二条　本市行政区域内国土空间规划的制定、实施，国土空间用途管制以及监督管理等活动，适用本条例。
本条例所称国土空间规划，是指融合主体功能区规划、土地利用规划、城乡规划等空间规划，对国土空间开发保护利用在空间和时间上作出的综合安排。
地域和事项 · 「本市行政区域内国土空间规划的制定、实施，国土空间用途管制以及监督管理等活动，适用本条例。」
-/
def domain_569a40208a01_2 : Domain := ⟨"江苏省", "南京市", "国土空间规划的制定、实施，国土空间用途管制以及监督管理等活动", false⟩
def check_569a40208a01_2 := route domain_569a40208a01_2
theorem rule_569a40208a01_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_569a40208a01_2 p c fact other = .included ↔ territory domain_569a40208a01_2 p c ∧
    fact domain_569a40208a01_2.subject = .yes ∧ (domain_569a40208a01_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_569a40208a01_2 p c fact other
example : check_569a40208a01_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_569a40208a01_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_569a40208a01_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文
第十三条　编制国土空间规划应当符合下列要求：
（一）遵守法律、法规和国家、省有关标准；
（二）下级国土空间规划服从上级国土空间规划；
（三）详细规划依据已批准的国土空间总体规划进行编制和修改；
（四）相关专项规划遵循国土空间总体规划，主要内容纳入详细规划，相关专项规划之间相互协调；
（五）规划编制成果落实到国土空间规划“一张图”上，并纳入国土空间基础信息平台。
科学编制国土空间规划，加强基础数据收集和分析，运用城市设计、大数据、人工智能等方法提升规划编制水平。
分项义务 · 「编制国土空间规划应当符合下列要求：」
-/
def check_569a40208a01_13 := review .obligation 5
theorem rule_569a40208a01_13 (xs : List Item) :
    check_569a40208a01_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_569a40208a01_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_569a40208a01_13 (List.replicate 5 .yes) = .clear := by decide
example : check_569a40208a01_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_569a40208a01_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文
第十五条　详细规划的编制和审批应当遵循下列规定：
（一）城镇开发边界内的详细规划，由市规划和自然资源行政主管部门组织编制，报市人民政府审批；
（二）城镇开发边界外的村庄规划，由镇人民政府或者街道办事处组织编制，可以以一个或者相邻几个行政村为单元统筹编制，经村民会议或者村民代表会议讨论同意，由市规划和自然资源行政主管部门技术论证后，报区人民政府审批；
（三）跨城镇开发边界的行政村，应当在区、镇（街）国土空间总体规划中明确规划编制单元，分别按照有关规定编制。
分项义务 · 「详细规划的编制和审批应当遵循下列规定：」
-/
def check_569a40208a01_15 := review .obligation 3
theorem rule_569a40208a01_15 (xs : List Item) :
    check_569a40208a01_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_569a40208a01_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_569a40208a01_15 (List.replicate 3 .yes) = .clear := by decide
example : check_569a40208a01_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_569a40208a01_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文
第二十条　依据国土空间规划，对农用地、生态空间、建设用地，以及农用地和未利用地转为建设用地实施分区分类用途管制制度。
国土空间用途管制应当符合下列要求：
（一）严守耕地和永久基本农田、生态保护红线、城镇开发边界等三条控制线；
（二）严格控制农用地转为建设用地，控制建设用地总量，对耕地实行特殊保护；
（三）严格控制生态空间转换为城镇空间和农业空间，对自然保护地、长江岸线、重要水源地、文物等实行特殊保护。
分项义务 · 「国土空间用途管制应当符合下列要求：」
-/
def check_569a40208a01_20 := review .obligation 3
theorem rule_569a40208a01_20 (xs : List Item) :
    check_569a40208a01_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_569a40208a01_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_569a40208a01_20 (List.replicate 3 .yes) = .clear := by decide
example : check_569a40208a01_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_569a40208a01_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文
第十二条　举行国家公祭仪式鸣放警报时，除了正在执行紧急任务的特种车辆、正在从事特种作业的人员以外，机动车、火车、船舶和其他人员应当遵守下列规定：
（一）在主城区道路上行驶的机动车停驶鸣笛致哀一分钟，火车、船舶同时鸣笛致哀；
（二）道路上的行人、公共场所的所有人员就地默哀一分钟；
（三）机关、企事业单位和人民团体工作人员、在校师生就地默哀一分钟。
分项义务 · 「举行国家公祭仪式鸣放警报时，除了正在执行紧急任务的特种车辆、正在从事特种作业的人员以外，机动车、火车、船舶和其他人员应当遵守下列规定：」
-/
def check_b818cb4a569f_12 := review .obligation 3
theorem rule_b818cb4a569f_12 (xs : List Item) :
    check_b818cb4a569f_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b818cb4a569f_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b818cb4a569f_12 (List.replicate 3 .yes) = .clear := by decide
example : check_b818cb4a569f_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_b818cb4a569f_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文
第三十六条　侵华日军南京大屠杀遇难同胞纪念馆应当发挥爱国主义教育作用，并履行下列职责：
（一）做好南京大屠杀死难者国家公祭仪式的有关保障工作；
（二）举办悼念南京大屠杀死难者的活动；
（三）举办纪念抗日战争中为反抗日本侵略、开展人道主义救援、维护历史正义、传播历史真相作出重要贡献的中外人士的活动；
（四）举办铭记南京大屠杀历史、珍爱和平等相关主题的展览、教育、传播和交流活动；
（五）开展南京大屠杀及相关主题的藏品征集和历史研究，抢救幸存者口述历史。
鼓励公证机构为侵华日军南京大屠杀遇难同胞纪念馆履行前款第五项职责无偿提供公证服务。
分项义务 · 「侵华日军南京大屠杀遇难同胞纪念馆应当发挥爱国主义教育作用，并履行下列职责：」
-/
def check_b818cb4a569f_36 := review .obligation 5
theorem rule_b818cb4a569f_36 (xs : List Item) :
    check_b818cb4a569f_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b818cb4a569f_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b818cb4a569f_36 (List.replicate 5 .yes) = .clear := by decide
example : check_b818cb4a569f_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_b818cb4a569f_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第七条　建设项目用地有下列情形之一的，应当进行考古调查、勘探：
（一）在地下文物埋藏区内和地下文物重点保护区内；
（二）在老城范围内；
（三）在老城范围外、主城范围内总用地面积三万平方米以上；
（四）在主城范围外总用地面积五万平方米以上；
（五）法律、法规规定的其他情形。
老城、主城的具体范围，根据《南京市历史文化名城保护规划》确定。
列举情形之一 · 「建设项目用地有下列情形之一的，应当进行考古调查、勘探：」
-/
def check_e5fb432bb24b_7 := review .alternative 5
theorem rule_e5fb432bb24b_7 (xs : List Item) :
    check_e5fb432bb24b_7 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e5fb432bb24b_7 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e5fb432bb24b_7 (List.replicate 5 .no) = .clear := by decide
example : check_e5fb432bb24b_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_e5fb432bb24b_7 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文
第十三条　申请考古调查、勘探的建设项目用地应当符合下列条件：
（一）具备明确的考古调查、勘探区域的边界桩点；
（二）无硬化地面、建筑垃圾或者应当拆除而未拆除的建（构）筑物；
（三）无妨碍考古工作的权属纠纷；
（四）清晰标识地下管线设施的具体位置；
（五）法律、法规规定的其他条件。
建设项目用地涉及河道、堤防、水库、铁路、轨道交通、道路等重要基础设施的，应当经相关行政主管部门批准或者征求相关行政主管部门意见，并提前做好安全防护措施。
分项义务 · 「申请考古调查、勘探的建设项目用地应当符合下列条件：」
-/
def check_e5fb432bb24b_13 := review .obligation 5
theorem rule_e5fb432bb24b_13 (xs : List Item) :
    check_e5fb432bb24b_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e5fb432bb24b_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e5fb432bb24b_13 (List.replicate 5 .yes) = .clear := by decide
example : check_e5fb432bb24b_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_e5fb432bb24b_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第二条　本市行政区域内地名的命名、更名、使用、标志设置及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内地名的命名、更名、使用、标志设置及相关管理活动，适用本条例。」
-/
def domain_607306b04582_2 : Domain := ⟨"江苏省", "南京市", "地名的命名、更名、使用、标志设置及相关管理活动", false⟩
def check_607306b04582_2 := route domain_607306b04582_2
theorem rule_607306b04582_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_607306b04582_2 p c fact other = .included ↔ territory domain_607306b04582_2 p c ∧
    fact domain_607306b04582_2.subject = .yes ∧ (domain_607306b04582_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_607306b04582_2 p c fact other
example : check_607306b04582_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_607306b04582_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_607306b04582_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第六条　地名主管部门应当履行下列职责：
（一）贯彻实施地名管理法律、法规；
（二）编制、组织实施地名规划；
（三）审核、承办地名的命名、更名、销名等工作；
（四）指导地名标志设置与管理；
（五）发布地名信息，推广标准地名，开展地名公共服务；
（六）保护历史地名，宣传地名文化；
（七）建立和管理地名档案，编纂地名工具书，开展地名资源开发利用和地名学术研究；
（八）依照本条例规定开展监督检查工作，查处违法行为。
分项义务 · 「地名主管部门应当履行下列职责：」
-/
def check_607306b04582_6 := review .obligation 8
theorem rule_607306b04582_6 (xs : List Item) :
    check_607306b04582_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_607306b04582_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_607306b04582_6 (List.replicate 8 .yes) = .clear := by decide
example : check_607306b04582_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_607306b04582_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文
第十条　地名的命名和更名应当符合下列规定：
（一）符合城市总体规划和地名规划，反映当地历史、地理、文化和经济特征，尊重当地居民意愿，名实相符，含义健康；
（二）镇、街道、建制村名称，台、站、港、场、桥梁等名称，应当与所在地的主地名一致；
（三）禁止使用外国地名命名地名；
（四）用字准确规范，避免重名、同音和使用生僻字；
（五）标准地名应当由专名和通名两部分组成，禁止单独使用通名词组作地名。
分项义务 · 「地名的命名和更名应当符合下列规定：」
-/
def check_607306b04582_10 := review .obligation 5
theorem rule_607306b04582_10 (xs : List Item) :
    check_607306b04582_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_607306b04582_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_607306b04582_10 (List.replicate 5 .yes) = .clear := by decide
example : check_607306b04582_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_607306b04582_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第十一条　城市治理委员会下设办公室，办公室设在市城市管理行政主管部门，负责城市治理委员会的日常工作，并履行下列职责：
（一）组织开展城市治理的监督考核工作，提出奖惩方案，报城市治理委员会批准后实施；
（二）组织、引导和协调公众参与城市治理相关工作；
（三）召集城市管理相关部门开展联合执法；
（四）完成市人民政府、城市治理委员会交办的其他工作。
分项义务 · 「城市治理委员会下设办公室，办公室设在市城市管理行政主管部门，负责城市治理委员会的日常工作，并履行下列职责：」
-/
def check_d8a6dd6de064_11 := review .obligation 4
theorem rule_d8a6dd6de064_11 (xs : List Item) :
    check_d8a6dd6de064_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d8a6dd6de064_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d8a6dd6de064_11 (List.replicate 4 .yes) = .clear := by decide
example : check_d8a6dd6de064_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_d8a6dd6de064_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第三十五条　住宅区范围内，任何单位和个人应当维护区域内的设施和环境，不得有下列行为：
（一）乱扔垃圾等影响住宅区环境卫生；
（二）擅自采摘、砍伐、移植花草树木；
（三）占用公用绿地种植蔬菜、果树；
（四）违反规定饲养动物；
（五）擅自在外墙上开门、开窗或者改变原有门窗位置、大小；
（六）擅自占用建筑物内楼道、分割地下停车场和公共车棚等业主共有区域；
（七）损坏或者擅自占用、改建物业共用部分，损坏或者擅自占用、移装共用设施设备；
（八）法律、法规禁止的其他行为。
有前款所列行为之一的，物业服务企业、业主委员会有权依照法律、法规以及管理规约，要求行为人停止侵害、消除危险、排除妨害、赔偿损失；业主、物业使用人有权投诉和举报；对侵害自己合法权益的行为，可以依法向人民法院提起诉讼；业主委员会对侵害业主共同利益的行为，可以依法向人民法院提起诉讼。
分项禁止 · 「住宅区范围内，任何单位和个人应当维护区域内的设施和环境，不得有下列行为：」
-/
def check_d8a6dd6de064_35 := review .prohibition 8
theorem rule_d8a6dd6de064_35 (xs : List Item) :
    check_d8a6dd6de064_35 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_d8a6dd6de064_35 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_d8a6dd6de064_35 (List.replicate 8 .no) = .clear := by decide
example : check_d8a6dd6de064_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_d8a6dd6de064_35 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文
第六十八条　有下列情形之一的，城市管理相关部门可以商请有关部门协助：
（一）独自行使职权不能实现行政目的的；
（二）自行调查执行公务所需要的事实资料不能取得的；
（三）执行公务所必需的文书、资料、信息为有关部门所掌握的；
（四）法律、法规将有关部门的认定结果作为行政执法前提条件的。
城市管理相关部门提出商请后，有关部门应当及时履行协助义务，不得推诿或者拒绝协助。因法定事由不能提供协助的，应当以书面形式告知请求部门并说明理由。
实施行政协助的，协助机关对协助行为承担责任；根据行政协助作出的行政行为，由商请部门承担责任。
列举情形之一 · 「有下列情形之一的，城市管理相关部门可以商请有关部门协助：」
-/
def check_d8a6dd6de064_68 := review .alternative 4
theorem rule_d8a6dd6de064_68 (xs : List Item) :
    check_d8a6dd6de064_68 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_d8a6dd6de064_68 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_d8a6dd6de064_68 (List.replicate 4 .no) = .clear := by decide
example : check_d8a6dd6de064_68 (List.replicate 4 .unknown) = .pending := by decide
example : check_d8a6dd6de064_68 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文
第二十三条　在城市道路设施范围内禁止下列行为：
（一）向路面排放腐蚀性污水和在铺装路面上进行有损路面的各种作业；
（二）擅自在人行道上停放和行驶机动车辆；
（三）擅自在非指定路段进行试刹车；
（四）擅自占用桥孔。
在桥梁安全保护范围内，不得擅自埋设管线、挖坑取土。
分项禁止 · 「在城市道路设施范围内禁止下列行为：」
-/
def check_bb4c8abab332_23 := review .prohibition 4
theorem rule_bb4c8abab332_23 (xs : List Item) :
    check_bb4c8abab332_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_bb4c8abab332_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_bb4c8abab332_23 (List.replicate 4 .no) = .clear := by decide
example : check_bb4c8abab332_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_bb4c8abab332_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文
第二十二条　企业事业单位和其他生产经营者有下列行为之一，造成或者可能造成严重大气污染，或者有关证据可能灭失、被隐匿的，生态环境主管部门和其他负有生态环境监督管理职责的部门可以依法对有关设施、设备、物品、场所、船舶、工具进行查封、扣押：
（一）在高污染燃料禁燃区燃用高污染燃料的；
（二）违反规定排放有毒有害大气污染物名录中所列有毒有害大气污染物或者持久性有机污染物的；
（三）未按照规定执行重污染天气应急削减措施排放大气污染物的；
（四）法律、法规规定的其他行为。
列举情形之一 · 「企业事业单位和其他生产经营者有下列行为之一，造成或者可能造成严重大气污染，或者有关证据可能灭失、被隐匿的，生态环境主管部门和其他负有生态环境监督管理职责的部门可以依法对有关设施、设备、物品、场所、船舶、工具进行查封、扣押：」
-/
def check_7be9f2a3a457_22 := review .alternative 4
theorem rule_7be9f2a3a457_22 (xs : List Item) :
    check_7be9f2a3a457_22 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7be9f2a3a457_22 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7be9f2a3a457_22 (List.replicate 4 .no) = .clear := by decide
example : check_7be9f2a3a457_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_7be9f2a3a457_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文
第四十六条　餐饮服务项目应当使用清洁低碳能源，排放油烟的餐饮服务项目还应当遵守下列规定：
（一）设置餐饮业专用烟道，专用烟道排放口的高度和位置不得影响周围生活、工作环境，油烟不得排入下水管道；
（二）安装使用油烟净化设施，油烟排放应当符合国家和地方标准，不得无序排放；
（三）法律、法规规定的其他要求。
分项义务 · 「餐饮服务项目应当使用清洁低碳能源，排放油烟的餐饮服务项目还应当遵守下列规定：」
-/
def check_7be9f2a3a457_46 := review .obligation 3
theorem rule_7be9f2a3a457_46 (xs : List Item) :
    check_7be9f2a3a457_46 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7be9f2a3a457_46 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7be9f2a3a457_46 (List.replicate 3 .yes) = .clear := by decide
example : check_7be9f2a3a457_46 (List.replicate 3 .unknown) = .pending := by decide
example : check_7be9f2a3a457_46 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文
第五条　秦淮区人民政府所属的风景名胜区管理机构负责风景名胜区的保护、利用和管理工作，具体履行下列职责：
（一）实施风景名胜区总体规划、详细规划、专项规划、特色街区规划、城市设计；
（二）建立健全风景名胜区管理制度，制定实施风景名胜区服务标准等规范；
（三）依法做好风景名胜区内相关建设项目和各类活动的审核工作；
（四）聚焦文化旅游创意和休闲旅游产业，提升风景名胜区业态品质，统筹风景名胜区重点片区的整体保护、有效更新、活化利用，推动文化旅游功能提升；
（五）依法负责风景名胜区旅游景点的监督管理，定期组织检查风景名胜资源保护、利用和管理情况，开展风景名胜区安全风险评估工作；
（六）协同有关行政主管部门优化旅游配套服务和改善游览条件，做好夜景灯光照明、店招标牌、店面装饰等日常管理工作，维护风景名胜区公共秩序、市场秩序和市容环境；
（七）负责权限范围内基础设施和公共服务设施的管养、运行和维护；
（八）建立风景名胜区投诉举报和纠纷调解机制，及时处理有关投诉、举报，依法查处或者协助查处风景名胜区违法行为；
（九）协调风景名胜区重大活动的属地保障工作；
（十）市人民政府、秦淮区人民政府赋予的其他职责。
分项义务 · 「秦淮区人民政府所属的风景名胜区管理机构负责风景名胜区的保护、利用和管理工作，具体履行下列职责：」
-/
def check_76c6519fcf02_5 := review .obligation 10
theorem rule_76c6519fcf02_5 (xs : List Item) :
    check_76c6519fcf02_5 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_76c6519fcf02_5 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_76c6519fcf02_5 (List.replicate 10 .yes) = .clear := by decide
example : check_76c6519fcf02_5 (List.replicate 10 .unknown) = .pending := by decide
example : check_76c6519fcf02_5 (List.replicate 9 .no) = .wrongCount := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第十二条　生产经营单位主要负责人除应当履行《中华人民共和国安全生产法》《江苏省安全生产条例》等规定的安全生产职责外，还应当履行下列职责：
（一）确定分管安全生产的负责人，配备安全生产管理人员；
（二）负责本单位全员安全生产责任制的监督考核；
（三）每季度至少主持召开一次安全生产会议，听取工作汇报，及时研究解决安全生产重大问题并如实记录；
（四）属于矿山、金属冶炼、建筑施工、运输和危险物品的生产、经营、储存、装卸等行业、领域的，每年向负有安全生产监督管理职责的部门提交本单位的安全生产工作情况报告。
分管安全生产的负责人协助主要负责人履行安全生产职责；其他负责人应当按照各自分工，负责其职责范围内的安全生产工作。
分项义务 · 「生产经营单位主要负责人除应当履行《中华人民共和国安全生产法》《江苏省安全生产条例》等规定的安全生产职责外，还应当履行下列职责：」
-/
def check_6ccc1caf355f_12 := review .obligation 4
theorem rule_6ccc1caf355f_12 (xs : List Item) :
    check_6ccc1caf355f_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6ccc1caf355f_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6ccc1caf355f_12 (List.replicate 4 .yes) = .clear := by decide
example : check_6ccc1caf355f_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_6ccc1caf355f_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文
第四十条　负有安全生产监督管理职责的部门根据安全生产权力和责任清单，履行下列监督管理职责：
（一）建立安全生产监督管理和行政执法责任制；
（二）分析主管行业、领域的安全生产形势，制定并落实有针对性的监督管理措施；
（三）制定本部门安全生产年度监督检查计划，组织对主管行业、领域生产经营单位的安全生产情况进行检查，督促治理重大事故隐患，依法处理安全生产违法行为；
（四）制定应急救援预案，定期组织演练；
（五）依法组织或者参与生产安全事故应急救援和调查处理，按照规定统计、上报事故调查处理情况，并对事故防范和整改措施落实情况进行监督检查；
（六）法律、法规和本级人民政府规定的其他职责。
分项义务 · 「负有安全生产监督管理职责的部门根据安全生产权力和责任清单，履行下列监督管理职责：」
-/
def check_6ccc1caf355f_40 := review .obligation 6
theorem rule_6ccc1caf355f_40 (xs : List Item) :
    check_6ccc1caf355f_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6ccc1caf355f_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6ccc1caf355f_40 (List.replicate 6 .yes) = .clear := by decide
example : check_6ccc1caf355f_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_6ccc1caf355f_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文
第二条　本市行政区域内开展家政服务活动，以及管理、规范和促进发展等相关工作，适用本条例。
本条例所称家政服务，是指以家庭为服务对象，在家庭成员住所或者约定场所提供照护、保洁、烹饪等满足家庭日常生活需求的有偿服务活动。
本条例所称家政服务机构，是指依法设立，从事家政服务经营活动的法人、非法人组织和个体工商户，包括与消费者直接订立家政服务合同并指派人员提供服务的员工制家政服务机构，以及与消费者订立合同并提供中介服务的家政服务中介机构等。
本条例所称家政服务人员，是指通过家政服务机构指派或者介绍以及其他途径与消费者达成合意，按照家政服务合同约定提供家政服务的人员。
地域和事项 · 「本市行政区域内开展家政服务活动，以及管理、规范和促进发展等相关工作，适用本条例。」
-/
def domain_592ed8f3fb06_2 : Domain := ⟨"江苏省", "南京市", "开展家政服务活动，以及管理、规范和促进发展等相关工作", false⟩
def check_592ed8f3fb06_2 := route domain_592ed8f3fb06_2
theorem rule_592ed8f3fb06_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_592ed8f3fb06_2 p c fact other = .included ↔ territory domain_592ed8f3fb06_2 p c ∧
    fact domain_592ed8f3fb06_2.subject = .yes ∧ (domain_592ed8f3fb06_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_592ed8f3fb06_2 p c fact other
example : check_592ed8f3fb06_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_592ed8f3fb06_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_592ed8f3fb06_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文
第十条　家政服务机构招用家政服务人员或者为家政服务人员介绍家政服务工作，应当遵守下列规定：
（一）查验其有效身份证件、技能证明、体检结论等，了解其从业经历、专业特长、身体状况；
（二）如实向消费者、家政服务人员告知家政服务相关信息；
（三）开展服务技能培训和安全教育，并保留相关记录；
（四）接受并协调解决消费者、家政服务人员的投诉；
（五）法律、法规的其他规定。
分项义务 · 「家政服务机构招用家政服务人员或者为家政服务人员介绍家政服务工作，应当遵守下列规定：」
-/
def check_592ed8f3fb06_10 := review .obligation 5
theorem rule_592ed8f3fb06_10 (xs : List Item) :
    check_592ed8f3fb06_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_592ed8f3fb06_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_592ed8f3fb06_10 (List.replicate 5 .yes) = .clear := by decide
example : check_592ed8f3fb06_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_592ed8f3fb06_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文
第十五条　家政服务人员应当遵守下列规定：
（一）如实向家政服务机构、消费者提供本人的身份信息、健康状况、从业经历、服务技能等情况；
（二）按照规定或者约定参加体检；
（三）按照家政服务合同约定和家政服务机构要求提供服务，遵守职业规范；
（四）法律、法规的其他规定。
分项义务 · 「家政服务人员应当遵守下列规定：」
-/
def check_592ed8f3fb06_15 := review .obligation 4
theorem rule_592ed8f3fb06_15 (xs : List Item) :
    check_592ed8f3fb06_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_592ed8f3fb06_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_592ed8f3fb06_15 (List.replicate 4 .yes) = .clear := by decide
example : check_592ed8f3fb06_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_592ed8f3fb06_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文
第四十条　未依法取得律师事务所执业许可、律师执业许可的法人、非法人组织、自然人，不得有下列行为：
（一）从事法律、法规规定专属律师开展的业务；
（二）擅自使用与律师事务所名称、标识、网站、网页等相同或者相似的信息；
（三）以律师事务所或者律师名义从事法律服务；
（四）法律、法规禁止的其他行为。
司法行政、市场监督管理、民政等有关部门应当按照各自职责对从事法律咨询服务的市场主体、社会团体加强监督管理，规范法律服务市场秩序。
分项禁止 · 「未依法取得律师事务所执业许可、律师执业许可的法人、非法人组织、自然人，不得有下列行为：」
-/
def check_b837f99564d0_40 := review .prohibition 4
theorem rule_b837f99564d0_40 (xs : List Item) :
    check_b837f99564d0_40 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_b837f99564d0_40 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_b837f99564d0_40 (List.replicate 4 .no) = .clear := by decide
example : check_b837f99564d0_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_b837f99564d0_40 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第十一条　禁止实施下列危害或者可能危害房屋结构安全的行为：
（一）装饰装修拆改房屋主要承重构件、抗震措施、防火措施的；
（二）超过设计标准增大荷载的；
（三）未采取安全保障措施，紧邻或者穿越房屋基础进行深基坑、地下工程等施工的；
（四）法律、法规禁止的其他行为。
分项禁止 · 「禁止实施下列危害或者可能危害房屋结构安全的行为：」
-/
def check_6d2f56e34b06_11 := review .prohibition 4
theorem rule_6d2f56e34b06_11 (xs : List Item) :
    check_6d2f56e34b06_11 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_6d2f56e34b06_11 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_6d2f56e34b06_11 (List.replicate 4 .no) = .clear := by decide
example : check_6d2f56e34b06_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_6d2f56e34b06_11 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第二十条　房屋有下列情形之一的，房屋使用安全责任人应当按照规定委托房屋安全鉴定单位进行安全鉴定：
（一）地基基础或者结构构件出现明显下沉、裂缝、变形、损坏、腐蚀等异常情况后仍需继续使用的；
（二）达到设计使用年限继续使用的；
（三）车站、商场、医院等人员密集场所房屋达到设计使用年限三分之二的，应当至少每五年进行一次安全鉴定。
房屋安全行政主管部门发现有本条规定情形的房屋，应当及时告知房屋使用安全责任人按照规定委托鉴定；拒不委托鉴定的，区相关部门可以根据公共安全需要组织鉴定。
列举情形之一 · 「房屋有下列情形之一的，房屋使用安全责任人应当按照规定委托房屋安全鉴定单位进行安全鉴定：」
-/
def check_6d2f56e34b06_20 := review .alternative 3
theorem rule_6d2f56e34b06_20 (xs : List Item) :
    check_6d2f56e34b06_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6d2f56e34b06_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6d2f56e34b06_20 (List.replicate 3 .no) = .clear := by decide
example : check_6d2f56e34b06_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_6d2f56e34b06_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第二十三条　委托房屋安全鉴定应当提供下列材料：
（一）房屋安全鉴定委托书；
（二）委托人的身份证明；
（三）房屋权属证明或者对被鉴定房屋有相关民事权利的证明；
（四）房屋原设计、竣工文件或者其他证明材料；
（5） 法律、法规规定的其他材料。
分项义务 · 「委托房屋安全鉴定应当提供下列材料：」
-/
def check_6d2f56e34b06_23 := review .obligation 4
theorem rule_6d2f56e34b06_23 (xs : List Item) :
    check_6d2f56e34b06_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6d2f56e34b06_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6d2f56e34b06_23 (List.replicate 4 .yes) = .clear := by decide
example : check_6d2f56e34b06_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_6d2f56e34b06_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第五十五条　市房屋安全行政主管部门履行下列职责：
（一）负责全市房屋使用安全管理工作的统筹和政策研究，制定相关政策和标准；
（二）建立全市房屋使用安全信息管理平台；
（三）建立房屋安全鉴定单位、加固设计（施工）单位、白蚁防治单位名录库，并及时更新向社会公开；
（四）组织编制全市房屋安全应急预案，配合市、区人民政府做好重大房屋安全应急处置工作；
（五）指导、服务和监督各区开展房屋使用安全管理工作；
（六）法律、法规规定的其他职责。
分项义务 · 「市房屋安全行政主管部门履行下列职责：」
-/
def check_6d2f56e34b06_55 := review .obligation 6
theorem rule_6d2f56e34b06_55 (xs : List Item) :
    check_6d2f56e34b06_55 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6d2f56e34b06_55 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6d2f56e34b06_55 (List.replicate 6 .yes) = .clear := by decide
example : check_6d2f56e34b06_55 (List.replicate 6 .unknown) = .pending := by decide
example : check_6d2f56e34b06_55 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第五十六条　区房屋安全行政主管部门在辖区内履行下列职责：
（一）实施房屋结构变动安全许可审批；
（二）定期组织房屋使用安全检查；
（三）组织开展危险房屋巡查，督促房屋使用安全责任人及时进行危险房屋治理；
（四）负责既有建筑幕墙维护检修的监督管理，督促安全维护人、物业服务企业或者其他管理人开展日常维护巡查工作；
（五）组织编制房屋安全应急预案，按照规定做好房屋安全应急处置工作；
（六）依法查处房屋安全违法违规行为；
（七）宣传房屋使用安全和白蚁防治知识；
（八）指导和监督镇人民政府、街道办事处、社区居（村）民委员会、物业服务企业开展房屋使用安全的管理、服务工作；
（九）法律、法规规定的其他职责。
分项义务 · 「区房屋安全行政主管部门在辖区内履行下列职责：」
-/
def check_6d2f56e34b06_56 := review .obligation 9
theorem rule_6d2f56e34b06_56 (xs : List Item) :
    check_6d2f56e34b06_56 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6d2f56e34b06_56 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6d2f56e34b06_56 (List.replicate 9 .yes) = .clear := by decide
example : check_6d2f56e34b06_56 (List.replicate 9 .unknown) = .pending := by decide
example : check_6d2f56e34b06_56 (List.replicate 8 .no) = .wrongCount := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文
第五十七条　镇人民政府、街道办事处在辖区内履行下列职责：
（一）协助区房屋安全行政主管部门开展房屋使用安全日常管理工作；
（二）将房屋使用安全管理纳入物业管理联席会议，建立房屋使用安全管理投诉协调机制；
（三）负责村镇建设规划用地、规划设计环节初审工作；
（四）开展房屋安全巡查，及时对危险房屋治理消险情况进行监督，建立房屋安全管理档案；
（五）法律、法规规定的其他职责。
分项义务 · 「镇人民政府、街道办事处在辖区内履行下列职责：」
-/
def check_6d2f56e34b06_57 := review .obligation 5
theorem rule_6d2f56e34b06_57 (xs : List Item) :
    check_6d2f56e34b06_57 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6d2f56e34b06_57 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6d2f56e34b06_57 (List.replicate 5 .yes) = .clear := by decide
example : check_6d2f56e34b06_57 (List.replicate 5 .unknown) = .pending := by decide
example : check_6d2f56e34b06_57 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文
第二十一条　申请技术合同认定登记，应当提交下列材料：
（一）技术合同登记表；
（二）技术合同原件。
以数据电文形式订立的技术合同，申请认定登记的，应当出具纸质的合同文本。
分项义务 · 「申请技术合同认定登记，应当提交下列材料：」
-/
def check_6746d94ace10_21 := review .obligation 2
theorem rule_6746d94ace10_21 (xs : List Item) :
    check_6746d94ace10_21 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_6746d94ace10_21 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_6746d94ace10_21 (List.replicate 2 .yes) = .clear := by decide
example : check_6746d94ace10_21 (List.replicate 2 .unknown) = .pending := by decide
example : check_6746d94ace10_21 (List.replicate 1 .no) = .wrongCount := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第三十五条　排水设施维护责任主体应当履行下列职责：
（一）按照有关技术标准和规范对排水设施进行维护，保证设施完好和正常运行；
（二）对排水设施进行日常巡查，每年汛期之前进行全面检修，确保设施安全运行；
（三）定期清淤，清理排水河道范围内的垃圾，保持排水河道清洁；
（四）排水设施发生积水、泵站故障、管道破裂的，应当及时抢修，同时报告排水设施管理机构，并在现场设置明显标志和采取安全防护措施；
（五）依法应当履行的其他职责。
分项义务 · 「排水设施维护责任主体应当履行下列职责：」
-/
def check_6c0d80ebec7c_35 := review .obligation 5
theorem rule_6c0d80ebec7c_35 (xs : List Item) :
    check_6c0d80ebec7c_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6c0d80ebec7c_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6c0d80ebec7c_35 (List.replicate 5 .yes) = .clear := by decide
example : check_6c0d80ebec7c_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_6c0d80ebec7c_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文
第三十九条　任何单位和个人不得从事下列危害排水设施的行为：
（一）损毁、盗窃排水设施；
（二）违法堵塞、占压、穿凿、拆卸、移动排水设施；
（三）向排水设施倾倒泥浆、垃圾、渣土等废弃物；
（四）向排水设施排放有毒有害、易燃易爆等物质；
（五）擅自向排水设施加压排放污水；
（六）覆盖排水河道、擅自填河造地；
（七）违法利用排水河道从事养殖、餐饮等经营活动；
（八）法律、法规规定的损害排水设施的其他行为。
分项禁止 · 「任何单位和个人不得从事下列危害排水设施的行为：」
-/
def check_6c0d80ebec7c_39 := review .prohibition 8
theorem rule_6c0d80ebec7c_39 (xs : List Item) :
    check_6c0d80ebec7c_39 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_6c0d80ebec7c_39 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_6c0d80ebec7c_39 (List.replicate 8 .no) = .clear := by decide
example : check_6c0d80ebec7c_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_6c0d80ebec7c_39 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文
第十五条　政府投资建设项目审计应当包括下列事项：
（一）基本建设程序和项目建设、管理制度以及投资控制计划等执行情况；
（二）项目概（预）算编制、审批、执行和调整变动情况；
（三）设备、物资和材料采购情况；
（四）土地和房屋征收补偿情况；
（五）招标投标程序和执行情况；
（六）合同签订、履行和变更情况；
（七）财务管理和会计核算情况；
（八）工程（造价）结算和竣工决算情况；
（九）项目投资绩效情况；
（十）法律、法规规定需要审计的其他事项。
分项义务 · 「政府投资建设项目审计应当包括下列事项：」
-/
def check_b57331b048d5_15 := review .obligation 10
theorem rule_b57331b048d5_15 (xs : List Item) :
    check_b57331b048d5_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_b57331b048d5_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_b57331b048d5_15 (List.replicate 10 .yes) = .clear := by decide
example : check_b57331b048d5_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_b57331b048d5_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文
第九条　教育督导委员会及其教育督导室（以下统称教育督导机构）在本级人民政府、江北新区管理机构领导下依法独立行使教育督导职能，履行下列职责：
（一）规划、组织实施教育督导工作，制定教育督导实施方案和有关制度；
（二）对本级人民政府的有关部门、下级人民政府及其有关部门落实教育法律、法规、国家教育方针、政策以及省、市工作部署情况进行督导；
（三）按照管理权限对学校的教育教学工作进行督导；
（四）对教育发展状况和教育质量组织开展评估、监测；
（五）组织开展教育督导岗位培训；
（六）对督学实施分类考核并按照规定表彰、奖励；
（七）法律、法规规定和市人民政府确定的其他职责。
分项义务 · 「教育督导委员会及其教育督导室（以下统称教育督导机构）在本级人民政府、江北新区管理机构领导下依法独立行使教育督导职能，履行下列职责：」
-/
def check_b2eec7f81bf0_9 := review .obligation 7
theorem rule_b2eec7f81bf0_9 (xs : List Item) :
    check_b2eec7f81bf0_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b2eec7f81bf0_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b2eec7f81bf0_9 (List.replicate 7 .yes) = .clear := by decide
example : check_b2eec7f81bf0_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_b2eec7f81bf0_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_df0d94c62513_2 : Domain := ⟨"江苏省", "南京市", "文明行为促进工作", false⟩
def check_df0d94c62513_2 := route domain_df0d94c62513_2
theorem rule_df0d94c62513_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df0d94c62513_2 p c fact other = .included ↔ territory domain_df0d94c62513_2 p c ∧
    fact domain_df0d94c62513_2.subject = .yes ∧ (domain_df0d94c62513_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df0d94c62513_2 p c fact other
example : check_df0d94c62513_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_df0d94c62513_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df0d94c62513_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文
第二十条　旅行社导游人员进行导游活动，应当遵守下列规定：
（一）佩带全国统一的导游证；
（二）持有所服务的旅行社签发的任务派遣单或者接团计划书；
（三）向旅游者讲解旅游地的人文和自然情况，介绍风土人情和习俗，讲解内容应文明、健康；
（四）按照规定的行程安排旅游者的旅行和游览活动，不得违反合同约定增加、减少游览项目，改变行程计划中的景点、餐饮点和购物点，增加收费项目；
（五）如遇特殊情况需改变旅行和游览计划，应当按照合同约定征得多数旅游者和旅行社的同意；
（六）不得擅自离团或者中止导游活动；
（七）不得向旅游者兜售物品或者购买旅游者的物品；
（八）不得以明示或者暗示的方式向旅游者索要小费；
（九）不得欺骗、强迫旅游者消费或者与经营者串通欺骗、强迫旅游者消费。
分项义务 · 「旅行社导游人员进行导游活动，应当遵守下列规定：」
-/
def check_8467310cf4b0_20 := review .obligation 9
theorem rule_8467310cf4b0_20 (xs : List Item) :
    check_8467310cf4b0_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8467310cf4b0_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8467310cf4b0_20 (List.replicate 9 .yes) = .clear := by decide
example : check_8467310cf4b0_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_8467310cf4b0_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文
第二条　本市行政区域内旅游规划和发展、促进和服务、经营和安全及相关监督管理，适用本条例。
地域和事项 · 「本市行政区域内旅游规划和发展、促进和服务、经营和安全及相关监督管理，适用本条例。」
-/
def domain_f4392cc579cb_2 : Domain := ⟨"江苏省", "南京市", "旅游规划和发展、促进和服务、经营和安全及相关监督管理", false⟩
def check_f4392cc579cb_2 := route domain_f4392cc579cb_2
theorem rule_f4392cc579cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4392cc579cb_2 p c fact other = .included ↔ territory domain_f4392cc579cb_2 p c ∧
    fact domain_f4392cc579cb_2.subject = .yes ∧ (domain_f4392cc579cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4392cc579cb_2 p c fact other
example : check_f4392cc579cb_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_f4392cc579cb_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4392cc579cb_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文
第十条　市、区未成年人保护委员会办公室履行下列职责：
（一）制定、完善未成年人保护工作的政策、制度，并向有关部门提出意见、建议；
（二）研究、拟定保护未成年人合法权益的计划、措施，报未成年人保护委员会批准后实施；
（三）联系、协调未成年人保护委员会成员单位开展工作，建立协调合作和信息共享机制，实现未成年人保护的有效衔接；
（四）组织开展对未成年人保护委员会成员单位的考核工作，提出奖惩方案，报未成年人保护委员会批准后实施；
（五）组织、引导公众参与未成年人保护相关工作；
（六）完成本级人民政府、未成年人保护委员会交办的其他工作。
分项义务 · 「市、区未成年人保护委员会办公室履行下列职责：」
-/
def check_5e2eff7eb2ce_10 := review .obligation 6
theorem rule_5e2eff7eb2ce_10 (xs : List Item) :
    check_5e2eff7eb2ce_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5e2eff7eb2ce_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5e2eff7eb2ce_10 (List.replicate 6 .yes) = .clear := by decide
example : check_5e2eff7eb2ce_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_5e2eff7eb2ce_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文
第二条　本条例适用于本市行政区域内森林火灾的预防和扑救工作。
地域和事项 · 「本条例适用于本市行政区域内森林火灾的预防和扑救工作。」
-/
def domain_70f6535ed6b5_2 : Domain := ⟨"江苏省", "南京市", "森林火灾的预防和扑救工作", false⟩
def check_70f6535ed6b5_2 := route domain_70f6535ed6b5_2
theorem rule_70f6535ed6b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70f6535ed6b5_2 p c fact other = .included ↔ territory domain_70f6535ed6b5_2 p c ∧
    fact domain_70f6535ed6b5_2.subject = .yes ∧ (domain_70f6535ed6b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70f6535ed6b5_2 p c fact other
example : check_70f6535ed6b5_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_70f6535ed6b5_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70f6535ed6b5_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文
第七条　森林消防管理部门应当履行下列职责：
（一）进行森林消防宣传，开展群众性预防森林火灾工作；
（二）制定森林扑火预案，建立和完善森林消防制度，督促林区单位建立、落实森林消防安全责任制；
（三）督促林区单位依法建立护林员队伍，并对护林工作进行检查和指导；
（四）依法建立和完善森林消防队伍体系，组织、指导和培训森林消防队伍，开展森林消防演练；
（五）对森林消防设施、设备的建设、配备和维护进行监督；
（六）组织森林消防安全检查，消除火灾隐患；
（七）受理有关森林消防工作的投诉，依法查处违反森林消防法律法规的行为；
（八）法律法规规定的其他职责。
分项义务 · 「森林消防管理部门应当履行下列职责：」
-/
def check_70f6535ed6b5_7 := review .obligation 8
theorem rule_70f6535ed6b5_7 (xs : List Item) :
    check_70f6535ed6b5_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_70f6535ed6b5_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_70f6535ed6b5_7 (List.replicate 8 .yes) = .clear := by decide
example : check_70f6535ed6b5_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_70f6535ed6b5_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文
第十二条　各级森林消防指挥部应当确定重点林区首席消防员。首席消防员应当熟悉本地区森林植被、地形地貌，精通森林防火业务并具有丰富实践经验。
首席消防员应当履行下列职责：
（一）负责林区消防的日常管理和检查工作；
（二）林区初现火情时，立即组织扑救；
（三）为指挥部扑火决策提供方案。
火灾现场领导应当尊重和听取首席消防员的意见。
分项义务 · 「首席消防员应当履行下列职责：」
-/
def check_70f6535ed6b5_12 := review .obligation 3
theorem rule_70f6535ed6b5_12 (xs : List Item) :
    check_70f6535ed6b5_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_70f6535ed6b5_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_70f6535ed6b5_12 (List.replicate 3 .yes) = .clear := by decide
example : check_70f6535ed6b5_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_70f6535ed6b5_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文
第二条　本市行政区域内的残疾人保障工作，适用本条例。
地域和事项 · 「本市行政区域内的残疾人保障工作，适用本条例。」
-/
def domain_b6dd69a2af10_2 : Domain := ⟨"江苏省", "南京市", "的残疾人保障工作", false⟩
def check_b6dd69a2af10_2 := route domain_b6dd69a2af10_2
theorem rule_b6dd69a2af10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6dd69a2af10_2 p c fact other = .included ↔ territory domain_b6dd69a2af10_2 p c ∧
    fact domain_b6dd69a2af10_2.subject = .yes ∧ (domain_b6dd69a2af10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6dd69a2af10_2 p c fact other
example : check_b6dd69a2af10_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_b6dd69a2af10_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6dd69a2af10_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文
第二条　本市行政区域内新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理活动，适用本条例。
本条例所称民用建筑，是指居住建筑和公共建筑，以及工业建设项目中的办公和生活辅助建筑。
本条例所称民用建筑节能，是指在民用建筑的规划、设计、建设、使用过程中，执行民用建筑节能标准，保证民用建筑使用功能和室内热环境质量，提高建筑用能系统运行效果，降低能源消耗的活动。
地域和事项 · 「本市行政区域内新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理活动，适用本条例。」
-/
def domain_4ac63fd6c002_2 : Domain := ⟨"江苏省", "南京市", "新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理活动", false⟩
def check_4ac63fd6c002_2 := route domain_4ac63fd6c002_2
theorem rule_4ac63fd6c002_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ac63fd6c002_2 p c fact other = .included ↔ territory domain_4ac63fd6c002_2 p c ∧
    fact domain_4ac63fd6c002_2.subject = .yes ∧ (domain_4ac63fd6c002_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ac63fd6c002_2 p c fact other
example : check_4ac63fd6c002_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_4ac63fd6c002_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ac63fd6c002_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文
第三十六条　水行政主管部门履行下列职责：
（一）宣传、贯彻水库管理和保护法律、法规；
（二）编制水库名册，公布水库主管单位；
（三）监督检查水库的建设维护、安全运行、开发利用和水资源保护，依法查处违法行为；
（四）指导防汛、抗洪、抗旱和水库调度工作，依法调处水事纠纷；
（五）对水库风景区的监督管理；
（六）依法应当履行的其他职责。
分项义务 · 「水行政主管部门履行下列职责：」
-/
def check_92795730f937_36 := review .obligation 6
theorem rule_92795730f937_36 (xs : List Item) :
    check_92795730f937_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_92795730f937_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_92795730f937_36 (List.replicate 6 .yes) = .clear := by decide
example : check_92795730f937_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_92795730f937_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文
第三十七条　水库主管单位履行下列职责：
（一）建立健全水库安全管理制度，编制水库管理和保护规划、水库大坝安全管理应急预案；
（二）建设并完善水库防洪设施、防汛通信、预报警报系统；
（三）指导并监督检查水库管理单位履行职责；
（四）依法应当履行的其他职责。
分项义务 · 「水库主管单位履行下列职责：」
-/
def check_92795730f937_37 := review .obligation 4
theorem rule_92795730f937_37 (xs : List Item) :
    check_92795730f937_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_92795730f937_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_92795730f937_37 (List.replicate 4 .yes) = .clear := by decide
example : check_92795730f937_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_92795730f937_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文
第三十八条　水库管理单位履行下列职责：
（一）遵守水库管理规范要求和操作规程，落实水库安全管理制度，负责工程检查和观测工作；
（二）保证水库以及附属设施、设备完好和正常运行；
（三）及时报告雨情、水情和工程安全状况，执行水库运行调度方案和防汛抗洪指令；
（四）开展水库日常巡查，制止违法行为；
（五）依法应当履行的其他职责。
分项义务 · 「水库管理单位履行下列职责：」
-/
def check_92795730f937_38 := review .obligation 5
theorem rule_92795730f937_38 (xs : List Item) :
    check_92795730f937_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_92795730f937_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_92795730f937_38 (List.replicate 5 .yes) = .clear := by decide
example : check_92795730f937_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_92795730f937_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文
第二条　本市行政区域内的水污染控制和治理、水资源保护和利用、饮用水水源地等特殊水体保护、水生态保护和修复等活动，适用本条例。
地域和事项 · 「本市行政区域内的水污染控制和治理、水资源保护和利用、饮用水水源地等特殊水体保护、水生态保护和修复等活动，适用本条例。」
-/
def domain_ef787242ea2c_2 : Domain := ⟨"江苏省", "南京市", "的水污染控制和治理、水资源保护和利用、饮用水水源地等特殊水体保护、水生态保护和修复等活动", false⟩
def check_ef787242ea2c_2 := route domain_ef787242ea2c_2
theorem rule_ef787242ea2c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef787242ea2c_2 p c fact other = .included ↔ territory domain_ef787242ea2c_2 p c ∧
    fact domain_ef787242ea2c_2.subject = .yes ∧ (domain_ef787242ea2c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef787242ea2c_2 p c fact other
example : check_ef787242ea2c_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_ef787242ea2c_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef787242ea2c_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文
第二十七条　饮用水水源地准保护区内禁止下列行为：
（一）新建、扩建排放含持久性有机污染物和含汞、镉、铅、砷、硫、铬、氰化物、黄磷等污染物的建设项目；
（二）新建、扩建化学制浆造纸、制革、电镀、印制线路板、印染、染料、炼油、炼焦、农药、石棉、水泥、玻璃、冶炼等建设项目；
（三）排放国家和省公布的有毒有害水污染物名录中确定的污染物；
（四）建设高尔夫球场、废物回收（加工）场和有毒有害物品仓库、堆栈，或者设置煤场、灰场、垃圾填埋场；
（五）新建、扩建对水体污染严重的其他建设项目，或者从事法律、法规禁止的其他活动。
在饮用水水源地准保护区内，改建建设项目应当削减排污量。
分项禁止 · 「饮用水水源地准保护区内禁止下列行为：」
-/
def check_ef787242ea2c_27 := review .prohibition 5
theorem rule_ef787242ea2c_27 (xs : List Item) :
    check_ef787242ea2c_27 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ef787242ea2c_27 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ef787242ea2c_27 (List.replicate 5 .no) = .clear := by decide
example : check_ef787242ea2c_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_ef787242ea2c_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文
第二十八条　饮用水水源地二级保护区内除禁止第二十七条规定的行为外，还禁止下列行为：
（一）设置排污口；
（二）从事危险化学品装卸作业或者煤炭、矿砂、水泥等散货装卸作业；
（三）设置水上餐饮、娱乐设施（场所），从事船舶、机动车等修造、拆解作业，或者在水域内采砂、取土；
（四）围垦河道和滩地，从事围圩、围网、网箱养殖，或者设置集中式畜禽饲养场、屠宰场；
（五）新建、改建、扩建排放污染物的其他建设项目，或者从事法律、法规禁止的其他活动。
在饮用水水源地二级保护区内从事旅游等活动的，应当采取有效措施防止污染饮用水水体。
分项禁止 · 「饮用水水源地二级保护区内除禁止第二十七条规定的行为外，还禁止下列行为：」
-/
def check_ef787242ea2c_28 := review .prohibition 5
theorem rule_ef787242ea2c_28 (xs : List Item) :
    check_ef787242ea2c_28 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ef787242ea2c_28 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ef787242ea2c_28 (List.replicate 5 .no) = .clear := by decide
example : check_ef787242ea2c_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_ef787242ea2c_28 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文
第三十六条　市、区人民政府履行下列职责：
（一）制定区域水环境保护目标和方案并组织实施；
（二）负责水环境保护目标考核评价，落实水环境质量责任制；
（三）保障水环境保护工作的资金投入；
（四）组织突发水污染事件的应急处置工作；
（五）依法应当履行的其他职责。
分项义务 · 「市、区人民政府履行下列职责：」
-/
def check_ef787242ea2c_36 := review .obligation 5
theorem rule_ef787242ea2c_36 (xs : List Item) :
    check_ef787242ea2c_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ef787242ea2c_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ef787242ea2c_36 (List.replicate 5 .yes) = .clear := by decide
example : check_ef787242ea2c_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_ef787242ea2c_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文
第五条　江宁区人民政府负责实施本条例，指导、监督和协调汤山旅游资源保护工作，制定汤山旅游资源保护制度及相关政策，培育和发展汤山特色旅游服务业。
江宁区人民政府设立的汤山旅游资源管理机构（以下称管理机构），负责汤山旅游资源保护的日常管理工作，依法履行下列职责：
（一）组织实施汤山旅游资源保护规划；
（二）组织汤山旅游资源的普查、评估、论证、登记、建档工作；
（三）建设、维护和管理旅游基础设施和公共设施；
（四）指导、监督有关单位维护和管理公共卫生环境；
（五）查处违法行为；
（六）其他依法应当履行的职责。
分项义务 · 「江宁区人民政府设立的汤山旅游资源管理机构（以下称管理机构），负责汤山旅游资源保护的日常管理工作，依法履行下列职责：」
-/
def check_4e05b612cca1_5 := review .obligation 6
theorem rule_4e05b612cca1_5 (xs : List Item) :
    check_4e05b612cca1_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4e05b612cca1_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4e05b612cca1_5 (List.replicate 6 .yes) = .clear := by decide
example : check_4e05b612cca1_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_4e05b612cca1_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文
第三十六条　保护范围内禁止下列行为：
（一）新建、扩建化工、电镀、冶炼、印染、造纸、火力发电、水泥生产加工等污染型企业；
（二）擅自开山、采石、采矿；
（三）侵占或者毁坏山林、河道、湖泊（水库）、文物；
（四）非法运输销售易燃易爆物品；
（五）非法猎捕野生保护动物，非法采集野生动植物标本；
（六）破坏野生动植物生存环境；
（七）法律、法规禁止的其他行为。
已建成的前款第一项所列企业，对汤山生态环境造成严重影响和破坏的，由市、区人民政府按照管理权限依法责令限期整改、停产或者关闭。
分项禁止 · 「保护范围内禁止下列行为：」
-/
def check_4e05b612cca1_36 := review .prohibition 7
theorem rule_4e05b612cca1_36 (xs : List Item) :
    check_4e05b612cca1_36 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_4e05b612cca1_36 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_4e05b612cca1_36 (List.replicate 7 .no) = .clear := by decide
example : check_4e05b612cca1_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_4e05b612cca1_36 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文
第五十一条　有下列情形之一的，应当确定为区域性火灾隐患：
（一）存在住宿与生产、储存、经营等一种或者几种用途混合设置在同一连通空间，且相对集中、数量较多的区域；
（二）存在擅自改变房屋使用性质、违法搭建等行为且相对集中、数量较多，严重危及消防安全的区域；
（三）建筑物、构筑物密集、耐火等级低、公共消防设施不符合消防安全要求的城中村、厂中厂等区域；
（四）其他消防安全布局不符合消防安全要求的区域。
消防救援机构发现本地区存在区域性火灾隐患的，应当书面报告区人民政府或者江北新区管理机构。区人民政府或者江北新区管理机构应当及时核实情况，组织有关部门制定综合整治方案，督促有关责任单位和个人采取措施消除火灾隐患。
列举情形之一 · 「有下列情形之一的，应当确定为区域性火灾隐患：」
-/
def check_46663b52e1c9_51 := review .alternative 4
theorem rule_46663b52e1c9_51 (xs : List Item) :
    check_46663b52e1c9_51 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_46663b52e1c9_51 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_46663b52e1c9_51 (List.replicate 4 .no) = .clear := by decide
example : check_46663b52e1c9_51 (List.replicate 4 .unknown) = .pending := by decide
example : check_46663b52e1c9_51 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文
第二条　本市行政区域内水生动植物及其赖以生长繁殖的渔业水域保护，适用本条例。
地域和事项 · 「本市行政区域内水生动植物及其赖以生长繁殖的渔业水域保护，适用本条例。」
-/
def domain_1e05d82c6c55_2 : Domain := ⟨"江苏省", "南京市", "水生动植物及其赖以生长繁殖的渔业水域保护", false⟩
def check_1e05d82c6c55_2 := route domain_1e05d82c6c55_2
theorem rule_1e05d82c6c55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e05d82c6c55_2 p c fact other = .included ↔ territory domain_1e05d82c6c55_2 p c ∧
    fact domain_1e05d82c6c55_2.subject = .yes ∧ (domain_1e05d82c6c55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e05d82c6c55_2 p c fact other
example : check_1e05d82c6c55_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_1e05d82c6c55_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e05d82c6c55_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文
第二十九条　渔业行政主管部门应当履行下列监督管理职责：
（一）编制和组织实施渔业发展规划和养殖规划，统一发布渔业资源信息；
（二）组织实施水产种质资源的保护和繁殖；
（三）组织、监督渔业资源保护和水产养殖安全执法检查；
（四）调查处理渔业污染事故，组织评估渔业资源损失和渔业生产者的损失；
（五）负责水生动物防疫工作，组织疫病防治；
（六）受理有关破坏渔业资源的投诉、举报，及时调处纠纷，查处违法行为；
（七）其他依法应当履行的职责。
分项义务 · 「渔业行政主管部门应当履行下列监督管理职责：」
-/
def check_1e05d82c6c55_29 := review .obligation 7
theorem rule_1e05d82c6c55_29 (xs : List Item) :
    check_1e05d82c6c55_29 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e05d82c6c55_29 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e05d82c6c55_29 (List.replicate 7 .yes) = .clear := by decide
example : check_1e05d82c6c55_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e05d82c6c55_29 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文
第六条　湿地有关自然保护地管理机构履行下列职责：
（一）宣传贯彻执行有关湿地保护的法律、法规和政策；
（二）实施湿地保护规划，制定并落实湿地保护管理制度；
（三）配合调查湿地资源并建立档案，开展湿地资源监测；
（四）组织、开展湿地科普宣教工作，协助开展湿地科学研究；
（五）做好管理范围内的湿地日常巡查管护工作；
（六）制定涉及湿地生态保护突发事件应急预案并组织实施；
（七）制止、报告破坏湿地的违法行为，并配合有关部门查处；
（八）开展其他湿地保护活动。
分项义务 · 「湿地有关自然保护地管理机构履行下列职责：」
-/
def check_917950f65257_6 := review .obligation 8
theorem rule_917950f65257_6 (xs : List Item) :
    check_917950f65257_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_917950f65257_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_917950f65257_6 (List.replicate 8 .yes) = .clear := by decide
example : check_917950f65257_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_917950f65257_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文
第十一条　湿地保护规划应当包括下列内容：
（一）湿地分布情况、类型、特点、生态功能和水资源、野生生物资源状况；
（二）湿地保护和合理利用的指导思想、总体布局、目标任务、保障措施；
（三）湿地修复状况、保护修复重点；
（四）湿地保护范围内禁止开发建设区域和限制开发建设区域；
（五）湿地生态、社会以及经济效益分析和评价。
分项义务 · 「湿地保护规划应当包括下列内容：」
-/
def check_917950f65257_11 := review .obligation 5
theorem rule_917950f65257_11 (xs : List Item) :
    check_917950f65257_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_917950f65257_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_917950f65257_11 (List.replicate 5 .yes) = .clear := by decide
example : check_917950f65257_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_917950f65257_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第十六条　车用燃气经营者应当遵守下列规定：
（一）进行充装作业的，应当依法取得市场监督管理行政主管部门的许可；
（二）加气前检查气瓶以及装置状况，不得充装无使用登记证或者使用登记信息与车用气瓶、汽车信息不一致的气瓶；
（三）在燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等不安全情况下，不得进行加气或者卸气作业；
（四）法律、法规规定的其他情形。
分项义务 · 「车用燃气经营者应当遵守下列规定：」
-/
def check_13a148e8e314_16 := review .obligation 4
theorem rule_13a148e8e314_16 (xs : List Item) :
    check_13a148e8e314_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_13a148e8e314_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_13a148e8e314_16 (List.replicate 4 .yes) = .clear := by decide
example : check_13a148e8e314_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_13a148e8e314_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第十七条　本市推动瓶装燃气市场规范化、规模化发展。
瓶装燃气经营者应当遵守下列规定：
（一）不得违规排放燃气或者倾倒残液；
（二）不得向经营面积小于五百平方米的餐饮场所供应五十千克规格以上瓶装燃气；
（三）不得使用挂靠车辆运输气瓶；
（四）不得向地下或者半地下建筑物、高层建筑用户提供瓶装燃气；
（五）向取得培训考核合格证的瓶装燃气送气服务人员发放送气服务证，按照规定报送送气服务人员相关信息；
（六）配送使用的电动三轮车等车辆应当符合国家标准以及相关规定；
（七）督促送气服务人员按照国家和省市服务规范提供送气等服务；
（八）建立可对气瓶检测、充装、运输、存储、销售、配送等环节实行追溯、识别的全流程信息管理系统，并与智慧燃气监管平台联网；
（九）法律、法规的其他规定。
瓶装燃气经营者应当按照国家和省市服务规范提供送气等服务，落实扫码领瓶、凭单配送工作，对燃气用户用气场所进行随瓶入户安全检查，保留检查记录并按照规定上传；不得在服务站点或者储配站以外地点存放气瓶。
分项义务 · 「瓶装燃气经营者应当遵守下列规定：」
-/
def check_13a148e8e314_17 := review .obligation 9
theorem rule_13a148e8e314_17 (xs : List Item) :
    check_13a148e8e314_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_13a148e8e314_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_13a148e8e314_17 (List.replicate 9 .yes) = .clear := by decide
example : check_13a148e8e314_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_13a148e8e314_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第二十三条　餐饮用户应当建立健全安全管理制度和操作规程，加强对本单位人员燃气安全知识、技能的培训，提高燃气安全意识，定期进行燃气安全自查，配合燃气经营者的安全检查。
餐饮场所使用燃气的，应当符合下列规定：
（一）安装使用燃气泄漏安全保护装置，并确保其正常使用；
（二）供气管路以及燃气燃烧器具应当由具有相应资质的单位安装；
（三）燃气气瓶存放液化石油气总重量一般不超过一百千克，超过一百千克时，应当设置符合要求的专用气瓶间；
（四）室内用餐场所不得放置燃气气瓶；
（五）国家和省有关餐饮场所使用燃气的其他规定。
分项义务 · 「餐饮场所使用燃气的，应当符合下列规定：」
-/
def check_13a148e8e314_23 := review .obligation 5
theorem rule_13a148e8e314_23 (xs : List Item) :
    check_13a148e8e314_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_13a148e8e314_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_13a148e8e314_23 (List.replicate 5 .yes) = .clear := by decide
example : check_13a148e8e314_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_13a148e8e314_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第二十六条　燃气设施和燃气燃烧器具的安装、维修和检验，应当由具备相应资质的单位实施。燃气燃烧器具安装维修单位应当遵守下列规定：
（一）建立并落实企业安全管理制度、用户服务制度，建立用户档案；
（二）聘用的燃气燃烧器具安装维修人员应当经培训合格，持证上岗；
（三）建立燃气燃烧器具安装检验制度，检验合格的出具合格证书；
（四）定期向燃气主管部门报送安装维修统计报表；
（五）不得限定用户购买本企业生产的或者其指定的燃气燃烧器具和相关产品；
（六）不得改动燃气计量表和表前设施；
（七）对用户提供的不符合标准的燃气燃烧器具应当拒绝安装，对用户提出的不符合安装规范的要求应当拒绝；
（八）不得以出租、出借、承包、挂靠等方式允许他人以安装维修单位的名义从事燃气燃烧器具的安装、维修；不得出售、购买安装检验合格证书。
分项义务 · 「燃气燃烧器具安装维修单位应当遵守下列规定：」
-/
def check_13a148e8e314_26 := review .obligation 8
theorem rule_13a148e8e314_26 (xs : List Item) :
    check_13a148e8e314_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_13a148e8e314_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_13a148e8e314_26 (List.replicate 8 .yes) = .clear := by decide
example : check_13a148e8e314_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_13a148e8e314_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文
第四十一条　燃气主管部门履行下列职责：
（一）按照规定编制燃气发展规划并组织实施；
（二）实施燃气经营行政许可，公布许可条件和程序；
（三）会同有关部门制定燃气应急储备制度和燃气事故应急预案；
（四）建立智慧燃气监管平台，提供相关信息服务；
（五）组织燃气行业从业人员进行专业知识培训；
（六）法律、法规规定的其他职责。
市燃气主管部门应当编制燃气管理权责清单，指导、督促区燃气主管部门履行燃气管理相关职责。
分项义务 · 「燃气主管部门履行下列职责：」
-/
def check_13a148e8e314_41 := review .obligation 6
theorem rule_13a148e8e314_41 (xs : List Item) :
    check_13a148e8e314_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_13a148e8e314_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_13a148e8e314_41 (List.replicate 6 .yes) = .clear := by decide
example : check_13a148e8e314_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_13a148e8e314_41 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
