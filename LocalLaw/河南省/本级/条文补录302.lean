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

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文
第二条　在本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位、其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像等不同形式的历史记录。
地域和事项 · 「在本省行政区域内从事档案收集、整理、保护、利用、信息化建设及其监督管理活动，适用本条例。」
-/
def domain_072672fd3846_2 : Domain := ⟨"河南省", "", "从事档案收集、整理、保护、利用、信息化建设及其监督管理活动", false⟩
def check_072672fd3846_2 := route domain_072672fd3846_2
theorem rule_072672fd3846_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_072672fd3846_2 p c fact other = .included ↔ territory domain_072672fd3846_2 p c ∧
    fact domain_072672fd3846_2.subject = .yes ∧ (domain_072672fd3846_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_072672fd3846_2 p c fact other
example : check_072672fd3846_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_072672fd3846_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_072672fd3846_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文
第十一条　县级以上档案主管部门主管本行政区域内档案工作，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和方针政策；
（二）制定本行政区域内的档案事业发展规划和档案工作制度规范，并组织实施；
（三）推动档案理论与科学技术研究，健全档案科研成果转化应用机制；
（四）组织开展档案宣传教育、交流培训、人才队伍建设；
（五）组织、指导、推动档案信息化建设；
（六）对有关重大建设项目档案、科学技术研究项目档案进行验收；
（七）对本行政区域内档案馆和机关、团体、企业事业单位以及其他组织的档案工作进行监督、检查和指导，查处档案违法行为；
（八）法律、法规规定的其他职责。
乡镇人民政府、街道办事处应当贯彻执行有关法律、法规、规章和方针政策，建立健全档案工作制度规范；指定人员管理本机关档案，并按照规定向有关档案馆移交档案；监督、指导所属单位以及基层群众性自治组织等的档案工作。
分项义务 · 「县级以上档案主管部门主管本行政区域内档案工作，依法履行下列职责：」
-/
def check_072672fd3846_11 := review .obligation 8
theorem rule_072672fd3846_11 (xs : List Item) :
    check_072672fd3846_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_072672fd3846_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_072672fd3846_11 (List.replicate 8 .yes) = .clear := by decide
example : check_072672fd3846_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_072672fd3846_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文
第二条　本条例适用于本省行政区域内森林火灾的预防和扑救。
地域和事项 · 「本条例适用于本省行政区域内森林火灾的预防和扑救。」
-/
def domain_af5eaa2da33e_2 : Domain := ⟨"河南省", "", "森林火灾的预防和扑救", false⟩
def check_af5eaa2da33e_2 := route domain_af5eaa2da33e_2
theorem rule_af5eaa2da33e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_af5eaa2da33e_2 p c fact other = .included ↔ territory domain_af5eaa2da33e_2 p c ∧
    fact domain_af5eaa2da33e_2.subject = .yes ∧ (domain_af5eaa2da33e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_af5eaa2da33e_2 p c fact other
example : check_af5eaa2da33e_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_af5eaa2da33e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_af5eaa2da33e_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文
第十六条　森林防火规划应当包括下列内容：
（一）森林防火现状分析；
（二）指导思想、基本原则、主要目标及区划布局；
（三）基础设施、物资储备、扑救队伍、宣传教育、预警监测、科技支撑等方面的建设内容与任务；
（四）保障措施。
分项义务 · 「森林防火规划应当包括下列内容：」
-/
def check_af5eaa2da33e_16 := review .obligation 4
theorem rule_af5eaa2da33e_16 (xs : List Item) :
    check_af5eaa2da33e_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_af5eaa2da33e_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_af5eaa2da33e_16 (List.replicate 4 .yes) = .clear := by decide
example : check_af5eaa2da33e_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_af5eaa2da33e_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文
第十八条　森林火灾应急预案应当包括下列内容：
（一）森林火灾应急组织指挥机构及其职责；
（二）森林火灾的预警、监测、信息报告和处理；
（三）森林火灾的应急响应机制和措施；
（四）资金、物资和技术等保障措施；
（五）灾后处置。
分项义务 · 「森林火灾应急预案应当包括下列内容：」
-/
def check_af5eaa2da33e_18 := review .obligation 5
theorem rule_af5eaa2da33e_18 (xs : List Item) :
    check_af5eaa2da33e_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_af5eaa2da33e_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_af5eaa2da33e_18 (List.replicate 5 .yes) = .clear := by decide
example : check_af5eaa2da33e_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_af5eaa2da33e_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文
第二条　本办法适用于本省行政区域内的殡葬活动及其管理。
地域和事项 · 「本办法适用于本省行政区域内的殡葬活动及其管理。」
-/
def domain_64bafba1d763_2 : Domain := ⟨"河南省", "", "的殡葬活动及其管理", false⟩
def check_64bafba1d763_2 := route domain_64bafba1d763_2
theorem rule_64bafba1d763_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64bafba1d763_2 p c fact other = .included ↔ territory domain_64bafba1d763_2 p c ∧
    fact domain_64bafba1d763_2.subject = .yes ∧ (domain_64bafba1d763_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64bafba1d763_2 p c fact other
example : check_64bafba1d763_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_64bafba1d763_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64bafba1d763_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文
第二条　本条例适用于本省行政区域内的公民和机关、团体、企业事业单位及村（居）民委员会。
地域和事项 · 「本条例适用于本省行政区域内的公民和机关、团体、企业事业单位及村（居）民委员会。」
-/
def domain_94404d7f15c9_2 : Domain := ⟨"河南省", "", "的公民和机关、团体、企业事业单位及村（居）民委员会", false⟩
def check_94404d7f15c9_2 := route domain_94404d7f15c9_2
theorem rule_94404d7f15c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94404d7f15c9_2 p c fact other = .included ↔ territory domain_94404d7f15c9_2 p c ∧
    fact domain_94404d7f15c9_2.subject = .yes ∧ (domain_94404d7f15c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94404d7f15c9_2 p c fact other
example : check_94404d7f15c9_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_94404d7f15c9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94404d7f15c9_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第二条　本条例适用于本省行政区域内民用运输机场的规划和建设、净空和电磁环境、安全和运营、服务和保障以及公共秩序和场容环境等管理活动。
地域和事项 · 「本条例适用于本省行政区域内民用运输机场的规划和建设、净空和电磁环境、安全和运营、服务和保障以及公共秩序和场容环境等管理活动。」
-/
def domain_4f52c375c26f_2 : Domain := ⟨"河南省", "", "民用运输机场的规划和建设、净空和电磁环境、安全和运营、服务和保障以及公共秩序和场容环境等管理活动", false⟩
def check_4f52c375c26f_2 := route domain_4f52c375c26f_2
theorem rule_4f52c375c26f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f52c375c26f_2 p c fact other = .included ↔ territory domain_4f52c375c26f_2 p c ∧
    fact domain_4f52c375c26f_2.subject = .yes ∧ (domain_4f52c375c26f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f52c375c26f_2 p c fact other
example : check_4f52c375c26f_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4f52c375c26f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f52c375c26f_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文
第二条　在本省行政区域内从事气候资源保护与开发利用活动的，适用本条例。
本条例所称气候资源，是指气候要素中能被人类生产和生活所利用的太阳光照、热量、降水、云水、风、大气成分等自然物质和能量。
地域和事项 · 「在本省行政区域内从事气候资源保护与开发利用活动的，适用本条例。」
-/
def domain_aa763e748043_2 : Domain := ⟨"河南省", "", "从事气候资源保护与开发利用活动的", false⟩
def check_aa763e748043_2 := route domain_aa763e748043_2
theorem rule_aa763e748043_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa763e748043_2 p c fact other = .included ↔ territory domain_aa763e748043_2 p c ∧
    fact domain_aa763e748043_2.subject = .yes ∧ (domain_aa763e748043_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa763e748043_2 p c fact other
example : check_aa763e748043_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_aa763e748043_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa763e748043_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文
第二条　在本省行政区域内从事气象信息服务及监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事气象信息服务及监督管理活动，适用本条例。」
-/
def domain_f6cfb5b52b2d_2 : Domain := ⟨"河南省", "", "从事气象信息服务及监督管理活动", false⟩
def check_f6cfb5b52b2d_2 := route domain_f6cfb5b52b2d_2
theorem rule_f6cfb5b52b2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6cfb5b52b2d_2 p c fact other = .included ↔ territory domain_f6cfb5b52b2d_2 p c ∧
    fact domain_f6cfb5b52b2d_2.subject = .yes ∧ (domain_f6cfb5b52b2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6cfb5b52b2d_2 p c fact other
example : check_f6cfb5b52b2d_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f6cfb5b52b2d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6cfb5b52b2d_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文
第二条　本省行政区域内水利工程的规划、建设、管理、运行、保护和利用，适用本条例。
本条例所称水利工程，是指防洪、除涝、输（供）水、灌溉、水力发电等工程及其附属设施。
流域管理机构管理的水利工程和城市供排水、污水处理、水土保持、农田水利等工程的建设、管理，依照有关法律、法规规定执行。
地域和事项 · 「本省行政区域内水利工程的规划、建设、管理、运行、保护和利用，适用本条例。」
-/
def domain_f39e607db339_2 : Domain := ⟨"河南省", "", "水利工程的规划、建设、管理、运行、保护和利用", false⟩
def check_f39e607db339_2 := route domain_f39e607db339_2
theorem rule_f39e607db339_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f39e607db339_2 p c fact other = .included ↔ territory domain_f39e607db339_2 p c ∧
    fact domain_f39e607db339_2.subject = .yes ∧ (domain_f39e607db339_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f39e607db339_2 p c fact other
example : check_f39e607db339_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f39e607db339_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f39e607db339_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第二条　本条例适用于本省行政区域内江河、湖泊、水库、运河、渠道、湿地、坑塘、蓄滞洪区等地表水体及地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内江河、湖泊、水库、运河、渠道、湿地、坑塘、蓄滞洪区等地表水体及地下水体的污染防治。」
-/
def domain_59572cad7cb7_2 : Domain := ⟨"河南省", "", "江河、湖泊、水库、运河、渠道、湿地、坑塘、蓄滞洪区等地表水体及地下水体的污染防治", false⟩
def check_59572cad7cb7_2 := route domain_59572cad7cb7_2
theorem rule_59572cad7cb7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59572cad7cb7_2 p c fact other = .included ↔ territory domain_59572cad7cb7_2 p c ∧
    fact domain_59572cad7cb7_2.subject = .yes ∧ (domain_59572cad7cb7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59572cad7cb7_2 p c fact other
example : check_59572cad7cb7_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_59572cad7cb7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59572cad7cb7_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第五十二条　在饮用水水源二级保护区内除本条例第五十一条规定的以外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）设置装卸垃圾、危险化学品、煤炭、矿砂、水泥、粪便、油渍和有毒物品的码头；
（四）经营有污染物排放的餐饮、住宿和娱乐场所；
（五）建设畜禽养殖场。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内除本条例第五十一条规定的以外，还禁止下列行为：」
-/
def check_59572cad7cb7_52 := review .prohibition 5
theorem rule_59572cad7cb7_52 (xs : List Item) :
    check_59572cad7cb7_52 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_59572cad7cb7_52 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_59572cad7cb7_52 (List.replicate 5 .no) = .clear := by decide
example : check_59572cad7cb7_52 (List.replicate 5 .unknown) = .pending := by decide
example : check_59572cad7cb7_52 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第五十三条　在饮用水水源一级保护区内除本条例第五十一条、第五十二条规定的以外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）设置与供水设施和保护水源无关的码头；
（三）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内除本条例第五十一条、第五十二条规定的以外，还禁止下列行为：」
-/
def check_59572cad7cb7_53 := review .prohibition 3
theorem rule_59572cad7cb7_53 (xs : List Item) :
    check_59572cad7cb7_53 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_59572cad7cb7_53 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_59572cad7cb7_53 (List.replicate 3 .no) = .clear := by decide
example : check_59572cad7cb7_53 (List.replicate 3 .unknown) = .pending := by decide
example : check_59572cad7cb7_53 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文
第二条　本条例适用于本省行政区域内货物运输（以下简称货运）车辆超限超载的治理活动。
本条例所称超限，是指货运车辆的车货外廓尺寸、轴荷、总质量超过国家规定的标准或者公路交通标志标明的限载、限高、限宽、限长标准。
本条例所称超载，是指货运车辆载物超过核定载质量。
地域和事项 · 「本条例适用于本省行政区域内货物运输（以下简称货运）车辆超限超载的治理活动。」
-/
def domain_980af972a570_2 : Domain := ⟨"河南省", "", "货物运输（以下简称货运）车辆超限超载的治理活动", false⟩
def check_980af972a570_2 := route domain_980af972a570_2
theorem rule_980af972a570_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_980af972a570_2 p c fact other = .included ↔ territory domain_980af972a570_2 p c ∧
    fact domain_980af972a570_2.subject = .yes ∧ (domain_980af972a570_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_980af972a570_2 p c fact other
example : check_980af972a570_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_980af972a570_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_980af972a570_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文
第七条　从事煤炭、钢材、水泥、砂石等货物装载的集散地以及货运站（场）的经营者（以下统称货运源头单位）应当遵守下列规定：
（一）明确装载、计量、放行等有关从业人员职责，建立并落实责任追究制度；
（二）配置符合国家标准的货运计量和监控设备；
（三）对货运车辆的行驶证、车辆营运证和驾驶人从业资格证等基本信息进行登记；
（四）为货运车辆如实计重、开票、出具装载证明；
（五）建立货运车辆装载登记、统计制度和档案；
（六）接受执法人员的监督检查，如实提供相关资料。
分项义务 · 「从事煤炭、钢材、水泥、砂石等货物装载的集散地以及货运站（场）的经营者（以下统称货运源头单位）应当遵守下列规定：」
-/
def check_980af972a570_7 := review .obligation 6
theorem rule_980af972a570_7 (xs : List Item) :
    check_980af972a570_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_980af972a570_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_980af972a570_7 (List.replicate 6 .yes) = .clear := by decide
example : check_980af972a570_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_980af972a570_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第三十条　有下列情形之一的，法律援助机构应当决定终止法律援助：
（一）受援人以欺骗或者其他不正当手段获得法律援助；
（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据、材料；
（三）受援人利用法律援助从事违法活动；
（四）受援人的经济状况发生变化，不再符合法律援助条件；
（五）案件依法终止审理或者被撤销；
（六）受援人自行委托其他代理人或者辩护人；
（七）受援人有正当理由要求终止法律援助；
（八）依申请提供法律援助的案件，受援人拒绝法律援助机构指派的法律援助人员为其辩护或者代理；
（九）受援人无正当理由拒不签署应当由其本人签字的法律文书和有关材料，导致法律援助事项无法办理，但受援人属于本条例第十五条第一款规定情形的除外；
（十）受援人失踪或者死亡，无法继续为其提供法律援助；
（十一）法律、法规规定应当终止的其他情形。
法律援助机构决定终止法律援助的，应当通知办案机关。除前款第十项规定的情形外，应当将终止法律援助决定书送达受援人。
列举情形之一 · 「有下列情形之一的，法律援助机构应当决定终止法律援助：」
-/
def check_72ee10df47e5_30 := review .alternative 11
theorem rule_72ee10df47e5_30 (xs : List Item) :
    check_72ee10df47e5_30 xs = .matched ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 11 xs
example : check_72ee10df47e5_30 (.yes :: List.replicate 10 .unknown) = .matched := by decide
example : check_72ee10df47e5_30 (List.replicate 11 .no) = .clear := by decide
example : check_72ee10df47e5_30 (List.replicate 11 .unknown) = .pending := by decide
example : check_72ee10df47e5_30 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文
第二条　本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务以及测绘行业的监督管理，适用本条例。
本条例所称测绘，是指对自然地理要素或者地表人工设施的形状、大小、空间位置及其属性等进行测定、采集、表述，以及对获取的数据、信息、成果进行处理和提供的活动；使用智能网联汽车以及其他智能设备对自然地理和地表人工设施的空间坐标、影像、点云及其属性信息进行测定、采集、处理、表述和提供的行为属于测绘活动。
地域和事项 · 「本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务以及测绘行业的监督管理，适用本条例。」
-/
def domain_8d56befcd458_2 : Domain := ⟨"河南省", "", "从事测绘活动、使用测绘成果、提供地理信息服务以及测绘行业的监督管理", false⟩
def check_8d56befcd458_2 := route domain_8d56befcd458_2
theorem rule_8d56befcd458_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d56befcd458_2 p c fact other = .included ↔ territory domain_8d56befcd458_2 p c ∧
    fact domain_8d56befcd458_2.subject = .yes ∧ (domain_8d56befcd458_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d56befcd458_2 p c fact other
example : check_8d56befcd458_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8d56befcd458_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d56befcd458_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第九条　消费者在依法行使权利的同时，应当履行下列义务：
（一）尊重经营者的劳动和合法权益；
（二）挑选商品时应当爱护商品；
（三）遵守营业服务秩序；
（四）投诉、举报应当真实、客观。
分项义务 · 「消费者在依法行使权利的同时，应当履行下列义务：」
-/
def check_c45a9b0f604d_9 := review .obligation 4
theorem rule_c45a9b0f604d_9 (xs : List Item) :
    check_c45a9b0f604d_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c45a9b0f604d_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c45a9b0f604d_9 (List.replicate 4 .yes) = .clear := by decide
example : check_c45a9b0f604d_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_c45a9b0f604d_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文
第二十条　提出机关需要对涉案财物价格认定时，应当向价格认定机构提交价格认定协助书和相关材料，并加盖提出机关印章。价格认定协助书应当包括下列内容：
（一）案件类型和认定要求；
（二）价格认定标的物的名称、种类、品牌、规格、型号、数量、质量、来源、损失范围以及购置、生产、使用时间等基本情况；
（三）价格认定基准日及价格内涵；
（四）提出机关名称、联系地址、联系人和联系方式；
（五）其他需要说明的内容。
分项义务 · 「价格认定协助书应当包括下列内容：」
-/
def check_7a7a9e3bc31f_20 := review .obligation 5
theorem rule_7a7a9e3bc31f_20 (xs : List Item) :
    check_7a7a9e3bc31f_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7a7a9e3bc31f_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7a7a9e3bc31f_20 (List.replicate 5 .yes) = .clear := by decide
example : check_7a7a9e3bc31f_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_7a7a9e3bc31f_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文
第三十七条　有下列情形之一，涉案财物由财政部门按照规定委托有拍卖资格的拍卖人依法拍卖，拍卖收入扣除鉴定、评估、拍卖等费用后及时上缴国库：
（一）司法机关、行政执法机关书面通知当事人领取合法财产，当事人超过一年未领取的；
（二）涉案财物中无主物品，司法机关、行政执法机关公告后超过一年无人认领的；
（三）其他需要拍卖的涉案财物。
上缴国库后有人认领，经查证属实的，应当依法退还。
列举情形之一 · 「有下列情形之一，涉案财物由财政部门按照规定委托有拍卖资格的拍卖人依法拍卖，拍卖收入扣除鉴定、评估、拍卖等费用后及时上缴国库：」
-/
def check_7a7a9e3bc31f_37 := review .alternative 3
theorem rule_7a7a9e3bc31f_37 (xs : List Item) :
    check_7a7a9e3bc31f_37 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_7a7a9e3bc31f_37 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_7a7a9e3bc31f_37 (List.replicate 3 .no) = .clear := by decide
example : check_7a7a9e3bc31f_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_7a7a9e3bc31f_37 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文
第二条　本条例适用于本省行政区域内湿地的保护、利用和监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内湿地的保护、利用和监督管理等活动。」
-/
def domain_759913f3cad4_2 : Domain := ⟨"河南省", "", "湿地的保护、利用和监督管理等活动", false⟩
def check_759913f3cad4_2 := route domain_759913f3cad4_2
theorem rule_759913f3cad4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_759913f3cad4_2 p c fact other = .included ↔ territory domain_759913f3cad4_2 p c ∧
    fact domain_759913f3cad4_2.subject = .yes ∧ (domain_759913f3cad4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_759913f3cad4_2 p c fact other
example : check_759913f3cad4_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_759913f3cad4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_759913f3cad4_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文
第五条　县级以上烟草专卖行政主管部门应当履行下列职责：
（一）宣传、贯彻、实施国家烟草专卖法律、法规；
（二）依法实施烟草专卖行政许可；
（三）依法查处违反烟草专卖法律、法规的案件；
（四）法律、法规规定的其他职责。
县级以上烟草专卖行政主管部门应当利用大数据和人工智能等新技术新装备，提高服务质量，提升监督管理效能。
分项义务 · 「县级以上烟草专卖行政主管部门应当履行下列职责：」
-/
def check_c80d7d012819_5 := review .obligation 4
theorem rule_c80d7d012819_5 (xs : List Item) :
    check_c80d7d012819_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c80d7d012819_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c80d7d012819_5 (List.replicate 4 .yes) = .clear := by decide
example : check_c80d7d012819_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_c80d7d012819_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文
第二条　在本省行政区域内从事煤炭生产、经营和管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事煤炭生产、经营和管理活动，适用本条例。」
-/
def domain_8ea8d7d183af_2 : Domain := ⟨"河南省", "", "从事煤炭生产、经营和管理活动", false⟩
def check_8ea8d7d183af_2 := route domain_8ea8d7d183af_2
theorem rule_8ea8d7d183af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ea8d7d183af_2 p c fact other = .included ↔ territory domain_8ea8d7d183af_2 p c ∧
    fact domain_8ea8d7d183af_2.subject = .yes ∧ (domain_8ea8d7d183af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ea8d7d183af_2 p c fact other
example : check_8ea8d7d183af_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8ea8d7d183af_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ea8d7d183af_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第三十五条　燃气用户以及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合国家质量标准或者不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）改变燃气用途或者转供燃气；
（七）盗用燃气；
（八）在同一房间使用两种以上燃气气源；
（九）加热、摔砸、倒卧、曝晒燃气气瓶或者改换气瓶检验标志、漆色；
（十）倾倒燃气残液或者用气瓶相互倒灌；
（十一）法律、法规规定的其他禁止行为。
燃气经营企业发现用户有前款规定情形的，应当告知用户立即停止违反安全管理的行为，要求用户及时整改。用户拒不整改的，燃气经营企业可以按照供用气合同约定对该用户采取暂时停止供应燃气的措施，并应当报告燃气管理部门；属于其他主管部门职责范围的，由燃气管理部门移送相关主管部门。
用户整改后申请恢复用气的，燃气经营企业应当在四十八小时内对整改情况进行核查，达到整改要求的，应当在二十四小时内恢复供气。
分项禁止 · 「燃气用户以及相关单位和个人不得有下列行为：」
-/
def check_1132a22bf4fd_35 := review .prohibition 11
theorem rule_1132a22bf4fd_35 (xs : List Item) :
    check_1132a22bf4fd_35 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_1132a22bf4fd_35 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_1132a22bf4fd_35 (List.replicate 11 .no) = .clear := by decide
example : check_1132a22bf4fd_35 (List.replicate 11 .unknown) = .pending := by decide
example : check_1132a22bf4fd_35 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第二条　本条例适用于本省行政区域内的物业管理活动。
本条例所称物业，是指已建成投入使用的建筑物及其附属设施设备和相关场地。
本条例所称物业管理，是指业主通过选聘物业服务企业、其他管理人按照合同约定或者业主通过自行管理等方式，对物业管理区域内的建筑物及配套设施设备和相关场地进行维修、养护、管理，维护环境卫生、安全防范和相关秩序的活动。
地域和事项 · 「本条例适用于本省行政区域内的物业管理活动。」
-/
def domain_f97e84ca3def_2 : Domain := ⟨"河南省", "", "的物业管理活动", false⟩
def check_f97e84ca3def_2 := route domain_f97e84ca3def_2
theorem rule_f97e84ca3def_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f97e84ca3def_2 p c fact other = .included ↔ territory domain_f97e84ca3def_2 p c ∧
    fact domain_f97e84ca3def_2.subject = .yes ∧ (domain_f97e84ca3def_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f97e84ca3def_2 p c fact other
example : check_f97e84ca3def_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f97e84ca3def_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f97e84ca3def_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第二条　本省行政区域内从事电信活动或者与电信有关的活动，适用本条例。
本条例所称电信是指利用有线、无线的电磁系统或者光电系统，传送、发射或者接收语音、文字、数据、图像以及其他任何形式信息的活动；包括传统电信和基于互联网的新型信息通信。
电信活动涉及广播电视、网络视听、新闻、出版、教育等网络信息服务的，还应当遵守相关法律、行政法规的规定。
地域和事项 · 「本省行政区域内从事电信活动或者与电信有关的活动，适用本条例。」
-/
def domain_c2668f00ea28_2 : Domain := ⟨"河南省", "", "从事电信活动或者与电信有关的活动", false⟩
def check_c2668f00ea28_2 := route domain_c2668f00ea28_2
theorem rule_c2668f00ea28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2668f00ea28_2 p c fact other = .included ↔ territory domain_c2668f00ea28_2 p c ∧
    fact domain_c2668f00ea28_2.subject = .yes ∧ (domain_c2668f00ea28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2668f00ea28_2 p c fact other
example : check_c2668f00ea28_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c2668f00ea28_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2668f00ea28_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文
第二条　在本省行政区域内从事畜牧业规划与发展、畜禽遗传资源保护与品种选育、养殖与经营、交易与运输、屠宰以及监督管理等活动，适用本条例。
本条例所称畜禽，是指依法列入国家公布的畜禽遗传资源目录的畜禽。
蜂、蚕的资源保护利用和生产经营，适用本条例有关规定。
地域和事项 · 「在本省行政区域内从事畜牧业规划与发展、畜禽遗传资源保护与品种选育、养殖与经营、交易与运输、屠宰以及监督管理等活动，适用本条例。」
-/
def domain_f4d2cdaac189_2 : Domain := ⟨"河南省", "", "从事畜牧业规划与发展、畜禽遗传资源保护与品种选育、养殖与经营、交易与运输、屠宰以及监督管理等活动", false⟩
def check_f4d2cdaac189_2 := route domain_f4d2cdaac189_2
theorem rule_f4d2cdaac189_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f4d2cdaac189_2 p c fact other = .included ↔ territory domain_f4d2cdaac189_2 p c ∧
    fact domain_f4d2cdaac189_2.subject = .yes ∧ (domain_f4d2cdaac189_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f4d2cdaac189_2 p c fact other
example : check_f4d2cdaac189_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f4d2cdaac189_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f4d2cdaac189_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文
第四十一条　运输畜禽产品，除符合动物防疫法律、法规相关规定外，还应当遵守下列规定：
（一）使用专用的运输工具；
（二）牲畜鲜胴体、鲜片肉吊挂运输；
（三）畜禽分割产品使用专用容器或者专用包装；
（四）运输过程温度符合国家有关标准要求。
分项义务 · 「运输畜禽产品，除符合动物防疫法律、法规相关规定外，还应当遵守下列规定：」
-/
def check_f4d2cdaac189_41 := review .obligation 4
theorem rule_f4d2cdaac189_41 (xs : List Item) :
    check_f4d2cdaac189_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f4d2cdaac189_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f4d2cdaac189_41 (List.replicate 4 .yes) = .clear := by decide
example : check_f4d2cdaac189_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_f4d2cdaac189_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文
第四条　矛盾纠纷多元预防化解工作应当遵循下列原则：
（一）不违背法律法规、国家政策；
（二）尊重公序良俗，倡导诚实信用；
（三）尊重当事人依法化解矛盾纠纷的意愿；
（四）源头预防，主动化解；
（五）和解、调解优先；
（六）公平公正，便民高效。
分项义务 · 「矛盾纠纷多元预防化解工作应当遵循下列原则：」
-/
def check_2b4ffb3c0643_4 := review .obligation 6
theorem rule_2b4ffb3c0643_4 (xs : List Item) :
    check_2b4ffb3c0643_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2b4ffb3c0643_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2b4ffb3c0643_4 (List.replicate 6 .yes) = .clear := by decide
example : check_2b4ffb3c0643_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_2b4ffb3c0643_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文
第二条　本省行政区域内社会信用信息的记录、采集、归集、共享、披露、查询和使用，守信激励与失信惩戒，信用主体的权益保护，信用服务行业的规范发展以及信用环境建设等活动，适用本条例。
法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内社会信用信息的记录、采集、归集、共享、披露、查询和使用，守信激励与失信惩戒，信用主体的权益保护，信用服务行业的规范发展以及信用环境建设等活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_d26d6050f7b1_2 : Domain := ⟨"河南省", "", "社会信用信息的记录、采集、归集、共享、披露、查询和使用，守信激励与失信惩戒，信用主体的权益保护，信用服务行业的规范发展以及信用环境建设等活动", true⟩
def check_d26d6050f7b1_2 := route domain_d26d6050f7b1_2
theorem rule_d26d6050f7b1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d26d6050f7b1_2 p c fact other = .included ↔ territory domain_d26d6050f7b1_2 p c ∧
    fact domain_d26d6050f7b1_2.subject = .yes ∧ (domain_d26d6050f7b1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d26d6050f7b1_2 p c fact other
example : check_d26d6050f7b1_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d26d6050f7b1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d26d6050f7b1_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_d26d6050f7b1_2 "河南省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_d26d6050f7b1_2 "河南省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文
第二条　本省行政区域内开展社会科学普及活动，适用本条例。
地域和事项 · 「本省行政区域内开展社会科学普及活动，适用本条例。」
-/
def domain_6dc7fcfb8e83_2 : Domain := ⟨"河南省", "", "开展社会科学普及活动", false⟩
def check_6dc7fcfb8e83_2 := route domain_6dc7fcfb8e83_2
theorem rule_6dc7fcfb8e83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6dc7fcfb8e83_2 p c fact other = .included ↔ territory domain_6dc7fcfb8e83_2 p c ∧
    fact domain_6dc7fcfb8e83_2.subject = .yes ∧ (domain_6dc7fcfb8e83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6dc7fcfb8e83_2 p c fact other
example : check_6dc7fcfb8e83_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_6dc7fcfb8e83_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6dc7fcfb8e83_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文
第二条　本省行政区域内禁止、限制不可降解一次性塑料制品的生产、销售、使用及其相关活动，适用本规定。
地域和事项 · 「本省行政区域内禁止、限制不可降解一次性塑料制品的生产、销售、使用及其相关活动，适用本规定。」
-/
def domain_ac3f254e8c13_2 : Domain := ⟨"河南省", "", "禁止、限制不可降解一次性塑料制品的生产、销售、使用及其相关活动", false⟩
def check_ac3f254e8c13_2 := route domain_ac3f254e8c13_2
theorem rule_ac3f254e8c13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac3f254e8c13_2 p c fact other = .included ↔ territory domain_ac3f254e8c13_2 p c ∧
    fact domain_ac3f254e8c13_2.subject = .yes ∧ (domain_ac3f254e8c13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac3f254e8c13_2 p c fact other
example : check_ac3f254e8c13_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_ac3f254e8c13_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac3f254e8c13_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文
第五条　除教学、科研机构因教学、科研需要外，购置、使用超声诊断仪应当符合下列条件：
(一)取得《医疗机构执业许可证》；
(二)设有避孕和节育的医学检查服务项目或者超声诊断项目；
(三)有具备执业资格的操作诊断人员。
符合前款规定的医疗保健机构，应当在一个月内将购置设备的类型、数量、使用场所报当地县级卫生健康行政部门登记。
分项义务 · 「除教学、科研机构因教学、科研需要外，购置、使用超声诊断仪应当符合下列条件：」
-/
def check_009fc2d4fca4_5 := review .obligation 3
theorem rule_009fc2d4fca4_5 (xs : List Item) :
    check_009fc2d4fca4_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_009fc2d4fca4_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_009fc2d4fca4_5 (List.replicate 3 .yes) = .clear := by decide
example : check_009fc2d4fca4_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_009fc2d4fca4_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第二条　本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务、禁毒工作保障等活动，适用本条例。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务、禁毒工作保障等活动，适用本条例。」
-/
def domain_cfdbd5f9f651_2 : Domain := ⟨"河南省", "", "的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务、禁毒工作保障等活动", false⟩
def check_cfdbd5f9f651_2 := route domain_cfdbd5f9f651_2
theorem rule_cfdbd5f9f651_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cfdbd5f9f651_2 p c fact other = .included ↔ territory domain_cfdbd5f9f651_2 p c ∧
    fact domain_cfdbd5f9f651_2.subject = .yes ∧ (domain_cfdbd5f9f651_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cfdbd5f9f651_2 p c fact other
example : check_cfdbd5f9f651_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_cfdbd5f9f651_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cfdbd5f9f651_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第五条　县级以上人民政府设立禁毒委员会，负责组织、协调、指导本行政区域禁毒工作，履行下列职责：
（一）制定禁毒工作规划、年度计划和工作措施；
（二）组织实施禁毒法律、法规和规章，并对实施情况进行检查；
（三）建立健全毒情监测评估、药物滥用监测预警和毒情通报机制，定期发布毒情形势和变化动态；
（四）建立禁毒协作机制和信息共享制度；
（五）组织开展禁毒工作调查研究，协调解决禁毒工作中的重大问题；
（六）执行上级人民政府和禁毒委员会以及本级人民政府的禁毒工作部署，定期汇报禁毒工作；
（七）建立禁毒工作考评制度，对本级禁毒委员会成员单位和下一级禁毒委员会的禁毒工作情况进行督促检查；
（八）完成上级禁毒委员会和本级人民政府规定的其他禁毒工作。
禁毒委员会办公室承担禁毒委员会的日常工作。
禁毒委员会成员单位应当按照职责分工做好禁毒工作。其他有关部门和单位应当配合做好禁毒相关工作。
分项义务 · 「县级以上人民政府设立禁毒委员会，负责组织、协调、指导本行政区域禁毒工作，履行下列职责：」
-/
def check_cfdbd5f9f651_5 := review .obligation 8
theorem rule_cfdbd5f9f651_5 (xs : List Item) :
    check_cfdbd5f9f651_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_cfdbd5f9f651_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_cfdbd5f9f651_5 (List.replicate 8 .yes) = .clear := by decide
example : check_cfdbd5f9f651_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_cfdbd5f9f651_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文
第二十二条　科普工作者应当履行下列义务：
（一）坚持科学精神，遵守职业道德；
（二）学习现代科学技术知识，提高自身业务水平；
（三）面向公众开展科普活动；
（四）反对和抵制伪科学；
（五）法律、法规规定的其他义务。
分项义务 · 「科普工作者应当履行下列义务：」
-/
def check_0f80bf35f19a_22 := review .obligation 5
theorem rule_0f80bf35f19a_22 (xs : List Item) :
    check_0f80bf35f19a_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0f80bf35f19a_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0f80bf35f19a_22 (List.replicate 5 .yes) = .clear := by decide
example : check_0f80bf35f19a_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_0f80bf35f19a_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文
第十二条　理事会应当履行下列职责：
(一)审议通过河南省科学院章程或者修改章程；
(二)审议批准河南省科学院中长期发展规划、年度工作计划，听取年度工作报告；
(三)审议批准河南省科学院的财务预算方案、决算报告；
(四)筹集河南省科学院运行和科学研究经费；
(五)聘任或者解聘院长；
(六)根据院长提名聘任或者解聘副院长；
(七)法律、法规、规章规定的其他职责。
分项义务 · 「理事会应当履行下列职责：」
-/
def check_beedab703199_12 := review .obligation 7
theorem rule_beedab703199_12 (xs : List Item) :
    check_beedab703199_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_beedab703199_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_beedab703199_12 (List.replicate 7 .yes) = .clear := by decide
example : check_beedab703199_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_beedab703199_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文
第十三条　理事长应当履行下列职责：
（一）召集并主持理事会会议；
（二）负责理事会的全面工作；
（三）法律、法规、规章和河南省科学院章程规定的其他职责。
分项义务 · 「理事长应当履行下列职责：」
-/
def check_beedab703199_13 := review .obligation 3
theorem rule_beedab703199_13 (xs : List Item) :
    check_beedab703199_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_beedab703199_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_beedab703199_13 (List.replicate 3 .yes) = .clear := by decide
example : check_beedab703199_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_beedab703199_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文
第四十一条　各级人民政府、政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关、单位或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：
（一）自行修改统计资料、编造虚假统计数据的；
（二）要求统计机构、统计人员或者其他机构、人员伪造、篡改统计资料的；
（三）明示、暗示下级单位及其人员或者统计调查对象填报虚假统计数据的；
（四）对本地方、本部门、本单位发生的统计数据严重失实情况和严重统计违法行为失察的；
（五）有其他统计造假、弄虚作假行为的。
对依法履行职责或者拒绝、抵制统计违法行为的单位和个人打击报复的，依照前款规定给予处分，予以通报。
列举情形之一 · 「各级人民政府、政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关、单位或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：」
-/
def check_13b32714f667_41 := review .alternative 5
theorem rule_13b32714f667_41 (xs : List Item) :
    check_13b32714f667_41 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_13b32714f667_41 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_13b32714f667_41 (List.replicate 5 .no) = .clear := by decide
example : check_13b32714f667_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_13b32714f667_41 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文
第二条　本省行政区域内从事绿色建筑规划、设计、建设、运行、改造及其监督管理等活动，适用本条例。
本条例所称绿色建筑，是指在全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、适用、高效的使用空间，最大限度地实现人与自然和谐共生的高质量民用建筑。
绿色建筑按照国家标准，由低到高划分为基本级、一星级、二星级、三星级。
地域和事项 · 「本省行政区域内从事绿色建筑规划、设计、建设、运行、改造及其监督管理等活动，适用本条例。」
-/
def domain_9e22f5844bb1_2 : Domain := ⟨"河南省", "", "从事绿色建筑规划、设计、建设、运行、改造及其监督管理等活动", false⟩
def check_9e22f5844bb1_2 := route domain_9e22f5844bb1_2
theorem rule_9e22f5844bb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9e22f5844bb1_2 p c fact other = .included ↔ territory domain_9e22f5844bb1_2 p c ∧
    fact domain_9e22f5844bb1_2.subject = .yes ∧ (domain_9e22f5844bb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9e22f5844bb1_2 p c fact other
example : check_9e22f5844bb1_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_9e22f5844bb1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9e22f5844bb1_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文
第二十九条　绿色建筑的运行应当符合下列要求：
（一）运行管理制度完备；
（二）屋顶、外墙、外门窗等建筑围护结构完好，遮阳等设施设备运行正常；
（三）通风、空调、照明、水、电气等设备系统运行正常；
（四）节电、节水指标符合国家和本省的规定；
（五）室内的温湿度、噪声、空气品质等环境指标达标；
（六）废气、污水、固体废弃物及其他有害物质排放和处置符合国家和本省的规定。
分项义务 · 「绿色建筑的运行应当符合下列要求：」
-/
def check_9e22f5844bb1_29 := review .obligation 6
theorem rule_9e22f5844bb1_29 (xs : List Item) :
    check_9e22f5844bb1_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9e22f5844bb1_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9e22f5844bb1_29 (List.replicate 6 .yes) = .clear := by decide
example : check_9e22f5844bb1_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_9e22f5844bb1_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文
第二条　本省行政区域内老年人权益保障以及相关工作，适用本条例。
本条例所称老年人是指六十周岁以上的公民。
地域和事项 · 「本省行政区域内老年人权益保障以及相关工作，适用本条例。」
-/
def domain_74d5716a033c_2 : Domain := ⟨"河南省", "", "老年人权益保障以及相关工作", false⟩
def check_74d5716a033c_2 := route domain_74d5716a033c_2
theorem rule_74d5716a033c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74d5716a033c_2 p c fact other = .included ↔ territory domain_74d5716a033c_2 p c ∧
    fact domain_74d5716a033c_2.subject = .yes ∧ (domain_74d5716a033c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74d5716a033c_2 p c fact other
example : check_74d5716a033c_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_74d5716a033c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74d5716a033c_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文
第六条　县级以上人民政府负责老龄工作的机构履行下列职责：
（一）宣传、贯彻有关老年人权益保障工作的法律法规和政策；
（二）协调实施老龄事业发展规划和年度计划；
（三）组织、协调、指导、督促有关部门做好老年人权益保障工作；
（四）开展老龄工作调查研究、统计分析，参与制定涉及老年人权益的政策措施；
（五）负责对老年人组织的指导工作。
分项义务 · 「县级以上人民政府负责老龄工作的机构履行下列职责：」
-/
def check_74d5716a033c_6 := review .obligation 5
theorem rule_74d5716a033c_6 (xs : List Item) :
    check_74d5716a033c_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_74d5716a033c_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_74d5716a033c_6 (List.replicate 5 .yes) = .clear := by decide
example : check_74d5716a033c_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_74d5716a033c_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文
第二条　本省行政区域内职业培训及其相关管理活动，适用本条例。
本条例所称职业培训，是指对劳动者开展技术业务知识、实际操作能力和职业素养的教育训练活动，包括就业前培训、在职培训、再就业培训和创业培训等。
地域和事项 · 「本省行政区域内职业培训及其相关管理活动，适用本条例。」
-/
def domain_04015588d653_2 : Domain := ⟨"河南省", "", "职业培训及其相关管理活动", false⟩
def check_04015588d653_2 := route domain_04015588d653_2
theorem rule_04015588d653_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04015588d653_2 p c fact other = .included ↔ territory domain_04015588d653_2 p c ∧
    fact domain_04015588d653_2.subject = .yes ∧ (domain_04015588d653_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04015588d653_2 p c fact other
example : check_04015588d653_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_04015588d653_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04015588d653_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文
第二条　本省行政区域内职业教育及其相关管理活动，适用本条例。
本条例所称职业教育包括职业学校教育和职业培训。
地域和事项 · 「本省行政区域内职业教育及其相关管理活动，适用本条例。」
-/
def domain_c0c90a627d25_2 : Domain := ⟨"河南省", "", "职业教育及其相关管理活动", false⟩
def check_c0c90a627d25_2 := route domain_c0c90a627d25_2
theorem rule_c0c90a627d25_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c0c90a627d25_2 p c fact other = .included ↔ territory domain_c0c90a627d25_2 p c ∧
    fact domain_c0c90a627d25_2.subject = .yes ∧ (domain_c0c90a627d25_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c0c90a627d25_2 p c fact other
example : check_c0c90a627d25_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c0c90a627d25_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c0c90a627d25_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文
第三条　本条例适用于本省行政区域内有职业危害因素作业（以下简称有害作业）的单位（以下简称有害作业单位）和从事有害作业的劳动者。
地域和事项 · 「本条例适用于本省行政区域内有职业危害因素作业（以下简称有害作业）的单位（以下简称有害作业单位）和从事有害作业的劳动者。」
-/
def domain_4b98b7353f48_3 : Domain := ⟨"河南省", "", "有职业危害因素作业（以下简称有害作业）的单位（以下简称有害作业单位）和从事有害作业的劳动者", false⟩
def check_4b98b7353f48_3 := route domain_4b98b7353f48_3
theorem rule_4b98b7353f48_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b98b7353f48_3 p c fact other = .included ↔ territory domain_4b98b7353f48_3 p c ∧
    fact domain_4b98b7353f48_3.subject = .yes ∧ (domain_4b98b7353f48_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b98b7353f48_3 p c fact other
example : check_4b98b7353f48_3 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b98b7353f48_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b98b7353f48_3 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文
第二条　本省行政区域内的节约用水及其监督管理活动，适用本条例。
本条例所称节约用水，是指采取经济、技术、管理等措施，控制用水总量，提高用水效率，降低水资源消耗和损失，集约节约利用水资源的各类活动。
地域和事项 · 「本省行政区域内的节约用水及其监督管理活动，适用本条例。」
-/
def domain_4e4c26197269_2 : Domain := ⟨"河南省", "", "的节约用水及其监督管理活动", false⟩
def check_4e4c26197269_2 := route domain_4e4c26197269_2
theorem rule_4e4c26197269_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e4c26197269_2 p c fact other = .included ↔ territory domain_4e4c26197269_2 p c ∧
    fact domain_4e4c26197269_2.subject = .yes ∧ (domain_4e4c26197269_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e4c26197269_2 p c fact other
example : check_4e4c26197269_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4e4c26197269_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e4c26197269_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文
第二条　本条例适用于本省行政区域内节约能源及其相关的管理、服务等活动。
地域和事项 · 「本条例适用于本省行政区域内节约能源及其相关的管理、服务等活动。」
-/
def domain_2c3736ee30c7_2 : Domain := ⟨"河南省", "", "节约能源及其相关的管理、服务等活动", false⟩
def check_2c3736ee30c7_2 := route domain_2c3736ee30c7_2
theorem rule_2c3736ee30c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c3736ee30c7_2 p c fact other = .included ↔ territory domain_2c3736ee30c7_2 p c ∧
    fact domain_2c3736ee30c7_2.subject = .yes ∧ (domain_2c3736ee30c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c3736ee30c7_2 p c fact other
example : check_2c3736ee30c7_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_2c3736ee30c7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c3736ee30c7_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文
第二条　本省行政区域内行政执法及行政执法监督活动，适用本条例。法律、法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内行政执法及行政执法监督活动，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_65b80b004d44_2 : Domain := ⟨"河南省", "", "行政执法及行政执法监督活动", true⟩
def check_65b80b004d44_2 := route domain_65b80b004d44_2
theorem rule_65b80b004d44_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65b80b004d44_2 p c fact other = .included ↔ territory domain_65b80b004d44_2 p c ∧
    fact domain_65b80b004d44_2.subject = .yes ∧ (domain_65b80b004d44_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65b80b004d44_2 p c fact other
example : check_65b80b004d44_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_65b80b004d44_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65b80b004d44_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_65b80b004d44_2 "河南省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_65b80b004d44_2 "河南省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文
第十七条　有下列情形之一的，行政执法机关可以书面请求相关行政执法机关协助：
（一）独立行使行政执法权不能实现行政管理目的的；
（二）不能通过自行调查取得所需资料的；
（三）所需要的文书、资料、信息为其他行政执法机关所掌握，自行收集难以取得的；
（四）可以请求行政执法协助的其他情形。
被请求协助的行政执法机关应当履行协助义务，不得推诿或者拒绝。不能提供协助的，应当以书面形式及时告知请求机关并说明理由。
列举情形之一 · 「有下列情形之一的，行政执法机关可以书面请求相关行政执法机关协助：」
-/
def check_65b80b004d44_17 := review .alternative 4
theorem rule_65b80b004d44_17 (xs : List Item) :
    check_65b80b004d44_17 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_65b80b004d44_17 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_65b80b004d44_17 (List.replicate 4 .no) = .clear := by decide
example : check_65b80b004d44_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_65b80b004d44_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文
第二十七条　具有下列情形之一的，行政执法机关在作出行政执法决定之前应当举行听证：
（一）法律、法规、规章规定应当举行听证的；
（二）行政执法机关依法告知听证权利后，当事人、利害关系人申请听证的；
（三）行政执法机关认为有必要听证的其他情形。
当事人、利害关系人不承担行政执法机关组织听证的费用。
列举情形之一 · 「具有下列情形之一的，行政执法机关在作出行政执法决定之前应当举行听证：」
-/
def check_65b80b004d44_27 := review .alternative 3
theorem rule_65b80b004d44_27 (xs : List Item) :
    check_65b80b004d44_27 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_65b80b004d44_27 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_65b80b004d44_27 (List.replicate 3 .no) = .clear := by decide
example : check_65b80b004d44_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_65b80b004d44_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文
第四条　人大街道工委履行下列职责：
（一）宣传贯彻宪法、法律、法规和县级以上人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内的各级人大代表，听取并反映代表的建议、批评和意见，为代表出席人民代表大会会议、参加闭会期间履职活动提供服务保障，帮助解决代表执行职务中遇到的困难和问题；
（三）组织街道辖区内的各级人大代表联系选民和群众，听取并反映选民和群众的建议、批评和意见，并督促有关单位办理；
（四）加强街道辖区内代表联络站、基层联系点、全过程人民民主基层示范点等工作平台规范化建设；
（五）组织成立街道居民议事组织，组织召开街道居民议事会议，组织街道居民议事会议代表开展活动；
（六）依法应当履行的其他职责。
分项义务 · 「人大街道工委履行下列职责：」
-/
def check_b24ce65ddeb5_4 := review .obligation 6
theorem rule_b24ce65ddeb5_4 (xs : List Item) :
    check_b24ce65ddeb5_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b24ce65ddeb5_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b24ce65ddeb5_4 (List.replicate 6 .yes) = .clear := by decide
example : check_b24ce65ddeb5_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_b24ce65ddeb5_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文
第十九条　辅警应当履行下列义务：
（一）依法履行工作职责；
（二）服从公安机关管理和人民警察指挥；
（三）严格规范公正文明履职，自觉接受监督；
（四）遵守公安机关制度和工作纪律；
（五）保守国家秘密和警务工作秘密；
（六）法律、法规规定和劳动合同约定的其他义务。
分项义务 · 「辅警应当履行下列义务：」
-/
def check_7a31d4aad759_19 := review .obligation 6
theorem rule_7a31d4aad759_19 (xs : List Item) :
    check_7a31d4aad759_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7a31d4aad759_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7a31d4aad759_19 (List.replicate 6 .yes) = .clear := by decide
example : check_7a31d4aad759_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_7a31d4aad759_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文
第三十二条　辅警有下列情形之一的，公安机关可以解除劳动合同：
（一）在试用期间被证明不符合录用条件的；
（二）患病或者非因工负伤，在规定的医疗期满后不能从事原工作，也不能从事由用人单位另行安排的工作的；
（三）经培训或者调整工作岗位后不能胜任工作的；
（四）严重违反公安机关纪律要求或者相关制度的；
（五）失职、渎职、滥用职权的；
（六）被依法追究刑事责任的；
（七）法律、法规规定可以解除劳动合同的其他情形。
劳动合同的终止，应当按照劳动合同法律、法规的规定执行。
列举情形之一 · 「辅警有下列情形之一的，公安机关可以解除劳动合同：」
-/
def check_7a31d4aad759_32 := review .alternative 7
theorem rule_7a31d4aad759_32 (xs : List Item) :
    check_7a31d4aad759_32 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_7a31d4aad759_32 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_7a31d4aad759_32 (List.replicate 7 .no) = .clear := by decide
example : check_7a31d4aad759_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_7a31d4aad759_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第七条　机关、企业事业单位、社会团体以及其他组织，应当遵守下列规定：
（一）建立、健全内部交通安全制度，教育本单位人员遵守道路交通安全法律、法规；
（二）做好机动车维护保养和安全检查工作，及时消除隐患，保持车辆安全技术状况良好；
（三）聘用机动车驾驶人的，应当核实并登记其驾驶证和身份证件。
专业运输单位的法定代表人负责本单位的交通安全工作。专业运输单位应当建立本单位交通安全工作机构，配备交通安全专职人员；录用驾驶人员驾驶营运车辆的，应当对其进行资格审查和专门的道路交通安全培训，建立安全行驶档案，并向当地公安机关交通管理部门登记备案。
分项义务 · 「机关、企业事业单位、社会团体以及其他组织，应当遵守下列规定：」
-/
def check_3964195a0ce9_7 := review .obligation 3
theorem rule_3964195a0ce9_7 (xs : List Item) :
    check_3964195a0ce9_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3964195a0ce9_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3964195a0ce9_7 (List.replicate 3 .yes) = .clear := by decide
example : check_3964195a0ce9_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_3964195a0ce9_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第三十一条　在道路上驾驶试验车应当遵守下列规定：
（一）驾驶人取得准驾车型机动车驾驶证一年以上；
（二）按照公安机关交通管理部门指定的时间、路线试车；
（三）不得搭乘与试车无关的人员；
（四）不得进行制动测试。
分项义务 · 「在道路上驾驶试验车应当遵守下列规定：」
-/
def check_3964195a0ce9_31 := review .obligation 4
theorem rule_3964195a0ce9_31 (xs : List Item) :
    check_3964195a0ce9_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3964195a0ce9_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3964195a0ce9_31 (List.replicate 4 .yes) = .clear := by decide
example : check_3964195a0ce9_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_3964195a0ce9_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十一条　非机动车驾驶人违反道路交通安全法律、法规关于道路通行规定的，处警告或者二十元罚款。有下列情形之一的，处五十元罚款：
（一）进入高速公路、城市快速路或者其他封闭的机动车专用道的；
（二）醉酒驾车的；
（三）驾驶时牵引、攀扶车辆或者被其他车辆牵引的；
（四）驾驶残疾人机动轮椅车超过规定速度行驶的；
（五）自行车、三轮车加装动力装置的；
（六）驾驶不符合国家安全技术标准具有助力装置的非机动车上道路行驶的。
对醉酒驾驶非机动车的，可以约束至酒醒；对自行车、三轮车加装动力装置的，除给予罚款处罚外，还应当责令其拆除加装的动力装置并予以收缴。
列举情形之一 · 「有下列情形之一的，处五十元罚款：」
-/
def check_3964195a0ce9_51 := review .alternative 6
theorem rule_3964195a0ce9_51 (xs : List Item) :
    check_3964195a0ce9_51 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_3964195a0ce9_51 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_3964195a0ce9_51 (List.replicate 6 .no) = .clear := by decide
example : check_3964195a0ce9_51 (List.replicate 6 .unknown) = .pending := by decide
example : check_3964195a0ce9_51 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第二条　在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输监督管理活动，适用本条例。
本条例所称道路运输经营包括道路旅客运输经营、出租车客运经营和道路货物运输经营。
本条例所称道路运输相关业务包括道路运输站（场）经营、机动车维修经营和机动车驾驶员培训等。
地域和事项 · 「在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输监督管理活动，适用本条例。」
-/
def domain_aaf8dcfed04b_2 : Domain := ⟨"河南省", "", "从事道路运输经营、道路运输相关业务和道路运输监督管理活动", false⟩
def check_aaf8dcfed04b_2 := route domain_aaf8dcfed04b_2
theorem rule_aaf8dcfed04b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aaf8dcfed04b_2 p c fact other = .included ↔ territory domain_aaf8dcfed04b_2 p c ∧
    fact domain_aaf8dcfed04b_2.subject = .yes ∧ (domain_aaf8dcfed04b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aaf8dcfed04b_2 p c fact other
example : check_aaf8dcfed04b_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_aaf8dcfed04b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aaf8dcfed04b_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第四十一条　机动车维修经营者应当遵守下列规定：
（一）在经营场所醒目位置悬挂机动车维修标志牌，公布维修工时定额、机动车维修质量保证期、收费项目、收费标准以及行业投诉举报电话等；
（二）按照国家有关技术规范，采用节能环保方式维修机动车，保证维修质量，落实国家规定的质量保证期制度；
（三）向托修方交付符合国家以及行业标准的维修结算清单，工时费、材料费分项计算，不得虚报作业项目；
（四）不得承修已经报废的车辆，不得擅自改装车辆；对车辆进行整车修理、总成修理、二级维护的，作业完成后应当对车辆进行维修质量竣工检验检测，检验合格的，应当签发机动车维修合格证；
（五）不得使用假冒伪劣配件维修车辆，建立配件采购登记制度，查验产品合格证等相关凭证，登记配件名称、规格型号、购买日期以及供应商名称等信息，并按照不低于质保期限留存配件来源凭证；
（六）建立机动车维修档案，实行档案电子化管理，按照规定如实填报，并及时将承修机动车的维修电子数据记录上传至省综合交通运输管理服务平台。
分项义务 · 「机动车维修经营者应当遵守下列规定：」
-/
def check_aaf8dcfed04b_41 := review .obligation 6
theorem rule_aaf8dcfed04b_41 (xs : List Item) :
    check_aaf8dcfed04b_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aaf8dcfed04b_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aaf8dcfed04b_41 (List.replicate 6 .yes) = .clear := by decide
example : check_aaf8dcfed04b_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_aaf8dcfed04b_41 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第二条　本省行政区域内邮政业的规划、建设、服务、安全以及监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内邮政业的规划、建设、服务、安全以及监督管理等活动，适用本条例。」
-/
def domain_4bce119aadf3_2 : Domain := ⟨"河南省", "", "邮政业的规划、建设、服务、安全以及监督管理等活动", false⟩
def check_4bce119aadf3_2 := route domain_4bce119aadf3_2
theorem rule_4bce119aadf3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4bce119aadf3_2 p c fact other = .included ↔ territory domain_4bce119aadf3_2 p c ∧
    fact domain_4bce119aadf3_2.subject = .yes ∧ (domain_4bce119aadf3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4bce119aadf3_2 p c fact other
example : check_4bce119aadf3_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4bce119aadf3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4bce119aadf3_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文
第二条　在本省行政区域内从事防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。」
-/
def domain_8ce0bf711ffe_2 : Domain := ⟨"河南省", "", "从事防震减灾规划、地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动", false⟩
def check_8ce0bf711ffe_2 := route domain_8ce0bf711ffe_2
theorem rule_8ce0bf711ffe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ce0bf711ffe_2 p c fact other = .included ↔ territory domain_8ce0bf711ffe_2 p c ∧
    fact domain_8ce0bf711ffe_2.subject = .yes ∧ (domain_8ce0bf711ffe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ce0bf711ffe_2 p c fact other
example : check_8ce0bf711ffe_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8ce0bf711ffe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ce0bf711ffe_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文
第二十七条　新建、扩建、改建建设工程应当达到抗震设防要求。抗震设防要求的确定应当遵守下列规定：
（一）一般建设工程按照地震动参数区划图或者地震小区划结果确定抗震设防要求；
（二）重大建设工程、可能产生严重次生灾害的建设工程应当按照国务院和省人民政府有关规定进行地震安全性评价，并根据经审定的地震安全性评价报告确定抗震设防要求；
（三）位于地震动参数区划分界线两侧各四公里区域和地震研究程度、资料详细程度较差地区的建设工程，应当进行地震动参数复核，并根据地震动参数复核结果确定抗震设防要求；
（四）学校、幼儿园、医院等人员密集场所的建设工程，应当按照高于当地房屋建筑的抗震设防要求进行设计和施工。
地震重点监视防御区的农村住宅建设，应当符合国家和省规定的建筑抗震设防技术标准。
分项义务 · 「抗震设防要求的确定应当遵守下列规定：」
-/
def check_8ce0bf711ffe_27 := review .obligation 4
theorem rule_8ce0bf711ffe_27 (xs : List Item) :
    check_8ce0bf711ffe_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8ce0bf711ffe_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8ce0bf711ffe_27 (List.replicate 4 .yes) = .clear := by decide
example : check_8ce0bf711ffe_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_8ce0bf711ffe_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文
第二条　本省行政区域内露天矿山综合治理和生态修复活动，适用本条例。
本条例所称露天矿山，包括在建、已建露天矿山，以及有责任主体废弃露天矿山和历史遗留露天矿山。
本条例所称历史遗留露天矿山，是指露天矿山生态修复责任主体灭失或者因政策关闭且已经废弃的露天矿山区域。
地域和事项 · 「本省行政区域内露天矿山综合治理和生态修复活动，适用本条例。」
-/
def domain_b8bf1e4c36dc_2 : Domain := ⟨"河南省", "", "露天矿山综合治理和生态修复活动", false⟩
def check_b8bf1e4c36dc_2 := route domain_b8bf1e4c36dc_2
theorem rule_b8bf1e4c36dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8bf1e4c36dc_2 p c fact other = .included ↔ territory domain_b8bf1e4c36dc_2 p c ∧
    fact domain_b8bf1e4c36dc_2.subject = .yes ∧ (domain_b8bf1e4c36dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8bf1e4c36dc_2 p c fact other
example : check_b8bf1e4c36dc_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_b8bf1e4c36dc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8bf1e4c36dc_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第二十六条　非物质文化遗产代表性项目的保护单位应当履行下列义务：
（一）按照项目保护规划制定保护计划并组织实施；
（二）收集该项目的实物、资料，并登记、整理、建档；
（三）保护与该项目相关的文化场所；
（四）开展该项目的展示、展演活动；
（五）为该项目传承及相关活动提供必要条件；
（六）按照规定使用项目保护经费；
（七）定期报告项目保护情况。
分项义务 · 「非物质文化遗产代表性项目的保护单位应当履行下列义务：」
-/
def check_29e69fa4323d_26 := review .obligation 7
theorem rule_29e69fa4323d_26 (xs : List Item) :
    check_29e69fa4323d_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_29e69fa4323d_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_29e69fa4323d_26 (List.replicate 7 .yes) = .clear := by decide
example : check_29e69fa4323d_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_29e69fa4323d_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第三十三条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关实物、资料；
（三）配合县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传。
非物质文化遗产代表性项目的代表性传承人无正当理由不履行前款规定义务的，文化主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人；丧失传承能力的，文化主管部门可以增补该项目的代表性传承人。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_29e69fa4323d_33 := review .obligation 4
theorem rule_29e69fa4323d_33 (xs : List Item) :
    check_29e69fa4323d_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_29e69fa4323d_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_29e69fa4323d_33 (List.replicate 4 .yes) = .clear := by decide
example : check_29e69fa4323d_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_29e69fa4323d_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文
第二十三条　不可移动革命文物保护管理责任人应当履行下列责任：
（一）组织开展日常巡查，检查革命文物本体的安全状况，排查安全隐患，有必要的，应当开展持续的技术监测；
（二）做好革命文物本体的日常保养、维护；
（三）对保护标志进行维护；
（四）定期更新记录档案，实施动态管理；
（五）根据需要组织开展或者配合有关部门开展革命文物修缮、环境整治、陈列展示等项目；
（六）对外开放的，组织做好参观管理；
（七）发现重大险情或者隐患，应当立即采取保护措施，并向所在地文物行政部门报告；
（八）法律、法规规定的其他保护职责。
县级以上人民政府文物行政部门应当对保护管理责任人开展革命文物保护工作给予指导和支持。
县级以上人民政府可以设立公益性岗位，负责不可移动革命文物的巡查看护。
分项义务 · 「不可移动革命文物保护管理责任人应当履行下列责任：」
-/
def check_79fafb9e3bc0_23 := review .obligation 8
theorem rule_79fafb9e3bc0_23 (xs : List Item) :
    check_79fafb9e3bc0_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_79fafb9e3bc0_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_79fafb9e3bc0_23 (List.replicate 8 .yes) = .clear := by decide
example : check_79fafb9e3bc0_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_79fafb9e3bc0_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文
第二条　本省行政区域内促进革命老区振兴发展的相关活动，适用本条例。
本条例所称革命老区，是指土地革命战争和抗日战争时期，在中国共产党领导下创建的革命根据地。具体名录以省人民政府根据国家有关规定和我省革命老区的实际情况确定并公布的为准。
本条例所称重点革命老区，是指纳入国家革命老区规划范围内的大别山革命老区、太行革命老区。
地域和事项 · 「本省行政区域内促进革命老区振兴发展的相关活动，适用本条例。」
-/
def domain_55b46a71c163_2 : Domain := ⟨"河南省", "", "促进革命老区振兴发展的相关活动", false⟩
def check_55b46a71c163_2 := route domain_55b46a71c163_2
theorem rule_55b46a71c163_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_55b46a71c163_2 p c fact other = .included ↔ territory domain_55b46a71c163_2 p c ∧
    fact domain_55b46a71c163_2.subject = .yes ∧ (domain_55b46a71c163_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_55b46a71c163_2 p c fact other
example : check_55b46a71c163_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_55b46a71c163_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_55b46a71c163_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第二条　本省行政区域内食品小作坊、小经营店和小摊点的生产经营活动，以及对其实施监督管理，适用本条例。
地域和事项 · 「本省行政区域内食品小作坊、小经营店和小摊点的生产经营活动，以及对其实施监督管理，适用本条例。」
-/
def domain_a3d89c95c867_2 : Domain := ⟨"河南省", "", "食品小作坊、小经营店和小摊点的生产经营活动，以及对其实施监督管理", false⟩
def check_a3d89c95c867_2 := route domain_a3d89c95c867_2
theorem rule_a3d89c95c867_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3d89c95c867_2 p c fact other = .included ↔ territory domain_a3d89c95c867_2 p c ∧
    fact domain_a3d89c95c867_2.subject = .yes ∧ (domain_a3d89c95c867_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3d89c95c867_2 p c fact other
example : check_a3d89c95c867_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_a3d89c95c867_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3d89c95c867_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第七条　县级以上人民政府食品安全委员会履行下列职责：
（一）分析小作坊、小经营店和小摊点食品安全形势，研究部署、统筹指导小作坊、小经营店和小摊点食品安全工作；
（二）提出小作坊、小经营店和小摊点食品安全监督管理的政策措施；
（三）督促落实小作坊、小经营店和小摊点食品安全监督管理责任。
分项义务 · 「县级以上人民政府食品安全委员会履行下列职责：」
-/
def check_a3d89c95c867_7 := review .obligation 3
theorem rule_a3d89c95c867_7 (xs : List Item) :
    check_a3d89c95c867_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a3d89c95c867_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a3d89c95c867_7 (List.replicate 3 .yes) = .clear := by decide
example : check_a3d89c95c867_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_a3d89c95c867_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第十二条　小作坊、小经营店和小摊点的食品生产经营活动应当符合下列要求：
（一）保持环境卫生整洁，并与有毒、有害场所以及旱厕、化粪池、污水池、暴露垃圾场(站)等污染源保持安全、无害距离；
（二）有相应的防蝇、防鼠、防虫、防雨、防尘设备；
（三）待加工食品与直接入口食品、原料与成品分开存放，避免食品接触有毒物、不洁物；
（四）食品原料符合食品安全标准；
（五）食品使用无毒、无害、清洁的包装材料；
（六）餐具、饮具和盛放直接入口食品的容器，使用前洗净、消毒，炊具、用具用后洗净，保持清洁；
（七）贮存、运输和装卸食品的容器、工具和设备安全、无害、保持清洁，符合食品安全所需的温度、湿度等要求，并不得将食品与有毒、有害物品一同贮存、运输；
（八）从业人员保持个人卫生，穿戴清洁的工作衣、帽等，从事接触直接入口食品工作的人员每年进行健康检查，取得有效健康证明后方可上岗工作；
（九）销售无包装的直接入口食品，使用无毒、清洁的容器、售货工具和设备；
（十）食品生产经营场所与个人生活场所严格分开，食品用具、容器、设备与个人生活用品严格分开；
（十一）用水符合国家规定的生活饮用水卫生标准；
（十二）依照食品安全标准的要求使用食品添加剂；
（十三）使用的洗涤剂、消毒剂对人体安全、无害，杀虫剂、灭鼠剂等妥善保管，不得在食品生产经营现场存放；
（十四）法律、法规规定的其他要求。
分项义务 · 「小作坊、小经营店和小摊点的食品生产经营活动应当符合下列要求：」
-/
def check_a3d89c95c867_12 := review .obligation 14
theorem rule_a3d89c95c867_12 (xs : List Item) :
    check_a3d89c95c867_12 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_a3d89c95c867_12 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_a3d89c95c867_12 (List.replicate 14 .yes) = .clear := by decide
example : check_a3d89c95c867_12 (List.replicate 14 .unknown) = .pending := by decide
example : check_a3d89c95c867_12 (List.replicate 13 .no) = .wrongCount := by decide

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文
第二条　本规定适用于本省行政区域内餐饮服务从业人员及餐饮服务提供者。
本规定所称餐饮服务从业人员是指从事加工、制作、传菜、配送、外卖餐饮食品以及点餐、收银、卫生保洁等工作的餐饮服务从业人员。
本规定所称餐饮服务提供者，是指酒店、饭店、餐馆、茶艺馆、咖啡厅、酒吧以及有固定餐饮摊点的餐饮服务经营者、食品经营者。
机关、学校、医院、企业、托幼养老机构等单位食堂以及中央厨房和集体用餐配送单位适用本规定。
地域和事项 · 「本规定适用于本省行政区域内餐饮服务从业人员及餐饮服务提供者。」
-/
def domain_ff0cf9089b30_2 : Domain := ⟨"河南省", "", "餐饮服务从业人员及餐饮服务提供者", false⟩
def check_ff0cf9089b30_2 := route domain_ff0cf9089b30_2
theorem rule_ff0cf9089b30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff0cf9089b30_2 p c fact other = .included ↔ territory domain_ff0cf9089b30_2 p c ∧
    fact domain_ff0cf9089b30_2.subject = .yes ∧ (domain_ff0cf9089b30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff0cf9089b30_2 p c fact other
example : check_ff0cf9089b30_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_ff0cf9089b30_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff0cf9089b30_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文
第三条　本条例适用于本省行政区域内高标准粮田的规划、建设、管理和保护活动。
地域和事项 · 「本条例适用于本省行政区域内高标准粮田的规划、建设、管理和保护活动。」
-/
def domain_5a858afb2679_3 : Domain := ⟨"河南省", "", "高标准粮田的规划、建设、管理和保护活动", false⟩
def check_5a858afb2679_3 := route domain_5a858afb2679_3
theorem rule_5a858afb2679_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5a858afb2679_3 p c fact other = .included ↔ territory domain_5a858afb2679_3 p c ∧
    fact domain_5a858afb2679_3.subject = .yes ∧ (domain_5a858afb2679_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_5a858afb2679_3 p c fact other
example : check_5a858afb2679_3 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5a858afb2679_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5a858afb2679_3 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文
第二十七条　县级以上人民政府应当与下一级人民政府签订高标准粮田保护责任书；乡（镇）人民政府应当与农村集体经济组织或者村民委员会签订高标准粮田保护责任书。高标准粮田保护责任书应当包括下列内容：
（一）范围、面积、地块、用途；
（二）地力等级；
（三）管护责任；
（四）保护措施；
（五）权利与义务；
（六）奖励与处罚。
分项义务 · 「高标准粮田保护责任书应当包括下列内容：」
-/
def check_5a858afb2679_27 := review .obligation 6
theorem rule_5a858afb2679_27 (xs : List Item) :
    check_5a858afb2679_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5a858afb2679_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5a858afb2679_27 (List.replicate 6 .yes) = .clear := by decide
example : check_5a858afb2679_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_5a858afb2679_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文
第二条　本省行政区域内高速公路的规划、建设、养护、服务、经营、使用和管理等活动，适用本条例。
地域和事项 · 「本省行政区域内高速公路的规划、建设、养护、服务、经营、使用和管理等活动，适用本条例。」
-/
def domain_36a9e4726305_2 : Domain := ⟨"河南省", "", "高速公路的规划、建设、养护、服务、经营、使用和管理等活动", false⟩
def check_36a9e4726305_2 := route domain_36a9e4726305_2
theorem rule_36a9e4726305_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36a9e4726305_2 p c fact other = .included ↔ territory domain_36a9e4726305_2 p c ∧
    fact domain_36a9e4726305_2.subject = .yes ∧ (domain_36a9e4726305_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36a9e4726305_2 p c fact other
example : check_36a9e4726305_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_36a9e4726305_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36a9e4726305_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文
第二条　本条例适用于本省行政区域内黄河工程的管理和保护。
本条例所称黄河工程，是指黄河的大堤（包括沁河堤、太行堤、北金堤、贯孟堤、温孟滩移民安置防护堤、旧堤、旧坝等）、险工、涵闸、分洪、滞洪、河道控导、护滩等工程，以及各种工程标志标牌，交通、电力、通信、管护、观测、防护林等设施。
地域和事项 · 「本条例适用于本省行政区域内黄河工程的管理和保护。」
-/
def domain_c05832e41427_2 : Domain := ⟨"河南省", "", "黄河工程的管理和保护", false⟩
def check_c05832e41427_2 := route domain_c05832e41427_2
theorem rule_c05832e41427_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c05832e41427_2 p c fact other = .included ↔ territory domain_c05832e41427_2 p c ∧
    fact domain_c05832e41427_2.subject = .yes ∧ (domain_c05832e41427_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c05832e41427_2 p c fact other
example : check_c05832e41427_2 "河南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c05832e41427_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c05832e41427_2 "河南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
