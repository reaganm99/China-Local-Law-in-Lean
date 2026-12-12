import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文
第十条　有关部门应当通过企业开办综合服务平台，提供企业登记、公章刻制、银行开户、涉税业务办理、社保登记、住房公积金缴存登记等全流程网上办理、一站式集成服务。除依法需要实质审查、前置许可或者涉及金融许可外，开办企业应当在三个工作日内办结。
按照国家和省有关规定推进“证照分离”改革，对所有涉企经营许可事项实行分类分级管理，建立清单管理制度。除法律、行政法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件，有关部门不得以企业登记的经营范围为由，限制其办理涉企经营许可事项或者其他政务服务事项。
推进“一业一证”改革，通过事项整合、并联审批、信息共享，将一个行业涉及的多张许可证整合为一张“行业综合执业证”，实现一证准营。市场主体需要单项许可证的，有关部门应当提供。
探索实行市场主体住所（经营场所）登记申报承诺制改革，建立住所（经营场所）在线核验系统，推进住所（经营场所）信息在线核验。
按照国家和省有关规定实施市场主体住所与经营场所分离登记改革，市场主体可以登记一个或者多个经营场所；对市场主体在住所以外开展的经营活动、属于同一县级市（区）登记机关管辖的，免于设立分支机构，可以直接申请增加经营场所登记。
工作日数余量 · 「三个工作日内」
-/
def check_b18b82cdcd80_10 := remaining .workday 3
theorem rule_b18b82cdcd80_10 (used : Nat) :
    (∃ r : Int, check_b18b82cdcd80_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b18b82cdcd80_10 .workday 2, check_b18b82cdcd80_10 .workday 3, check_b18b82cdcd80_10 .workday 4, check_b18b82cdcd80_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第十二条　住宅物业管理区域符合召开首次业主大会或者业主代表大会（以下统称业主大会）会议条件的，建设单位应当向住宅物业所在地乡镇人民政府、街道办事处提出筹备首次业主大会会议的书面申请；十人以上业主公开联名可以向乡镇人民政府、街道办事处提出筹备首次业主大会会议的书面申请。乡镇人民政府、街道办事处应当在收到书面申请后六十日内，组织成立首次业主大会筹备组（以下简称筹备组）。
建设单位应当按照《江苏省物业管理条例》的规定向住宅物业所在地乡镇人民政府、街道办事处报送筹备首次业主大会会议所需的文件资料。
自然资源和规划、住房和城乡建设等部门，应当对乡镇人民政府、街道办事处就筹备成立业主大会所需要的信息资料查询，依法予以配合。
筹备召开首次业主大会会议所需经费由建设单位承担，经费标准由市住宅物业管理主管部门根据住宅物业管理区域规模、业主户数和建筑面积等因素确定。建设单位应当在办理房屋所有权首次登记前，将筹备经费交至住宅物业所在地乡镇人民政府、街道办事处设立的专用账户。
日数余量 · 「六十日内」
-/
def check_c919c7221288_12 := remaining .day 60
theorem rule_c919c7221288_12 (used : Nat) :
    (∃ r : Int, check_c919c7221288_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c919c7221288_12 .day 59, check_c919c7221288_12 .day 60, check_c919c7221288_12 .day 61, check_c919c7221288_12 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第十三条　筹备组由业主、建设单位、乡镇人民政府、街道办事处、村民委员会、居民委员会等派员组成。业主成员由乡镇人民政府、街道办事处组织业主推荐产生。建设单位不派员参加的，不影响筹备组成立。
筹备组人数应当为五至十一人的单数，其中业主成员应当不少于筹备组人数的百分之六十。筹备组组长由乡镇人民政府、街道办事处指定人员担任。
筹备组应当自成立之日起七日内，将成员名单在住宅物业管理区域内显著位置进行公示，公示期限不得少于十五日。业主对筹备组成员有异议的，由乡镇人民政府、街道办事处协调解决。
筹备组成立后，县级市（区）住宅物业管理主管部门应当对筹备组成员进行住宅物业管理相关知识的培训。
日数余量 · 「自成立之日起七日内」
-/
def check_c919c7221288_13 := remaining .day 7
theorem rule_c919c7221288_13 (used : Nat) :
    (∃ r : Int, check_c919c7221288_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c919c7221288_13 .day 6, check_c919c7221288_13 .day 7, check_c919c7221288_13 .day 8, check_c919c7221288_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第十六条　业主委员会成员有下列情形之一的，经业主委员会核实后，其成员资格终止，并在住宅物业管理区域内显著位置公告：
（一）不再具有完全民事行为能力的；
（二）因物业转让、灭失等原因不再是本住宅物业管理区域业主的；
（三）因疾病或者其他原因丧失履行职责能力的；
（四）被依法限制人身自由，无法履行职责的；
（五）法律、法规规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，经业主委员会核实后，其成员资格终止，并在住宅物业管理区域内显著位置公告：」
-/
def check_c919c7221288_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c919c7221288_16 (x1 x2 x3 x4 x5 : Bool) :
    check_c919c7221288_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c919c7221288_16, and_assoc]
example : (check_c919c7221288_16 false false false false false, check_c919c7221288_16 false false false false true, check_c919c7221288_16 true false false false false) =
    (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第二十二条　业主委员会应当自换届选举小组成立之日起十日内，将其保管的档案资料、印章以及其他属于全体业主所有的财物移交住宅物业所在地乡镇人民政府、街道办事处保管。
业主委员会不按时移交的，住宅物业所在地县级市（区）住宅物业管理主管部门、乡镇人民政府、街道办事处应当责令其限期移交；拒不移交的，可以申请公安机关予以协助。
住宅物业所在地乡镇人民政府、街道办事处在新一届业主委员会选举产生并办理备案手续后十日内，将其保管的档案资料、印章、财物移交新一届业主委员会。
日数余量 · 「自换届选举小组成立之日起十日内」
-/
def check_c919c7221288_22 := remaining .day 10
theorem rule_c919c7221288_22 (used : Nat) :
    (∃ r : Int, check_c919c7221288_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c919c7221288_22 .day 9, check_c919c7221288_22 .day 10, check_c919c7221288_22 .day 11, check_c919c7221288_22 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第二十五条　物业管理委员会代行业主大会和业主委员会职责期间，乡镇人民政府、街道办事处对能够成立业主大会的，应当指导筹备工作，成立业主大会；能够选举产生业主委员会的，应当指导选举产生业主委员会。
县级市（区）住宅物业管理主管部门应当加强对物业管理委员会的监督和指导，对能够成立业主大会或者选举产生业主委员会的，应当督促乡镇人民政府、街道办事处指导成立业主大会，选举产生业主委员会。
物业管理委员会自新一届业主委员会产生之日起停止履行职责，并应当在七日内向新一届业主委员会移交相关资料和财物，移交后自动解散。
日数余量 · 「七日内」
-/
def check_c919c7221288_25 := remaining .day 7
theorem rule_c919c7221288_25 (used : Nat) :
    (∃ r : Int, check_c919c7221288_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c919c7221288_25 .day 6, check_c919c7221288_25 .day 7, check_c919c7221288_25 .day 8, check_c919c7221288_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第三十三条　业主委员会应当与业主大会选聘的物业服务人依法签订书面物业服务合同。
物业服务人应当在签订物业服务合同之日起三十日内，将物业服务合同报县级市（区）住宅物业管理主管部门、乡镇人民政府、街道办事处备案。
市住宅物业管理主管部门应当会同市市场监督管理部门制定物业服务合同范本，并向社会公布。
日数余量 · 「三十日内」
-/
def check_c919c7221288_33 := remaining .day 30
theorem rule_c919c7221288_33 (used : Nat) :
    (∃ r : Int, check_c919c7221288_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c919c7221288_33 .day 29, check_c919c7221288_33 .day 30, check_c919c7221288_33 .day 31, check_c919c7221288_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第五十五条　住宅物业管理区域内发生下列危及房屋安全以及人身、财产安全的紧急情形，需要立即进行维修、更新和改造的，业主大会或者业主委员会可以依法申请使用住宅专项维修资金：
（一）外墙及其附着物存在脱落危险的；
（二）公共护（围）栏破损严重的；
（三）外墙、屋面渗漏的；
（四）公共排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（五）电梯出现故障的；
（六）消防设施出现故障的；
（七）其他危及房屋安全或者人身、财产安全的紧急情形。
发生前款情形的，物业服务人、业主委员会应当及时设置警示标志，采取必要的应急防范措施。
住宅物业管理主管部门应当自收到应急维修资金使用书面申请之日起三个工作日内完成审核。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起三个工作日内」
-/
def check_c919c7221288_55 := remaining .workday 3
theorem rule_c919c7221288_55 (used : Nat) :
    (∃ r : Int, check_c919c7221288_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c919c7221288_55 .workday 2, check_c919c7221288_55 .workday 3, check_c919c7221288_55 .workday 4, check_c919c7221288_55 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第六十一条　建设单位有下列行为之一的，按照下列规定进行处罚：
（一）违反本条例第十二条第一款、第二款规定，未提出筹备首次业主大会会议书面申请或者未按照要求报送有关文件资料的，由住宅物业管理主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款；
（二）违反本条例第十二条第四款规定，未按照要求承担首次业主大会会议筹备经费的，由住宅物业管理主管部门责令限期改正，逾期不改正的，处五万元以上十万元以下的罚款；
（三）违反本条例第二十九条第二款规定，未移交有关查验资料的，由住宅物业管理主管部门责令限期改正，逾期不改正的，给予通报，处一万元以上十万元以下的罚款；
（四）违反本条例第三十条第一款至第三款规定，未按照要求配置必要的物业服务用房的，由住宅物业管理主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款；
（五）违反本条例第五十二条第二款规定，未按照规定交纳住宅专项维修资金的，由住宅物业管理主管部门责令限期改正，逾期不改正的，处应交纳住宅专项维修资金百分之十以上百分之三十以下的罚款。
任一情形 · 「建设单位有下列行为之一的，按照下列规定进行处罚：」
-/
def check_c919c7221288_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c919c7221288_61 (x1 x2 x3 x4 x5 : Bool) :
    check_c919c7221288_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c919c7221288_61, and_assoc]
example : (check_c919c7221288_61 false false false false false, check_c919c7221288_61 false false false false true, check_c919c7221288_61 true false false false false) =
    (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第六十二条　物业服务人有下列行为之一的，按照下列规定进行处罚：
（一）违反本条例第三十六条第一款第一项、第三项、第四项、第七项、第九项规定，未公布相关信息或者公布虚假信息的，由住宅物业管理主管部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款；
（二）违反本条例第三十六条第一款第二项、第五项、第六项、第八项规定，未公布物业服务事项等相关信息或者公布虚假信息的，由县级市（区）市场监督管理部门责令限期改正，逾期不改正的，处一万元以上五万元以下的罚款；
（三）违反本条例第四十一条第一款规定，未履行交接义务的，由住宅物业管理主管部门责令限期改正，逾期不改正的，予以通报，处五万元以上十万元以下的罚款；
（四）违反本条例第四十一条第三款规定，拒不退出住宅物业服务区域的，由住宅物业管理主管部门责令限期改正，逾期不改正的，处五万元以上二十万元以下的罚款；
（五）违反本条例第四十七条第二款规定，对住宅物业管理区域内违法行为未予以劝阻、制止，或者未及时报告有关主管部门的，由住宅物业管理主管部门责令限期改正，逾期不改正的，可以处一千元以上五千元以下的罚款；
（六）违反本条例第五十条第三款规定，对其管理的公共收益未单独列账的，由住宅物业管理主管部门责令限期改正，逾期不改正的，处三万元以上十万元以下的罚款；挪用公共收益的，给予警告，没收违法所得，可以并处挪用资金二倍以下的罚款。
任一情形 · 「物业服务人有下列行为之一的，按照下列规定进行处罚：」
-/
def check_c919c7221288_62 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c919c7221288_62 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c919c7221288_62 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c919c7221288_62, and_assoc]
example : (check_c919c7221288_62 false false false false false false, check_c919c7221288_62 false false false false false true, check_c919c7221288_62 true false false false false false) =
    (false, true, true) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第六十三条　违反本条例第四十七条第一款规定，给他人造成损害的，依法承担民事责任；违反行政管理规定的，由相关部门按照下列规定进行查处：
（一）违反第二项、第十四项、第十九项规定的，由住房和城乡建设部门依法查处。
（二）违反第三项、第二十项规定的，由自然资源和规划部门依法查处。
（三）违反第四项规定的，由住房和城乡建设部门、消防救援机构按照职责分工依法查处。
（四）违反第五项规定的，由公安机关、消防救援机构按照职责分工依法查处。
（五）违反第六项规定，存放易燃、易爆、剧毒、放射性物质的，由公安机关依法查处；存放超负重等违反安全规定的物品的，由住房和城乡建设部门依法查处。
（六）违反第七项、第十一项、第十二项、第十六项、第二十一项规定的，由城市管理部门依法查处。
（七）违反第八项规定的，由公安机关依法查处。
（八）违反第九项规定，制造超过规定标准的噪音、振动的，由公安机关、生态环境部门按照职责分工依法查处。
（九）违反第十项规定的，由生态环境部门、城市管理部门按照职责分工依法查处。
（十）违反第十三项规定的，由住房和城乡建设部门、生态环境部门按照职责分工依法查处。
（十一）违反第十五项规定的，由园林绿化主管部门依法查处。
违反第四十七条第一款第十八项规定的，由城市管理部门处二十元以上五十元以下的罚款。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_c919c7221288_63 := inBand 2000 5000
theorem rule_c919c7221288_63 (fen : Nat) :
    check_c919c7221288_63 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_c919c7221288_63 1999, check_c919c7221288_63 2000, check_c919c7221288_63 5000, check_c919c7221288_63 5001) =
    (false, true, true, false) := by decide

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文
第十条　自然资源规划部门应当在住宅用地规划条件和出让合同中，明确住宅区配套养老服务设施的建设要求、移交条件和产权归属等内容。自然资源规划部门在审查住宅项目建设工程规划设计方案时，应当征求民政部门的意见。
新建住宅区配套建设的养老服务设施竣工后，建设单位应当依法组织验收，并通知所在地民政部门参加。建设单位应当在验收合格后六十日内将养老服务设施和有关建设资料全部无偿移交给出让合同约定的接收单位。住宅区配套建设的养老服务设施，由民政部门履行监管职责，确保用于养老服务。
任何单位和个人不得侵占、擅自拆除住宅区养老服务设施或者改变其用途。
鼓励建设单位在住宅区养老服务设施的规划、设计和竣工验收等环节，听取老年人、相关社会组织意见。
日数余量 · 「六十日内」
-/
def check_7ba8c41acfe3_10 := remaining .day 60
theorem rule_7ba8c41acfe3_10 (used : Nat) :
    (∃ r : Int, check_7ba8c41acfe3_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_7ba8c41acfe3_10 .day 59, check_7ba8c41acfe3_10 .day 60, check_7ba8c41acfe3_10 .day 61, check_7ba8c41acfe3_10 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文
第三十五条　养老服务组织不得利用格式条款设定不合理的退费限制、排除或者限制老年人权利、加重老年人责任、减轻或者免除自身责任；不得以还本付息、给付回报或者约定回购等方式诱导社会公众购买养老服务产品、养老公寓、预售卡、优惠卡或者投资养老服务项目。
养老服务从业人员应当恪守职业道德，遵守行业规范，不得有下列行为：
（一）歧视、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人以及相关人员的个人信息和隐私；
（四）其他违反法律、法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务从业人员应当恪守职业道德，遵守行业规范，不得有下列行为：」
-/
def check_7ba8c41acfe3_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7ba8c41acfe3_35 (x1 x2 x3 x4 : Bool) :
    check_7ba8c41acfe3_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7ba8c41acfe3_35, and_assoc]
example : (check_7ba8c41acfe3_35 false false false false, check_7ba8c41acfe3_35 false false false true, check_7ba8c41acfe3_35 true false false false) =
    (false, true, true) := by decide

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文
第五十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_7ba8c41acfe3_53 := reached 20260101
theorem rule_7ba8c41acfe3_53 (d : Nat) (h : check_7ba8c41acfe3_53 d) (later : Nat) (le : d ≤ later) :
    check_7ba8c41acfe3_53 later := reached_later h le
example : ¬ check_7ba8c41acfe3_53 20251231 ∧ check_7ba8c41acfe3_53 20260101 := by
  unfold check_7ba8c41acfe3_53 reached
  decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第十四条　市人民代表大会常务委员会制定、调整立法规划、立法计划，应当在通过前征求省人民代表大会常务委员会的意见。
立法规划应当在每届第一年度、年度立法计划应当在上一年十二月三十一日前、专项立法计划应当在通过之日起十日内，书面报送省人民代表大会常务委员会。
市人民代表大会常务委员会立法规划、立法计划在执行过程中作出调整的，应当及时书面报送省人民代表大会常务委员会。
日数余量 · 「十日内」
-/
def check_d069e9d7b926_14 := remaining .day 10
theorem rule_d069e9d7b926_14 (used : Nat) :
    (∃ r : Int, check_d069e9d7b926_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d069e9d7b926_14 .day 9, check_d069e9d7b926_14 .day 10, check_d069e9d7b926_14 .day 11, check_d069e9d7b926_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规报经批准后，由常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的文本。被废止的，除由其他地方性法规规定废止该地方性法规的以外，应当发布公告予以公布。
市人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《泰州市人民代表大会常务委员会公报》、泰州人大网上刊载，并自法规批准之日起十个工作日内将文本在《泰州日报》上刊载。在《泰州市人民代表大会常务委员会公报》上刊载的文本为标准文本。
工作日数余量 · 「自法规批准之日起十个工作日内」
-/
def check_d069e9d7b926_61 := remaining .workday 10
theorem rule_d069e9d7b926_61 (used : Nat) :
    (∃ r : Int, check_d069e9d7b926_61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d069e9d7b926_61 .workday 9, check_d069e9d7b926_61 .workday 10, check_d069e9d7b926_61 .workday 11, check_d069e9d7b926_61 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文
第二十五条　历史文化名城名镇保护范围内禁止下列行为：
（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
（二）占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在历史建筑上刻划、涂污；
（五）对保护对象可能造成破坏性影响的其他行为。
禁止行为 · 「历史文化名城名镇保护范围内禁止下列行为：」
-/
def check_906544868dc1_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_906544868dc1_25 (x1 x2 x3 x4 x5 : Bool) :
    check_906544868dc1_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_906544868dc1_25, and_assoc]
example : (check_906544868dc1_25 false false false false false, check_906544868dc1_25 false false false false true, check_906544868dc1_25 true false false false false) =
    (false, true, true) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文
第四十八条　违反本条例第二十五条规定，在历史文化名城名镇保护范围内有下列行为之一的，由城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）开山、采石、开矿等破坏传统格局和历史风貌的；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等的；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的。
违反本条例第二十五条规定，在历史建筑上刻划、涂污的，由城乡规划主管部门责令恢复原状或者采取其他补救措施，处五十元的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_906544868dc1_48 := inBand 50000000 100000000
theorem rule_906544868dc1_48 (fen : Nat) :
    check_906544868dc1_48 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_906544868dc1_48 49999999, check_906544868dc1_48 50000000, check_906544868dc1_48 100000000, check_906544868dc1_48 100000001) =
    (false, true, true, false) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文
第四十九条　违反本条例第三十三条规定，有下列行为之一的，由城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）擅自改变历史建筑、泰州传统民居原有高度、体量、外观和色彩的；
（二）破坏历史建筑、泰州传统民居传统格局、历史风貌、特色装饰和历史环境要素的；
（三）未按照修缮图则的要求对历史建筑、泰州传统民居进行修缮，影响传统格局和历史风貌的。
违反本条例第三十三条规定，历史建筑、泰州传统民居未配备消防设施、器材的，由消防主管部门责令改正，对单位处五千元以上五万元以下的罚款，对个人处警告或者一百元以上五百元以下的罚款；未保持消防设施、器材完好有效的，由消防主管部门责令改正，对单位处五千元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_906544868dc1_49 := inBand 5000000 10000000
theorem rule_906544868dc1_49 (fen : Nat) :
    check_906544868dc1_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_906544868dc1_49 4999999, check_906544868dc1_49 5000000, check_906544868dc1_49 10000000, check_906544868dc1_49 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文
第五十条　违反本条例第三十六条规定，具备维护和修缮能力的保护责任人未履行维护和修缮责任，造成历史建筑、泰州传统民居损毁的，由住房和城乡建设主管部门责令限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_906544868dc1_50 := inBand 20000000 50000000
theorem rule_906544868dc1_50 (fen : Nat) :
    check_906544868dc1_50 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_906544868dc1_50 19999999, check_906544868dc1_50 20000000, check_906544868dc1_50 50000000, check_906544868dc1_50 50000001) =
    (false, true, true, false) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文
第五十一条　违反本条例第三十七条规定，擅自设置、移动、遮挡、涂改或者损毁保护标志和标识的，由城乡规划主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_906544868dc1_51 := inBand 1000000 5000000
theorem rule_906544868dc1_51 (fen : Nat) :
    check_906544868dc1_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_906544868dc1_51 999999, check_906544868dc1_51 1000000, check_906544868dc1_51 5000000, check_906544868dc1_51 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文
第二十七条　违反本条例第十九条规定，按照下列规定处罚：
（一）违反本条例第十九条第一款第一项规定，擅自取土、挖塘损毁垛田的，由自然资源和规划部门责令停止违法行为，恢复原状或者采取补救措施，处以被损毁垛田耕地开垦费五倍以上十倍以下罚款。
（二）违反本条例第十九条第一款第二项规定，擅自平垛、填堵、围圈垛田水域，或者破坏垛田水系的，由农业农村主管部门责令停止违法行为，恢复原状或者采取补救措施，处以五千元以上五万元以下罚款。
（三）违反本条例第十九条第二款第一项规定，在垛田重点保护区内建设畜禽养殖场的，由生态环境部门责令停止违法行为；拒不停止违法行为的，处以三万元以上十万元以下罚款，并报所在地市（区）人民政府责令拆除或者关闭。
（四）违反本条例第十九条第二款第二项规定，在垛田重点保护区内进行投饵式水产养殖的，由生态环境部门责令停止违法行为，处以三千元以上一万元以下罚款。
（五）违反本条例第十九条第二款第三项规定，在垛田重点保护区内擅自架设杆线等设施，破坏垛田风貌的，由农业农村主管部门责令停止违法行为，限期拆除杆线等设施，处以一万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3da8cfe813da_27 := inBand 500000 5000000
theorem rule_3da8cfe813da_27 (fen : Nat) :
    check_3da8cfe813da_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3da8cfe813da_27 499999, check_3da8cfe813da_27 500000, check_3da8cfe813da_27 5000000, check_3da8cfe813da_27 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文
第七条　禁止在城市快速路从事下列行为：
（一）利用桥梁进行带缆、牵拉、吊装等危及桥梁安全的施工作业，铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（二）损坏、擅自移动、涂改、遮挡附属设施；
（三）利用附属设施架设管道；
（四）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止在城市快速路从事下列行为：」
-/
def check_1dec30e61c4c_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1dec30e61c4c_7 (x1 x2 x3 x4 : Bool) :
    check_1dec30e61c4c_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1dec30e61c4c_7, and_assoc]
example : (check_1dec30e61c4c_7 false false false false, check_1dec30e61c4c_7 false false false true, check_1dec30e61c4c_7 true false false false) =
    (false, true, true) := by decide

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文
第十三条　违反本条例第七条第一项规定，利用桥梁进行带缆、牵拉、吊装等危及桥梁安全施工作业的，利用桥梁铺设高压电线的，利用桥梁铺设输送易燃、易爆或者其他有毒有害气体、液体管道的，由市交通运输部门责令停止违法行为，限期改正，可以处二万元以上十万元以下罚款。
违反本条例第七条第二项规定，损坏、擅自移动、涂改、遮挡附属设施，可能危及城市快速路安全的，由市交通运输部门责令改正，可以处三千元以上三万元以下罚款。
违反本条例第七条第三项规定，利用附属设施架设管道，可能危及城市快速路安全的，由市交通运输部门责令改正，可以处三千元以上三万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1dec30e61c4c_13 := inBand 2000000 10000000
theorem rule_1dec30e61c4c_13 (fen : Nat) :
    check_1dec30e61c4c_13 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1dec30e61c4c_13 1999999, check_1dec30e61c4c_13 2000000, check_1dec30e61c4c_13 10000000, check_1dec30e61c4c_13 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文
第十七条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_1dec30e61c4c_17 := reached 20240301
theorem rule_1dec30e61c4c_17 (d : Nat) (h : check_1dec30e61c4c_17 d) (later : Nat) (le : d ≤ later) :
    check_1dec30e61c4c_17 later := reached_later h le
example : ¬ check_1dec30e61c4c_17 20240229 ∧ check_1dec30e61c4c_17 20240301 := by
  unfold check_1dec30e61c4c_17 reached
  decide

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文
第十七条　违反本条例规定，有下列情形之一的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚：
（一）违反本条例第七条第二款规定，在禁止燃放烟花爆竹的区域燃放的；
（二）违反本条例第八条第一款规定，在禁止燃放烟花爆竹的地点燃放的；
（三）违反本条例第十条规定，在禁止燃放烟花爆竹的区域、地点和时段外不按照规定时间燃放的。
违反本条例第九条规定，在禁止燃放烟花爆竹的时段内燃放烟花爆竹的，依照前款规定从重处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2141999e58a5_17 := inBand 10000 50000
theorem rule_2141999e58a5_17 (fen : Nat) :
    check_2141999e58a5_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2141999e58a5_17 9999, check_2141999e58a5_17 10000, check_2141999e58a5_17 50000, check_2141999e58a5_17 50001) =
    (false, true, true, false) := by decide

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文
第十八条　违反本条例第十四条规定，在禁止燃放烟花爆竹区域内的宾馆、酒店经营者有下列情形之一的，由公安机关按照下列规定处罚：
（一）未在醒目位置明示禁止燃放烟花爆竹的，责令限期改正；逾期未改正的，处二百元罚款。
（二）对在其市容环境卫生责任区内燃放烟花爆竹的行为，未履行告知、劝阻或者报告义务的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_2141999e58a5_18 := inBand 20000 50000
theorem rule_2141999e58a5_18 (fen : Nat) :
    check_2141999e58a5_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_2141999e58a5_18 19999, check_2141999e58a5_18 20000, check_2141999e58a5_18 50000, check_2141999e58a5_18 50001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第三十六条　违反本条例第十一条第一项规定，拆改具有抗震、防火功能的墙体的，由住房和城乡建设部门责令停止违法行为、限期恢复原状或者维修加固，处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_37e02e8eeca7_36 := inBand 5000000 10000000
theorem rule_37e02e8eeca7_36 (fen : Nat) :
    check_37e02e8eeca7_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_37e02e8eeca7_36 4999999, check_37e02e8eeca7_36 5000000, check_37e02e8eeca7_36 10000000, check_37e02e8eeca7_36 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第三十七条　违反本条例第十二条第一款第一项至第四项规定，擅自实施影响房屋安全行为的，由住房和城乡建设部门责令限期改正；逾期不改正的，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_37e02e8eeca7_37 := inBand 5000000 10000000
theorem rule_37e02e8eeca7_37 (fen : Nat) :
    check_37e02e8eeca7_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_37e02e8eeca7_37 4999999, check_37e02e8eeca7_37 5000000, check_37e02e8eeca7_37 10000000, check_37e02e8eeca7_37 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第三十八条　违反本条例第十五条第一款规定，装饰装修企业未按照设计方案施工的，由住房和城乡建设部门责令改正，处以一万元以上五万元以下罚款。
违反本条例第十五条第二款规定，装饰装修企业擅自施工的，由住房和城乡建设部门责令停止施工，处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_37e02e8eeca7_38 := inBand 1000000 5000000
theorem rule_37e02e8eeca7_38 (fen : Nat) :
    check_37e02e8eeca7_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_37e02e8eeca7_38 999999, check_37e02e8eeca7_38 1000000, check_37e02e8eeca7_38 5000000, check_37e02e8eeca7_38 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第三十九条　违反本条例第十七条第一款第二项至第五项、第二款、第三款、第四款规定，未进行安全鉴定的，由住房和城乡建设部门责令限期委托鉴定；逾期仍不委托鉴定的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_37e02e8eeca7_39 := inBand 100000 1000000
theorem rule_37e02e8eeca7_39 (fen : Nat) :
    check_37e02e8eeca7_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_37e02e8eeca7_39 99999, check_37e02e8eeca7_39 100000, check_37e02e8eeca7_39 1000000, check_37e02e8eeca7_39 1000001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第四十条　建设单位违反本条例第十九条第一款规定，未进行房屋结构安全影响鉴定的，由住房和城乡建设部门责令限期委托鉴定；逾期仍不委托鉴定的，处以五万元以上三十万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_37e02e8eeca7_40 := inBand 5000000 30000000
theorem rule_37e02e8eeca7_40 (fen : Nat) :
    check_37e02e8eeca7_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_37e02e8eeca7_40 4999999, check_37e02e8eeca7_40 5000000, check_37e02e8eeca7_40 30000000, check_37e02e8eeca7_40 30000001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第四十一条　房屋安全鉴定机构违反本条例第二十条第二款规定，出具虚假鉴定报告或者鉴定结论存在严重错误的，由住房和城乡建设部门责令改正，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_37e02e8eeca7_41 := inBand 1000000 5000000
theorem rule_37e02e8eeca7_41 (fen : Nat) :
    check_37e02e8eeca7_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_37e02e8eeca7_41 999999, check_37e02e8eeca7_41 1000000, check_37e02e8eeca7_41 5000000, check_37e02e8eeca7_41 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第四十二条　建设单位违反本条例第三十三条规定，未实施白蚁预防处理的，由住房和城乡建设部门责令停止施工、采取补救措施，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_37e02e8eeca7_42 := inBand 1000000 3000000
theorem rule_37e02e8eeca7_42 (fen : Nat) :
    check_37e02e8eeca7_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_37e02e8eeca7_42 999999, check_37e02e8eeca7_42 1000000, check_37e02e8eeca7_42 3000000, check_37e02e8eeca7_42 3000001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第四十三条　白蚁防治单位违反本条例第三十四条第一款规定，使用不符合国家规定的药物或者未按照规定的施工技术规范和操作程序进行白蚁防治的，由住房和城乡建设部门责令限期改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_37e02e8eeca7_43 := inBand 1000000 3000000
theorem rule_37e02e8eeca7_43 (fen : Nat) :
    check_37e02e8eeca7_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_37e02e8eeca7_43 999999, check_37e02e8eeca7_43 1000000, check_37e02e8eeca7_43 3000000, check_37e02e8eeca7_43 3000001) =
    (false, true, true, false) := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第四十六条　违反本条例第十二条第七项规定，在公共场所散发广告、传单影响公共环境卫生的，由城市管理部门责令清除；拒不清除的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_d81e3b84bb66_46 := inBand 10000 50000
theorem rule_d81e3b84bb66_46 (fen : Nat) :
    check_d81e3b84bb66_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d81e3b84bb66_46 9999, check_d81e3b84bb66_46 10000, check_d81e3b84bb66_46 50000, check_d81e3b84bb66_46 50001) =
    (false, true, true, false) := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第四十八条　违反本条例第十七条第三款规定，在城市主次干道两侧、居民居住区以及公园、绿地内管理维护单位指定的烧烤区域外露天烧烤食品的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_d81e3b84bb66_48 := inBand 50000 500000
