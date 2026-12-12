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

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文
第二条　本省行政区域内开展一枚印章管审批及其监督管理活动，适用本条例。
本条例所称一枚印章管审批，是指将同级人民政府有关部门的行政审批事项对应的行政审批职权相对集中到一个部门，并统一使用一枚行政审批专用印章开展行政审批的活动。
地域和事项 · 「本省行政区域内开展一枚印章管审批及其监督管理活动，适用本条例。」
-/
def domain_674456536423_2 : Domain := ⟨"山西省", "", "开展一枚印章管审批及其监督管理活动", false⟩
def check_674456536423_2 := route domain_674456536423_2
theorem rule_674456536423_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_674456536423_2 p c fact other = .included ↔ territory domain_674456536423_2 p c ∧
    fact domain_674456536423_2.subject = .yes ∧ (domain_674456536423_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_674456536423_2 p c fact other
example : check_674456536423_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_674456536423_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_674456536423_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文
第五条　人大街道工委履行下列职责：
（一）宣传和贯彻宪法、法律、法规和人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内各级人大代表，听取和反映其建议、批评和意见，帮助其解决执行代表职务中遇到的困难和问题；
（三）建设和管理代表联络站（点），为各级人大代表执行代表职务提供服务保障；
（四）组织街道辖区内不设区的市、市辖区人民代表大会代表围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，开展视察和专题调研；
（五）为街道辖区内不设区的市、市辖区人民代表大会代表出席人民代表大会提供服务保障，协助代表提出议案、建议、批评和意见；
（六）组织街道辖区内不设区的市、市辖区人民代表大会代表向原选区选民报告履职情况；
（七）受理和接待来信来访，听取和反映群众的建议、批评和意见；
（八）法律、法规规定的其他职责。
分项义务 · 「人大街道工委履行下列职责：」
-/
def check_0a8363e350aa_5 := review .obligation 8
theorem rule_0a8363e350aa_5 (xs : List Item) :
    check_0a8363e350aa_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0a8363e350aa_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0a8363e350aa_5 (List.replicate 8 .yes) = .clear := by decide
example : check_0a8363e350aa_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_0a8363e350aa_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文
第二条　本省行政区域内的中医药服务、产业发展、传承创新及其监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内的中医药服务、产业发展、传承创新及其监督管理等活动，适用本条例。」
-/
def domain_bcead7c4429f_2 : Domain := ⟨"山西省", "", "的中医药服务、产业发展、传承创新及其监督管理等活动", false⟩
def check_bcead7c4429f_2 := route domain_bcead7c4429f_2
theorem rule_bcead7c4429f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bcead7c4429f_2 p c fact other = .included ↔ territory domain_bcead7c4429f_2 p c ∧
    fact domain_bcead7c4429f_2.subject = .yes ∧ (domain_bcead7c4429f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bcead7c4429f_2 p c fact other
example : check_bcead7c4429f_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_bcead7c4429f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bcead7c4429f_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第三十二条　在乡镇人民代表大会闭会期间，主席团依法履行下列职责：
（一）安排代表听取和讨论乡镇人民政府的专项工作报告；
（二）组织代表检查法律、法规，上级人民代表大会及其常务委员会和乡镇人民代表大会决议、决定的实施情况；
（三）组织代表对乡镇人民政府和有关单位的工作进行视察；或者根据代表要求，联系安排乡镇或者上级的代表持代表证就地进行视察；
（四）组织代表围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，开展专题调研；
（五）向有关机关、组织转交执法检查报告、视察报告和专题调研报告，并督促反馈报告中所提意见建议的研究处理情况；
（六）听取和反映代表和群众对乡镇人民政府工作的建议、批评和意见；
（七）将代表提出的建议、批评和意见交有关机关和组织研究办理并负责答复；
（八）根据工作需要，开展代表接待选民、代表履职学习等活动；
（九）组织代表向原选区选民报告履职情况；
（十）负责代表联络站（点）的建设、管理和运行；
（十一）其他工作职责。
分项义务 · 「在乡镇人民代表大会闭会期间，主席团依法履行下列职责：」
-/
def check_adb3eff7335a_32 := review .obligation 11
theorem rule_adb3eff7335a_32 (xs : List Item) :
    check_adb3eff7335a_32 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_adb3eff7335a_32 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_adb3eff7335a_32 (List.replicate 11 .yes) = .clear := by decide
example : check_adb3eff7335a_32 (List.replicate 11 .unknown) = .pending := by decide
example : check_adb3eff7335a_32 (List.replicate 10 .no) = .wrongCount := by decide

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文
第三十七条　乡镇人民代表大会主席、副主席依法履行下列职责：
（一）在乡镇人民代表大会闭会期间，联系乡镇人民代表大会代表；
（二）根据主席团的安排，组织代表开展视察、调研等活动，并指导代表组成代表小组；
（三）反映代表和群众对乡镇人民政府工作的建议、批评和意见；
（四）检查督促有关机关、组织办理代表建议、批评和意见，并向主席团报告办理情况；
（五）负责处理主席团的日常工作；
（六）其他工作职责。
分项义务 · 「乡镇人民代表大会主席、副主席依法履行下列职责：」
-/
def check_adb3eff7335a_37 := review .obligation 6
theorem rule_adb3eff7335a_37 (xs : List Item) :
    check_adb3eff7335a_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_adb3eff7335a_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_adb3eff7335a_37 (List.replicate 6 .yes) = .clear := by decide
example : check_adb3eff7335a_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_adb3eff7335a_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文
第二条　本省行政区域内人力资源市场培育、人力资源服务机构建设、人力资源市场活动的规范及其监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内人力资源市场培育、人力资源服务机构建设、人力资源市场活动的规范及其监督管理等活动，适用本条例。」
-/
def domain_39fb2ca919f5_2 : Domain := ⟨"山西省", "", "人力资源市场培育、人力资源服务机构建设、人力资源市场活动的规范及其监督管理等活动", false⟩
def check_39fb2ca919f5_2 := route domain_39fb2ca919f5_2
theorem rule_39fb2ca919f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_39fb2ca919f5_2 p c fact other = .included ↔ territory domain_39fb2ca919f5_2 p c ∧
    fact domain_39fb2ca919f5_2.subject = .yes ∧ (domain_39fb2ca919f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_39fb2ca919f5_2 p c fact other
example : check_39fb2ca919f5_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_39fb2ca919f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_39fb2ca919f5_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文
第二条　在本省行政区域内从事人工影响天气活动，适用本条例。
本条例所称人工影响天气，是指为避免或者减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨雪、防雹、消雨、消雾、防霜等目的的活动。
地域和事项 · 「在本省行政区域内从事人工影响天气活动，适用本条例。」
-/
def domain_996a88de39fe_2 : Domain := ⟨"山西省", "", "从事人工影响天气活动", false⟩
def check_996a88de39fe_2 := route domain_996a88de39fe_2
theorem rule_996a88de39fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_996a88de39fe_2 p c fact other = .included ↔ territory domain_996a88de39fe_2 p c ∧
    fact domain_996a88de39fe_2.subject = .yes ∧ (domain_996a88de39fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_996a88de39fe_2 p c fact other
example : check_996a88de39fe_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_996a88de39fe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_996a88de39fe_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文
第十五条　有下列情形之一的，气象主管机构可以组织实施人工影响天气作业：
（一）农业生产需要；
（二）防灾减灾救灾需要；
（三）生态环境保护与修复需要；
（四）重大活动保障需要；
（五）重大突发事件应急保障需要；
（六）需要实施人工影响天气作业的其他情形。
气象主管机构应当在生态重要区域、生态脆弱区域以及易灾地区开展常态化人工影响天气作业。
列举情形之一 · 「有下列情形之一的，气象主管机构可以组织实施人工影响天气作业：」
-/
def check_996a88de39fe_15 := review .alternative 6
theorem rule_996a88de39fe_15 (xs : List Item) :
    check_996a88de39fe_15 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_996a88de39fe_15 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_996a88de39fe_15 (List.replicate 6 .no) = .clear := by decide
example : check_996a88de39fe_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_996a88de39fe_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文
第三十条　任何组织和个人不得实施下列行为：
（一）侵占、损毁人工影响天气作业站点；
（二）侵占、损毁、擅自移动人工影响天气设施、设备；
（三）扰乱人工影响天气作业秩序。
分项禁止 · 「任何组织和个人不得实施下列行为：」
-/
def check_996a88de39fe_30 := review .prohibition 3
theorem rule_996a88de39fe_30 (xs : List Item) :
    check_996a88de39fe_30 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_996a88de39fe_30 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_996a88de39fe_30 (List.replicate 3 .no) = .clear := by decide
example : check_996a88de39fe_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_996a88de39fe_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文
第八条　提出代表议案应当符合下列条件：
（一）代表团或者代表十人以上联名向省人民代表大会提出；
（二）内容属于省人民代表大会及其常务委员会职权范围内的事项；
（三）有案由、案据和方案。案由应当明确清楚，案据应当充分合理，方案应当具体可行。制定或者修改地方性法规的议案，应当附法规草案文本及其说明。
分项义务 · 「提出代表议案应当符合下列条件：」
-/
def check_fdab52b8d9b8_8 := review .obligation 3
theorem rule_fdab52b8d9b8_8 (xs : List Item) :
    check_fdab52b8d9b8_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fdab52b8d9b8_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fdab52b8d9b8_8 (List.replicate 3 .yes) = .clear := by decide
example : check_fdab52b8d9b8_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_fdab52b8d9b8_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第十一条　协商代表应当履行下列职责：
（一）收集并提供与工资集体协商有关的情况和资料；
（二）参加工资集体协商；
（三）接受本方人员询问，及时向本方人员公布协商情况并征求意见；
（四）监督工资集体合同的履行；
（五）参加工资集体合同争议的处理；
（六）法律、法规规定的其他职责。
分项义务 · 「协商代表应当履行下列职责：」
-/
def check_fa111cf5f5b2_11 := review .obligation 6
theorem rule_fa111cf5f5b2_11 (xs : List Item) :
    check_fa111cf5f5b2_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fa111cf5f5b2_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fa111cf5f5b2_11 (List.replicate 6 .yes) = .clear := by decide
example : check_fa111cf5f5b2_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_fa111cf5f5b2_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文
第五条　以标准地方式出让国有建设用地使用权用于企业投资工业项目的，除依法签订国有建设用地使用权出让合同外，设区的市、县（市、区）人民政府或者其确定的部门（机构）应当与土地使用者签订标准地投资建设合同。
标准地投资建设合同应当载明下列内容：
（一）固定资产投资强度、单位面积税收指标、能耗控制指标、污染物排放控制指标以及县级以上人民政府确定的其他指标；
（二）指标的复核办法；
（三）违约责任；
（四）争议的解决方式；
（五）其他需要约定的内容。
分项义务 · 「标准地投资建设合同应当载明下列内容：」
-/
def check_b55ef44ffe1b_5 := review .obligation 5
theorem rule_b55ef44ffe1b_5 (xs : List Item) :
    check_b55ef44ffe1b_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b55ef44ffe1b_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b55ef44ffe1b_5 (List.replicate 5 .yes) = .clear := by decide
example : check_b55ef44ffe1b_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_b55ef44ffe1b_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文
第二条　本条例适用于本省行政区域内在工商行政管理部门依法登记设立的各类企业。
地域和事项 · 「本条例适用于本省行政区域内在工商行政管理部门依法登记设立的各类企业。」
-/
def domain_375bd5577111_2 : Domain := ⟨"山西省", "", "在工商行政管理部门依法登记设立的各类企业", false⟩
def check_375bd5577111_2 := route domain_375bd5577111_2
theorem rule_375bd5577111_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_375bd5577111_2 p c fact other = .included ↔ territory domain_375bd5577111_2 p c ∧
    fact domain_375bd5577111_2.subject = .yes ∧ (domain_375bd5577111_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_375bd5577111_2 p c fact other
example : check_375bd5577111_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_375bd5577111_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_375bd5577111_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文
第二条　本条例适用于本省行政区域内的企业。
地域和事项 · 「本条例适用于本省行政区域内的企业。」
-/
def domain_eae9ad3893a9_2 : Domain := ⟨"山西省", "", "的企业", false⟩
def check_eae9ad3893a9_2 := route domain_eae9ad3893a9_2
theorem rule_eae9ad3893a9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eae9ad3893a9_2 p c fact other = .included ↔ territory domain_eae9ad3893a9_2 p c ∧
    fact domain_eae9ad3893a9_2.subject = .yes ∧ (domain_eae9ad3893a9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eae9ad3893a9_2 p c fact other
example : check_eae9ad3893a9_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_eae9ad3893a9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eae9ad3893a9_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文
第十五条　县级以上人民政府向市场主体供应国有建设用地应当符合下列要求：
（一）土地权属清晰；
（二）安置补偿落实到位；
（三）地块位置、面积、用途、容积率等规划条件明确；
（四）具备使用建设用地所必需的其他基本条件。
县级以上人民政府可以采取长期租赁、先租后让、租让结合、弹性年期等方式供应工业用地。
分项义务 · 「县级以上人民政府向市场主体供应国有建设用地应当符合下列要求：」
-/
def check_1d01b2bea735_15 := review .obligation 4
theorem rule_1d01b2bea735_15 (xs : List Item) :
    check_1d01b2bea735_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1d01b2bea735_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1d01b2bea735_15 (List.replicate 4 .yes) = .clear := by decide
example : check_1d01b2bea735_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_1d01b2bea735_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文
第二条　本省行政区域内传统村落的保护发展，适用本条例。
本条例所称传统村落，是指列入中国传统村落名录和山西省传统村落名录的村落。
地域和事项 · 「本省行政区域内传统村落的保护发展，适用本条例。」
-/
def domain_21c924dc56f4_2 : Domain := ⟨"山西省", "", "传统村落的保护发展", false⟩
def check_21c924dc56f4_2 := route domain_21c924dc56f4_2
theorem rule_21c924dc56f4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21c924dc56f4_2 p c fact other = .included ↔ territory domain_21c924dc56f4_2 p c ∧
    fact domain_21c924dc56f4_2.subject = .yes ∧ (domain_21c924dc56f4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21c924dc56f4_2 p c fact other
example : check_21c924dc56f4_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_21c924dc56f4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21c924dc56f4_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文
第二条　本省行政区域内体育发展工作及其监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内体育发展工作及其监督管理等活动，适用本条例。」
-/
def domain_87760d182a8a_2 : Domain := ⟨"山西省", "", "体育发展工作及其监督管理等活动", false⟩
def check_87760d182a8a_2 := route domain_87760d182a8a_2
theorem rule_87760d182a8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87760d182a8a_2 p c fact other = .included ↔ territory domain_87760d182a8a_2 p c ∧
    fact domain_87760d182a8a_2.subject = .yes ∧ (domain_87760d182a8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87760d182a8a_2 p c fact other
example : check_87760d182a8a_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_87760d182a8a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87760d182a8a_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第二条　本省行政区域内从事城市供热规划、建设、经营、使用及其监督管理等活动，适用本条例。
本条例所称供热，是指供热单位依靠稳定热源，通过集中供热管网为热用户有偿提供热能的行为。
本条例所称热用户，是指有偿使用供热单位热能的单位或者个人；根据房屋权属证书标明的房屋设计用途或者建设工程规划许可证中的规划项目性质，热用户分为住宅热用户与非住宅热用户。
地域和事项 · 「本省行政区域内从事城市供热规划、建设、经营、使用及其监督管理等活动，适用本条例。」
-/
def domain_e238e6cd1021_2 : Domain := ⟨"山西省", "", "从事城市供热规划、建设、经营、使用及其监督管理等活动", false⟩
def check_e238e6cd1021_2 := route domain_e238e6cd1021_2
theorem rule_e238e6cd1021_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e238e6cd1021_2 p c fact other = .included ↔ territory domain_e238e6cd1021_2 p c ∧
    fact domain_e238e6cd1021_2.subject = .yes ∧ (domain_e238e6cd1021_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e238e6cd1021_2 p c fact other
example : check_e238e6cd1021_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e238e6cd1021_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e238e6cd1021_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文
第二条　本省行政区域内雁门关农牧交错带农牧业发展规划编制、生态保护、产业发展、支持保障等活动，适用本条例。
地域和事项 · 「本省行政区域内雁门关农牧交错带农牧业发展规划编制、生态保护、产业发展、支持保障等活动，适用本条例。」
-/
def domain_a060a236c9e1_2 : Domain := ⟨"山西省", "", "雁门关农牧交错带农牧业发展规划编制、生态保护、产业发展、支持保障等活动", false⟩
def check_a060a236c9e1_2 := route domain_a060a236c9e1_2
theorem rule_a060a236c9e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a060a236c9e1_2 p c fact other = .included ↔ territory domain_a060a236c9e1_2 p c ∧
    fact domain_a060a236c9e1_2.subject = .yes ∧ (domain_a060a236c9e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a060a236c9e1_2 p c fact other
example : check_a060a236c9e1_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a060a236c9e1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a060a236c9e1_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文
第二条　本条例适用于本省行政区域内信息化规划与建设、信息资源共享与开发利用、信息产业发展、信息技术应用与服务、信息安全保障等活动。
地域和事项 · 「本条例适用于本省行政区域内信息化规划与建设、信息资源共享与开发利用、信息产业发展、信息技术应用与服务、信息安全保障等活动。」
-/
def domain_5116096802ad_2 : Domain := ⟨"山西省", "", "信息化规划与建设、信息资源共享与开发利用、信息产业发展、信息技术应用与服务、信息安全保障等活动", false⟩
def check_5116096802ad_2 := route domain_5116096802ad_2
theorem rule_5116096802ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5116096802ad_2 p c fact other = .included ↔ territory domain_5116096802ad_2 p c ∧
    fact domain_5116096802ad_2.subject = .yes ∧ (domain_5116096802ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5116096802ad_2 p c fact other
example : check_5116096802ad_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5116096802ad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5116096802ad_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文
第二条　本省行政区域内公共图书馆的设立、运行、服务等活动，适用本条例。
地域和事项 · 「本省行政区域内公共图书馆的设立、运行、服务等活动，适用本条例。」
-/
def domain_64d1420e8d2b_2 : Domain := ⟨"山西省", "", "公共图书馆的设立、运行、服务等活动", false⟩
def check_64d1420e8d2b_2 := route domain_64d1420e8d2b_2
theorem rule_64d1420e8d2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64d1420e8d2b_2 p c fact other = .included ↔ territory domain_64d1420e8d2b_2 p c ∧
    fact domain_64d1420e8d2b_2.subject = .yes ∧ (domain_64d1420e8d2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64d1420e8d2b_2 p c fact other
example : check_64d1420e8d2b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_64d1420e8d2b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64d1420e8d2b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文
第三十九条　读者进入公共图书馆应当遵守下列规定：
（一）爱护公共图书馆的文献信息、设施设备，尊重知识产权，依法利用文献信息；
（二）妥善保管并按照规定期限归还所借馆藏文献信息资源；
（三）遵守公共图书馆的规章制度，维护公共图书馆秩序；
（四）法律、法规的其他规定。
分项义务 · 「读者进入公共图书馆应当遵守下列规定：」
-/
def check_64d1420e8d2b_39 := review .obligation 4
theorem rule_64d1420e8d2b_39 (xs : List Item) :
    check_64d1420e8d2b_39 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_64d1420e8d2b_39 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_64d1420e8d2b_39 (List.replicate 4 .yes) = .clear := by decide
example : check_64d1420e8d2b_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_64d1420e8d2b_39 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文
第二条　本省行政区域内公共文化设施建设与管理、服务提供、品牌建设、社会参与以及相关保障等活动，适用本条例。
地域和事项 · 「本省行政区域内公共文化设施建设与管理、服务提供、品牌建设、社会参与以及相关保障等活动，适用本条例。」
-/
def domain_e37694a748cb_2 : Domain := ⟨"山西省", "", "公共文化设施建设与管理、服务提供、品牌建设、社会参与以及相关保障等活动", false⟩
def check_e37694a748cb_2 := route domain_e37694a748cb_2
theorem rule_e37694a748cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e37694a748cb_2 p c fact other = .included ↔ territory domain_e37694a748cb_2 p c ∧
    fact domain_e37694a748cb_2.subject = .yes ∧ (domain_e37694a748cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e37694a748cb_2 p c fact other
example : check_e37694a748cb_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e37694a748cb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e37694a748cb_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文
第二条　本省行政区域内军事设施的保护以及其他相关活动，适用本条例。
地域和事项 · 「本省行政区域内军事设施的保护以及其他相关活动，适用本条例。」
-/
def domain_aa4864d0c08a_2 : Domain := ⟨"山西省", "", "军事设施的保护以及其他相关活动", false⟩
def check_aa4864d0c08a_2 := route domain_aa4864d0c08a_2
theorem rule_aa4864d0c08a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa4864d0c08a_2 p c fact other = .included ↔ territory domain_aa4864d0c08a_2 p c ∧
    fact domain_aa4864d0c08a_2.subject = .yes ∧ (domain_aa4864d0c08a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa4864d0c08a_2 p c fact other
example : check_aa4864d0c08a_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_aa4864d0c08a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa4864d0c08a_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第二条　本省行政区域内从事与农产品质量安全有关的农产品生产经营及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内从事与农产品质量安全有关的农产品生产经营及其监督管理活动，适用本条例。」
-/
def domain_9d0126ff3feb_2 : Domain := ⟨"山西省", "", "从事与农产品质量安全有关的农产品生产经营及其监督管理活动", false⟩
def check_9d0126ff3feb_2 := route domain_9d0126ff3feb_2
theorem rule_9d0126ff3feb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d0126ff3feb_2 p c fact other = .included ↔ territory domain_9d0126ff3feb_2 p c ∧
    fact domain_9d0126ff3feb_2.subject = .yes ∧ (domain_9d0126ff3feb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d0126ff3feb_2 p c fact other
example : check_9d0126ff3feb_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_9d0126ff3feb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d0126ff3feb_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文
第二条　在本省行政区域内从事农作物种质资源保护、品种选育、种子生产经营和管理等活动，适用本条例。
本条例所称农作物种子，是指农作物的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本省行政区域内从事农作物种质资源保护、品种选育、种子生产经营和管理等活动，适用本条例。」
-/
def domain_9b896986ddf7_2 : Domain := ⟨"山西省", "", "从事农作物种质资源保护、品种选育、种子生产经营和管理等活动", false⟩
def check_9b896986ddf7_2 := route domain_9b896986ddf7_2
theorem rule_9b896986ddf7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9b896986ddf7_2 p c fact other = .included ↔ territory domain_9b896986ddf7_2 p c ∧
    fact domain_9b896986ddf7_2.subject = .yes ∧ (domain_9b896986ddf7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9b896986ddf7_2 p c fact other
example : check_9b896986ddf7_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_9b896986ddf7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9b896986ddf7_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文
第二十四条　有下列情形之一的，种子生产经营者不需要办理农作物种子生产经营许可证：
（一）在农作物种子生产经营许可证载明的有效区域设立分支机构的；
（二）专门经营不再分装的包装种子的；
（三）受具有农作物种子生产经营许可证的种子生产经营者书面委托代销其种子的；
（四）受具有农作物种子生产经营许可证的种子生产经营者书面委托生产其种子的；
（五）只从事非主要农作物种子生产的；
（六）农民个人自繁自用的常规种子有剩余，在所在地乡（镇）区域范围内出售、串换，且数量不超过其家庭联产承包土地的年度用种量的。
有前款第一项至四项情形之一的，应当向所在地县级人民政府农业农村主管部门备案。
列举情形之一 · 「有下列情形之一的，种子生产经营者不需要办理农作物种子生产经营许可证：」
-/
def check_9b896986ddf7_24 := review .alternative 6
theorem rule_9b896986ddf7_24 (xs : List Item) :
    check_9b896986ddf7_24 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9b896986ddf7_24 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9b896986ddf7_24 (List.replicate 6 .no) = .clear := by decide
example : check_9b896986ddf7_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_9b896986ddf7_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文
第二条　本省行政区域内农民专业合作社的登记、运行以及对农民专业合作社的指导、扶持、服务等相关活动，适用本条例。
地域和事项 · 「本省行政区域内农民专业合作社的登记、运行以及对农民专业合作社的指导、扶持、服务等相关活动，适用本条例。」
-/
def domain_ea300d78147b_2 : Domain := ⟨"山西省", "", "农民专业合作社的登记、运行以及对农民专业合作社的指导、扶持、服务等相关活动", false⟩
def check_ea300d78147b_2 := route domain_ea300d78147b_2
theorem rule_ea300d78147b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ea300d78147b_2 p c fact other = .included ↔ territory domain_ea300d78147b_2 p c ∧
    fact domain_ea300d78147b_2.subject = .yes ∧ (domain_ea300d78147b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ea300d78147b_2 p c fact other
example : check_ea300d78147b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ea300d78147b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ea300d78147b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第二条　本条例适用于本省行政区域内的动物防疫及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的动物防疫及其监督管理活动。」
-/
def domain_3a8f10ad27ae_2 : Domain := ⟨"山西省", "", "的动物防疫及其监督管理活动", false⟩
def check_3a8f10ad27ae_2 := route domain_3a8f10ad27ae_2
theorem rule_3a8f10ad27ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a8f10ad27ae_2 p c fact other = .included ↔ territory domain_3a8f10ad27ae_2 p c ∧
    fact domain_3a8f10ad27ae_2.subject = .yes ∧ (domain_3a8f10ad27ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a8f10ad27ae_2 p c fact other
example : check_3a8f10ad27ae_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3a8f10ad27ae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a8f10ad27ae_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第二十七条　有下列情形之一，县级以上人民政府应当给予补偿：
（一）在动物疫病预防、控制、净化、消灭过程中强制扑杀动物、销毁动物产品和相关物品的；
（二）依法实施疫病监测采集样品造成动物应激反应死亡的；
（三）对养殖环节产生的病死、染疫畜禽以及屠宰企业的病害产品进行无害化处理的。
未按照规定实施强制免疫，或者违法调入动物而发生疫情的，动物被扑杀造成的损失以及处理费用，由饲养动物的单位或者个人承担。
列举情形之一 · 「有下列情形之一，县级以上人民政府应当给予补偿：」
-/
def check_3a8f10ad27ae_27 := review .alternative 3
theorem rule_3a8f10ad27ae_27 (xs : List Item) :
    check_3a8f10ad27ae_27 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3a8f10ad27ae_27 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3a8f10ad27ae_27 (List.replicate 3 .no) = .clear := by decide
example : check_3a8f10ad27ae_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_3a8f10ad27ae_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文
第二条　本省行政区域内历史文化名城、名镇、名村、街区和历史建筑的保护利用与监督管理，适用本条例。
地域和事项 · 「本省行政区域内历史文化名城、名镇、名村、街区和历史建筑的保护利用与监督管理，适用本条例。」
-/
def domain_19d203796cb7_2 : Domain := ⟨"山西省", "", "历史文化名城、名镇、名村、街区和历史建筑的保护利用与监督管理", false⟩
def check_19d203796cb7_2 := route domain_19d203796cb7_2
theorem rule_19d203796cb7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_19d203796cb7_2 p c fact other = .included ↔ territory domain_19d203796cb7_2 p c ∧
    fact domain_19d203796cb7_2.subject = .yes ∧ (domain_19d203796cb7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_19d203796cb7_2 p c fact other
example : check_19d203796cb7_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_19d203796cb7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_19d203796cb7_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文
第十二条　申报省级历史文化名城、名镇、名村和街区，应当提交下列材料：
（一）历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状；
（三）保护范围；
（四）文物保护单位、尚未核定公布为文物保护单位的不可移动文物的清单；
（五）历史建筑和非物质文化遗产的清单；
（六）保护的目标、要求和采取的措施。
分项义务 · 「申报省级历史文化名城、名镇、名村和街区，应当提交下列材料：」
-/
def check_19d203796cb7_12 := review .obligation 6
theorem rule_19d203796cb7_12 (xs : List Item) :
    check_19d203796cb7_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_19d203796cb7_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_19d203796cb7_12 (List.replicate 6 .yes) = .clear := by decide
example : check_19d203796cb7_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_19d203796cb7_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文
第二十五条　依法批准的历史文化名城、名镇、名村和街区的保护规划不得擅自修改。但是有下列情形之一，经评估确需修改的，组织编制保护规划的设区的市、县（市、区）人民政府应当提出专题报告报送原审批机关同意后，方可编制修改方案：
（一）新发现地下遗址等重要历史文化遗存的；
（二）因自然灾害或者重大事故等原因，历史文化遗存与环境发生重大变化的；
（三）行政区划调整的；
（四）重大工程建设需要的；
（五）依法应当修改的其他情形。
修改后的保护规划，应当按照本条例规定重新报送审批和备案。
列举情形之一 · 「但是有下列情形之一，经评估确需修改的，组织编制保护规划的设区的市、县（市、区）人民政府应当提出专题报告报送原审批机关同意后，方可编制修改方案：」
-/
def check_19d203796cb7_25 := review .alternative 5
theorem rule_19d203796cb7_25 (xs : List Item) :
    check_19d203796cb7_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_19d203796cb7_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_19d203796cb7_25 (List.replicate 5 .no) = .clear := by decide
example : check_19d203796cb7_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_19d203796cb7_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文
第三十五条　城市、县人民政府应当对历史文化名城、名镇、名村和街区核心保护范围、建设控制地带以及历史建筑设置保护标志，设立保护规划宣传设施，建立历史建筑档案。
历史建筑档案应当包括下列内容：
（一）建筑艺术特征、历史特征、建设年代和稀有程度；
（二）建筑的有关技术资料和具体保护要求；
（三）建筑的使用现状和权属变化情况；
（四）建筑的修缮、装饰装修过程中形成的文字、图纸、图片、影像等资料；
（五）建筑的测绘信息记录和相关资料。
分项义务 · 「历史建筑档案应当包括下列内容：」
-/
def check_19d203796cb7_35 := review .obligation 5
theorem rule_19d203796cb7_35 (xs : List Item) :
    check_19d203796cb7_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_19d203796cb7_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_19d203796cb7_35 (List.replicate 5 .yes) = .clear := by decide
example : check_19d203796cb7_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_19d203796cb7_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文
第二条　本省行政区域内经营者的生产经营活动以及对不正当竞争行为的监督管理，适用本条例。
地域和事项 · 「本省行政区域内经营者的生产经营活动以及对不正当竞争行为的监督管理，适用本条例。」
-/
def domain_a8b22c7b0bf9_2 : Domain := ⟨"山西省", "", "经营者的生产经营活动以及对不正当竞争行为的监督管理", false⟩
def check_a8b22c7b0bf9_2 := route domain_a8b22c7b0bf9_2
theorem rule_a8b22c7b0bf9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8b22c7b0bf9_2 p c fact other = .included ↔ territory domain_a8b22c7b0bf9_2 p c ∧
    fact domain_a8b22c7b0bf9_2.subject = .yes ∧ (domain_a8b22c7b0bf9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8b22c7b0bf9_2 p c fact other
example : check_a8b22c7b0bf9_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a8b22c7b0bf9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8b22c7b0bf9_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文
第二条　本省行政区域内开展哲学社会科学普及活动，适用本条例。
地域和事项 · 「本省行政区域内开展哲学社会科学普及活动，适用本条例。」
-/
def domain_2ea40d7bdc68_2 : Domain := ⟨"山西省", "", "开展哲学社会科学普及活动", false⟩
def check_2ea40d7bdc68_2 := route domain_2ea40d7bdc68_2
theorem rule_2ea40d7bdc68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ea40d7bdc68_2 p c fact other = .included ↔ territory domain_2ea40d7bdc68_2 p c ∧
    fact domain_2ea40d7bdc68_2.subject = .yes ∧ (domain_2ea40d7bdc68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ea40d7bdc68_2 p c fact other
example : check_2ea40d7bdc68_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_2ea40d7bdc68_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ea40d7bdc68_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第二条　在本省行政区域内，因公共利益的需要，征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）进行补偿，适用本条例。
地域和事项 · 「在本省行政区域内，因公共利益的需要，征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）进行补偿，适用本条例。」
-/
def domain_26b4a3b2de48_2 : Domain := ⟨"山西省", "", "，因公共利益的需要，征收国有土地上单位、个人的房屋，对被征收房屋所有权人（以下简称被征收人）进行补偿", false⟩
def check_26b4a3b2de48_2 := route domain_26b4a3b2de48_2
theorem rule_26b4a3b2de48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26b4a3b2de48_2 p c fact other = .included ↔ territory domain_26b4a3b2de48_2 p c ∧
    fact domain_26b4a3b2de48_2.subject = .yes ∧ (domain_26b4a3b2de48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_26b4a3b2de48_2 p c fact other
example : check_26b4a3b2de48_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_26b4a3b2de48_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26b4a3b2de48_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第二十条　房屋征收部门提供的产权调换房屋，应当符合下列规定：
（一）产权清晰；
（二）符合国家和省规定的房屋质量安全标准；
（三）符合国家和省规定的房屋建筑设计技术规范和标准。
分项义务 · 「房屋征收部门提供的产权调换房屋，应当符合下列规定：」
-/
def check_26b4a3b2de48_20 := review .obligation 3
theorem rule_26b4a3b2de48_20 (xs : List Item) :
    check_26b4a3b2de48_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_26b4a3b2de48_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_26b4a3b2de48_20 (List.replicate 3 .yes) = .clear := by decide
example : check_26b4a3b2de48_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_26b4a3b2de48_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第三十七条　选定房地产价格评估机构应当遵循下列程序：
（一）房屋征收部门向社会发布征收评估信息；
（二）具有相应资质的房地产价格评估机构报名；
（三）房屋征收部门按照报名先后顺序公布房地产价格评估机构名单；
（四）被征收人在十日内协商选定房地产价格评估机构。
被征收人在规定时间内协商不成的，由房屋征收部门组织投票或者采取摇号、抽签等方式确定。确定房地产价格评估机构应当由公证机构现场公证。
房屋征收部门应当在房屋征收范围内公布由被征收人确定的房地产价格评估机构。
分项义务 · 「选定房地产价格评估机构应当遵循下列程序：」
-/
def check_26b4a3b2de48_37 := review .obligation 4
theorem rule_26b4a3b2de48_37 (xs : List Item) :
    check_26b4a3b2de48_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_26b4a3b2de48_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_26b4a3b2de48_37 (List.replicate 4 .yes) = .clear := by decide
example : check_26b4a3b2de48_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_26b4a3b2de48_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文
第二条　本条例适用于本省行政区域内土壤污染防治及相关活动。
地域和事项 · 「本条例适用于本省行政区域内土壤污染防治及相关活动。」
-/
def domain_a3f3f8843a0e_2 : Domain := ⟨"山西省", "", "土壤污染防治及相关活动", false⟩
def check_a3f3f8843a0e_2 := route domain_a3f3f8843a0e_2
theorem rule_a3f3f8843a0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3f3f8843a0e_2 p c fact other = .included ↔ territory domain_a3f3f8843a0e_2 p c ∧
    fact domain_a3f3f8843a0e_2.subject = .yes ∧ (domain_a3f3f8843a0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3f3f8843a0e_2 p c fact other
example : check_a3f3f8843a0e_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a3f3f8843a0e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3f3f8843a0e_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文
第十二条　省、设区的市人民政府生态环境主管部门，应当根据有毒有害物质排放等情况，制定本行政区域土壤污染重点监管单位名录。
土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向生态环境主管部门报告情况；
（二）建立土壤污染隐患排查制度，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）制定、实施自行监测方案，并将监测数据报生态环境主管部门。
前款规定的义务应当在排污许可证中载明。
土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的，应当制定包括应急措施在内的土壤污染防治工作方案并组织实施。土壤污染防治工作方案应当在拆除活动前十五个工作日报所在地县级以上生态环境、工业和信息化主管部门备案。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_a3f3f8843a0e_12 := review .obligation 3
theorem rule_a3f3f8843a0e_12 (xs : List Item) :
    check_a3f3f8843a0e_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a3f3f8843a0e_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a3f3f8843a0e_12 (List.replicate 3 .yes) = .clear := by decide
example : check_a3f3f8843a0e_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_a3f3f8843a0e_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文
第二条　本省行政区域内地方病的防治及其相关活动，适用本条例。
本条例所称地方病包括：碘缺乏病、地方性氟中毒、地方性砷中毒、大骨节病、克山病等病种。
地域和事项 · 「本省行政区域内地方病的防治及其相关活动，适用本条例。」
-/
def domain_cc6f32264b6f_2 : Domain := ⟨"山西省", "", "地方病的防治及其相关活动", false⟩
def check_cc6f32264b6f_2 := route domain_cc6f32264b6f_2
theorem rule_cc6f32264b6f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc6f32264b6f_2 p c fact other = .included ↔ territory domain_cc6f32264b6f_2 p c ∧
    fact domain_cc6f32264b6f_2.subject = .yes ∧ (domain_cc6f32264b6f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc6f32264b6f_2 p c fact other
example : check_cc6f32264b6f_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_cc6f32264b6f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc6f32264b6f_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文
第二条　本省行政区域内城乡垃圾的产生、投放、收集、贮存、运输、处理和利用及其监督管理等活动，适用本条例。
本条例所称垃圾指生活垃圾和建筑垃圾。
地域和事项 · 「本省行政区域内城乡垃圾的产生、投放、收集、贮存、运输、处理和利用及其监督管理等活动，适用本条例。」
-/
def domain_87fdbc05e6f0_2 : Domain := ⟨"山西省", "", "城乡垃圾的产生、投放、收集、贮存、运输、处理和利用及其监督管理等活动", false⟩
def check_87fdbc05e6f0_2 := route domain_87fdbc05e6f0_2
theorem rule_87fdbc05e6f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_87fdbc05e6f0_2 p c fact other = .included ↔ territory domain_87fdbc05e6f0_2 p c ∧
    fact domain_87fdbc05e6f0_2.subject = .yes ∧ (domain_87fdbc05e6f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_87fdbc05e6f0_2 p c fact other
example : check_87fdbc05e6f0_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_87fdbc05e6f0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_87fdbc05e6f0_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文
第二十六条　从事生活垃圾处理的单位应当遵守下列规定：
（一）制定安全生产管理制度和应急预案，配备合格的管理人员、操作人员和必要的安全设施；
（二）按照规定的分类标准接收生活垃圾；
（三）按照技术规范、操作规程和污染控制标准要求处理生活垃圾，及时处置生活垃圾处理过程中产生的废水、废气、废渣等；
（四）建立处理台账，记录每日生活垃圾的运输单位、种类、数量、处理方式和处理结果以及可回收物去向等信息，定期向设区的市、县（市、区）人民政府市容环境卫生、商务等主管部门报送数据；
（五）国家和本省有关生活垃圾处理的其他规定。
分项义务 · 「从事生活垃圾处理的单位应当遵守下列规定：」
-/
def check_87fdbc05e6f0_26 := review .obligation 5
theorem rule_87fdbc05e6f0_26 (xs : List Item) :
    check_87fdbc05e6f0_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87fdbc05e6f0_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87fdbc05e6f0_26 (List.replicate 5 .yes) = .clear := by decide
example : check_87fdbc05e6f0_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_87fdbc05e6f0_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文
第四十七条　建筑垃圾消纳场所经营者应当遵守下列规定：
（一）在消纳处置范围内按照协议约定接收建筑垃圾；
（二）建立规范完整的生产台账，按照有关技术规范进行作业，按照设计容量分区、分类堆填、堆放；
（三）对非作业区域采取覆盖、绿化，对作业区域采取密闭或者洒水降尘等扬尘污染防治措施，禁止裸露土层；
（四）严格落实安全风险管控要求，保障安全生产；
（五）法律、法规的其他规定。
分项义务 · 「建筑垃圾消纳场所经营者应当遵守下列规定：」
-/
def check_87fdbc05e6f0_47 := review .obligation 5
theorem rule_87fdbc05e6f0_47 (xs : List Item) :
    check_87fdbc05e6f0_47 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87fdbc05e6f0_47 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87fdbc05e6f0_47 (List.replicate 5 .yes) = .clear := by decide
example : check_87fdbc05e6f0_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_87fdbc05e6f0_47 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第十四条　城乡环境综合治理责任区的责任单位和责任人应当履行下列职责：
（一）建立健全责任区综合治理制度；
（二）指定专门机构或者人员负责责任区综合治理具体工作；
（三）配备、完善和维护相关设施；
（四）保证责任区环境卫生、容貌与秩序等达到有关标准；
（五）城乡环境综合治理的其他工作。
分项义务 · 「城乡环境综合治理责任区的责任单位和责任人应当履行下列职责：」
-/
def check_6a364033d690_14 := review .obligation 5
theorem rule_6a364033d690_14 (xs : List Item) :
    check_6a364033d690_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6a364033d690_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6a364033d690_14 (List.replicate 5 .yes) = .clear := by decide
example : check_6a364033d690_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_6a364033d690_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文
第二条　本省行政区域内的城市更新活动及其监督管理，适用本条例。
本条例所称城市更新，是指在城镇开发边界内，对城市空间形态和城市功能持续完善和优化调整的活动，主要包括既有建筑改造利用，城镇老旧小区整治改造，完整社区建设和老旧街区、老旧厂区、城中村等更新改造，以及完善城市功能，建设改造城市基础设施，修复城市生态系统和保护传承城市历史文化等情形。
地域和事项 · 「本省行政区域内的城市更新活动及其监督管理，适用本条例。」
-/
def domain_4f5332f62436_2 : Domain := ⟨"山西省", "", "的城市更新活动及其监督管理", false⟩
def check_4f5332f62436_2 := route domain_4f5332f62436_2
theorem rule_4f5332f62436_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f5332f62436_2 p c fact other = .included ↔ territory domain_4f5332f62436_2 p c ∧
    fact domain_4f5332f62436_2.subject = .yes ∧ (domain_4f5332f62436_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f5332f62436_2 p c fact other
example : check_4f5332f62436_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_4f5332f62436_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f5332f62436_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文
第十九条　实施城市更新应当遵守下列要求：
（一）有序推进危险住房改造，消除既有建筑各类安全隐患，提升抗震、消防安全性能，持续改善建筑功能；
（二）整治老旧小区及周边环境，完善小区停车、供电、充电、消防、通信等配套基础设施，推动老旧电梯更新和既有住宅加装电梯，持续提升老旧小区居住环境、设施条件、服务功能；
（三）完善社区基本公共服务设施、便民商业服务设施、公共活动场地等，合理配置社区食堂、老年人日间照料中心等设施，提升社区养老、托育、医疗等公共服务水平，建设安全健康、设施完善、管理有序的完整社区；
（四）推动老旧商业街区改造提升，完善配套设施，优化交通组织，提升公共空间品质，丰富商业业态，创新消费场景，推动文旅产业赋能城市更新，促进老旧商业街区功能转换、业态升级、活力提升；
（五）盘活利用闲置低效厂区、厂房和设施，推动老旧厂区更新改造，加强工业遗产保护利用，植入新业态新功能；
（六）推进城中村改造，采取拆除新建、整治提升、拆整结合等方式，切实消除安全风险隐患，改善居住条件和生活环境；
（七）充分利用存量闲置房屋和低效用地，完善民生领域公共服务设施，推进适老化、适儿化改造，加快公共场所残疾人设施的完善等无障碍环境建设改造，因地制宜完善全民健身场地设施，科学布局新型公共文化空间，加强公共停车设施建设；
（八）加强韧性安全城市建设，推进城市燃气、供水、排水、污水、供热、供电、网络通信等管线管网改造，完善城市防洪、防涝、防火、防震等防灾安全设施，加快受损山体、采煤沉陷区的修复和治理，推进海绵城市建设，提升城市安全水平和防范重大风险能力；
（九）推动城市发展绿色低碳转型，推进城市生态空间修复和环境治理，推进城市绿环绿廊绿楔绿道建设，完善城市滨水空间、慢行系统，因地制宜建设社区公园和口袋公园；
（十）加强城市历史文化保护传承，推进历史文化街区修复和不可移动文物、历史建筑修缮，加强城市更新重点地区、重要地段风貌管控，严格管理超大体量公共建筑、超高层建筑，不得大规模迁移砍伐树木、滥建文化地标、随意更改老地名；
（十一）国家和本省规定的其他要求。
分项义务 · 「实施城市更新应当遵守下列要求：」
-/
def check_4f5332f62436_19 := review .obligation 11
theorem rule_4f5332f62436_19 (xs : List Item) :
    check_4f5332f62436_19 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_4f5332f62436_19 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_4f5332f62436_19 (List.replicate 11 .yes) = .clear := by decide
example : check_4f5332f62436_19 (List.replicate 11 .unknown) = .pending := by decide
example : check_4f5332f62436_19 (List.replicate 10 .no) = .wrongCount := by decide

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文
第二条　本省行政区域内大数据发展应用及其相关活动，适用本条例。
本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，以及对其开发利用形成的新技术和新业态。
地域和事项 · 「本省行政区域内大数据发展应用及其相关活动，适用本条例。」
-/
def domain_353f3def5c6e_2 : Domain := ⟨"山西省", "", "大数据发展应用及其相关活动", false⟩
def check_353f3def5c6e_2 := route domain_353f3def5c6e_2
theorem rule_353f3def5c6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_353f3def5c6e_2 p c fact other = .included ↔ territory domain_353f3def5c6e_2 p c ∧
    fact domain_353f3def5c6e_2.subject = .yes ∧ (domain_353f3def5c6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_353f3def5c6e_2 p c fact other
example : check_353f3def5c6e_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_353f3def5c6e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_353f3def5c6e_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文
第二条　本省行政区域内大气污染防治及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内大气污染防治及其监督管理活动，适用本条例。」
-/
def domain_224eedd27f0b_2 : Domain := ⟨"山西省", "", "大气污染防治及其监督管理活动", false⟩
def check_224eedd27f0b_2 := route domain_224eedd27f0b_2
theorem rule_224eedd27f0b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_224eedd27f0b_2 p c fact other = .included ↔ territory domain_224eedd27f0b_2 p c ∧
    fact domain_224eedd27f0b_2.subject = .yes ∧ (domain_224eedd27f0b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_224eedd27f0b_2 p c fact other
example : check_224eedd27f0b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_224eedd27f0b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_224eedd27f0b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文
第二条　本省行政区域内国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位的女职工劳动保护工作，适用本条例。
地域和事项 · 「本省行政区域内国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位的女职工劳动保护工作，适用本条例。」
-/
def domain_3dd6d638f74d_2 : Domain := ⟨"山西省", "", "国家机关、企业、事业单位、社会团体、个体经济组织以及其他社会组织等用人单位的女职工劳动保护工作", false⟩
def check_3dd6d638f74d_2 := route domain_3dd6d638f74d_2
theorem rule_3dd6d638f74d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3dd6d638f74d_2 p c fact other = .included ↔ territory domain_3dd6d638f74d_2 p c ∧
    fact domain_3dd6d638f74d_2.subject = .yes ∧ (domain_3dd6d638f74d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3dd6d638f74d_2 p c fact other
example : check_3dd6d638f74d_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_3dd6d638f74d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3dd6d638f74d_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文
第五条　用人单位应当履行下列义务：
（一）建立健全女职工劳动保护制度；
（二）为女职工提供符合国家规定的工作环境、劳动条件和劳动保护用品；
（三）对女职工进行安全生产、职业卫生和心理健康知识培训；
（四）执行国家对女职工禁忌从事劳动范围的规定，书面告知其禁忌从事的劳动范围的岗位；
（五）采取相应措施保护夜班劳动的女职工在劳动场所中的安全；
（六）预防和制止对女职工的性骚扰。
分项义务 · 「用人单位应当履行下列义务：」
-/
def check_3dd6d638f74d_5 := review .obligation 6
theorem rule_3dd6d638f74d_5 (xs : List Item) :
    check_3dd6d638f74d_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3dd6d638f74d_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3dd6d638f74d_5 (List.replicate 6 .yes) = .clear := by decide
example : check_3dd6d638f74d_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_3dd6d638f74d_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文
第二条　本省行政区域内学校的安全管理、事故处理等相关工作，适用本条例。
本条例所称学校，包括幼儿园、普通中小学校、中等职业学校、特殊教育学校、专门学校、高等学校。
本条例所称学校安全，包括学校（含校园及周边）和学校组织校外活动中学生和教职工的人身财产安全、学校的正常教育教学秩序以及学校场所和设施设备安全。
地域和事项 · 「本省行政区域内学校的安全管理、事故处理等相关工作，适用本条例。」
-/
def domain_e27fb7a7b4a1_2 : Domain := ⟨"山西省", "", "学校的安全管理、事故处理等相关工作", false⟩
def check_e27fb7a7b4a1_2 := route domain_e27fb7a7b4a1_2
theorem rule_e27fb7a7b4a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e27fb7a7b4a1_2 p c fact other = .included ↔ territory domain_e27fb7a7b4a1_2 p c ∧
    fact domain_e27fb7a7b4a1_2.subject = .yes ∧ (domain_e27fb7a7b4a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e27fb7a7b4a1_2 p c fact other
example : check_e27fb7a7b4a1_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_e27fb7a7b4a1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e27fb7a7b4a1_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第二条　本省行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理活动，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_d5ea0dcba52e_2 : Domain := ⟨"山西省", "", "从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理活动", true⟩
def check_d5ea0dcba52e_2 := route domain_d5ea0dcba52e_2
theorem rule_d5ea0dcba52e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5ea0dcba52e_2 p c fact other = .included ↔ territory domain_d5ea0dcba52e_2 p c ∧
    fact domain_d5ea0dcba52e_2.subject = .yes ∧ (domain_d5ea0dcba52e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5ea0dcba52e_2 p c fact other
example : check_d5ea0dcba52e_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_d5ea0dcba52e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5ea0dcba52e_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_d5ea0dcba52e_2 "山西省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_d5ea0dcba52e_2 "山西省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第四十九条　生产经营单位从业人员应当依法履行下列义务：
（一）严格落实岗位安全生产责任，遵守本单位的安全生产规章制度和操作规程，服从管理，正确使用劳动防护用品；
（二）接受安全生产教育培训，参加应急演练，提高安全生产技能，增强事故预防和应急处置能力；
（三）发现事故隐患或者其他不安全因素，立即向现场管理人员或者本单位负责人报告；
（四）发生生产安全事故时，及时报告并按相关规定处置，紧急撤离时服从现场统一指挥；
（五）配合生产安全事故调查，如实提供有关情况；
（六）法律、行政法规规定的其他义务。
分项义务 · 「生产经营单位从业人员应当依法履行下列义务：」
-/
def check_d5ea0dcba52e_49 := review .obligation 6
theorem rule_d5ea0dcba52e_49 (xs : List Item) :
    check_d5ea0dcba52e_49 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d5ea0dcba52e_49 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d5ea0dcba52e_49 (List.replicate 6 .yes) = .clear := by decide
example : check_d5ea0dcba52e_49 (List.replicate 6 .unknown) = .pending := by decide
example : check_d5ea0dcba52e_49 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第五十六条　县级以上人民政府应当履行下列监督管理职责：
（一）贯彻执行安全生产法律、法规，研究制定安全生产政策措施；
（二）定期召开安全生产工作专题会议，研究解决安全生产中存在的重大问题；
（三）实行安全生产工作目标管理；
（四）组织开展安全生产专项整治，依法决定关闭不符合安全生产条件的生产经营单位；
（五）建立健全安全生产应急救援体系，健全安全生产应急指挥机构，制定完善生产安全事故应急预案，定期组织应急演练，领导和组织指挥事故应急救援工作；
（六）依法组织生产安全事故调查；
（七）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府应当履行下列监督管理职责：」
-/
def check_d5ea0dcba52e_56 := review .obligation 7
theorem rule_d5ea0dcba52e_56 (xs : List Item) :
    check_d5ea0dcba52e_56 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d5ea0dcba52e_56 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d5ea0dcba52e_56 (List.replicate 7 .yes) = .clear := by decide
example : check_d5ea0dcba52e_56 (List.replicate 7 .unknown) = .pending := by decide
example : check_d5ea0dcba52e_56 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第五十八条　负有安全生产监督管理职责的部门应当履行下列监督管理职责：
（一）组织开展安全生产法律、法规和安全生产知识的宣传培训教育；
（二）研究制定安全生产政策措施，并负责组织实施；
（三）制定安全生产年度监督检查计划，开展安全生产监督检查，查处安全生产违法行为、参与事故调查；
（四）建立安全风险评估制度和重大安全风险源头防控制度；
（五）建立健全重大事故隐患治理挂牌督办制度，督促生产经营单位消除重大事故隐患；
（六）法律、法规规定的其他职责。
分项义务 · 「负有安全生产监督管理职责的部门应当履行下列监督管理职责：」
-/
def check_d5ea0dcba52e_58 := review .obligation 6
theorem rule_d5ea0dcba52e_58 (xs : List Item) :
    check_d5ea0dcba52e_58 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d5ea0dcba52e_58 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d5ea0dcba52e_58 (List.replicate 6 .yes) = .clear := by decide
example : check_d5ea0dcba52e_58 (List.replicate 6 .unknown) = .pending := by decide
example : check_d5ea0dcba52e_58 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文
第四条　代表应当履行下列义务：
（一）拥护中国共产党的领导，拥护中国特色社会主义制度；
（二）增强“四个意识”，坚定“四个自信”，做到“两个维护”；
（三）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（四）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；
（五）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（六）加强履职学习和调查研究，不断提高执行代表职务的能力；
（七）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（八）自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（九）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_7c3410b654ad_4 := review .obligation 9
theorem rule_7c3410b654ad_4 (xs : List Item) :
    check_7c3410b654ad_4 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7c3410b654ad_4 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7c3410b654ad_4 (List.replicate 9 .yes) = .clear := by decide
example : check_7c3410b654ad_4 (List.replicate 9 .unknown) = .pending := by decide
example : check_7c3410b654ad_4 (List.replicate 8 .no) = .wrongCount := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文
第三十条　代表联络站（点）应当履行下列职责：
（一）宣传宪法、法律和法规以及党的路线方针政策，了解人民代表大会及其常务委员会决议、决定的贯彻落实情况，听取群众意见和建议；
（二）建立代表联系群众、视察调研、学习培训等制度；
（三）及时公布代表信息、联系方式、开放时间、主要职责等内容；
（四）组织本选区代表开展联系群众活动；
（五）及时汇总梳理、分类处理收集到的群众意见和建议。
分项义务 · 「代表联络站（点）应当履行下列职责：」
-/
def check_7c3410b654ad_30 := review .obligation 5
theorem rule_7c3410b654ad_30 (xs : List Item) :
    check_7c3410b654ad_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7c3410b654ad_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7c3410b654ad_30 (List.replicate 5 .yes) = .clear := by decide
example : check_7c3410b654ad_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_7c3410b654ad_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文
第四十五条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、镇的人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
代表被暂时停止执行代表职务或者在任期内恢复其执行代表职务的，由本级人民代表大会常务委员会或者乡、镇的人民代表大会，通知代表本人、代表原选举单位以及代表本人所在的工作单位。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、镇的人民代表大会报告：」
-/
def check_7c3410b654ad_45 := review .alternative 2
theorem rule_7c3410b654ad_45 (xs : List Item) :
    check_7c3410b654ad_45 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_7c3410b654ad_45 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_7c3410b654ad_45 (List.replicate 2 .no) = .clear := by decide
example : check_7c3410b654ad_45 (List.replicate 2 .unknown) = .pending := by decide
example : check_7c3410b654ad_45 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文
第二条　在本省行政区域内从事农业技术推广活动，适用本办法。
地域和事项 · 「在本省行政区域内从事农业技术推广活动，适用本办法。」
-/
def domain_fee73ff7866d_2 : Domain := ⟨"山西省", "", "从事农业技术推广活动", false⟩
def check_fee73ff7866d_2 := route domain_fee73ff7866d_2
theorem rule_fee73ff7866d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fee73ff7866d_2 p c fact other = .included ↔ territory domain_fee73ff7866d_2 p c ∧
    fact domain_fee73ff7866d_2.subject = .yes ∧ (domain_fee73ff7866d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fee73ff7866d_2 p c fact other
example : check_fee73ff7866d_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_fee73ff7866d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fee73ff7866d_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文
第二条　本省行政区域内农村土地承包经营及其管理活动，适用本办法。
地域和事项 · 「本省行政区域内农村土地承包经营及其管理活动，适用本办法。」
-/
def domain_75338733373c_2 : Domain := ⟨"山西省", "", "农村土地承包经营及其管理活动", false⟩
def check_75338733373c_2 := route domain_75338733373c_2
theorem rule_75338733373c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_75338733373c_2 p c fact other = .included ↔ territory domain_75338733373c_2 p c ∧
    fact domain_75338733373c_2.subject = .yes ∧ (domain_75338733373c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_75338733373c_2 p c fact other
example : check_75338733373c_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_75338733373c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_75338733373c_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文
第二条　本办法适用于本省行政区域内国防动员的准备、实施及相关活动。
地域和事项 · 「本办法适用于本省行政区域内国防动员的准备、实施及相关活动。」
-/
def domain_c3ed34ecc74f_2 : Domain := ⟨"山西省", "", "国防动员的准备、实施及相关活动", false⟩
def check_c3ed34ecc74f_2 := route domain_c3ed34ecc74f_2
theorem rule_c3ed34ecc74f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c3ed34ecc74f_2 p c fact other = .included ↔ territory domain_c3ed34ecc74f_2 p c ∧
    fact domain_c3ed34ecc74f_2.subject = .yes ∧ (domain_c3ed34ecc74f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c3ed34ecc74f_2 p c fact other
example : check_c3ed34ecc74f_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_c3ed34ecc74f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c3ed34ecc74f_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文
第八条　县级以上国防动员委员会，履行下列职责：
（一）贯彻和落实国防动员的法律、法规和方针、政策，建立健全国防动员相关制度；
（二）组织编制国防动员计划和国防动员实施预案；
（三）检查评估国防动员计划和国防动员实施预案的执行情况；
（四）组织本行政区域人民武装动员、国民经济动员、人民防空、交通战备、政治动员、科技动员、信息动员、电磁频谱管理动员、装备动员等工作；
（五）指导、协调专业保障队伍建设；
（六）指导下级国防动员委员会做好国防动员的各项工作；
（七）协调军事、经济、社会等方面的国防动员工作；
（八）法律、法规和上级国防动员委员会赋予的其他职责。
国防动员委员会成员单位在各自的职责范围内，做好相关的国防动员工作。
国防动员委员会综合办公室、专业办公室等办事机构，承担本级国防动员委员会的具体工作。
分项义务 · 「县级以上国防动员委员会，履行下列职责：」
-/
def check_c3ed34ecc74f_8 := review .obligation 8
theorem rule_c3ed34ecc74f_8 (xs : List Item) :
    check_c3ed34ecc74f_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c3ed34ecc74f_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c3ed34ecc74f_8 (List.replicate 8 .yes) = .clear := by decide
example : check_c3ed34ecc74f_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_c3ed34ecc74f_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文
第六条　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促本行政区域内的妇女权益保障工作，履行下列职责：
（一）宣传男女平等基本国策以及保障妇女权益的法律、法规，并对贯彻实施情况进行监督检查；
（二）开展涉及妇女权益保障重大事项的调查研究，提出意见建议；
（三）协调、督促有关部门查实、处理被侵害妇女的申诉、控告和检举；
（四）对侵害妇女儿童权益重大案件处置提出督查建议；
（五）法律、法规规定的其他相关职责。
乡镇人民政府、街道办事处、村（居）民委员会应当有专职或者兼职人员负责妇女权益保障工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促本行政区域内的妇女权益保障工作，履行下列职责：」
-/
def check_fac3b17b4d69_6 := review .obligation 5
theorem rule_fac3b17b4d69_6 (xs : List Item) :
    check_fac3b17b4d69_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fac3b17b4d69_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fac3b17b4d69_6 (List.replicate 5 .yes) = .clear := by decide
example : check_fac3b17b4d69_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_fac3b17b4d69_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第七条　村民委员会向村民会议、村民代表会议负责并报告工作，依法履行下列职责：
（一）宣传和贯彻宪法、法律、法规和国家政策，建立健全村民开展自治活动的各项制度，教育和督促村民履行法律、法规规定的义务，遵守村民自治章程和村规民约，维护村民的合法权益；
（二）召集村民会议、村民代表会议，执行村民会议、村民代表会议的决定；
（三）编制并组织实施本村发展规划和年度计划，落实相关惠民政策，支持村民发展生产，带领村民共同致富，建设美丽乡村；
（四）依法管理属于村集体所有的土地、企业和其他财产，积极发展村集体经济，支持和组织村民发展农民专业合作社等各种形式的合作经济和其他经济，促进农村生产建设和经济发展，尊重、支持集体经济组织经济活动自主权，并保障其合法权益；
（五）办理本村的公共事务，兴办公益事业，支持服务性、公益性、互助性社会组织依法依章程开展活动；
（六）管理维护文化教育卫生体育设施，普及科技知识，传承乡贤文化，弘扬公序良俗，倡导移风易俗，丰富农村文化生活，提高村民思想道德素质和科学文化水平，培育和践行社会主义核心价值观，推动村民形成爱护环境、节约资源的生产方式、生活习惯和文明风气；
（七）动员和组织村民、驻村企业事业单位、非本村户籍居民等参与农村社区建设和治理，开展形式多样的农村社区民主协商；
（八）调解民间纠纷，促进村民之间、村民与非本村户籍居民之间、不同民族、不同宗教信仰村民之间的团结和谐和家庭和睦；
（九）协调与邻村、驻村单位之间的关系，促进农村社会和谐稳定；
（十）向乡（镇）人民政府反映村民的意见、要求，并提出建议；
（十一）法律、法规规定的其他职责。
分项义务 · 「村民委员会向村民会议、村民代表会议负责并报告工作，依法履行下列职责：」
-/
def check_496b186005d9_7 := review .obligation 11
theorem rule_496b186005d9_7 (xs : List Item) :
    check_496b186005d9_7 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_496b186005d9_7 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_496b186005d9_7 (List.replicate 11 .yes) = .clear := by decide
example : check_496b186005d9_7 (List.replicate 11 .unknown) = .pending := by decide
example : check_496b186005d9_7 (List.replicate 10 .no) = .wrongCount := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文
第二条　在本省行政区域内从事养殖和捕捞水生动物、水生植物等有关渔业生产经营活动的，适用本办法。
地域和事项 · 「在本省行政区域内从事养殖和捕捞水生动物、水生植物等有关渔业生产经营活动的，适用本办法。」
-/
def domain_5926530a6f55_2 : Domain := ⟨"山西省", "", "从事养殖和捕捞水生动物、水生植物等有关渔业生产经营活动的", false⟩
def check_5926530a6f55_2 := route domain_5926530a6f55_2
theorem rule_5926530a6f55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5926530a6f55_2 p c fact other = .included ↔ territory domain_5926530a6f55_2 p c ∧
    fact domain_5926530a6f55_2.subject = .yes ∧ (domain_5926530a6f55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5926530a6f55_2 p c fact other
example : check_5926530a6f55_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_5926530a6f55_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5926530a6f55_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文
第二条　本省行政区域内的职业学校教育、职业培训及其相关管理与服务活动，适用本办法。
地域和事项 · 「本省行政区域内的职业学校教育、职业培训及其相关管理与服务活动，适用本办法。」
-/
def domain_aece02b685da_2 : Domain := ⟨"山西省", "", "的职业学校教育、职业培训及其相关管理与服务活动", false⟩
def check_aece02b685da_2 := route domain_aece02b685da_2
theorem rule_aece02b685da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aece02b685da_2 p c fact other = .included ↔ territory domain_aece02b685da_2 p c ∧
    fact domain_aece02b685da_2.subject = .yes ∧ (domain_aece02b685da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aece02b685da_2 p c fact other
example : check_aece02b685da_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_aece02b685da_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aece02b685da_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文
第二条　本办法适用于本省行政区域内的高等教育活动。
地域和事项 · 「本办法适用于本省行政区域内的高等教育活动。」
-/
def domain_ebe976809862_2 : Domain := ⟨"山西省", "", "的高等教育活动", false⟩
def check_ebe976809862_2 := route domain_ebe976809862_2
theorem rule_ebe976809862_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ebe976809862_2 p c fact other = .included ↔ territory domain_ebe976809862_2 p c ∧
    fact domain_ebe976809862_2.subject = .yes ∧ (domain_ebe976809862_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ebe976809862_2 p c fact other
example : check_ebe976809862_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ebe976809862_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ebe976809862_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文
第十一条　父母因外出务工或者其他原因不能与未成年子女共同生活的，还应当履行下列义务：
（一）委托有能力的其他成年人教育未成年子女，并与被委托人保持联系，了解未成年子女的学习、生活情况；
（二）通过电话、网络、书信等方式经常与未成年子女交流、沟通；
（三）定期与未成年子女团聚；
（四）法律、法规规定的教育未成年子女的其他义务。
分项义务 · 「父母因外出务工或者其他原因不能与未成年子女共同生活的，还应当履行下列义务：」
-/
def check_0ca0daf1bf8e_11 := review .obligation 4
theorem rule_0ca0daf1bf8e_11 (xs : List Item) :
    check_0ca0daf1bf8e_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0ca0daf1bf8e_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0ca0daf1bf8e_11 (List.replicate 4 .yes) = .clear := by decide
example : check_0ca0daf1bf8e_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_0ca0daf1bf8e_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文
第十三条　有下列情形之一的，未成年人可以向学校、村（居）民委员会、未成年人保护委员会、民政部门、妇联等单位或者组织求助，接到求助的单位或者组织应当按照职责及时给予帮助：
（一）父母或者其他监护人不履行家庭教育义务的；
（二）父母或者其他监护人因实施家庭暴力等不当家庭教育方式，危害未成年人身心健康的；
（三）父母或者其他监护人死亡、失踪、重病、重度残疾，或者因父母双方或者其他监护人服刑、被采取强制性教育措施等原因不能履行家庭教育义务的。
任何单位、组织或者个人发现以上情形的，可以向有关单位或者组织反映。接到反映的单位或者组织应当及时给予帮助。
列举情形之一 · 「有下列情形之一的，未成年人可以向学校、村（居）民委员会、未成年人保护委员会、民政部门、妇联等单位或者组织求助，接到求助的单位或者组织应当按照职责及时给予帮助：」
-/
def check_0ca0daf1bf8e_13 := review .alternative 3
theorem rule_0ca0daf1bf8e_13 (xs : List Item) :
    check_0ca0daf1bf8e_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_0ca0daf1bf8e_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_0ca0daf1bf8e_13 (List.replicate 3 .no) = .clear := by decide
example : check_0ca0daf1bf8e_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_0ca0daf1bf8e_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文
第二条　在本省行政区域内从事小杂粮品种选育推广、种植、加工、经营以及为其提供相关服务的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事小杂粮品种选育推广、种植、加工、经营以及为其提供相关服务的活动，适用本条例。」
-/
def domain_8ff6659734f8_2 : Domain := ⟨"山西省", "", "从事小杂粮品种选育推广、种植、加工、经营以及为其提供相关服务的活动", false⟩
def check_8ff6659734f8_2 := route domain_8ff6659734f8_2
theorem rule_8ff6659734f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ff6659734f8_2 p c fact other = .included ↔ territory domain_8ff6659734f8_2 p c ∧
    fact domain_8ff6659734f8_2.subject = .yes ∧ (domain_8ff6659734f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ff6659734f8_2 p c fact other
example : check_8ff6659734f8_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_8ff6659734f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ff6659734f8_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文
第二条　在本省行政区域内进行工程建设项目招标投标活动，适用本条例。
地域和事项 · 「在本省行政区域内进行工程建设项目招标投标活动，适用本条例。」
-/
def domain_18b91f7b3923_2 : Domain := ⟨"山西省", "", "进行工程建设项目招标投标活动", false⟩
def check_18b91f7b3923_2 := route domain_18b91f7b3923_2
theorem rule_18b91f7b3923_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_18b91f7b3923_2 p c fact other = .included ↔ territory domain_18b91f7b3923_2 p c ∧
    fact domain_18b91f7b3923_2.subject = .yes ∧ (domain_18b91f7b3923_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_18b91f7b3923_2 p c fact other
example : check_18b91f7b3923_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_18b91f7b3923_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_18b91f7b3923_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文
第二条　本省行政区域内开展平安建设，适用本条例。
本条例所称平安建设，是指组织和动员全社会力量，加强和创新社会治理，提升社会风险管控能力，防范和化解社会矛盾，预防和减少违法犯罪，维护政治安全、社会安定、人民安宁、网络清朗。
地域和事项 · 「本省行政区域内开展平安建设，适用本条例。」
-/
def domain_2398f0b83a2f_2 : Domain := ⟨"山西省", "", "开展平安建设", false⟩
def check_2398f0b83a2f_2 := route domain_2398f0b83a2f_2
theorem rule_2398f0b83a2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2398f0b83a2f_2 p c fact other = .included ↔ territory domain_2398f0b83a2f_2 p c ∧
    fact domain_2398f0b83a2f_2.subject = .yes ∧ (domain_2398f0b83a2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2398f0b83a2f_2 p c fact other
example : check_2398f0b83a2f_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_2398f0b83a2f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2398f0b83a2f_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文
第七条　各级平安建设管理机构负责本行政区域内的平安建设工作，履行下列职责：
（一）组织实施平安建设相关法律、法规；
（二）组织开展平安建设宣传教育；
（三）组织协调开展平安建设工作；
（四）贯彻落实本级人民政府和上级平安建设管理机构的工作部署；
（五）定期分析平安建设形势，提出平安建设工作的意见；
（六）开展平安建设督导考核、表彰奖励、责任追究工作；
（七）开展平安建设其他工作。
分项义务 · 「各级平安建设管理机构负责本行政区域内的平安建设工作，履行下列职责：」
-/
def check_2398f0b83a2f_7 := review .obligation 7
theorem rule_2398f0b83a2f_7 (xs : List Item) :
    check_2398f0b83a2f_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2398f0b83a2f_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2398f0b83a2f_7 (List.replicate 7 .yes) = .clear := by decide
example : check_2398f0b83a2f_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_2398f0b83a2f_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文
第九条　各级国家机关，工会、共产主义青年团、妇女联合会、残疾人联合会以及其他法人和非法人组织应当完善内部平安建设工作制度，明确专职或者兼职人员负责平安建设工作，并履行下列职责：
（一）维护政治安全，参与国家安全人民防线建设，防范非法宗教和各类邪教组织活动，协助做好相关人员教育转化；
（二）开展法治宣传教育，提高本单位人员法治意识；
（三）健全内部治安防范制度，落实人防、物防、技防措施；
（四）开展内部人民调解，排查调处矛盾纠纷；
（五）协助有关部门做好本单位吸毒人员、刑满释放人员、社区矫正对象、不良行为青少年和严重精神障碍患者等重点人群的监督管理、教育帮扶工作；
（六）建立健全安全责任制，加强安全教育，定期开展安全隐患排查整治和应急演练；
（七）参加所在地平安建设，接受所在地平安建设管理机构的指导；
（八）开展平安建设其他工作。
分项义务 · 「各级国家机关，工会、共产主义青年团、妇女联合会、残疾人联合会以及其他法人和非法人组织应当完善内部平安建设工作制度，明确专职或者兼职人员负责平安建设工作，并履行下列职责：」
-/
def check_2398f0b83a2f_9 := review .obligation 8
theorem rule_2398f0b83a2f_9 (xs : List Item) :
    check_2398f0b83a2f_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2398f0b83a2f_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2398f0b83a2f_9 (List.replicate 8 .yes) = .clear := by decide
example : check_2398f0b83a2f_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_2398f0b83a2f_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第二条　在本省行政区域内从事建筑市场活动、实施建筑市场监督管理，适用本条例。
本条例所称建筑市场活动，是指在建设工程新建、扩建、改建过程中，各方主体进行发包、承包、工程服务，订立并履行合同等活动。
本条例所称建设工程，是指房屋建筑及其附属设施工程、市政基础设施工程，以及构成工程不可分割的线路、管道、设备的安装工程。
地域和事项 · 「在本省行政区域内从事建筑市场活动、实施建筑市场监督管理，适用本条例。」
-/
def domain_b7b396a2af4b_2 : Domain := ⟨"山西省", "", "从事建筑市场活动、实施建筑市场监督管理", false⟩
def check_b7b396a2af4b_2 := route domain_b7b396a2af4b_2
theorem rule_b7b396a2af4b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7b396a2af4b_2 p c fact other = .included ↔ territory domain_b7b396a2af4b_2 p c ∧
    fact domain_b7b396a2af4b_2.subject = .yes ∧ (domain_b7b396a2af4b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7b396a2af4b_2 p c fact other
example : check_b7b396a2af4b_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b7b396a2af4b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7b396a2af4b_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第二条　在本省行政区域内从事建设工程勘察、设计活动，实施对建设工程勘察、设计活动的监督管理，适用本条例。
本条例所称建设工程，是指土木工程、建筑工程、线路管道和设备安装工程及装修工程。
地域和事项 · 「在本省行政区域内从事建设工程勘察、设计活动，实施对建设工程勘察、设计活动的监督管理，适用本条例。」
-/
def domain_b38087747f40_2 : Domain := ⟨"山西省", "", "从事建设工程勘察、设计活动，实施对建设工程勘察、设计活动的监督管理", false⟩
def check_b38087747f40_2 := route domain_b38087747f40_2
theorem rule_b38087747f40_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b38087747f40_2 p c fact other = .included ↔ territory domain_b38087747f40_2 p c ∧
    fact domain_b38087747f40_2.subject = .yes ∧ (domain_b38087747f40_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b38087747f40_2 p c fact other
example : check_b38087747f40_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b38087747f40_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b38087747f40_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第十三条　招标人自行组织建设工程勘察，设计招标，应当具备下列条件：
（一）是依法成立的法人或者其他组织；
（二）有编制招标文件和组织评标的能力；
（三）有与招标项目的规模和复杂程度相适应的工程技术、造价、财务和工程管理等方面的专业技术力量；
（四）熟悉招标投标法律、法规；
（五）法律、法规规定的其他条件。
招标人不具备前款规定条件的，应当委托具有相应资格的招标代理机构进行招标。
分项义务 · 「招标人自行组织建设工程勘察，设计招标，应当具备下列条件：」
-/
def check_b38087747f40_13 := review .obligation 5
theorem rule_b38087747f40_13 (xs : List Item) :
    check_b38087747f40_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b38087747f40_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b38087747f40_13 (List.replicate 5 .yes) = .clear := by decide
example : check_b38087747f40_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_b38087747f40_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第二十三条　建设工程勘察、设计单位交付建设单位的勘察、设计文件应当符合下列要求：
（一）建设工程勘察、设计标准和规范、规程；
（二）建设工程勘察、设计合同；
（三）有建设工程勘察、设计人员的签字；
（四）有建设工程勘察、设计单位法定代表人和技术负责人或者其委托代理人的签字；
（五）加盖建设工程勘察、设计单位法人印章和资质专用章及注册执业人员资格专用章；
（六）法律、法规规定的其他条件要求。
分项义务 · 「建设工程勘察、设计单位交付建设单位的勘察、设计文件应当符合下列要求：」
-/
def check_b38087747f40_23 := review .obligation 6
theorem rule_b38087747f40_23 (xs : List Item) :
    check_b38087747f40_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b38087747f40_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b38087747f40_23 (List.replicate 6 .yes) = .clear := by decide
example : check_b38087747f40_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_b38087747f40_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文
第二条　在本省行政区域内从事建设工程抗震设防活动及其监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事建设工程抗震设防活动及其监督管理，适用本条例。」
-/
def domain_638e27c35494_2 : Domain := ⟨"山西省", "", "从事建设工程抗震设防活动及其监督管理", false⟩
def check_638e27c35494_2 := route domain_638e27c35494_2
theorem rule_638e27c35494_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_638e27c35494_2 p c fact other = .included ↔ territory domain_638e27c35494_2 p c ∧
    fact domain_638e27c35494_2.subject = .yes ∧ (domain_638e27c35494_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_638e27c35494_2 p c fact other
example : check_638e27c35494_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_638e27c35494_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_638e27c35494_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文
第二条　本省行政区域内开发区的规划建设、设立变更、管理运行、产业发展、开放合作、服务保障等相关活动，适用本条例。
本条例所称开发区，是指经国务院或者省人民政府批准设立的转型综合改革示范区、高新技术产业开发区、经济技术开发区等国家级、省级开发区。
地域和事项 · 「本省行政区域内开发区的规划建设、设立变更、管理运行、产业发展、开放合作、服务保障等相关活动，适用本条例。」
-/
def domain_ce976d69f611_2 : Domain := ⟨"山西省", "", "开发区的规划建设、设立变更、管理运行、产业发展、开放合作、服务保障等相关活动", false⟩
def check_ce976d69f611_2 := route domain_ce976d69f611_2
theorem rule_ce976d69f611_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce976d69f611_2 p c fact other = .included ↔ territory domain_ce976d69f611_2 p c ∧
    fact domain_ce976d69f611_2.subject = .yes ∧ (domain_ce976d69f611_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce976d69f611_2 p c fact other
example : check_ce976d69f611_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ce976d69f611_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce976d69f611_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文
第十四条　开发区管理机构履行下列职责：
（一）依法制定和实施开发区各项管理制度和政策措施；
（二）受所在地设区的市人民政府委托，向省人民政府申报农用地转用和土地征收；经所在地设区的市、县（市、区）人民政府同意，办理土地出让（划拨）、收回、处置事项；
（三）统筹产业布局和开发建设，按照规定权限、程序负责企业投资项目的核准、备案；
（四）依法制定招商引资政策，健全招商引资机制，开展招商引资工作；
（五）依法组织编制开发区规划环境影响报告书；
（六）节约集约利用资源，盘活闲置资产，并按照国家和省有关规定，协调落实开发区内基础设施和公共服务设施的建设和管理；
（七）协助县级以上人民政府有关部门或者按照授权依法做好安全生产、生态环境保护等相关工作；
（八）所在地县级以上人民政府依法赋予的其他职责。
分项义务 · 「开发区管理机构履行下列职责：」
-/
def check_ce976d69f611_14 := review .obligation 8
theorem rule_ce976d69f611_14 (xs : List Item) :
    check_ce976d69f611_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ce976d69f611_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ce976d69f611_14 (List.replicate 8 .yes) = .clear := by decide
example : check_ce976d69f611_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_ce976d69f611_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文
第三条　本省行政区域内平时征兵工作，适用本条例。
地域和事项 · 「本省行政区域内平时征兵工作，适用本条例。」
-/
def domain_a825328a09d5_3 : Domain := ⟨"山西省", "", "平时征兵工作", false⟩
def check_a825328a09d5_3 := route domain_a825328a09d5_3
theorem rule_a825328a09d5_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a825328a09d5_3 p c fact other = .included ↔ territory domain_a825328a09d5_3 p c ∧
    fact domain_a825328a09d5_3.subject = .yes ∧ (domain_a825328a09d5_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_a825328a09d5_3 p c fact other
example : check_a825328a09d5_3 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a825328a09d5_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a825328a09d5_3 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文
第二条　本条例适用于本省行政区域内开展志愿服务以及与志愿服务有关的活动。
地域和事项 · 「本条例适用于本省行政区域内开展志愿服务以及与志愿服务有关的活动。」
-/
def domain_ff656b7e3f30_2 : Domain := ⟨"山西省", "", "开展志愿服务以及与志愿服务有关的活动", false⟩
def check_ff656b7e3f30_2 := route domain_ff656b7e3f30_2
theorem rule_ff656b7e3f30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff656b7e3f30_2 p c fact other = .included ↔ territory domain_ff656b7e3f30_2 p c ∧
    fact domain_ff656b7e3f30_2.subject = .yes ∧ (domain_ff656b7e3f30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff656b7e3f30_2 p c fact other
example : check_ff656b7e3f30_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_ff656b7e3f30_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff656b7e3f30_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文
第七条　志愿者应当履行下列义务：
（一）遵守法律、法规，遵守志愿服务组织的章程和管理制度；
（二）提供本人真实的身份信息和服务技能等信息；
（三）接受志愿服务组织安排参与志愿服务活动的，应当服从管理；
（四）接受所参加志愿服务活动的相关专业知识和技能培训；
（五）保守志愿服务中接触到的国家秘密、商业秘密；
（六）尊重志愿服务对象的人格尊严，保护志愿服务对象个人隐私；
（七）不得向志愿服务对象收取或者变相收取报酬；
（八）不得利用志愿者身份从事营利性或者违背社会公德的活动；
（九）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_ff656b7e3f30_7 := review .obligation 9
theorem rule_ff656b7e3f30_7 (xs : List Item) :
    check_ff656b7e3f30_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ff656b7e3f30_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ff656b7e3f30_7 (List.replicate 9 .yes) = .clear := by decide
example : check_ff656b7e3f30_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_ff656b7e3f30_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文
第十条　志愿服务组织应当履行下列职责：
（一）依照章程制定志愿服务计划并组织实施；
（二）发布志愿服务信息；
（三）招募、管理、评价、表彰志愿者；
（四）对志愿者进行知识技能培训和安全教育；
（五）依法筹集、使用和管理志愿服务经费、物资；
（六）维护志愿者合法权益，保护志愿者个人信息，为志愿者参加志愿服务活动提供必要条件和帮助；
（七）在志愿服务信息系统如实记录志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息；
（八）根据志愿者申请，无偿、如实出具志愿服务记录证明；
（九）组织志愿服务宣传、合作与交流活动；
（十）法律、法规规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_ff656b7e3f30_10 := review .obligation 10
theorem rule_ff656b7e3f30_10 (xs : List Item) :
    check_ff656b7e3f30_10 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_ff656b7e3f30_10 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_ff656b7e3f30_10 (List.replicate 10 .yes) = .clear := by decide
example : check_ff656b7e3f30_10 (List.replicate 10 .unknown) = .pending := by decide
example : check_ff656b7e3f30_10 (List.replicate 9 .no) = .wrongCount := by decide

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文
第二条　本省行政区域内促进数字经济发展的相关活动，适用本条例。
本条例所称数字经济，是指以数据资源为关键要素，以现代信息网络为主要载体，以信息通信技术融合应用、全要素数字化转型为重要推动力，促进公平与效率更加统一的新经济形态。
地域和事项 · 「本省行政区域内促进数字经济发展的相关活动，适用本条例。」
-/
def domain_a5742c337488_2 : Domain := ⟨"山西省", "", "促进数字经济发展的相关活动", false⟩
def check_a5742c337488_2 := route domain_a5742c337488_2
theorem rule_a5742c337488_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5742c337488_2 p c fact other = .included ↔ territory domain_a5742c337488_2 p c ∧
    fact domain_a5742c337488_2.subject = .yes ∧ (domain_a5742c337488_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5742c337488_2 p c fact other
example : check_a5742c337488_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a5742c337488_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5742c337488_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文
第二条　本省行政区域内文物的保护、研究、利用、监督管理及其相关活动，适用本条例。
地域和事项 · 「本省行政区域内文物的保护、研究、利用、监督管理及其相关活动，适用本条例。」
-/
def domain_b8ccdbd0218a_2 : Domain := ⟨"山西省", "", "文物的保护、研究、利用、监督管理及其相关活动", false⟩
def check_b8ccdbd0218a_2 := route domain_b8ccdbd0218a_2
theorem rule_b8ccdbd0218a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8ccdbd0218a_2 p c fact other = .included ↔ territory domain_b8ccdbd0218a_2 p c ∧
    fact domain_b8ccdbd0218a_2.subject = .yes ∧ (domain_b8ccdbd0218a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8ccdbd0218a_2 p c fact other
example : check_b8ccdbd0218a_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_b8ccdbd0218a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8ccdbd0218a_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文
第二条　本省行政区域内促进旅游业发展的相关活动，适用本条例。
地域和事项 · 「本省行政区域内促进旅游业发展的相关活动，适用本条例。」
-/
def domain_42fac611b41c_2 : Domain := ⟨"山西省", "", "促进旅游业发展的相关活动", false⟩
def check_42fac611b41c_2 := route domain_42fac611b41c_2
theorem rule_42fac611b41c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_42fac611b41c_2 p c fact other = .included ↔ territory domain_42fac611b41c_2 p c ∧
    fact domain_42fac611b41c_2.subject = .yes ∧ (domain_42fac611b41c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_42fac611b41c_2 p c fact other
example : check_42fac611b41c_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_42fac611b41c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_42fac611b41c_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文
第二条　在本省行政区域内使用无线电频率，设置、使用无线电台（站），生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，从事无线电监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内使用无线电频率，设置、使用无线电台（站），生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，从事无线电监督管理活动，适用本条例。」
-/
def domain_86d81edf253f_2 : Domain := ⟨"山西省", "", "使用无线电频率，设置、使用无线电台（站），生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，从事无线电监督管理活动", false⟩
def check_86d81edf253f_2 := route domain_86d81edf253f_2
theorem rule_86d81edf253f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86d81edf253f_2 p c fact other = .included ↔ territory domain_86d81edf253f_2 p c ∧
    fact domain_86d81edf253f_2.subject = .yes ∧ (domain_86d81edf253f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86d81edf253f_2 p c fact other
example : check_86d81edf253f_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_86d81edf253f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86d81edf253f_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文
第三条　保护未成年人应当坚持最有利于未成年人的原则。处理涉及未成年人事项，应当符合下列要求：
（一）给予未成年人特殊、优先保护；
（二）尊重未成年人人格尊严；
（三）保护未成年人隐私权和个人信息；
（四）适应未成年人身心健康发展的规律和特点；
（五）听取未成年人的意见；
（六）保护与教育相结合。
分项义务 · 「处理涉及未成年人事项，应当符合下列要求：」
-/
def check_cb49d8ffcad8_3 := review .obligation 6
theorem rule_cb49d8ffcad8_3 (xs : List Item) :
    check_cb49d8ffcad8_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cb49d8ffcad8_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cb49d8ffcad8_3 (List.replicate 6 .yes) = .clear := by decide
example : check_cb49d8ffcad8_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_cb49d8ffcad8_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文
第二条　在本省行政区域内从事林木品种选育和林木种子生产经营、管理等活动，适用本条例。
本条例所称林木种子，是指林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本省行政区域内从事林木品种选育和林木种子生产经营、管理等活动，适用本条例。」
-/
def domain_a376b6d26471_2 : Domain := ⟨"山西省", "", "从事林木品种选育和林木种子生产经营、管理等活动", false⟩
def check_a376b6d26471_2 := route domain_a376b6d26471_2
theorem rule_a376b6d26471_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a376b6d26471_2 p c fact other = .included ↔ territory domain_a376b6d26471_2 p c ∧
    fact domain_a376b6d26471_2.subject = .yes ∧ (domain_a376b6d26471_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a376b6d26471_2 p c fact other
example : check_a376b6d26471_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_a376b6d26471_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a376b6d26471_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文
第四条　省人民政府标准化行政主管部门统一管理全省标准化工作，依法履行下列职责：
（一）宣传贯彻标准化工作的法律、法规；
（二）组织编制本省标准化工作计划和中长期规划；
（三）统筹构建全省促进高质量转型发展的标准体系；
（四）组织制定、修订省级地方标准（含标准样品），负责省级地方标准（含标准样品）的立项、审核、编号、发布、组织报备以及复审；
（五）对地方标准的制定、修订进行指导和监督，对标准的组织实施情况进行监督检查；
（六）协调管理省级标准化技术组织；
（七）推进标准化服务业发展；
（八）组织实施标准化工作奖惩；
（九）向国务院标准化行政主管部门提出强制性国家标准的立项建议；
（十）法律、法规规定的其他职责。
设区的市、县（市、区）人民政府标准化行政主管部门依法管理本行政区域内的标准化工作。
分项义务 · 「省人民政府标准化行政主管部门统一管理全省标准化工作，依法履行下列职责：」
-/
def check_53ed42c2849c_4 := review .obligation 10
theorem rule_53ed42c2849c_4 (xs : List Item) :
    check_53ed42c2849c_4 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_53ed42c2849c_4 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_53ed42c2849c_4 (List.replicate 10 .yes) = .clear := by decide
example : check_53ed42c2849c_4 (List.replicate 10 .unknown) = .pending := by decide
example : check_53ed42c2849c_4 (List.replicate 9 .no) = .wrongCount := by decide

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文
第五条　省人民政府有关行政主管部门管理本部门、本行业标准化工作，依法履行下列职责：
（一）宣传贯彻相关标准化工作的法律、法规；
（二）开展相关标准化研究，提出标准化需求，制定相关标准化工作计划和中长期规划；
（三）建立健全本行业、本领域促进高质量转型发展的标准体系；
（四）提出相关地方标准的立项申请，组织相关地方标准的起草和技术审查等工作；
（五）对相关地方标准的制定、修订进行指导和监督，组织相关标准的实施和监督检查；
（六）协助标准化行政主管部门管理相关标准化技术组织；
（七）法律、法规规定的其他职责。
设区的市、县（市、区）人民政府有关行政主管部门依法管理本行政区域内本部门、本行业标准化工作。
分项义务 · 「省人民政府有关行政主管部门管理本部门、本行业标准化工作，依法履行下列职责：」
-/
def check_53ed42c2849c_5 := review .obligation 7
theorem rule_53ed42c2849c_5 (xs : List Item) :
    check_53ed42c2849c_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_53ed42c2849c_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_53ed42c2849c_5 (List.replicate 7 .yes) = .clear := by decide
example : check_53ed42c2849c_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_53ed42c2849c_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文
第二条　本省行政区域内从事档案收集、整理、保护、利用、公布、信息化建设及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内从事档案收集、整理、保护、利用、公布、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_41982529919a_2 : Domain := ⟨"山西省", "", "从事档案收集、整理、保护、利用、公布、信息化建设及其监督管理活动", false⟩
def check_41982529919a_2 := route domain_41982529919a_2
theorem rule_41982529919a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41982529919a_2 p c fact other = .included ↔ territory domain_41982529919a_2 p c ∧
    fact domain_41982529919a_2.subject = .yes ∧ (domain_41982529919a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41982529919a_2 p c fact other
example : check_41982529919a_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_41982529919a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41982529919a_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文
第七条　县级以上档案主管部门主管本行政区域内的档案管理工作，依法履行下列职责：
（一）贯彻执行有关法律、法规和国家有关方针政策；
（二）编制档案事业发展规划，制定档案工作制度，并组织实施；
（三）组织开展档案理论科学研究、宣传教育、人员培训，开展档案专业技术职务评审相关工作；
（四）组织、指导档案信息化建设；
（五）对有关重大科学技术研究项目、重点建设项目档案进行验收；
（六）对本行政区域内档案馆和机关、团体、企业事业单位以及其他组织的档案工作进行监督、检查和指导，查处档案违法行为；
（七）法律、法规规定的其他职责。
分项义务 · 「县级以上档案主管部门主管本行政区域内的档案管理工作，依法履行下列职责：」
-/
def check_41982529919a_7 := review .obligation 7
theorem rule_41982529919a_7 (xs : List Item) :
    check_41982529919a_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_41982529919a_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_41982529919a_7 (List.replicate 7 .yes) = .clear := by decide
example : check_41982529919a_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_41982529919a_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第十二条　申请设立森林公园应当提交下列材料：
（一）申请报告；
（二）可行性研究报告；
（三）森林、林木、林地以及其他土地所有权、使用权证明材料。
分项义务 · 「申请设立森林公园应当提交下列材料：」
-/
def check_11f5a6be7026_12 := review .obligation 3
theorem rule_11f5a6be7026_12 (xs : List Item) :
    check_11f5a6be7026_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_11f5a6be7026_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_11f5a6be7026_12 (List.replicate 3 .yes) = .clear := by decide
example : check_11f5a6be7026_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_11f5a6be7026_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文
第二条　本条例适用于本省行政区域内的河流、湖泊、渠道、水库等地表水体以及地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内的河流、湖泊、渠道、水库等地表水体以及地下水体的污染防治。」
-/
def domain_13905b1b4cad_2 : Domain := ⟨"山西省", "", "的河流、湖泊、渠道、水库等地表水体以及地下水体的污染防治", false⟩
def check_13905b1b4cad_2 := route domain_13905b1b4cad_2
theorem rule_13905b1b4cad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13905b1b4cad_2 p c fact other = .included ↔ territory domain_13905b1b4cad_2 p c ∧
    fact domain_13905b1b4cad_2.subject = .yes ∧ (domain_13905b1b4cad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13905b1b4cad_2 p c fact other
example : check_13905b1b4cad_2 "山西省" "" (fun _ => .yes) .no = .included := by decide
example : check_13905b1b4cad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13905b1b4cad_2 "山西省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文
第四十四条　在饮用水水源一级保护区内禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置排污口；
（三）放养畜禽、网箱养殖、旅游、游泳、垂钓或者其他可能污染水体的活动；
（四）新增农业种植和经济林。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内禁止下列行为：」
-/
def check_13905b1b4cad_44 := review .prohibition 4
theorem rule_13905b1b4cad_44 (xs : List Item) :
    check_13905b1b4cad_44 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_13905b1b4cad_44 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_13905b1b4cad_44 (List.replicate 4 .no) = .clear := by decide
example : check_13905b1b4cad_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_13905b1b4cad_44 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
