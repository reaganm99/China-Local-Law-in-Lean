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

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文
第十一条　申请最低生活保障，由共同生活的家庭成员向户籍所在地的乡镇人民政府、街道办事处提出；家庭成员申请有困难的，村民委员会、居民委员会应当协助其提出申请。
乡镇人民政府、街道办事处应当自接到最低生活保障申请之日起十五个工作日内，通过入户调查、邻里访问、群众评议、信息核查等方式，对申请人的家庭收入状况、财产状况进行调查核实，提出初审意见，并在申请人所在村、社区公示七日后报县级人民政府民政部门审批。
县级人民政府民政部门应当自收到初审意见之日起五个工作日内予以审批。对符合条件的申请予以批准，并在申请人所在村、社区公布；对不符合条件的申请不予批准，并书面说明理由。
工作日数余量 · 「自接到最低生活保障申请之日起十五个工作日内」
-/
def check_f99aa438d81a_11 := remaining .workday 15
theorem rule_f99aa438d81a_11 (used : Nat) :
    (∃ r : Int, check_f99aa438d81a_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f99aa438d81a_11 .workday 14, check_f99aa438d81a_11 .workday 15, check_f99aa438d81a_11 .workday 16, check_f99aa438d81a_11 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文
第三十八条　对因特殊原因导致基本生活暂时出现严重困难但不属于本条例规定的其他社会救助范围，或者已接受其他社会救助但基本生活仍然困难的家庭，给予临时救助。
有下列情形之一的家庭，可以申请临时救助：
（一）因火灾、交通事故等意外事故，或者家庭成员突发大病等原因，导致基本生活暂时出现严重困难的家庭；
（二）因生活必需支出突然增加超出家庭承受能力，导致基本生活暂时出现严重困难的最低生活保障家庭和最低生活保障边缘家庭；
（三）县级以上人民政府规定的其他遭遇特殊困难的家庭。
任一情形 · 「有下列情形之一的家庭，可以申请临时救助：」
-/
def check_f99aa438d81a_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f99aa438d81a_38 (x1 x2 x3 : Bool) :
    check_f99aa438d81a_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f99aa438d81a_38, and_assoc]
example : (check_f99aa438d81a_38 false false false, check_f99aa438d81a_38 false false true, check_f99aa438d81a_38 true false false) =
    (false, true, true) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第十七条　省公安机关应当会同省药品监督管理、应急管理等部门，建立健全易制毒化学品企业和易制毒化学品分类管理制度。
本省对国务院《易制毒化学品管理条例》规定的第一类易制毒化学品、醋酸酐和溴素实行溯源管理制度，相关生产、经营、使用单位应当按照溯源管理规定，确保全过程信息真实、准确、完整和可追溯。溯源管理的具体办法由省公安机关会同省应急管理、药品监督管理、交通运输、商务等部门制定。
使用易制毒化学品的企业因转产、停产，需要在本省行政区域内转让国务院《易制毒化学品管理条例》规定的第二类、第三类易制毒化学品的，应当向具备受让资格的企业转让，并在转让协议签订之日起五日内，将转让的品种、数量和受让企业名称向所在地县（市、区）公安机关备案。
对尚未列入管制目录的具有成瘾性且易被滥用的或者可能用于制造毒品的物质，省公安机关应当会同省药品监督管理、应急管理、卫生健康等部门编制禁毒监控物质清单，加强相关产品流向监控和预警，防止其流向涉毒渠道。
高等学校、科研院所、医疗卫生、生物制药等单位发现尚未列入管制目录的具有成瘾性且易被滥用或者可能用于制造毒品的物质，应当及时向公安机关报告。
日数余量 · 「五日内」
-/
def check_45cded9256a2_17 := remaining .day 5
theorem rule_45cded9256a2_17 (used : Nat) :
    (∃ r : Int, check_45cded9256a2_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_45cded9256a2_17 .day 4, check_45cded9256a2_17 .day 5, check_45cded9256a2_17 .day 6, check_45cded9256a2_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第十九条　高等学校、科研院所、企业等单位从事化学品贸易、新化学物质合成、检验鉴定的，应当建立禁毒安全管理制度，采取有效的防范措施，防止易制毒化学品和禁毒监控物质流入涉毒渠道；利用核磁共振波谱仪等设施设备开展化合物分子结构检测的，应当实名登记送检人信息，配合公安机关进行数据监测和分析，并在检测后五日内通过数字化平台将送检人信息和检测结果向所在地县（市、区）公安机关备案。
出租或者转让反应釜、离心机等设施设备用于化工、医药产品生产、储存的单位，应当如实记录承租人或者受让人信息、出租期限、主要用途等情况，并自出租或者转让协议签订之日起五日内，通过数字化平台将出租、转让情况向所在地县（市、区）公安机关备案。
日数余量 · 「自出租或者转让协议签订之日起五日内」
-/
def check_45cded9256a2_19 := remaining .day 5
theorem rule_45cded9256a2_19 (used : Nat) :
    (∃ r : Int, check_45cded9256a2_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_45cded9256a2_19 .day 4, check_45cded9256a2_19 .day 5, check_45cded9256a2_19 .day 6, check_45cded9256a2_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第四十七条　违反本条例第十四条第三款规定，广播电视、电影、网络媒体、文艺演出等运营单位制作或者播出吸毒人员作为主创人员参与的相关节目，或者举办吸毒人员作为主创人员参与的文艺演出的，由网信、文化旅游、电影、广播电视等部门按照职责责令改正；拒不改正的，给予通报批评，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_45cded9256a2_47 := inBand 2000000 20000000
theorem rule_45cded9256a2_47 (fen : Nat) :
    check_45cded9256a2_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_45cded9256a2_47 1999999, check_45cded9256a2_47 2000000, check_45cded9256a2_47 20000000, check_45cded9256a2_47 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第四十八条　违反本条例第十六条第二款规定，生产、销售的产品或者产品的包装、标识含有毒品、毒品原植物的文字、图案等元素的，由市场监督管理、文化旅游等部门按照职责责令改正，没收违法所得；拒不改正的，处违法生产、销售产品货值金额百分之三十的罚款；货值金额无法计算的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_45cded9256a2_48 := inBand 1000000 10000000
theorem rule_45cded9256a2_48 (fen : Nat) :
    check_45cded9256a2_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_45cded9256a2_48 999999, check_45cded9256a2_48 1000000, check_45cded9256a2_48 10000000, check_45cded9256a2_48 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第四十九条　违反本条例第十七条第三款规定，转产、停产企业转让易制毒化学品未按规定将转让的品种、数量和受让企业名称备案的，由公安机关责令改正，给予警告；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_45cded9256a2_49 := inBand 2000000 10000000
theorem rule_45cded9256a2_49 (fen : Nat) :
    check_45cded9256a2_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_45cded9256a2_49 1999999, check_45cded9256a2_49 2000000, check_45cded9256a2_49 10000000, check_45cded9256a2_49 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第五十条　违反本条例第十八条第二款、第三款规定，由公安机关按照下列规定予以处罚：
（一）个人吸食、注射相关物质的，予以警告，可以并处二百元以上二千元以下罚款；
（二）教唆、诱导、强迫他人吸食、注射相关物质的，处二千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款；
（三）为个人吸食、注射相关物质提供场所、工具等条件的，对个人处二千元以上二万元以下罚款；对单位处三千元以上三万元以下罚款；情节严重的，责令停业整顿一个月至三个月；
（四）违反临时管制规定销售相关物质或者为其提供运送、仓储等帮助的，处一万元以上十万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_45cded9256a2_50 := inBand 20000 200000
theorem rule_45cded9256a2_50 (fen : Nat) :
    check_45cded9256a2_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_45cded9256a2_50 19999, check_45cded9256a2_50 20000, check_45cded9256a2_50 200000, check_45cded9256a2_50 200001) =
    (false, true, true, false) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第五十一条　违反本条例第十九条规定，高等学校、科研院所、企业等单位未按规定建立相关禁毒安全管理制度，未按规定将化合物分子结构检测的送检人信息和检测结果备案，或者未按规定将反应釜、离心机等设施设备的出租或者转让情况备案的，由公安机关责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_45cded9256a2_51 := inBand 1000000 5000000
theorem rule_45cded9256a2_51 (fen : Nat) :
    check_45cded9256a2_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_45cded9256a2_51 999999, check_45cded9256a2_51 1000000, check_45cded9256a2_51 5000000, check_45cded9256a2_51 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第五十二条　违反本条例第二十二条第二款规定，旅馆（含民宿、网约房）、酒吧、网吧、洗浴、健身等场所，未按规定在显著位置设置禁毒警示标志、公布举报方式、对从业人员进行毒品预防教育和识毒防毒知识培训的，或者未按规定建立内部巡查制度、履行巡查义务的，发现涉毒可疑情况未立即报告并协助调查的，由公安机关责令改正，给予警告；拒不改正的，处一万元以上五万元以下罚款；情节严重的，可以并处责令停业整顿一个月至三个月。
违反本条例第二十二条第三款规定，物业服务企业和出租房屋所有人、实际管理人发现涉毒可疑情况未立即报告并协助调查的，由公安机关给予警告，对个人可以处五百元以上五千元以下罚款，对单位可以处五千元以上三万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_45cded9256a2_52 := inBand 1000000 5000000
theorem rule_45cded9256a2_52 (fen : Nat) :
    check_45cded9256a2_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_45cded9256a2_52 999999, check_45cded9256a2_52 1000000, check_45cded9256a2_52 5000000, check_45cded9256a2_52 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文
第五十三条　违反本条例第三十八条规定，用人单位对涉及公共安全的岗位人员未按规定实施吸毒录用筛查或者吸毒定期筛查、违反规定录用或者未按规定调离岗位的，由公安机关责令限期改正，给予警告；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_45cded9256a2_53 := inBand 2000000 10000000
theorem rule_45cded9256a2_53 (fen : Nat) :
    check_45cded9256a2_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_45cded9256a2_53 1999999, check_45cded9256a2_53 2000000, check_45cded9256a2_53 10000000, check_45cded9256a2_53 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文
第七十八条　受委托的组织或者个人在科技计划项目评审、科技成果鉴定或者评奖等评审活动中有下列情形之一的，记入科研诚信档案，有关部门和单位在规定的期限内不得委托其从事评审、鉴定、评奖等工作：
（一）提供虚假意见或者在学术评审中存在利益关系，影响客观、公正评审工作，造成不良后果的；
（二）泄露科学技术秘密或者评审信息的；
（三）抄袭、剽窃评审对象科技成果的；
（四）泄露商业秘密或者个人隐私的；
（五）其他违反评审规定造成不良影响的情形。
任一情形 · 「受委托的组织或者个人在科技计划项目评审、科技成果鉴定或者评奖等评审活动中有下列情形之一的，记入科研诚信档案，有关部门和单位在规定的期限内不得委托其从事评审、鉴定、评奖等工作：」
-/
def check_84498656d85e_78 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_84498656d85e_78 (x1 x2 x3 x4 x5 : Bool) :
    check_84498656d85e_78 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_84498656d85e_78, and_assoc]
example : (check_84498656d85e_78 false false false false false, check_84498656d85e_78 false false false false true, check_84498656d85e_78 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文
第八十一条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_84498656d85e_81 := reached 20231201
theorem rule_84498656d85e_81 (d : Nat) (h : check_84498656d85e_81 d) (later : Nat) (le : d ≤ later) :
    check_84498656d85e_81 later := reached_later h le
example : ¬ check_84498656d85e_81 20231130 ∧ check_84498656d85e_81 20231201 := by
  unfold check_84498656d85e_81 reached
  decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文
第五十一条　县级以上人民政府未依照本条例规定落实粮食安全保障责任，有下列情形之一的，由上级人民政府责令改正，通报批评，并对相关责任人员依法给予处分：
（一）地方粮食储备和粮食风险基金未达到省人民政府确定规模的；
（二）擅自拆除、迁移、置换国有粮食流通基础设施或者改变其用途的；
（三）出现粮食紧急情况时未及时采取有效措施，造成粮食价格异常波动、抢购、断供等社会不稳定事件的；
（四）其他不落实粮食安全保障责任的情形。
任一情形 · 「县级以上人民政府未依照本条例规定落实粮食安全保障责任，有下列情形之一的，由上级人民政府责令改正，通报批评，并对相关责任人员依法给予处分：」
-/
def check_eb63b04da706_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_eb63b04da706_51 (x1 x2 x3 x4 : Bool) :
    check_eb63b04da706_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_eb63b04da706_51, and_assoc]