theorem rule_d81e3b84bb66_48 (fen : Nat) :
    check_d81e3b84bb66_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d81e3b84bb66_48 49999, check_d81e3b84bb66_48 50000, check_d81e3b84bb66_48 500000, check_d81e3b84bb66_48 500001) =
    (false, true, true, false) := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第四十九条　违反本条例第十九条第一款规定，饲养宠物影响他人正常工作、生活，放任宠物恐吓、伤害他人，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反本条例第十九条第二款规定，携犬出户时，有下列行为之一的，由公安机关责令改正；拒不改正的，处五十元以上五百元以下罚款：
（一）未由完全民事行为能力人使用一点五米以内的牵引带牵领或者怀抱、装入犬袋犬笼；
（二）未主动避让老年人、残疾人、孕妇和未成年人；
（三）乘坐电梯未避开高峰时间或者未采取怀抱、装入犬袋犬笼或者戴犬嘴套等措施主动避让他人；
（四）携犬进入人员密集的公共场所；
（五）携犬乘坐公共交通工具。
违反本条例第十九条第四款规定，在禁养区内饲养大型、凶猛类宠物，由公安机关责令在十日内妥善处置，处五百元以上二千元以下罚款；逾期不处置的，没收宠物。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_d81e3b84bb66_49 := inBand 5000 50000
theorem rule_d81e3b84bb66_49 (fen : Nat) :
    check_d81e3b84bb66_49 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_d81e3b84bb66_49 4999, check_d81e3b84bb66_49 5000, check_d81e3b84bb66_49 50000, check_d81e3b84bb66_49 50001) =
    (false, true, true, false) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第二十九条　违反本条例第十一条、第二十八条第二款规定，擅自改变、破坏饮（备）用水水源保护区、准保护区和其他重点水域保护区地理界标、警示标志或者隔离设施的，由环境保护行政主管部门责令停止违法行为、限期恢复原状，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_91529792f64c_29 := inBand 50000 200000
