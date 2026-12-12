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

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文
第十六条　南京红十字血液中心（以下称血站）是依法设立的公益性机构，履行下列职责：
（一）采集、检测血液和制备血液产品；
（二）负责医疗临床用血业务指导；
（三）提供血型鉴定、疑难配型、团体献血预约等服务；
（四）受理献血服务和血液质量举报投诉；
（五）法律、法规规定的其他职责。
分项义务 · 「南京红十字血液中心（以下称血站）是依法设立的公益性机构，履行下列职责：」
-/
def check_64ce80d6b047_16 := review .obligation 5
theorem rule_64ce80d6b047_16 (xs : List Item) :
    check_64ce80d6b047_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_64ce80d6b047_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_64ce80d6b047_16 (List.replicate 5 .yes) = .clear := by decide
example : check_64ce80d6b047_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_64ce80d6b047_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文
第二十五条　市园林行政主管部门应当履行下列职责：
（一）编制玄武湖公园保护和发展规划；
（二）参与编制景区详细规划、制定景区设计；
（三）承担景区保护和管理协调机制的日常工作；
（四）监督检查景区内公园园景园容养护和管理工作；
（五）组织审核景区设置旅游服务设施的方案；
（六）指导景区内园林绿化、专类园建设、游览服务等；
（七）法律、法规规定的其他职责。
分项义务 · 「市园林行政主管部门应当履行下列职责：」
-/
def check_9cf3b30dee67_25 := review .obligation 7
theorem rule_9cf3b30dee67_25 (xs : List Item) :
    check_9cf3b30dee67_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9cf3b30dee67_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9cf3b30dee67_25 (List.replicate 7 .yes) = .clear := by decide
example : check_9cf3b30dee67_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_9cf3b30dee67_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文
第二十七条　玄武湖管理机构应当履行下列职责：
（一）实施玄武湖公园基础设施建设和维护计划；
（二）保护和管理玄武湖公园内景区资源和公共基础设施；
（三）完善游览休闲的设施和功能；
（四）依法审核有关建设项目和举办活动的申请；
（五）建立监督管理制度，维护公园秩序；
（六）受理投诉举报，依法实施行政处罚；
（七）法律、法规规定的其他职责。
分项义务 · 「玄武湖管理机构应当履行下列职责：」
-/
def check_9cf3b30dee67_27 := review .obligation 7
theorem rule_9cf3b30dee67_27 (xs : List Item) :
    check_9cf3b30dee67_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9cf3b30dee67_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9cf3b30dee67_27 (List.replicate 7 .yes) = .clear := by decide
