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

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第十九条　在三清山风景名胜区一级保护区内，禁止下列行为：
（一）本条例第十八条所列行为；
（二）建造与风景名胜资源保护无关的设施；
（三）设置旅宿床位；
（四）耕作、采伐林木；
（五）机动交通工具进入。
一级保护区内已有宾馆的经营者，应当逐步缩减床位，并在本条例施行之日起三年内全部迁出现有床位。
分项禁止 · 「在三清山风景名胜区一级保护区内，禁止下列行为：」
-/
def check_ecad950d4b36_19 := review .prohibition 5
theorem rule_ecad950d4b36_19 (xs : List Item) :
    check_ecad950d4b36_19 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ecad950d4b36_19 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ecad950d4b36_19 (List.replicate 5 .no) = .clear := by decide
example : check_ecad950d4b36_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_ecad950d4b36_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文
第二条　本条例适用于本省行政区域内的专利创造、运用、保护和管理等活动。
地域和事项 · 「本条例适用于本省行政区域内的专利创造、运用、保护和管理等活动。」
-/
def domain_a0df11f840b3_2 : Domain := ⟨"江西省", "", "的专利创造、运用、保护和管理等活动", false⟩
def check_a0df11f840b3_2 := route domain_a0df11f840b3_2
theorem rule_a0df11f840b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0df11f840b3_2 p c fact other = .included ↔ territory domain_a0df11f840b3_2 p c ∧
    fact domain_a0df11f840b3_2.subject = .yes ∧ (domain_a0df11f840b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0df11f840b3_2 p c fact other
example : check_a0df11f840b3_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a0df11f840b3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0df11f840b3_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文
第二条　本省行政区域内从事中医药活动及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内从事中医药活动及其监督管理，适用本条例。」
-/
def domain_6d8b49744c72_2 : Domain := ⟨"江西省", "", "从事中医药活动及其监督管理", false⟩
def check_6d8b49744c72_2 := route domain_6d8b49744c72_2
theorem rule_6d8b49744c72_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d8b49744c72_2 p c fact other = .included ↔ territory domain_6d8b49744c72_2 p c ∧
    fact domain_6d8b49744c72_2.subject = .yes ∧ (domain_6d8b49744c72_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d8b49744c72_2 p c fact other
example : check_6d8b49744c72_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_6d8b49744c72_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d8b49744c72_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文
第五条　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作，其他有关部门在各自的职责范围内负责与中医药管理相关的工作。
县级以上人民政府中医药主管部门应当履行下列职责：
（一）编制中医药事业发展规划，拟定中医药发展和管理政策措施等；
（二）对中医医疗机构、人员、服务及临床用药等实施监督管理；
（三）组织开展中药资源普查，促进中药资源的保护、开发和合理利用，参与制定中药产业发展规划、产业政策和中医药扶持政策；
（四）组织开展中医药人才培养；
（五）组织开展中医药科学研究、技术开发和成果转化，指导中医药科研能力建设；
（六）发掘整理、传承推广中医药理论、技术等；
（七）其他中医药管理职责。
分项义务 · 「县级以上人民政府中医药主管部门应当履行下列职责：」
-/
def check_6d8b49744c72_5 := review .obligation 7
theorem rule_6d8b49744c72_5 (xs : List Item) :
    check_6d8b49744c72_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6d8b49744c72_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6d8b49744c72_5 (List.replicate 7 .yes) = .clear := by decide
example : check_6d8b49744c72_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_6d8b49744c72_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文
第二条　本条例适用于本省行政区域内促进中小企业发展的活动。
本条例所称的中小企业，是指依法设立的，从业人员、营业收入、资产总额等指标符合国家有关中小企业划分标准的中型企业、小型企业和微型企业。
地域和事项 · 「本条例适用于本省行政区域内促进中小企业发展的活动。」
-/
def domain_b953d58365b5_2 : Domain := ⟨"江西省", "", "促进中小企业发展的活动", false⟩
def check_b953d58365b5_2 := route domain_b953d58365b5_2
theorem rule_b953d58365b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b953d58365b5_2 p c fact other = .included ↔ territory domain_b953d58365b5_2 p c ∧
    fact domain_b953d58365b5_2.subject = .yes ∧ (domain_b953d58365b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b953d58365b5_2 p c fact other
example : check_b953d58365b5_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b953d58365b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b953d58365b5_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文
第二条　本省行政区域内义务教育的实施及其有关管理活动，适用本条例。
地域和事项 · 「本省行政区域内义务教育的实施及其有关管理活动，适用本条例。」
-/
def domain_2df52d3c7884_2 : Domain := ⟨"江西省", "", "义务教育的实施及其有关管理活动", false⟩
def check_2df52d3c7884_2 := route domain_2df52d3c7884_2
theorem rule_2df52d3c7884_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2df52d3c7884_2 p c fact other = .included ↔ territory domain_2df52d3c7884_2 p c ∧
    fact domain_2df52d3c7884_2.subject = .yes ∧ (domain_2df52d3c7884_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2df52d3c7884_2 p c fact other
example : check_2df52d3c7884_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_2df52d3c7884_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2df52d3c7884_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第三十八条　省、设区的市交通工程质量安全监督机构和县级人民政府交通运输主管部门应当对交通建设工程履行下列监督管理职责：
（一）监督检查国家和省有关工程质量与安全生产的法律、法规和工程建设强制性标准的执行情况；
（二）监督检查建设、勘察、设计、施工、监理、试验检测等单位以及从业人员的资质、资格；
（三）监督检查建设、勘察、设计、施工、监理、试验检测等单位质量与安全生产责任制的落实情况，评估工程质量与安全生产状况，提出改进的措施和意见，定期发布质量与安全生产动态信息；
（四）参与工程质量与生产安全事故的调查处理；
（五）法律、法规规定的其他监督管理职责。
分项义务 · 「省、设区的市交通工程质量安全监督机构和县级人民政府交通运输主管部门应当对交通建设工程履行下列监督管理职责：」
-/
def check_27bf1934bd0d_38 := review .obligation 5
theorem rule_27bf1934bd0d_38 (xs : List Item) :
    check_27bf1934bd0d_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_27bf1934bd0d_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_27bf1934bd0d_38 (List.replicate 5 .yes) = .clear := by decide
example : check_27bf1934bd0d_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_27bf1934bd0d_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第二条　本条例适用于本省行政区域内企业工会工作及相关活动。
地域和事项 · 「本条例适用于本省行政区域内企业工会工作及相关活动。」
-/
def domain_12f2dd1ceadb_2 : Domain := ⟨"江西省", "", "企业工会工作及相关活动", false⟩
def check_12f2dd1ceadb_2 := route domain_12f2dd1ceadb_2
theorem rule_12f2dd1ceadb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12f2dd1ceadb_2 p c fact other = .included ↔ territory domain_12f2dd1ceadb_2 p c ∧
    fact domain_12f2dd1ceadb_2.subject = .yes ∧ (domain_12f2dd1ceadb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12f2dd1ceadb_2 p c fact other
example : check_12f2dd1ceadb_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_12f2dd1ceadb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12f2dd1ceadb_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第二条　在本省行政区域内开展企业工资集体协商，适用本条例。
地域和事项 · 「在本省行政区域内开展企业工资集体协商，适用本条例。」
-/
def domain_835ef11d152a_2 : Domain := ⟨"江西省", "", "开展企业工资集体协商", false⟩
def check_835ef11d152a_2 := route domain_835ef11d152a_2
theorem rule_835ef11d152a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_835ef11d152a_2 p c fact other = .included ↔ territory domain_835ef11d152a_2 p c ∧
    fact domain_835ef11d152a_2.subject = .yes ∧ (domain_835ef11d152a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_835ef11d152a_2 p c fact other
example : check_835ef11d152a_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_835ef11d152a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_835ef11d152a_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文
第二条　本条例适用于本省行政区域内依法从事生产经营活动的各类企业的权益保护工作。
本条例所称的企业权益，包括企业依法享有的财产权、经营权、经营管理权和依法获得行政机关服务的权利，以及法律、法规规定的其他合法权益。
地域和事项 · 「本条例适用于本省行政区域内依法从事生产经营活动的各类企业的权益保护工作。」
-/
def domain_0b1dfaaef8bd_2 : Domain := ⟨"江西省", "", "依法从事生产经营活动的各类企业的权益保护工作", false⟩
def check_0b1dfaaef8bd_2 := route domain_0b1dfaaef8bd_2
theorem rule_0b1dfaaef8bd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b1dfaaef8bd_2 p c fact other = .included ↔ territory domain_0b1dfaaef8bd_2 p c ∧
    fact domain_0b1dfaaef8bd_2.subject = .yes ∧ (domain_0b1dfaaef8bd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b1dfaaef8bd_2 p c fact other
example : check_0b1dfaaef8bd_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_0b1dfaaef8bd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b1dfaaef8bd_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第二条　本条例适用于本省行政区域内违法增加企业负担的监督管理活动。
本条例所称违法增加企业负担，是指违反法律、法规和国家政策规定，要求企业提供人力、物力和财力，以及其他变相增加企业负担的行为。
本条例所称企业，是指依法登记注册的各类企业。
地域和事项 · 「本条例适用于本省行政区域内违法增加企业负担的监督管理活动。」
-/
def domain_9c6fca3bdf23_2 : Domain := ⟨"江西省", "", "违法增加企业负担的监督管理活动", false⟩
def check_9c6fca3bdf23_2 := route domain_9c6fca3bdf23_2
theorem rule_9c6fca3bdf23_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9c6fca3bdf23_2 p c fact other = .included ↔ territory domain_9c6fca3bdf23_2 p c ∧
    fact domain_9c6fca3bdf23_2.subject = .yes ∧ (domain_9c6fca3bdf23_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9c6fca3bdf23_2 p c fact other
example : check_9c6fca3bdf23_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_9c6fca3bdf23_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9c6fca3bdf23_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第八条　收取行政事业性费用的部门和单位应当遵守下列规定：
（一）依法取得《收费许可证》；
（二）填写《企业交费登记卡》；
（三）按照省人民政府财政、发展改革主管部门公布的收费项目和收费标准收取费用；
（四）使用省人民政府财政主管部门统一印制的行政事业性收费票据。
《企业交费登记卡》由省人民政府发展改革主管部门按统一的格式印制，免费发送企业。
分项义务 · 「收取行政事业性费用的部门和单位应当遵守下列规定：」
-/
def check_9c6fca3bdf23_8 := review .obligation 4
theorem rule_9c6fca3bdf23_8 (xs : List Item) :
    check_9c6fca3bdf23_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9c6fca3bdf23_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9c6fca3bdf23_8 (List.replicate 4 .yes) = .clear := by decide
example : check_9c6fca3bdf23_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_9c6fca3bdf23_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第二十七条　行政机关的工作人员有下列行为之一的，由县级以上人民政府企业负担监督主管部门督促其纠正违法行为，并由有权机关依法给予处分：
（一）没有检查通知书，擅自到企业进行检查的；
（二）接受被检查企业的馈赠的；
（三）在被检查企业报销费用的；
（四）参加被检查企业提供的娱乐、旅游等活动的；
（五）在被检查企业为本人、亲友或者他人谋取利益的。
对接受的被检查企业的财物，依法责令退赔；在被检查企业报销的费用或者参加被检查企业提供的娱乐、旅游等活动，责令退赔或者自行支付相关费用。
列举情形之一 · 「行政机关的工作人员有下列行为之一的，由县级以上人民政府企业负担监督主管部门督促其纠正违法行为，并由有权机关依法给予处分：」
-/
def check_9c6fca3bdf23_27 := review .alternative 5
theorem rule_9c6fca3bdf23_27 (xs : List Item) :
    check_9c6fca3bdf23_27 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_9c6fca3bdf23_27 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_9c6fca3bdf23_27 (List.replicate 5 .no) = .clear := by decide
example : check_9c6fca3bdf23_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_9c6fca3bdf23_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文
第二条　本省行政区域内的优化营商环境活动，适用本条例。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本省行政区域内的优化营商环境活动，适用本条例。」
-/
def domain_abfeea60a4d5_2 : Domain := ⟨"江西省", "", "的优化营商环境活动", false⟩
def check_abfeea60a4d5_2 := route domain_abfeea60a4d5_2
theorem rule_abfeea60a4d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_abfeea60a4d5_2 p c fact other = .included ↔ territory domain_abfeea60a4d5_2 p c ∧
    fact domain_abfeea60a4d5_2.subject = .yes ∧ (domain_abfeea60a4d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_abfeea60a4d5_2 p c fact other
example : check_abfeea60a4d5_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_abfeea60a4d5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_abfeea60a4d5_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第二条　本省行政区域内传统村落的保护，适用本条例。
地域和事项 · 「本省行政区域内传统村落的保护，适用本条例。」
-/
def domain_ec49ceb88006_2 : Domain := ⟨"江西省", "", "传统村落的保护", false⟩
def check_ec49ceb88006_2 := route domain_ec49ceb88006_2
theorem rule_ec49ceb88006_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec49ceb88006_2 p c fact other = .included ↔ territory domain_ec49ceb88006_2 p c ∧
    fact domain_ec49ceb88006_2.subject = .yes ∧ (domain_ec49ceb88006_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec49ceb88006_2 p c fact other
example : check_ec49ceb88006_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ec49ceb88006_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec49ceb88006_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第十三条　申报江西传统村落，应当提交下列材料：
（一）历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状；
（三）保护范围；
（四）不可移动文物、传统建筑、历史环境要素、非物质文化遗产的清单及照片；
（五）村（居）民会议或者村民代表会议同意申报的意见；
（六）保护情况、保护目标和保护要求。
分项义务 · 「申报江西传统村落，应当提交下列材料：」
-/
def check_ec49ceb88006_13 := review .obligation 6
theorem rule_ec49ceb88006_13 (xs : List Item) :
    check_ec49ceb88006_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ec49ceb88006_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ec49ceb88006_13 (List.replicate 6 .yes) = .clear := by decide
example : check_ec49ceb88006_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_ec49ceb88006_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文
第十六条　新型墙体材料主管部门履行下列职责：
（一）贯彻执行有关发展新型墙体材料的法律、法规和政策；
（二）实施发展新型墙体材料和限制、淘汰粘土砖规划；
（三）指导协调新型墙体材料的科研、生产和推广应用；
（四）组织新型墙体材料的信息交流、统计和宣传教育；
（五）协调解决新型墙体材料发展和应用中出现的问题。
分项义务 · 「新型墙体材料主管部门履行下列职责：」
-/
def check_5d2f0703a737_16 := review .obligation 5
theorem rule_5d2f0703a737_16 (xs : List Item) :
    check_5d2f0703a737_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5d2f0703a737_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5d2f0703a737_16 (List.replicate 5 .yes) = .clear := by decide
example : check_5d2f0703a737_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_5d2f0703a737_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文
第二条　本省行政区域内水泥、水泥制品和预拌混凝土的生产、经营、运输、使用和管理，适用本条例。
本条例所称散装水泥，是指不用包装，直接通过专用设备出厂、运输、储存和使用的水泥。
本条例所称预拌混凝土，是指由水泥、集料、水以及根据需要掺入的外加剂和掺合料等按一定比例，经集中计量拌制通过专用运输工具运至使用地点的混凝土拌合物。
地域和事项 · 「本省行政区域内水泥、水泥制品和预拌混凝土的生产、经营、运输、使用和管理，适用本条例。」
-/
def domain_e9342f51833b_2 : Domain := ⟨"江西省", "", "水泥、水泥制品和预拌混凝土的生产、经营、运输、使用和管理", false⟩
def check_e9342f51833b_2 := route domain_e9342f51833b_2
theorem rule_e9342f51833b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e9342f51833b_2 p c fact other = .included ↔ territory domain_e9342f51833b_2 p c ∧
    fact domain_e9342f51833b_2.subject = .yes ∧ (domain_e9342f51833b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e9342f51833b_2 p c fact other
example : check_e9342f51833b_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e9342f51833b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e9342f51833b_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文
第二条　在本省行政区域内从事候鸟及其栖息地保护和管理以及相关活动，适用本条例。
本条例所称候鸟，是指依照有关法律、法规列入野生动物保护名录的随季节不同而进行周期性迁徙的鸟类（含蛋）。
地域和事项 · 「在本省行政区域内从事候鸟及其栖息地保护和管理以及相关活动，适用本条例。」
-/
def domain_8654a3aeaf9c_2 : Domain := ⟨"江西省", "", "从事候鸟及其栖息地保护和管理以及相关活动", false⟩
def check_8654a3aeaf9c_2 := route domain_8654a3aeaf9c_2
theorem rule_8654a3aeaf9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8654a3aeaf9c_2 p c fact other = .included ↔ territory domain_8654a3aeaf9c_2 p c ∧
    fact domain_8654a3aeaf9c_2.subject = .yes ∧ (domain_8654a3aeaf9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8654a3aeaf9c_2 p c fact other
example : check_8654a3aeaf9c_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_8654a3aeaf9c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8654a3aeaf9c_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文
第二条　本条例适用于本省行政区域内促进先进制造业发展及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内促进先进制造业发展及其相关活动。」
-/
def domain_826a7469f3cf_2 : Domain := ⟨"江西省", "", "促进先进制造业发展及其相关活动", false⟩
def check_826a7469f3cf_2 := route domain_826a7469f3cf_2
theorem rule_826a7469f3cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_826a7469f3cf_2 p c fact other = .included ↔ territory domain_826a7469f3cf_2 p c ∧
    fact domain_826a7469f3cf_2.subject = .yes ∧ (domain_826a7469f3cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_826a7469f3cf_2 p c fact other
example : check_826a7469f3cf_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_826a7469f3cf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_826a7469f3cf_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文
第五条　省人民政府应当制定先进制造业发展规划，明确先进制造业发展的总体目标、重点任务、产业布局和保障措施等，实现差异化、特色化发展；设区的市人民政府应当根据省先进制造业发展规划，结合实际制定本行政区域先进制造业发展规划；县级人民政府应当根据省和所在设区的市先进制造业发展规划，结合实际制定具体实施方案。先进制造业发展规划和实施方案可以根据实际按照制定程序动态调整。
先进制造业发展规划和实施方案应当符合下列要求：
（一）与本级国土空间规划相衔接；
（二）促进产业集聚发展，加强产业集聚区域的基础设施、公共设施和其他配套设施的统筹布局；
（三）坚持项目导向，强化项目支撑作用；
（四）支持龙头骨干企业发展，加强产业链上下游配套。
分项义务 · 「先进制造业发展规划和实施方案应当符合下列要求：」
-/
def check_826a7469f3cf_5 := review .obligation 4
theorem rule_826a7469f3cf_5 (xs : List Item) :
    check_826a7469f3cf_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_826a7469f3cf_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_826a7469f3cf_5 (List.replicate 4 .yes) = .clear := by decide
example : check_826a7469f3cf_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_826a7469f3cf_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文
第二条　本条例适用于本省行政区域内公共文化服务的提供、保障以及相应的管理等活动。
本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
地域和事项 · 「本条例适用于本省行政区域内公共文化服务的提供、保障以及相应的管理等活动。」
-/
def domain_4043d8a9983f_2 : Domain := ⟨"江西省", "", "公共文化服务的提供、保障以及相应的管理等活动", false⟩
def check_4043d8a9983f_2 := route domain_4043d8a9983f_2
theorem rule_4043d8a9983f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4043d8a9983f_2 p c fact other = .included ↔ territory domain_4043d8a9983f_2 p c ∧
    fact domain_4043d8a9983f_2.subject = .yes ∧ (domain_4043d8a9983f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4043d8a9983f_2 p c fact other
example : check_4043d8a9983f_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_4043d8a9983f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4043d8a9983f_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第二条　在本省行政区域内从事公路的规划、建设、养护、保护、经营、使用和管理，适用本条例。
本条例所称公路，含国道、省道、县道、乡道和村道，包括公路桥梁、公路隧道和公路渡口。县道、乡道和村道统称为农村公路。
公路在公路路网中的地位分类、技术等级分类标准按照国家有关规定执行。
林区公路等专用公路的管理按照有关法律法规执行。
地域和事项 · 「在本省行政区域内从事公路的规划、建设、养护、保护、经营、使用和管理，适用本条例。」
-/
def domain_831da815302e_2 : Domain := ⟨"江西省", "", "从事公路的规划、建设、养护、保护、经营、使用和管理", false⟩
def check_831da815302e_2 := route domain_831da815302e_2
theorem rule_831da815302e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_831da815302e_2 p c fact other = .included ↔ territory domain_831da815302e_2 p c ∧
    fact domain_831da815302e_2.subject = .yes ∧ (domain_831da815302e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_831da815302e_2 p c fact other
example : check_831da815302e_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_831da815302e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_831da815302e_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第三十三条　从事砂、石、粘土、稀土、煤炭等矿产、城市建筑渣土、河道砂石、散装水泥、预拌混凝土、预拌砂浆等货物装载和道路运输货物集散地以及货运站等场所的经营者、管理者，应当遵守下列规定：
（一）明确装载、计重、放行等方面有关从业人员职责，建立并落实责任追究制度、货物装载台账制度，货物装载台账至少保存六个月；
（二）设区的市、县（市、区）人民政府确定的重点货物源头单位应当实时、准确将装载信息传输至货运车辆超限超载治理信息平台；
（三）不得放行超限超载车辆出站（场）。
分项义务 · 「从事砂、石、粘土、稀土、煤炭等矿产、城市建筑渣土、河道砂石、散装水泥、预拌混凝土、预拌砂浆等货物装载和道路运输货物集散地以及货运站等场所的经营者、管理者，应当遵守下列规定：」
-/
def check_831da815302e_33 := review .obligation 3
theorem rule_831da815302e_33 (xs : List Item) :
    check_831da815302e_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_831da815302e_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_831da815302e_33 (List.replicate 3 .yes) = .clear := by decide
example : check_831da815302e_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_831da815302e_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第二十二条　申请办理第二十一条第一项至第三项规定的审批事项，申请人应当提交下列材料：
（一）载明施工的理由、地点、期限等内容的申请书；
（二）符合公路工程技术标准的设计方案；
（三）符合保障公路安全、畅通要求的施工方案；
（四）法律、法规、规章规定应当提交的其他材料。
分项义务 · 「申请办理第二十一条第一项至第三项规定的审批事项，申请人应当提交下列材料：」
-/
def check_ce5dd1c93fb7_22 := review .obligation 4
theorem rule_ce5dd1c93fb7_22 (xs : List Item) :
    check_ce5dd1c93fb7_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ce5dd1c93fb7_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ce5dd1c93fb7_22 (List.replicate 4 .yes) = .clear := by decide
example : check_ce5dd1c93fb7_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_ce5dd1c93fb7_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第二十三条　申请办理第二十一条第四项规定的审批事项，申请人应当提交下列材料：
（一）载明砍伐树木的理由、位置、种类、数量等内容的申请书；
（二）符合公路绿化工程技术标准的补种方案；
（三）符合保障公路安全、畅通要求的作业方案；
（四）法律、法规、规章规定应当提交的其他材料。
分项义务 · 「申请办理第二十一条第四项规定的审批事项，申请人应当提交下列材料：」
-/
def check_ce5dd1c93fb7_23 := review .obligation 4
theorem rule_ce5dd1c93fb7_23 (xs : List Item) :
    check_ce5dd1c93fb7_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ce5dd1c93fb7_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ce5dd1c93fb7_23 (List.replicate 4 .yes) = .clear := by decide
example : check_ce5dd1c93fb7_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_ce5dd1c93fb7_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第二十四条　申请办理第二十一条第五项规定的审批事项，申请人应当提交下列材料：
（一）载明设置广告牌、标牌等非公路标志的理由、地点、时间及保持期限的申请书；
（二）广告牌、标牌等非公路标志的外廓尺寸、结构及安全性能的说明；
（三）法律、法规、规章规定应当提交的其他材料。
分项义务 · 「申请办理第二十一条第五项规定的审批事项，申请人应当提交下列材料：」
-/
def check_ce5dd1c93fb7_24 := review .obligation 3
theorem rule_ce5dd1c93fb7_24 (xs : List Item) :
    check_ce5dd1c93fb7_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ce5dd1c93fb7_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ce5dd1c93fb7_24 (List.replicate 3 .yes) = .clear := by decide
example : check_ce5dd1c93fb7_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_ce5dd1c93fb7_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第三十条　超过公路、公路桥梁、公路隧道或者汽车渡船的限载、限高、限宽、限长标准的车辆，不得在有限定标准的公路、公路桥梁上或者公路隧道内行驶，不得使用汽车渡船。车辆载运不可解体物品，超过公路、公路桥梁、公路隧道限载、限高、限宽、限长标准确需行驶的，应当向交通运输主管部门申请公路超限运输许可，并按照要求采取有效的防护措施；按照指定的时间、路线、时速行驶，悬挂明显标志。
申请办理前款规定的批准事项，申请人应当提交下列材料：
（一）载明货物运输的起讫点、拟经过的路线和运输时间的申请书；
（二）货物名称、重量、外廓尺寸及必要的总体轮廓图；
（三）运输车辆的厂牌型号、自载质量、轴载质量、轴距、轮数、轮胎单位压力、载货时总的外廓尺寸等有关资料；
（四）车辆行驶证；
（五）法律、法规、规章规定应当提交的其他材料。
分项义务 · 「申请办理前款规定的批准事项，申请人应当提交下列材料：」
-/
def check_ce5dd1c93fb7_30 := review .obligation 5
theorem rule_ce5dd1c93fb7_30 (xs : List Item) :
    check_ce5dd1c93fb7_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ce5dd1c93fb7_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ce5dd1c93fb7_30 (List.replicate 5 .yes) = .clear := by decide
example : check_ce5dd1c93fb7_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_ce5dd1c93fb7_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文
第二条　本省行政区域内军事设施的保护及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内军事设施的保护及其相关活动，适用本条例。」
-/
def domain_1e6ac418b375_2 : Domain := ⟨"江西省", "", "军事设施的保护及其相关活动", false⟩
def check_1e6ac418b375_2 := route domain_1e6ac418b375_2
theorem rule_1e6ac418b375_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e6ac418b375_2 p c fact other = .included ↔ territory domain_1e6ac418b375_2 p c ∧
    fact domain_1e6ac418b375_2.subject = .yes ∧ (domain_1e6ac418b375_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e6ac418b375_2 p c fact other
example : check_1e6ac418b375_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_1e6ac418b375_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e6ac418b375_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文
第五条　县级以上人民政府有关部门对军人军属权益保障工作主要履行下列职责：
（一）退役军人工作主管部门负责军人军属抚恤优待和军队转业干部、退役士兵安置、军队离退休干部移交安置以及随军家属的招聘、就业创业扶持等工作；
（二）人力资源和社会保障主管部门负责随军前是事业单位工作人员的随军家属的安置工作，查处侵犯军属劳动保障权益的违法行为，协助做好随军家属就业促进、养老、失业、工伤保险等工作；
（三）教育主管部门负责军人子女以及应征入伍大学生的教育优待工作；
（四）医疗保障主管部门负责军人军属医疗保障相关工作；
（五）司法行政部门负责协助驻军部队建立涉军维权法律援助工作站，为军人军属提供法律咨询和法律援助；
（六）公安机关依法查处侵犯军人军属权益的刑事和治安案件。
发展改革、财政、交通运输、住房和城乡建设、自然资源、文化和旅游、农业农村等部门应当按照各自职责做好军人军属权益保障工作。
分项义务 · 「县级以上人民政府有关部门对军人军属权益保障工作主要履行下列职责：」
-/
def check_e2edd1c806f3_5 := review .obligation 6
theorem rule_e2edd1c806f3_5 (xs : List Item) :
    check_e2edd1c806f3_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e2edd1c806f3_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e2edd1c806f3_5 (List.replicate 6 .yes) = .clear := by decide
example : check_e2edd1c806f3_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_e2edd1c806f3_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文
第二条　在本省行政区域内从事与农业生态环境保护有关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事与农业生态环境保护有关的活动，适用本条例。」
-/
def domain_9daca2d18a89_2 : Domain := ⟨"江西省", "", "从事与农业生态环境保护有关的活动", false⟩
def check_9daca2d18a89_2 := route domain_9daca2d18a89_2
theorem rule_9daca2d18a89_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9daca2d18a89_2 p c fact other = .included ↔ territory domain_9daca2d18a89_2 p c ∧
    fact domain_9daca2d18a89_2.subject = .yes ∧ (domain_9daca2d18a89_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9daca2d18a89_2 p c fact other
example : check_9daca2d18a89_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_9daca2d18a89_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9daca2d18a89_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文
第六条　环境保护主管部门依法对本行政区域内的农业生态环境保护工作实施统一监督管理。
县级以上人民政府农业主管部门对本行政区域内农业生态环境保护实施具体监督管理，履行下列职责：
（一）会同有关部门制定并组织实施农业生态环境保护规划；
（二）会同有关部门组织开展农业生态环境质量调查与监测；
（三）宣传普及农业生态环境保护知识，组织指导对农业生态环境污染进行预防和治理；
（四）制定并实施农业生态环境污染突发事件应急专项预案；
（五）组织调查或者参与调查农业生态环境污染事故；
（六）依法查处污染和破坏农业生态环境的违法行为；
（七）法律法规规定的其他监督管理职责。
县级以上人民政府国土资源、发展改革、住房城乡建设、财政、水利、林业等有关部门，在各自职责范围内，做好农业生态环境保护有关工作。
村（居）民委员会应当协助做好农业生态环境保护有关工作。
分项义务 · 「县级以上人民政府农业主管部门对本行政区域内农业生态环境保护实施具体监督管理，履行下列职责：」
-/
def check_9daca2d18a89_6 := review .obligation 7
theorem rule_9daca2d18a89_6 (xs : List Item) :
    check_9daca2d18a89_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9daca2d18a89_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9daca2d18a89_6 (List.replicate 7 .yes) = .clear := by decide
example : check_9daca2d18a89_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_9daca2d18a89_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第二条　在本省行政区域内从事农作物种质资源保护与利用、品种选育、种子生产经营和监督管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事农作物种质资源保护与利用、品种选育、种子生产经营和监督管理等活动，适用本条例。」
-/
def domain_71ae564d8fc3_2 : Domain := ⟨"江西省", "", "从事农作物种质资源保护与利用、品种选育、种子生产经营和监督管理等活动", false⟩
def check_71ae564d8fc3_2 := route domain_71ae564d8fc3_2
theorem rule_71ae564d8fc3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_71ae564d8fc3_2 p c fact other = .included ↔ territory domain_71ae564d8fc3_2 p c ∧
    fact domain_71ae564d8fc3_2.subject = .yes ∧ (domain_71ae564d8fc3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_71ae564d8fc3_2 p c fact other
example : check_71ae564d8fc3_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_71ae564d8fc3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_71ae564d8fc3_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第十七条　在本省审定通过的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核确认后撤销审定，由省人民政府农业农村主管部门发布公告：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化的；
（三）失去生产利用价值的；
（四）未按照要求提供品种标准样品或者标准样品不真实的；
（五）以贿赂、欺骗、伪造试验数据等不正当方式通过审定的；
（六）其他依法不宜推广、种植的情形。
公告撤销审定的品种，自撤销审定公告发布之日起停止推广、销售；省农作物品种审定委员会认为有必要的，可以决定自撤销审定公告发布之日起停止生产、广告，自撤销审定公告发布一个生产周期后停止推广、销售。
列举情形之一 · 「在本省审定通过的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核确认后撤销审定，由省人民政府农业农村主管部门发布公告：」
-/
def check_71ae564d8fc3_17 := review .alternative 6
theorem rule_71ae564d8fc3_17 (xs : List Item) :
    check_71ae564d8fc3_17 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_71ae564d8fc3_17 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_71ae564d8fc3_17 (List.replicate 6 .no) = .clear := by decide
example : check_71ae564d8fc3_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_71ae564d8fc3_17 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第二十三条　有下列情形之一的，农作物种子生产经营者不需要办理农作物种子生产经营许可证：
（一）只从事非主要农作物种子生产的；
（二）农民个人自繁自用的常规农作物种子有剩余，在当地乡（镇）区域集贸市场上出售、串换的；
（三）在农作物种子生产经营许可证载明的有效区域设立分支机构的；
（四）专门经营不再分装的包装农作物种子的；
（五）受具有农作物种子生产经营许可证的农作物种子生产经营者以书面委托生产、代销其种子的。
有前款第三项、第四项、第五项规定的情形，农作物种子生产经营者应当向当地县级人民政府农业农村主管部门备案，并在经营场所显著位置公示备案信息，向购种者出具有效凭证。
列举情形之一 · 「有下列情形之一的，农作物种子生产经营者不需要办理农作物种子生产经营许可证：」
-/
def check_71ae564d8fc3_23 := review .alternative 5
theorem rule_71ae564d8fc3_23 (xs : List Item) :
    check_71ae564d8fc3_23 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_71ae564d8fc3_23 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_71ae564d8fc3_23 (List.replicate 5 .no) = .clear := by decide
example : check_71ae564d8fc3_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_71ae564d8fc3_23 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文
第二条　本省行政区域内农民专业合作社的设立、运行以及相关的扶持、服务等活动，适用本条例。
本条例所称农民专业合作社，是在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
地域和事项 · 「本省行政区域内农民专业合作社的设立、运行以及相关的扶持、服务等活动，适用本条例。」
-/
def domain_b3e0c991adfe_2 : Domain := ⟨"江西省", "", "农民专业合作社的设立、运行以及相关的扶持、服务等活动", false⟩
def check_b3e0c991adfe_2 := route domain_b3e0c991adfe_2
theorem rule_b3e0c991adfe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3e0c991adfe_2 p c fact other = .included ↔ territory domain_b3e0c991adfe_2 p c ∧
    fact domain_b3e0c991adfe_2.subject = .yes ∧ (domain_b3e0c991adfe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3e0c991adfe_2 p c fact other
example : check_b3e0c991adfe_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b3e0c991adfe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3e0c991adfe_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文
第三条　农民专业合作社应当遵循下列原则：
（一）成员以农民为主体；
（二）以服务成员为宗旨，谋求全体成员的共同利益；
（三）入社自愿、退社自由；
（四）成员地位平等，实行民主管理；
（五）盈余主要按照成员与农民专业合作社的交易量（额）比例返还。
分项义务 · 「农民专业合作社应当遵循下列原则：」
-/
def check_b3e0c991adfe_3 := review .obligation 5
theorem rule_b3e0c991adfe_3 (xs : List Item) :
    check_b3e0c991adfe_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b3e0c991adfe_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b3e0c991adfe_3 (List.replicate 5 .yes) = .clear := by decide
example : check_b3e0c991adfe_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_b3e0c991adfe_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文
第四条　县级以上人民政府农业农村主管部门负责本行政区域内的农民负担监督管理工作，其工作经费列入本级人民政府财政预算。
县级以上人民政府农业农村主管部门在农民负担监督管理工作中履行下列职责：
（一）宣传贯彻有关农民负担监督管理的法律、法规、规章和政策，组织实施本条例；
（二）对本级人民政府有关部门、单位制定的涉及农民负担的规范性文件进行审核；
（三）建立和完善农民负担监测网点，组织开展农民负担监测；
（四）负责组织开展对村级财务、公益性排涝费、征地补偿费用、一事一议筹资筹劳事项所筹资金使用情况的专项审计；
（五）受理有关农民负担问题的举报和投诉，负责或者会同有关部门调查处理违反本条例的行为；
（六）依法应当履行的监督管理的其他职责。
分项义务 · 「县级以上人民政府农业农村主管部门在农民负担监督管理工作中履行下列职责：」
-/
def check_56059db365a8_4 := review .obligation 6
theorem rule_56059db365a8_4 (xs : List Item) :
    check_56059db365a8_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_56059db365a8_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_56059db365a8_4 (List.replicate 6 .yes) = .clear := by decide
example : check_56059db365a8_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_56059db365a8_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文
第二条　在本省行政区域内从事农田水利规划、建设、管理、保护及相关活动，适用本条例。
本条例所称农田水利，是指为防治农田旱、涝、渍等灾害，改善农业生产条件，采取的灌溉、排水等工程措施和其他相关措施的总称。
《江西省水利工程条例》对农田水利工程的建设、管理和保护已有规定的，适用其规定。
地域和事项 · 「在本省行政区域内从事农田水利规划、建设、管理、保护及相关活动，适用本条例。」
-/
def domain_be3134af0827_2 : Domain := ⟨"江西省", "", "从事农田水利规划、建设、管理、保护及相关活动", false⟩
def check_be3134af0827_2 := route domain_be3134af0827_2
theorem rule_be3134af0827_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be3134af0827_2 p c fact other = .included ↔ territory domain_be3134af0827_2 p c ∧
    fact domain_be3134af0827_2.subject = .yes ∧ (domain_be3134af0827_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be3134af0827_2 p c fact other
example : check_be3134af0827_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_be3134af0827_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be3134af0827_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第三十四条　市场经营管理者应当履行下列职责：
（一）制定并公布市场管理制度，定期检查实施情况；
（二）在市场内醒目位置设立公示牌，对场内经营者经营活动中应当注意的事项进行公示；
（三）开展与出版管理有关的法律、法规、政策的宣传，督促场内经营者遵守有关法律、法规规定，诚信服务、文明经商，遵守商业道德；
（四）维护市场秩序，发现场内经营者从事非法出版物的经营活动或者其他扰乱出版物市场秩序的行为，应当立即向出版行政部门报告；
（五）遵守出版管理的法律、法规和规章规定，接受出版行政部门的监督管理。
分项义务 · 「市场经营管理者应当履行下列职责：」
-/
def check_246ea1019564_34 := review .obligation 5
theorem rule_246ea1019564_34 (xs : List Item) :
    check_246ea1019564_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_246ea1019564_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_246ea1019564_34 (List.replicate 5 .yes) = .clear := by decide
example : check_246ea1019564_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_246ea1019564_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第四十五条　出版行业的行业协会履行下列职责：
（一）教育和组织会员执行出版法律、法规；
（二）依法维护会员的合法权益，向有关行政管理部门反映会员的建议和要求；
（三）收集整理出版信息，为会员提供服务；
（四）制定会员应遵守的规则，组织会员单位的从业人员或者会员个人的业务培训，开展会员间的业务交流；
（五）组织会员就出版业的发展、运作及有关内容进行研究；
（六）对会员在出版活动中的违法行为和违反行业协会章程的行为，按照章程的有关规定处理。
分项义务 · 「出版行业的行业协会履行下列职责：」
-/
def check_246ea1019564_45 := review .obligation 6
theorem rule_246ea1019564_45 (xs : List Item) :
    check_246ea1019564_45 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_246ea1019564_45 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_246ea1019564_45 (List.replicate 6 .yes) = .clear := by decide
example : check_246ea1019564_45 (List.replicate 6 .unknown) = .pending := by decide
example : check_246ea1019564_45 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第二条　本省行政区域内的动物防疫及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的动物防疫及其监督管理活动，适用本条例。」
-/
def domain_e318118f0e45_2 : Domain := ⟨"江西省", "", "的动物防疫及其监督管理活动", false⟩
def check_e318118f0e45_2 := route domain_e318118f0e45_2
theorem rule_e318118f0e45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e318118f0e45_2 p c fact other = .included ↔ territory domain_e318118f0e45_2 p c ∧
    fact domain_e318118f0e45_2.subject = .yes ∧ (domain_e318118f0e45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e318118f0e45_2 p c fact other
example : check_e318118f0e45_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e318118f0e45_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e318118f0e45_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第二十二条　对封锁的疫点，应当采取下列措施：
（一）按照国家规定，扑杀并销毁染疫动物和易感染的动物及其产品；
（二）对病死的动物尸体、动物排泄物、被污染饲料、垫料、污水进行无害化处理；
（三）对被污染的物品、运载工具、用具、动物圈舍、场地进行严格消毒。
分项义务 · 「对封锁的疫点，应当采取下列措施：」
-/
def check_e318118f0e45_22 := review .obligation 3
theorem rule_e318118f0e45_22 (xs : List Item) :
    check_e318118f0e45_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e318118f0e45_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e318118f0e45_22 (List.replicate 3 .yes) = .clear := by decide
example : check_e318118f0e45_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_e318118f0e45_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第二十三条　对封锁的疫区，应当采取下列措施：
（一）在疫区周围设置警示标志，并在出入疫区的交通路口临时设置动物检疫消毒站，对出入人员、运载工具和有关物品进行消毒；
（二）按照国家规定，扑杀并销毁染疫、疑似染疫及其同群动物，销毁染疫和疑似染疫的动物产品，对其他易感染的动物实行圈养或者指定地点放养，役用动物限制在指定区域内使役；
（三）及时监测易感染的动物，按照国家规定实施紧急免疫接种；经流行病学调查和风险评估有疫情扩散风险的，可以对易感染的动物进行扑杀；
（四）关闭与疫病有关的动物、动物产品交易市场，禁止与疫病有关的动物进出疫区和动物产品运出疫区；
（五）对动物的运载工具、用具、圈舍、排泄物、垫料、污水和其他可能受污染的物品和场地，进行消毒或者无害化处理。
对受威胁区，应当采取紧急预防措施，对易感染的动物进行监测，根据需要对易感染的动物实施紧急免疫接种，建立免疫带。
分项义务 · 「对封锁的疫区，应当采取下列措施：」
-/
def check_e318118f0e45_23 := review .obligation 5
theorem rule_e318118f0e45_23 (xs : List Item) :
    check_e318118f0e45_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e318118f0e45_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e318118f0e45_23 (List.replicate 5 .yes) = .clear := by decide
example : check_e318118f0e45_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_e318118f0e45_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第二条　本省行政区域内医疗纠纷的预防与处理，适用本条例。
本条例所称医疗纠纷，是指患者及其近亲属与医疗机构及其医务人员就检查、诊疗、护理等行为造成的后果及原因、责任、赔偿等问题，在认识上产生分歧而引发的争议。
地域和事项 · 「本省行政区域内医疗纠纷的预防与处理，适用本条例。」
-/
def domain_6bc161365c4e_2 : Domain := ⟨"江西省", "", "医疗纠纷的预防与处理", false⟩
def check_6bc161365c4e_2 := route domain_6bc161365c4e_2
theorem rule_6bc161365c4e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6bc161365c4e_2 p c fact other = .included ↔ territory domain_6bc161365c4e_2 p c ∧
    fact domain_6bc161365c4e_2.subject = .yes ∧ (domain_6bc161365c4e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6bc161365c4e_2 p c fact other
example : check_6bc161365c4e_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_6bc161365c4e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6bc161365c4e_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第十九条　患者及其近亲属或者其代理人应当遵守下列规定：
（一）遵守医疗机构管理制度和医疗秩序，尊重医务人员；
（二）如实向医务人员陈述病情病史，配合医务人员进行检查、诊疗和护理，并按照要求签署相关知情同意书面材料；
（三）按照规定支付医疗费用；
（四）配合医疗机构根据病情要求其转诊或者出院的安排；
（五）对医疗行为有异议的，依法表达意见和诉求。
患者及其近亲属或者其代理人不得强行要求医疗机构作出超出其救治能力和执业范围的医疗行为。
分项义务 · 「患者及其近亲属或者其代理人应当遵守下列规定：」
-/
def check_6bc161365c4e_19 := review .obligation 5
theorem rule_6bc161365c4e_19 (xs : List Item) :
    check_6bc161365c4e_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6bc161365c4e_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6bc161365c4e_19 (List.replicate 5 .yes) = .clear := by decide
example : check_6bc161365c4e_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_6bc161365c4e_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第三十二条　医疗纠纷人民调解委员会具体履行下列职责：
（一）受理医疗纠纷调解申请；
（二）接待各方咨询，引导医患双方按照法律、法规规定解决医疗纠纷；
（三）调解医疗纠纷；
（四）法律、法规规定的其他职责。
分项义务 · 「医疗纠纷人民调解委员会具体履行下列职责：」
-/
def check_6bc161365c4e_32 := review .obligation 4
theorem rule_6bc161365c4e_32 (xs : List Item) :
    check_6bc161365c4e_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6bc161365c4e_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6bc161365c4e_32 (List.replicate 4 .yes) = .clear := by decide
example : check_6bc161365c4e_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_6bc161365c4e_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文
第二条　本条例适用于本省行政区域内的企业、事业单位和民办非企业单位。
地域和事项 · 「本条例适用于本省行政区域内的企业、事业单位和民办非企业单位。」
-/
def domain_414b86f3c3b1_2 : Domain := ⟨"江西省", "", "的企业、事业单位和民办非企业单位", false⟩
def check_414b86f3c3b1_2 := route domain_414b86f3c3b1_2
theorem rule_414b86f3c3b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_414b86f3c3b1_2 p c fact other = .included ↔ territory domain_414b86f3c3b1_2 p c ∧
    fact domain_414b86f3c3b1_2.subject = .yes ∧ (domain_414b86f3c3b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_414b86f3c3b1_2 p c fact other
example : check_414b86f3c3b1_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_414b86f3c3b1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_414b86f3c3b1_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文
第十二条　属于职工（代表）大会审议的事项，应当每年至少公开一次，其他事项应当及时公开，或者根据职工（代表）大会的要求予以公开。
通过职工（代表）大会公开的事项，应当遵守下列程序：
（一）开会七日前公布会议议程和相关事项；
（二）会后公布职工（代表）大会审议、通过、决定的事项；
（三）组织职工对公开内容进行民主评议，评议的重点是内容的真实性、合法性、公平性；
（四）根据职工的评议意见，相关单位应当制定整改措施，并对职工提出的重要问题给予答复或者说明。
分项义务 · 「通过职工（代表）大会公开的事项，应当遵守下列程序：」
-/
def check_414b86f3c3b1_12 := review .obligation 4
theorem rule_414b86f3c3b1_12 (xs : List Item) :
    check_414b86f3c3b1_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_414b86f3c3b1_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_414b86f3c3b1_12 (List.replicate 4 .yes) = .clear := by decide
example : check_414b86f3c3b1_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_414b86f3c3b1_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第二条　本省行政区域内对窃电行为的预防和查处，适用本办法。
本办法所称窃电，是指以非法占用电能为目的，采用隐蔽或者其他手段不计量或者少计量用电的下列行为：
（一）在供电企业或者其他单位、个人的供电、用电设施上，擅自接线用电的；
（二）绕越法定的用电计量装置用电的；
（三）伪造或者擅自开启法定的用电计量装置封印用电的；
（四）故意损坏法定的用电计量装置，或者故意使法定的用电计量装置计量不准或者失效的；
（五）使用窃电装置的；
（六）使用非法用电充值卡或者非法使用用电充值卡的；
（七）采用其他方式窃电的。
地域和事项 · 「本省行政区域内对窃电行为的预防和查处，适用本办法。」
-/
def domain_d0bce740ef96_2 : Domain := ⟨"江西省", "", "对窃电行为的预防和查处", false⟩
def check_d0bce740ef96_2 := route domain_d0bce740ef96_2
theorem rule_d0bce740ef96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d0bce740ef96_2 p c fact other = .included ↔ territory domain_d0bce740ef96_2 p c ∧
    fact domain_d0bce740ef96_2.subject = .yes ∧ (domain_d0bce740ef96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d0bce740ef96_2 p c fact other
example : check_d0bce740ef96_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d0bce740ef96_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d0bce740ef96_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第六条　省能源主管部门是省人民政府电力主管部门，负责全省供用电监督管理工作。设区的市和县（市、区）人民政府电力主管部门负责本行政区域内的供用电监督管理工作。
电力主管部门在反窃电监督管理工作中履行下列职责：
（一）宣传、贯彻电力法律、法规；
（二）受理电力用户投诉，协调处理供用电纠纷；
（三）依法查处窃电行为；
（四）对电网经营企业、供电企业（以下统称供电企业）的用电安全检查工作进行监督管理；
（五）协助公安、司法机关查处窃电行为过程中发生的治安、刑事案件。
电力主管部门根据反窃电工作需要，可以依法配备电力监督检查人员。
分项义务 · 「电力主管部门在反窃电监督管理工作中履行下列职责：」
-/
def check_d0bce740ef96_6 := review .obligation 5
theorem rule_d0bce740ef96_6 (xs : List Item) :
    check_d0bce740ef96_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d0bce740ef96_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d0bce740ef96_6 (List.replicate 5 .yes) = .clear := by decide
example : check_d0bce740ef96_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_d0bce740ef96_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文
第二条　本省行政区域内的反间谍工作，适用本条例。
地域和事项 · 「本省行政区域内的反间谍工作，适用本条例。」
-/
def domain_a2d805f53855_2 : Domain := ⟨"江西省", "", "的反间谍工作", false⟩
def check_a2d805f53855_2 := route domain_a2d805f53855_2
theorem rule_a2d805f53855_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2d805f53855_2 p c fact other = .included ↔ territory domain_a2d805f53855_2 p c ∧
    fact domain_a2d805f53855_2.subject = .yes ∧ (domain_a2d805f53855_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2d805f53855_2 p c fact other
example : check_a2d805f53855_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a2d805f53855_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2d805f53855_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文
第二十五条　本省依法建立反间谍安全防范重点单位管理制度。
国家安全机关根据单位性质、所属行业、涉密等级、涉外程度以及是否发生过危害国家安全案事件等因素，会同有关部门制定并动态调整反间谍安全防范重点单位名录，并以书面形式告知重点单位。
有关的反间谍安全防范重点单位除履行其他法律、法规、规章规定的反间谍安全防范义务外，还应当履行下列义务：
（一）制定本单位核心涉密专家人身安全、科研项目安全、试验场所安全等反间谍安全保护方案，落实有关保护措施，必要时可以提请国家安全机关配合开展安全保护工作；
（二）发现不明无人驾驶航空器、热气球、滑翔伞、动力伞、气球等飞行高度低、飞行速度慢、雷达反射面积小的航空器和空飘物在本单位上空飞行的，及时向国家安全机关报告；
（三）国防科研生产单位、高等院校、科研机构以及涉及国家安全的企业应当建立对外交流合作管理、外来人员安全管理、周边环境安全巡查等反间谍安全防范制度。
分项义务 · 「有关的反间谍安全防范重点单位除履行其他法律、法规、规章规定的反间谍安全防范义务外，还应当履行下列义务：」
-/
def check_a2d805f53855_25 := review .obligation 3
theorem rule_a2d805f53855_25 (xs : List Item) :
    check_a2d805f53855_25 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a2d805f53855_25 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a2d805f53855_25 (List.replicate 3 .yes) = .clear := by decide
example : check_a2d805f53855_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_a2d805f53855_25 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第三条　本省行政区域内古树名木的保护管理，适用本条例。
地域和事项 · 「本省行政区域内古树名木的保护管理，适用本条例。」
-/
def domain_eebe8a9883e1_3 : Domain := ⟨"江西省", "", "古树名木的保护管理", false⟩
def check_eebe8a9883e1_3 := route domain_eebe8a9883e1_3
theorem rule_eebe8a9883e1_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eebe8a9883e1_3 p c fact other = .included ↔ territory domain_eebe8a9883e1_3 p c ∧
    fact domain_eebe8a9883e1_3.subject = .yes ∧ (domain_eebe8a9883e1_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_eebe8a9883e1_3 p c fact other
example : check_eebe8a9883e1_3 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_eebe8a9883e1_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eebe8a9883e1_3 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第十八条　鉴定机构开展司法鉴定业务应当履行下列职责：
（一）依法接受司法鉴定委托，按照依法登记的业务范围指派本机构相应的鉴定人实施司法鉴定并按时完成；
（二）管理和监督鉴定人依法执业；
（三）保证鉴定材料安全和鉴定操作符合标准或者技术规范；
（四）组织鉴定人参加教育培训，支持鉴定人参加相关学术活动，为鉴定人执业和出庭作证提供便利和必要的保障，维护鉴定人的合法权益；
（五）建立并落实鉴定委托受理、组织实施、检材管理、设备维护、复核监督、档案管理、收费管理、投诉处理、责任追究等管理制度；
（六）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（七）依法开展司法鉴定法律援助；
（八）接受司法行政部门的监督管理，配合有关部门调查、处理涉及本机构的举报、投诉；
（九）法律、法规规定的其他职责。
分项义务 · 「鉴定机构开展司法鉴定业务应当履行下列职责：」
-/
def check_f31bf9506cb9_18 := review .obligation 9
theorem rule_f31bf9506cb9_18 (xs : List Item) :
    check_f31bf9506cb9_18 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f31bf9506cb9_18 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f31bf9506cb9_18 (List.replicate 9 .yes) = .clear := by decide
example : check_f31bf9506cb9_18 (List.replicate 9 .unknown) = .pending := by decide
example : check_f31bf9506cb9_18 (List.replicate 8 .no) = .wrongCount := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第二十条　鉴定人在执业活动中应当履行下列义务：
（一）受所在执业鉴定机构指派按照规定时限独立完成鉴定工作，并出具鉴定意见，对鉴定意见负责；
（二）妥善保管送鉴的鉴材、样本和资料；
（三）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（四）依法出庭作证，回答与鉴定有关的询问；
（五）自觉接受司法行政部门的监督管理；
（六）受所在执业鉴定机构指派承担司法鉴定法律援助任务；
（七）接受司法鉴定业务教育培训；
（八）法律、法规规定的其他义务。
分项义务 · 「鉴定人在执业活动中应当履行下列义务：」
-/
def check_f31bf9506cb9_20 := review .obligation 8
theorem rule_f31bf9506cb9_20 (xs : List Item) :
    check_f31bf9506cb9_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f31bf9506cb9_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f31bf9506cb9_20 (List.replicate 8 .yes) = .clear := by decide
example : check_f31bf9506cb9_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_f31bf9506cb9_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第二十一条　有下列情形之一的，鉴定人应当回避：
（一）本人或者其近亲属与诉讼当事人、鉴定事项涉及的案件有利害关系的；
（二）参加过同一鉴定事项鉴定的；
（三）对同一鉴定事项提供过咨询意见的；
（四）参与过同一鉴定事项法庭质证的；
（五）法律、行政法规规定可能影响其独立、客观、公正鉴定的其他情形。
鉴定人自行提出回避的，由其所在的鉴定机构决定；委托人要求鉴定人回避的，应当向该鉴定人所在的鉴定机构提出，由鉴定机构决定。
委托人对鉴定机构作出的鉴定人不予回避的决定有异议的，可以撤销鉴定委托。
列举情形之一 · 「有下列情形之一的，鉴定人应当回避：」
-/
def check_f31bf9506cb9_21 := review .alternative 5
theorem rule_f31bf9506cb9_21 (xs : List Item) :
    check_f31bf9506cb9_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f31bf9506cb9_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f31bf9506cb9_21 (List.replicate 5 .no) = .clear := by decide
example : check_f31bf9506cb9_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_f31bf9506cb9_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第三十一条　有下列情形之一的，鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）委托人就原委托鉴定事项提供新的鉴定材料的；
（三）办案机关准许诉讼当事人申请或者认为需要补充鉴定的；
（四）其他依法需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原鉴定人进行。
列举情形之一 · 「有下列情形之一的，鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_f31bf9506cb9_31 := review .alternative 4
theorem rule_f31bf9506cb9_31 (xs : List Item) :
    check_f31bf9506cb9_31 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_f31bf9506cb9_31 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_f31bf9506cb9_31 (List.replicate 4 .no) = .clear := by decide
example : check_f31bf9506cb9_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_f31bf9506cb9_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文
第十八条　工商行政管理部门对市场的监督管理具体履行下列职责：
(一)宣传贯彻有关市场管理的法律、法规和规章；
(二)审查市场开办者制定的市场管理制度，并监督实施；
(三)受理消费者投诉，依法查处违法经营行为；
(四)依法对经济合同实施监督，调解市场内经济纠纷；
(五)依法指导、监督市场内的广告设置，查处虚假违法广告；
(六)建立市场监督管理和市场统计制度；
(七)组织开展创建文明市场活动。
分项义务 · 「工商行政管理部门对市场的监督管理具体履行下列职责：」
-/
def check_7380a93e5b7d_18 := review .obligation 7
theorem rule_7380a93e5b7d_18 (xs : List Item) :
    check_7380a93e5b7d_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7380a93e5b7d_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7380a93e5b7d_18 (List.replicate 7 .yes) = .clear := by decide
example : check_7380a93e5b7d_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_7380a93e5b7d_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文
第五条　本省行政区域内的国家机关、政党组织、社会团体、企业事业单位、基层群众性自治组织开展国防教育活动和公民接受国防教育，适用本条例。
地域和事项 · 「本省行政区域内的国家机关、政党组织、社会团体、企业事业单位、基层群众性自治组织开展国防教育活动和公民接受国防教育，适用本条例。」
-/
def domain_6946faa686b2_5 : Domain := ⟨"江西省", "", "的国家机关、政党组织、社会团体、企业事业单位、基层群众性自治组织开展国防教育活动和公民接受国防教育", false⟩
def check_6946faa686b2_5 := route domain_6946faa686b2_5
theorem rule_6946faa686b2_5 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6946faa686b2_5 p c fact other = .included ↔ territory domain_6946faa686b2_5 p c ∧
    fact domain_6946faa686b2_5.subject = .yes ∧ (domain_6946faa686b2_5.hasReferral = false ∨ other = .no) :=
  included_iff domain_6946faa686b2_5 p c fact other
example : check_6946faa686b2_5 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_6946faa686b2_5 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6946faa686b2_5 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文
第二条　本条例适用于本省行政区域内地质灾害的防治规划、预防、应急、治理和避让搬迁。
本条例所称的地质灾害，包括自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害。
地质灾害的等级划分为特大型、大型、中型、小型四种类型，划分标准按照国家有关规定执行。
地域和事项 · 「本条例适用于本省行政区域内地质灾害的防治规划、预防、应急、治理和避让搬迁。」
-/
def domain_7ae6630cecfb_2 : Domain := ⟨"江西省", "", "地质灾害的防治规划、预防、应急、治理和避让搬迁", false⟩
def check_7ae6630cecfb_2 := route domain_7ae6630cecfb_2
theorem rule_7ae6630cecfb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7ae6630cecfb_2 p c fact other = .included ↔ territory domain_7ae6630cecfb_2 p c ∧
    fact domain_7ae6630cecfb_2.subject = .yes ∧ (domain_7ae6630cecfb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7ae6630cecfb_2 p c fact other
example : check_7ae6630cecfb_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_7ae6630cecfb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7ae6630cecfb_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第二十四条　城镇体系规划、城市总体规划、镇总体规划和乡规划有下列情形之一的，组织编制机关方可按照国家规定的权限和程序进行修改：
(一)上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
(二)行政区划调整确需修改规划的；
(三)因国务院批准重大建设工程确需修改规划的；
(四)经评估确需修改规划的；
(五)城乡规划的审批机关认为应当修改规划的其他情形。
修改城镇体系规划、城市总体规划、镇总体规划和乡规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；修改涉及城市总体规划、镇总体规划强制性内容的，应当先向原审批机关提出专题报告，经同意后，方可编制修改方案。
修改后的城镇体系规划、城市总体规划、镇总体规划和乡规划，应当按原审批程序报批。
其他城乡规划确需修改的，按照《中华人民共和国城乡规划法》规定的程序和要求执行。
列举情形之一 · 「城镇体系规划、城市总体规划、镇总体规划和乡规划有下列情形之一的，组织编制机关方可按照国家规定的权限和程序进行修改：」
-/
def check_e1b3cf9d3cad_24 := review .alternative 5
theorem rule_e1b3cf9d3cad_24 (xs : List Item) :
    check_e1b3cf9d3cad_24 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e1b3cf9d3cad_24 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e1b3cf9d3cad_24 (List.replicate 5 .no) = .clear := by decide
example : check_e1b3cf9d3cad_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_e1b3cf9d3cad_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文
第二条　本省行政区域内城市和镇的控制性详细规划的编制、审批和实施，适用本条例。
地域和事项 · 「本省行政区域内城市和镇的控制性详细规划的编制、审批和实施，适用本条例。」
-/
def domain_466bca7dd46a_2 : Domain := ⟨"江西省", "", "城市和镇的控制性详细规划的编制、审批和实施", false⟩
def check_466bca7dd46a_2 := route domain_466bca7dd46a_2
theorem rule_466bca7dd46a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_466bca7dd46a_2 p c fact other = .included ↔ territory domain_466bca7dd46a_2 p c ∧
    fact domain_466bca7dd46a_2.subject = .yes ∧ (domain_466bca7dd46a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_466bca7dd46a_2 p c fact other
example : check_466bca7dd46a_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_466bca7dd46a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_466bca7dd46a_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文
第八条　土地出让方案应当包括下列内容：
（一）土地的坐落、四至范围、面积、地块的地面现状、宗地图及按国家法律规定的出让的年限和形式；
（二）项目投资计划和用地计划；
（三）土地的规划和开发建设、拆迁安置的具体要求；
（四）环境保护、卫生防疫、消防方面的要求；
（五）出让底价。
前款项目提出的时限，由市、县人民政府根据具体情况确定。
分项义务 · 「土地出让方案应当包括下列内容：」
-/
def check_0a05f7f7fd9a_8 := review .obligation 5
theorem rule_0a05f7f7fd9a_8 (xs : List Item) :
    check_0a05f7f7fd9a_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0a05f7f7fd9a_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0a05f7f7fd9a_8 (List.replicate 5 .yes) = .clear := by decide
example : check_0a05f7f7fd9a_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_0a05f7f7fd9a_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文
第二条　本省行政区域内开展城市更新活动，适用本条例。
本条例所称城市更新，是指在设区的市、县（市、区）城镇开发边界内开展的持续改善城市空间形态、功能和品质的建设和治理活动，主要包括既有建筑改造利用，城镇老旧小区整治改造，完整社区建设和老旧街区、厂（园）区、城中村等更新改造，以及完善城市功能，建设改造城市基础设施，修复城市生态系统和保护传承城市历史文化等情形。
地域和事项 · 「本省行政区域内开展城市更新活动，适用本条例。」
-/
def domain_17ff11528cde_2 : Domain := ⟨"江西省", "", "开展城市更新活动", false⟩
def check_17ff11528cde_2 := route domain_17ff11528cde_2
theorem rule_17ff11528cde_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17ff11528cde_2 p c fact other = .included ↔ territory domain_17ff11528cde_2 p c ∧
    fact domain_17ff11528cde_2.subject = .yes ∧ (domain_17ff11528cde_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17ff11528cde_2 p c fact other
example : check_17ff11528cde_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_17ff11528cde_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17ff11528cde_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第二条　本条例适用于本省行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内大气污染防治及其监督管理活动。」
-/
def domain_22c0a992b1de_2 : Domain := ⟨"江西省", "", "大气污染防治及其监督管理活动", false⟩
def check_22c0a992b1de_2 := route domain_22c0a992b1de_2
theorem rule_22c0a992b1de_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_22c0a992b1de_2 p c fact other = .included ↔ territory domain_22c0a992b1de_2 p c ∧
    fact domain_22c0a992b1de_2.subject = .yes ∧ (domain_22c0a992b1de_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_22c0a992b1de_2 p c fact other
example : check_22c0a992b1de_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_22c0a992b1de_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_22c0a992b1de_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第八条　教育主管部门应当加强对学校安全防范工作的部署、指导和检查，会同相关部门共同做好学生人身伤害事故预防工作，履行下列职责：
（一）建立健全学生人身伤害事故预防制度和学校安全工作考核监督机制，落实学校安全防范工作责任制和事故责任追究制；
（二）指导学校开展学生安全教育，建立教师安全培训制度，组织、指导教师安全知识培训；
（三）定期组织对学校的校舍、场地和其他公共设施，以及学校提供给学生使用的学具、教育教学和生活设施设备的安全检查；
（四）制定学校突发事件应急预案，协调学生人身伤害事故纠纷的应急处置；
（五）指导和监督学校建立健全并落实预防学生人身伤害事故的制度和措施；
（六）指导和监督学校建立健全校车安全管理制度，落实校车安全管理责任；
（七） 法律、法规规定的其他职责。
分项义务 · 「教育主管部门应当加强对学校安全防范工作的部署、指导和检查，会同相关部门共同做好学生人身伤害事故预防工作，履行下列职责：」
-/
def check_16bc05201aec_8 := review .obligation 7
theorem rule_16bc05201aec_8 (xs : List Item) :
    check_16bc05201aec_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_16bc05201aec_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_16bc05201aec_8 (List.replicate 7 .yes) = .clear := by decide
example : check_16bc05201aec_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_16bc05201aec_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第九条　公安机关应当履行下列职责：
（一）指导和监督学校做好内部安全保卫工作，构建校园内部治安防控网络；
（二）加强学校及其周边地区的治安工作，在治安情况复杂的学校周边地区设置警务室或者治安岗亭，安装监控设施，及时制止和依法查处扰乱学校秩序、侵害学生人身财产安全的违法犯罪行为；
（三）指导和监督学校做好校内消防工作，定期对学校进行消防安全监督检查，督促学校规范消防安全管理，消除火灾隐患；
（四）加强学校及其周边道路的交通安全管理，依法在学校附近设立交通安全标志，并在学校门前路段设置车辆禁停、警示、限速等标志标线，施划人行横道线，上学、放学时段维护交通繁忙路段学校出入口道路的交通秩序；
（五）加强对校车运行情况的监督检查，依法查处校车道路交通安全违法行为，定期将校车交通事故信息和驾驶人的道路交通安全违法行为抄送其所属单位和教育主管部门；
（六）协助学校开展治安、消防、禁毒和交通安全知识教育。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_16bc05201aec_9 := review .obligation 6
theorem rule_16bc05201aec_9 (xs : List Item) :
    check_16bc05201aec_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_16bc05201aec_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_16bc05201aec_9 (List.replicate 6 .yes) = .clear := by decide
example : check_16bc05201aec_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_16bc05201aec_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第十六条　除本条例第十三条、第十四条和第十五条规定外，中小学校还应当履行下列职责：
（一）合理安排学生上学、放学时间，保持疏散通道畅通；
（二）在学生上学、放学时段，应当组织门卫和保安人员在校门口在岗值守，组织教职工和成年志愿者在校门口维护秩序；
（三）按照校车安全管理的有关规定，建立健全校车安全管理制度；
（四）建立学生安全信息通报制度，将学校规定的学生到校和放学时间、学生提前离校情况，以及学生身体和心理的异常状况等关系学生安全的信息，及时告知其监护人或者抚养人；
（五）建立健全与家长的联系制度，建立家长委员会，为家庭教育提供指导，对涉及学生人身安全的重要事项，征求家长委员会的意见；
（六）重视学校留守儿童的安全管理工作，加强与留守儿童监护人或者抚养人、所在村（居）民委员会的沟通联系。
分项义务 · 「除本条例第十三条、第十四条和第十五条规定外，中小学校还应当履行下列职责：」
-/
def check_16bc05201aec_16 := review .obligation 6
theorem rule_16bc05201aec_16 (xs : List Item) :
    check_16bc05201aec_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_16bc05201aec_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_16bc05201aec_16 (List.replicate 6 .yes) = .clear := by decide
example : check_16bc05201aec_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_16bc05201aec_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第十七条　除本条例第十三条、第十四条和第十五条规定外，中等职业学校还应当履行下列职责：
（一）规范实习基地建设，完善实习管理制度，配备责任心强、熟悉安全生产常识的实习指导教师，为学生参加实习提供有效的安全保障；
（二）依照有关法律、法规规定，为学生提供必要的实习条件和安全的实习环境；
（三）与实习单位或者实习基地依法签订学生安全保障协议或者安全保障条款，明确双方对学生安全保障的责任和义务。
分项义务 · 「除本条例第十三条、第十四条和第十五条规定外，中等职业学校还应当履行下列职责：」
-/
def check_16bc05201aec_17 := review .obligation 3
theorem rule_16bc05201aec_17 (xs : List Item) :
    check_16bc05201aec_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_16bc05201aec_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_16bc05201aec_17 (List.replicate 3 .yes) = .clear := by decide
example : check_16bc05201aec_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_16bc05201aec_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第十八条　除本条例第十三条、第十四条和第十五条规定外，高等学校还应当履行下列职责：
（一）规范心理健康教育工作，建立健全心理健康教育和咨询的专门机构，按照规定配备专职或者兼职心理健康教育教师，完善学生心理健康预警和干预机制，对入校新生进行体检和心理健康测试；
（二）引导学生建立安全管理组织，提高学生自主进行安全防范与安全管理的能力；
（三）与合作办学者或者实习基地依法签订学生安全保障协议，明确双方对学生安全保障的责任和义务。
分项义务 · 「除本条例第十三条、第十四条和第十五条规定外，高等学校还应当履行下列职责：」
-/
def check_16bc05201aec_18 := review .obligation 3
theorem rule_16bc05201aec_18 (xs : List Item) :
    check_16bc05201aec_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_16bc05201aec_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_16bc05201aec_18 (List.replicate 3 .yes) = .clear := by decide
example : check_16bc05201aec_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_16bc05201aec_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第十九条　学校教职工应当履行下列职责：
（一）发现学生行为具有危险性或者学生遭受侵害时，应当及时进行告诫、制止、保护，并及时报告学校或者有关部门；
（二）在教育教学活动中发现学生生理、心理有异常的，应当及时处理；
（三）在工作岗位上遇到紧急情况时，应当及时采取必要措施优先保护学生人身安全。
学校教职工在教育教学活动中应当尊重学生人格，不得对学生实施侮辱、歧视、殴打、体罚、变相体罚或者利用学生惩罚等其他人身侵害行为。
分项义务 · 「学校教职工应当履行下列职责：」
-/
def check_16bc05201aec_19 := review .obligation 3
theorem rule_16bc05201aec_19 (xs : List Item) :
    check_16bc05201aec_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_16bc05201aec_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_16bc05201aec_19 (List.replicate 3 .yes) = .clear := by decide
example : check_16bc05201aec_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_16bc05201aec_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第四条　法县级以上人民政府财政部门(以下简称财政部门)管理本行政区域内的会计工作，履行下列职责：
（一）宣传并组织实施会计法律、法规和国家统一的会计制度(以下简称会计制度)；
（二）对会计核算单位实施业务指导和监督，对单位的会计凭证、会计账簿、财务会计报告和其他会计资料是否真实、完整实施监管；
（三）对会计中介机构实施业务指导和监督；
（四）组织管理会计人员继续教育工作；
（五）法律、法规、规章规定的其他职责。
分项义务 · 「法县级以上人民政府财政部门(以下简称财政部门)管理本行政区域内的会计工作，履行下列职责：」
-/
def check_306f0468118d_4 := review .obligation 5
theorem rule_306f0468118d_4 (xs : List Item) :
    check_306f0468118d_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_306f0468118d_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_306f0468118d_4 (List.replicate 5 .yes) = .clear := by decide
example : check_306f0468118d_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_306f0468118d_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第九条　办理《会计法》第十条所列的经济业务事项必须填制或者取得原始凭证，并及时送交会计机构。原始凭证应当具备下列内容：
（一）凭证名称、填制凭证的日期；
（二）填制凭证单位的名称或者填制人姓名；
（三）接受凭证的单位名称；
（四）经济业务内容、数量、单价和金额；
（五）经办人员签名或者盖章；
（六）会计制度规定的其他内容。
从外单位取得的原始凭证，应当盖有填制单位的印章；从个人取得的原始凭证，应当有填制人员的签名或者盖章。自制原始凭证应当有经办单位负责人或者其指定的人员签名或者盖章。对外开出的原始凭证，应当加盖本单位印章。
分项义务 · 「原始凭证应当具备下列内容：」
-/
def check_306f0468118d_9 := review .obligation 6
theorem rule_306f0468118d_9 (xs : List Item) :
    check_306f0468118d_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_306f0468118d_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_306f0468118d_9 (List.replicate 6 .yes) = .clear := by decide
example : check_306f0468118d_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_306f0468118d_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第十条　会计机构、会计人员应当对原始凭证的合法性、真实性、准确性、完整性进行审核，并根据经过审核的原始凭证及有关资料编制记账凭证。记账凭证应当具备下列内容：
（一）填制凭证日期、凭证编号、所附原始凭证张数；
（二）经济业务摘要、会计科目、金额；
（三）填制凭证人员、记账人员、会计机构负责人(会计主管人员)签名或者盖章；
（四）会计制度规定的其他内容。
实行会计电算化的单位，对于机制记账凭证，应当保证其数字准确、凭证真实；机制记账凭证应当加盖制单人员、审核人员、记账人员及会计机构负责人(会计主管人员)印章或者签字。
分项义务 · 「记账凭证应当具备下列内容：」
-/
def check_306f0468118d_10 := review .obligation 4
theorem rule_306f0468118d_10 (xs : List Item) :
    check_306f0468118d_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_306f0468118d_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_306f0468118d_10 (List.replicate 4 .yes) = .clear := by decide
example : check_306f0468118d_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_306f0468118d_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文
第四条　代表应当履行下列义务：
(一)模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
(二)按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；
(三)积极参加统一组织的视察、专题调研、执法检查等履职活动；
(四)加强履职学习和调查研究，不断提高执行代表职务的能力；
(五)与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
(六)自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
(七)法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_edbfb52739d6_4 := review .obligation 7
theorem rule_edbfb52739d6_4 (xs : List Item) :
    check_edbfb52739d6_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_edbfb52739d6_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_edbfb52739d6_4 (List.replicate 7 .yes) = .clear := by decide
example : check_edbfb52739d6_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_edbfb52739d6_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文
第三十九条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡镇人民代表大会报告：
(一)因刑事案件被羁押正在受侦查、起诉、审判的；
(二)被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡镇人民代表大会报告：」
-/
def check_edbfb52739d6_39 := review .alternative 2
theorem rule_edbfb52739d6_39 (xs : List Item) :
    check_edbfb52739d6_39 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_edbfb52739d6_39 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_edbfb52739d6_39 (List.replicate 2 .no) = .clear := by decide
example : check_edbfb52739d6_39 (List.replicate 2 .unknown) = .pending := by decide
example : check_edbfb52739d6_39 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文
第四十条　代表有下列情形之一的，其代表资格终止：
(一)迁出或者调离本行政区域的；
(二)辞职被接受的；
(三)未经批准两次不出席本级人民代表大会会议的；
(四)被罢免的；
(五)丧失中华人民共和国国籍的；
(六)依照法律被剥夺政治权利的；
(七)丧失行为能力的。
代表迁出或者调离本行政区域，应当及时告知原选区或者原选举单位和本级人民代表大会常务委员会或者乡镇人民代表大会。
县级以上的地方各级人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会常务委员会，由本级人民代表大会常务委员会予以公告。乡镇人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会，由本级人民代表大会予以公告。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_edbfb52739d6_40 := review .alternative 7
theorem rule_edbfb52739d6_40 (xs : List Item) :
    check_edbfb52739d6_40 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_edbfb52739d6_40 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_edbfb52739d6_40 (List.replicate 7 .no) = .clear := by decide
example : check_edbfb52739d6_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_edbfb52739d6_40 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文
第六条　县、不设区的市、市辖区（以下简称县）以上农业技术推广机构在上级农业技术推广机构的指导下，履行下列职责：
（一）参与制订农业技术推广规划、计划和技术标准，负责组织实施本地农业技术推广计划，实行目标管理；
（二）提供农业技术、信息服务，总结推广先进经验；
（三）指导下级农业技术推广机构、农民专业合作社、群众性科技组织和农民技术人员的农业技术推广活动；
（四）开展专业调查、监测、预报、评估、咨询活动；
（五）宣传、普及农业科技知识，培训农业专业科技人员、农民技术人员和科技示范户；
（六）对确定推广的农业技术进行试验、示范；
（七）负责农业技术推广基础设施管理。
分项义务 · 「县、不设区的市、市辖区（以下简称县）以上农业技术推广机构在上级农业技术推广机构的指导下，履行下列职责：」
-/
def check_87477599c5d5_6 := review .obligation 7
theorem rule_87477599c5d5_6 (xs : List Item) :
    check_87477599c5d5_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_87477599c5d5_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_87477599c5d5_6 (List.replicate 7 .yes) = .clear := by decide
example : check_87477599c5d5_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_87477599c5d5_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文
第八条　乡（镇）农业技术推广机构履行下列职责：
（一）根据农业技术推广计划，结合本地实际，负责农业技术的试验、示范和推广工作；
（二）提供农业技术、信息服务，开展农业技术承包；
（三）指导村农业技术服务组织、农民专业合作社和群众性科技组织的农业技术推广活动；
（四）对农民技术人员、科技示范户进行技术培训和技术指导，宣传、普及农业科技知识；
（五）开展各种农业技术指导与物资供应相结合的经营服务。
分项义务 · 「乡（镇）农业技术推广机构履行下列职责：」
-/
def check_87477599c5d5_8 := review .obligation 5
theorem rule_87477599c5d5_8 (xs : List Item) :
    check_87477599c5d5_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87477599c5d5_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87477599c5d5_8 (List.replicate 5 .yes) = .clear := by decide
example : check_87477599c5d5_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_87477599c5d5_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第二条　本办法适用于本省行政区域内农村土地承包经营和管理活动。
地域和事项 · 「本办法适用于本省行政区域内农村土地承包经营和管理活动。」
-/
def domain_e091b4510f99_2 : Domain := ⟨"江西省", "", "农村土地承包经营和管理活动", false⟩
def check_e091b4510f99_2 := route domain_e091b4510f99_2
theorem rule_e091b4510f99_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e091b4510f99_2 p c fact other = .included ↔ territory domain_e091b4510f99_2 p c ∧
    fact domain_e091b4510f99_2.subject = .yes ∧ (domain_e091b4510f99_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e091b4510f99_2 p c fact other
example : check_e091b4510f99_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e091b4510f99_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e091b4510f99_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第四十一条　有下列情形之一的，应当变更土地承包合同和土地承包经营权证：
（一）依法征收、征用、占用致使承包方部分承包地丧失的；
（二）经依法对承包地进行调整致使承包地位置、面积发生变动的；
（三）因互换、转让方式以外的其他方式致使土地承包经营权分立、合并的；
（四）承包方自愿交回部分承包地的；
（五）法律、法规规定的其他情形。
土地承包经营权互换、转让的，当事人可以申请办理土地承包经营权证变更登记。
列举情形之一 · 「有下列情形之一的，应当变更土地承包合同和土地承包经营权证：」
-/
def check_e091b4510f99_41 := review .alternative 5
theorem rule_e091b4510f99_41 (xs : List Item) :
    check_e091b4510f99_41 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e091b4510f99_41 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e091b4510f99_41 (List.replicate 5 .no) = .clear := by decide
example : check_e091b4510f99_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_e091b4510f99_41 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第四十五条　有下列情形之一的，应当解除或者终止承包合同，并由登记机构依法收回土地承包经营权证：
（一）承包方提出书面申请，自愿交回全部承包地的；
（二）依法征收、征用、占用致使承包方全部承包地丧失的；
（三）承包耕地和草地的农户消亡的；
（四）发包方依法收回全部承包地的；
（五）法律、法规规定的其他情形。
承包方无正当理由拒绝交回土地承包经营权证的，由登记机构注销该证（包括编号），并予以公告。
列举情形之一 · 「有下列情形之一的，应当解除或者终止承包合同，并由登记机构依法收回土地承包经营权证：」
-/
def check_e091b4510f99_45 := review .alternative 5
theorem rule_e091b4510f99_45 (xs : List Item) :
    check_e091b4510f99_45 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e091b4510f99_45 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e091b4510f99_45 (List.replicate 5 .no) = .clear := by decide
example : check_e091b4510f99_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_e091b4510f99_45 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文
第三十九条　常务委员会执法检查工作由本级人民代表大会有关专门委员会或者常务委员会有关工作机构具体组织实施。
有关专门委员会或者常务委员会有关工作机构应当制定具体工作方案，提请主任会议讨论通过。执法检查方案应当包括下列内容：
（一）执法检查的重点内容；
（二）执法检查组的组成人员；
（三）执法检查的方式和步骤；
（四）执法检查的要求和其他注意事项。
执法检查前，有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
分项义务 · 「执法检查方案应当包括下列内容：」
-/
def check_269aa5382a83_39 := review .obligation 4
theorem rule_269aa5382a83_39 (xs : List Item) :
    check_269aa5382a83_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_269aa5382a83_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_269aa5382a83_39 (List.replicate 4 .yes) = .clear := by decide
example : check_269aa5382a83_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_269aa5382a83_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文
第二条　本省行政区域内国家通用语言文字的使用、管理和监督，适用本办法。
本办法所称的国家通用语言文字是普通话和规范汉字。
地域和事项 · 「本省行政区域内国家通用语言文字的使用、管理和监督，适用本办法。」
-/
def domain_5347b250296c_2 : Domain := ⟨"江西省", "", "国家通用语言文字的使用、管理和监督", false⟩
def check_5347b250296c_2 := route domain_5347b250296c_2
theorem rule_5347b250296c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5347b250296c_2 p c fact other = .included ↔ territory domain_5347b250296c_2 p c ∧
    fact domain_5347b250296c_2.subject = .yes ∧ (domain_5347b250296c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5347b250296c_2 p c fact other
example : check_5347b250296c_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5347b250296c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5347b250296c_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文
第二十条　有下列情形之一的，可以保留或者使用繁体字、异体字：
（一）文物古迹；
（二）姓氏中的异体字；
（三）书法、篆刻等艺术作品；
（四）题词和招牌的手书字；
（五）出版、教学、研究中确需使用的；
（六）老字号牌匾的原有字迹；
（七）经国务院有关部门批准的特殊情况。
手书招牌和公共场所题词，提倡使用规范汉字；已经使用或者确需使用繁体字、异体字的，应当在明显的位置配放规范汉字的副牌。
人名用字提倡使用规范汉字、常用字。
列举情形之一 · 「有下列情形之一的，可以保留或者使用繁体字、异体字：」
-/
def check_5347b250296c_20 := review .alternative 7
theorem rule_5347b250296c_20 (xs : List Item) :
    check_5347b250296c_20 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_5347b250296c_20 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_5347b250296c_20 (List.replicate 7 .no) = .clear := by decide
example : check_5347b250296c_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_5347b250296c_20 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文
第三十条　依法取得使用权的国有土地，未经法定程序不得擅自改变土地用途。有下列情形之一，确需改变的，应当报原批准用地的人民政府批准：
（一）因国土空间规划修改，使土地用途发生改变的；
（二）国家、省重大建设项目确需改变土地用途的；
（三）法律、法规规定需要改变土地用途的其它情形。
以有偿方式取得的土地经批准改变土地用途的，设区的市、县（市）人民政府自然资源主管部门与土地使用权人应当变更土地使用权有偿使用合同或者重新签订有偿使用合同。
列举情形之一 · 「有下列情形之一，确需改变的，应当报原批准用地的人民政府批准：」
-/
def check_a99591739121_30 := review .alternative 3
theorem rule_a99591739121_30 (xs : List Item) :
    check_a99591739121_30 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_a99591739121_30 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_a99591739121_30 (List.replicate 3 .no) = .clear := by decide
example : check_a99591739121_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_a99591739121_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文
第三条　居民委员会向居民会议负责并报告工作，并依法履行下列职责：
（一）宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民遵纪守法，履行依法应尽的义务；
（二）召集和主持居民会议，组织居民落实居民会议的决定；
（三）办理本居住地区居民的公共事务和公益事业，兴办便民利民的生产生活服务事业，开展社区服务活动，为居民生活提供方便；
（四）开展创建文明安全楼院、五好家庭等多种形式的社会主义精神文明建设活动，普及文化科学知识，组织健康的文体活动，树立尊老爱幼、拥军优属、帮残助弱、婚事新办、丧事简办的新风尚；
（五）调解民间纠纷，协调居民之间的关系，促进居民家庭、邻里团结和睦；
（六）开展社会治安综合治理工作，协助有关部门制止赌博和迷信活动，督促居民落实防火防盗措施，对刑满释放人员进行帮助教育；
（七）协助人民政府或者街道办事处开展与居民利益有关的城市公共卫生、城市绿化、环境保护、计划生育、优抚救济、暂住人口管理、青少年教育等工作，以及招生、招工、招干、参军的推荐考察工作；
（八）向人民政府或者街道办事处反映居民的意见、要求和建议。
分项义务 · 「居民委员会向居民会议负责并报告工作，并依法履行下列职责：」
-/
def check_cd1eb8dfc463_3 := review .obligation 8
theorem rule_cd1eb8dfc463_3 (xs : List Item) :
    check_cd1eb8dfc463_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_cd1eb8dfc463_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_cd1eb8dfc463_3 (List.replicate 8 .yes) = .clear := by decide
example : check_cd1eb8dfc463_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_cd1eb8dfc463_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文
第五条　县级以上人民政府负责妇女儿童工作的机构负责组织、协调、指导、督促有关部门做好妇女权益的保障工作，依法履行下列职责：
（一）研究保障妇女权益的重大事项，具体组织制定并实施本行政区域的妇女发展规划；
（二）参与涉及妇女权益重大问题的地方性法规、政府规章和其他规范性文件的制定或者修改，协调推动保障妇女合法权益的法律、法规、规章和其他规范性文件的贯彻实施；
（三）督促有关部门依法查处侵害妇女权益的行为；
（四）依照国家和本省规定应当履行的其他职责。
县级以上人民政府有关部门在各自的职责范围内做好妇女权益的保障工作，组织开展妇女发展规划实施、监测、评估等工作。
乡镇人民政府、街道办事处、村民委员会、居民委员会应当明确人员负责妇女权益保障工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构负责组织、协调、指导、督促有关部门做好妇女权益的保障工作，依法履行下列职责：」
-/
def check_59500a935225_5 := review .obligation 4
theorem rule_59500a935225_5 (xs : List Item) :
    check_59500a935225_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_59500a935225_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_59500a935225_5 (List.replicate 4 .yes) = .clear := by decide
example : check_59500a935225_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_59500a935225_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第二条　本省行政区域内工程建设项目的招标投标活动及其监督管理，适用本办法。
地域和事项 · 「本省行政区域内工程建设项目的招标投标活动及其监督管理，适用本办法。」
-/
def domain_db8c38cd5f79_2 : Domain := ⟨"江西省", "", "工程建设项目的招标投标活动及其监督管理", false⟩
def check_db8c38cd5f79_2 := route domain_db8c38cd5f79_2
theorem rule_db8c38cd5f79_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db8c38cd5f79_2 p c fact other = .included ↔ territory domain_db8c38cd5f79_2 p c ∧
    fact domain_db8c38cd5f79_2.subject = .yes ∧ (domain_db8c38cd5f79_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db8c38cd5f79_2 p c fact other
example : check_db8c38cd5f79_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_db8c38cd5f79_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db8c38cd5f79_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第三十四条　评标专家在评标活动中，依法对投标文件独立进行评审，评审意见不受任何单位和个人的干预。评标专家参加评标活动可以依法取得劳务报酬。
评标专家应当履行下列义务：
（一）客观、公正地评标；
（二）对评标项目保密；
（三）在中标结果确定之前，不得与投标人及其利害关系人私下接触；
（四）除依法取得劳务报酬外，不得收受招标人、投标人及其利害关系人财物或者获取其他利益；
（五）对本人提出的评审意见承担相应的法律责任；
（六）依法提出回避申请；
（七）对行政监督部门的监督、检查活动予以协助和配合。
分项义务 · 「评标专家应当履行下列义务：」
-/
def check_db8c38cd5f79_34 := review .obligation 7
theorem rule_db8c38cd5f79_34 (xs : List Item) :
    check_db8c38cd5f79_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_db8c38cd5f79_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_db8c38cd5f79_34 (List.replicate 7 .yes) = .clear := by decide
example : check_db8c38cd5f79_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_db8c38cd5f79_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第六十六条　投标人相互串通投标或者与招标人串通投标的，投标人向招标人或者评标委员会成员行贿谋取中标的，中标无效；构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依照招标投标法第五十三条的规定处罚。投标人未中标的，对单位的罚款金额按照招标项目合同金额依照招标投标法规定的比例计算。
投标人有下列行为之一的，属于招标投标法第五十三条规定的情节严重行为，由有关行政监督部门取消其一年至两年内参加依法必须进行招标的项目的投标资格：
（一）以行贿谋取中标；
（二）三年内两次以上串通投标；
（三）串通投标行为损害招标人、其他投标人或者国家、集体、公民的合法利益，造成直接经济损失三十万元以上；
（四）其他串通投标情节严重的行为。
投标人自本条第二款规定的处罚执行期限届满之日起三年内又有该款所列违法行为之一的，或者串通投标、以行贿谋取中标情节特别严重的，由工商行政管理部门吊销营业执照。
法律、行政法规对串通投标报价行为的处罚另有规定的，适用其规定。
列举情形之一 · 「投标人有下列行为之一的，属于招标投标法第五十三条规定的情节严重行为，由有关行政监督部门取消其一年至两年内参加依法必须进行招标的项目的投标资格：」
-/
def check_db8c38cd5f79_66 := review .alternative 4
theorem rule_db8c38cd5f79_66 (xs : List Item) :
    check_db8c38cd5f79_66 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_db8c38cd5f79_66 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_db8c38cd5f79_66 (List.replicate 4 .no) = .clear := by decide
example : check_db8c38cd5f79_66 (List.replicate 4 .unknown) = .pending := by decide
example : check_db8c38cd5f79_66 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第六十七条　投标人以他人名义投标或者以其他方式弄虚作假骗取中标的，中标无效；构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依照招标投标法第五十四条的规定处罚。依法必须进行招标的项目的投标人未中标的，对单位的罚款金额按照招标项目合同金额依照招标投标法规定的比例计算。
投标人有下列行为之一的，属于招标投标法第五十四条规定的情节严重行为，由有关行政监督部门取消其一年至三年内参加依法必须进行招标的项目的投标资格：
（一）伪造、变造资格、资质证书或者其他许可证件骗取中标；
（二）三年内两次以上使用他人名义投标；
（三）弄虚作假骗取中标给招标人造成直接经济损失三十万元以上；
（四）其他弄虚作假骗取中标情节严重的行为。
投标人自本条第二款规定的处罚执行期限届满之日起三年内又有该款所列违法行为之一的，或者弄虚作假骗取中标情节特别严重的，由工商行政管理部门吊销营业执照。
列举情形之一 · 「投标人有下列行为之一的，属于招标投标法第五十四条规定的情节严重行为，由有关行政监督部门取消其一年至三年内参加依法必须进行招标的项目的投标资格：」
-/
def check_db8c38cd5f79_67 := review .alternative 4
theorem rule_db8c38cd5f79_67 (xs : List Item) :
    check_db8c38cd5f79_67 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_db8c38cd5f79_67 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_db8c38cd5f79_67 (List.replicate 4 .no) = .clear := by decide
example : check_db8c38cd5f79_67 (List.replicate 4 .unknown) = .pending := by decide
example : check_db8c38cd5f79_67 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文
第八条　村民会议履行下列职责：
（一）讨论决定涉及全体村民利益的事项；
（二）制定和修改本村村民自治章程、村规民约；
（三）制定和修改本村发展规划；
（四）审议村民委员会的年度工作报告、财务收支情况；
（五）评议村民委员会成员及本村其他享受误工补贴的人员；
（六）撤销或者变更村民委员会不适当的决定；
（七）撤销或者变更村民代表会议不适当的决定。
村民会议可以授权村民代表会议行使前款第一项、第四项、第五项、第六项职权。
村民会议对村民代表会议授权，可以通过召开村民会议的形式进行，也可以在制定、修改村民自治章程中明确。授权应当明确授权事项、授权期限。
分项义务 · 「村民会议履行下列职责：」
-/
def check_a76189e16ff2_8 := review .obligation 7
theorem rule_a76189e16ff2_8 (xs : List Item) :
    check_a76189e16ff2_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a76189e16ff2_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a76189e16ff2_8 (List.replicate 7 .yes) = .clear := by decide
example : check_a76189e16ff2_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_a76189e16ff2_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文
第十三条　矿长对本企业安全生产工作履行下列职责：
（一）贯彻执行矿山安全法律、法规和安全标准；
（二）主持制定安全工作计划、安全教育计划和安全规章制度、矿山事故防范措施并组织落实；
（三）定期组织安全检查，及时消除事故隐患；
（四）按规定提取和使用安全技术措施专项经费；
（五）定期向职工代表大会或者职工大会报告安全生产工作；
（六）发生事故时，组织指挥抢险救护工作。
分项义务 · 「矿长对本企业安全生产工作履行下列职责：」
-/
def check_ff68e9000a86_13 := review .obligation 6
theorem rule_ff68e9000a86_13 (xs : List Item) :
    check_ff68e9000a86_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ff68e9000a86_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ff68e9000a86_13 (List.replicate 6 .yes) = .clear := by decide
example : check_ff68e9000a86_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_ff68e9000a86_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文
第二十条　县级以上人民政府矿山安全监管部门，对本辖区内的矿山安全工作实施统一监督，除履行《矿山安全法》第三十三条规定的职责外，还应当履行下列职责：
（一）参加有关矿山安全生产的新技术、新工艺、新设备和科研成果的技术鉴定；
（二）负责矿长和有关特种作业人员的安全技术业务资格的审查认定；
（三）负责组织实施矿山安全生产条件认证制度。
分项义务 · 「县级以上人民政府矿山安全监管部门，对本辖区内的矿山安全工作实施统一监督，除履行《矿山安全法》第三十三条规定的职责外，还应当履行下列职责：」
-/
def check_ff68e9000a86_20 := review .obligation 3
theorem rule_ff68e9000a86_20 (xs : List Item) :
    check_ff68e9000a86_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ff68e9000a86_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ff68e9000a86_20 (List.replicate 3 .yes) = .clear := by decide
example : check_ff68e9000a86_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_ff68e9000a86_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文
第二十四条　县级以上人民政府矿山行业管理部门根据各自职责管理矿山安全工作，除履行《矿山安全法》第三十四条规定的职责外，还应当履行下列职责：
（一）制定行业安全管理目标、规划、计划；
（二）指导和督促矿山企业落实防范措施、消除事故隐患、治理职业危害；
（三）检查、督促矿山企业按规定提取和使用安全技术措施专项费用；
（四）组织、指导矿山救护工作；
（五）组织矿山安全科学技术研究及其成果的鉴定和推广应用。
县级以上矿山行业管理部门根据需要设置矿山安全管理机构或者配备矿山安全管理人员。
分项义务 · 「县级以上人民政府矿山行业管理部门根据各自职责管理矿山安全工作，除履行《矿山安全法》第三十四条规定的职责外，还应当履行下列职责：」
-/
def check_ff68e9000a86_24 := review .obligation 5
theorem rule_ff68e9000a86_24 (xs : List Item) :
    check_ff68e9000a86_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ff68e9000a86_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ff68e9000a86_24 (List.replicate 5 .yes) = .clear := by decide
example : check_ff68e9000a86_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_ff68e9000a86_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文
第二十五条　乡（镇）人民政府必须加强对乡镇矿山企业安全工作的监督和管理，履行下列职责：
（一）检查、督促乡镇矿山企业贯彻执行矿山安全法律、法规；
（二）制止无证开采、越界开采和其他危害矿山安全的违法行为；
（三）督促乡镇矿山企业对职工进行安全教育和培训；
（四）组织乡镇矿山企业制定和落实矿山事故隐患防范措施；
（五）检查、督促乡镇矿山企业安全技术措施专项费用的提取和使用；
（六）督促乡镇矿山企业定期检查、维修有特殊安全要求的设备、器材、防护用品以及安全检测仪器；
（七）组织乡镇矿山企业的安全抢险救护，参加矿山事故的调查处理。
分项义务 · 「乡（镇）人民政府必须加强对乡镇矿山企业安全工作的监督和管理，履行下列职责：」
-/
def check_ff68e9000a86_25 := review .obligation 7
theorem rule_ff68e9000a86_25 (xs : List Item) :
    check_ff68e9000a86_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ff68e9000a86_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ff68e9000a86_25 (List.replicate 7 .yes) = .clear := by decide
example : check_ff68e9000a86_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_ff68e9000a86_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文
第六条　县级以上人民政府设立的老龄工作议事协调机构履行下列职责：
（一）宣传、贯彻有关老年人权益保障工作的法律、法规以及政策；
（二）拟制并协调实施老龄事业发展规划和年度计划；
（三）组织、指导、协调、检查、督促有关单位做好老年人权益保障工作；
（四）开展老龄工作的调查研究、统计分析，参与制定涉及老年人权益的政策措施；
（五）负责对老年人组织的指导工作。
县级以上人民政府老龄工作机构的办事机构具体负责老年人权益保障工作的日常事务。
乡镇人民政府、街道办事处应当确定专（兼）职人员具体负责老年人权益保障工作。
国家机关、社会团体、企业事业单位和其他组织应当按照各自职责，做好老年人权益保障工作。
分项义务 · 「县级以上人民政府设立的老龄工作议事协调机构履行下列职责：」
-/
def check_a0a3e8b3a550_6 := review .obligation 5
theorem rule_a0a3e8b3a550_6 (xs : List Item) :
    check_a0a3e8b3a550_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a0a3e8b3a550_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a0a3e8b3a550_6 (List.replicate 5 .yes) = .clear := by decide
example : check_a0a3e8b3a550_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_a0a3e8b3a550_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文
第二条　在本省行政区域内从事能源利用、节能管理和节能技术的开发、应用等活动，适用本办法。
地域和事项 · 「在本省行政区域内从事能源利用、节能管理和节能技术的开发、应用等活动，适用本办法。」
-/
def domain_c18e0e5a40f5_2 : Domain := ⟨"江西省", "", "从事能源利用、节能管理和节能技术的开发、应用等活动", false⟩
def check_c18e0e5a40f5_2 := route domain_c18e0e5a40f5_2
theorem rule_c18e0e5a40f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c18e0e5a40f5_2 p c fact other = .included ↔ territory domain_c18e0e5a40f5_2 p c ∧
    fact domain_c18e0e5a40f5_2.subject = .yes ∧ (domain_c18e0e5a40f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c18e0e5a40f5_2 p c fact other
example : check_c18e0e5a40f5_2 "江西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c18e0e5a40f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c18e0e5a40f5_2 "江西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