theorem rule_91529792f64c_29 (fen : Nat) :
    check_91529792f64c_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_91529792f64c_29 49999, check_91529792f64c_29 50000, check_91529792f64c_29 200000, check_91529792f64c_29 200001) =
    (false, true, true, false) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第三十条　违反本条例第十二条规定，有下列行为之一的，由环境保护、水行政、公安、农业、渔业、交通运输等行政主管部门根据各自职责，责令停止违法行为，采取补救措施，并给予相应处罚：
（一）在饮（备）用水水源保护区和准保护区内排放、倾倒和堆置工业废弃物以及省人民政府公布的有机毒物控制名录中确定的污染物的，处五万元以上二十万元以下罚款；排放、倾倒和堆置垃圾、粪便的，对单位处一万元以上五万元以下罚款，对个人处一千元以上二千元以下罚款；倾倒和堆置农作物秸秆的，处二百元罚款；
（二）运输剧毒化学品以及国家规定禁止通过内河运输的其他危险化学品的船舶和车辆进入饮（备）用水水源保护区和准保护区的，处十万元以上二十万元以下罚款，有违法所得的，没收违法所得；拒不改正的，责令停产停业整顿；
（三）在饮（备）用水水源保护区围垦河道和滩地的，处二万元以上五万元以下罚款；
（四）在饮（备）用水水源保护区水域内采砂的，处十万元以上三十万元以下罚款；取土的，处一万元以上五万元以下罚款；
（五）在饮（备）用水水源保护区建设规模以上畜禽养殖场、养殖小区的，责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；在饮（备）用水水源保护区内从事规模以下畜禽养殖的，处二千元以上一万元以下罚款，并报所在地县级市（区）人民政府责令关闭；
（六）运输其他危险品的船舶未经所在地地方海事管理机构同意，并且未采取防渗、防溢、防漏等安全防护措施进入饮（备）用水水源一级保护区的，处五万元以上十万元以下罚款。
任一情形 · 「违反本条例第十二条规定，有下列行为之一的，由环境保护、水行政、公安、农业、渔业、交通运输等行政主管部门根据各自职责，责令停止违法行为，采取补救措施，并给予相应处罚：」
-/
def check_91529792f64c_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_91529792f64c_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_91529792f64c_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_91529792f64c_30, and_assoc]
example : (check_91529792f64c_30 false false false false false false, check_91529792f64c_30 false false false false false true, check_91529792f64c_30 true false false false false false) =
    (false, true, true) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第三十一条　违反本条例第十四条规定，建设单位在项目建设过程中未依法采取水污染防治措施的，由环境保护行政主管部门责令限期改正，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_91529792f64c_31 := inBand 2000000 10000000