example : check_9cf3b30dee67_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_9cf3b30dee67_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文
第二条　本市行政区域内生活垃圾的源头减量，分类投放、收集、运输、处置，资源化利用及监督管理等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的源头减量，分类投放、收集、运输、处置，资源化利用及监督管理等活动，适用本条例。」
-/
def domain_ed9d801dc2e4_2 : Domain := ⟨"江苏省", "南京市", "生活垃圾的源头减量，分类投放、收集、运输、处置，资源化利用及监督管理等活动", false⟩
def check_ed9d801dc2e4_2 := route domain_ed9d801dc2e4_2
theorem rule_ed9d801dc2e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed9d801dc2e4_2 p c fact other = .included ↔ territory domain_ed9d801dc2e4_2 p c ∧
    fact domain_ed9d801dc2e4_2.subject = .yes ∧ (domain_ed9d801dc2e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed9d801dc2e4_2 p c fact other
example : check_ed9d801dc2e4_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_ed9d801dc2e4_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed9d801dc2e4_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第二条　本市行政区域内电梯的选型配置、制造安装、改造修理、销售经营、使用管理、维护保养、检验检测、监督管理和应急处置等活动，适用本条例。
本条例所称电梯，是指按照国务院批准的特种设备目录确定的电梯，包括载人（货）电梯、自动扶梯、自动人行道等。
地域和事项 · 「本市行政区域内电梯的选型配置、制造安装、改造修理、销售经营、使用管理、维护保养、检验检测、监督管理和应急处置等活动，适用本条例。」
-/
def domain_f55a0c3ff2b0_2 : Domain := ⟨"江苏省", "南京市", "电梯的选型配置、制造安装、改造修理、销售经营、使用管理、维护保养、检验检测、监督管理和应急处置等活动", false⟩
def check_f55a0c3ff2b0_2 := route domain_f55a0c3ff2b0_2
theorem rule_f55a0c3ff2b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f55a0c3ff2b0_2 p c fact other = .included ↔ territory domain_f55a0c3ff2b0_2 p c ∧
    fact domain_f55a0c3ff2b0_2.subject = .yes ∧ (domain_f55a0c3ff2b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f55a0c3ff2b0_2 p c fact other
example : check_f55a0c3ff2b0_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_f55a0c3ff2b0_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f55a0c3ff2b0_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第三十二条　乘客应当文明有序乘用电梯，按照安全注意事项和警示标志正确使用电梯，不得有下列行为：
（一）携带易燃、易爆或者具有腐蚀性的危险品；
（二）在电梯中蹦跳、嬉戏、打闹；
（三）超过额定载荷使用电梯；
（四）倚靠层门、轿门，在层门、轿门之间逗留或者长时间阻碍电梯关门；
（五）拆除、毁坏电梯安全警示标志、紧急报警装置或者安全部件；
（六）乘用明示禁止使用的电梯；
（七）强行或者采用非正常手段开启电梯层门、轿门；
（八）在运行的自动扶梯、自动人行道上攀爬、逆行，在出入口滞留，或者将头、手等身体部位伸出安全区域外；
（九）在轿厢内吸烟、吐痰、乱扔垃圾、拍打轿厢；
（十）其他危及电梯安全运行的行为。
禁止携带电动自行车或者其蓄电池进入乘客电梯。电梯使用单位、业主委员会、业主和其他乘用人有权劝阻、制止携带电动自行车或者其蓄电池进入电梯；对不听劝阻、制止的，应当及时向消防救援机构报告。
使用乘客电梯运载建筑材料、建筑垃圾或者容易造成电梯损坏的家具、家用电器等物品的，应当及时与使用单位联系。使用单位应当采取防护措施或者派员进行现场管理。
分项禁止 · 「乘客应当文明有序乘用电梯，按照安全注意事项和警示标志正确使用电梯，不得有下列行为：」
-/
def check_f55a0c3ff2b0_32 := review .prohibition 10
theorem rule_f55a0c3ff2b0_32 (xs : List Item) :
    check_f55a0c3ff2b0_32 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_f55a0c3ff2b0_32 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_f55a0c3ff2b0_32 (List.replicate 10 .no) = .clear := by decide
example : check_f55a0c3ff2b0_32 (List.replicate 10 .unknown) = .pending := by decide
example : check_f55a0c3ff2b0_32 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文
第四十二条　电梯有下列情形之一的，使用单位可以委托电梯监督检验机构进行安全评估：
（一）使用期限超过十五年的；
（二）运行故障率高，影响使用的；
（三）其他需要安全评估的情形。
电梯主要零部件达到设计使用年限，或者公众聚集场所和高层建筑电梯使用期限超过十五年的，使用单位应当申请安全评估。
使用单位应当将评估意见在电梯显著位置进行公示。
列举情形之一 · 「电梯有下列情形之一的，使用单位可以委托电梯监督检验机构进行安全评估：」
-/
def check_f55a0c3ff2b0_42 := review .alternative 3
theorem rule_f55a0c3ff2b0_42 (xs : List Item) :
    check_f55a0c3ff2b0_42 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f55a0c3ff2b0_42 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f55a0c3ff2b0_42 (List.replicate 3 .no) = .clear := by decide
example : check_f55a0c3ff2b0_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_f55a0c3ff2b0_42 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文
第二条　本市行政区域内知识产权促进、保护以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内知识产权促进、保护以及相关活动，适用本条例。」
-/
def domain_719bc0378481_2 : Domain := ⟨"江苏省", "南京市", "知识产权促进、保护以及相关活动", false⟩
def check_719bc0378481_2 := route domain_719bc0378481_2
theorem rule_719bc0378481_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_719bc0378481_2 p c fact other = .included ↔ territory domain_719bc0378481_2 p c ∧
    fact domain_719bc0378481_2.subject = .yes ∧ (domain_719bc0378481_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_719bc0378481_2 p c fact other
example : check_719bc0378481_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_719bc0378481_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_719bc0378481_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文
第三条　本市行政区域内社会信用体系建设，以及社会信用信息管理和应用、社会信用主体权益保障、社会信用行业发展等相关活动，适用本条例。
法律、法规另有规定的，从其规定。
地域及另有规定 · 「本市行政区域内社会信用体系建设，以及社会信用信息管理和应用、社会信用主体权益保障、社会信用行业发展等相关活动，适用本条例。法律、法规另有规定的，从其规定。」
-/
def domain_515e0fb155dc_3 : Domain := ⟨"江苏省", "南京市", "社会信用体系建设，以及社会信用信息管理和应用、社会信用主体权益保障、社会信用行业发展等相关活动", true⟩
def check_515e0fb155dc_3 := route domain_515e0fb155dc_3
theorem rule_515e0fb155dc_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_515e0fb155dc_3 p c fact other = .included ↔ territory domain_515e0fb155dc_3 p c ∧
    fact domain_515e0fb155dc_3.subject = .yes ∧ (domain_515e0fb155dc_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_515e0fb155dc_3 p c fact other
example : check_515e0fb155dc_3 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_515e0fb155dc_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_515e0fb155dc_3 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_515e0fb155dc_3 "江苏省" "南京市" (fun _ => .yes) .yes = .refer := by decide
example : check_515e0fb155dc_3 "江苏省" "南京市" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文
第四十条　社会信用主体有下列情形之一的，属于严重失信主体：
（一）严重损害自然人身体健康和生命安全的；
（二）严重破坏市场公平竞争秩序和社会正常秩序的；
（三）被人民法院列入失信被执行人名单的；
（四）拒不履行国防义务，危害国防利益，破坏国防设施的；
（五）亵渎英烈，宣扬、美化侵略战争和侵略行为，严重损害国家和民族尊严的；
（六）法律、法规和国家规定的其他严重失信行为。
行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等应当依法确定严重失信主体名单并通知相关失信主体，同时告知名单的列入、移出条件。严重失信主体名单应当向社会公布。
列举情形之一 · 「社会信用主体有下列情形之一的，属于严重失信主体：」
-/
def check_515e0fb155dc_40 := review .alternative 6
theorem rule_515e0fb155dc_40 (xs : List Item) :
    check_515e0fb155dc_40 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_515e0fb155dc_40 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_515e0fb155dc_40 (List.replicate 6 .no) = .clear := by decide
example : check_515e0fb155dc_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_515e0fb155dc_40 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文
第五十三条　行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等及其工作人员不得实施下列行为：
（一）违反权限或者程序查询公共信用信息；
（二）篡改、虚构、违规删除公共信用信息以及查询日志；
（三）泄露、使用、买卖未经授权公开的公共信用信息；
（四）法律、法规禁止的其他行为。
分项禁止 · 「行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等及其工作人员不得实施下列行为：」
-/
def check_515e0fb155dc_53 := review .prohibition 4
theorem rule_515e0fb155dc_53 (xs : List Item) :
    check_515e0fb155dc_53 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_515e0fb155dc_53 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_515e0fb155dc_53 (List.replicate 4 .no) = .clear := by decide
example : check_515e0fb155dc_53 (List.replicate 4 .unknown) = .pending := by decide
example : check_515e0fb155dc_53 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文
第二条　本市行政区域内政治安全维护、矛盾纠纷化解、社会治安防控、公共安全保障、基层社会治理及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内政治安全维护、矛盾纠纷化解、社会治安防控、公共安全保障、基层社会治理及其监督管理活动，适用本条例。」
-/
def domain_5567adcc145b_2 : Domain := ⟨"江苏省", "南京市", "政治安全维护、矛盾纠纷化解、社会治安防控、公共安全保障、基层社会治理及其监督管理活动", false⟩
def check_5567adcc145b_2 := route domain_5567adcc145b_2
theorem rule_5567adcc145b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5567adcc145b_2 p c fact other = .included ↔ territory domain_5567adcc145b_2 p c ∧
    fact domain_5567adcc145b_2.subject = .yes ∧ (domain_5567adcc145b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5567adcc145b_2 p c fact other
example : check_5567adcc145b_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_5567adcc145b_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5567adcc145b_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文
第四十五条　镇人民政府（街道办事处）组织落实本辖区内社会治理工作，依法履行下列职责：
（一）推进社区发展建设，完善社区服务功能，指导村（居）民委员会工作，支持和促进村（居）民依法自治；
（二）统筹辖区资源，组织动员辖区单位和各类社会组织参与基层治理工作；
（三）维护社会和谐稳定，组织实施辖区平安建设工作，预防、排查、化解矛盾纠纷；
（四）做好国家安全人民防线建设、国防教育和兵役等工作；
（五）组织实施辖区环境保护、街巷治理、物业管理监督、应急管理等工作；
（六）组织实施辖区与村（居）民生活密切相关的公共服务工作，落实卫生健康、养老助残、社会救助、住房保障、就业创业、文化教育、体育事业和法律服务等领域的相关法律法规和政策；
（七）法律、法规、规章及省、市、区人民政府作出的决定、命令规定的其他职责。
分项义务 · 「镇人民政府（街道办事处）组织落实本辖区内社会治理工作，依法履行下列职责：」
-/
def check_5567adcc145b_45 := review .obligation 7
theorem rule_5567adcc145b_45 (xs : List Item) :
    check_5567adcc145b_45 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5567adcc145b_45 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5567adcc145b_45 (List.replicate 7 .yes) = .clear := by decide
example : check_5567adcc145b_45 (List.replicate 7 .unknown) = .pending := by decide
example : check_5567adcc145b_45 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文
第三条　本市行政区域内的国家机关、社会团体、企事业单位、其他组织和个人开展科普活动，适用本条例。
地域和事项 · 「本市行政区域内的国家机关、社会团体、企事业单位、其他组织和个人开展科普活动，适用本条例。」
-/
def domain_f49981c16bb1_3 : Domain := ⟨"江苏省", "南京市", "的国家机关、社会团体、企事业单位、其他组织和个人开展科普活动", false⟩
def check_f49981c16bb1_3 := route domain_f49981c16bb1_3
theorem rule_f49981c16bb1_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f49981c16bb1_3 p c fact other = .included ↔ territory domain_f49981c16bb1_3 p c ∧
    fact domain_f49981c16bb1_3.subject = .yes ∧ (domain_f49981c16bb1_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_f49981c16bb1_3 p c fact other
example : check_f49981c16bb1_3 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_f49981c16bb1_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f49981c16bb1_3 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文
第二条　在本市行政区域内开展科学技术进步以及有关服务和管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内开展科学技术进步以及有关服务和管理等活动，适用本条例。」
-/
def domain_3287e27298cb_2 : Domain := ⟨"江苏省", "南京市", "开展科学技术进步以及有关服务和管理等活动", false⟩
def check_3287e27298cb_2 := route domain_3287e27298cb_2
theorem rule_3287e27298cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3287e27298cb_2 p c fact other = .included ↔ territory domain_3287e27298cb_2 p c ∧
    fact domain_3287e27298cb_2.subject = .yes ∧ (domain_3287e27298cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3287e27298cb_2 p c fact other
example : check_3287e27298cb_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_3287e27298cb_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3287e27298cb_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第二条　本市行政区域内管线的规划、建设、维护、信息和管理，适用本条例。
地域和事项 · 「本市行政区域内管线的规划、建设、维护、信息和管理，适用本条例。」
-/
def domain_6713cf1183f8_2 : Domain := ⟨"江苏省", "南京市", "管线的规划、建设、维护、信息和管理", false⟩
def check_6713cf1183f8_2 := route domain_6713cf1183f8_2
theorem rule_6713cf1183f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6713cf1183f8_2 p c fact other = .included ↔ territory domain_6713cf1183f8_2 p c ∧
    fact domain_6713cf1183f8_2.subject = .yes ∧ (domain_6713cf1183f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6713cf1183f8_2 p c fact other
example : check_6713cf1183f8_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_6713cf1183f8_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6713cf1183f8_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第十九条　管线工程建设单位申领建设工程规划许可证，应当提交下列材料：
（一）建设工程规划许可申请书；
（二）有关项目的批准文件；
（三）管线工程施工设计图；
（四）法律、法规规定的其他材料。
与建（构）筑物、道路或者其他主体工程一并建设的地下管线工程，应当一并办理规划许可证。
分项义务 · 「管线工程建设单位申领建设工程规划许可证，应当提交下列材料：」
-/
def check_6713cf1183f8_19 := review .obligation 4
theorem rule_6713cf1183f8_19 (xs : List Item) :
    check_6713cf1183f8_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6713cf1183f8_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6713cf1183f8_19 (List.replicate 4 .yes) = .clear := by decide
example : check_6713cf1183f8_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_6713cf1183f8_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第二十四条　管线工程建设单位应当履行下列职责：
（一）依法进行环境影响评价，施工前对施工区域进行管线调查；
（二）施工前通知管线产权、管理单位做好施工现场既有管线交底和监护工作；
（三）施工前组织编制施工地段既有地下管线保护方案，采取安全防护措施，确保相邻管线安全；
（四）地下管线工程覆土前完成竣工测量工作；
（五）组织管线工程竣工验收，并办理备案手续；
（六）法律、法规规定的其他职责。
与城乡基础设施同步建设的管线工程，前款第三项规定的施工地段既有地下管线保护方案，由城乡基础设施建设单位组织编制。城乡基础设施建设单位应当统筹协调城乡基础设施工程和管线工程施工，合理安排管线建设工期。
分项义务 · 「管线工程建设单位应当履行下列职责：」
-/
def check_6713cf1183f8_24 := review .obligation 6
theorem rule_6713cf1183f8_24 (xs : List Item) :
    check_6713cf1183f8_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6713cf1183f8_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6713cf1183f8_24 (List.replicate 6 .yes) = .clear := by decide
example : check_6713cf1183f8_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_6713cf1183f8_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第二十六条　管线工程施工单位应当履行下列职责：
（一）在施工前制定施工管理规定，明确现场安全责任人，设置现场告示牌、警示标志和围挡，向社会公示施工信息，并按照规定向城市管理行政主管部门报备；
（二）按照现场放线、工程设计文件、技术规范、操作规程要求施工；
（三）施工发现不明管线、管线未标注或者标注与现状资料不符的，立即停止施工，查清情况并采取安全防护措施；
（四）施工中损坏管线发生事故的，立即采取紧急措施减少人员伤亡和事故损失，并通知建设单位和管线产权、管理单位；
（五）配合做好验线、规划核实等工作；
（六）涉及桥梁的，按照桥梁安全保护设计方案和相应施工方案施工；
（七）法律、法规规定的其他职责。
分项义务 · 「管线工程施工单位应当履行下列职责：」
-/
def check_6713cf1183f8_26 := review .obligation 7
theorem rule_6713cf1183f8_26 (xs : List Item) :
    check_6713cf1183f8_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6713cf1183f8_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6713cf1183f8_26 (List.replicate 7 .yes) = .clear := by decide
example : check_6713cf1183f8_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_6713cf1183f8_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第二十七条　管线工程监理单位应当履行下列职责：
（一）对施工现场实行全程监理；
（二）发现管线工程设计不符合工程质量标准或者合同约定质量要求的，及时报告建设单位，督促设计单位整改；
（三）按照工程建设强制性标准，对安全保护措施和专项施工方案进行审查；
（四）发现施工不符合工程设计要求、施工技术标准的，制止并及时督促施工单位整改；
（五）发现存在管线事故隐患的，及时要求施工单位采取有效防范措施，并报告建设单位；
（六）法律、法规规定的其他职责。
分项义务 · 「管线工程监理单位应当履行下列职责：」
-/
def check_6713cf1183f8_27 := review .obligation 6
theorem rule_6713cf1183f8_27 (xs : List Item) :
    check_6713cf1183f8_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6713cf1183f8_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6713cf1183f8_27 (List.replicate 6 .yes) = .clear := by decide
example : check_6713cf1183f8_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_6713cf1183f8_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文
第四十六条　管线产权、管理单位负责所属管线的安全运行，加强管线的日常管理和维护，履行下列职责：
（一）建立管线巡护制度，开展日常巡护和定期维护，做好相关记录；
（二）按照有关规定和标准设置安全技术防范设施，执行安全技术规范，定期进行运行状态评估；
（三）做好管线专项普查、隐患排查工作，及时消除安全隐患；
（四）制定应急预案，定期开展应急演练；事故发生后，立即启动应急预案组织抢修，并及时向有关行业主管部门报告；
（五）管线周边工程施工前，对既有管线敷设位置、功能井位等向建设单位进行现场和书面交底；可能影响管线安全的，指定专人对施工现场管线进行监护；
（六）宣传管线安全与保护知识，告知使用人安全注意事项；
（七）法律、法规规定的其他职责。
分项义务 · 「管线产权、管理单位负责所属管线的安全运行，加强管线的日常管理和维护，履行下列职责：」
-/
def check_6713cf1183f8_46 := review .obligation 7
theorem rule_6713cf1183f8_46 (xs : List Item) :
    check_6713cf1183f8_46 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6713cf1183f8_46 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6713cf1183f8_46 (List.replicate 7 .yes) = .clear := by decide
example : check_6713cf1183f8_46 (List.replicate 7 .unknown) = .pending := by decide
example : check_6713cf1183f8_46 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文
第二条　本市行政区域内红色文化资源的调查和认定、保护和管理、传承和利用，适用本条例。
地域和事项 · 「本市行政区域内红色文化资源的调查和认定、保护和管理、传承和利用，适用本条例。」
-/
def domain_95c5d8b0a110_2 : Domain := ⟨"江苏省", "南京市", "红色文化资源的调查和认定、保护和管理、传承和利用", false⟩
def check_95c5d8b0a110_2 := route domain_95c5d8b0a110_2
theorem rule_95c5d8b0a110_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_95c5d8b0a110_2 p c fact other = .included ↔ territory domain_95c5d8b0a110_2 p c ∧
    fact domain_95c5d8b0a110_2.subject = .yes ∧ (domain_95c5d8b0a110_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_95c5d8b0a110_2 p c fact other
example : check_95c5d8b0a110_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_95c5d8b0a110_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_95c5d8b0a110_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文
第十九条　本市红色文化资源实行保护责任人制度。红色文化物质载体的所有权人、使用权人为保护责任人。
保护责任人应当履行下列职责：
（一）落实分级分类保护要求；
（二）负责日常管养，保持风貌完整；
（三）采取防火、防盗、防坍塌等安全措施，发现重大安全隐患立即向有关部门报告并采取相应抢救、保护措施；
（四）配合有关部门开展监督检查、宣传教育等工作；
（五）法律、法规规定的其他职责。
分项义务 · 「保护责任人应当履行下列职责：」
-/
def check_95c5d8b0a110_19 := review .obligation 5
theorem rule_95c5d8b0a110_19 (xs : List Item) :
    check_95c5d8b0a110_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95c5d8b0a110_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95c5d8b0a110_19 (List.replicate 5 .yes) = .clear := by decide
example : check_95c5d8b0a110_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_95c5d8b0a110_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文
第三十三条　浦口区人民政府履行下列职责：
（一）负责景区保护和利用工作的指导、监督和协调；
（二）会同有关部门组织编制景区规划；
（三）制定并公布景区保护目标、年度计划、建设规模等；
（四）制定并组织实施景区安全应急预案；
（五）依法应当履行的其他职责。
分项义务 · 「浦口区人民政府履行下列职责：」
-/
def check_f727755933b9_33 := review .obligation 5
theorem rule_f727755933b9_33 (xs : List Item) :
    check_f727755933b9_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f727755933b9_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f727755933b9_33 (List.replicate 5 .yes) = .clear := by decide
example : check_f727755933b9_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_f727755933b9_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文
第三十四条　景区管理机构履行下列职责：
（一）负责景区的日常管理工作；
（二）参与编制并组织实施景区规划；
（三）组织景区资源的调查、评价、登记工作；
（四）负责森林防火、林相改造、森林病虫害防治和危害林木生长有害物种的防治工作；
（五）负责建设、维护、管理景区基础设施和公共设施；
（六）负责景区执法检查；
（七）依法应当履行的其他职责。
分项义务 · 「景区管理机构履行下列职责：」
-/
def check_f727755933b9_34 := review .obligation 7
theorem rule_f727755933b9_34 (xs : List Item) :
    check_f727755933b9_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f727755933b9_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f727755933b9_34 (List.replicate 7 .yes) = .clear := by decide
example : check_f727755933b9_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_f727755933b9_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第二十一条　建设、设置本条例第二十条所列设施，建设单位提出申请的，应当提交下列材料：
（一）施工设计图和施工方案；
（二）施工期间航道及其设施的安全保障措施、航道正常通行的方案等；
（三）法律、法规规定的其他材料。
航道管理机构应当在法定期限内审查完毕，并作出许可决定或者予以说明。涉及其他部门的，应当依法办理相关手续。
分项义务 · 「建设、设置本条例第二十条所列设施，建设单位提出申请的，应当提交下列材料：」
-/
def check_24d951f38b16_21 := review .obligation 3
theorem rule_24d951f38b16_21 (xs : List Item) :
    check_24d951f38b16_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_24d951f38b16_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_24d951f38b16_21 (List.replicate 3 .yes) = .clear := by decide
example : check_24d951f38b16_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_24d951f38b16_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第二十五条　在航道上埋设河底管线，其顶端的深度应当符合下列规定：
（一）五级以上航道不得小于设计河底标高以下二米；
（二）六级以下航道不得小于设计河底标高以下一米。
实际河底标高低于设计河底标高的，以实际河底标高为准。
分项义务 · 「在航道上埋设河底管线，其顶端的深度应当符合下列规定：」
-/
def check_24d951f38b16_25 := review .obligation 2
theorem rule_24d951f38b16_25 (xs : List Item) :
    check_24d951f38b16_25 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_24d951f38b16_25 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_24d951f38b16_25 (List.replicate 2 .yes) = .clear := by decide
example : check_24d951f38b16_25 (List.replicate 2 .unknown) = .pending := by decide
example : check_24d951f38b16_25 (List.replicate 1 .no) = .wrongCount := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第三十二条　在航道上拆除桥梁、水中墩柱等设施，其基础顶标高应当符合下列规定：
（一）五级以上航道不得小于设计河底标高以下二米；
（二）六级以下航道不得小于设计河底标高以下一米。
实际河底标高低于设计河底标高的，以实际河底标高为准。
第一款所列设施拆除完毕后，负责拆除的施工单位应当报航道管理机构进行验收。
分项义务 · 「在航道上拆除桥梁、水中墩柱等设施，其基础顶标高应当符合下列规定：」
-/
def check_24d951f38b16_32 := review .obligation 2
theorem rule_24d951f38b16_32 (xs : List Item) :
    check_24d951f38b16_32 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_24d951f38b16_32 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_24d951f38b16_32 (List.replicate 2 .yes) = .clear := by decide
example : check_24d951f38b16_32 (List.replicate 2 .unknown) = .pending := by decide
example : check_24d951f38b16_32 (List.replicate 1 .no) = .wrongCount := by decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文
第四十一条　航道管理机构应当履行下列职责：
（一）负责航道日常管理工作，保持航道和航道设施处于良好状态，依法检查并制止破坏、损坏、非法占用航道或者航道保护范围的行为；
（二）向社会公布航道、船闸养护范围和维护标准，做好疏浚、清障等各类保障航道安全畅通的服务工作；
（三）按照规定对航道进行巡查，发现桥梁及其他与通航有关的设施存在影响航道安全畅通隐患时，及时通知其权属单位或者管理单位；
（四）公示航道的通航标准，合理设置助航标识；
（五）及时发布航道变迁、航标移动、航道尺度变化和航道、船闸施工作业等航道通告；
（六）依法应当履行的其他职责。
分项义务 · 「航道管理机构应当履行下列职责：」
-/
def check_24d951f38b16_41 := review .obligation 6
theorem rule_24d951f38b16_41 (xs : List Item) :
    check_24d951f38b16_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_24d951f38b16_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_24d951f38b16_41 (List.replicate 6 .yes) = .clear := by decide
example : check_24d951f38b16_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_24d951f38b16_41 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第十六条　在道路上行驶的机动车应当遵守下列规定：
（一）前后窗台不得放置、悬挂遮挡驾驶视线的物品；
（二）前后车窗不得粘贴遮挡驾驶视线的文字、图案；
（三）车窗玻璃不得使用镜面反光遮阳膜；
（四）车身不得放置、粘贴凸出车身外廓，影响道路交通安全的物品；
（五）载客汽车车厢内放置物品，不得超过椅背高度，不得遮挡车窗，不得从车窗、车门以及后备箱处凸出到车身以外；
（六）机动车号牌变形、残缺、褪色以及字迹模糊的，应当及时申请换领。
分项义务 · 「在道路上行驶的机动车应当遵守下列规定：」
-/
def check_e3b6f3942ad4_16 := review .obligation 6
theorem rule_e3b6f3942ad4_16 (xs : List Item) :
    check_e3b6f3942ad4_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e3b6f3942ad4_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e3b6f3942ad4_16 (List.replicate 6 .yes) = .clear := by decide
example : check_e3b6f3942ad4_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_e3b6f3942ad4_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第三十九条　在道路上驾驶机动车，应当遵守下列规定：
（一）没有限速标志、标线且同方向有二条以上机动车道的，城市道路速度不得超过每小时六十公里，公路速度不得超过每小时八十公里；
（二）遇交通信号停车等候时，依次停在停止线以外，并保持合理间距；
（三）行经无交通信号灯控制的人行横道时，应当减速行驶；遇行人正在通过人行横道，应当停车让行；
（四）不得有赤脚、穿拖鞋、穿跟高四厘米以上的高跟鞋，或者以手持方式使用电子设备等妨碍安全驾驶的行为；
（五）通过设有方向指示信号灯并有左转延长待转区的交叉路口，同方向直行车辆放行时，左转弯的车辆应当进入待转区等待；
（六）同方向有二条以上机动车道的，低速载货汽车、三轮汽车、摩托车、拖拉机、轮式自行机械车，在最右侧机动车道行驶；
（七）夜间在照明条件良好的城市道路上行驶，使用近光灯；
（八）公共汽车进出站点应当依次进行，单排靠边停车，不得在站点以外上下客；
（九）牵引故障机动车在最右侧机动车道行驶；
（十）拖拉机不得在城市中心城区内的道路上行驶；
（十一）正三轮摩托车不得在本市禁行区域、路段内行驶；
（十二）空载车辆不得驶入火车站、机场等落客平台、通道；驶入落客平台、通道的车辆不得上客。
分项义务 · 「在道路上驾驶机动车，应当遵守下列规定：」
-/
def check_e3b6f3942ad4_39 := review .obligation 12
theorem rule_e3b6f3942ad4_39 (xs : List Item) :
    check_e3b6f3942ad4_39 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_e3b6f3942ad4_39 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_e3b6f3942ad4_39 (List.replicate 12 .yes) = .clear := by decide
example : check_e3b6f3942ad4_39 (List.replicate 12 .unknown) = .pending := by decide
example : check_e3b6f3942ad4_39 (List.replicate 11 .no) = .wrongCount := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第四十条　在道路上驾驶非机动车，应当遵守下列规定：
（一）不得逆向行驶；
（二）遵守交通信号；
（三）一人不得同时驾驶多辆非机动车；
（四）不得醉酒驾驶；
（五）按照规定安装号牌，并保持号牌清晰、完整，不得故意遮挡、污损；
（六）进出道路不得妨碍其他车辆、行人正常通行；
（七）行经人行横道时减速慢行；电动自行车、残疾人机动轮椅车遇行人正在通过人行横道时停车让行；
（八）通过设有危险标志的路段时，减速慢行或者下车推行；
（九）非机动车道堵塞不能正常行驶时，在确保安全的情况下，可以临时借用机动车道或者人行道行驶，驶过堵塞路段后及时驶回非机动车道；
（十）推行非机动车时紧靠车行道右侧，不得在道路上长时间滞留；
（十一）驾驶残疾人机动轮椅车应当携带准驾证、残疾人证；
（十二）残疾人机动轮椅车不得载人；
（十三）不得有使用伞具等影响安全驾驶的行为，不得加装棚架、边斗等附加装置。
分项义务 · 「在道路上驾驶非机动车，应当遵守下列规定：」
-/
def check_e3b6f3942ad4_40 := review .obligation 13
theorem rule_e3b6f3942ad4_40 (xs : List Item) :
    check_e3b6f3942ad4_40 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_e3b6f3942ad4_40 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_e3b6f3942ad4_40 (List.replicate 13 .yes) = .clear := by decide
example : check_e3b6f3942ad4_40 (List.replicate 13 .unknown) = .pending := by decide
example : check_e3b6f3942ad4_40 (List.replicate 12 .no) = .wrongCount := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第四十三条　机动车在公共停车场或者道路临时停车泊位停放，应当遵守下列规定：
（一）其他车辆不得占用残疾人车辆、出租汽车、新能源分时租赁汽车等专用车位；
（二）在道路临时停车泊位内依次按照指定方向停放，车身不得超出停车泊位；
（三）危险品运输车辆在指定的停车区域停放。
分项义务 · 「机动车在公共停车场或者道路临时停车泊位停放，应当遵守下列规定：」
-/
def check_e3b6f3942ad4_43 := review .obligation 3
theorem rule_e3b6f3942ad4_43 (xs : List Item) :
    check_e3b6f3942ad4_43 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e3b6f3942ad4_43 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e3b6f3942ad4_43 (List.replicate 3 .yes) = .clear := by decide
example : check_e3b6f3942ad4_43 (List.replicate 3 .unknown) = .pending := by decide
example : check_e3b6f3942ad4_43 (List.replicate 2 .no) = .wrongCount := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文
第六十六条　执行职务的交通警察发现有下列情形之一的，按照以下规定处罚：
（一）驾驶无牌证非机动车的，处以五十元罚款；
（二）伪造、变造以及使用伪造、变造的非机动车号牌、行驶证、车架编码的，公安机关交通管理部门予以收缴，并处以五十元罚款；
（三）改变非机动车已登记的结构、构造以及改动、拆除电动自行车限速装置的，公安机关交通管理部门责令恢复原状，并处以五十元罚款。
有前款行为，非机动车驾驶人拒绝接受罚款处罚或者车辆违法状态无法现场消除的，可以扣留该非机动车。
列举情形之一 · 「执行职务的交通警察发现有下列情形之一的，按照以下规定处罚：」
-/
def check_e3b6f3942ad4_66 := review .alternative 3
theorem rule_e3b6f3942ad4_66 (xs : List Item) :
    check_e3b6f3942ad4_66 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_e3b6f3942ad4_66 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_e3b6f3942ad4_66 (List.replicate 3 .no) = .clear := by decide
example : check_e3b6f3942ad4_66 (List.replicate 3 .unknown) = .pending := by decide
example : check_e3b6f3942ad4_66 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文
第二条　本市行政区域内遗体和器官捐献及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内遗体和器官捐献及其相关活动，适用本条例。」
-/
def domain_54df3155a453_2 : Domain := ⟨"江苏省", "南京市", "遗体和器官捐献及其相关活动", false⟩
def check_54df3155a453_2 := route domain_54df3155a453_2
theorem rule_54df3155a453_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_54df3155a453_2 p c fact other = .included ↔ territory domain_54df3155a453_2 p c ∧
    fact domain_54df3155a453_2.subject = .yes ∧ (domain_54df3155a453_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_54df3155a453_2 p c fact other
example : check_54df3155a453_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_54df3155a453_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_54df3155a453_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第二条　本市行政区域内的邮政业规划、建设、服务和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内的邮政业规划、建设、服务和监督管理等活动，适用本条例。」
-/
def domain_263f170233a2_2 : Domain := ⟨"江苏省", "南京市", "的邮政业规划、建设、服务和监督管理等活动", false⟩
def check_263f170233a2_2 := route domain_263f170233a2_2
theorem rule_263f170233a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_263f170233a2_2 p c fact other = .included ↔ territory domain_263f170233a2_2 p c ∧
    fact domain_263f170233a2_2.subject = .yes ∧ (domain_263f170233a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_263f170233a2_2 p c fact other
example : check_263f170233a2_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_263f170233a2_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_263f170233a2_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第三十二条　寄件人交寄邮件、快件，应当履行下列义务：
（一）完整、准确、清楚填写邮件详情单或者快递运单，确保填报内容真实、有效；
（二）不得夹带禁止寄递或者限制寄递的物品；
（三）主动出示有效身份证件和交寄物品，配合邮政企业、快递企业进行验视；
（四）封装邮件、快件符合寄递安全的需要；
（五）法律、法规规定的其他义务。
分项义务 · 「寄件人交寄邮件、快件，应当履行下列义务：」
-/
def check_263f170233a2_32 := review .obligation 5
theorem rule_263f170233a2_32 (xs : List Item) :
    check_263f170233a2_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_263f170233a2_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_263f170233a2_32 (List.replicate 5 .yes) = .clear := by decide
example : check_263f170233a2_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_263f170233a2_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文
第四十一条　市邮政管理部门履行下列职责：
（一）会同有关部门编制本市邮政业发展规划；
（二）负责邮政行业安全生产监管、应急管理和统计，保障邮政通信与信息安全；
（三）建立快递服务质量评价体系，定期组织快递行业服务水平和质量评估，并向社会公布；
（四）依法受理用户的申诉、举报；
（五）依法查处违反邮政法律、法规的行为；
（六）法律、法规规定的其他职责。
分项义务 · 「市邮政管理部门履行下列职责：」
-/
def check_263f170233a2_41 := review .obligation 6
theorem rule_263f170233a2_41 (xs : List Item) :
    check_263f170233a2_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_263f170233a2_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_263f170233a2_41 (List.replicate 6 .yes) = .clear := by decide
example : check_263f170233a2_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_263f170233a2_41 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文
第二条　本市行政区域内长江岸线的保护、修复、利用和管理，适用本条例。
地域和事项 · 「本市行政区域内长江岸线的保护、修复、利用和管理，适用本条例。」
-/
def domain_44474dc3f795_2 : Domain := ⟨"江苏省", "南京市", "长江岸线的保护、修复、利用和管理", false⟩
def check_44474dc3f795_2 := route domain_44474dc3f795_2
theorem rule_44474dc3f795_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44474dc3f795_2 p c fact other = .included ↔ territory domain_44474dc3f795_2 p c ∧
    fact domain_44474dc3f795_2.subject = .yes ∧ (domain_44474dc3f795_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44474dc3f795_2 p c fact other
example : check_44474dc3f795_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_44474dc3f795_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44474dc3f795_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文
第四十七条　长江岸线保护联席会议履行下列职责：
（一）研究制定长江岸线保护工作年度计划，明确目标任务和责任主体，报市人民政府批准后实施；
（二）监督检查长江岸线保护重点工作落实情况；
（三）建立健全长江岸线保护重要信息共享、重大事项集中会商、重点案件联合执法督办机制；
（四）对长江岸线保护和利用状况开展评估；
（五）建立与长江流域有关管理机构、南京都市圈沿江城市有关机构和长江保护其他相关机构的协调机制；
（六）市人民政府确定的其他职责。
分项义务 · 「长江岸线保护联席会议履行下列职责：」
-/
def check_44474dc3f795_47 := review .obligation 6
theorem rule_44474dc3f795_47 (xs : List Item) :
    check_44474dc3f795_47 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_44474dc3f795_47 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_44474dc3f795_47 (List.replicate 6 .yes) = .clear := by decide
example : check_44474dc3f795_47 (List.replicate 6 .unknown) = .pending := by decide
example : check_44474dc3f795_47 (List.replicate 5 .no) = .wrongCount := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第三条　本市行政区域内长江桥梁隧道的规划、建设、运营、养护、通行管理和安全保障等，适用本条例。
地域和事项 · 「本市行政区域内长江桥梁隧道的规划、建设、运营、养护、通行管理和安全保障等，适用本条例。」
-/
def domain_0bd80b8b2bd0_3 : Domain := ⟨"江苏省", "南京市", "长江桥梁隧道的规划、建设、运营、养护、通行管理和安全保障等", false⟩
def check_0bd80b8b2bd0_3 := route domain_0bd80b8b2bd0_3
theorem rule_0bd80b8b2bd0_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bd80b8b2bd0_3 p c fact other = .included ↔ territory domain_0bd80b8b2bd0_3 p c ∧
    fact domain_0bd80b8b2bd0_3.subject = .yes ∧ (domain_0bd80b8b2bd0_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bd80b8b2bd0_3 p c fact other
example : check_0bd80b8b2bd0_3 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_0bd80b8b2bd0_3 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bd80b8b2bd0_3 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第十九条　运营管理单位应当履行下列职责：
（一）根据养护手册编制养护维修中长期规划和年度计划，并按照计划申请或者安排养护经费；
（二）根据相关标准、规范以及实际运营情况及时完善养护手册；
（三）按照养护技术规范、操作规程进行日常安全巡查和养护维修，保持养护范围内交通信号灯、交通标志、交通标线等交通设施完好清晰；
（四）发现养护范围内路面坍塌、坑槽、水毁、隆起等损毁或者交通信号灯、交通标志、交通标线等交通设施损毁、灭失的，及时设置警示标志并修复；
（五）长江桥梁隧道遭遇地震、洪涝等自然灾害或者车船撞击等突发事件后，及时进行专项安全检测和特殊安全检测；
（六）建立交通安全监控系统，健全安全检测评估制度，定期对长江桥梁隧道进行安全检测评估；
（七）建立养护维修、检测评估资料信息系统；
（八）法律、法规规定以及合同约定的其他职责。
分项义务 · 「运营管理单位应当履行下列职责：」
-/
def check_0bd80b8b2bd0_19 := review .obligation 8
theorem rule_0bd80b8b2bd0_19 (xs : List Item) :
    check_0bd80b8b2bd0_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0bd80b8b2bd0_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0bd80b8b2bd0_19 (List.replicate 8 .yes) = .clear := by decide
example : check_0bd80b8b2bd0_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_0bd80b8b2bd0_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第四十五条　市交通运输行政主管部门应当履行下列职责：
（一）对长江桥梁隧道建设和管理工作进行监督检查；
（二）依法实施招标投标管理、质量监督管理和交工、竣工验收；
（三）对长江桥梁隧道运营、养护的安全生产工作实施监督管理；
（四）监督运营管理单位、养护作业单位保障长江桥梁隧道表面整洁、设施安全和通行安全；
（五）依法检查并制止破坏、损坏长江桥梁隧道的违法行为；
（六）对长江桥梁隧道公路收费站区、互通区和服务区等控制范围内户外广告设施的设置实施管理；
（七）建立全市长江桥梁隧道综合管理信息系统和档案管理系统；
（八）法律、法规规定的其他职责。
分项义务 · 「市交通运输行政主管部门应当履行下列职责：」
-/
def check_0bd80b8b2bd0_45 := review .obligation 8
theorem rule_0bd80b8b2bd0_45 (xs : List Item) :
    check_0bd80b8b2bd0_45 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0bd80b8b2bd0_45 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0bd80b8b2bd0_45 (List.replicate 8 .yes) = .clear := by decide
example : check_0bd80b8b2bd0_45 (List.replicate 8 .unknown) = .pending := by decide
example : check_0bd80b8b2bd0_45 (List.replicate 7 .no) = .wrongCount := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文
第四十六条　公安机关应当履行下列职责：
（一）依法维护长江桥梁隧道交通秩序，提高通行效率；
（二）加强长江桥梁隧道收费站区、服务区等场所的治安管理；
（三）依照国家、省有关规定对列入防范恐怖袭击重点目标的长江桥梁隧道进行巡逻、检查；
（四）法律、法规规定的其他职责。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_0bd80b8b2bd0_46 := review .obligation 4
theorem rule_0bd80b8b2bd0_46 (xs : List Item) :
    check_0bd80b8b2bd0_46 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0bd80b8b2bd0_46 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0bd80b8b2bd0_46 (List.replicate 4 .yes) = .clear := by decide
example : check_0bd80b8b2bd0_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_0bd80b8b2bd0_46 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文
第二条　本条例适用于本市行政区域内防洪堤的保护和管理。
地域和事项 · 「本条例适用于本市行政区域内防洪堤的保护和管理。」
-/
def domain_4a06e3ccb353_2 : Domain := ⟨"江苏省", "南京市", "防洪堤的保护和管理", false⟩
def check_4a06e3ccb353_2 := route domain_4a06e3ccb353_2
theorem rule_4a06e3ccb353_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a06e3ccb353_2 p c fact other = .included ↔ territory domain_4a06e3ccb353_2 p c ∧
    fact domain_4a06e3ccb353_2.subject = .yes ∧ (domain_4a06e3ccb353_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a06e3ccb353_2 p c fact other
example : check_4a06e3ccb353_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_4a06e3ccb353_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a06e3ccb353_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文
第十三条　急救网络医院由市卫生健康行政主管部门根据医疗卫生设施布局规划、医院专科设置情况等确定，并向社会公布。
确定为急救网络医院的医疗机构，应当符合下列条件：
（一）按照国家有关规定配备具有医疗急救专业知识和技能的医师、护士；
（二）配有救护车，车内设备、急救药品、医疗器械符合配置标准；
（三）具有完善的院前医疗急救工作制度；
（四）法律、法规规定的其他条件。
急救医疗资源短缺的区域，市卫生健康行政主管部门根据实际需要，可以确定由当地镇（街道）医疗卫生服务机构承担院前医疗急救工作。
未经市卫生健康行政主管部门确定，任何医疗机构不得冒用市急救中心、急救网络医院、急救站（点）名义开展院前医疗急救活动。
分项义务 · 「确定为急救网络医院的医疗机构，应当符合下列条件：」
-/
def check_fffddb5d76b9_13 := review .obligation 4
theorem rule_fffddb5d76b9_13 (xs : List Item) :
    check_fffddb5d76b9_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fffddb5d76b9_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fffddb5d76b9_13 (List.replicate 4 .yes) = .clear := by decide
example : check_fffddb5d76b9_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_fffddb5d76b9_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文
第二十一条　雨花台烈士陵园保护范围内禁止下列行为：
（一）破坏、污损英雄烈士纪念设施；
（二）损毁或者擅自移动、拆除英雄烈士纪念设施保护标识；
（三）设置与英雄烈士纪念主题明显不符的门牌店招、标志标识、广告设施；
（四）擅自摆摊设点，进行销售、游艺、表演、乞讨；
（五）身着、佩戴与纪念英雄烈士环境氛围不符的服饰、图标；
（六）在倒影池、雨花湖、忠魂池垂钓、游泳、嬉戏；
（七）携带兽类宠物；
（八）使用滑板、轮滑鞋、平衡车；
（九）其他有损纪念英雄烈士环境氛围，违反公序良俗的行为。
陵园管理机构应当根据雨花台烈士陵园景观资源分布状况和周边居民休闲健身需要，在英雄烈士纪念设施以外的区域合理划定活动范围，并指定活动时段。禁止在划定范围、指定时段外开展健身和娱乐活动。
分项禁止 · 「雨花台烈士陵园保护范围内禁止下列行为：」
-/
def check_3cadbf8f573a_21 := review .prohibition 9
theorem rule_3cadbf8f573a_21 (xs : List Item) :
    check_3cadbf8f573a_21 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_3cadbf8f573a_21 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_3cadbf8f573a_21 (List.replicate 9 .no) = .clear := by decide
example : check_3cadbf8f573a_21 (List.replicate 9 .unknown) = .pending := by decide
example : check_3cadbf8f573a_21 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文
第二条　本市行政区域内非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动和相关管理工作，适用本条例。
地域和事项 · 「本市行政区域内非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动和相关管理工作，适用本条例。」
-/
def domain_d17ffa001aa2_2 : Domain := ⟨"江苏省", "南京市", "非物质文化遗产的调查、认定、保存、传承、传播、利用等保护活动和相关管理工作", false⟩
def check_d17ffa001aa2_2 := route domain_d17ffa001aa2_2
theorem rule_d17ffa001aa2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d17ffa001aa2_2 p c fact other = .included ↔ territory domain_d17ffa001aa2_2 p c ∧
    fact domain_d17ffa001aa2_2.subject = .yes ∧ (domain_d17ffa001aa2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d17ffa001aa2_2 p c fact other
example : check_d17ffa001aa2_2 "江苏省" "南京市" (fun _ => .yes) .no = .included := by decide
example : check_d17ffa001aa2_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d17ffa001aa2_2 "江苏省" "南京市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文
第五条　市、区人民政府应当建立非物质文化遗产保护工作部门联席会议制度，定期召开会议，统筹协调非物质文化遗产保护工作。部门联席会议主要履行下列职责：
（一）研究制定联合保护措施；
（二）联合推进重要项目实施；
（三）协调解决突出问题；
（四）指导、督促、检查相关部门非物质文化遗产保护和管理工作，检查结果报同级人民政府；
（五）其他需要协调解决的重要事项。
部门联席会议的日常工作由文化行政主管部门承担。
分项义务 · 「部门联席会议主要履行下列职责：」
-/
def check_d17ffa001aa2_5 := review .obligation 5
theorem rule_d17ffa001aa2_5 (xs : List Item) :
    check_d17ffa001aa2_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d17ffa001aa2_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d17ffa001aa2_5 (List.replicate 5 .yes) = .clear := by decide
example : check_d17ffa001aa2_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_d17ffa001aa2_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文
第七条　文化行政主管部门负责本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作，履行下列职责：
（一）会同规划等行政主管部门编制非物质文化遗产保护规划，报同级人民政府批准后公布实施；
（二）组织编制非物质文化遗产项目保护规划、年度保护工作计划和工作规范；
（三）会同有关部门和单位对非物质文化遗产进行调查、收集、整理、研究和宣传；
（四）组织申报、评审、推荐代表性项目和认定代表性传承人；
（五）组织抢救濒危的非物质文化遗产；
（六）建设非物质文化遗产保护工作队伍和培养专业人才；
（七）依法查处违反非物质文化遗产保护规定的违法行为；
（八）法律、法规规定的其他职责。
分项义务 · 「文化行政主管部门负责本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作，履行下列职责：」
-/
def check_d17ffa001aa2_7 := review .obligation 8
theorem rule_d17ffa001aa2_7 (xs : List Item) :
    check_d17ffa001aa2_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d17ffa001aa2_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d17ffa001aa2_7 (List.replicate 8 .yes) = .clear := by decide
example : check_d17ffa001aa2_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_d17ffa001aa2_7 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