example : (check_eb63b04da706_51 false false false false, check_eb63b04da706_51 false false false true, check_eb63b04da706_51 true false false false) =
    (false, true, true) := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文
第五十二条　县级以上人民政府粮食行政主管部门或者其他有关部门及其工作人员违反本条例规定，有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评，并对主要负责人、负有责任的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定履行监督检查职责，对违法行为不及时制止和处理的；
（二）未按照规定及时下达地方储备粮收储计划，造成地方粮食储备规模不落实的；
（三）未按照规定及时下达地方储备粮轮换计划，造成地方储备粮变质的；
（四）未经批准擅自动用地方储备粮的；
（五）挤占、截留、挪用粮食风险基金的；
（六）未按照规定及时落实粮食市场调控措施，造成粮食市场和社会不稳定的；
（七）其他徇私舞弊、玩忽职守、滥用职权的情形。
任一情形 · 「县级以上人民政府粮食行政主管部门或者其他有关部门及其工作人员违反本条例规定，有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评，并对主要负责人、负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_eb63b04da706_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_eb63b04da706_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_eb63b04da706_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_eb63b04da706_52, and_assoc]
example : (check_eb63b04da706_52 false false false false false false false, check_eb63b04da706_52 false false false false false false true, check_eb63b04da706_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文
第五十六条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_eb63b04da706_56 := reached 20190101
theorem rule_eb63b04da706_56 (d : Nat) (h : check_eb63b04da706_56 d) (later : Nat) (le : d ≤ later) :
    check_eb63b04da706_56 later := reached_later h le
example : ¬ check_eb63b04da706_56 20181231 ∧ check_eb63b04da706_56 20190101 := by
  unfold check_eb63b04da706_56 reached
  decide

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文
第三十条　本条例自2019年12月1日起施行。
施行日 · 「本条例自2019年12月1日起施行。」
-/
def check_66259d4643ca_30 := reached 20191201
theorem rule_66259d4643ca_30 (d : Nat) (h : check_66259d4643ca_30 d) (later : Nat) (le : d ≤ later) :
    check_66259d4643ca_30 later := reached_later h le
example : ¬ check_66259d4643ca_30 20191130 ∧ check_66259d4643ca_30 20191201 := by
  unfold check_66259d4643ca_30 reached
  decide

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文
第五十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_a0a93f3d2fce_53 := reached 20240701
theorem rule_a0a93f3d2fce_53 (d : Nat) (h : check_a0a93f3d2fce_53 d) (later : Nat) (le : d ≤ later) :
    check_a0a93f3d2fce_53 later := reached_later h le
example : ¬ check_a0a93f3d2fce_53 20240630 ∧ check_a0a93f3d2fce_53 20240701 := by
  unfold check_a0a93f3d2fce_53 reached
  decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第四十四条　违反本条例第十一条第三款规定，建设单位未安装建筑用能分项计量及数据采集传输装置的，由县级以上人民政府城乡建设主管部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1084ab218d70_44 := inBand 5000000 10000000
theorem rule_1084ab218d70_44 (fen : Nat) :
    check_1084ab218d70_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1084ab218d70_44 4999999, check_1084ab218d70_44 5000000, check_1084ab218d70_44 10000000, check_1084ab218d70_44 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第四十五条　违反本条例第十六条规定，建设单位有下列情形之一的，由县级以上人民政府城乡建设主管部门责令限期改正，处民用建筑项目施工合同价款百分之二以上百分之四以下罚款：
（一）未对民用建筑围护结构、节能和节水设施设备等是否符合施工图设计文件要求和绿色建筑强制性标准进行查验的；
（二）民用建筑围护结构、节能和节水设施设备等不符合施工图设计文件要求或者绿色建筑强制性标准通过竣工验收的；
（三）未进行建筑能效测评或者测评结果不合格通过竣工验收的。
任一情形 · 「违反本条例第十六条规定，建设单位有下列情形之一的，由县级以上人民政府城乡建设主管部门责令限期改正，处民用建筑项目施工合同价款百分之二以上百分之四以下罚款：」
-/
def check_1084ab218d70_45 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1084ab218d70_45 (x1 x2 x3 : Bool) :
    check_1084ab218d70_45 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1084ab218d70_45, and_assoc]
example : (check_1084ab218d70_45 false false false, check_1084ab218d70_45 false false true, check_1084ab218d70_45 true false false) =
    (false, true, true) := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第四十六条　违反本条例第十六条第二款规定，民用建筑节能评估机构或者建设单位出具虚假或者严重失实的建筑能效测评报告的，由县级以上人民政府城乡建设主管部门责令限期改正，没收违法所得，并处五万元以上十万元以下罚款；节能评估机构和负有责任的评估人员自受处罚后三年内所编制或者参与编制的建筑能效测评报告，不得作为竣工验收的依据。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1084ab218d70_46 := inBand 5000000 10000000
theorem rule_1084ab218d70_46 (fen : Nat) :
    check_1084ab218d70_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1084ab218d70_46 4999999, check_1084ab218d70_46 5000000, check_1084ab218d70_46 10000000, check_1084ab218d70_46 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第四十七条　违反本条例第十九条规定，房地产开发企业在商品房销售合同、商品房质量保证书、商品房使用说明书中未载明所销售房屋的绿色建筑等级、相应技术措施，或者节能、节水工程和设施设备的保修期限、保护要求等内容的，由县级以上人民政府城乡建设主管部门责令限期改正，逾期未改正的，处三万元以上五万元以下罚款；对以上信息作虚假宣传的，处五万元以上二十万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_1084ab218d70_47 := inBand 3000000 5000000
theorem rule_1084ab218d70_47 (fen : Nat) :
    check_1084ab218d70_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_1084ab218d70_47 2999999, check_1084ab218d70_47 3000000, check_1084ab218d70_47 5000000, check_1084ab218d70_47 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文
第四十八条　违反本条例第二十二条第二款规定,
公共建筑所有权人、使用人未将建筑用能分项计量及数据采集传输装置接入公共建筑运行能耗监管信息平台，或者未能保证该装置运行正常的，由县级以上人民政府城乡建设主管部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1084ab218d70_48 := inBand 5000000 10000000
theorem rule_1084ab218d70_48 (fen : Nat) :
    check_1084ab218d70_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1084ab218d70_48 4999999, check_1084ab218d70_48 5000000, check_1084ab218d70_48 10000000, check_1084ab218d70_48 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第十二条　用人单位应当自依法成立之日起三十日内，向社会保险经办机构办理职工基本养老保险登记手续。城镇个体劳动者应当按规定向社会保险经办机构办理职工基本养老保险登记手续。用人单位、城镇个体劳动者在办理税务登记的同时，向地方税务机关办理职工基本养老保险缴费登记手续。
用人单位在办理职工基本养老保险注册登记后增员或者减员的，应当自增员或者减员之日起三十日内，向社会保险经办机构办理职工增减登记手续。社会保险经办机构应当将用人单位基本养老保险登记情况及时告知地方税务机关。
日数余量 · 「自依法成立之日起三十日内」
-/
def check_e81b1a594a42_12 := remaining .day 30
theorem rule_e81b1a594a42_12 (used : Nat) :
    (∃ r : Int, check_e81b1a594a42_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e81b1a594a42_12 .day 29, check_e81b1a594a42_12 .day 30, check_e81b1a594a42_12 .day 31, check_e81b1a594a42_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第五十条　用人单位违反本条例规定，未在规定期限内办理基本养老保险登记、变更登记或者注销登记手续，或者未按规定申报应缴纳的基本养老保险费数额、代扣代缴职工应缴纳的基本养老保险费的，由劳动保障行政部门或者地方税务机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员可以处一千元以上五千元以下的罚款；情节特别严重的，对直接负责的主管人员和其他直接责任人员可以处五千元以上一万元以下的罚款。
城镇个体劳动者违反本条例规定，未按规定办理基本养老保险登记手续的，由劳动保障行政部门或者地方税务机关责令限期改正；逾期不改正的，予以警告，可以处二百元以上五百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_e81b1a594a42_50 := inBand 100000 500000
theorem rule_e81b1a594a42_50 (fen : Nat) :
    check_e81b1a594a42_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e81b1a594a42_50 99999, check_e81b1a594a42_50 100000, check_e81b1a594a42_50 500000, check_e81b1a594a42_50 500001) =
    (false, true, true, false) := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第五十二条　违反本条例规定，不缴或者欠缴基本养老保险费的，由地方税务机关依法责令限期缴纳，并自欠缴之日起按日加收欠缴费额千分之二的滞纳金。逾期拒不缴纳的，对用人单位处以不缴或者欠缴费额百分之五十以上二倍以下的罚款；对用人单位直接负责的主管人员和其他直接责任人员处以五千元以上二万元以下罚款。
滞纳金并入基本养老保险基金。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e81b1a594a42_52 := inBand 500000 2000000
theorem rule_e81b1a594a42_52 (fen : Nat) :
    check_e81b1a594a42_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e81b1a594a42_52 499999, check_e81b1a594a42_52 500000, check_e81b1a594a42_52 2000000, check_e81b1a594a42_52 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文
第五十五条　职工因缴纳基本养老保险费与单位发生争议的，可以向当地劳动争议仲裁委员会申请仲裁，对仲裁裁决不服的，可以在收到仲裁裁决之日起十五日内向人民法院提起诉讼。
日数余量 · 「十五日内」
-/
def check_e81b1a594a42_55 := remaining .day 15
theorem rule_e81b1a594a42_55 (used : Nat) :
    (∃ r : Int, check_e81b1a594a42_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e81b1a594a42_55 .day 14, check_e81b1a594a42_55 .day 15, check_e81b1a594a42_55 .day 16, check_e81b1a594a42_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第二十四条　禁止下列侵占、损害航道的行为：
（一）在航道内种植植物、设置水生物养殖设施或者张网捕捞的；
（二）向航道内倾倒垃圾、砂石、泥土（浆）以及其他废弃物的；
（三）在通航建筑物及其引航道或者船舶调度区内从事货物装卸、水上加油、船舶维修等影响通航建筑物正常运行的；
（四）在依法划定并公告的航道设施安全保护范围内采挖砂石、取土、爆破的；
（五）违反禁行或者限行规定行驶船舶的；
（六）其他侵占、损害航道的行为。
禁止行为 · 「禁止下列侵占、损害航道的行为：」
-/
def check_ca370df2a79b_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ca370df2a79b_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ca370df2a79b_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ca370df2a79b_24, and_assoc]
example : (check_ca370df2a79b_24 false false false false false false, check_ca370df2a79b_24 false false false false false true, check_ca370df2a79b_24 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第四十一条　违反本条例第二十四条第一项、第二项规定，在航道内种植植物、设置水生物养殖设施、张网捕捞或者向航道内倾倒垃圾、砂石、泥土（浆）等废弃物的，由航道主管部门责令限期清除，对单位处五万元以下罚款，对个人处二千元以下罚款；逾期不清除的，由航道主管部门或者其依法委托的第三人代为清除，所需费用由责任者承担；造成损失的，依法承担赔偿责任。
违反本条例第二十四条第四项规定，在依法划定并公告的航道设施安全保护范围内非法采挖砂石、取土、爆破的，由航道主管部门责令停止违法行为，没收违法所得，可以扣押或者没收采砂船舶，并处五万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_ca370df2a79b_41 := inBand 5000000 30000000
theorem rule_ca370df2a79b_41 (fen : Nat) :
    check_ca370df2a79b_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_ca370df2a79b_41 4999999, check_ca370df2a79b_41 5000000, check_ca370df2a79b_41 30000000, check_ca370df2a79b_41 30000001) =
    (false, true, true, false) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第四十二条　建设单位违反本条例第三十条第一款规定，未经航道主管部门同意修建临时跨航道建筑物，或者未按照批准的技术要求修建临时跨航道建筑物的，由航道主管部门处二万元以上二十万元以下罚款；尚可采取改正措施的，责令限期改正；无法采取改正措施或者逾期不改正的，责令限期拆除。