theorem rule_91529792f64c_31 (fen : Nat) :
    check_91529792f64c_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_91529792f64c_31 1999999, check_91529792f64c_31 2000000, check_91529792f64c_31 10000000, check_91529792f64c_31 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第三十三条　违反本条例第二十条第三款规定，有下列行为之一的，由环境保护、水行政、农业、城市管理等行政主管部门按照各自职责查处，责令停止违法行为，限期采取治理措施，消除污染，并给予相应处罚；逾期不采取治理措施的，由处罚机关指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）向水域内倾倒、抛弃工业废弃物的，处二万元以上二十万元以下罚款；
（二）向水域内倾倒、抛弃建筑垃圾、生活垃圾、畜禽养殖废弃物的，对单位处五千元以上五万元以下罚款，对个人处五百元以上二千元以下罚款；
（三）向水域内倾倒、抛弃农作物秸秆的，处五十元以上二百元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_91529792f64c_33 := inBand 2000000 20000000
theorem rule_91529792f64c_33 (fen : Nat) :
    check_91529792f64c_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_91529792f64c_33 1999999, check_91529792f64c_33 2000000, check_91529792f64c_33 20000000, check_91529792f64c_33 20000001) =
    (false, true, true, false) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第三十四条　违反本条例第二十二条第二款规定，规模以上畜禽养殖场、养殖小区未按照法律、法规和国家规定处理畜禽养殖废弃物，造成水环境污染的，由环境保护行政主管部门责令限期治理，并处一万元以上五万元以下罚款；逾期未停止违法行为的，报所在地县级市（区）人民政府责令停止生产或者关闭。
