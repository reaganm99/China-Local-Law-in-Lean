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

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文
第二条　本条例适用于本省行政区域内的铁路安全管理活动。
地域和事项 · 「本条例适用于本省行政区域内的铁路安全管理活动。」
-/
def domain_e0da50bc38ba_2 : Domain := ⟨"广东省", "", "的铁路安全管理活动", false⟩
def check_e0da50bc38ba_2 := route domain_e0da50bc38ba_2
theorem rule_e0da50bc38ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0da50bc38ba_2 p c fact other = .included ↔ territory domain_e0da50bc38ba_2 p c ∧
    fact domain_e0da50bc38ba_2.subject = .yes ∧ (domain_e0da50bc38ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0da50bc38ba_2 p c fact other
example : check_e0da50bc38ba_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_e0da50bc38ba_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0da50bc38ba_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文
第四十条　禁止实施下列危害铁路安全的行为：
（一）围堵列车、阻碍发车，或者采取强行登乘、拒绝下车等方式影响列车运行；
（二）在铁路线路上放置、遗弃障碍物或者在铁路线路上飞行无人驾驶航空器；
（三）向运行中的列车抛掷影响行车安全的物品；
（四）在禁止吸烟的列车上、列车的禁烟区域内吸烟或者能够产生烟雾的香烟替代品；
（五）法律法规规定的其他禁止行为。
分项禁止 · 「禁止实施下列危害铁路安全的行为：」
-/
def check_e0da50bc38ba_40 := review .prohibition 5
theorem rule_e0da50bc38ba_40 (xs : List Item) :
    check_e0da50bc38ba_40 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e0da50bc38ba_40 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e0da50bc38ba_40 (List.replicate 5 .no) = .clear := by decide
example : check_e0da50bc38ba_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_e0da50bc38ba_40 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第二条　本条例适用于本省行政区域内的防汛防旱防风活动。
本条例所称防汛防旱防风活动，是指对暴雨、洪水、干旱、台风等因素引发的灾害的预防、抢险、救援、灾后应急处置及其相关管理活动。
地域和事项 · 「本条例适用于本省行政区域内的防汛防旱防风活动。」
-/
def domain_86217c80e785_2 : Domain := ⟨"广东省", "", "的防汛防旱防风活动", false⟩
def check_86217c80e785_2 := route domain_86217c80e785_2
theorem rule_86217c80e785_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86217c80e785_2 p c fact other = .included ↔ territory domain_86217c80e785_2 p c ∧
    fact domain_86217c80e785_2.subject = .yes ∧ (domain_86217c80e785_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86217c80e785_2 p c fact other
example : check_86217c80e785_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_86217c80e785_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86217c80e785_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文
第二条　本条例适用于本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动。
地域和事项 · 「本条例适用于本省行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动。」
-/
def domain_eb38f7e91d65_2 : Domain := ⟨"广东省", "", "从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动", false⟩
def check_eb38f7e91d65_2 := route domain_eb38f7e91d65_2
theorem rule_eb38f7e91d65_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb38f7e91d65_2 p c fact other = .included ↔ territory domain_eb38f7e91d65_2 p c ∧
    fact domain_eb38f7e91d65_2.subject = .yes ∧ (domain_eb38f7e91d65_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb38f7e91d65_2 p c fact other
example : check_eb38f7e91d65_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_eb38f7e91d65_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb38f7e91d65_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文
第二条　本条例适用于本省行政区域内非物质文化遗产的保护、保存活动。
本条例所称非物质文化遗产是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）传统口头文学以及作为其载体的语言；
（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
（三）传统技艺、医药和历法；
（四）传统礼仪、节庆等民俗；
（五）传统体育和游艺；
（六）其他非物质文化遗产。
地域和事项 · 「本条例适用于本省行政区域内非物质文化遗产的保护、保存活动。」
-/
def domain_f545c813c3d9_2 : Domain := ⟨"广东省", "", "非物质文化遗产的保护、保存活动", false⟩
def check_f545c813c3d9_2 := route domain_f545c813c3d9_2
theorem rule_f545c813c3d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f545c813c3d9_2 p c fact other = .included ↔ territory domain_f545c813c3d9_2 p c ∧
    fact domain_f545c813c3d9_2.subject = .yes ∧ (domain_f545c813c3d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f545c813c3d9_2 p c fact other
example : check_f545c813c3d9_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_f545c813c3d9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f545c813c3d9_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文
第二十五条　非物质文化遗产代表性项目的保护单位应当履行下列职责：
（一）收集该项目的实物、资料，并登记、整理、建档；
（二）推荐代表性传承人；
（三）保护该项目相关的文化场所；
（四）开展该项目的展示展演活动；
（五）为该项目传承及相关活动提供必要条件；
（六）制定并实施该项目保护计划，定期报告项目保护实施情况，并接受监督；
（七）其他应当履行的职责。
非物质文化遗产代表性项目的保护单位无正当理由不履行保护职责并拒不改正的，文化主管部门应当撤销其保护单位资格并按照本条例规定的程序重新认定；因客观原因无法继续履行保护职责的，文化主管部门应当按照本条例规定的程序另行认定。
分项义务 · 「非物质文化遗产代表性项目的保护单位应当履行下列职责：」
-/
def check_f545c813c3d9_25 := review .obligation 7
theorem rule_f545c813c3d9_25 (xs : List Item) :
    check_f545c813c3d9_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f545c813c3d9_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f545c813c3d9_25 (List.replicate 7 .yes) = .clear := by decide
example : check_f545c813c3d9_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_f545c813c3d9_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文
第二十条　革命遗址保护管理人应当履行下列职责：
（一）对革命遗址进行保养、修缮和做好日常保洁等工作；
（二）落实防火、防盗、防水、防虫、防坍塌等安全措施，发现重大安全隐患时，立即向有关部门报告并采取相应保护措施；
（三）保持革命遗址原状，不得损毁或者擅自改建、拆除其所依存的建筑物、构筑物及其他设施；
（四）加强日常巡查，及时发现并报告破坏革命遗址的行为；
（五）配合有关部门对革命遗址进行检查、宣传和利用；
（六）法律法规规定的其他保护职责。
县级以上人民政府应当对保护管理人开展革命遗址保护工作给予支持。
分项义务 · 「革命遗址保护管理人应当履行下列职责：」
-/
def check_7bb08f1a1c01_20 := review .obligation 6
theorem rule_7bb08f1a1c01_20 (xs : List Item) :
    check_7bb08f1a1c01_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7bb08f1a1c01_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7bb08f1a1c01_20 (List.replicate 6 .yes) = .clear := by decide
example : check_7bb08f1a1c01_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_7bb08f1a1c01_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文
第十七条　审查结果报告应当包括下列内容：
（一）对上一年预算执行和落实本级人民代表大会预算决议的情况作出评价；
（二）对本年度预算草案是否符合预算法和本条例的规定，是否可行作出评价；
（三）对本级人民代表大会批准预算草案和预算报告提出建议；
（四）对执行年度预算、改进预算管理、提高预算绩效、加强预算监督等提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_591612901918_17 := review .obligation 4
theorem rule_591612901918_17 (xs : List Item) :
    check_591612901918_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_591612901918_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_591612901918_17 (List.replicate 4 .yes) = .clear := by decide
example : check_591612901918_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_591612901918_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文
第四十五条　省、设区的市人民代表大会有关专门委员会应当结合审计工作报告，向本级人民代表大会常务委员会提出关于本级决算草案的审查结果报告。设区的市未设立有关专门委员会的，由本级人民代表大会常务委员会提出关于本级决算草案的审查结果报告。县、自治县、不设区的市、市辖区人民代表大会常务委员会应当结合审计工作报告，提出关于本级决算草案的审查结果报告。
审查结果报告应当包括下列内容：
（一）对年度预算执行和落实本级人民代表大会预算决议的情况作出评价；
（二）对年度决算草案是否符合预算法的规定作出评价；
（三）对支出决算总量与结构完成情况的合法性、合理性作出评价；
（四）对支出决算的绩效情况和支出政策的实施效果作出评价；
（五）对年度决算和其他财政收支的审计工作情况作出评价；
（六）对本级人民代表大会常务委员会批准决算草案提出建议；
（七）对执行年度预算、改进预决算管理、提高预算绩效、加强预算监督和审计监督以及落实审计查出问题整改等方面提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_591612901918_45 := review .obligation 7
theorem rule_591612901918_45 (xs : List Item) :
    check_591612901918_45 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_591612901918_45 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_591612901918_45 (List.replicate 7 .yes) = .clear := by decide
example : check_591612901918_45 (List.replicate 7 .unknown) = .pending := by decide
example : check_591612901918_45 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第四十七条　食品生产经营者、食用农产品销售者、市场、网络食品交易平台等经营者有下列情形之一的，县级以上人民政府食品安全监督管理部门或者其他有关部门可以对其法定代表人或者主要负责人进行责任约谈：
（一）发生食品安全问题，造成社会关注的；
（二）生产经营过程存在食品安全隐患，未及时采取有效措施消除的；
（三）未及时处理投诉举报的食品安全问题，造成社会影响的；
（四）食品安全监督管理部门或者其他有关部门认为需要采取责任约谈的其他情形。
被约谈者无正当理由拒不参加约谈或者未按照要求落实整改的，食品安全监督管理部门或者其他有关部门应当将其列为重点监督管理对象，增加监督检查频次。
列举情形之一 · 「食品生产经营者、食用农产品销售者、市场、网络食品交易平台等经营者有下列情形之一的，县级以上人民政府食品安全监督管理部门或者其他有关部门可以对其法定代表人或者主要负责人进行责任约谈：」
-/
def check_963e732d8d37_47 := review .alternative 4
theorem rule_963e732d8d37_47 (xs : List Item) :
    check_963e732d8d37_47 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_963e732d8d37_47 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_963e732d8d37_47 (List.replicate 4 .no) = .clear := by decide
example : check_963e732d8d37_47 (List.replicate 4 .unknown) = .pending := by decide
example : check_963e732d8d37_47 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