建设单位逾期拒不拆除的，由航道主管部门申请人民法院强制拆除。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_ca370df2a79b_42 := inBand 2000000 20000000
theorem rule_ca370df2a79b_42 (fen : Nat) :
    check_ca370df2a79b_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ca370df2a79b_42 1999999, check_ca370df2a79b_42 2000000, check_ca370df2a79b_42 20000000, check_ca370df2a79b_42 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第四十三条　建设单位违反本条例第三十一条第二款规定，未经航道主管部门同意，修建涉航建筑物断航施工的，由航道主管部门责令限期改正，处五千元以上五万元以下罚款；逾期不改正的，由航道主管部门或者其依法委托的第三人代为改正，所需费用由责任者承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_ca370df2a79b_43 := inBand 500000 5000000
theorem rule_ca370df2a79b_43 (fen : Nat) :
    check_ca370df2a79b_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ca370df2a79b_43 499999, check_ca370df2a79b_43 500000, check_ca370df2a79b_43 5000000, check_ca370df2a79b_43 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文
第四十六条　县级以上人民政府交通运输、自然资源、水行政、港口等部门及其工作人员违反本条例规定，有下列行为之一的，按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依法实施行政许可的；
（二）不依法履行有关管理职责，导致严重影响航道畅通的；
（三）违法实施行政处罚或者监督检查的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「县级以上人民政府交通运输、自然资源、水行政、港口等部门及其工作人员违反本条例规定，有下列行为之一的，按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_ca370df2a79b_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ca370df2a79b_46 (x1 x2 x3 x4 : Bool) :
    check_ca370df2a79b_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ca370df2a79b_46, and_assoc]
example : (check_ca370df2a79b_46 false false false false, check_ca370df2a79b_46 false false false true, check_ca370df2a79b_46 true false false false) =
    (false, true, true) := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文
第五十三条　公共场所的经营者违反本条例第二十八条规定，不配合有关部门对服务人员落实防治艾滋病的行为干预措施的，由县级以上人民政府卫生健康主管部门责令限期改正，可处五百元以上五千元以下罚款。
公共场所的经营者违反本条例第二十八条规定，对可能造成艾滋病传播的公用物品和器具未进行严格消毒，不符合国家卫生标准和要求的，由县级以上人民政府卫生健康主管部门责令限期改正，可处五千元以上二万元以下罚款；情节严重的，责令停业整顿，直至由原发证部门依法吊销执业许可证件。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c27d52a2c860_53 := inBand 50000 500000
theorem rule_c27d52a2c860_53 (fen : Nat) :
    check_c27d52a2c860_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c27d52a2c860_53 49999, check_c27d52a2c860_53 50000, check_c27d52a2c860_53 500000, check_c27d52a2c860_53 500001) =
    (false, true, true, false) := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文
第五十四条　医疗卫生机构违反本条例第三十二条第一款规定，未对医疗器械进行严格消毒，不符合国家卫生标准和要求的，由县级以上人民政府卫生健康主管部门责令限期改正，可处五千元以上二万元以下罚款；对负有责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c27d52a2c860_54 := inBand 500000 2000000
theorem rule_c27d52a2c860_54 (fen : Nat) :
    check_c27d52a2c860_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c27d52a2c860_54 499999, check_c27d52a2c860_54 500000, check_c27d52a2c860_54 2000000, check_c27d52a2c860_54 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第十二条　申领蚕种生产许可证的，应当具备下列条件：
（一）具有固定的生产基地；从事原原母种、原原种、原种生产的，应当具有隔离的生产环境、桑园；
（二）具有相应的生产和质量检验设备；从事蚕种冷藏、浸酸的，应当具有专用的冷库与浸酸设备；
（三）具有相应的专业技术人员；从事原原母种、原原种、原种生产的，应当具有蚕桑专业高级职称并熟悉种性保持的技术人员；从事冷藏、浸酸的，应当具有蚕桑专业中级以上职称并从事该项工作五年以上的技术人员；
（四）具备有效控制家蚕微粒子病的制度和措施；
（五）生产一代杂交种的，应当具有不少于五万张的年生产能力；
（六）法律、法规规定的其他条件。
全部条件 · 「申领蚕种生产许可证的，应当具备下列条件：」
-/
def check_ea62e8493e30_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_ea62e8493e30_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ea62e8493e30_12 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_ea62e8493e30_12, and_assoc]
example : (check_ea62e8493e30_12 true true true true true true, check_ea62e8493e30_12 true true true true true false, check_ea62e8493e30_12 false true true true true true) =
    (true, false, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第十三条　申领蚕种经营许可证的，应当具备下列条件：
（一）具有相应的催青设施、质量检验设备；
（二）具有相应的专业技术人员和售后服务能力；
（三）法律、法规规定的其他条件。
全部条件 · 「申领蚕种经营许可证的，应当具备下列条件：」
-/
def check_ea62e8493e30_13 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_ea62e8493e30_13 (x1 x2 x3 : Bool) :
    check_ea62e8493e30_13 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_ea62e8493e30_13, and_assoc]
example : (check_ea62e8493e30_13 true true true, check_ea62e8493e30_13 true true false, check_ea62e8493e30_13 false true true) =
    (true, false, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第二十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收蚕种和违法所得，并处一万元以上五万元以下罚款；情节严重的，吊销生产、经营许可证：
（一）违反本条例第八条第三款规定，生产、经营或者推广未经审定或者审定未通过的蚕品种的；
（二）违反本条例第十八条第三款规定，销售未经检验、检疫或者检验、检疫不合格蚕种，或者使用虚假蚕种标识的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ea62e8493e30_27 := inBand 1000000 5000000
theorem rule_ea62e8493e30_27 (fen : Nat) :
    check_ea62e8493e30_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ea62e8493e30_27 999999, check_ea62e8493e30_27 1000000, check_ea62e8493e30_27 5000000, check_ea62e8493e30_27 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第二十八条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收违法所得，并处五千元以上三万元以下罚款；情节严重的，吊销生产、经营许可证：
（一）违反本条例第十条规定，未经适应性试养推广外省审定通过的蚕品种的；
（二）违反本条例第十五条第三款规定，转让、租借蚕种生产、经营许可证的；
（三）违反本条例第十六条第一款规定，违反蚕种生产、经营许可证的规定生产、经营蚕种的；
（四）违反本条例第十六条第二款规定，向无蚕种经营许可证单位和个人出售用于经营的蚕种的；
（五）违反本条例第十七条第一款规定，未按照生产技术规程和经营技术要求进行生产、经营的；
（六）违反本条例第二十二条第三款规定，送检样本弄虚作假的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_ea62e8493e30_28 := inBand 500000 3000000
theorem rule_ea62e8493e30_28 (fen : Nat) :
    check_ea62e8493e30_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_ea62e8493e30_28 499999, check_ea62e8493e30_28 500000, check_ea62e8493e30_28 3000000, check_ea62e8493e30_28 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第二十九条　违反本条例第十一条第二款规定，无蚕种生产、经营许可证从事蚕种生产、经营活动的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收蚕种和违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ea62e8493e30_29 := inBand 1000000 5000000
theorem rule_ea62e8493e30_29 (fen : Nat) :
    check_ea62e8493e30_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ea62e8493e30_29 999999, check_ea62e8493e30_29 1000000, check_ea62e8493e30_29 5000000, check_ea62e8493e30_29 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第三十一条　违反本条例第十八条第一款、第二款规定，销售的蚕种未附具蚕种检验合格证明、检疫合格证明及蚕种标识或者蚕种标识内容不全的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_ea62e8493e30_31 := inBand 50000 200000
theorem rule_ea62e8493e30_31 (fen : Nat) :
    check_ea62e8493e30_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ea62e8493e30_31 49999, check_ea62e8493e30_31 50000, check_ea62e8493e30_31 200000, check_ea62e8493e30_31 200001) =
    (false, true, true, false) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第三十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，并处二千元以上一万元以下罚款：
（一）违反本条例第十九条规定，未按照要求建立和保存生产、经营档案的；
（二）违反本条例第二十二条第二款规定，检验检疫机构未将检疫结果报告省农业农村主管部门的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，并处二千元以上一万元以下罚款：」
-/
def check_ea62e8493e30_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ea62e8493e30_32 (x1 x2 : Bool) :
    check_ea62e8493e30_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ea62e8493e30_32]
example : (check_ea62e8493e30_32 false false, check_ea62e8493e30_32 false true, check_ea62e8493e30_32 true false) =
    (false, true, true) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文
第三十三条　县级以上人民政府农业农村主管部门工作人员及其他依法履行蚕种管理职责的人员违反本条例规定，有下列行为之一的，依法给予处分：
（一）不依法核发蚕种生产、经营许可证的；
（二）生产、经营中出现可能影响蚕种供应的情形，不及时采取相应措施的；
（三）发现违法行为或者接到对违法行为的举报后不予查处的；
（四）违法实施行政处罚的；
（五）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「县级以上人民政府农业农村主管部门工作人员及其他依法履行蚕种管理职责的人员违反本条例规定，有下列行为之一的，依法给予处分：」
-/
def check_ea62e8493e30_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ea62e8493e30_33 (x1 x2 x3 x4 x5 : Bool) :
    check_ea62e8493e30_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ea62e8493e30_33, and_assoc]
example : (check_ea62e8493e30_33 false false false false false, check_ea62e8493e30_33 false false false false true, check_ea62e8493e30_33 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文
第二十二条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_ce53aa3e66e1_22 := reached 20200101
theorem rule_ce53aa3e66e1_22 (d : Nat) (h : check_ce53aa3e66e1_22 d) (later : Nat) (le : d ≤ later) :
    check_ce53aa3e66e1_22 later := reached_later h le
example : ¬ check_ce53aa3e66e1_22 20191231 ∧ check_ce53aa3e66e1_22 20200101 := by
  unfold check_ce53aa3e66e1_22 reached
  decide

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文
第九条　见义勇为人员有下列情形之一的，县级以上人民政府应当予以奖励：
（一）同违法犯罪行为作斗争，事迹突出的；
（二）主动协助公安、司法机关追捕犯罪嫌疑人或者脱逃犯，事迹突出的；
（三）在排除治安灾害事故中，事迹突出的；
（四）在与突发性自然灾害作斗争中，事迹突出的；
（五）其他符合本条例第二条第二款规定，事迹突出的。
任一情形 · 「见义勇为人员有下列情形之一的，县级以上人民政府应当予以奖励：」
-/
def check_a218555e218d_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a218555e218d_9 (x1 x2 x3 x4 x5 : Bool) :
    check_a218555e218d_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a218555e218d_9, and_assoc]
example : (check_a218555e218d_9 false false false false false, check_a218555e218d_9 false false false false true, check_a218555e218d_9 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文
第二十一条　有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第十五条规定，推诿、拒绝或者拖延救治见义勇为受伤人员的；
（二）违反本条例第十三条、第二十条规定，对有关人员未予保密或者保护，造成严重后果的；
（三）在确认、奖励、保障见义勇为人员工作中，推诿、拖延造成恶劣影响或者弄虚作假、徇私舞弊的；
（四）打击、报复、诬陷见义勇为人员的。
任一情形 · 「有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a218555e218d_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a218555e218d_21 (x1 x2 x3 x4 : Bool) :
    check_a218555e218d_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a218555e218d_21, and_assoc]