规模以下畜禽养殖场、养殖小区以及养殖户未按照法律、法规和国家规定处理畜禽养殖废弃物，造成水环境污染的，由环境保护行政主管部门责令停止违法行为，并处一千元以上一万元以下罚款；拒不停止违法行为的，报所在地县级市（区）人民政府责令关闭。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_91529792f64c_34 := inBand 1000000 5000000
theorem rule_91529792f64c_34 (fen : Nat) :
    check_91529792f64c_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_91529792f64c_34 999999, check_91529792f64c_34 1000000, check_91529792f64c_34 5000000, check_91529792f64c_34 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第三十五条　违反本条例第二十五条第一款规定，擅自填埋河湖、沟塘的，由水行政主管部门责令停止违法行为，恢复原状或者采取补救措施，并处五千元以上五万元以下罚款。
在水域设障的，由水行政主管部门责令停止违法行为，限期拆除，恢复原状；逾期不拆除的，强行拆除，所需费用由违法者负担，并处一万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_91529792f64c_35 := inBand 500000 5000000
theorem rule_91529792f64c_35 (fen : Nat) :
    check_91529792f64c_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_91529792f64c_35 499999, check_91529792f64c_35 500000, check_91529792f64c_35 5000000, check_91529792f64c_35 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第三十六条　违反本条例第二十八条第三款规定，在重点水域保护区内从事围网、网箱养殖活动的，由水行政主管部门责令停止违法行为，并处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_91529792f64c_36 := inBand 300000 1000000
