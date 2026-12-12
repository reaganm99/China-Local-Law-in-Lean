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

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第二条　本省行政区域内的禁毒宣传教育、毒品管制、戒毒管理与服务等工作，适用本条例。
本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因、氯胺酮，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品管制、戒毒管理与服务等工作，适用本条例。」
-/
def domain_dc3f6704bba5_2 : Domain := ⟨"青海省", "", "的禁毒宣传教育、毒品管制、戒毒管理与服务等工作", false⟩
def check_dc3f6704bba5_2 := route domain_dc3f6704bba5_2
theorem rule_dc3f6704bba5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dc3f6704bba5_2 p c fact other = .included ↔ territory domain_dc3f6704bba5_2 p c ∧
    fact domain_dc3f6704bba5_2.subject = .yes ∧ (domain_dc3f6704bba5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dc3f6704bba5_2 p c fact other
example : check_dc3f6704bba5_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_dc3f6704bba5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dc3f6704bba5_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第四十一条　吸毒成瘾人员有下列情形之一的，由县级、市（州）级人民政府公安机关依法作出强制隔离戒毒的决定：
（一）拒绝接受社区戒毒的；
（二）在社区戒毒期间吸食、注射毒品的；
（三）严重违反社区戒毒协议的；
（四）经社区戒毒、强制隔离戒毒后再次吸食、注射毒品的。
对于吸毒成瘾严重，通过社区戒毒难以戒除毒瘾的人员，县级、市（州）级人民政府公安机关可以直接作出强制隔离戒毒的决定。
吸毒成瘾人员被依法决定强制隔离戒毒的，由作出决定的公安机关送交强制隔离戒毒场所执行，强制隔离戒毒场所应当依法予以接收。
列举情形之一 · 「吸毒成瘾人员有下列情形之一的，由县级、市（州）级人民政府公安机关依法作出强制隔离戒毒的决定：」
-/
def check_dc3f6704bba5_41 := review .alternative 4
theorem rule_dc3f6704bba5_41 (xs : List Item) :
    check_dc3f6704bba5_41 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_dc3f6704bba5_41 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_dc3f6704bba5_41 (List.replicate 4 .no) = .clear := by decide
example : check_dc3f6704bba5_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_dc3f6704bba5_41 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文
第二条　本省行政区域内从事科学研究、技术开发、成果转化、技术推广以及相关服务和行政管理活动，适用本条例。
地域和事项 · 「本省行政区域内从事科学研究、技术开发、成果转化、技术推广以及相关服务和行政管理活动，适用本条例。」
-/
def domain_522700cae99f_2 : Domain := ⟨"青海省", "", "从事科学研究、技术开发、成果转化、技术推广以及相关服务和行政管理活动", false⟩
def check_522700cae99f_2 := route domain_522700cae99f_2
theorem rule_522700cae99f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_522700cae99f_2 p c fact other = .included ↔ territory domain_522700cae99f_2 p c ∧
    fact domain_522700cae99f_2.subject = .yes ∧ (domain_522700cae99f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_522700cae99f_2 p c fact other
example : check_522700cae99f_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_522700cae99f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_522700cae99f_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文
第二条　本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。
地域和事项 · 「本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。」
-/
def domain_2cfdc4feda78_2 : Domain := ⟨"青海省", "", "各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动", false⟩
def check_2cfdc4feda78_2 := route domain_2cfdc4feda78_2
theorem rule_2cfdc4feda78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2cfdc4feda78_2 p c fact other = .included ↔ territory domain_2cfdc4feda78_2 p c ∧
    fact domain_2cfdc4feda78_2.subject = .yes ∧ (domain_2cfdc4feda78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2cfdc4feda78_2 p c fact other
example : check_2cfdc4feda78_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_2cfdc4feda78_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2cfdc4feda78_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文
第二条　本省行政区域内老年人权益保障以及相关工作，适用本条例。
本条例所称老年人是指六十周岁以上的公民。
地域和事项 · 「本省行政区域内老年人权益保障以及相关工作，适用本条例。」
-/
def domain_c62b7ada4f1a_2 : Domain := ⟨"青海省", "", "老年人权益保障以及相关工作", false⟩
def check_c62b7ada4f1a_2 := route domain_c62b7ada4f1a_2
theorem rule_c62b7ada4f1a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c62b7ada4f1a_2 p c fact other = .included ↔ territory domain_c62b7ada4f1a_2 p c ∧
    fact domain_c62b7ada4f1a_2.subject = .yes ∧ (domain_c62b7ada4f1a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c62b7ada4f1a_2 p c fact other
example : check_c62b7ada4f1a_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_c62b7ada4f1a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c62b7ada4f1a_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文
第十条　行政机构设立方案，应当包括下列事项：
（一）设立机构的必要性和可行性；
（二）机构的名称、职能、级别和隶属关系；
（三）内设机构的名称、职能和级别；
（四）与业务相近的行政机构职能的划分；
（五）机构的编制、人员结构比例和领导职数。
分项义务 · 「行政机构设立方案，应当包括下列事项：」
-/
def check_889904a46535_10 := review .obligation 5
theorem rule_889904a46535_10 (xs : List Item) :
    check_889904a46535_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_889904a46535_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_889904a46535_10 (List.replicate 5 .yes) = .clear := by decide
example : check_889904a46535_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_889904a46535_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文
第十一条　行政机构撤销或者合并方案，应当包括下列事项：
（一）撤销或者合并的理由；
（二）机构职能的消失、转移情况；
（三）编制的调整；
（四）其他事项。
分项义务 · 「行政机构撤销或者合并方案，应当包括下列事项：」
-/
def check_889904a46535_11 := review .obligation 4
theorem rule_889904a46535_11 (xs : List Item) :
    check_889904a46535_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_889904a46535_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_889904a46535_11 (List.replicate 4 .yes) = .clear := by decide
example : check_889904a46535_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_889904a46535_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第二条　本省行政区域内邮政业的规划、建设、服务、安全保障和监督管理，适用本条例。
地域和事项 · 「本省行政区域内邮政业的规划、建设、服务、安全保障和监督管理，适用本条例。」
-/
def domain_66dc5d6ff3a0_2 : Domain := ⟨"青海省", "", "邮政业的规划、建设、服务、安全保障和监督管理", false⟩
def check_66dc5d6ff3a0_2 := route domain_66dc5d6ff3a0_2
theorem rule_66dc5d6ff3a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66dc5d6ff3a0_2 p c fact other = .included ↔ territory domain_66dc5d6ff3a0_2 p c ∧
    fact domain_66dc5d6ff3a0_2.subject = .yes ∧ (domain_66dc5d6ff3a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66dc5d6ff3a0_2 p c fact other
example : check_66dc5d6ff3a0_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_66dc5d6ff3a0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66dc5d6ff3a0_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文
第二条　在本省行政区域内从事防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事防震减灾活动，适用本条例。」
-/
def domain_53400582515a_2 : Domain := ⟨"青海省", "", "从事防震减灾活动", false⟩
def check_53400582515a_2 := route domain_53400582515a_2
theorem rule_53400582515a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53400582515a_2 p c fact other = .included ↔ territory domain_53400582515a_2 p c ∧
    fact domain_53400582515a_2.subject = .yes ∧ (domain_53400582515a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53400582515a_2 p c fact other
example : check_53400582515a_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_53400582515a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53400582515a_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第二条　本省行政区域内非物质文化遗产的保护、保存，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护、保存，适用本条例。」
-/
def domain_5c83bb455641_2 : Domain := ⟨"青海省", "", "非物质文化遗产的保护、保存", false⟩
def check_5c83bb455641_2 := route domain_5c83bb455641_2
theorem rule_5c83bb455641_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c83bb455641_2 p c fact other = .included ↔ territory domain_5c83bb455641_2 p c ∧
    fact domain_5c83bb455641_2.subject = .yes ∧ (domain_5c83bb455641_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c83bb455641_2 p c fact other
example : check_5c83bb455641_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_5c83bb455641_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c83bb455641_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第三十条　公民、法人和其他组织可以向县级以上人民政府文化和旅游主管部门推荐代表性传承人。公民也可以自行申请代表性传承人。
推荐代表性传承人时，应当提交下列材料：
（一）被推荐人的基本情况；
（二）该项目传承谱系及被推荐人的学艺与传承经历；
（三）被推荐人的技艺特点、成就及相关材料；
（四）被推荐人持有该项目的相关实物资料；
（五）其他有助于说明被推荐人具有代表性和影响力的材料。
分项义务 · 「推荐代表性传承人时，应当提交下列材料：」
-/
def check_5c83bb455641_30 := review .obligation 5
theorem rule_5c83bb455641_30 (xs : List Item) :
    check_5c83bb455641_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5c83bb455641_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5c83bb455641_30 (List.replicate 5 .yes) = .clear := by decide
example : check_5c83bb455641_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_5c83bb455641_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第三十四条　代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关的实物、资料；
（三）配合文化和旅游主管部门、其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
代表性传承人丧失传承能力、难以履行传承义务的，文化和旅游主管部门可以重新认定该项目的传承人，原传承人继续保留传承人称号。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_5c83bb455641_34 := review .obligation 4
theorem rule_5c83bb455641_34 (xs : List Item) :
    check_5c83bb455641_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5c83bb455641_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5c83bb455641_34 (List.replicate 4 .yes) = .clear := by decide
example : check_5c83bb455641_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_5c83bb455641_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文
第二条　本省行政区域内非税收入的征收管理、资金管理、票据管理以及监督检查，适用本条例。
地域和事项 · 「本省行政区域内非税收入的征收管理、资金管理、票据管理以及监督检查，适用本条例。」
-/
def domain_a90a90ede142_2 : Domain := ⟨"青海省", "", "非税收入的征收管理、资金管理、票据管理以及监督检查", false⟩
def check_a90a90ede142_2 := route domain_a90a90ede142_2
theorem rule_a90a90ede142_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a90a90ede142_2 p c fact other = .included ↔ territory domain_a90a90ede142_2 p c ∧
    fact domain_a90a90ede142_2.subject = .yes ∧ (domain_a90a90ede142_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a90a90ede142_2 p c fact other
example : check_a90a90ede142_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_a90a90ede142_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a90a90ede142_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文
第二十二条　县级以上人民政府应当按照规定时限向本级人民代表大会常务委员会提交预算执行情况报告，报告应当包括下列内容：
（一）预算批复情况；
（二）预算收支完成情况；
（三）财政政策执行情况；
（四）重点支出和重大投资项目预算执行情况；
（五）政府债务管理情况；
（六）落实本级人民代表大会批准预算的决议和审议意见情况；
（七）预算执行和管理中存在的主要问题；
（八）下一步拟采取的主要措施；
（九）其他与预算执行相关的情况。
分项义务 · 「县级以上人民政府应当按照规定时限向本级人民代表大会常务委员会提交预算执行情况报告，报告应当包括下列内容：」
-/
def check_0da8de37db15_22 := review .obligation 9
theorem rule_0da8de37db15_22 (xs : List Item) :
    check_0da8de37db15_22 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_0da8de37db15_22 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_0da8de37db15_22 (List.replicate 9 .yes) = .clear := by decide
example : check_0da8de37db15_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_0da8de37db15_22 (List.replicate 8 .no) = .wrongCount := by decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文
第二条　本省行政区域内各级人民政府、各部门、各单位实施事前绩效评估、绩效目标管理、绩效运行监控、绩效评价、绩效结果应用等预算绩效管理活动，适用本条例。
本条例所称各部门是指与本级人民政府财政部门直接发生预算缴拨款关系的国家机关、政党组织、事业单位、社会团体和其他单位；各单位是指各部门所属单位。
地域和事项 · 「本省行政区域内各级人民政府、各部门、各单位实施事前绩效评估、绩效目标管理、绩效运行监控、绩效评价、绩效结果应用等预算绩效管理活动，适用本条例。」
-/
def domain_90d2ae39de53_2 : Domain := ⟨"青海省", "", "各级人民政府、各部门、各单位实施事前绩效评估、绩效目标管理、绩效运行监控、绩效评价、绩效结果应用等预算绩效管理活动", false⟩
def check_90d2ae39de53_2 := route domain_90d2ae39de53_2
theorem rule_90d2ae39de53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_90d2ae39de53_2 p c fact other = .included ↔ territory domain_90d2ae39de53_2 p c ∧
    fact domain_90d2ae39de53_2.subject = .yes ∧ (domain_90d2ae39de53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_90d2ae39de53_2 p c fact other
example : check_90d2ae39de53_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_90d2ae39de53_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_90d2ae39de53_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第二条　本省行政区域内食品生产加工小作坊（以下简称食品小作坊）和食品摊贩从事食品生产经营活动以及对其实施监督管理和服务，适用本条例。
本条例所称食品小作坊，是指有固定生产加工场所、从业人员较少、生产条件和工艺技术简单、生产经营规模小，从事食品生产加工活动的经营者。
本条例所称食品摊贩，是指无固定经营场所或者在相对固定区域，销售食品或者现场制售食品的经营者。
地域和事项 · 「本省行政区域内食品生产加工小作坊（以下简称食品小作坊）和食品摊贩从事食品生产经营活动以及对其实施监督管理和服务，适用本条例。」
-/
def domain_356f829d330f_2 : Domain := ⟨"青海省", "", "食品生产加工小作坊（以下简称食品小作坊）和食品摊贩从事食品生产经营活动以及对其实施监督管理和服务", false⟩
def check_356f829d330f_2 := route domain_356f829d330f_2
theorem rule_356f829d330f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_356f829d330f_2 p c fact other = .included ↔ territory domain_356f829d330f_2 p c ∧
    fact domain_356f829d330f_2.subject = .yes ∧ (domain_356f829d330f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_356f829d330f_2 p c fact other
example : check_356f829d330f_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_356f829d330f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_356f829d330f_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第三十六条　食品安全监管部门的派出机构履行下列职责：
（一）接受向食品安全监管部门提出的食品小作坊许可申请，协助审查申请材料，接受委托核查生产现场；
（二）办理食品摊贩登记申请或者注销、撤销食品摊贩登记卡；
（三）实施本条例规定的警告、罚款、没收违法所得、没收违法生产经营的食品以及直接用于违法生产经营的物品的行政处罚。
分项义务 · 「食品安全监管部门的派出机构履行下列职责：」
-/
def check_356f829d330f_36 := review .obligation 3
theorem rule_356f829d330f_36 (xs : List Item) :
    check_356f829d330f_36 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_356f829d330f_36 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_356f829d330f_36 (List.replicate 3 .yes) = .clear := by decide
example : check_356f829d330f_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_356f829d330f_36 (List.replicate 2 .no) = .wrongCount := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第二条　本省行政区域内饮用水水源保护及相关管理活动，适用本条例。
本条例所称饮用水水源是指用于城乡集中式供水的江河、湖泊、水库、地下水井等地表、地下水源。集中式供水是指以公共供水系统向城乡居民提供生活饮用水的供水方式。
地域和事项 · 「本省行政区域内饮用水水源保护及相关管理活动，适用本条例。」
-/
def domain_138ffd036f79_2 : Domain := ⟨"青海省", "", "饮用水水源保护及相关管理活动", false⟩
def check_138ffd036f79_2 := route domain_138ffd036f79_2
theorem rule_138ffd036f79_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_138ffd036f79_2 p c fact other = .included ↔ territory domain_138ffd036f79_2 p c ∧
    fact domain_138ffd036f79_2.subject = .yes ∧ (domain_138ffd036f79_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_138ffd036f79_2 p c fact other
example : check_138ffd036f79_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_138ffd036f79_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_138ffd036f79_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第十九条　在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目或者其他设施；
（二）向水体倾倒生活垃圾；
（三）贮存、堆放可能造成水体污染的固体废弃物和其他污染物；
（四）从事淘金、采砂、采石、采矿活动；
（五）新建、改建、扩建畜禽养殖场；
（六）法律、法规规定的其他可能污染饮用水水源的行为。
在饮用水水源二级保护区内限制使用农药、化肥、含磷洗涤剂；从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
县级以上人民政府应当对饮用水水源二级保护区内已建成的排放污染物的建设项目，依法责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：」
-/
def check_138ffd036f79_19 := review .prohibition 6
theorem rule_138ffd036f79_19 (xs : List Item) :
    check_138ffd036f79_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_138ffd036f79_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_138ffd036f79_19 (List.replicate 6 .no) = .clear := by decide
example : check_138ffd036f79_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_138ffd036f79_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第二十条　饮用水水源一级保护区实行封闭管理。在饮用水水源一级保护区内，除饮用水水源准保护区、二级保护区内禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）放养畜禽、从事网箱养殖活动；
（三）使用农药、化肥、含磷洗涤剂；
（四）从事旅游、游泳、垂钓和其他可能污染饮用水水体的活动。
县级以上人民政府应当对饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，依法责令限期拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除饮用水水源准保护区、二级保护区内禁止的行为外，还禁止下列行为：」
-/
def check_138ffd036f79_20 := review .prohibition 4
theorem rule_138ffd036f79_20 (xs : List Item) :
    check_138ffd036f79_20 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_138ffd036f79_20 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_138ffd036f79_20 (List.replicate 4 .no) = .clear := by decide
example : check_138ffd036f79_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_138ffd036f79_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文
第二条　本省行政区域内高原美丽城镇规划建设、保护发展、治理保障等活动，适用本条例。
本条例所称高原美丽城镇，是指高质量规划、建设和管理，满足城镇居民高品质生活，具有高原特色、美丽宜居的城镇。
地域和事项 · 「本省行政区域内高原美丽城镇规划建设、保护发展、治理保障等活动，适用本条例。」
-/
def domain_c25e3eea7ada_2 : Domain := ⟨"青海省", "", "高原美丽城镇规划建设、保护发展、治理保障等活动", false⟩
def check_c25e3eea7ada_2 := route domain_c25e3eea7ada_2
theorem rule_c25e3eea7ada_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c25e3eea7ada_2 p c fact other = .included ↔ territory domain_c25e3eea7ada_2 p c ∧
    fact domain_c25e3eea7ada_2.subject = .yes ∧ (domain_c25e3eea7ada_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c25e3eea7ada_2 p c fact other
example : check_c25e3eea7ada_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_c25e3eea7ada_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c25e3eea7ada_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文
第二条　本省行政区域内高速公路的规划、建设、养护、经营、服务、使用、管理等活动，适用本条例。
地域和事项 · 「本省行政区域内高速公路的规划、建设、养护、经营、服务、使用、管理等活动，适用本条例。」
-/
def domain_32250ed8d37c_2 : Domain := ⟨"青海省", "", "高速公路的规划、建设、养护、经营、服务、使用、管理等活动", false⟩
def check_32250ed8d37c_2 := route domain_32250ed8d37c_2
theorem rule_32250ed8d37c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32250ed8d37c_2 p c fact other = .included ↔ territory domain_32250ed8d37c_2 p c ∧
    fact domain_32250ed8d37c_2.subject = .yes ∧ (domain_32250ed8d37c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32250ed8d37c_2 p c fact other
example : check_32250ed8d37c_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_32250ed8d37c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32250ed8d37c_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文
第二条　本省行政区域内鼠疫预防、控制及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内鼠疫预防、控制及其监督管理活动，适用本条例。」
-/
def domain_58cc30052bb3_2 : Domain := ⟨"青海省", "", "鼠疫预防、控制及其监督管理活动", false⟩
def check_58cc30052bb3_2 := route domain_58cc30052bb3_2
theorem rule_58cc30052bb3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58cc30052bb3_2 p c fact other = .included ↔ territory domain_58cc30052bb3_2 p c ∧
    fact domain_58cc30052bb3_2.subject = .yes ∧ (domain_58cc30052bb3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58cc30052bb3_2 p c fact other
example : check_58cc30052bb3_2 "青海省" "" (fun _ => .yes) .no = .included := by decide
example : check_58cc30052bb3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58cc30052bb3_2 "青海省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文
第二十二条　发生鼠疫疫情时，疫情发生地县级以上人民政府卫生健康主管部门应当采取下列措施：
（一）组织鼠疫防控、医疗卫生相关机构开展鼠疫疫情的调查与处置；
（二）组织鼠疫防控专家对鼠疫疫情进行评估；
（三）开展鼠疫应急处置措施落实情况的监督检查；
（四）开展心理危机干预工作；
（五）法律、法规规定的其他措施。
分项义务 · 「发生鼠疫疫情时，疫情发生地县级以上人民政府卫生健康主管部门应当采取下列措施：」
-/
def check_58cc30052bb3_22 := review .obligation 5
theorem rule_58cc30052bb3_22 (xs : List Item) :
    check_58cc30052bb3_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_58cc30052bb3_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_58cc30052bb3_22 (List.replicate 5 .yes) = .clear := by decide
example : check_58cc30052bb3_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_58cc30052bb3_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文
第二十四条　发现鼠疫患者或者疑似鼠疫患者时，医疗卫生机构应当采取下列措施：
（一）对患者予以隔离治疗；
（二）及时报告疫情，协助疾病预防控制机构人员完成标本的采集、流行病学调查工作；
（三）对被污染的场所、物品以及医疗废物，依法实施消毒和无害化处置；
（四）法律、法规规定的其他措施。
分项义务 · 「发现鼠疫患者或者疑似鼠疫患者时，医疗卫生机构应当采取下列措施：」
-/
def check_58cc30052bb3_24 := review .obligation 4
theorem rule_58cc30052bb3_24 (xs : List Item) :
    check_58cc30052bb3_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_58cc30052bb3_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_58cc30052bb3_24 (List.replicate 4 .yes) = .clear := by decide
example : check_58cc30052bb3_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_58cc30052bb3_24 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
