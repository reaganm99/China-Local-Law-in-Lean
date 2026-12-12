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

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文
第二条　本市行政区域内体育设施的建设和管理，适用本办法。
地域和事项 · 「本市行政区域内体育设施的建设和管理，适用本办法。」
-/
def domain_b331c9de7f92_2 : Domain := ⟨"山西省", "临汾市", "体育设施的建设和管理", false⟩
def check_b331c9de7f92_2 := route domain_b331c9de7f92_2
theorem rule_b331c9de7f92_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b331c9de7f92_2 p c fact other = .included ↔ territory domain_b331c9de7f92_2 p c ∧
    fact domain_b331c9de7f92_2.subject = .yes ∧ (domain_b331c9de7f92_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b331c9de7f92_2 p c fact other
example : check_b331c9de7f92_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_b331c9de7f92_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b331c9de7f92_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文
第十七条　体育设施管理者应当依法履行下列职责：
（一）建立、健全体育设施安全管理制度；
（二）按规定制定突发事件应急预案；
（三）按规定保养、维修、管理体育设施；
（四）按规定的最低时限向公众开放；
（五）公示服务项目、开放时间等事项；
（六）在醒目位置标明设施的使用方法或者注意事项；
（七）将体育设施的名称、地址、服务项目、突发事件应急预案等内容报体育等主管部门备案。
分项义务 · 「体育设施管理者应当依法履行下列职责：」
-/
def check_b331c9de7f92_17 := review .obligation 7
theorem rule_b331c9de7f92_17 (xs : List Item) :
    check_b331c9de7f92_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b331c9de7f92_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b331c9de7f92_17 (List.replicate 7 .yes) = .clear := by decide
example : check_b331c9de7f92_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_b331c9de7f92_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文
第十八条　农村生活垃圾应当采取村收集、乡（镇）转运、县处理的治理办法。
农村生活垃圾运输应当遵守下列规定：
（一）定期清运；
（二）对已经分类的生活垃圾分装运输、分类处理；
（三）采取密闭或者其他措施，防止运输过程中扬洒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，科学规范作业流程，保持生活垃圾中转站、生活垃圾收集转运点和周边环境干净整洁卫生安全；
（五）法律、法规的其他规定。
分项义务 · 「农村生活垃圾运输应当遵守下列规定：」
-/
def check_d2161f2e7789_18 := review .obligation 5
theorem rule_d2161f2e7789_18 (xs : List Item) :
    check_d2161f2e7789_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d2161f2e7789_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d2161f2e7789_18 (List.replicate 5 .yes) = .clear := by decide
example : check_d2161f2e7789_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_d2161f2e7789_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文
第二条　本市行政区域内，按照规划许可，取得宅基地审批，新建、改建、扩建农村自建房屋的质量管理，适用本办法。
地域和事项 · 「本市行政区域内，按照规划许可，取得宅基地审批，新建、改建、扩建农村自建房屋的质量管理，适用本办法。」
-/
def domain_78ea5423b7fe_2 : Domain := ⟨"山西省", "临汾市", "，按照规划许可，取得宅基地审批，新建、改建、扩建农村自建房屋的质量管理", false⟩
def check_78ea5423b7fe_2 := route domain_78ea5423b7fe_2
theorem rule_78ea5423b7fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78ea5423b7fe_2 p c fact other = .included ↔ territory domain_78ea5423b7fe_2 p c ∧
    fact domain_78ea5423b7fe_2.subject = .yes ∧ (domain_78ea5423b7fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_78ea5423b7fe_2 p c fact other
example : check_78ea5423b7fe_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_78ea5423b7fe_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78ea5423b7fe_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文
第二条　本市行政区域内国家湿地公园的保护与管理，适用本条例。
地域和事项 · 「本市行政区域内国家湿地公园的保护与管理，适用本条例。」
-/
def domain_0cf21354c052_2 : Domain := ⟨"山西省", "临汾市", "国家湿地公园的保护与管理", false⟩
def check_0cf21354c052_2 := route domain_0cf21354c052_2
theorem rule_0cf21354c052_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0cf21354c052_2 p c fact other = .included ↔ territory domain_0cf21354c052_2 p c ∧
    fact domain_0cf21354c052_2.subject = .yes ∧ (domain_0cf21354c052_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0cf21354c052_2 p c fact other
example : check_0cf21354c052_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_0cf21354c052_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0cf21354c052_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文
第十八条　从事犬只经营活动的，应当遵守下列规定：
（一）依法办理市场主体登记、检验等有关手续；
（二）不得占用道路、桥梁、人行天桥、地下通道、公园、广场等公共场所从事犬只经营活动；
（三）不得设置在居民住宅内；
（四）法律、法规规定的其它要求。
分项义务 · 「从事犬只经营活动的，应当遵守下列规定：」
-/
def check_35e55a0b33be_18 := review .obligation 4
theorem rule_35e55a0b33be_18 (xs : List Item) :
    check_35e55a0b33be_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_35e55a0b33be_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_35e55a0b33be_18 (List.replicate 4 .yes) = .clear := by decide
example : check_35e55a0b33be_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_35e55a0b33be_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文
第二十条　养犬人携带犬只外出，应当遵守下列规定：
（一）为犬只佩戴标识牌，束1.5米以内的牵引带，必要时为犬只佩戴嘴套；
（二）即时清理犬只排泄的粪便；
（三）上下学期间不得在中小学校以及幼儿园周边道路携带犬只逗留；
（四）遵守交通规则，避让行人、车辆；
（五）制止犬只吠叫和攻击行为；
（六）法律、法规规定的其他要求。
分项义务 · 「养犬人携带犬只外出，应当遵守下列规定：」
-/
def check_35e55a0b33be_20 := review .obligation 6
theorem rule_35e55a0b33be_20 (xs : List Item) :
    check_35e55a0b33be_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_35e55a0b33be_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_35e55a0b33be_20 (List.replicate 6 .yes) = .clear := by decide
example : check_35e55a0b33be_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_35e55a0b33be_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第十六条　运输建筑垃圾的单位应当符合下列条件：
（一）取得道路运输经营许可证（使用总质量四千五百千克及以下道路运输车辆的除外）、车辆行驶证；
（二）有一定数量并符合本市要求的建筑垃圾运输车辆；
（三）有固定的办公场所、停车场地以及清洗场地和设备；
（四）有健全的运输车辆运营、安全、质量、保养、行政管理制度；
（五）法律、法规规定的其他条件。
分项义务 · 「运输建筑垃圾的单位应当符合下列条件：」
-/
def check_c74753939a5b_16 := review .obligation 5
theorem rule_c74753939a5b_16 (xs : List Item) :
    check_c74753939a5b_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c74753939a5b_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c74753939a5b_16 (List.replicate 5 .yes) = .clear := by decide
example : check_c74753939a5b_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_c74753939a5b_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文
第二十三条　城市建筑垃圾运输单位应当遵守下列规定：
（一）运输车辆的卫星定位监控装置设备异常时，应当停止运输并向市人民政府城市管理主管部门报告；
（二）运输车辆驶出工地时应当做到顶盖密闭达标、车轮冲洗干净、车身清扫干净、后厢板无缝隙；
（三）运输车辆行驶过程中密闭运输，不得沿途遗撒；
（四）按照准运证载明的路线、时间运往指定场所；
（五）实行分类运输，不得与生活垃圾混装运输；
（六）不得随意篡改卫星定位监控装置的相关数据；
（七）法律、法规的其他规定。
分项义务 · 「城市建筑垃圾运输单位应当遵守下列规定：」
-/
def check_c74753939a5b_23 := review .obligation 7
theorem rule_c74753939a5b_23 (xs : List Item) :
    check_c74753939a5b_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c74753939a5b_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c74753939a5b_23 (List.replicate 7 .yes) = .clear := by decide
example : check_c74753939a5b_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_c74753939a5b_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文
第十八条　城市生活垃圾处理单位应当遵守下列规定：
（一）制定安全生产管理制度和应急预案，配备合格的管理人员、操作人员和必要的安全设施；
（二）按照规定的时间、要求接收生活垃圾；
（三）按照技术规范、操作规程和污染控制标准要求处理生活垃圾，保证各类污染物达标排放；
（四）建立管理台账，定期向市、县（市、区）人民政府相关主管部门报送接收、处理生活垃圾的种类、数量以及资源化利用产品质量检验报告、销售量等情况；
（五）按照国家和山西省有关规定，安装使用监测设备，实时监测污染物排放情况，将污染排放数据实时公开，监测设备应当与所在地生态环境主管部门的监控设备联网；
（六）法律、法规、规章的其他规定。
分项义务 · 「城市生活垃圾处理单位应当遵守下列规定：」
-/
def check_fd6de7a768f1_18 := review .obligation 6
theorem rule_fd6de7a768f1_18 (xs : List Item) :
    check_fd6de7a768f1_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fd6de7a768f1_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fd6de7a768f1_18 (List.replicate 6 .yes) = .clear := by decide
example : check_fd6de7a768f1_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_fd6de7a768f1_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文
第二条　本市行政区域内的大气污染防治及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的大气污染防治及其监督管理，适用本条例。」
-/
def domain_d442be7e0010_2 : Domain := ⟨"山西省", "临汾市", "的大气污染防治及其监督管理", false⟩
def check_d442be7e0010_2 := route domain_d442be7e0010_2
theorem rule_d442be7e0010_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d442be7e0010_2 p c fact other = .included ↔ territory domain_d442be7e0010_2 p c ∧
    fact domain_d442be7e0010_2.subject = .yes ∧ (domain_d442be7e0010_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d442be7e0010_2 p c fact other
example : check_d442be7e0010_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_d442be7e0010_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d442be7e0010_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文
第二条　本市行政区域内建筑工程的新建、改建、扩建和建（构）筑物的拆除等工程施工活动以及相关运输活动的扬尘污染防治，适用本规定。
地域和事项 · 「本市行政区域内建筑工程的新建、改建、扩建和建（构）筑物的拆除等工程施工活动以及相关运输活动的扬尘污染防治，适用本规定。」
-/
def domain_d3f127b8f70e_2 : Domain := ⟨"山西省", "临汾市", "建筑工程的新建、改建、扩建和建（构）筑物的拆除等工程施工活动以及相关运输活动的扬尘污染防治", false⟩
def check_d3f127b8f70e_2 := route domain_d3f127b8f70e_2
theorem rule_d3f127b8f70e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d3f127b8f70e_2 p c fact other = .included ↔ territory domain_d3f127b8f70e_2 p c ∧
    fact domain_d3f127b8f70e_2.subject = .yes ∧ (domain_d3f127b8f70e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d3f127b8f70e_2 p c fact other
example : check_d3f127b8f70e_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_d3f127b8f70e_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d3f127b8f70e_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_f2d790909ac1_2 : Domain := ⟨"山西省", "临汾市", "文明行为促进工作", false⟩
def check_f2d790909ac1_2 := route domain_f2d790909ac1_2
theorem rule_f2d790909ac1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f2d790909ac1_2 p c fact other = .included ↔ territory domain_f2d790909ac1_2 p c ∧
    fact domain_f2d790909ac1_2.subject = .yes ∧ (domain_f2d790909ac1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f2d790909ac1_2 p c fact other
example : check_f2d790909ac1_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_f2d790909ac1_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f2d790909ac1_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文
第二十五条　文物建筑电气线路的敷设、电气设备安装和维修、使用应当符合下列规定：
（一）除用于展示、照明、生活、经营、办公、教学、宗教等活动必需的用电设备和监测报警设备外，禁止设置其他电气设备、使用白炽灯、高压汞灯等高温照明灯具，电气设备应当选用合格产品，用电结束后应当切断电源；
（二）禁止架空敷设电气线路；
（三）电气线路敷设、电气设备安装和维修由具备职业资格的人员操作；
（四）配电线路设置与电气设备相匹配的短路、过载保护装置，电气线路的敷设符合相关技术标准和管理规定；
（五）配电箱、开关、插座、照明灯具和电气取暖设备安装、放置在不燃材料上，靠近可燃物时，采用不燃材料进行防火隔离；
（六）夜景照明、亮化、装饰等工程使用的灯具禁止直接安装在文物建筑上，在文物建筑外安装灯具的应当保持安全距离。
管理机构应当每年聘请专业机构对电气线路至少进行一次安全检测。
分项义务 · 「文物建筑电气线路的敷设、电气设备安装和维修、使用应当符合下列规定：」
-/
def check_ba257292c685_25 := review .obligation 6
theorem rule_ba257292c685_25 (xs : List Item) :
    check_ba257292c685_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ba257292c685_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ba257292c685_25 (List.replicate 6 .yes) = .clear := by decide
example : check_ba257292c685_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_ba257292c685_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文
第三十三条　在文物保护单位保护范围内施工的，管理机构应当与施工单位签订消防安全管理协议，约定各自的消防安全职责。
施工单位在施工中应当遵守下列规定：
（一）明确专人负责文物建筑施工现场的消防安全；
（二）明确施工区和非施工区，在非施工区不得开展现场加工、作业等活动；
（三）不得损坏消防设施；
（四）搭建的临时建筑的建筑构件燃烧性能符合消防安全技术规范和管理规定；
（五）使用的油漆、稀料等易燃危险品存放在文物建筑保护范围外，实行限量领取；
（六）电焊、气焊等特种作业的人员应当持证上岗；
（七）需要动火作业的，依法办理审批手续，明确现场监管人员，配置灭火器材，采取消防安全措施，作业结束后，应当确认无遗留火种；
（八）及时清理易燃、可燃材料及杂物；
（九）法律、法规中的其他规定。
分项义务 · 「施工单位在施工中应当遵守下列规定：」
-/
def check_ba257292c685_33 := review .obligation 9
theorem rule_ba257292c685_33 (xs : List Item) :
    check_ba257292c685_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ba257292c685_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ba257292c685_33 (List.replicate 9 .yes) = .clear := by decide
example : check_ba257292c685_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_ba257292c685_33 (List.replicate 8 .no) = .wrongCount := by decide

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文
第二条　本市行政区域内旅游资源的保护、开发以及监督管理等活动，适用本办法。
地域和事项 · 「本市行政区域内旅游资源的保护、开发以及监督管理等活动，适用本办法。」
-/
def domain_02a3183be6c9_2 : Domain := ⟨"山西省", "临汾市", "旅游资源的保护、开发以及监督管理等活动", false⟩
def check_02a3183be6c9_2 := route domain_02a3183be6c9_2
theorem rule_02a3183be6c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_02a3183be6c9_2 p c fact other = .included ↔ territory domain_02a3183be6c9_2 p c ∧
    fact domain_02a3183be6c9_2.subject = .yes ∧ (domain_02a3183be6c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_02a3183be6c9_2 p c fact other
example : check_02a3183be6c9_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_02a3183be6c9_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_02a3183be6c9_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文
第二条　本规定适用于本市行政区域内的燃煤污染防治。
地域和事项 · 「本规定适用于本市行政区域内的燃煤污染防治。」
-/
def domain_80641606b31d_2 : Domain := ⟨"山西省", "临汾市", "的燃煤污染防治", false⟩
def check_80641606b31d_2 := route domain_80641606b31d_2
theorem rule_80641606b31d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80641606b31d_2 p c fact other = .included ↔ territory domain_80641606b31d_2 p c ∧
    fact domain_80641606b31d_2.subject = .yes ∧ (domain_80641606b31d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80641606b31d_2 p c fact other
example : check_80641606b31d_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_80641606b31d_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80641606b31d_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第二条　本市行政区域内电动自行车的生产、销售、维修、登记、通行、停放、充电以及相关管理活动，适用本条例。
本条例所称电动自行车是指以蓄电池作为辅助能源，具有脚踏骑行功能，能实现电助动、电驱动功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、维修、登记、通行、停放、充电以及相关管理活动，适用本条例。」
-/
def domain_b2dfcd624314_2 : Domain := ⟨"山西省", "临汾市", "电动自行车的生产、销售、维修、登记、通行、停放、充电以及相关管理活动", false⟩
def check_b2dfcd624314_2 := route domain_b2dfcd624314_2
theorem rule_b2dfcd624314_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2dfcd624314_2 p c fact other = .included ↔ territory domain_b2dfcd624314_2 p c ∧
    fact domain_b2dfcd624314_2.subject = .yes ∧ (domain_b2dfcd624314_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2dfcd624314_2 p c fact other
example : check_b2dfcd624314_2 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_b2dfcd624314_2 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2dfcd624314_2 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第十条　电动自行车销售者，应当遵守下列规定：
（一）验明电动自行车合格证明和其他标识，建立进货、实名制销售台账；
（二）建立明示告知制度，在销售场所通过公开告示、销售凭证中载明等方式，向消费者承诺其所售电动自行车符合本条例的规定；
（三）销售时向消费者提供产品质量合格证和发票，并告知所售电动自行车的安全驾驶知识和注意事项；
（四）售出后提示或者帮助消费者进行注册登记。
本条例实施后购置的电动自行车因不符合国家标准不予登记的，消费者可以要求销售者退货或者换货。
分项义务 · 「电动自行车销售者，应当遵守下列规定：」
-/
def check_b2dfcd624314_10 := review .obligation 4
theorem rule_b2dfcd624314_10 (xs : List Item) :
    check_b2dfcd624314_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b2dfcd624314_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b2dfcd624314_10 (List.replicate 4 .yes) = .clear := by decide
example : check_b2dfcd624314_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_b2dfcd624314_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第十一条　电动自行车维修者，应当遵守下列规定：
（一）使用质量检验合格、符合相应标准的电动自行车零配件；
（二）维修或者更换的电动机符合原车出厂设置的额定功率，在发票中载明更换的电动机编码；
（三）维修或者更换的蓄电池符合原车出厂设置的额定电压和规定电流；
（四）法律、法规关于电动自行车维修的其他规定。
分项义务 · 「电动自行车维修者，应当遵守下列规定：」
-/
def check_b2dfcd624314_11 := review .obligation 4
theorem rule_b2dfcd624314_11 (xs : List Item) :
    check_b2dfcd624314_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b2dfcd624314_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b2dfcd624314_11 (List.replicate 4 .yes) = .clear := by decide
example : check_b2dfcd624314_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_b2dfcd624314_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第二十一条　有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记，不得上道路行驶：
（一）因车辆毁坏、灭失、报废等原因不再使用的；
（二）因质量问题退车的；
（三）需要注销的其他情形。
过渡期备案管理的不符合国家标准的电动自行车，过渡期限届满，号牌由市公安机关交通管理部门予以注销。
列举情形之一 · 「有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记，不得上道路行驶：」
-/
def check_b2dfcd624314_21 := review .alternative 3
theorem rule_b2dfcd624314_21 (xs : List Item) :
    check_b2dfcd624314_21 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b2dfcd624314_21 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b2dfcd624314_21 (List.replicate 3 .no) = .clear := by decide
example : check_b2dfcd624314_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_b2dfcd624314_21 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文
第三十二条　电动自行车停放、充电时，不得有下列行为：
（一）在建筑内的首层门厅、共用走道、楼梯间、疏散通道、安全出口等公共区域停放或者充电；
（二）在人员密集场所内为电动自行车充电；
（三）圈占、遮挡消火栓，占用防火间距或妨碍消防车通道；
（四）违反安全用电要求乱拉电线和插座充电；
（五）使用老化、破损的蓄电池、充电器、插座；
（六）其他违反消防安全规定的行为。
违反前款规定的，管理者、物业服务企业、业主委员会和业主等有权予以劝阻、制止；不听劝阻、制止的，可以向负有消防监督管理职责的部门报告。
分项禁止 · 「电动自行车停放、充电时，不得有下列行为：」
-/
def check_b2dfcd624314_32 := review .prohibition 6
theorem rule_b2dfcd624314_32 (xs : List Item) :
    check_b2dfcd624314_32 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_b2dfcd624314_32 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_b2dfcd624314_32 (List.replicate 6 .no) = .clear := by decide
example : check_b2dfcd624314_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_b2dfcd624314_32 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文
第三条　本市行政区域内禁止燃放烟花爆竹活动及其监督管理，适用本规定。
地域和事项 · 「本市行政区域内禁止燃放烟花爆竹活动及其监督管理，适用本规定。」
-/
def domain_3aa56ace5c8f_3 : Domain := ⟨"山西省", "临汾市", "禁止燃放烟花爆竹活动及其监督管理", false⟩
def check_3aa56ace5c8f_3 := route domain_3aa56ace5c8f_3
theorem rule_3aa56ace5c8f_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3aa56ace5c8f_3 p c fact other = .included ↔ territory domain_3aa56ace5c8f_3 p c ∧
    fact domain_3aa56ace5c8f_3.subject = .yes ∧ (domain_3aa56ace5c8f_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_3aa56ace5c8f_3 p c fact other
example : check_3aa56ace5c8f_3 "山西省" "临汾市" (fun _ => .yes) .no = .included := by decide
example : check_3aa56ace5c8f_3 "山西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3aa56ace5c8f_3 "山西省" "临汾市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文
第十五条　红色文化资源保护责任人应当履行下列责任：
（一）进行日常保养、维护；
（二）落实安全防护措施，及时消除自然、人为因素引起的安全隐患；
（三）发现重大险情或者隐患，立即向有关部门报告并采取相应抢救保护措施；
（四）及时制止破坏红色文化资源的行为，并向有关部门报告；
（五）配合有关部门进行日常检查和宣传教育；
（六）法律、法规规定的其他保护责任。
分项义务 · 「红色文化资源保护责任人应当履行下列责任：」
-/
def check_91d93685b12e_15 := review .obligation 6
theorem rule_91d93685b12e_15 (xs : List Item) :
    check_91d93685b12e_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_91d93685b12e_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_91d93685b12e_15 (List.replicate 6 .yes) = .clear := by decide
example : check_91d93685b12e_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_91d93685b12e_15 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