theorem rule_91529792f64c_36 (fen : Nat) :
    check_91529792f64c_36 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_91529792f64c_36 299999, check_91529792f64c_36 300000, check_91529792f64c_36 1000000, check_91529792f64c_36 1000001) =
    (false, true, true, false) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第三十二条　违反本条例规定，机关、团体、企业、事业等单位未按照规定履行消防安全职责，发生火灾事故的，由消防救援机构处一万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4aaa91f4290a_32 := inBand 1000000 10000000
theorem rule_4aaa91f4290a_32 (fen : Nat) :
    check_4aaa91f4290a_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4aaa91f4290a_32 999999, check_4aaa91f4290a_32 1000000, check_4aaa91f4290a_32 10000000, check_4aaa91f4290a_32 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第三十三条　违反本条例第二十一条第二款规定，群租房不符合消防安全要求的，由消防救援机构责令限期改正；逾期不改正，出租人是单位的，对单位处三千元以上三万元以下罚款，出租人是个人的，对个人处五百元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_4aaa91f4290a_33 := inBand 300000 3000000
theorem rule_4aaa91f4290a_33 (fen : Nat) :
    check_4aaa91f4290a_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4aaa91f4290a_33 299999, check_4aaa91f4290a_33 300000, check_4aaa91f4290a_33 3000000, check_4aaa91f4290a_33 3000001) =
    (false, true, true, false) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第三十五条　违反本条例第二十三条第一款规定，擅自拆除、停用联网设施、传输网络的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者一百元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4aaa91f4290a_35 := inBand 500000 5000000
theorem rule_4aaa91f4290a_35 (fen : Nat) :
    check_4aaa91f4290a_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4aaa91f4290a_35 499999, check_4aaa91f4290a_35 500000, check_4aaa91f4290a_35 5000000, check_4aaa91f4290a_35 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第三十六条　违反本条例第二十七条规定，生产、经营、储存易燃易爆危险品的消防安全重点单位，未按照规定指定专业处置人员，设置专用资料箱，配备专用灭火器材、储备专用灭火药剂，或者未保持灭火器材和灭火药剂完好有效的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上三万元以下罚款；发生事故时，未启动应急救援预案，调派专业处置人员采取相应处置措施，造成严重后果的，由消防救援机构对单位处五万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员处一千元以上三千元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_4aaa91f4290a_36 := inBand 500000 3000000
