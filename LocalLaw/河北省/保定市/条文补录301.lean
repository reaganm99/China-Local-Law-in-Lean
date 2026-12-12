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

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文
第二条　本市行政区域内先进制造业的规划布局、推动发展、保障促进等相关活动，适用本规定。
地域和事项 · 「本市行政区域内先进制造业的规划布局、推动发展、保障促进等相关活动，适用本规定。」
-/
def domain_d4e44bd3c51c_2 : Domain := ⟨"河北省", "保定市", "先进制造业的规划布局、推动发展、保障促进等相关活动", false⟩
def check_d4e44bd3c51c_2 := route domain_d4e44bd3c51c_2
theorem rule_d4e44bd3c51c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4e44bd3c51c_2 p c fact other = .included ↔ territory domain_d4e44bd3c51c_2 p c ∧
    fact domain_d4e44bd3c51c_2.subject = .yes ∧ (domain_d4e44bd3c51c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4e44bd3c51c_2 p c fact other
example : check_d4e44bd3c51c_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_d4e44bd3c51c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4e44bd3c51c_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文
第二条　本市行政区域内全民健身活动的组织、开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。
地域和事项 · 「本市行政区域内全民健身活动的组织、开展、服务和保障，全民健身设施的规划、建设、使用和管理，适用本条例。」
-/
def domain_1191758c33a3_2 : Domain := ⟨"河北省", "保定市", "全民健身活动的组织、开展、服务和保障，全民健身设施的规划、建设、使用和管理", false⟩
def check_1191758c33a3_2 := route domain_1191758c33a3_2
theorem rule_1191758c33a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1191758c33a3_2 p c fact other = .included ↔ territory domain_1191758c33a3_2 p c ∧
    fact domain_1191758c33a3_2.subject = .yes ∧ (domain_1191758c33a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1191758c33a3_2 p c fact other
example : check_1191758c33a3_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_1191758c33a3_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1191758c33a3_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文
第二十七条　全民健身设施管理维护责任单位应当履行下列职责：
（一）建立健全全民健身设施维护管理、使用服务制度；
（二）公示服务项目、开放时间、收费标准和联系方式等事项；
（三）在醒目位置标明设施的使用方法、安全注意事项以及警示标志；
（四）使用符合国家标准的设施，并定期检查、维护，保证设施的安全完好和正常使用；
（五）向未成年人、老年人、残疾人开放的设施，应当根据未成年人、老年人、残疾人的生理和心理特点采取必要的安全防护措施；
（六）按照规定配备具有急救技能的安全管理人员以及必要的急救设施和用品，加强人员急救技能培训，开展急救演练；
（七）法律法规规定的其他职责。
分项义务 · 「全民健身设施管理维护责任单位应当履行下列职责：」
-/
def check_1191758c33a3_27 := review .obligation 7
theorem rule_1191758c33a3_27 (xs : List Item) :
    check_1191758c33a3_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1191758c33a3_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1191758c33a3_27 (List.replicate 7 .yes) = .clear := by decide
example : check_1191758c33a3_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_1191758c33a3_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第六条　公安机关是养犬管理工作的主管部门，履行下列职责：
（一）组织、指导、协调本行政区域的养犬管理工作；
（二）建立全市犬只信息管理系统，集中采购定制犬牌和犬只信息电子标识，创新监管方式，推广现代信息技术在城乡养犬服务与管理工作上的应用；
（三）办理养犬登记、变更、注销、年检；
（四）犬只信息的采集、录入，电子标识和犬牌的发放；
（五）弃养犬、流浪犬、无主犬的捕捉及收留处置工作；
（六）设立并管理犬只留检所；
（七）收取养犬管理服务费；
（八）查处违法养犬行为；
（九）开展依法养犬、文明养犬、科学养犬宣传工作；
（十）法律法规规定的其他职责。
分项义务 · 「公安机关是养犬管理工作的主管部门，履行下列职责：」
-/
def check_6bfb76cfe082_6 := review .obligation 10
theorem rule_6bfb76cfe082_6 (xs : List Item) :
    check_6bfb76cfe082_6 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6bfb76cfe082_6 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6bfb76cfe082_6 (List.replicate 10 .yes) = .clear := by decide
example : check_6bfb76cfe082_6 (List.replicate 10 .unknown) = .pending := by decide
example : check_6bfb76cfe082_6 (List.replicate 9 .no) = .wrongCount := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第七条　农业农村部门在养犬管理工作中，履行下列职责：
（一）对犬狂犬病等疫病进行预防、控制、净化、消灭；
（二）犬只的检疫；
（三）病死犬的收集、暂存、移送、无害化处理的监督管理；
（四）对犬只诊疗机构的监督管理；
（五）协助公安机关做好犬只信息电子标识植入工作；
（六）建立犬只疫情监测网；
（七）依法查处违反动物防疫法律法规的行为等工作。
分项义务 · 「农业农村部门在养犬管理工作中，履行下列职责：」
-/
def check_6bfb76cfe082_7 := review .obligation 7
theorem rule_6bfb76cfe082_7 (xs : List Item) :
    check_6bfb76cfe082_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6bfb76cfe082_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6bfb76cfe082_7 (List.replicate 7 .yes) = .clear := by decide
example : check_6bfb76cfe082_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_6bfb76cfe082_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第三十一条　养犬人应当遵守下列规定：
（一）不得散养；
（二）携带犬只出户的，携犬人应当具有完全民事行为能力，为犬只佩戴犬牌、嘴罩，用束犬绳（链）牵领犬只，束犬绳（链）长度不得超过一点五米；
（三）不得干扰他人正常生活，犬吠影响他人休息的，养犬人应当采取措施予以制止；
（四）不得虐待、遗弃犬只，养犬人放弃饲养或者不具备饲养条件的，应当将犬只送交具有养犬条件的单位、个人或者犬只留检所；
（五）不得组织、参与斗犬活动；
（六）不得放任犬只恐吓他人，驱使犬只伤害他人；
（七）不得驱使或者放任犬只在公共水域洗澡、游泳；
（八）携带清除粪便的用具，即时清除犬只排泄的粪便；
（九）携带犬只外出时主动避让老年人、残疾人、孕妇和儿童；
（十）携带犬只乘坐电梯时，应当采取措施预防犬只伤人；
（十一）法律法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_6bfb76cfe082_31 := review .obligation 11
theorem rule_6bfb76cfe082_31 (xs : List Item) :
    check_6bfb76cfe082_31 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_6bfb76cfe082_31 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_6bfb76cfe082_31 (List.replicate 11 .yes) = .clear := by decide
example : check_6bfb76cfe082_31 (List.replicate 11 .unknown) = .pending := by decide
example : check_6bfb76cfe082_31 (List.replicate 10 .no) = .wrongCount := by decide

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文
第四十三条　从事犬只销售、展览、诊疗、寄养、美容、训练等经营性服务活动的，应当遵守下列规定：
（一）依法办理注册登记；
（二）做好经营场所的消毒工作；
（三）按照规定建立和保存犬只经营台账，如实记录犬只的品种、数量和流向等；
（四）按照相关法律法规规定做好犬只防疫工作；
（五）采取有效措施防止犬只扰民、破坏环境卫生。
分项义务 · 「从事犬只销售、展览、诊疗、寄养、美容、训练等经营性服务活动的，应当遵守下列规定：」
-/
def check_6bfb76cfe082_43 := review .obligation 5
theorem rule_6bfb76cfe082_43 (xs : List Item) :
    check_6bfb76cfe082_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6bfb76cfe082_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6bfb76cfe082_43 (List.replicate 5 .yes) = .clear := by decide
example : check_6bfb76cfe082_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_6bfb76cfe082_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第二条　本条例适用于本市行政区域内城市公共汽车客运的规划、建设、运营服务和安全管理等活动。
本条例所称城市公共汽车客运，是指在市、县级人民政府确定的区域内，利用符合国家标准和规定的汽车、电车等交通工具和公共服务设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务的活动。
本条例所称城市公共汽车客运服务设施，是指为城市公共汽车客运服务的调度中心、停车场、枢纽站、首末站、换乘站、保养场、站务用房、候车亭、站台、站牌、港湾式停靠站、专属维修设施、公交专用车道、优先通行信号装置、智能化设备以及加气（油）站、电车触线网、整流站和充电站（桩）等相关设施。
地域和事项 · 「本条例适用于本市行政区域内城市公共汽车客运的规划、建设、运营服务和安全管理等活动。」
-/
def domain_5d78b5f33c4b_2 : Domain := ⟨"河北省", "保定市", "城市公共汽车客运的规划、建设、运营服务和安全管理等活动", false⟩
def check_5d78b5f33c4b_2 := route domain_5d78b5f33c4b_2
theorem rule_5d78b5f33c4b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d78b5f33c4b_2 p c fact other = .included ↔ territory domain_5d78b5f33c4b_2 p c ∧
    fact domain_5d78b5f33c4b_2.subject = .yes ∧ (domain_5d78b5f33c4b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d78b5f33c4b_2 p c fact other
example : check_5d78b5f33c4b_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_5d78b5f33c4b_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d78b5f33c4b_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文
第五十条　禁止从事下列危害城市公共汽车客运安全的行为：
（一）妨碍驾驶员正常驾驶的；
（二）非法拦截或者强行上下运营车辆；
（三）非法占用公交车专用道；
（四）在公交车站及其前后三十米范围内非法停放车辆；
（五）擅自操作有警示标志的运营车辆按钮、开关装置，非紧急状态下动用紧急装置或者安全装置；
（六）其他可能危害城市公共汽车客运运营安全的。
客运企业从业人员发现上述行为时，应当及时制止；制止无效的，报告公安机关。公安机关接到报案后应当依法出警，恢复正常运营秩序，并且对涉案人及时处理。
分项禁止 · 「禁止从事下列危害城市公共汽车客运安全的行为：」
-/
def check_5d78b5f33c4b_50 := review .prohibition 6
theorem rule_5d78b5f33c4b_50 (xs : List Item) :
    check_5d78b5f33c4b_50 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_5d78b5f33c4b_50 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_5d78b5f33c4b_50 (List.replicate 6 .no) = .clear := by decide
example : check_5d78b5f33c4b_50 (List.replicate 6 .unknown) = .pending := by decide
example : check_5d78b5f33c4b_50 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文
第四十条　养护管理责任人应当按照城市绿地养护标准进行养护作业，并履行下列职责：
（一）建立日常巡查制度，对损害园林绿化的行为进行劝阻、制止,
劝阻、制止无效的，向园林绿化主管部门报告；
（二）定期检查树木的生长情况，对死亡和缺株的树木花草进行登记并及时补植；
（三）修复、更换毁损或者存在安全隐患的园林绿化设施；
（四）及时进行病虫害防治；
（五）其他养护管理职责。
分项义务 · 「养护管理责任人应当按照城市绿地养护标准进行养护作业，并履行下列职责：」
-/
def check_c0c1300d0bb2_40 := review .obligation 5
theorem rule_c0c1300d0bb2_40 (xs : List Item) :
    check_c0c1300d0bb2_40 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c0c1300d0bb2_40 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c0c1300d0bb2_40 (List.replicate 5 .yes) = .clear := by decide
example : check_c0c1300d0bb2_40 (List.replicate 5 .unknown) = .pending := by decide
example : check_c0c1300d0bb2_40 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第二十一条　经依法批准临时占用城市道路和公共场地举办文化、公益及商业活动的，应当符合下列要求：
（一）设置环境卫生设施，有专门收纳垃圾的人员，保障活动现场及周边区域整洁；
（二）音响设备的噪声值不得超过社会生活环境噪声排放标准；
（三）及时清扫现场，保持周围市容和环境卫生符合要求；
（四）不得影响车辆或者行人通行；
（五）法律、法规规定的其他要求。
分项义务 · 「经依法批准临时占用城市道路和公共场地举办文化、公益及商业活动的，应当符合下列要求：」
-/
def check_85481e54e05b_21 := review .obligation 5
theorem rule_85481e54e05b_21 (xs : List Item) :
    check_85481e54e05b_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_85481e54e05b_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_85481e54e05b_21 (List.replicate 5 .yes) = .clear := by decide
example : check_85481e54e05b_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_85481e54e05b_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第二十三条　城市道路及其附属设施的容貌应当符合下列规定：
（一）道路路面平坦，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离墩、交通指示牌、防护墙、声屏障和照明、排水等设施保持整洁、完好、有效；
（三）在道路和其他公共场地设置井盖（含沟盖、雨箅）等设施，应当保持齐全、完好、正位，与路面保持平顺，无缺损、移位，无堵塞；
（四）信息亭、候车亭、岗亭、邮政信箱、箱式变电间等公用设施保持整洁、完好。
分项义务 · 「城市道路及其附属设施的容貌应当符合下列规定：」
-/
def check_85481e54e05b_23 := review .obligation 4
theorem rule_85481e54e05b_23 (xs : List Item) :
    check_85481e54e05b_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_85481e54e05b_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_85481e54e05b_23 (List.replicate 4 .yes) = .clear := by decide
example : check_85481e54e05b_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_85481e54e05b_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文
第二十五条　城市施工现场作业应当符合下列规定：
（一）建设工程施工应当遵守国家和省大气污染防治法律、法规的规定；
（二）施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施，铁路等特殊路段按有关要求落实；
（三）暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖；
（四）拆除建筑物、构筑物，采取防尘措施；
（五）对车辆进出施工现场道路进行硬化；
（六）建筑土方、工程渣土、建筑垃圾应当及时清运；在场地内堆存的，应当采用密闭式防尘网遮盖；工程渣土、建筑垃圾应当进行资源化处理；
（七）驶离施工现场的车辆保持清洁；
（八）施工排水按规定排放，不得外泄污染路面；
（九）建设工程竣工后，应当及时拆除工地围挡等临时设施，清运建筑垃圾、剩料清理、平整场地；
（十）毗邻的市政设施保护完好，不得擅自移动或者损坏。
分项义务 · 「城市施工现场作业应当符合下列规定：」
-/
def check_85481e54e05b_25 := review .obligation 10
theorem rule_85481e54e05b_25 (xs : List Item) :
    check_85481e54e05b_25 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_85481e54e05b_25 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_85481e54e05b_25 (List.replicate 10 .yes) = .clear := by decide
example : check_85481e54e05b_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_85481e54e05b_25 (List.replicate 9 .no) = .wrongCount := by decide

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文
第二条　本条例适用于本市行政区域内的城市更新活动及其监督管理。
本条例所称城市更新，是指对城市空间形态与功能的持续完善和优化调整，包括：
（一）以城中村、老旧小区、危旧房屋等为更新对象，提升居住品质的城市更新；
（二）以老旧厂区、低效仓储、市场、楼宇等建筑物、构筑物、闲置用地为更新对象，盘活低效资源的城市更新；
（三）以老旧街区、历史文化街区、历史建筑、标志性建筑物、构筑物等为更新对象，提升城市风貌的城市更新；
（四）以老旧城市基础设施和公共服务设施等为更新对象，提升城市功能的城市更新；
（五）以绿色空间、滨水空间、生态廊道等为更新对象，提升生态环境品质的城市更新；
（六）以城市生命线安全工程、灾害防御工程、应急避难工程等为更新对象，提升城市韧性的城市更新；
（七）市、县级人民政府确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新活动及其监督管理。」
-/
def domain_37a0abc9ece6_2 : Domain := ⟨"河北省", "保定市", "的城市更新活动及其监督管理", false⟩
def check_37a0abc9ece6_2 := route domain_37a0abc9ece6_2
theorem rule_37a0abc9ece6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_37a0abc9ece6_2 p c fact other = .included ↔ territory domain_37a0abc9ece6_2 p c ∧
    fact domain_37a0abc9ece6_2.subject = .yes ∧ (domain_37a0abc9ece6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_37a0abc9ece6_2 p c fact other
example : check_37a0abc9ece6_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_37a0abc9ece6_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_37a0abc9ece6_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文
第十五条　物业权利人在城市更新活动中，应当遵守下列规定：
（一）城市更新有关法律、法规规定和制度要求；
（二）配合有关部门组织开展的城市更新相关现状调查、意愿调查等工作，提供相关资料；
（三）履行业主义务，参与共有部分的管理，对共同决定事项进行协商，执行业主依法作出的共同决定；
（四）执行经本人同意或者业主共同决定报有关部门依法审查通过的更新项目实施方案，做好配合工作。
分项义务 · 「物业权利人在城市更新活动中，应当遵守下列规定：」
-/
def check_37a0abc9ece6_15 := review .obligation 4
theorem rule_37a0abc9ece6_15 (xs : List Item) :
    check_37a0abc9ece6_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_37a0abc9ece6_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_37a0abc9ece6_15 (List.replicate 4 .yes) = .clear := by decide
example : check_37a0abc9ece6_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_37a0abc9ece6_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_a1c784951de7_2 : Domain := ⟨"河北省", "保定市", "大气污染防治及其监督管理活动", false⟩
def check_a1c784951de7_2 := route domain_a1c784951de7_2
theorem rule_a1c784951de7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1c784951de7_2 p c fact other = .included ↔ territory domain_a1c784951de7_2 p c ∧
    fact domain_a1c784951de7_2.subject = .yes ∧ (domain_a1c784951de7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1c784951de7_2 p c fact other
example : check_a1c784951de7_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_a1c784951de7_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1c784951de7_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文
第二条　本市行政区域内定窑文化的保护、传承和利用等活动，适用本条例。
地域和事项 · 「本市行政区域内定窑文化的保护、传承和利用等活动，适用本条例。」
-/
def domain_269d24d62c1c_2 : Domain := ⟨"河北省", "保定市", "定窑文化的保护、传承和利用等活动", false⟩
def check_269d24d62c1c_2 := route domain_269d24d62c1c_2
theorem rule_269d24d62c1c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_269d24d62c1c_2 p c fact other = .included ↔ territory domain_269d24d62c1c_2 p c ∧
    fact domain_269d24d62c1c_2.subject = .yes ∧ (domain_269d24d62c1c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_269d24d62c1c_2 p c fact other
example : check_269d24d62c1c_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_269d24d62c1c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_269d24d62c1c_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文
第二条　本市行政区域内工业遗产的普查、认定、保护、利用及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内工业遗产的普查、认定、保护、利用及其监督管理活动，适用本条例。」
-/
def domain_0f896e9abd33_2 : Domain := ⟨"河北省", "保定市", "工业遗产的普查、认定、保护、利用及其监督管理活动", false⟩
def check_0f896e9abd33_2 := route domain_0f896e9abd33_2
theorem rule_0f896e9abd33_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f896e9abd33_2 p c fact other = .included ↔ territory domain_0f896e9abd33_2 p c ∧
    fact domain_0f896e9abd33_2.subject = .yes ∧ (domain_0f896e9abd33_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f896e9abd33_2 p c fact other
example : check_0f896e9abd33_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_0f896e9abd33_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f896e9abd33_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文
第六条　热线工作机构履行下列职责：
（一）统一受理、分类处理诉求事项；
（二）督办考核接诉即办工作；
（三）开展接诉即办队伍建设和人员业务培训；
（四）汇总并分析研判诉求数据；
（五）其他需要承担的事项。
分项义务 · 「热线工作机构履行下列职责：」
-/
def check_4ef4e43f5313_6 := review .obligation 5
theorem rule_4ef4e43f5313_6 (xs : List Item) :
    check_4ef4e43f5313_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4ef4e43f5313_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4ef4e43f5313_6 (List.replicate 5 .yes) = .clear := by decide
example : check_4ef4e43f5313_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_4ef4e43f5313_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文
第七条　承办单位履行下列职责：
（一）健全本单位诉求办理机制，规范工作流程，明确专人负责；
（二）组织办理热线工作机构交办的诉求事项；
（三）对反映相对集中、突出的涉及本单位职责的诉求，进行分析并研究建立长效解决机制；
（四）更新和维护涉及本单位职能范围内的热线知识库信息数据；
（五）协调开展与接诉即办相关的其他工作。
分项义务 · 「承办单位履行下列职责：」
-/
def check_4ef4e43f5313_7 := review .obligation 5
theorem rule_4ef4e43f5313_7 (xs : List Item) :
    check_4ef4e43f5313_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4ef4e43f5313_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4ef4e43f5313_7 (List.replicate 5 .yes) = .clear := by decide
example : check_4ef4e43f5313_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_4ef4e43f5313_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文
第二十二条　承办单位办理诉求应当遵守下列规定：
（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况；
（二）依法履行职责，及时办理诉求；
（三）在规定时限内向诉求人和热线工作机构反馈诉求事项办理情况。
分项义务 · 「承办单位办理诉求应当遵守下列规定：」
-/
def check_4ef4e43f5313_22 := review .obligation 3
theorem rule_4ef4e43f5313_22 (xs : List Item) :
    check_4ef4e43f5313_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4ef4e43f5313_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4ef4e43f5313_22 (List.replicate 3 .yes) = .clear := by decide
example : check_4ef4e43f5313_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_4ef4e43f5313_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第二条　本市行政区域内的文明行为促进工作及其相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法、法律法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作及其相关活动，适用本条例。」
-/
def domain_2d968b67fcb9_2 : Domain := ⟨"河北省", "保定市", "的文明行为促进工作及其相关活动", false⟩
def check_2d968b67fcb9_2 := route domain_2d968b67fcb9_2
theorem rule_2d968b67fcb9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2d968b67fcb9_2 p c fact other = .included ↔ territory domain_2d968b67fcb9_2 p c ∧
    fact domain_2d968b67fcb9_2.subject = .yes ∧ (domain_2d968b67fcb9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2d968b67fcb9_2 p c fact other
example : check_2d968b67fcb9_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_2d968b67fcb9_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2d968b67fcb9_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十条　在维护公共环境卫生方面，应当遵守下列文明行为规范：
（一）维护公共设施与公共场所整洁，不随意涂写、刻画、粘贴、喷涂，不乱发广告、传单；
（二）牌匾、户外广告外观保持完好，使用文字语言规范准确；
（三）养成爱护环境的行为习惯，不随地吐痰、便溺，不乱扔口香糖、塑料袋、烟蒂、果皮、纸屑等废弃物，不乱倒生活垃圾、污水；
（四）减少吸烟行为，不在法律法规禁止吸烟的场所（区域）吸烟；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有传染性呼吸道疾病时佩戴口罩；
（六）保持公厕卫生，爱护公厕设施，文明如厕；
（七）携带犬只等动物外出时，及时清理动物排泄物；
（八）文明祭祀，不随意在公共道路上抛撒、焚烧丧葬祭奠物品；
（九）其他维护公共环境卫生的文明行为规范。
分项义务 · 「在维护公共环境卫生方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_10 := review .obligation 9
theorem rule_2d968b67fcb9_10 (xs : List Item) :
    check_2d968b67fcb9_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2d968b67fcb9_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_10 (List.replicate 9 .yes) = .clear := by decide
example : check_2d968b67fcb9_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_2d968b67fcb9_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十二条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）维护网络安全，自觉抵制网络赌博、电信诈骗等违法犯罪活动；
（二）传播健康信息，不编造、发布或者传播虚假不实、低级庸俗、封建迷信等不良信息；
（三）诚信友好交流，不以发帖、跟帖、转发、评论、智能换脸、智能变声等方式侮辱、诽谤、欺诈他人；
（四）尊重他人权利，拒绝网络暴力，不泄露他人隐私，不拨打骚扰电话，不发送骚扰信息；
（五）遵守商业伦理，利用互联网发布、发送广告，不影响其他用户正常使用网络；
（六）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_12 := review .obligation 6
theorem rule_2d968b67fcb9_12 (xs : List Item) :
    check_2d968b67fcb9_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2d968b67fcb9_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_12 (List.replicate 6 .yes) = .clear := by decide
example : check_2d968b67fcb9_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_2d968b67fcb9_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十三条　在文明旅游方面，应当遵守下列文明行为规范：
（一）尊重当地风俗习惯、文化传统和宗教信仰；
（二）爱护英雄烈士纪念设施，不从事有损纪念英雄烈士环境和氛围的活动；
（三）珍惜旅游资源，保护文物古迹、风景名胜等景观，爱护景区景点公共设施、花草树木，维护景区环境；
（四）遵守景区景点秩序，尊重管理服务人员的劳动，服从管理；
（五）其他文明旅游的行为规范。
分项义务 · 「在文明旅游方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_13 := review .obligation 5
theorem rule_2d968b67fcb9_13 (xs : List Item) :
    check_2d968b67fcb9_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2d968b67fcb9_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_13 (List.replicate 5 .yes) = .clear := by decide
example : check_2d968b67fcb9_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_2d968b67fcb9_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十四条　在文明观赏方面，应当遵守下列文明行为规范：
（一）遵守博物馆、体育馆、剧场等场馆观赏礼仪和秩序，准时入场，有序进出场地，保持场地整洁，服从现场管理；
（二）观看体育比赛、文艺演出时，尊重运动员、教练员、裁判员、演职人员和其他观众，文明喝彩助威；
（三）爱护场馆设施、展品，遵守关于拍照、录音、录像的规定，不破坏、污损、偷拿展品；
（四）观赏动植物时，爱护观赏对象，不惊扰、伤害观赏对象；
（五）其他文明观赏的行为规范。
分项义务 · 「在文明观赏方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_14 := review .obligation 5
theorem rule_2d968b67fcb9_14 (xs : List Item) :
    check_2d968b67fcb9_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2d968b67fcb9_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_14 (List.replicate 5 .yes) = .clear := by decide
example : check_2d968b67fcb9_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_2d968b67fcb9_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十五条　在维护乡村文明方面，应当遵守下列文明行为规范：
（一）注重环境整洁，保持村庄街道卫生，不随意堆放垃圾、粪便、土石、柴草等杂物；
（二）爱护自然生态，不随意倾倒、弃置塑料泡沫、塑料袋、农药瓶、地膜等农业生产废弃物；
（三）养成卫生习惯，不随意向路边、沟渠、河塘、场院等乡村公共场所或者区域丢弃病死畜禽尸体；
（四）妥善处理秸秆，不露天焚烧秸秆和杂物；
（五）其他维护乡村文明的行为规范。
分项义务 · 「在维护乡村文明方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_15 := review .obligation 5
theorem rule_2d968b67fcb9_15 (xs : List Item) :
    check_2d968b67fcb9_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2d968b67fcb9_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_15 (List.replicate 5 .yes) = .clear := by decide
example : check_2d968b67fcb9_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_2d968b67fcb9_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十六条　在维护社区文明方面，应当遵守下列文明行为规范：
（一）不占用公用设施、公共区域，不乱搭乱建，不私拉电线、缆线、管线；
（二）规范有序停放车辆，在指定位置充电；
（三）控制家庭室内装修和其他活动噪声，避免干扰周边居民正常生活；
（四）文明饲养宠物，不干扰他人正常生活，携犬出户挂犬牌、束犬链（绳），不违规饲养烈性犬、大型犬；
（五）其他维护社区文明的行为规范。
分项义务 · 「在维护社区文明方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_16 := review .obligation 5
theorem rule_2d968b67fcb9_16 (xs : List Item) :
    check_2d968b67fcb9_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2d968b67fcb9_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_16 (List.replicate 5 .yes) = .clear := by decide
example : check_2d968b67fcb9_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_2d968b67fcb9_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十八条　在践行职业道德方面，应当遵守下列文明行为规范：
（一）培育职业精神，热爱本职工作，履行岗位职责；
（二）遵守单位规章制度，保守工作秘密，维护单位集体荣誉；
（三）注重创新创造，推动技能传承；
（四）坚持诚实守信，为服务对象提供优质服务；
（五）乐于助人，主动承担社会责任；
（六）其他职业文明行为规范。
分项义务 · 「在践行职业道德方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_18 := review .obligation 6
theorem rule_2d968b67fcb9_18 (xs : List Item) :
    check_2d968b67fcb9_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2d968b67fcb9_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_18 (List.replicate 6 .yes) = .clear := by decide
example : check_2d968b67fcb9_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_2d968b67fcb9_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第十九条　在践行家庭美德方面，应当遵守下列文明行为规范：
（一）树立和传承优良家风，家庭成员互敬互爱，平等相待；
（二）孝敬父母，积极履行赡养义务，经常陪伴照顾老年父母和其他应赡养的老年人；
（三）夫妻和睦，勤俭持家，重视言传身教，关爱未成年子女健康成长；
（四）子女孝顺，体谅父母的辛劳，主动分担家务劳动；
（五）兄弟姐妹友善互爱、相互扶助；
（六）邻里之间和睦共处、相互帮助；
（七）其他家庭文明行为规范。
分项义务 · 「在践行家庭美德方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_19 := review .obligation 7
theorem rule_2d968b67fcb9_19 (xs : List Item) :
    check_2d968b67fcb9_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2d968b67fcb9_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_19 (List.replicate 7 .yes) = .clear := by decide
example : check_2d968b67fcb9_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_2d968b67fcb9_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文
第二十条　在文明健康、绿色环保生活方面，应当遵守下列文明行为规范：
（一）珍惜食物，适量点餐，践行光盘行动，杜绝餐饮浪费；
（二）提倡分餐制，使用公勺公筷，文明饮酒；
（三）不非法食用、买卖野生动物及其制品；
（四）节约水、电、气等资源，减少或者不使用一次性用品，分类投放垃圾；
（五）优先选择步行、骑行、乘坐公共交通工具等方式出行；
（六）参加植树造林、护林、养绿护绿等活动；
（七）提倡移风易俗，文明节俭操办婚丧贺祭事宜；
（八）热爱学习，崇尚科学，注重健身，情趣健康；
（九）其他个人文明行为规范。
分项义务 · 「在文明健康、绿色环保生活方面，应当遵守下列文明行为规范：」
-/
def check_2d968b67fcb9_20 := review .obligation 9
theorem rule_2d968b67fcb9_20 (xs : List Item) :
    check_2d968b67fcb9_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2d968b67fcb9_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2d968b67fcb9_20 (List.replicate 9 .yes) = .clear := by decide
example : check_2d968b67fcb9_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_2d968b67fcb9_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文
第十四条　县级边界河道管理，应当遵守下列规定：
（一）未经市水行政主管部门批准，任何单位和个人不得在边界河道、渠道上扩大排水、加大引水、设障阻水或者缩小河道、渠道断面及过水能力；
（二）未经市水行政主管部门批准，任何单位和个人不得在河道、渠道内修建挑水、挡水、蓄水工程及有损相邻地区利益的工程；
（三）因河道管理发生争议时，应当协商解决，协商不成的，由市人民政府裁决。
分项义务 · 「县级边界河道管理，应当遵守下列规定：」
-/
def check_75e68386fdae_14 := review .obligation 3
theorem rule_75e68386fdae_14 (xs : List Item) :
    check_75e68386fdae_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_75e68386fdae_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_75e68386fdae_14 (List.replicate 3 .yes) = .clear := by decide
example : check_75e68386fdae_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_75e68386fdae_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文
第十八条　清西陵陵区内禁止下列行为：
（一）在文物本体上刻划、涂污或者以其他方式故意损坏；
（二）在古树名木上攀折、绑缚、刻划、钉挂；
（三）采伐、毁坏古树名木；
（四）在文物建筑物内外、海墁、神道、桥梁上下、泊岸、古树名木和风景林木周围堆放砂土、柴草、粮食、垃圾以及其他杂物；
（五）在文物建筑物基础外、古树名木周围限定范围内种植高杆作物、林木等影响文物建筑物安全或者古树名木生长的植物；
（六）未经文物主管部门批准，架设空中输电、通讯线路，埋设地下燃气管道；
（七）车辆碾轧陵寝海墁、神道、桥梁以及泊岸等文物本体；
（八）携带火种进入林区及各组文物建筑物所属的宝山、砂山、案山、朝山、靠山等独立山体；
（九）点放孔明灯、野炊、烧秸秆、焚烧垃圾等未经批准的野外用火；
（十）占用、堵塞、封闭陵区道路，妨碍消防车通行；
（十一）建设污染环境以及破坏生态的项目；
（十二）排放工业污水、废渣、废气等污染物；
（十三）建设有污染环境的经营性动物养殖场、屠宰场；
（十四）其他危及文物本体安全和破坏当地生态环境的行为。
分项禁止 · 「清西陵陵区内禁止下列行为：」
-/
def check_4166e0b9b397_18 := review .prohibition 14
theorem rule_4166e0b9b397_18 (xs : List Item) :
    check_4166e0b9b397_18 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_4166e0b9b397_18 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_4166e0b9b397_18 (List.replicate 14 .no) = .clear := by decide
example : check_4166e0b9b397_18 (List.replicate 14 .unknown) = .pending := by decide
example : check_4166e0b9b397_18 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文
第二条　本条例适用于本市行政区域内的禁牧及其管理活动。
本条例所称禁牧，是指市、县级人民政府在规定期限内对划定的林地、草地、湿地等区域实施封育，禁止放养羊、牛等草食性牲畜的管护措施。
地域和事项 · 「本条例适用于本市行政区域内的禁牧及其管理活动。」
-/
def domain_c6b513582776_2 : Domain := ⟨"河北省", "保定市", "的禁牧及其管理活动", false⟩
def check_c6b513582776_2 := route domain_c6b513582776_2
theorem rule_c6b513582776_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6b513582776_2 p c fact other = .included ↔ territory domain_c6b513582776_2 p c ∧
    fact domain_c6b513582776_2.subject = .yes ∧ (domain_c6b513582776_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6b513582776_2 p c fact other
example : check_c6b513582776_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_c6b513582776_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6b513582776_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文
第二条　本市行政区域内职业教育产教融合以及相关活动，适用本条例。
本条例所称职业教育产教融合，是指政府、行业组织、企业、职业学校协同推进，促进职业教育供给侧和产业需求侧的人才、技术、资本、数据、管理等要素双向融合，培养高素质技术技能人才，服务经济社会高质量发展的活动。
地域和事项 · 「本市行政区域内职业教育产教融合以及相关活动，适用本条例。」
-/
def domain_47a37fefe171_2 : Domain := ⟨"河北省", "保定市", "职业教育产教融合以及相关活动", false⟩
def check_47a37fefe171_2 := route domain_47a37fefe171_2
theorem rule_47a37fefe171_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47a37fefe171_2 p c fact other = .included ↔ territory domain_47a37fefe171_2 p c ∧
    fact domain_47a37fefe171_2.subject = .yes ∧ (domain_47a37fefe171_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47a37fefe171_2 p c fact other
example : check_47a37fefe171_2 "河北省" "保定市" (fun _ => .yes) .no = .included := by decide
example : check_47a37fefe171_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47a37fefe171_2 "河北省" "保定市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文
第四条　市、县级人民政府应当加强对职业教育产教融合工作的领导，健全完善工作协调机制，研究解决职业教育产教融合工作中的重大问题，履行下列职责：
（一）将促进职业教育产教融合纳入国民经济和社会发展规划，组织制定职业教育产教融合促进专项规划；
（二）根据国土空间总体规划、产业发展总体规划以及有关规定，优化职业教育资源的结构和布局；
（三）建立与职业学校办学规模、培养成本、办学质量相适应的财政经费投入与保障机制；
（四）支持依法组建市域产教联合体、行业产教融合共同体、县域经济产教聚合体，推进实体化运行；
（五）对职业教育产教融合工作开展情况进行评估；
（六）对在职业教育产教融合促进工作中作出突出贡献的单位和个人，按照有关规定给予表彰、奖励，宣传展示职业教育产教融合成果和技术技能人才成长成才的典型事迹；
（七）加强与职业教育产教融合创新试点地区的合作交流；
（八）法律、法规规定的其他职责。
分项义务 · 「市、县级人民政府应当加强对职业教育产教融合工作的领导，健全完善工作协调机制，研究解决职业教育产教融合工作中的重大问题，履行下列职责：」
-/
def check_47a37fefe171_4 := review .obligation 8
theorem rule_47a37fefe171_4 (xs : List Item) :
    check_47a37fefe171_4 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_47a37fefe171_4 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_47a37fefe171_4 (List.replicate 8 .yes) = .clear := by decide
example : check_47a37fefe171_4 (List.replicate 8 .unknown) = .pending := by decide
example : check_47a37fefe171_4 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