example : (check_a218555e218d_21 false false false false, check_a218555e218d_21 false false false true, check_a218555e218d_21 true false false false) =
    (false, true, true) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第九条　制造、修理计量器具，应当具备下列条件：
（一）有与所制造、修理的计量器具相适应的固定场所和设施；
（二）有与所制造、修理的计量器具相适应的技术人员和检验人员；
（三）有保证所制造、修理的计量器具量值准确的检验条件；
（四）有相应的质量管理制度和计量管理制度；
（五）国家规定的其他条件。
全部条件 · 「制造、修理计量器具，应当具备下列条件：」
-/
def check_1bc26374fed5_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_1bc26374fed5_9 (x1 x2 x3 x4 x5 : Bool) :
    check_1bc26374fed5_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_1bc26374fed5_9, and_assoc]
example : (check_1bc26374fed5_9 true true true true true, check_1bc26374fed5_9 true true true true false, check_1bc26374fed5_9 false true true true true) =
    (true, false, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第十三条　任何单位和个人不得有下列行为：
（一）制造、销售国家明令淘汰或者禁止使用的计量器具；
（二）制造、销售无企业名称、地址的计量器具，或者销售无合格证（印）的计量器具；
（三）制造已取得型式批准的计量器具，擅自改变产品结构、关键零部件等，导致原批准的型式发生变更；
（四）为计量器具增加作弊装置或者作弊功能；
（五）破坏计量检定封签（印）或者防作弊装置；
（六）伪造、盗用、倒卖计量检定证（印）或者计量校准报告；
（七）法律、法规规定的其他禁止性行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_1bc26374fed5_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1bc26374fed5_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1bc26374fed5_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1bc26374fed5_13, and_assoc]
example : (check_1bc26374fed5_13 false false false false false false false, check_1bc26374fed5_13 false false false false false false true, check_1bc26374fed5_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第十五条　申请强制检定授权，应当具备下列条件：
（一）有法人资格或者经法人授权；
（二）有与申请授权项目相适应且经考核合格的计量标准和配套设备；
（三）有保证计量检定工作正常进行的工作环境和设施；
（四）有掌握专业知识和计量检定技术且经考核合格的计量专业技术人员；
（五）有相应的管理体系。
计量主管部门应当自受理申请之日起二十个工作日内完成审核。对经审核符合条件的，核发计量授权证书，并在计量授权证书上载明授权范围；不符合条件的，不予授权并书面说明理由。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_1bc26374fed5_15 := remaining .workday 20
theorem rule_1bc26374fed5_15 (used : Nat) :
    (∃ r : Int, check_1bc26374fed5_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_1bc26374fed5_15 .workday 19, check_1bc26374fed5_15 .workday 20, check_1bc26374fed5_15 .workday 21, check_1bc26374fed5_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第二十条　计量检定机构实施强制检定，应当执行计量检定规程，不得伪造检定数据。对检定合格的计量器具，出具检定证书、加贴检定合格证或者加盖检定合格印；不合格的，出具检定结果通知书或者注销原检定合格证（印）。
当事人对强制检定结果有异议的，可以自收到强制检定结果之日起十五日内向所在地设区的市计量主管部门申请复检。
日数余量 · 「自收到强制检定结果之日起十五日内」
-/
def check_1bc26374fed5_20 := remaining .day 15
theorem rule_1bc26374fed5_20 (used : Nat) :
    (∃ r : Int, check_1bc26374fed5_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1bc26374fed5_20 .day 14, check_1bc26374fed5_20 .day 15, check_1bc26374fed5_20 .day 16, check_1bc26374fed5_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第二十二条　向社会提供计量校准服务的机构（包括其设立的向社会提供计量校准服务的分支机构，以下统称计量校准机构）应当依法建立相关计量标准，经计量主管部门考核合格。
企业、事业单位和省有关部门可以建立本单位使用的计量标准用于内部计量校准；但是，其最高计量标准应当经计量主管部门考核合格。
计量主管部门应当自接到计量标准考核申请之日起二十个工作日内完成考核。对经考核合格的，核发计量标准考核证书；不合格的，应当书面告知并说明理由。
工作日数余量 · 「自接到计量标准考核申请之日起二十个工作日内」
-/
def check_1bc26374fed5_22 := remaining .workday 20
theorem rule_1bc26374fed5_22 (used : Nat) :
    (∃ r : Int, check_1bc26374fed5_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_1bc26374fed5_22 .workday 19, check_1bc26374fed5_22 .workday 20, check_1bc26374fed5_22 .workday 21, check_1bc26374fed5_22 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第二十三条　计量校准机构在首次承接计量校准业务前，应当将其场所、设施、专业技术人员配备情况以及计量标准考核证书报设区的市计量主管部门备案；省外计量校准机构到本省承接计量校准业务的，应当向省计量主管部门备案。备案内容发生变更的，计量校准机构应当自变更之日起三十日内重新备案。
接受备案的计量主管部门应当定期将备案的计量校准机构名录及其计量标准考核范围向社会公布。
日数余量 · 「自变更之日起三十日内」
-/
def check_1bc26374fed5_23 := remaining .day 30
theorem rule_1bc26374fed5_23 (used : Nat) :
    (∃ r : Int, check_1bc26374fed5_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1bc26374fed5_23 .day 29, check_1bc26374fed5_23 .day 30, check_1bc26374fed5_23 .day 31, check_1bc26374fed5_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第二十五条　计量校准机构不得有下列行为：
（一）超出计量标准考核范围开展计量校准；
（二）对实行强制检定的计量器具开展计量校准；
（三）伪造、涂改、出借、转让有关计量证书；
（四）法律、法规规定的其他禁止性行为。
禁止行为 · 「计量校准机构不得有下列行为：」
-/
def check_1bc26374fed5_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1bc26374fed5_25 (x1 x2 x3 x4 : Bool) :
    check_1bc26374fed5_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1bc26374fed5_25, and_assoc]
example : (check_1bc26374fed5_25 false false false false, check_1bc26374fed5_25 false false false true, check_1bc26374fed5_25 true false false false) =
    (false, true, true) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第三十八条　任何单位和个人有权向计量主管部门举报或者投诉计量违法行为。
计量主管部门应当向社会公开举报、投诉的受理方式。对属于本部门职责范围的举报、投诉，应当自接到举报、投诉之日起十个工作日内作出处理决定并答复当事人；对不属于本部门职责范围的，应当在三个工作日内移送有权处理的部门、单位办理，并告知当事人。需要检定、检测的，检定、检测的时间不计入处理期限。
工作日数余量 · 「自接到举报、投诉之日起十个工作日内」
-/
def check_1bc26374fed5_38 := remaining .workday 10
theorem rule_1bc26374fed5_38 (used : Nat) :
    (∃ r : Int, check_1bc26374fed5_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1bc26374fed5_38 .workday 9, check_1bc26374fed5_38 .workday 10, check_1bc26374fed5_38 .workday 11, check_1bc26374fed5_38 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十条　违反本条例第十三条规定，有下列行为之一的，由计量主管部门按照下列规定予以处罚；有违法所得的，并处没收违法所得：
（一）违反第三项规定，制造已取得型式批准的计量器具，擅自改变产品结构、关键零部件等，导致原批准的型式发生变更的，责令限期改正；逾期不改正的，没收违法制造的计量器具，并处违法制造计量器具货值金额一倍以上三倍以下罚款；情节严重的，由发证机关吊销计量器具型式批准证书；
（二）违反第四项规定，为计量器具增加作弊装置或者作弊功能的，没收计量器具，并按照每台（件）计量器具五千元以上五万元以下的标准处以罚款；对取得型式批准证书的计量器具新产品，制造过程中为计量器具增加作弊装置或者作弊功能的，由发证机关并处吊销计量器具型式批准证书；
（三）违反第五项规定，破坏计量检定封签（印）或者防作弊装置的，责令改正，按照每台（件）计量器具三千元以上一万元以下的标准处以罚款；
（四）违反第六项规定，伪造、盗用、倒卖计量校准报告的，责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1bc26374fed5_40 := inBand 1000000 5000000
theorem rule_1bc26374fed5_40 (fen : Nat) :
    check_1bc26374fed5_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1bc26374fed5_40 999999, check_1bc26374fed5_40 1000000, check_1bc26374fed5_40 5000000, check_1bc26374fed5_40 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十一条　违反本条例第十四条规定，未经计量主管部门授权，擅自从事计量器具强制检定的，由计量主管部门责令停止违法行为，没收违法所得，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_1bc26374fed5_41 := inBand 3000000 10000000
theorem rule_1bc26374fed5_41 (fen : Nat) :
    check_1bc26374fed5_41 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1bc26374fed5_41 2999999, check_1bc26374fed5_41 3000000, check_1bc26374fed5_41 10000000, check_1bc26374fed5_41 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十二条　计量检定机构违反本条例规定，有下列行为之一的，由计量主管部门责令改正，处三万元以上十万元以下罚款；有违法所得的，并处没收违法所得；情节严重的，由原授权单位撤销授权：
（一）违反第十六条第二款规定，超出授权范围开展强制检定的；
（二）违反第二十条第一款规定，违反计量检定规程进行计量检定或者伪造检定数据的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_1bc26374fed5_42 := inBand 3000000 10000000
theorem rule_1bc26374fed5_42 (fen : Nat) :
    check_1bc26374fed5_42 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_1bc26374fed5_42 2999999, check_1bc26374fed5_42 3000000, check_1bc26374fed5_42 10000000, check_1bc26374fed5_42 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十三条　供水、供电、供气单位违反本条例第十八条第一款规定，未按照规定期限更换计量器具的，由计量主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_1bc26374fed5_43 := inBand 1000000 3000000
theorem rule_1bc26374fed5_43 (fen : Nat) :
    check_1bc26374fed5_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_1bc26374fed5_43 999999, check_1bc26374fed5_43 1000000, check_1bc26374fed5_43 3000000, check_1bc26374fed5_43 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十四条　计量校准机构违反本条例，有下列行为之一的，由计量主管部门责令改正，处一万元以上五万元以下罚款；有违法所得的，并处没收违法所得：
（一）违反第二十二条第一款规定，未建立相关计量标准或者相关计量标准未经考核合格用于计量校准的；
（二）违反第二十四条规定，不按照计量校准规范进行计量校准的；
（三）违反第二十五条规定，超出计量标准考核范围开展计量校准、对实行强制检定的计量器具开展计量校准或者伪造、涂改、出借、转让有关计量证书的；
（四）违反第二十六条规定，在本省行政区域内设立的代表处、办事处等机构开展计量校准或者以计量校准机构的名义出具计量校准报告的。
计量校准机构违反本条例第二十三条第一款规定，未按照规定向计量主管部门备案的，由计量主管部门责令限期补办备案手续；逾期不补办的，由计量主管部门处五千元罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1bc26374fed5_44 := inBand 1000000 5000000
theorem rule_1bc26374fed5_44 (fen : Nat) :
    check_1bc26374fed5_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1bc26374fed5_44 999999, check_1bc26374fed5_44 1000000, check_1bc26374fed5_44 5000000, check_1bc26374fed5_44 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十五条　违反本条例第二十二条第二款规定，企业、事业单位和省有关部门的最高计量标准，未经计量主管部门考核合格用于内部计量校准的，由计量主管部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_1bc26374fed5_45 := inBand 100000 500000
theorem rule_1bc26374fed5_45 (fen : Nat) :
    check_1bc26374fed5_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1bc26374fed5_45 99999, check_1bc26374fed5_45 100000, check_1bc26374fed5_45 500000, check_1bc26374fed5_45 500001) =
    (false, true, true, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十六条　违反本条例第二十七条第一款规定，商品或者服务的结算量值与实际量值的误差超出国家或者本省规定范围的，由计量主管部门责令改正；拒不改正的，没收违法所得，可以并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1bc26374fed5_46 := inBand 200000 2000000
theorem rule_1bc26374fed5_46 (fen : Nat) :
    check_1bc26374fed5_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1bc26374fed5_46 199999, check_1bc26374fed5_46 200000, check_1bc26374fed5_46 2000000, check_1bc26374fed5_46 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文
第四十七条　计量主管部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法律、行政法规和本条例规定的权限和程序实施行政许可的；
（二）发现计量违法行为或者接到对计量违法行为的举报、投诉后不依法进行查处的；
（三）违法实施监督检查和行政处罚的；
（四）泄露当事人商业秘密的；
（五）未定期公布计量器具强制检定结果或者计量监督检查信息的；
（六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「计量主管部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1bc26374fed5_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1bc26374fed5_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1bc26374fed5_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1bc26374fed5_47, and_assoc]
example : (check_1bc26374fed5_47 false false false false false false, check_1bc26374fed5_47 false false false false false true, check_1bc26374fed5_47 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文
第十一条　城镇违法建筑有下列情形之一的，应当认定为国土空间规划法律、法规规定的无法采取改正措施消除影响，由自然资源主管部门责令限期拆除（含局部拆除，下同），依法处以罚款：
（一）未依法取得建设工程规划许可，且不符合城镇详细规划的强制性内容或者超过规划条件确定的容积率、建筑密度、建筑高度的；
（二）超过建设工程规划许可确定的建筑面积（计算容积率部分）或者建筑高度，且超出《浙江省城乡规划条例》规定的合理误差范围的；
（三）在已竣工验收的建设工程用地范围内擅自新建、搭建，或者利用建设工程擅自新建、搭建的；
（四）存在建筑安全隐患、影响相邻建筑安全，或者导致相邻建筑的通风、采光、日照无法满足国家和省有关强制性标准的；
（五）侵占城镇道路、消防通道、广场、公共绿地等公共设施、公共场所用地的；
（六）其他应当认定为无法采取改正措施消除影响的情形。
任一情形 · 「城镇违法建筑有下列情形之一的，应当认定为国土空间规划法律、法规规定的无法采取改正措施消除影响，由自然资源主管部门责令限期拆除（含局部拆除，下同），依法处以罚款：」
-/
def check_da4b94333363_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_da4b94333363_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_da4b94333363_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_da4b94333363_11, and_assoc]
example : (check_da4b94333363_11 false false false false false false, check_da4b94333363_11 false false false false false true, check_da4b94333363_11 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文
第二十五条　县级以上人民政府及其自然资源主管部门、其他有关部门以及乡镇人民政府、街道办事处有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依照法律、法规和本规定履行监督检查职责或者发现违法建筑未依法处置，造成严重后果的；
（二）违反本规定第二十三条第一款规定，为单位或者个人以违法建筑作为生产、经营场所办理相关证照、登记或者备案手续，造成严重后果的；
（三）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「县级以上人民政府及其自然资源主管部门、其他有关部门以及乡镇人民政府、街道办事处有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_da4b94333363_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_da4b94333363_25 (x1 x2 x3 : Bool) :
    check_da4b94333363_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_da4b94333363_25, and_assoc]
example : (check_da4b94333363_25 false false false, check_da4b94333363_25 false false true, check_da4b94333363_25 true false false) =
    (false, true, true) := by decide

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文
第二十八条　建设工程设计、施工单位违反本规定第二十三条第三款规定，承揽明知是违法建筑的项目设计或者施工作业的，由自然资源主管部门没收违法所得，可以并处一万元以上五万元以下罚款。
建设工程设计单位为违法建筑提供的设计文件违反规划条件、规划要求的，依照其他法律、法规的规定处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_da4b94333363_28 := inBand 1000000 5000000
theorem rule_da4b94333363_28 (fen : Nat) :
    check_da4b94333363_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_da4b94333363_28 999999, check_da4b94333363_28 1000000, check_da4b94333363_28 5000000, check_da4b94333363_28 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第十四条　公共汽车客运线路营运权应当采取招标等公平方式授予经营者。
取得公共汽车客运线路营运权的经营者在投入营运前，应当取得市、县交通运输主管部门核发的经营许可证。
申请经营许可证，应当符合下列条件：
（一）已取得企业法人资格；
（二）有符合规定标准的公共汽（电）车和场站等设施；
（三）有符合规定条件的驾驶人员以及与营运业务相适应的其他专业人员和管理人员；
（四）有健全的安全生产管理制度、服务质量保障制度以及相应的责任承担能力；
（五）法律、法规规定的其他条件。
全部条件 · 「申请经营许可证，应当符合下列条件：」
-/
def check_d5b278273081_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_d5b278273081_14 (x1 x2 x3 x4 x5 : Bool) :
    check_d5b278273081_14 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_d5b278273081_14, and_assoc]
example : (check_d5b278273081_14 true true true true true, check_d5b278273081_14 true true true true false, check_d5b278273081_14 false true true true true) =
    (true, false, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第五十七条　从事汽车租赁经营的，应当在依法取得营业执照之日起二十日内将营业执照报送市、县交通运输主管部门备案；用于租赁经营的车辆应当在依法登记之日起十日内将车辆信息报送市、县交通运输主管部门备案。租赁车辆的使用性质应当在行驶证上予以注明。
日数余量 · 「二十日内」
-/
def check_d5b278273081_57 := remaining .day 20
theorem rule_d5b278273081_57 (used : Nat) :
    (∃ r : Int, check_d5b278273081_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d5b278273081_57 .day 19, check_d5b278273081_57 .day 20, check_d5b278273081_57 .day 21, check_d5b278273081_57 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第六十五条　交通运输主管部门应当建立健全公开办事和举报投诉制度，接受社会监督，并确保举报投诉电话有人负责接听；对当事人的举报投诉应当受理，并在受理之日起二十日内作出答复和处理。
日数余量 · 「二十日内」
-/
def check_d5b278273081_65 := remaining .day 20
theorem rule_d5b278273081_65 (used : Nat) :
    (∃ r : Int, check_d5b278273081_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_d5b278273081_65 .day 19, check_d5b278273081_65 .day 20, check_d5b278273081_65 .day 21, check_d5b278273081_65 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十二条　违反本条例规定，未取得经营许可证或者使用伪造、涂改、失效的经营许可证从事公共汽车或者出租车客运经营的，由交通运输主管部门责令停止经营，没收违法所得，并处一万元以上五万元以下罚款。
违反本条例规定，未取得车辆营运证或者使用伪造、涂改、失效的车辆营运证从事出租车客运经营的，由交通运输主管部门责令停止经营，没收违法所得，并处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d5b278273081_72 := inBand 1000000 5000000
theorem rule_d5b278273081_72 (fen : Nat) :
    check_d5b278273081_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d5b278273081_72 999999, check_d5b278273081_72 1000000, check_d5b278273081_72 5000000, check_d5b278273081_72 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十三条　已取得经营许可证的道路运输和道路运输相关业务经营者，改变已经核准的许可条件，导致其经营条件与许可条件不符的，由交通运输主管部门责令停业整改或者限期整改，可以处二千元以上二万元以下罚款；拒不整改或者整改后仍不符合许可条件的，由原许可机关吊销经营许可证。
已备案的道路货物运输站（场）经营者、机动车驾驶员培训经营者，未达到规定的经营条件从事经营活动的，由交通运输主管部门责令停业整改或者限期整改，可以处一千元以上一万元以下罚款；拒不整改或者整改后仍不达到规定经营条件的，责令关闭。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d5b278273081_73 := inBand 200000 2000000
theorem rule_d5b278273081_73 (fen : Nat) :
    check_d5b278273081_73 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d5b278273081_73 199999, check_d5b278273081_73 200000, check_d5b278273081_73 2000000, check_d5b278273081_73 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十四条　知道或者应当知道属于未经许可的道路运输经营行为而为其提供车辆的，由交通运输主管部门责令停止违法行为，没收违法所得，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d5b278273081_74 := inBand 200000 2000000
theorem rule_d5b278273081_74 (fen : Nat) :
    check_d5b278273081_74 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d5b278273081_74 199999, check_d5b278273081_74 200000, check_d5b278273081_74 2000000, check_d5b278273081_74 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十五条　违反本条例规定，有下列情形之一的，由交通运输主管部门责令改正，处五百元以上三千元以下罚款；情节严重的，并处暂扣十五日以下车辆营运证；情节特别严重的，由原许可机关并处吊销车辆营运证、经营许可证或者收回相应客运班线营运权：
（一）班车客运经营者违反本条例第八条第三款规定途中甩客、站外揽客的；
（二）包车客运经营者违反本条例第九条规定招揽包车合同以外的旅客乘车、未持包车合同或者未按规定取得包车客运标志牌的；
（三）定制班车客运经营者违反本条例第十一条规定，未对旅客进行实名制查验或者未对行李物品进行安全检查的；
（四）公共汽车客运经营者有违反本条例第十五条规定行为之一的；
（五）巡游出租车客运经营者有违反本条例第二十二条规定行为的；
（六）道路运输经营者违反本条例第四十三条规定，未安装卫星定位终端设备、智能视频监控报警装置，未保持设备装置正常使用状态，或者未按规定对车辆安全行驶情况实施动态监控的。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_d5b278273081_75 := inBand 50000 300000
theorem rule_d5b278273081_75 (fen : Nat) :
    check_d5b278273081_75 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_d5b278273081_75 49999, check_d5b278273081_75 50000, check_d5b278273081_75 300000, check_d5b278273081_75 300001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十六条　道路运输从业人员有下列行为之一的，由交通运输主管部门责令改正，处二百元以上二千元以下罚款：
（一）客运出租车驾驶人员有违反本条例第二十四条第一款规定行为之一的；
（二）巡游出租车驾驶人员违反本条例第二十五条第一款规定，不按次序候客的；
（三）驾驶人员、押运人员等违反本条例第四十三条第三款规定，擅自关闭卫星定位终端设备、智能视频监控报警装置的；
（四）机动车驾驶员培训教练员有违反本条例第五十四条规定行为之一的。
道路运输从业人员有前款第一项至第三项规定违法行为，情节严重的，交通运输主管部门并处暂扣十五日以下从业资格证；情节特别严重的，由原许可机关并处吊销从业资格证。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_d5b278273081_76 := inBand 20000 200000
theorem rule_d5b278273081_76 (fen : Nat) :
    check_d5b278273081_76 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d5b278273081_76 19999, check_d5b278273081_76 20000, check_d5b278273081_76 200000, check_d5b278273081_76 200001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十七条　网约出租车平台经营者违反本条例第二十六条规定，提供服务的车辆未取得车辆营运证或者驾驶人员未取得从业资格证，提供服务车辆、驾驶人员与平台指派车辆、驾驶人员不一致，或者未按规定上传信息的，由交通运输主管部门责令改正，没收违法所得，处一万元以上十万元以下罚款；情节严重的，并处五日以上三十日以下停业处罚；情节特别严重的，由原许可机关并处吊销经营许可证。
有前款规定违法行为受到停业处罚或者吊销经营许可证处罚的网约出租车平台经营者，注册地在本省的，由省交通运输主管部门提请省公安机关指导属地公安机关依法予以停止联网、停机整顿；注册地不在本省的，由省交通运输主管部门报国家交通运输主管部门依法处置。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d5b278273081_77 := inBand 1000000 10000000
theorem rule_d5b278273081_77 (fen : Nat) :
    check_d5b278273081_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d5b278273081_77 999999, check_d5b278273081_77 1000000, check_d5b278273081_77 10000000, check_d5b278273081_77 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十八条　道路危险货物运输经营者违反本条例第三十三条第三款规定，允许其他单位或者个人的危险货物运输车辆挂靠本单位经营的，由交通运输主管部门责令改正，没收违法所得，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d5b278273081_78 := inBand 1000000 5000000
theorem rule_d5b278273081_78 (fen : Nat) :
    check_d5b278273081_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d5b278273081_78 999999, check_d5b278273081_78 1000000, check_d5b278273081_78 5000000, check_d5b278273081_78 5000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第七十九条　违反本条例规定，有下列情形之一的，由交通运输主管部门责令改正，处二千元以上二万元以下罚款；情节严重的，并处十五日以下停业处罚；情节特别严重的，由原许可机关并处吊销经营许可证或者责令关闭：
（一）道路旅客运输站（场）经营者违反本条例第四十四条规定，对进站（场）的客运班车的发班方式、发班时间未按规定备案或者拒不执行交通运输主管部门关于客运班车发班方式和发班时间决定，或者未按规定配备并使用行包安全检查设备的；
（二）道路货物运输站（场）经营者违反本条例第四十六条规定，未按规定上传信息或者未按规定安装使用视频监控设备、保存记录资料的；
（三）机动车维修经营者有违反本条例第四十九条第二项至第四项、第五十条、第五十一条第一款规定行为之一的；
（四）机动车驾驶员培训经营者有违反本条例第五十五条规定行为之一的；
（五）汽车租赁经营者违反第五十七条规定，未按规定将营业执照和车辆信息报送交通运输主管部门备案的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_d5b278273081_79 := inBand 200000 2000000
theorem rule_d5b278273081_79 (fen : Nat) :
    check_d5b278273081_79 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_d5b278273081_79 199999, check_d5b278273081_79 200000, check_d5b278273081_79 2000000, check_d5b278273081_79 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文
第八十一条　县级以上人民政府交通运输主管部门及其道路运输管理机构和其他有关部门的工作人员有下列行为之一的，由有权机关依法给予处分：
（一）未按相关法律、行政法规和本条例规定的条件、程序和期限实施行政许可的；
（二）发现违法行为不及时依法查处的；
（三）违反法定权限和程序实施监督检查、行政处罚、行政强制的；
（四）索取、收受他人财物，或者谋取其他非法利益的；
（五）其他违法行为。
任一情形 · 「县级以上人民政府交通运输主管部门及其道路运输管理机构和其他有关部门的工作人员有下列行为之一的，由有权机关依法给予处分：」
-/
def check_d5b278273081_81 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d5b278273081_81 (x1 x2 x3 x4 x5 : Bool) :
    check_d5b278273081_81 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d5b278273081_81, and_assoc]
example : (check_d5b278273081_81 false false false false false, check_d5b278273081_81 false false false false true, check_d5b278273081_81 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文
第四十一条　违反本条例第二十三条规定，在上跨铁路的道路桥梁梁底或者护栏外侧违反规定安装附挂广告、指示牌、缆线、管道等设施设备的，由道路主管部门责令改正，对单位可以处二千元以上二万元以下罚款，对个人可以处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_e87d283d2616_41 := inBand 200000 2000000
theorem rule_e87d283d2616_41 (fen : Nat) :
    check_e87d283d2616_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e87d283d2616_41 199999, check_e87d283d2616_41 200000, check_e87d283d2616_41 2000000, check_e87d283d2616_41 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文
第四十五条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_e87d283d2616_45 := reached 20220701
theorem rule_e87d283d2616_45 (d : Nat) (h : check_e87d283d2616_45 d) (later : Nat) (le : d ≤ later) :
    check_e87d283d2616_45 later := reached_later h le
example : ¬ check_e87d283d2616_45 20220630 ∧ check_e87d283d2616_45 20220701 := by
  unfold check_e87d283d2616_45 reached
  decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文
第三十三条　有下列情形之一的，县级以上人民政府防汛防台抗旱指挥机构可以宣布进入紧急防汛期，并同步向上一级人民政府防汛防台抗旱指挥机构报告：
（一）江河干流、湖泊的水情超过保证水位或者河道安全流量的；
（二）大中型水库水位超过设计洪水位的；
（三）防洪工程设施发生重大险情的；
（四）台风即将登陆并将产生严重影响的；
（五）沿海潮位超过当地海堤设计水位的；
（六）有其他严重影响生命、财产安全需要宣布进入紧急防汛期情形的。
任一情形 · 「有下列情形之一的，县级以上人民政府防汛防台抗旱指挥机构可以宣布进入紧急防汛期，并同步向上一级人民政府防汛防台抗旱指挥机构报告：」
-/
def check_95084866da84_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_95084866da84_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_95084866da84_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_95084866da84_33, and_assoc]
example : (check_95084866da84_33 false false false false false false, check_95084866da84_33 false false false false false true, check_95084866da84_33 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文
第四十八条　县级以上人民政府应当建立健全洪涝、台风、干旱等自然灾害损失补偿机制。有下列情形之一的，有关人民政府应当按照规定给予相应补偿：
（一）蓄滞洪区（包括临时采取措施启用的非常蓄滞洪区）因蓄滞洪水而造成损失的；
（二）根据洪水调度指令，因水库拦洪超蓄导致库区淹没而造成损失的；
（三）因抗旱需要，调用农业用水而造成农作物减产、水产养殖损失的；
（四）按照规定调用物资、设备、交通运输工具和取土占地、砍伐林木、清除阻水障碍物、指定临时避灾安置场所，造成损失的；
（五）有其他依法应当予以补偿情形的。
任一情形 · 「有下列情形之一的，有关人民政府应当按照规定给予相应补偿：」
-/
def check_95084866da84_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_95084866da84_48 (x1 x2 x3 x4 x5 : Bool) :
    check_95084866da84_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_95084866da84_48, and_assoc]
example : (check_95084866da84_48 false false false false false, check_95084866da84_48 false false false false true, check_95084866da84_48 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文
第五十一条　有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）应当编制防汛防台抗旱应急预案而未编制，或者未按照规定组织应急演练的；
（二）未按照防汛防台抗旱应急预案要求及时组织抢险救援而造成损失的；
（三）拒不执行防汛防台抗旱应急预案、洪水调度方案、洪水调度指令、防汛防台抢险救援指令以及抗旱应急措施的；
（四）未及时处理或者整改在防汛防台抗旱检查中发现的问题的；
（五）截留、挪用、移用防汛防台抗旱资金和物资的；
（六）在防汛防台抗旱抢险救援中擅离职守的；
（七）未按照规定为参与抢险救援的人员提供人身意外伤害保障的；
（八）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_95084866da84_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_95084866da84_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_95084866da84_51 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_95084866da84_51, and_assoc]
example : (check_95084866da84_51 false false false false false false false false, check_95084866da84_51 false false false false false false false true, check_95084866da84_51 true false false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文
第五十二条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_95084866da84_52 := reached 20210701
theorem rule_95084866da84_52 (d : Nat) (h : check_95084866da84_52 d) (later : Nat) (le : d ≤ later) :
    check_95084866da84_52 later := reached_later h le
example : ¬ check_95084866da84_52 20210630 ∧ check_95084866da84_52 20210701 := by
  unfold check_95084866da84_52 reached
  decide

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文
第三十五条　违反本条例第九条第三款规定，专用地震监测台网、强震动监测设施的管理单位未按规定实时传输监测数据的，由省地震工作主管部门责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_3c5f1e60fb23_35 := inBand 300000 3000000
theorem rule_3c5f1e60fb23_35 (fen : Nat) :
    check_3c5f1e60fb23_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_3c5f1e60fb23_35 299999, check_3c5f1e60fb23_35 300000, check_3c5f1e60fb23_35 3000000, check_3c5f1e60fb23_35 3000001) =
    (false, true, true, false) := by decide

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文
第三十七条　违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法审定地震安全性评价报告、确定抗震设防要求的；
（二）迟报、谎报、瞒报地震震情、灾情和抗震救灾情况的；
（三）侵占、截留、挪用地震应急救援、地震灾后过渡性安置或者灾后恢复重建资金、物资的；
（四）法律、法规规定的其他情形。
任一情形 · 「违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3c5f1e60fb23_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3c5f1e60fb23_37 (x1 x2 x3 x4 : Bool) :
    check_3c5f1e60fb23_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3c5f1e60fb23_37, and_assoc]
example : (check_3c5f1e60fb23_37 false false false false, check_3c5f1e60fb23_37 false false false true, check_3c5f1e60fb23_37 true false false false) =
    (false, true, true) := by decide

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文
第四十四条　违反本条例第十条第三款规定，侵占、损坏、擅自拆除院前医疗急救设施设备或者改变其功能、用途的，由卫生健康主管部门责令改正，给予警告；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_eadb481e1c82_44 := inBand 1000000 10000000
theorem rule_eadb481e1c82_44 (fen : Nat) :
    check_eadb481e1c82_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_eadb481e1c82_44 999999, check_eadb481e1c82_44 1000000, check_eadb481e1c82_44 10000000, check_eadb481e1c82_44 10000001) =
    (false, true, true, false) := by decide

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文
第四十七条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_eadb481e1c82_47 := reached 20251201
theorem rule_eadb481e1c82_47 (d : Nat) (h : check_eadb481e1c82_47 d) (later : Nat) (le : d ≤ later) :
    check_eadb481e1c82_47 later := reached_later h le
example : ¬ check_eadb481e1c82_47 20251130 ∧ check_eadb481e1c82_47 20251201 := by
  unfold check_eadb481e1c82_47 reached
  decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第七条　集体协商的任何一方以书面形式向对方提出集体协商要求，另一方不得拒绝，并应当在收到书面要求之日起十个工作日内予以书面答复，商定集体协商时间。
工作日数余量 · 「十个工作日内」
-/
def check_b368bf21137f_7 := remaining .workday 10
theorem rule_b368bf21137f_7 (used : Nat) :
    (∃ r : Int, check_b368bf21137f_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b368bf21137f_7 .workday 9, check_b368bf21137f_7 .workday 10, check_b368bf21137f_7 .workday 11, check_b368bf21137f_7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第二十四条　经集体协商达成一致的集体合同草案，应当在十五个工作日内提交用人单位职工代表大会或者职工大会讨论。
职工代表大会或者职工大会讨论集体合同草案，应当有三分之二以上职工代表或者全体职工三分之二以上人员出席，并经职工代表大会全体代表过半数或者全体职工过半数同意通过。
集体合同草案通过后，由双方首席代表签字。未获通过的，劳动者一方应当提出修改方案，重新协商。重新协商达成一致的，集体合同草案应当在五个工作日内再次提交讨论和表决。
工作日数余量 · 「十五个工作日内」
-/
def check_b368bf21137f_24 := remaining .workday 15
theorem rule_b368bf21137f_24 (used : Nat) :
    (∃ r : Int, check_b368bf21137f_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_b368bf21137f_24 .workday 14, check_b368bf21137f_24 .workday 15, check_b368bf21137f_24 .workday 16, check_b368bf21137f_24 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第三十三条　变更或者解除集体合同，按照本条例规定的集体协商程序办理。解除集体合同的，用人单位应当自解除之日起五个工作日内报有管辖权的人力资源和社会保障主管部门备案。
工作日数余量 · 「自解除之日起五个工作日内」
-/
def check_b368bf21137f_33 := remaining .workday 5
theorem rule_b368bf21137f_33 (used : Nat) :
    (∃ r : Int, check_b368bf21137f_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b368bf21137f_33 .workday 4, check_b368bf21137f_33 .workday 5, check_b368bf21137f_33 .workday 6, check_b368bf21137f_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第三十四条　集体合同签订或者变更后，应当自双方首席代表签字之日起十日内，由用人单位一方将集体合同文本一式五份及说明等材料报送有管辖权的人力资源和社会保障主管部门。人力资源和社会保障主管部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效；人力资源和社会保障主管部门提出异议的，签订集体合同的双方应当对提出异议的条款进行修订，重新报送人力资源和社会保障主管部门。
日数余量 · 「自双方首席代表签字之日起十日内」
-/
def check_b368bf21137f_34 := remaining .day 10
theorem rule_b368bf21137f_34 (used : Nat) :
    (∃ r : Int, check_b368bf21137f_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b368bf21137f_34 .day 9, check_b368bf21137f_34 .day 10, check_b368bf21137f_34 .day 11, check_b368bf21137f_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第三十九条　劳动者一方与用人单位因签订集体合同发生争议，应当协商解决。协商不成的，任何一方可以向有管辖权的人力资源和社会保障主管部门申请协调处理。人力资源和社会保障主管部门可以组织同级工会、有关主管部门以及企业代表组织协调处理。
人力资源和社会保障主管部门处理因签订集体合同发生的争议，应当自受理之日起三十日内结束协调处理。争议复杂需要延期的，延长时间最长不得超过十五日，并应当向争议双方书面说明延期理由。
日数余量 · 「自受理之日起三十日内」
-/
def check_b368bf21137f_39 := remaining .day 30
theorem rule_b368bf21137f_39 (used : Nat) :
    (∃ r : Int, check_b368bf21137f_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b368bf21137f_39 .day 29, check_b368bf21137f_39 .day 30, check_b368bf21137f_39 .day 31, check_b368bf21137f_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文
第四十二条　用人单位违反本条例规定，有下列情形之一的，由人力资源和社会保障主管部门给予警告，责令其限期改正：
（一）不按规定进行集体协商、签订集体合同的；
（二）拒绝或者拖延另一方集体协商要求的；
（三）阻挠上级工会指导下级工会和组织职工进行集体协商、签订集体合同的；
（四）拒不履行集体合同的；
（五）不按规定报送集体合同文本的；
（六）不提供或者不如实提供集体协商和签订、履行集体合同所需资料的。
任一情形 · 「用人单位违反本条例规定，有下列情形之一的，由人力资源和社会保障主管部门给予警告，责令其限期改正：」
-/
def check_b368bf21137f_42 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b368bf21137f_42 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b368bf21137f_42 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b368bf21137f_42, and_assoc]
example : (check_b368bf21137f_42 false false false false false false, check_b368bf21137f_42 false false false false false true, check_b368bf21137f_42 true false false false false false) =
    (false, true, true) := by decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文
第四十三条　违反本条例规定，侵占、破坏列入非物质文化遗产名录项目的资料、实物、建筑物、场所等的，由县级以上人民政府文化行政部门责令改正、恢复原状或者赔偿损失，可处二千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。有违法所得的，没收违法所得。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_27d97e437ab1_43 := inBand 200000 2000000
theorem rule_27d97e437ab1_43 (fen : Nat) :
    check_27d97e437ab1_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_27d97e437ab1_43 199999, check_27d97e437ab1_43 200000, check_27d97e437ab1_43 2000000, check_27d97e437ab1_43 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文
第四十四条　违反本条例第三十一条第三款规定，未经备案对非物质文化遗产进行学术性考察与研究的，由县级以上人民政府文化行政部门责令改正，可处二千元以上二万元以下的罚款。未经审核批准对具有保密性的非物质文化遗产进行学术性考察与研究的，由省人民政府文化行政部门处五千元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款。有考察所得资料、实物的，依法予以没收。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_27d97e437ab1_44 := inBand 200000 2000000
theorem rule_27d97e437ab1_44 (fen : Nat) :
    check_27d97e437ab1_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_27d97e437ab1_44 199999, check_27d97e437ab1_44 200000, check_27d97e437ab1_44 2000000, check_27d97e437ab1_44 2000001) =
    (false, true, true, false) := by decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文
第四十六条　县级以上人民政府文化行政部门、其他有关行政部门工作人员违反本条例规定，有下列情形之一的，由其上级主管部门或者监察部门对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）不按照本条例规定履行保护管理职责，造成后果的；
（二）不按照本条例规定采取科学有效保护措施，造成濒危非物质文化遗产失传的；
（三）不按照本条例规定履行审核、申报职责的；
（四）违法实施行政处罚的；
（五）其他违法情形。
任一情形 · 「县级以上人民政府文化行政部门、其他有关行政部门工作人员违反本条例规定，有下列情形之一的，由其上级主管部门或者监察部门对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_27d97e437ab1_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_27d97e437ab1_46 (x1 x2 x3 x4 x5 : Bool) :
    check_27d97e437ab1_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_27d97e437ab1_46, and_assoc]
example : (check_27d97e437ab1_46 false false false false false, check_27d97e437ab1_46 false false false false true, check_27d97e437ab1_46 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第三十三条　风景名胜区内禁止进行下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被、地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）在景物或者设施上刻划、涂污；
（四）乱扔垃圾；
（五）在明令禁止的区域游泳、游玩、攀爬；
（六）在核心景区和其他景区违反规定饲养家畜家禽；
（七）其他破坏景观、危害安全的行为。
禁止行为 · 「风景名胜区内禁止进行下列行为：」
-/
def check_5e3d94522811_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_5e3d94522811_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_5e3d94522811_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_5e3d94522811_33, and_assoc]
example : (check_5e3d94522811_33 false false false false false false false, check_5e3d94522811_33 false false false false false false true, check_5e3d94522811_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第五十一条　违反本条例规定，县级以上人民政府及有关部门和风景名胜区管理机构有下列行为之一的，由县级以上人民政府及有关部门按照规定职责责令改正，并由有管理权限的机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）委托不具有相应资质等级的单位编制风景名胜区规划的；
（二）违反规定作出行政许可决定的；
（三）未按规定履行风景名胜区保护和管理职责的；
（四）发现违法行为未依法查处的；
（五）有其他徇私舞弊、滥用职权、玩忽职守行为的。
任一情形 · 「违反本条例规定，县级以上人民政府及有关部门和风景名胜区管理机构有下列行为之一的，由县级以上人民政府及有关部门按照规定职责责令改正，并由有管理权限的机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_5e3d94522811_51 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5e3d94522811_51 (x1 x2 x3 x4 x5 : Bool) :
    check_5e3d94522811_51 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5e3d94522811_51, and_assoc]
example : (check_5e3d94522811_51 false false false false false, check_5e3d94522811_51 false false false false true, check_5e3d94522811_51 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第五十四条　违反本条例第三十三条第五项规定，在明令禁止的区域游泳、游玩、攀爬的，由风景名胜区管理机构责令停止违法行为，可以处五十元以上五百元以下的罚款。
违反本条例第三十三条第六项规定，在核心景区和其他景区违反规定饲养家畜家禽的，由风景名胜区管理机构责令限期改正，可以处三百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_5e3d94522811_54 := inBand 5000 50000
theorem rule_5e3d94522811_54 (fen : Nat) :
    check_5e3d94522811_54 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_5e3d94522811_54 4999, check_5e3d94522811_54 5000, check_5e3d94522811_54 50000, check_5e3d94522811_54 50001) =
    (false, true, true, false) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第五十五条　违反本条例第三十四条第二款规定，进行影视拍摄或者大型实景演艺活动对周围景物、水体、植被、野生动物资源和地形地貌造成破坏的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_5e3d94522811_55 := inBand 10000000 50000000
theorem rule_5e3d94522811_55 (fen : Nat) :
    check_5e3d94522811_55 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5e3d94522811_55 9999999, check_5e3d94522811_55 10000000, check_5e3d94522811_55 50000000, check_5e3d94522811_55 50000001) =
    (false, true, true, false) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文
第五十六条　违反本条例第四十四条第二款规定，在风景名胜区管理机构指定的营业地点、区域外揽客、兜售商品或者提供服务的，由风景名胜区管理机构责令停止违法行为，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_5e3d94522811_56 := inBand 5000 20000
theorem rule_5e3d94522811_56 (fen : Nat) :
    check_5e3d94522811_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_5e3d94522811_56 4999, check_5e3d94522811_56 5000, check_5e3d94522811_56 20000, check_5e3d94522811_56 20001) =
    (false, true, true, false) := by decide

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文
第二十五条　食品、食用农产品生产经营者违反本规定第十二条至第十五条规定，未按要求录入、接收确认追溯信息或者录入虚假追溯信息的，由县级以上人民政府市场监督管理、农业农村（渔业）、林业等部门按照各自职责责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_d3d79a263e8a_25 := inBand 100000 1000000
theorem rule_d3d79a263e8a_25 (fen : Nat) :
    check_d3d79a263e8a_25 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_d3d79a263e8a_25 99999, check_d3d79a263e8a_25 100000, check_d3d79a263e8a_25 1000000, check_d3d79a263e8a_25 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文
第二十九条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_d3d79a263e8a_29 := reached 20240101
theorem rule_d3d79a263e8a_29 (d : Nat) (h : check_d3d79a263e8a_29 d) (later : Nat) (le : d ≤ later) :
    check_d3d79a263e8a_29 later := reached_later h le
example : ¬ check_d3d79a263e8a_29 20231231 ∧ check_d3d79a263e8a_29 20240101 := by
  unfold check_d3d79a263e8a_29 reached
  decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第二十条　食品小作坊、小餐饮店、小食杂店和食品摊贩有下列行为之一的，由食品安全监督管理部门予以处罚：
（一）生产经营本规定第七条规定的禁止目录内食品种类的，责令停止生产经营，没收违法所得和违法生产经营的食品，可以没收用于违法生产经营的工具、设备、原料，并处一千元以上五千元以下罚款；情节严重的，并处五千元以上三万元以下罚款；
（二）违反本规定第十六条第二款规定，未在生产经营场所明显位置张挂登记证、登记卡或者从业人员有效的健康证明的，责令改正，处五十元罚款；拒不改正的，处二百元罚款。
任一情形 · 「食品小作坊、小餐饮店、小食杂店和食品摊贩有下列行为之一的，由食品安全监督管理部门予以处罚：」
-/
def check_e8f2963ffbec_20 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e8f2963ffbec_20 (x1 x2 : Bool) :
    check_e8f2963ffbec_20 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e8f2963ffbec_20]
example : (check_e8f2963ffbec_20 false false, check_e8f2963ffbec_20 false true, check_e8f2963ffbec_20 true false) =
    (false, true, true) := by decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第二十一条　食品小作坊、小餐饮店、小食杂店有下列行为之一的，由食品安全监督管理部门予以处罚：
（一）食品小作坊违反本规定第十条第一项至第七项规定，小餐饮店违反本规定第十二条第一项至第六项规定的，责令改正，处五百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款，并可以责令停产停业；
（二）食品小作坊违反本规定第十一条第一款、第二款规定的，责令改正，处五百元以上二千元以下罚款；
（三）食品小作坊违反本规定第十一条第三款规定的，责令改正；拒不改正的，处五百元以上二千元以下罚款；
（四）小食杂店违反本规定第十三条第一项至第三项规定的，责令改正，处五百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款，并可以责令停产停业。
食品小作坊、小餐饮店、小食杂店未按规定取得登记证的，限期补办，处二百元罚款；未依法取得营业执照的，依照无照经营的有关法规处理。
食品小作坊、小餐饮店、小食杂店从事网络食品经营，未按规定在登记证中载明从事网络食品经营的，责令改正，处二百元罚款。
食品小作坊、小餐饮店、小食杂店和食品摊贩从业人员未按规定取得健康证明的，责令停止从事相关食品生产经营活动，处三百元以上五百元以下罚款。
食品小作坊、小餐饮店、小食杂店和食品摊贩从业人员未按规定佩戴口罩的，责令改正；拒不改正的，处二百元以上五百元以下罚款；情节严重的，处五百元以上二千元以下罚款。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_e8f2963ffbec_21 := inBand 30000 50000
theorem rule_e8f2963ffbec_21 (fen : Nat) :
    check_e8f2963ffbec_21 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_e8f2963ffbec_21 29999, check_e8f2963ffbec_21 30000, check_e8f2963ffbec_21 50000, check_e8f2963ffbec_21 50001) =
    (false, true, true, false) := by decide

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文
第二十三条　食品小作坊、小餐饮店、小食杂店有下列情形之一，尚不构成犯罪的，由食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，可以没收用于违法生产经营的工具、设备、原料等物品，并处三千元以上一万元以下罚款；情节严重的，责令停产停业，并处一万元以上十万元以下罚款：
（一）用非食品原料生产食品，在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质，或者用回收食品作为原料生产食品，或者经营上述食品;
（二）生产经营营养成分不符合食品安全标准的专供婴幼儿和其他特定人群的主辅食品;
（三）经营病死、毒死或者死因不明的禽、畜、兽、水产动物肉类，或者生产经营其制品;
（四）经营未按规定进行检疫或者检疫不合格的肉类，或者生产经营未经检验或者检验不合格的肉类制品;
（五）生产经营国家为防病等特殊需要明令禁止生产经营的食品;
（六）生产经营添加药品的食品；
（七）生产经营致病性微生物、农药残留、兽药残留、生物毒素、重金属等污染物质以及其他危害人体健康的物质含量超过食品安全标准限量的食品、食品添加剂；
（八）用超过保质期的食品原料、食品添加剂生产食品、食品添加剂，或者经营上述食品、食品添加剂；
（九）生产经营超范围、超限量使用食品添加剂的食品；
（十）生产经营腐败变质、油脂酸败、霉变生虫、污秽不洁、混有异物、掺假掺杂或者感官性状异常的食品、食品添加剂；
（十一）生产经营标注虚假生产日期、保质期或者超过保质期的食品、食品添加剂；
（十二）生产经营其他不符合食品安全标准的食品。
食品摊贩有前款规定情形之一，尚不构成犯罪的，由食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，可以没收用于违法生产经营的工具、设备、原料等物品，并处五百元以上五千元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_e8f2963ffbec_23 := inBand 300000 1000000
theorem rule_e8f2963ffbec_23 (fen : Nat) :
    check_e8f2963ffbec_23 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e8f2963ffbec_23 299999, check_e8f2963ffbec_23 300000, check_e8f2963ffbec_23 1000000, check_e8f2963ffbec_23 1000001) =
    (false, true, true, false) := by decide

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文
第四十一条　县级以上人民政府和有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由有权机关依法给予处分：
（一）未按照规定审批、核准建设项目的；
（二）未按照规定开展饮用水水源巡查、水质监测和综合评估的；
（三）未按照规定处置饮用水水源污染事故，造成严重后果的；
（四）未按照规定实施行政处罚或者违法采取行政强制措施的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「县级以上人民政府和有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由有权机关依法给予处分：」
-/
def check_438db5583ffe_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_438db5583ffe_41 (x1 x2 x3 x4 x5 : Bool) :
    check_438db5583ffe_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_438db5583ffe_41, and_assoc]