theorem rule_4aaa91f4290a_36 (fen : Nat) :
    check_4aaa91f4290a_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_4aaa91f4290a_36 499999, check_4aaa91f4290a_36 500000, check_4aaa91f4290a_36 3000000, check_4aaa91f4290a_36 3000001) =
    (false, true, true, false) := by decide

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文
第二十四条　有下列情形之一的，由市、县级市（区）人民政府和红十字会给予表彰、奖励：
（一）无偿献血量累计一千毫升以上或者捐献造血干细胞的个人；
（二）超额完成年度献血计划的单位；
（三）在献血宣传、教育、组织、动员工作中成绩显著的单位和个人；
（四）在采供血、医疗临床用血工作中成绩显著的单位和个人；
（五）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
（六）对献血事业捐赠或者作出特殊贡献的单位和个人；
（七）在无偿献血志愿服务工作中表现突出的单位和个人。
任一情形 · 「有下列情形之一的，由市、县级市（区）人民政府和红十字会给予表彰、奖励：」
-/
def check_75d69d44958f_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_75d69d44958f_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_75d69d44958f_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_75d69d44958f_24, and_assoc]
example : (check_75d69d44958f_24 false false false false false false false, check_75d69d44958f_24 false false false false false false true, check_75d69d44958f_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第三十四条　违反本条例第十七条规定，危害电力设施的，由电力行政管理部门责令改正；拒不改正的，处一百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_60f694c8ea35_34 := inBand 10000 100000
theorem rule_60f694c8ea35_34 (fen : Nat) :
    check_60f694c8ea35_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_60f694c8ea35_34 9999, check_60f694c8ea35_34 10000, check_60f694c8ea35_34 100000, check_60f694c8ea35_34 100001) =
    (false, true, true, false) := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第三十五条　违反本条例第十八条规定，燃放孔明灯等带有明火且不可控制的空中漂移物，危及电力设施安全的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处理。生产或者在固定经营场所销售孔明灯的，由市场监督管理部门予以没收，并处五百元以上二千元以下罚款。无固定经营场所销售孔明灯的，由城市管理部门予以没收，并处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_60f694c8ea35_35 := inBand 50000 200000
theorem rule_60f694c8ea35_35 (fen : Nat) :
    check_60f694c8ea35_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_60f694c8ea35_35 49999, check_60f694c8ea35_35 50000, check_60f694c8ea35_35 200000, check_60f694c8ea35_35 200001) =
    (false, true, true, false) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第十五条　电梯使用单位应当在电梯投入使用前或者投入使用后三十日内依法办理使用登记，取得使用登记证书。
电梯使用单位发生变更的，应当自变更之日起三十日内，向电梯所在地市场监督管理部门办理变更登记。原电梯使用单位应当在办理变更登记之前移交完整的电梯安全技术档案，不得故意损毁档案或者以任何理由拒绝移交。
电梯存在严重事故隐患，无修理、改造价值，或者达到安全技术规范和标准规定的报废条件的，电梯使用单位应当采取必要措施消除电梯的使用功能，并在三十日内向电梯所在地市场监督管理部门办理注销手续。
日数余量 · 「自变更之日起三十日内」
-/
def check_1fbe2c8d7213_15 := remaining .day 30
theorem rule_1fbe2c8d7213_15 (used : Nat) :
    (∃ r : Int, check_1fbe2c8d7213_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1fbe2c8d7213_15 .day 29, check_1fbe2c8d7213_15 .day 30, check_1fbe2c8d7213_15 .day 31, check_1fbe2c8d7213_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第二十一条　电梯维护保养单位应当在本市首次开展电梯维护保养业务前，将单位名称、主要负责人、资质范围、固定办公场所、作业人员、应急救援电话等信息书面告知市市场监督管理部门。相关信息发生变更的，应当自变更之日起十日内，书面告知市市场监督管理部门。
电梯维护保养单位应当采用信息化管理手段，加强对维护保养人员和工作过程的管理，将维护保养数据及时上传至市场监督管理部门网络平台，并保证数据真实、完整。
鼓励利用物联网、大数据等技术，开展线上检查维护和现场维护保养相结合的按需维护保养。
日数余量 · 「自变更之日起十日内」
-/
def check_1fbe2c8d7213_21 := remaining .day 10
theorem rule_1fbe2c8d7213_21 (used : Nat) :
    (∃ r : Int, check_1fbe2c8d7213_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1fbe2c8d7213_21 .day 9, check_1fbe2c8d7213_21 .day 10, check_1fbe2c8d7213_21 .day 11, check_1fbe2c8d7213_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第二十三条　电梯维护保养单位发现有下列情形之一的，应当向电梯使用单位提出停止使用电梯的书面意见，配合电梯使用单位采取有效安全措施，并向电梯所在地市场监督管理部门报告：
（一）使用未经检验、检测或者检验不合格、检测存在较严重不符合安全要求的电梯的；
（二）使用已经报停、报废的电梯的；
（三）违规进行电梯改造、修理的；
（四）其他严重危及电梯使用安全的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当向电梯使用单位提出停止使用电梯的书面意见，配合电梯使用单位采取有效安全措施，并向电梯所在地市场监督管理部门报告：」
-/
def check_1fbe2c8d7213_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1fbe2c8d7213_23 (x1 x2 x3 x4 : Bool) :
    check_1fbe2c8d7213_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1fbe2c8d7213_23, and_assoc]
example : (check_1fbe2c8d7213_23 false false false false, check_1fbe2c8d7213_23 false false false true, check_1fbe2c8d7213_23 true false false false) =
    (false, true, true) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第三十三条　违反本条例第八条第三款规定，未组织进行现场查验或者在查验不符合要求的情况下安装电梯的，由住房和城乡建设部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1fbe2c8d7213_33 := inBand 2000000 10000000
theorem rule_1fbe2c8d7213_33 (fen : Nat) :
    check_1fbe2c8d7213_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1fbe2c8d7213_33 1999999, check_1fbe2c8d7213_33 2000000, check_1fbe2c8d7213_33 10000000, check_1fbe2c8d7213_33 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第三十四条　违反本条例第九条第一款规定，建设单位未在新安装的电梯机房内安装满足电梯安全运行需要的温度调节器的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1fbe2c8d7213_34 := inBand 1000000 5000000
theorem rule_1fbe2c8d7213_34 (fen : Nat) :
    check_1fbe2c8d7213_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1fbe2c8d7213_34 999999, check_1fbe2c8d7213_34 1000000, check_1fbe2c8d7213_34 5000000, check_1fbe2c8d7213_34 5000001) =
    (false, true, true, false) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第三十五条　违反本条例第十二条第一款规定，受委托单位转委托或者变相转委托电梯安装、改造、修理业务，或者违反本条例第二十二条第八项规定，电梯维护保养单位擅自将其承揽的业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包的，由市场监督管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1fbe2c8d7213_35 := inBand 1000000 10000000
theorem rule_1fbe2c8d7213_35 (fen : Nat) :
    check_1fbe2c8d7213_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1fbe2c8d7213_35 999999, check_1fbe2c8d7213_35 1000000, check_1fbe2c8d7213_35 10000000, check_1fbe2c8d7213_35 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第三十六条　电梯使用单位有下列情形之一的，由市场监督管理部门按照下列规定予以处罚：
（一）违反本条例第十六条第一款第二项规定，未在电梯显著位置张贴有效的统一应急救援标识的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
（二）违反本条例第十六条第一款第三项规定，未保持电梯应急照明、紧急报警装置（对讲系统）正常、有效的，责令限期改正，处一万元以上五万元以下罚款。
（三）违反本条例第十六条第一款第五项规定，未委托依法取得相应许可的单位进行维护保养或者出现无维护保养单位的情形的，责令停止使用并限期改正；逾期未改正的，处一万元以上十万元以下罚款。
（四）违反本条例第十六条第一款第五项规定，未对维护保养作业进行现场监督或者签字确认的，责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_1fbe2c8d7213_36 := inBand 1000000 3000000
theorem rule_1fbe2c8d7213_36 (fen : Nat) :
    check_1fbe2c8d7213_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1fbe2c8d7213_36 999999, check_1fbe2c8d7213_36 1000000, check_1fbe2c8d7213_36 3000000, check_1fbe2c8d7213_36 3000001) =
    (false, true, true, false) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第三十九条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_1fbe2c8d7213_39 := reached 20241001
theorem rule_1fbe2c8d7213_39 (d : Nat) (h : check_1fbe2c8d7213_39 d) (later : Nat) (le : d ≤ later) :
    check_1fbe2c8d7213_39 later := reached_later h le
example : ¬ check_1fbe2c8d7213_39 20240930 ∧ check_1fbe2c8d7213_39 20241001 := by
  unfold check_1fbe2c8d7213_39 reached
  decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第二十四条　禁止擅自砍伐城镇树木。
有下列情形之一，需要砍伐城镇树木的，应当经园林绿化行政主管部门批准：
（一）符合本条例第二十三条第二款规定且无移植价值的；
（二）发生检疫性病虫害或者其他严重病虫害的；
（三）影响其他树木生长，且无移植价值的；
（四）已经枯死的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一，需要砍伐城镇树木的，应当经园林绿化行政主管部门批准：」
-/
def check_737f61e9ffd7_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_737f61e9ffd7_24 (x1 x2 x3 x4 x5 : Bool) :
    check_737f61e9ffd7_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_737f61e9ffd7_24, and_assoc]
example : (check_737f61e9ffd7_24 false false false false false, check_737f61e9ffd7_24 false false false false true, check_737f61e9ffd7_24 true false false false false) =
    (false, true, true) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第二十五条　绿化保护和管理责任单位应当按照相关技术标准进行养护，规范实施修剪、设施日常维护和安全检查等，避免树木妨碍建筑物，影响交通安全，破坏通讯、电力等公共基础设施，危及人身安全。
因抢险救灾确需过度修剪、移植或者砍伐城镇树木的，可以先行实施，但应当及时告知绿化保护和管理责任单位，并在险情排除后三个工作日内向园林绿化行政主管部门备案。
管线管理单位为保证管线的安全使用需要修剪树木时，应当在绿化保护和管理责任单位指导下修剪，或者支付相关费用由绿化保护和管理责任单位代为修剪。
工作日数余量 · 「三个工作日内」
-/
def check_737f61e9ffd7_25 := remaining .workday 3
theorem rule_737f61e9ffd7_25 (used : Nat) :
    (∃ r : Int, check_737f61e9ffd7_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_737f61e9ffd7_25 .workday 2, check_737f61e9ffd7_25 .workday 3, check_737f61e9ffd7_25 .workday 4, check_737f61e9ffd7_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第三十条　任何单位和个人不得擅自占用绿地。
因建设或者其他特殊原因需要临时占用绿地的，必须经园林绿化行政主管部门同意，并按照有关规定办理临时用地手续。临时占用绿地的期限不得超过二年，占用期满后应当恢复原状。
因抢险救灾确需临时占用绿地的，可以先行占用，并在抢险救灾结束后三个工作日内向园林绿化行政主管部门补办手续。
工作日数余量 · 「三个工作日内」
-/
def check_737f61e9ffd7_30 := remaining .workday 3
theorem rule_737f61e9ffd7_30 (used : Nat) :
    (∃ r : Int, check_737f61e9ffd7_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_737f61e9ffd7_30 .workday 2, check_737f61e9ffd7_30 .workday 3, check_737f61e9ffd7_30 .workday 4, check_737f61e9ffd7_30 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第三十五条　违反本条例第十五条第一款规定，建设工程项目附属绿化工程迟于主体工程建成后的第一个绿化季节完成的，由绿化行政主管部门责令限期完成；逾期不完成的，处绿化工程总造价百分之十以上百分之二十以下罚款。
违反本条例第十五条第二款规定，建设单位未在居住区的显著位置公示绿地规划平面图、公布绿地平面图的，由绿化行政主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_737f61e9ffd7_35 := inBand 200000 2000000
theorem rule_737f61e9ffd7_35 (fen : Nat) :
    check_737f61e9ffd7_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_737f61e9ffd7_35 199999, check_737f61e9ffd7_35 200000, check_737f61e9ffd7_35 2000000, check_737f61e9ffd7_35 2000001) =
    (false, true, true, false) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第三十六条　违反本条例规定，有下列行为之一的，由绿化行政主管部门责令停止侵害，可以并处损失费一倍以上五倍以下罚款：
（一）违法本条例第二十三条第一款、第二十四条第一款规定，擅自过度修剪、移植、砍伐城镇树木的；
（二）违反本条例第二十八条规定，破坏绿化以及绿化设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由绿化行政主管部门责令停止侵害，可以并处损失费一倍以上五倍以下罚款：」
-/
def check_737f61e9ffd7_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_737f61e9ffd7_36 (x1 x2 : Bool) :
    check_737f61e9ffd7_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_737f61e9ffd7_36]
example : (check_737f61e9ffd7_36 false false, check_737f61e9ffd7_36 false true, check_737f61e9ffd7_36 true false) =
    (false, true, true) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第三十八条　违反本条例第三十条规定，擅自占用绿地、占用绿地超过批准面积、期限或者占用期满后未恢复原状的，由园林绿化行政主管部门责令限期退还、恢复原状，可以并处所占绿化用地面积每平方米五百元以上一千元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_737f61e9ffd7_38 := inBand 50000 100000
theorem rule_737f61e9ffd7_38 (fen : Nat) :
    check_737f61e9ffd7_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_737f61e9ffd7_38 49999, check_737f61e9ffd7_38 50000, check_737f61e9ffd7_38 100000, check_737f61e9ffd7_38 100001) =
    (false, true, true, false) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第三十九条　违反本条例第三十二条规定，除抢险救灾外，经批准的单位或者个人进行过度修剪、移植、砍伐城镇树木或者临时占用绿地，未在现场显著位置设立公告牌或者未在施工范围周边设置警示标志的，由园林绿化行政主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_737f61e9ffd7_39 := inBand 100000 500000
theorem rule_737f61e9ffd7_39 (fen : Nat) :
    check_737f61e9ffd7_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_737f61e9ffd7_39 99999, check_737f61e9ffd7_39 100000, check_737f61e9ffd7_39 500000, check_737f61e9ffd7_39 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