example : (check_438db5583ffe_41 false false false false false, check_438db5583ffe_41 false false false false true, check_438db5583ffe_41 true false false false false) =
    (false, true, true) := by decide

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文
第二十七条　企业采取欺骗手段骗取高新技术企业认定证书的，由负责认定的部门取消其资格，在五年内不再受理该企业提出的高新技术企业资格认定申请，并可以处五万元以上二十万元以下的罚款。
前款规定的企业已享受的各种优惠所得，由有关部门予以追回。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_1eb9bd6134b5_27 := inBand 5000000 20000000
theorem rule_1eb9bd6134b5_27 (fen : Nat) :
    check_1eb9bd6134b5_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_1eb9bd6134b5_27 4999999, check_1eb9bd6134b5_27 5000000, check_1eb9bd6134b5_27 20000000, check_1eb9bd6134b5_27 20000001) =
    (false, true, true, false) := by decide

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文
第七十七条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_968e59c30dc9_77 := reached 20240701
theorem rule_968e59c30dc9_77 (d : Nat) (h : check_968e59c30dc9_77 d) (later : Nat) (le : d ≤ later) :
    check_968e59c30dc9_77 later := reached_later h le
example : ¬ check_968e59c30dc9_77 20240630 ∧ check_968e59c30dc9_77 20240701 := by
  unfold check_968e59c30dc9_77 reached
  decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第七条　在温州市行政区域内设立的从事资金撮合、理财产品推介等业务的民间融资信息服务企业（包括外地民间融资信息服务企业在温州市行政区域内设立的分支机构，下同），应当自工商注册登记之日起十五日内，持营业执照副本向温州市地方金融管理部门备案。
民间融资信息服务企业开展业务，应当保证其提供的信息真实、准确、完整，并向民间融资当事人提示风险。
日数余量 · 「自工商注册登记之日起十五日内」
-/
def check_4dca232a2ed6_7 := remaining .day 15
theorem rule_4dca232a2ed6_7 (used : Nat) :
    (∃ r : Int, check_4dca232a2ed6_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4dca232a2ed6_7 .day 14, check_4dca232a2ed6_7 .day 15, check_4dca232a2ed6_7 .day 16, check_4dca232a2ed6_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第十四条　民间借贷具有下列情形之一的，借款人应当自合同签订之日起十五日内，将合同副本报送地方金融管理部门或者其委托的民间融资公共服务机构备案：
（一）单笔借款金额三百万元以上的；
（二）借款余额一千万元以上的；
（三）向三十人以上特定对象借款的。
前款规定的民间借贷合同重要事项发生变更的，借款人应当及时办理变更备案手续；借款人也可以将民间借贷合同履约情况报送备案。
出借人有权督促借款人履行前两款规定的备案义务，也可以自愿履行。
按照本条第一款规定不需要报送备案的，借款人和出借人可以自愿报送备案。
日数余量 · 「自合同签订之日起十五日内」
-/
def check_4dca232a2ed6_14 := remaining .day 15
theorem rule_4dca232a2ed6_14 (used : Nat) :
    (∃ r : Int, check_4dca232a2ed6_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4dca232a2ed6_14 .day 14, check_4dca232a2ed6_14 .day 15, check_4dca232a2ed6_14 .day 16, check_4dca232a2ed6_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第二十六条　企业进行定向债券融资或者民间资金管理企业进行定向集合资金募集的，应当事先向温州市地方金融管理部门申请登记，并自融资结束之日起二十日内将融资情况书面报告登记部门。
定向债券融资的企业或者民间资金管理企业履行前款规定的登记、报告义务的，有关国家机关、仲裁机构和金融机构应当依照本条例第十七条、第十八条的规定执行。
日数余量 · 「自融资结束之日起二十日内」
-/
def check_4dca232a2ed6_26 := remaining .day 20
theorem rule_4dca232a2ed6_26 (used : Nat) :
    (∃ r : Int, check_4dca232a2ed6_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_4dca232a2ed6_26 .day 19, check_4dca232a2ed6_26 .day 20, check_4dca232a2ed6_26 .day 21, check_4dca232a2ed6_26 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第四十一条　违反本条例第六条、第七条、第十四条或者第二十六条规定，民间资金管理企业、民间融资信息服务企业、民间借贷的借款人或者定向债券融资的企业不履行备案义务、书面报告义务或者提供虚假备案材料、报告材料的，由地方金融管理部门责令限期改正；逾期不改正的，将未经备案的民间资金管理企业、民间融资信息服务企业和民间借贷行为予以公示，按照下列规定予以处罚：
（一）对民间资金管理企业和定向债券融资的企业处三万元以上十万元以下罚款；
（二）对民间融资信息服务企业处一万元以上三万元以下罚款；
（三）民间借贷的借款人为自然人的，可以处一万元以上五万元以下罚款；为企业、其他组织的，可以处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4dca232a2ed6_41 := inBand 1000000 3000000
theorem rule_4dca232a2ed6_41 (fen : Nat) :
    check_4dca232a2ed6_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4dca232a2ed6_41 999999, check_4dca232a2ed6_41 1000000, check_4dca232a2ed6_41 3000000, check_4dca232a2ed6_41 3000001) =
    (false, true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第四十三条　违反本条例第二十六条规定，定向债券融资的企业或者民间资金管理企业不履行事先登记义务的，由地方金融管理部门责令改正，对尚未募集到资金的，处五万元以上十万元以下罚款；对已募集到资金的，处所募集资金百分之一以上百分之五以下罚款。
定向债券融资的企业和民间资金管理企业提供虚假登记材料的，由地方金融管理部门责令限期改正；逾期不改正的，按照前款规定予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4dca232a2ed6_43 := inBand 5000000 10000000
theorem rule_4dca232a2ed6_43 (fen : Nat) :
    check_4dca232a2ed6_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4dca232a2ed6_43 4999999, check_4dca232a2ed6_43 5000000, check_4dca232a2ed6_43 10000000, check_4dca232a2ed6_43 10000001) =
    (false, true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第四十四条　违反本条例第二十七条规定，定向债券融资的企业和民间资金管理企业未按照约定履行信息披露义务或者披露的信息有虚假记载、误导性陈述、重大遗漏的，由地方金融管理部门责令改正，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4dca232a2ed6_44 := inBand 1000000 10000000
theorem rule_4dca232a2ed6_44 (fen : Nat) :
    check_4dca232a2ed6_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4dca232a2ed6_44 999999, check_4dca232a2ed6_44 1000000, check_4dca232a2ed6_44 10000000, check_4dca232a2ed6_44 10000001) =
    (false, true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第四十五条　违反本条例第三十二条规定，民间融资公共服务机构泄露或者违法提供民间借贷备案信息的，由地方金融管理部门责令改正，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4dca232a2ed6_45 := inBand 1000000 10000000
theorem rule_4dca232a2ed6_45 (fen : Nat) :
    check_4dca232a2ed6_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4dca232a2ed6_45 999999, check_4dca232a2ed6_45 1000000, check_4dca232a2ed6_45 10000000, check_4dca232a2ed6_45 10000001) =
    (false, true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第四十六条　违反本条例第三十四条第一款规定，民间融资当事人或者担保公司、投资咨询公司、典当行、寄售行等机构，非法吸收、变相吸收公众资金或者违法发放贷款的，由地方金融管理部门责令停止违法行为，处五万元以上十万元以下罚款；情节严重的，处五万元以上二十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_4dca232a2ed6_46 := inBand 5000000 10000000
theorem rule_4dca232a2ed6_46 (fen : Nat) :
    check_4dca232a2ed6_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_4dca232a2ed6_46 4999999, check_4dca232a2ed6_46 5000000, check_4dca232a2ed6_46 10000000, check_4dca232a2ed6_46 10000001) =
    (false, true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第四十七条　违反本条例第三十六条规定，民间融资公共服务机构工作人员利用职务便利参与民间融资，或者民间资金管理企业、民间融资信息服务企业从业人员利用职务便利在本单位参与民间融资牟取不正当利益的，由地方金融管理部门责令改正，予以警告，没收违法所得，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4dca232a2ed6_47 := inBand 1000000 10000000
theorem rule_4dca232a2ed6_47 (fen : Nat) :
    check_4dca232a2ed6_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4dca232a2ed6_47 999999, check_4dca232a2ed6_47 1000000, check_4dca232a2ed6_47 10000000, check_4dca232a2ed6_47 10000001) =
    (false, true, true, false) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文
第四十八条　地方金融管理部门、其他有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员给予处分：
（一）不按照规定权限和程序办理民间融资备案、登记手续的；
（二）在实施监督管理和行政处罚中有违法行为的；
（三）泄露民间融资当事人商业秘密或者个人隐私的；
（四）利用职务便利参与民间融资的；
（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「地方金融管理部门、其他有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_4dca232a2ed6_48 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4dca232a2ed6_48 (x1 x2 x3 x4 x5 : Bool) :
    check_4dca232a2ed6_48 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4dca232a2ed6_48, and_assoc]
example : (check_4dca232a2ed6_48 false false false false false, check_4dca232a2ed6_48 false false false false true, check_4dca232a2ed6_48 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
