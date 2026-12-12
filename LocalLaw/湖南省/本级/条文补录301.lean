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

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第九条　船舶所有人、经营人应当履行下列义务：
（一）建立健全并落实安全生产管理制度和措施，按照规定设立安全管理机构、配备安全管理人员；
（二）保证船舶适航、船员适任，制定船舶调度、使用、维修、保养制度和操作规程；
（三）制定水上交通安全应急预案，并定期演习；
（四）保证安全生产管理工作必要的投入；
（五）落实安全责任制，及时消除安全隐患；
（六）依法报告水上交通事故；
（七）法律、法规规定的其他义务。
客运经营人应当定期开展客运航线安全评估。
分项义务 · 「船舶所有人、经营人应当履行下列义务：」
-/
def check_2916068213cd_9 := review .obligation 7
theorem rule_2916068213cd_9 (xs : List Item) :
    check_2916068213cd_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2916068213cd_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2916068213cd_9 (List.replicate 7 .yes) = .clear := by decide
example : check_2916068213cd_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_2916068213cd_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第十四条　有下列情形之一的，渡船不得开航：
（一）能见度不良、风力超过渡船抗风等级、水位超过停航封渡水位线等不适航的天气、水文条件；
（二）超载或者装载不当；
（三）渡船存在可能影响航行安全的隐患；
（四）易燃、易爆等危险品和乘客同船混载，或者装运危险品的车辆和客运车辆同船混载；
（五）船员、救生器材配备不符合规定要求；
（六）乘客不按规定穿（拿)救生衣或者救生浮具；
（七）乘客在船上打架斗殴、寻衅滋事；
（八）其他可能危及渡运安全的情形。
不具备夜航条件的渡船，不得夜航。
列举情形之一 · 「有下列情形之一的，渡船不得开航：」
-/
def check_2916068213cd_14 := review .alternative 8
theorem rule_2916068213cd_14 (xs : List Item) :
    check_2916068213cd_14 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_2916068213cd_14 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_2916068213cd_14 (List.replicate 8 .no) = .clear := by decide
example : check_2916068213cd_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_2916068213cd_14 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文
第十九条　禁止在航道内采砂。
在航道以外的河道从事采砂活动可能影响通航安全的，应当遵守下列规定：
（一）按照国家规定设立信号标志；
（二）及时清理现场、平整河道；
（三）不得为运砂船超限装载；
（四）不得在当日二十时至次日六时时段作业。
水行政主管部门或者采砂管理机构应当落实运砂船签单发航制度，水行政主管部门应当依法查处无证采砂、超限配载、夜间采挖等违法采砂行为。
分项义务 · 「在航道以外的河道从事采砂活动可能影响通航安全的，应当遵守下列规定：」
-/
def check_2916068213cd_19 := review .obligation 4
theorem rule_2916068213cd_19 (xs : List Item) :
    check_2916068213cd_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2916068213cd_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2916068213cd_19 (List.replicate 4 .yes) = .clear := by decide
example : check_2916068213cd_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_2916068213cd_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文
第十一条　中国（湖南）自由贸易试验区工作办公室负责组织落实自贸试验区改革试点任务，统筹协调自贸试验区建设发展有关事务，履行下列职责：
（一）贯彻执行自贸试验区建设发展的法律、法规、规章和政策；
（二）研究拟订自贸试验区发展规划、重大工作计划，完善自贸试验区制度建设；
（三）协调、指导、督促自贸试验区改革试点任务落实，检查评估落实情况，总结创新案例，复制推广创新成果；
（四）对接国家自贸试验区工作主管部门，争取国家有关部门支持；
（五）加强与其他自贸试验区（港）的交流联络，建立合作机制；
（六）指导片区科学推进重大项目，合理安排本地区财政资金、债券资金，积极引进社会资本，推动自贸试验区加快发展；
（七）负责自贸试验区对外宣传工作，统筹媒体资源，加强建设成果推介；
（八）省人民政府赋予的其他职责。
分项义务 · 「中国（湖南）自由贸易试验区工作办公室负责组织落实自贸试验区改革试点任务，统筹协调自贸试验区建设发展有关事务，履行下列职责：」
-/
def check_d2f6b02d9abf_11 := review .obligation 8
theorem rule_d2f6b02d9abf_11 (xs : List Item) :
    check_d2f6b02d9abf_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d2f6b02d9abf_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d2f6b02d9abf_11 (List.replicate 8 .yes) = .clear := by decide
example : check_d2f6b02d9abf_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_d2f6b02d9abf_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文
第十四条　片区所在市人民政府设立的片区管理机构具体负责片区建设、管理与服务等事务，履行下列职责：
（一）组织实施片区发展规划、实施方案；
（二）落实自贸试验区的政策措施和片区改革试点工作，探索改革创新的制度举措；
（三）制定实施片区管理制度；
（四）依法行使片区内的行政许可等经济社会管理权限；
（五）负责片区内的招商引资、经济贸易、统计等经济事务的管理，统筹片区重大项目建设、产业发展和优化营商环境等相关工作；
（六）协调有关部门在片区内的行政管理工作；
（七）省、片区所在市人民政府赋予的其他职责。
分项义务 · 「片区所在市人民政府设立的片区管理机构具体负责片区建设、管理与服务等事务，履行下列职责：」
-/
def check_d2f6b02d9abf_14 := review .obligation 7
theorem rule_d2f6b02d9abf_14 (xs : List Item) :
    check_d2f6b02d9abf_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d2f6b02d9abf_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d2f6b02d9abf_14 (List.replicate 7 .yes) = .clear := by decide
example : check_d2f6b02d9abf_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_d2f6b02d9abf_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文
第十条　在中小学校、幼儿园周边一定范围内进行规划建设活动，应当遵守下列规定：
（一）周边一千米范围内，不得新建殡仪馆、污水处理厂、垃圾填埋场；
（二）周边五百米范围内，不得新建看守所、强制戒毒所、监狱等羁押场所；
（三）周边三百米范围内，不得新建车站、码头、集贸市场等嘈杂场所；
（四）不得进行其他可能影响中小学校、幼儿园教学秩序和安全的规划建设活动。
中小学校、幼儿园选址应当避开地质灾害、洪涝灾害、地震危险地段等危险区域。临坡、切坡建设中小学校、幼儿园应当遵守国家和省有关规定。
高压电线、长输天然气管道、输油管道或者市政道路等不得穿越或者跨越中小学校、幼儿园；易燃易爆、剧毒、放射性、腐蚀性等危险物品生产、经营、储存、使用场所或者设施与中小学校、幼儿园的间隔距离应当符合国家和省有关规定。
在中小学校、幼儿园周边二百米范围内，不得设立互联网上网服务营业场所、营业性电子游戏室、桌球室、歌舞厅等影响正常教学秩序和青少年身心健康的经营性场所。
分项义务 · 「在中小学校、幼儿园周边一定范围内进行规划建设活动，应当遵守下列规定：」
-/
def check_a8312104dc2c_10 := review .obligation 4
theorem rule_a8312104dc2c_10 (xs : List Item) :
    check_a8312104dc2c_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a8312104dc2c_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a8312104dc2c_10 (List.replicate 4 .yes) = .clear := by decide
example : check_a8312104dc2c_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_a8312104dc2c_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文
第二条　本省行政区域内乡村公路的规划、建设、养护和管理，适用本条例。
本条例所称乡村公路，包括乡道和村道及其桥梁、隧道和渡口。具体范围由省人民政府根据国家有关规定划定。
地域和事项 · 「本省行政区域内乡村公路的规划、建设、养护和管理，适用本条例。」
-/
def domain_d40ee9839b61_2 : Domain := ⟨"湖南省", "", "乡村公路的规划、建设、养护和管理", false⟩
def check_d40ee9839b61_2 := route domain_d40ee9839b61_2
theorem rule_d40ee9839b61_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d40ee9839b61_2 p c fact other = .included ↔ territory domain_d40ee9839b61_2 p c ∧
    fact domain_d40ee9839b61_2.subject = .yes ∧ (domain_d40ee9839b61_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d40ee9839b61_2 p c fact other
example : check_d40ee9839b61_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d40ee9839b61_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d40ee9839b61_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文
第二条　本省行政区域内交通建设工程质量与安全生产及对其进行监督管理，适用本条例。
地域和事项 · 「本省行政区域内交通建设工程质量与安全生产及对其进行监督管理，适用本条例。」
-/
def domain_402b560b7c07_2 : Domain := ⟨"湖南省", "", "交通建设工程质量与安全生产及对其进行监督管理", false⟩
def check_402b560b7c07_2 := route domain_402b560b7c07_2
theorem rule_402b560b7c07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_402b560b7c07_2 p c fact other = .included ↔ territory domain_402b560b7c07_2 p c ∧
    fact domain_402b560b7c07_2.subject = .yes ∧ (domain_402b560b7c07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_402b560b7c07_2 p c fact other
example : check_402b560b7c07_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_402b560b7c07_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_402b560b7c07_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文
第二条　本省行政区域内通过人力资源市场进行的求职招聘、人力资源服务以及对人力资源市场的监督管理，适用本条例。
地域和事项 · 「本省行政区域内通过人力资源市场进行的求职招聘、人力资源服务以及对人力资源市场的监督管理，适用本条例。」
-/
def domain_06004adb6b71_2 : Domain := ⟨"湖南省", "", "通过人力资源市场进行的求职招聘、人力资源服务以及对人力资源市场的监督管理", false⟩
def check_06004adb6b71_2 := route domain_06004adb6b71_2
theorem rule_06004adb6b71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_06004adb6b71_2 p c fact other = .included ↔ territory domain_06004adb6b71_2 p c ∧
    fact domain_06004adb6b71_2.subject = .yes ∧ (domain_06004adb6b71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_06004adb6b71_2 p c fact other
example : check_06004adb6b71_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_06004adb6b71_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_06004adb6b71_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文
第十七条　经营者进行价格活动，应当遵守下列规定：
（一）执行政府指导价、政府定价和价格干预措施、价格紧急措施以及其他法定价格措施；
（二）对价格主管部门依法开展的定价成本监审、价格监测和其他价格监督检查活动予以配合，提供有关账簿、单据、凭证、文件、电子信息等资料，并保证资料真实、准确、完整；
（三）建立健全内部价格管理制度。
分项义务 · 「经营者进行价格活动，应当遵守下列规定：」
-/
def check_44b241a4025d_17 := review .obligation 3
theorem rule_44b241a4025d_17 (xs : List Item) :
    check_44b241a4025d_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_44b241a4025d_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_44b241a4025d_17 (List.replicate 3 .yes) = .clear := by decide
example : check_44b241a4025d_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_44b241a4025d_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文
第六条　传统村落所在地村（居）民委员会应当发挥村（居）民自治作用，尊重村（居）民意愿，建立村（居）民民主决策、管理以及监督的参与机制，保障村（居）民的合法权益，履行下列职责：
（一）组织村（居）民代表参与传统村落保护规划的编制实施和监督；
（二）落实安全责任，做好村落日常巡查与风险防控工作，对违反传统村落保护规定的行为进行劝阻和制止，并及时向乡镇人民政府、街道办事处或者有关部门报告；
（三）引导、支持村（居）民开展乡村文化活动，挖掘、弘扬优秀传统民风民俗，并保护与之相关的空间场所、物质载体。
分项义务 · 「传统村落所在地村（居）民委员会应当发挥村（居）民自治作用，尊重村（居）民意愿，建立村（居）民民主决策、管理以及监督的参与机制，保障村（居）民的合法权益，履行下列职责：」
-/
def check_a313fc5eb6e1_6 := review .obligation 3
theorem rule_a313fc5eb6e1_6 (xs : List Item) :
    check_a313fc5eb6e1_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a313fc5eb6e1_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a313fc5eb6e1_6 (List.replicate 3 .yes) = .clear := by decide
example : check_a313fc5eb6e1_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_a313fc5eb6e1_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文
第二条　本省行政区域内的体育后备人才培养、管理及保障活动，适用本条例。
本条例所称体育后备人才，是指在身体和心理上具有较高体育运动能力潜质、参加体育后备人才培养机构业余体育训练的青少年和儿童。
本条例所称体育后备人才培养机构，是指开展体育后备人才培养的体育运动学校、体育传统特色学校、新型体育运动学校和体育社会团体等组织。
地域和事项 · 「本省行政区域内的体育后备人才培养、管理及保障活动，适用本条例。」
-/
def domain_0014102361e9_2 : Domain := ⟨"湖南省", "", "的体育后备人才培养、管理及保障活动", false⟩
def check_0014102361e9_2 := route domain_0014102361e9_2
theorem rule_0014102361e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0014102361e9_2 p c fact other = .included ↔ territory domain_0014102361e9_2 p c ∧
    fact domain_0014102361e9_2.subject = .yes ∧ (domain_0014102361e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0014102361e9_2 p c fact other
example : check_0014102361e9_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_0014102361e9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0014102361e9_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文
第一条　本省行政区域内促进义务教育和高中阶段教育学校（以下简称学校）的中小学生体育锻炼工作，适用本规定。
本规定所称中小学生体育锻炼，是指中小学生参加的体育课和校内外其他各类体育活动。
地域和事项 · 「本省行政区域内促进义务教育和高中阶段教育学校（以下简称学校）的中小学生体育锻炼工作，适用本规定。」
-/
def domain_62cbda9d1911_1 : Domain := ⟨"湖南省", "", "促进义务教育和高中阶段教育学校（以下简称学校）的中小学生体育锻炼工作", false⟩
def check_62cbda9d1911_1 := route domain_62cbda9d1911_1
theorem rule_62cbda9d1911_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_62cbda9d1911_1 p c fact other = .included ↔ territory domain_62cbda9d1911_1 p c ∧
    fact domain_62cbda9d1911_1.subject = .yes ∧ (domain_62cbda9d1911_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_62cbda9d1911_1 p c fact other
example : check_62cbda9d1911_1 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_62cbda9d1911_1 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_62cbda9d1911_1 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文
第二条　在本省行政区域内开发利用农村可再生能源以及从事相关管理活动，适用本条例。
本条例所称农村可再生能源，是指农村的生物质能、太阳能、风能、微水能、地热能等非化石能源。
地域和事项 · 「在本省行政区域内开发利用农村可再生能源以及从事相关管理活动，适用本条例。」
-/
def domain_3c4cde2b26c8_2 : Domain := ⟨"湖南省", "", "开发利用农村可再生能源以及从事相关管理活动", false⟩
def check_3c4cde2b26c8_2 := route domain_3c4cde2b26c8_2
theorem rule_3c4cde2b26c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c4cde2b26c8_2 p c fact other = .included ↔ territory domain_3c4cde2b26c8_2 p c ∧
    fact domain_3c4cde2b26c8_2.subject = .yes ∧ (domain_3c4cde2b26c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c4cde2b26c8_2 p c fact other
example : check_3c4cde2b26c8_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_3c4cde2b26c8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c4cde2b26c8_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文
第十九条　县级以上人民政府主管农村能源工作的部门履行下列职责：
(一)贯彻实施农村可再生能源的法律、法规和政策；
(二)开展资源调查，组织编制、实施农村可再生能源开发利用规划；
(三)组织指导农村可再生能源科学技术开发、新技术引进、推广；
(四)指导农村可再生能源服务体系建设、开发利用项目的实施；
(五)会同有关部门执行农村可再生能源技术和产品标准，协同市场监督管理部门进行质量监督和市场监管；
(六)法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府主管农村能源工作的部门履行下列职责：」
-/
def check_3c4cde2b26c8_19 := review .obligation 6
theorem rule_3c4cde2b26c8_19 (xs : List Item) :
    check_3c4cde2b26c8_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3c4cde2b26c8_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3c4cde2b26c8_19 (List.replicate 6 .yes) = .clear := by decide
example : check_3c4cde2b26c8_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_3c4cde2b26c8_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文
第二条　本省行政区域内人力资源和社会保障部门对用人单位、就业服务机构遵守劳动保障法律法规的情况进行监督检查，并对违反劳动保障法律法规的行为作出处理的行政执法活动，适用本条例。
本条例所称用人单位是指企业和个体工商户。国家机关、事业单位、社会团体执行劳动保障法律法规的情况，由人力资源和社会保障部门依照本条例实施劳动保障监察。
本条例所称就业服务机构是指职业介绍机构、职业技能培训机构和职业技能考核鉴定机构。
地域和事项 · 「本省行政区域内人力资源和社会保障部门对用人单位、就业服务机构遵守劳动保障法律法规的情况进行监督检查，并对违反劳动保障法律法规的行为作出处理的行政执法活动，适用本条例。」
-/
def domain_869b89dc5a13_2 : Domain := ⟨"湖南省", "", "人力资源和社会保障部门对用人单位、就业服务机构遵守劳动保障法律法规的情况进行监督检查，并对违反劳动保障法律法规的行为作出处理的行政执法活动", false⟩
def check_869b89dc5a13_2 := route domain_869b89dc5a13_2
theorem rule_869b89dc5a13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_869b89dc5a13_2 p c fact other = .included ↔ territory domain_869b89dc5a13_2 p c ∧
    fact domain_869b89dc5a13_2.subject = .yes ∧ (domain_869b89dc5a13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_869b89dc5a13_2 p c fact other
example : check_869b89dc5a13_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_869b89dc5a13_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_869b89dc5a13_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文
第十条　募捐人开展募捐活动前，应当制定募捐方案，报募捐人登记的民政部门备案，并在国务院民政部门指定的信息平台公布。募捐方案应当包括下列内容：
（一）募捐的目的、时间、地域；
（二）募捐的方式；
（三）募捐财产的使用计划；
（四）工作成本列支计划；
（五）其他。
募捐方案未包含前款规定内容或者有其他不符合法律、法规规定情形的，民政部门应当及时指明并督促募捐人纠正。
募捐人应当按照公布的募捐方案进行募捐。
分项义务 · 「募捐方案应当包括下列内容：」
-/
def check_34028403cd11_10 := review .obligation 5
theorem rule_34028403cd11_10 (xs : List Item) :
    check_34028403cd11_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_34028403cd11_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_34028403cd11_10 (List.replicate 5 .yes) = .clear := by decide
example : check_34028403cd11_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_34028403cd11_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文
第十四条　募捐人应当依法在国务院民政部门指定的信息平台发布募捐情况公告书。
募捐情况公告书应当载明下列事项：
（一）实际募捐的起止时间；
（二）募捐财产的种类及数量；
（三）捐赠人姓名或者名称（捐赠人要求保密的除外），捐赠财产种类、数量或者价值，捐赠时间；
（四）其他应当载明的事项。
捐赠人对募捐情况公告书内容有异议的，可以要求募捐人予以更正；募捐人拒不更正的，捐赠人可以申请民政部门依法处理。
分项义务 · 「募捐情况公告书应当载明下列事项：」
-/
def check_34028403cd11_14 := review .obligation 4
theorem rule_34028403cd11_14 (xs : List Item) :
    check_34028403cd11_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_34028403cd11_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_34028403cd11_14 (List.replicate 4 .yes) = .clear := by decide
example : check_34028403cd11_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_34028403cd11_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文
第二十四条　募捐人应当依法在国务院民政部门指定的信息平台发布募捐财产使用情况公告书。
募捐财产使用情况公告书应当载明下列事项：
（一）募捐财产总额；
（二）募捐财产使用情况明细（包括受益人姓名或者名称、受赠财产数额）；
（三）工作成本列支情况明细；
（四）其他应当载明的事项。
在受益人集中的乡村、街道，还应当将募捐财产分配使用的有关情况明细张榜公布。
分项义务 · 「募捐财产使用情况公告书应当载明下列事项：」
-/
def check_34028403cd11_24 := review .obligation 4
theorem rule_34028403cd11_24 (xs : List Item) :
    check_34028403cd11_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_34028403cd11_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_34028403cd11_24 (List.replicate 4 .yes) = .clear := by decide
example : check_34028403cd11_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_34028403cd11_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文
第六条　人大街道工委依法履行下列职责：
（一）开展法治宣传教育和人大制度宣传；
（二）联系辖区内人民代表大会代表，反映人民代表大会代表和人民群众的建议、批评和意见，帮助解决人民代表大会代表在执行代表职务中遇到的困难和问题；
（三）组织辖区内县级人民代表大会代表，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，开展视察和专题调研，督促解决有关问题；
（四）为辖区内县级人民代表大会代表出席代表大会、参加闭会期间活动提供服务保障，协助辖区内县级人民代表大会代表提出议案与代表建议、批评和意见。
分项义务 · 「人大街道工委依法履行下列职责：」
-/
def check_40e638a27259_6 := review .obligation 4
theorem rule_40e638a27259_6 (xs : List Item) :
    check_40e638a27259_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_40e638a27259_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_40e638a27259_6 (List.replicate 4 .yes) = .clear := by decide
example : check_40e638a27259_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_40e638a27259_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文
第三十八条　执法检查组应当在执法检查方案规定的期限内提出执法检查报告。
执法检查报告应当包括下列内容：
（一）执法检查的基本情况；
（二）相关法律法规或者法律制度实施的情况；
（三）相关法律法规或者法律制度实施中存在的主要问题及原因分析；
（四）改进执法工作以及对相关法律法规修改完善的建议。
分项义务 · 「执法检查报告应当包括下列内容：」
-/
def check_937e2cef25da_38 := review .obligation 4
theorem rule_937e2cef25da_38 (xs : List Item) :
    check_937e2cef25da_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_937e2cef25da_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_937e2cef25da_38 (List.replicate 4 .yes) = .clear := by decide
example : check_937e2cef25da_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_937e2cef25da_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文
第四条　经营者销售商品时应当遵守下列规定：
（一） 向消费者出具购货凭证；
（二）
向消费者如实推介产品性能及使用、维护、保管技术要求；对可能危及人身财产安全的商品，向消费者说明正确使用的方法以及防止危害发生的方法；
（三） 销售可以修理的耐用消费品，向消费者出具维修凭证。
经营者违反前款规定之一的，消费者有权拒绝与经营者进行交易。
分项义务 · 「经营者销售商品时应当遵守下列规定：」
-/
def check_4ca434741c2d_4 := review .obligation 3
theorem rule_4ca434741c2d_4 (xs : List Item) :
    check_4ca434741c2d_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4ca434741c2d_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4ca434741c2d_4 (List.replicate 3 .yes) = .clear := by decide
example : check_4ca434741c2d_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_4ca434741c2d_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文
第九条　申报土地开发整理项目，应当符合下列条件：
（一）符合土地开发整理规划、当地农业发展和农村建设规划；
（二）土地相对集中连片，有基本的农业生产条件；
（三）土地开发项目的预计新增耕地率一般应当达到百分之六十，土地整理项目的预计新增耕地率一般应当达到百分之三；
（四）经项目涉及地村民会议三分之二以上成员或者三分之二以上村民代表同意。
土地整理项目应当优先在基本农田保护区、粮食主产区安排。
分项义务 · 「申报土地开发整理项目，应当符合下列条件：」
-/
def check_1cfac0445d67_9 := review .obligation 4
theorem rule_1cfac0445d67_9 (xs : List Item) :
    check_1cfac0445d67_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1cfac0445d67_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1cfac0445d67_9 (List.replicate 4 .yes) = .clear := by decide
example : check_1cfac0445d67_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_1cfac0445d67_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文
第二条　在本省行政区域内的城市、县城建成区和设区的市、自治州、县（市、区）人民政府确定的其他区域实施城市综合管理，适用本条例。
地域和事项 · 「在本省行政区域内的城市、县城建成区和设区的市、自治州、县（市、区）人民政府确定的其他区域实施城市综合管理，适用本条例。」
-/
def domain_c80f74b9c063_2 : Domain := ⟨"湖南省", "", "的城市、县城建成区和设区的市、自治州、县（市、区）人民政府确定的其他区域实施城市综合管理", false⟩
def check_c80f74b9c063_2 := route domain_c80f74b9c063_2
theorem rule_c80f74b9c063_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c80f74b9c063_2 p c fact other = .included ↔ territory domain_c80f74b9c063_2 p c ∧
    fact domain_c80f74b9c063_2.subject = .yes ∧ (domain_c80f74b9c063_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c80f74b9c063_2 p c fact other
example : check_c80f74b9c063_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c80f74b9c063_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c80f74b9c063_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文
第六条　有下列情形之一的，应当按照本条例的规定办理划拨土地使用权出让手续，缴纳土地使用权出让金：
（一）以划拨土地使用权与他方合作开发建设房屋分成的；
（二）以划拨土地使用权或者连同地上建筑物和其他附着物作价入股以及与他方合资经营的；
（三）以划拨土地使用权或者连同地上建筑物和其他附着物抵债的；
（四）以划拨土地使用权连同地上建筑物和其他附着物与他方易房、易物的；
（五）以划拨土地使用权连同地上城镇直管公房作为商品房转让的；
（六）法律、法规规定的其他情形。
前款所列情形中，地上有建筑物和其他附着物的，还应当到县级以上人民政府房产、自然资源部门办理有关手续。
列举情形之一 · 「有下列情形之一的，应当按照本条例的规定办理划拨土地使用权出让手续，缴纳土地使用权出让金：」
-/
def check_76d5e200440f_6 := review .alternative 6
theorem rule_76d5e200440f_6 (xs : List Item) :
    check_76d5e200440f_6 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_76d5e200440f_6 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_76d5e200440f_6 (List.replicate 6 .no) = .clear := by decide
example : check_76d5e200440f_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_76d5e200440f_6 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文
第一条　本省行政区域内城市和建制镇居民住宅区消防安全管理，适用本规定。
地域和事项 · 「本省行政区域内城市和建制镇居民住宅区消防安全管理，适用本规定。」
-/
def domain_7d0b331d56b6_1 : Domain := ⟨"湖南省", "", "城市和建制镇居民住宅区消防安全管理", false⟩
def check_7d0b331d56b6_1 := route domain_7d0b331d56b6_1
theorem rule_7d0b331d56b6_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d0b331d56b6_1 p c fact other = .included ↔ territory domain_7d0b331d56b6_1 p c ∧
    fact domain_7d0b331d56b6_1.subject = .yes ∧ (domain_7d0b331d56b6_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d0b331d56b6_1 p c fact other
example : check_7d0b331d56b6_1 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_7d0b331d56b6_1 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d0b331d56b6_1 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文
第九条　小区污水管网由产权人负责维护和运营，产权人可以委托物业服务企业或者专业维护运营单位负责维护和运营。小区污水管网难以确定责任主体的，由县级以上人民政府组织确定小区污水管网维护运营单位。市政污水管网由排水主管部门依法确定的维护运营单位负责维护和运营。鼓励同一污水处理厂排水分区内的市政污水管网由同一个单位统一实施专业化维护运营。
城镇污水管网维护运营单位应当履行下列职责：
（一）按照有关技术标准和规范对城镇污水管网进行日常巡查、养护、改造，保障设施正常运行；
（二）发现管道堵塞、污水外溢、井盖缺失、设施损坏等安全隐患的，及时采取措施予以排除；
（三）发现违法接驳、违法排水等违法行为的，及时制止并报告排水主管部门，协助督促整改；
（四）依法应当履行的其他职责。
排水主管部门应当合理划分排水单元，对城镇污水管网的维护和运营实施网格化管理。
分项义务 · 「城镇污水管网维护运营单位应当履行下列职责：」
-/
def check_461b81911116_9 := review .obligation 4
theorem rule_461b81911116_9 (xs : List Item) :
    check_461b81911116_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_461b81911116_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_461b81911116_9 (List.replicate 4 .yes) = .clear := by decide
example : check_461b81911116_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_461b81911116_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文
第二条　本条例适用于本省行政区域内设区的市、不设区的市和县人民政府所在地的镇的蔬菜基地管理工作。
本条例所称城镇蔬菜基地，是指经县级以上人民政府根据蔬菜的需求状况批准划定的专用菜地，以及蔬菜科研、教学试验、示范和配套基础设施用地。
地域和事项 · 「本条例适用于本省行政区域内设区的市、不设区的市和县人民政府所在地的镇的蔬菜基地管理工作。」
-/
def domain_5265bac1856e_2 : Domain := ⟨"湖南省", "", "设区的市、不设区的市和县人民政府所在地的镇的蔬菜基地管理工作", false⟩
def check_5265bac1856e_2 := route domain_5265bac1856e_2
theorem rule_5265bac1856e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5265bac1856e_2 p c fact other = .included ↔ territory domain_5265bac1856e_2 p c ∧
    fact domain_5265bac1856e_2.subject = .yes ∧ (domain_5265bac1856e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5265bac1856e_2 p c fact other
example : check_5265bac1856e_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5265bac1856e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5265bac1856e_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文
第二条　本省行政区域内大中型水库的移民安置和后期扶持及有关工作，适用本条例。
地域和事项 · 「本省行政区域内大中型水库的移民安置和后期扶持及有关工作，适用本条例。」
-/
def domain_154248f7cd84_2 : Domain := ⟨"湖南省", "", "大中型水库的移民安置和后期扶持及有关工作", false⟩
def check_154248f7cd84_2 := route domain_154248f7cd84_2
theorem rule_154248f7cd84_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_154248f7cd84_2 p c fact other = .included ↔ territory domain_154248f7cd84_2 p c ∧
    fact domain_154248f7cd84_2.subject = .yes ∧ (domain_154248f7cd84_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_154248f7cd84_2 p c fact other
example : check_154248f7cd84_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_154248f7cd84_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_154248f7cd84_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文
第二条　本省行政区域内学校教育教学期间的学生人身伤害事故预防和处理，适用本条例。
地域和事项 · 「本省行政区域内学校教育教学期间的学生人身伤害事故预防和处理，适用本条例。」
-/
def domain_9d2f422ff47c_2 : Domain := ⟨"湖南省", "", "学校教育教学期间的学生人身伤害事故预防和处理", false⟩
def check_9d2f422ff47c_2 := route domain_9d2f422ff47c_2
theorem rule_9d2f422ff47c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d2f422ff47c_2 p c fact other = .included ↔ territory domain_9d2f422ff47c_2 p c ∧
    fact domain_9d2f422ff47c_2.subject = .yes ∧ (domain_9d2f422ff47c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d2f422ff47c_2 p c fact other
example : check_9d2f422ff47c_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_9d2f422ff47c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d2f422ff47c_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文
第二十六条　教育主管部门应当履行下列职责：
（一）建立健全学生人身伤害事故预防制度和学校安全工作考核监督机制，落实学校安全工作责任制和事故责任追究制；
（二）指导学校开展学生安全教育，建立教职工安全培训制度，组织、指导教职工安全知识培训；
（三）定期组织对学校的校舍、场地和其他公共设施，以及学校提供给学生使用的教学用品、教育教学和生活设施设备的安全检查；
（四）制定学校突发事件应急预案，组织、指导学生人身伤害事故应急处置演练；
（五）指导、监督学校建立健全并落实预防学生人身伤害事故的制度和措施；
（六）指导、监督配备校车的学校建立健全校车安全管理制度，落实校车安全管理责任；
（七）法律、法规规定的其他职责。
分项义务 · 「教育主管部门应当履行下列职责：」
-/
def check_9d2f422ff47c_26 := review .obligation 7
theorem rule_9d2f422ff47c_26 (xs : List Item) :
    check_9d2f422ff47c_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9d2f422ff47c_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9d2f422ff47c_26 (List.replicate 7 .yes) = .clear := by decide
example : check_9d2f422ff47c_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_9d2f422ff47c_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文
第二十七条　公安机关应当履行下列职责：
（一）指导、监督学校构建校园内部治安防控网络、做好内部安全保卫工作；
（二）加强学校及其周边地区的治安工作，安装监控设施，有针对性地开展治安巡逻，在治安情况复杂的学校周边地区设置警务室或者治安岗亭，及时制止和查处扰乱学校秩序、侵害学生人身财产安全等违法犯罪行为；
（三）加强学校及其周边道路的交通安全和交通秩序管理，设立交通安全标志，在学校门前路段设置车辆禁停、警示、限速标志，施划人行横道标线，在上下学时段维护交通繁忙路段中小学校、幼儿园出入口道路的交通秩序；
（四）加强校车运行情况的监督检查，取缔无牌无证、不符合安全标准的校车，查处校车道路交通安全违法行为；
（五）协助学校开展治安、禁毒和交通安全知识教育；
（六）法律、法规规定的其他职责。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_9d2f422ff47c_27 := review .obligation 6
theorem rule_9d2f422ff47c_27 (xs : List Item) :
    check_9d2f422ff47c_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_9d2f422ff47c_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_9d2f422ff47c_27 (List.replicate 6 .yes) = .clear := by decide
example : check_9d2f422ff47c_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_9d2f422ff47c_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文
第二十九条　烟花爆竹生产经营企业应当遵守下列规定：
（一）烟花爆竹以及使用的涉药生产机械设备、原材料、烟火药，符合法律法规、国家标准；
（二）执行烟花爆竹、黑火药、引火线的流向管理制度；
（三）不得有超许可范围生产经营、工房超员超量作业、改变工房设计用途等行为；
（四）法律法规的其他规定。
分项义务 · 「烟花爆竹生产经营企业应当遵守下列规定：」
-/
def check_a33ab50857a3_29 := review .obligation 4
theorem rule_a33ab50857a3_29 (xs : List Item) :
    check_a33ab50857a3_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a33ab50857a3_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a33ab50857a3_29 (List.replicate 4 .yes) = .clear := by decide
example : check_a33ab50857a3_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_a33ab50857a3_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文
第二十条　宗教活动场所管理组织履行下列职责：
（一）宣传宪法和法律、法规，团结和教育信教公民爱国爱教；
（二）安排本场所的宗教活动和日常事务，集体讨论决定重大事项；
（三）维护本场所的合法权益和正常秩序；
（四）教育、培养和管理本场所宗教教职人员；
（五）建立健全财务管理制度，民主管理本场所财产，定期公布收支情况；
（六）负责本场所的文物保护、治安、消防、安全生产、卫生防疫等事务；
（七）建立并管理本宗教活动场所的档案；
（八）依法管理本场所的其他事务。
宗教活动场所管理组织应当每年定期向登记管理机关提交上一年度管理情况的报告。
分项义务 · 「宗教活动场所管理组织履行下列职责：」
-/
def check_39a4b2aab65b_20 := review .obligation 8
theorem rule_39a4b2aab65b_20 (xs : List Item) :
    check_39a4b2aab65b_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_39a4b2aab65b_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_39a4b2aab65b_20 (List.replicate 8 .yes) = .clear := by decide
example : check_39a4b2aab65b_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_39a4b2aab65b_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文
第二十一条　有下列情形之一的，承包合同解除或者终止，土地承包经营权证或者林权证等证书由颁发机关公告注销作废：
(一)承包方全部交回承包地的；
(二)承包方全部土地依法被征收、征用或者按照本办法第十九条的规定被占用的；
(三)承包林地的承包方家庭全部成员死亡且无继承人，或者承包除林地以外的土地的承包方家庭全部成员死亡的；
(四)承包期满的；
(五)法律、法规规定的其他情形。
承包方在承包期内自愿交回承包土地的，在承包期内不得再要求承包土地。
列举情形之一 · 「有下列情形之一的，承包合同解除或者终止，土地承包经营权证或者林权证等证书由颁发机关公告注销作废：」
-/
def check_48c22238d545_21 := review .alternative 5
theorem rule_48c22238d545_21 (xs : List Item) :
    check_48c22238d545_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_48c22238d545_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_48c22238d545_21 (List.replicate 5 .no) = .clear := by decide
example : check_48c22238d545_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_48c22238d545_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第二条　本省行政区域内的土地保护、开发、利用及相关管理活动，适用本办法。
地域和事项 · 「本省行政区域内的土地保护、开发、利用及相关管理活动，适用本办法。」
-/
def domain_291b9d3cfd4d_2 : Domain := ⟨"湖南省", "", "的土地保护、开发、利用及相关管理活动", false⟩
def check_291b9d3cfd4d_2 := route domain_291b9d3cfd4d_2
theorem rule_291b9d3cfd4d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_291b9d3cfd4d_2 p c fact other = .included ↔ territory domain_291b9d3cfd4d_2 p c ∧
    fact domain_291b9d3cfd4d_2.subject = .yes ∧ (domain_291b9d3cfd4d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_291b9d3cfd4d_2 p c fact other
example : check_291b9d3cfd4d_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_291b9d3cfd4d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_291b9d3cfd4d_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文
第三十八条　建设用地供应应当符合下列要求：
（一）土地权利清晰；
（二）安置补偿到位；
（三）地块位置、使用性质、开发强度等规划条件明确；
（四）土壤环境质量符合法定要求；
（五）动工开发所必需具备的其他基本条件。
分项义务 · 「建设用地供应应当符合下列要求：」
-/
def check_291b9d3cfd4d_38 := review .obligation 5
theorem rule_291b9d3cfd4d_38 (xs : List Item) :
    check_291b9d3cfd4d_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_291b9d3cfd4d_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_291b9d3cfd4d_38 (List.replicate 5 .yes) = .clear := by decide
example : check_291b9d3cfd4d_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_291b9d3cfd4d_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文
第十四条　省、设区的市、自治州人民政府生态环境主管部门按照国家规定建立的土壤污染重点监管单位名录应当适时更新，并向社会公开。
设区的市、自治州人民政府生态环境主管部门应当将有色金属矿采选、化工（含磷石膏）、电解锰等行业的重点尾矿库纳入土壤污染重点监管单位名录。
土壤污染重点监管单位应当履行下列义务：
（一）按照相关规定每年至少对其用地开展一次土壤和地下水监测，并将监测数据报设区的市、自治州人民政府生态环境主管部门；
（二）建设涉及有毒有害物质的生产装置、储罐和管道，或者建设污水处理池、应急池等存在土壤污染风险的设施，应当严格遵守国家有关标准和规范；
（三）按照国家和省环境信息公开有关规定，向社会公开其产生的污染物名称、排放方式、排放浓度与总量、污染防治设施建设与运行情况、自行监测等信息，接受社会监督；
（四）按照国家有关规定购买环境污染责任保险，防范环境污染风险；
（五）法律法规规定的其他义务。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_08778ddacb4f_14 := review .obligation 5
theorem rule_08778ddacb4f_14 (xs : List Item) :
    check_08778ddacb4f_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_08778ddacb4f_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_08778ddacb4f_14 (List.replicate 5 .yes) = .clear := by decide
example : check_08778ddacb4f_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_08778ddacb4f_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文
第十六条　城镇体系规划、城市总体规划、县城总体规划有《中华人民共和国城乡规划法》规定需要修改情形的，规划组织编制机关应当依法组织修改。
有下列情形之一的，规划组织编制机关应当按照法定的权限和程序对专项规划、控制性详细规划作出修改：
（一）所依据的规划修改后确需修改的；
（二）因国家或者省批准的重大基础设施、公共服务设施、防灾减灾等工程项目确需修改的；
（三）经评估论证、城乡规划委员会审议同意确需修改的。
依法需要修改镇规划、乡规划和村庄规划的，规划组织编制机关应当向原审批机关提出申请，获得批准后，依法组织修改。
列举情形之一 · 「有下列情形之一的，规划组织编制机关应当按照法定的权限和程序对专项规划、控制性详细规划作出修改：」
-/
def check_b1c5fb2e22f5_16 := review .alternative 3
theorem rule_b1c5fb2e22f5_16 (xs : List Item) :
    check_b1c5fb2e22f5_16 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b1c5fb2e22f5_16 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b1c5fb2e22f5_16 (List.replicate 3 .no) = .clear := by decide
example : check_b1c5fb2e22f5_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_b1c5fb2e22f5_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文
第六条　禁止实施下列行为：
（一）在涉及妇女事件的媒体报道中通过夸大事实、过度渲染、强调性别等方式侵害妇女的人格权益；
（二）未经本人同意，通过广告、商标、展览橱窗、音像制品、出版物、人工智能生成作品等形式使用妇女肖像，但法律另有规定的除外；
（三）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私权；
（四）侮辱、诽谤妇女；
（五）其他侵犯妇女人格权益的行为。
分项禁止 · 「禁止实施下列行为：」
-/
def check_e1ec24e0b964_6 := review .prohibition 5
theorem rule_e1ec24e0b964_6 (xs : List Item) :
    check_e1ec24e0b964_6 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e1ec24e0b964_6 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e1ec24e0b964_6 (List.replicate 5 .no) = .clear := by decide
example : check_e1ec24e0b964_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_e1ec24e0b964_6 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文
第二条　本省行政区域内进行的工程建设、货物采购、服务招标投标活动，适用本办法。
地域和事项 · 「本省行政区域内进行的工程建设、货物采购、服务招标投标活动，适用本办法。」
-/
def domain_4067b4996b07_2 : Domain := ⟨"湖南省", "", "进行的工程建设、货物采购、服务招标投标活动", false⟩
def check_4067b4996b07_2 := route domain_4067b4996b07_2
theorem rule_4067b4996b07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4067b4996b07_2 p c fact other = .included ↔ territory domain_4067b4996b07_2 p c ∧
    fact domain_4067b4996b07_2.subject = .yes ∧ (domain_4067b4996b07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4067b4996b07_2 p c fact other
example : check_4067b4996b07_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4067b4996b07_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4067b4996b07_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文
第十六条　全部使用国有资金投资以及国有资金投资占控股或者主导地位的建设项目，应当依法公开招标。有下列情形之一的，招标人可以采用邀请招标方式：
（一）因项目技术复杂或者有特殊要求，只有少数潜在投标人可供选择的；
（二）受自然资源或者环境限制，不宜公开招标的；
（三）涉及国家安全、国家秘密或者抢险救灾，适宜招标但不宜公开招标的；
（四）法律、法规规定不宜公开招标的。
符合前款所列情形之一，招标人要求采用邀请招标方式的，应当经项目审批部门核准；省重点项目，应当经省人民政府批准。
列举情形之一 · 「有下列情形之一的，招标人可以采用邀请招标方式：」
-/
def check_4067b4996b07_16 := review .alternative 4
theorem rule_4067b4996b07_16 (xs : List Item) :
    check_4067b4996b07_16 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_4067b4996b07_16 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_4067b4996b07_16 (List.replicate 4 .no) = .clear := by decide
example : check_4067b4996b07_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_4067b4996b07_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第二十五条　建设工程施工现场的消防安全由施工单位负责；实行总承包的，由总承包单位负责。建设单位应当监督并协助施工单位做好施工现场的消防安全工作。
施工单位应当建立健全施工现场消防安全管理制度，落实消防安全责任，严格火源、电源以及易燃易爆和可燃物品的管理。施工现场应当符合下列规定：
（一）设置临时消防车通道并确保畅通；
（二）配备必要的消防器材，根据火灾扑救需要设置临时消防水源和消防给水设施，满足施工现场火灾扑救的消防供水要求；
（三）根据施工进度对高层建筑同步安装室内消火栓系统或者设置临时消火栓、水泵接合器等；
（四）防护设施尽量采用不燃或者难燃材料；
（五）进行电焊、气焊等明火作业采取相应的防护措施，遵守消防安全操作规程；
（六）办公、生活区与作业区分开设置，厨房与宿舍保持安全距离；
（七）不得在尚未竣工且无消防安全保障的建筑物内设置员工宿舍；
（八）法律、法规、规章关于施工现场消防安全的其他规定。
分项义务 · 「施工现场应当符合下列规定：」
-/
def check_043552042f00_25 := review .obligation 8
theorem rule_043552042f00_25 (xs : List Item) :
    check_043552042f00_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_043552042f00_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_043552042f00_25 (List.replicate 8 .yes) = .clear := by decide
example : check_043552042f00_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_043552042f00_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文
第六十九条　个体工商户有下列情形之一的，其消防安全责任参照本办法中的单位进行监督管理：
（一）经营、使用公众聚集场所的；
（二）经营、使用易燃易爆危险物品生产经营场所的；
（三）经营、使用建筑面积一百平方米以上或者建筑层数两层以上的其他生产经营场所的。
其他个体工商户应当根据消防安全需要配备必要的消防器材，做好防火工作。
列举情形之一 · 「个体工商户有下列情形之一的，其消防安全责任参照本办法中的单位进行监督管理：」
-/
def check_043552042f00_69 := review .alternative 3
theorem rule_043552042f00_69 (xs : List Item) :
    check_043552042f00_69 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_043552042f00_69 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_043552042f00_69 (List.replicate 3 .no) = .clear := by decide
example : check_043552042f00_69 (List.replicate 3 .unknown) = .pending := by decide
example : check_043552042f00_69 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文
第三十条　乡镇人民政府、城市街道办事处应当在社区戒毒（康复）人员报到后及时与其签订社区戒毒（康复）协议，也可以指定或者委托有关基层组织与其签订社区戒毒（康复）协议。
社区戒毒（康复）协议应当包括下列内容：
（一）社区戒毒（康复）人员享有的权利和可以获得的帮助；
（二）社区戒毒（康复）人员应当遵守的规定；
（三）社区戒毒（康复）的具体措施；
（四）实施社区戒毒（康复）单位的职责和义务；
（五）违反社区戒毒（康复）协议应当承担的责任；
（六）其他应当明确的事项。
分项义务 · 「社区戒毒（康复）协议应当包括下列内容：」
-/
def check_796b1feae33f_30 := review .obligation 6
theorem rule_796b1feae33f_30 (xs : List Item) :
    check_796b1feae33f_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_796b1feae33f_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_796b1feae33f_30 (List.replicate 6 .yes) = .clear := by decide
example : check_796b1feae33f_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_796b1feae33f_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文
第二条　本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本办法。
本办法所称突发事件，是指突然发生，造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的自然灾害、事故灾难、公共卫生事件和社会安全事件。
地域和事项 · 「本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动，适用本办法。」
-/
def domain_29affa43c86a_2 : Domain := ⟨"湖南省", "", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", false⟩
def check_29affa43c86a_2 := route domain_29affa43c86a_2
theorem rule_29affa43c86a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29affa43c86a_2 p c fact other = .included ↔ territory domain_29affa43c86a_2 p c ∧
    fact domain_29affa43c86a_2.subject = .yes ∧ (domain_29affa43c86a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29affa43c86a_2 p c fact other
example : check_29affa43c86a_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_29affa43c86a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29affa43c86a_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第九条　上道路行驶的机动车应当符合下列规定：
（一）在机动车前后的规定位置各安装一面号牌，不得倒置或者反向安装；不得安装伪造、变造的号牌；
（二）汽车配备有效的灭火器具、反光的故障车警告标志；
（三）大中型营运载客汽车、重中型载货汽车及其挂车的车身或者车厢后部喷涂该车号牌号码二点五倍的放大牌号，放大牌号使用反光材料，喷涂的字体与号牌号码字体一致。
分项义务 · 「上道路行驶的机动车应当符合下列规定：」
-/
def check_bd2f37a387fe_9 := review .obligation 3
theorem rule_bd2f37a387fe_9 (xs : List Item) :
    check_bd2f37a387fe_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bd2f37a387fe_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bd2f37a387fe_9 (List.replicate 3 .yes) = .clear := by decide
example : check_bd2f37a387fe_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_bd2f37a387fe_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第二十五条　车辆变更车道不得影响其他车辆、行人正常通行，并应当遵守下列规定：
（一）让所借车道内行驶的车辆或行人先行；
（二）按顺序依次行驶，不得频繁变更机动车道；
（三）不得一次连续变更二条以上机动车道；
（四）从左右两侧车道向同一车道变更时，左侧车道的车辆让右侧车道的车辆先行。
分项义务 · 「车辆变更车道不得影响其他车辆、行人正常通行，并应当遵守下列规定：」
-/
def check_bd2f37a387fe_25 := review .obligation 4
theorem rule_bd2f37a387fe_25 (xs : List Item) :
    check_bd2f37a387fe_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bd2f37a387fe_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bd2f37a387fe_25 (List.replicate 4 .yes) = .clear := by decide
example : check_bd2f37a387fe_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_bd2f37a387fe_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第三十一条　机动车在道路上停放应当遵守下列规定：
（一）在划有停车泊位的路段，应当在停车泊位内停放，车身不得超出停车泊位；
（二）进出停车场或者道路停车泊位不得故意妨碍其他车辆或者行人正常通行。
分项义务 · 「机动车在道路上停放应当遵守下列规定：」
-/
def check_bd2f37a387fe_31 := review .obligation 2
theorem rule_bd2f37a387fe_31 (xs : List Item) :
    check_bd2f37a387fe_31 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_bd2f37a387fe_31 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_bd2f37a387fe_31 (List.replicate 2 .yes) = .clear := by decide
example : check_bd2f37a387fe_31 (List.replicate 2 .unknown) = .pending := by decide
example : check_bd2f37a387fe_31 (List.replicate 1 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第三十二条　机动车在道路上临时停车的，应当遵守下列规定：
（一）按顺行方向停靠，车身右侧距道路边缘不得超过三十厘米；
（二）夜间开启危险报警闪光灯，遇风、雨、雪、雾等低能见度气象条件时，还应当同时开启示廓灯、后位灯；
（三）在设有出租汽车停靠点的道路上，出租汽车应当在停靠点靠右侧路边按顺序停车上下乘客，但不得待客；在没有设置出租汽车停靠点的道路上，出租汽车应当遵守机动车临时停车的规定；
（四）公共汽车进出停靠站应当在停靠站一侧按顺序依次单排靠边停车，暂时不能进入停靠站的，在最右侧机动车道单排等候进站，不得在停靠站内待客。
分项义务 · 「机动车在道路上临时停车的，应当遵守下列规定：」
-/
def check_bd2f37a387fe_32 := review .obligation 4
theorem rule_bd2f37a387fe_32 (xs : List Item) :
    check_bd2f37a387fe_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_bd2f37a387fe_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_bd2f37a387fe_32 (List.replicate 4 .yes) = .clear := by decide
example : check_bd2f37a387fe_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_bd2f37a387fe_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第三十三条　驾驶非机动车应当遵守下列规定：
（一）在没有划分非机动车道的道路上，自行车、电动自行车在距右侧道路边缘不超过一点五米的范围内通行，其他非机动车在距道路边缘不超过二点二米的范围内通行，畜力车在距道路边缘不超过二点六米的范围内通行；
（二）通过有交通信号灯控制的交叉路口，遇有放行信号时，让先于本放行信号放行的车辆、行人先行；
（三）与相邻行驶的非机动车保持安全距离，在与行人混行的道路上避让行人；
（四）行经人行横道时避让行人；
（五）设有转向灯的，转弯前开启转向灯；
（六）制动器失效的，下车推行；
（七）最高时速不得超过十五公里；
（八）自行车、电动自行车可以搭乘一名十二岁以下未成年人，搭乘六岁以下未成年人应当使用安全座椅；
（九）未成年人驾驶自行车、电动自行车不得载人。
电动自行车的具体管理办法由省人民政府制定。
分项义务 · 「驾驶非机动车应当遵守下列规定：」
-/
def check_bd2f37a387fe_33 := review .obligation 9
theorem rule_bd2f37a387fe_33 (xs : List Item) :
    check_bd2f37a387fe_33 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_bd2f37a387fe_33 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_bd2f37a387fe_33 (List.replicate 9 .yes) = .clear := by decide
example : check_bd2f37a387fe_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_bd2f37a387fe_33 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第三十四条　行人在道路上应当遵守下列规定：
（一）在没有划分人行道的道路上，行人在距离道路边缘线一米范围内通行；
（二）不得进入高速公路或者其他封闭的机动车专用道；
（三）不得在车行道上等候车辆或者招引营运车辆；
（四）不得在道路上发放商品广告、兜售物品及进行其他推销行为；
（五）不得在道路上以乞讨、引路、提供食宿服务等为目的招引、拦截车辆；
（六）赶骑牲畜不得影响车辆正常通行。
分项义务 · 「行人在道路上应当遵守下列规定：」
-/
def check_bd2f37a387fe_34 := review .obligation 6
theorem rule_bd2f37a387fe_34 (xs : List Item) :
    check_bd2f37a387fe_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bd2f37a387fe_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bd2f37a387fe_34 (List.replicate 6 .yes) = .clear := by decide
example : check_bd2f37a387fe_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_bd2f37a387fe_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第三十五条　乘车人应当遵守下列规定：
（一）机动车未停稳时不得上下车；
（二）不得从车窗上下车；
（三）下车时不得影响其他车辆和行人正常通行。
分项义务 · 「乘车人应当遵守下列规定：」
-/
def check_bd2f37a387fe_35 := review .obligation 3
theorem rule_bd2f37a387fe_35 (xs : List Item) :
    check_bd2f37a387fe_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bd2f37a387fe_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bd2f37a387fe_35 (List.replicate 3 .yes) = .clear := by decide
example : check_bd2f37a387fe_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_bd2f37a387fe_35 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文
第五十三条　驾驶机动车有下列行为之一的，处二百元罚款：
（一）逆向行驶的；
（二）违反规定在专用车道内行驶的；
（三）在划设公交专用车道的道路上，公共汽车违反规定在其他车道内通行的；
（四）违反交通信号灯指示或者交通警察指挥行驶的；
（五）违反规定超车的；
（六）违反规定变更车道的；
（七）违反规定会车的；
（八）违反规定掉头的；
（九）行经人行横道遇行人通过时，未停车让行的；
（十）非公路客运车辆载人超过核定人数百分之二十以上的；
（十一）货运机动车违反规定附载作业人员的；
（十二）运载危险化学品未按照规定行驶的；
（十三）通过铁路道口，违反交通信号或者管理人员指挥的；
（十四）载运超限物品行经铁路道口，未按照当地铁路部门指定的铁路道口、时间通过的；
（十五）遇有执行紧急任务的警车、消防车、救护车、工程救险车未按照规定让行的。
列举情形之一 · 「驾驶机动车有下列行为之一的，处二百元罚款：」
-/
def check_bd2f37a387fe_53 := review .alternative 15
theorem rule_bd2f37a387fe_53 (xs : List Item) :
    check_bd2f37a387fe_53 xs = .matched ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 15 xs
example : check_bd2f37a387fe_53 (.yes :: List.replicate 14 .unknown) = .matched := by decide
example : check_bd2f37a387fe_53 (List.replicate 15 .no) = .clear := by decide
example : check_bd2f37a387fe_53 (List.replicate 15 .unknown) = .pending := by decide
example : check_bd2f37a387fe_53 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文
第二条　在本省行政区域内从事地震监测预报、地震灾害预防、地震应急、震后救灾与重建等（以下简称防震减灾）活动，适用本办法。
地域和事项 · 「在本省行政区域内从事地震监测预报、地震灾害预防、地震应急、震后救灾与重建等（以下简称防震减灾）活动，适用本办法。」
-/
def domain_119536dbe657_2 : Domain := ⟨"湖南省", "", "从事地震监测预报、地震灾害预防、地震应急、震后救灾与重建等（以下简称防震减灾）活动", false⟩
def check_119536dbe657_2 := route domain_119536dbe657_2
theorem rule_119536dbe657_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_119536dbe657_2 p c fact other = .included ↔ territory domain_119536dbe657_2 p c ∧
    fact domain_119536dbe657_2.subject = .yes ∧ (domain_119536dbe657_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_119536dbe657_2 p c fact other
example : check_119536dbe657_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_119536dbe657_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_119536dbe657_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文
第十六条　代表性传承人应当履行下列义务：
（一）保护、保存所掌握的知识、技艺、文化表现形式及有关原始资料、实物、场所；
（二）按照师承形式或者其他方式选择、培养传承人；
（三）积极开展展示、传播等活动；
（四）根据认定其传承资格的文化主管部门的要求报告传承、传播情况；
（五）配合县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查。
分项义务 · 「代表性传承人应当履行下列义务：」
-/
def check_026da5afed9f_16 := review .obligation 5
theorem rule_026da5afed9f_16 (xs : List Item) :
    check_026da5afed9f_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_026da5afed9f_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_026da5afed9f_16 (List.replicate 5 .yes) = .clear := by decide
example : check_026da5afed9f_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_026da5afed9f_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文
第十五条　县级以上人民政府教育部门负责本行政区域内幼儿园、中小学等学校的家庭教育指导管理工作，履行下列职责：
（一）督促幼儿园、中小学等学校建立家长学校，通过多种方式定期开展家庭教育指导服务；
（二）将家庭教育指导纳入教师和教育管理人员培训计划，推动高等院校和研究机构开展家庭教育科学研究，培养家庭教育人才；
（三）将幼儿园、中小学等学校的家庭教育指导服务工作纳入督导范围，实施教育督导评估。
分项义务 · 「县级以上人民政府教育部门负责本行政区域内幼儿园、中小学等学校的家庭教育指导管理工作，履行下列职责：」
-/
def check_1a7c0d9fe3ff_15 := review .obligation 3
theorem rule_1a7c0d9fe3ff_15 (xs : List Item) :
    check_1a7c0d9fe3ff_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1a7c0d9fe3ff_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1a7c0d9fe3ff_15 (List.replicate 3 .yes) = .clear := by decide
example : check_1a7c0d9fe3ff_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_1a7c0d9fe3ff_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文
第二条　在本省行政区域内从事小型农田水利规划、小型农田水利设施建设和维护管理及相关活动，适用本条例。
本条例所称小型农田水利设施，是指用于农业生产的山塘水坝等小型水源工程、小型河道治理工程、小型泵站、渠道及配套建筑物等水利工程。其具体范围由省人民政府水行政主管部门会同有关部门确定并公布。
地域和事项 · 「在本省行政区域内从事小型农田水利规划、小型农田水利设施建设和维护管理及相关活动，适用本条例。」
-/
def domain_1dfa1eef3b32_2 : Domain := ⟨"湖南省", "", "从事小型农田水利规划、小型农田水利设施建设和维护管理及相关活动", false⟩
def check_1dfa1eef3b32_2 := route domain_1dfa1eef3b32_2
theorem rule_1dfa1eef3b32_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1dfa1eef3b32_2 p c fact other = .included ↔ territory domain_1dfa1eef3b32_2 p c ∧
    fact domain_1dfa1eef3b32_2.subject = .yes ∧ (domain_1dfa1eef3b32_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1dfa1eef3b32_2 p c fact other
example : check_1dfa1eef3b32_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_1dfa1eef3b32_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1dfa1eef3b32_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文
第十二条　工会劳动法律监督委员会履行下列职责：
（一）对劳动法律法规的执行情况进行日常监督；
（二）办理工会劳动法律监督事项；
（三）参与劳动争议的调解；
（四）宣传劳动法律、法规、规章和政策；
（五）工会交办的其他劳动法律监督事项。
未设立工会劳动法律监督委员会的，由工会劳动法律监督员履行上述职责。
分项义务 · 「工会劳动法律监督委员会履行下列职责：」
-/
def check_e849a244c811_12 := review .obligation 5
theorem rule_e849a244c811_12 (xs : List Item) :
    check_e849a244c811_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e849a244c811_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e849a244c811_12 (List.replicate 5 .yes) = .clear := by decide
example : check_e849a244c811_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_e849a244c811_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文
第二十一条　施工单位应当履行下列责任：
（一）建立健全质量责任制、安全生产责任制和重大危险源监管、安全生产教育培训等制度；
（二）确定工程项目的项目负责人、技术负责人和施工管理负责人；
（三）设立安全生产管理机构，依法足额配备专职安全生产管理人员；
（四）严格工序管理和施工质量检验；
（五）制定重大事故应急预案；
（六）法律法规规定的其他责任。
分项义务 · 「施工单位应当履行下列责任：」
-/
def check_c7d028f60503_21 := review .obligation 6
theorem rule_c7d028f60503_21 (xs : List Item) :
    check_c7d028f60503_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c7d028f60503_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c7d028f60503_21 (List.replicate 6 .yes) = .clear := by decide
example : check_c7d028f60503_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_c7d028f60503_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文
第二条　本条例适用于本省行政区域内的志愿服务活动。
地域和事项 · 「本条例适用于本省行政区域内的志愿服务活动。」
-/
def domain_5f2c037b88ce_2 : Domain := ⟨"湖南省", "", "的志愿服务活动", false⟩
def check_5f2c037b88ce_2 := route domain_5f2c037b88ce_2
theorem rule_5f2c037b88ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f2c037b88ce_2 p c fact other = .included ↔ territory domain_5f2c037b88ce_2 p c ∧
    fact domain_5f2c037b88ce_2.subject = .yes ∧ (domain_5f2c037b88ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f2c037b88ce_2 p c fact other
example : check_5f2c037b88ce_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_5f2c037b88ce_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f2c037b88ce_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文
第六条　教育督导机构履行下列职责：
（一）对贯彻执行教育法律、法规和履行教育职责的情况进行监督、检查；
（二）按照有关规定对教育工作进行评估考核；
（三）按照管理权限对本行政区域内的学校及其他教育机构的办学情况进行监督、检查、评估、指导；
（四）对教育工作中的重大问题进行调查研究，并向本级人民政府报告情况，提出建议；
（五）组织培训教育督导人员，开展教育督导科学研究和信息交流，总结推广教育督导经验；
（六）法律、法规规定的其他事项。
分项义务 · 「教育督导机构履行下列职责：」
-/
def check_af5d1b19f8e4_6 := review .obligation 6
theorem rule_af5d1b19f8e4_6 (xs : List Item) :
    check_af5d1b19f8e4_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_af5d1b19f8e4_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_af5d1b19f8e4_6 (List.replicate 6 .yes) = .clear := by decide
example : check_af5d1b19f8e4_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_af5d1b19f8e4_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文
第二条　在本省行政区域内从事水泥生产、使用及其他相关活动，适用本条例。
本条例所称散装水泥，是指不用包装，通过专用设备装运、储存的水泥。
地域和事项 · 「在本省行政区域内从事水泥生产、使用及其他相关活动，适用本条例。」
-/
def domain_b23c350477b5_2 : Domain := ⟨"湖南省", "", "从事水泥生产、使用及其他相关活动", false⟩
def check_b23c350477b5_2 := route domain_b23c350477b5_2
theorem rule_b23c350477b5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b23c350477b5_2 p c fact other = .included ↔ territory domain_b23c350477b5_2 p c ∧
    fact domain_b23c350477b5_2.subject = .yes ∧ (domain_b23c350477b5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b23c350477b5_2 p c fact other
example : check_b23c350477b5_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_b23c350477b5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b23c350477b5_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文
第二条　本省行政区域内数字基础设施建设、数据资源开发利用、数字技术和数字生态创新、数字产业化和产业数字化以及为数字经济提供支撑保障等相关活动，适用本条例。
地域和事项 · 「本省行政区域内数字基础设施建设、数据资源开发利用、数字技术和数字生态创新、数字产业化和产业数字化以及为数字经济提供支撑保障等相关活动，适用本条例。」
-/
def domain_c2d46740049a_2 : Domain := ⟨"湖南省", "", "数字基础设施建设、数据资源开发利用、数字技术和数字生态创新、数字产业化和产业数字化以及为数字经济提供支撑保障等相关活动", false⟩
def check_c2d46740049a_2 := route domain_c2d46740049a_2
theorem rule_c2d46740049a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2d46740049a_2 p c fact other = .included ↔ territory domain_c2d46740049a_2 p c ∧
    fact domain_c2d46740049a_2.subject = .yes ∧ (domain_c2d46740049a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2d46740049a_2 p c fact other
example : check_c2d46740049a_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_c2d46740049a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2d46740049a_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文
第二条　本省行政区域内数据权益保护、资源管理、共享开放、开发利用、流通交易、产业发展、要素应用、安全与保障等活动，适用本条例。
地域和事项 · 「本省行政区域内数据权益保护、资源管理、共享开放、开发利用、流通交易、产业发展、要素应用、安全与保障等活动，适用本条例。」
-/
def domain_466adab482f1_2 : Domain := ⟨"湖南省", "", "数据权益保护、资源管理、共享开放、开发利用、流通交易、产业发展、要素应用、安全与保障等活动", false⟩
def check_466adab482f1_2 := route domain_466adab482f1_2
theorem rule_466adab482f1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_466adab482f1_2 p c fact other = .included ↔ territory domain_466adab482f1_2 p c ∧
    fact domain_466adab482f1_2.subject = .yes ∧ (domain_466adab482f1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_466adab482f1_2 p c fact other
example : check_466adab482f1_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_466adab482f1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_466adab482f1_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文
第二条　本省行政区域内属于《中华人民共和国文物保护法》第二条规定的文物的保护，适用本条例。
地域和事项 · 「本省行政区域内属于《中华人民共和国文物保护法》第二条规定的文物的保护，适用本条例。」
-/
def domain_62f449e0197c_2 : Domain := ⟨"湖南省", "", "属于《中华人民共和国文物保护法》第二条规定的文物的保护", false⟩
def check_62f449e0197c_2 := route domain_62f449e0197c_2
theorem rule_62f449e0197c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_62f449e0197c_2 p c fact other = .included ↔ territory domain_62f449e0197c_2 p c ∧
    fact domain_62f449e0197c_2.subject = .yes ∧ (domain_62f449e0197c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_62f449e0197c_2 p c fact other
example : check_62f449e0197c_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_62f449e0197c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_62f449e0197c_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文
第二条　在本省行政区域内从事林产品的生产、初级加工及林产品的质量安全监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事林产品的生产、初级加工及林产品的质量安全监督管理，适用本条例。」
-/
def domain_476285bee129_2 : Domain := ⟨"湖南省", "", "从事林产品的生产、初级加工及林产品的质量安全监督管理", false⟩
def check_476285bee129_2 := route domain_476285bee129_2
theorem rule_476285bee129_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_476285bee129_2 p c fact other = .included ↔ territory domain_476285bee129_2 p c ∧
    fact domain_476285bee129_2.subject = .yes ∧ (domain_476285bee129_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_476285bee129_2 p c fact other
example : check_476285bee129_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_476285bee129_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_476285bee129_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文
第二条　在本省行政区域内从事档案收集、整理、保护、利用及其监督管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事档案收集、整理、保护、利用及其监督管理等活动，适用本条例。」
-/
def domain_8a4430e6e9e7_2 : Domain := ⟨"湖南省", "", "从事档案收集、整理、保护、利用及其监督管理等活动", false⟩
def check_8a4430e6e9e7_2 := route domain_8a4430e6e9e7_2
theorem rule_8a4430e6e9e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8a4430e6e9e7_2 p c fact other = .included ↔ territory domain_8a4430e6e9e7_2 p c ∧
    fact domain_8a4430e6e9e7_2.subject = .yes ∧ (domain_8a4430e6e9e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8a4430e6e9e7_2 p c fact other
example : check_8a4430e6e9e7_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8a4430e6e9e7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8a4430e6e9e7_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第二条　本省行政区域内森林公园的设立、保护、利用和监督管理，适用本条例。
本条例所称森林公园，是指森林风景资源具有一定规模和质量，经依法批准可供人们游览、康养、休闲和进行科学文化体育教育活动的区域。
地域和事项 · 「本省行政区域内森林公园的设立、保护、利用和监督管理，适用本条例。」
-/
def domain_38973eedc423_2 : Domain := ⟨"湖南省", "", "森林公园的设立、保护、利用和监督管理", false⟩
def check_38973eedc423_2 := route domain_38973eedc423_2
theorem rule_38973eedc423_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_38973eedc423_2 p c fact other = .included ↔ territory domain_38973eedc423_2 p c ∧
    fact domain_38973eedc423_2.subject = .yes ∧ (domain_38973eedc423_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_38973eedc423_2 p c fact other
example : check_38973eedc423_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_38973eedc423_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_38973eedc423_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第八条　申请设立省级、县级森林公园，应当具备下列条件：
（一）省级森林公园面积二百公顷以上，森林风景资源质量达到国家标准二级以上；县级森林公园面积五十公顷以上，森林风景资源质量达到国家标准三级以上；
（二）森林覆盖率达到百分之七十以上；
（三）森林、林木、林地等权属清晰；
（四）林农等林权权利人的合法权益通过签订合同得到依法保护；
（五）有管理组织的设立方案、相适应的管理制度和技术、管理人员。
在城市或者城市周边设立森林公园的，可以适当放宽面积、森林覆盖率条件。
分项义务 · 「申请设立省级、县级森林公园，应当具备下列条件：」
-/
def check_38973eedc423_8 := review .obligation 5
theorem rule_38973eedc423_8 (xs : List Item) :
    check_38973eedc423_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_38973eedc423_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_38973eedc423_8 (List.replicate 5 .yes) = .clear := by decide
example : check_38973eedc423_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_38973eedc423_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文
第九条　申请设立省级、县级森林公园，应当提交下列材料：
（一）申请书；
（二）森林、林木、林地以及其他土地的权属证明材料；
（三）可行性报告和森林风景资源景观照片、视频等影像资料；
（四）拟设立的森林公园管理组织的职责、制度和技术、管理人员配置等情况的说明材料。
分项义务 · 「申请设立省级、县级森林公园，应当提交下列材料：」
-/
def check_38973eedc423_9 := review .obligation 4
theorem rule_38973eedc423_9 (xs : List Item) :
    check_38973eedc423_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_38973eedc423_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_38973eedc423_9 (List.replicate 4 .yes) = .clear := by decide
example : check_38973eedc423_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_38973eedc423_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文
第二条　本省行政区域内植物园的规划、建设、保护、管理及相关活动，适用本条例。
本条例所称植物园，是指拥有活植物收集区，并对收集区内的植物进行物种保育、科学研究、科普教育、开发利用等活动的园地。
地域和事项 · 「本省行政区域内植物园的规划、建设、保护、管理及相关活动，适用本条例。」
-/
def domain_40bd4deff2af_2 : Domain := ⟨"湖南省", "", "植物园的规划、建设、保护、管理及相关活动", false⟩
def check_40bd4deff2af_2 := route domain_40bd4deff2af_2
theorem rule_40bd4deff2af_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40bd4deff2af_2 p c fact other = .included ↔ territory domain_40bd4deff2af_2 p c ∧
    fact domain_40bd4deff2af_2.subject = .yes ∧ (domain_40bd4deff2af_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40bd4deff2af_2 p c fact other
example : check_40bd4deff2af_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_40bd4deff2af_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40bd4deff2af_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文
第十八条　禁止下列危害植物园的行为：
（一）在植物园内开山、采石、开矿、开荒、修坟立碑等破坏植被和地形地貌的活动；
（二）损毁植物园围墙、界址、标牌或者擅自移动界址、标牌；
（三）擅自采摘植物园内的种子、花草、苗木和药材等植物材料；
（四）在植物园内植物或者设施上涂写、刻划；
（五）在禁火区内用火；
（六）向植物园排放有毒有害废水、废气和生活污水或者倾倒固体废弃物；
（七）法律法规禁止的其他行为。
有前款规定行为之一的，由有关主管部门或者其委托的符合法定条件的管理公共事务的事业组织依法予以处罚。
分项禁止 · 「禁止下列危害植物园的行为：」
-/
def check_40bd4deff2af_18 := review .prohibition 7
theorem rule_40bd4deff2af_18 (xs : List Item) :
    check_40bd4deff2af_18 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_40bd4deff2af_18 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_40bd4deff2af_18 (List.replicate 7 .no) = .clear := by decide
example : check_40bd4deff2af_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_40bd4deff2af_18 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文
第一条　本省行政区域内的气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指暴雨（雪）、干旱、高温、寒潮、低温、冰冻、连阴雨、霜冻、冰雹、大风、龙卷风、台风、雷电和大雾等造成的灾害。
地域和事项 · 「本省行政区域内的气象灾害防御活动，适用本条例。」
-/
def domain_079f02ecaa64_1 : Domain := ⟨"湖南省", "", "的气象灾害防御活动", false⟩
def check_079f02ecaa64_1 := route domain_079f02ecaa64_1
theorem rule_079f02ecaa64_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_079f02ecaa64_1 p c fact other = .included ↔ territory domain_079f02ecaa64_1 p c ∧
    fact domain_079f02ecaa64_1.subject = .yes ∧ (domain_079f02ecaa64_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_079f02ecaa64_1 p c fact other
example : check_079f02ecaa64_1 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_079f02ecaa64_1 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_079f02ecaa64_1 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文
第十八条　台风、大风黄色以上预警信号生效期间，应当遵守下列规定：
（一）作业单位停止塔吊、脚手架、玻璃幕墙清洗等室外高空作业；
（二）露天的大型娱乐、游乐、体育设施停止使用；
（三）相关水域水上作业和过往船舶采取回港避风或者绕道航行等应对措施；
（四）法律、法规规定的其他要求。
分项义务 · 「台风、大风黄色以上预警信号生效期间，应当遵守下列规定：」
-/
def check_079f02ecaa64_18 := review .obligation 4
theorem rule_079f02ecaa64_18 (xs : List Item) :
    check_079f02ecaa64_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_079f02ecaa64_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_079f02ecaa64_18 (List.replicate 4 .yes) = .clear := by decide
example : check_079f02ecaa64_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_079f02ecaa64_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文
第十九条　暴雨、暴雪、道路结冰等红色预警信号生效期间，应当遵守下列规定：
（一）托儿所、幼儿园、中小学校、中等职业学校等应当根据县级以上人民政府教育等有关部门的决定，采取停课等措施；
（二）除直接保障社会公众生产生活运行的单位外，其他单位可以采取临时停工、停业或者调整工作时间等措施；
（三）遇有突发危及安全的情况，城市轨道交通等公共运输工具驾驶员、车站行车人员、地下空间管理人员应当及时向有关部门报告，并可以先行采取停运停工、疏散人员等紧急安全防护措施；
（四）法律、法规规定的其他要求。
分项义务 · 「暴雨、暴雪、道路结冰等红色预警信号生效期间，应当遵守下列规定：」
-/
def check_079f02ecaa64_19 := review .obligation 4
theorem rule_079f02ecaa64_19 (xs : List Item) :
    check_079f02ecaa64_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_079f02ecaa64_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_079f02ecaa64_19 (List.replicate 4 .yes) = .clear := by decide
example : check_079f02ecaa64_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_079f02ecaa64_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文
第二条　本省行政区域内从事水文站网规划与建设，水文监测与预报预警，水资源调查评价，水文监测资料汇交、管理与使用，水文设施与水文监测环境的保护等活动，适用本条例。
地域和事项 · 「本省行政区域内从事水文站网规划与建设，水文监测与预报预警，水资源调查评价，水文监测资料汇交、管理与使用，水文设施与水文监测环境的保护等活动，适用本条例。」
-/
def domain_989158f71ca5_2 : Domain := ⟨"湖南省", "", "从事水文站网规划与建设，水文监测与预报预警，水资源调查评价，水文监测资料汇交、管理与使用，水文设施与水文监测环境的保护等活动", false⟩
def check_989158f71ca5_2 := route domain_989158f71ca5_2
theorem rule_989158f71ca5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_989158f71ca5_2 p c fact other = .included ↔ territory domain_989158f71ca5_2 p c ∧
    fact domain_989158f71ca5_2.subject = .yes ∧ (domain_989158f71ca5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_989158f71ca5_2 p c fact other
example : check_989158f71ca5_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_989158f71ca5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_989158f71ca5_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文
第二条　本条例适用于本省行政区域内的江河、湖泊、运河、渠道、水库、山塘等地表水体以及地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内的江河、湖泊、运河、渠道、水库、山塘等地表水体以及地下水体的污染防治。」
-/
def domain_dae270e2313d_2 : Domain := ⟨"湖南省", "", "的江河、湖泊、运河、渠道、水库、山塘等地表水体以及地下水体的污染防治", false⟩
def check_dae270e2313d_2 := route domain_dae270e2313d_2
theorem rule_dae270e2313d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dae270e2313d_2 p c fact other = .included ↔ territory domain_dae270e2313d_2 p c ∧
    fact domain_dae270e2313d_2.subject = .yes ∧ (domain_dae270e2313d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dae270e2313d_2 p c fact other
example : check_dae270e2313d_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_dae270e2313d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dae270e2313d_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文
第二条　在本省行政区域内从事水能资源开发利用及其监督管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事水能资源开发利用及其监督管理活动，适用本条例。」
-/
def domain_f565fc4ebdf5_2 : Domain := ⟨"湖南省", "", "从事水能资源开发利用及其监督管理活动", false⟩
def check_f565fc4ebdf5_2 := route domain_f565fc4ebdf5_2
theorem rule_f565fc4ebdf5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f565fc4ebdf5_2 p c fact other = .included ↔ territory domain_f565fc4ebdf5_2 p c ∧
    fact domain_f565fc4ebdf5_2.subject = .yes ∧ (domain_f565fc4ebdf5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f565fc4ebdf5_2 p c fact other
example : check_f565fc4ebdf5_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f565fc4ebdf5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f565fc4ebdf5_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文
第十条　河道采砂规划应当包括下列内容：
（一）砂石砂质、总储量；
（二）禁采区和可采区；
（三）禁采期和可采期；
（四）可采区规划期控制总开采量、开采范围、最低控制开采高程；
（五）砂石码头的布局要求；
（六）采砂环境影响分析。
分项义务 · 「河道采砂规划应当包括下列内容：」
-/
def check_21f949f58c39_10 := review .obligation 6
theorem rule_21f949f58c39_10 (xs : List Item) :
    check_21f949f58c39_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_21f949f58c39_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_21f949f58c39_10 (List.replicate 6 .yes) = .clear := by decide
example : check_21f949f58c39_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_21f949f58c39_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文
第二条　本省行政区域内货物运输车辆（以下简称货运车辆）超限超载的治理活动，适用本条例。
本条例所称超限，是指货运车辆外廓尺寸、轴荷、总质量超过机动车国家安全技术标准的限制或者超过公路交通标志标明的限载、限高、限宽、限长标准。
本条例所称超载，是指货运车辆载物超过车辆行驶证核定的载质量。
地域和事项 · 「本省行政区域内货物运输车辆（以下简称货运车辆）超限超载的治理活动，适用本条例。」
-/
def domain_58d2dc9e7847_2 : Domain := ⟨"湖南省", "", "货物运输车辆（以下简称货运车辆）超限超载的治理活动", false⟩
def check_58d2dc9e7847_2 := route domain_58d2dc9e7847_2
theorem rule_58d2dc9e7847_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58d2dc9e7847_2 p c fact other = .included ↔ territory domain_58d2dc9e7847_2 p c ∧
    fact domain_58d2dc9e7847_2.subject = .yes ∧ (domain_58d2dc9e7847_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58d2dc9e7847_2 p c fact other
example : check_58d2dc9e7847_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_58d2dc9e7847_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58d2dc9e7847_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文
第十二条　煤炭、钢材、水泥、混凝土、砂石、土方等货物装载地以及物流园区、货运站（场）、港口码头的规模化经营者（以下统称货运源头单位）应当遵守下列规定：
（一）明确本单位有关从业人员职责，建立并落实责任追究制度；
（二）按照规定安装符合国家标准的称重设备并确保计量准确；
（三）按照规定配置符合国家标准的监控设备并保持正常运行；
（四）按照货运车辆装载要求装载、配载货物，如实计重、开票，出具装载、配载证明，并由货运车辆驾驶人随车携带；
（五）对货运车辆、驾驶人和货物名称、重量、尺寸等货物装载、配载信息进行登记、保存，并实时、准确传输至省货运车辆治超信息平台；
（六）接受监管部门的监督检查，如实提供相关资料。
县级以上人民政府应当按照有关规定公布货运源头单位，并定期更新。
分项义务 · 「煤炭、钢材、水泥、混凝土、砂石、土方等货物装载地以及物流园区、货运站（场）、港口码头的规模化经营者（以下统称货运源头单位）应当遵守下列规定：」
-/
def check_58d2dc9e7847_12 := review .obligation 6
theorem rule_58d2dc9e7847_12 (xs : List Item) :
    check_58d2dc9e7847_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_58d2dc9e7847_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_58d2dc9e7847_12 (List.replicate 6 .yes) = .clear := by decide
example : check_58d2dc9e7847_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_58d2dc9e7847_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文
第十四条　测绘单位应当遵守下列规定：
（一）不得超越测绘资质等级许可的范围从事测绘活动；
（二）不得以其他测绘单位的名义从事测绘活动；
（三）不得允许其他单位以本单位的名义从事测绘活动；
（四）不得将中标的测绘项目转让他人；
（五）不得使用不具备相应执业资格的人员从事测绘活动；
（六）不得使用未经检定合格的测绘设备和仪器从事测绘活动；
（七）不得违反国家有关法律法规，擅自向境外传输数据。
分项义务 · 「测绘单位应当遵守下列规定：」
-/
def check_9f50402cc913_14 := review .obligation 7
theorem rule_9f50402cc913_14 (xs : List Item) :
    check_9f50402cc913_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9f50402cc913_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9f50402cc913_14 (List.replicate 7 .yes) = .clear := by decide
example : check_9f50402cc913_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_9f50402cc913_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文
第七条　价格认定人员以及价格认定机构负责人有下列情形之一的，应当自行回避：
（一）本人为涉案物价格认定事项当事人、代理人，或者当事人、代理人的近亲属；
（二）本人或者本人近亲属与涉案物价格认定事项有利害关系；
（三）其他有可能影响公正认定的情形。
提出机关、当事人和利害关系人发现价格认定人员或者价格认定机构负责人有前款规定情形之一的，有权申请其回避。
价格认定人员的回避由价格认定机构负责人决定；价格认定机构负责人的回避由同级人民政府价格主管部门负责人决定。
列举情形之一 · 「价格认定人员以及价格认定机构负责人有下列情形之一的，应当自行回避：」
-/
def check_98b21cedf5d7_7 := review .alternative 3
theorem rule_98b21cedf5d7_7 (xs : List Item) :
    check_98b21cedf5d7_7 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_98b21cedf5d7_7 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_98b21cedf5d7_7 (List.replicate 3 .no) = .clear := by decide
example : check_98b21cedf5d7_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_98b21cedf5d7_7 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文
第二条　在本省行政区域内从事涉案物价格鉴证活动，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「在本省行政区域内从事涉案物价格鉴证活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_1e5077812212_2 : Domain := ⟨"湖南省", "", "从事涉案物价格鉴证活动", true⟩
def check_1e5077812212_2 := route domain_1e5077812212_2
theorem rule_1e5077812212_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e5077812212_2 p c fact other = .included ↔ territory domain_1e5077812212_2 p c ∧
    fact domain_1e5077812212_2.subject = .yes ∧ (domain_1e5077812212_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e5077812212_2 p c fact other
example : check_1e5077812212_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_1e5077812212_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e5077812212_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_1e5077812212_2 "湖南省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_1e5077812212_2 "湖南省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文
第八条　价格鉴证机构和人员应当遵守下列规定：
（一）遵守有关法律、法规，遵守职业道德和执业纪律；
（二）依法承担质证义务；
（三）保守国家秘密、商业秘密和他人隐私；
（四）不得向委托人或者案件当事人索取财物以及牟取其他不正当利益，不得明示或者暗示给委托人回扣，不得购买所鉴证的涉案物；
（五）不得出具虚假的涉案物价格鉴证结论书；
（六）不得损害国家利益、社会公共利益和他人的合法权益。
价格鉴证人员不得同时在两个或者两个以上价格鉴证机构执业，不得以个人名义接受涉案物价格鉴证业务。
分项义务 · 「价格鉴证机构和人员应当遵守下列规定：」
-/
def check_1e5077812212_8 := review .obligation 6
theorem rule_1e5077812212_8 (xs : List Item) :
    check_1e5077812212_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1e5077812212_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1e5077812212_8 (List.replicate 6 .yes) = .clear := by decide
example : check_1e5077812212_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_1e5077812212_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文
第十四条　委托人委托价格鉴证机构进行涉案物价格鉴证，应当出具价格鉴证委托书，如实提供有关情况。委托书应当有委托人签章。价格鉴证委托书应当载明下列事项：
（一）委托价格鉴证的物品的名称、规格、型号、数量等；
（二）委托价格鉴证的目的和要求；
（三）委托价格鉴证的基准日；
（四）有关资料和其他需要说明的问题。
分项义务 · 「价格鉴证委托书应当载明下列事项：」
-/
def check_1e5077812212_14 := review .obligation 4
theorem rule_1e5077812212_14 (xs : List Item) :
    check_1e5077812212_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1e5077812212_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1e5077812212_14 (List.replicate 4 .yes) = .clear := by decide
example : check_1e5077812212_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e5077812212_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文
第二十一条　价格鉴证结论书应当载明下列事项：
（一）委托人；
（二）价格鉴证物品的名称、规格、型号、数量等；
（三）价格鉴证基准日；
（四）价格鉴证依据、方法和过程；
（五）价格鉴证结论；
（六）价格鉴证结论的复核申请期限；
（七）需要载明的其他事项。、
价格鉴证结论书由价格鉴证人员和价格鉴证机构法定代表人签名，并加盖价格鉴证机构印章。
分项义务 · 「价格鉴证结论书应当载明下列事项：」
-/
def check_1e5077812212_21 := review .obligation 7
theorem rule_1e5077812212_21 (xs : List Item) :
    check_1e5077812212_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e5077812212_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e5077812212_21 (List.replicate 7 .yes) = .clear := by decide
example : check_1e5077812212_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e5077812212_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第十条　在国家规定的燃气设施安全保护范围内，禁止下列行为：
（一）擅自兴建与燃气设施无关的建筑物、构筑物；
（二）进行危害燃气设施安全的作业；
（三）存放易燃易爆物品或者倾倒、排放腐蚀性物品；
（四）其他可能危害燃气设施安全的行为。
确需在燃气设施安全保护范围内进行可能影响燃气设施安全作业的，作业单位必须在作业日七日前通知燃气企业，共同协商采取确保燃气设施安全的措施后，在燃气企业的监护下作业。采取安全措施的费用由作业单位承担。
燃气企业应当对有关燃气设施设置安全警示标志。禁止毁坏、涂改或者擅自拆除、移动燃气设施安全警示标志。
分项禁止 · 「在国家规定的燃气设施安全保护范围内，禁止下列行为：」
-/
def check_f34796336f02_10 := review .prohibition 4
theorem rule_f34796336f02_10 (xs : List Item) :
    check_f34796336f02_10 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f34796336f02_10 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f34796336f02_10 (List.replicate 4 .no) = .clear := by decide
example : check_f34796336f02_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_f34796336f02_10 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第十二条　燃气经营实行许可证制度。从事燃气经营活动的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所，完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
符合前款规定条件的，由县级以上人民政府燃气管理部门核发燃气经营许可证。
分项义务 · 「从事燃气经营活动的企业，应当具备下列条件：」
-/
def check_f34796336f02_12 := review .obligation 5
theorem rule_f34796336f02_12 (xs : List Item) :
    check_f34796336f02_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f34796336f02_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f34796336f02_12 (List.replicate 5 .yes) = .clear := by decide
example : check_f34796336f02_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_f34796336f02_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第十三条　燃气销售网点由燃气企业设立，并应当具备下列条件：
（一）有符合国家标准或者行业标准和燃气专业规划的固定站点设施；
（二）有符合国家标准或者行业标准的燃气计量、消防、安全保护等设施；
（三）有健全的安全管理制度、岗位责任制度、紧急处理措施；
（四）有符合规定的营业制度。
燃气机动车加气站除具备前款规定的条件外，还应当有符合国家标准或者行业标准的燃气储存、充装等设备。
分项义务 · 「燃气销售网点由燃气企业设立，并应当具备下列条件：」
-/
def check_f34796336f02_13 := review .obligation 4
theorem rule_f34796336f02_13 (xs : List Item) :
    check_f34796336f02_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f34796336f02_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f34796336f02_13 (List.replicate 4 .yes) = .clear := by decide
example : check_f34796336f02_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_f34796336f02_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第十九条　燃气器具安装维修企业应当具备下列条件：
（一）有与经营规模相适应的固定场所和资金；
（二）有与经营规模相适应的管理人员、技术人员和安装、维修作业人员；
（三）有与经营规模相适应的安装、维修设备和检测仪器；
（四）有必要的安全保护设施和健全的安全管理制度。
燃气器具安装维修企业中从事安装、维修的人员按照国家规定取得职业资格证书后，方可上岗作业。
分项义务 · 「燃气器具安装维修企业应当具备下列条件：」
-/
def check_f34796336f02_19 := review .obligation 4
theorem rule_f34796336f02_19 (xs : List Item) :
    check_f34796336f02_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f34796336f02_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f34796336f02_19 (List.replicate 4 .yes) = .clear := by decide
example : check_f34796336f02_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_f34796336f02_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文
第二十七条　燃气用户应当遵守下列规定：
（一）按照规定安全使用燃气；
（二）管道燃气用户应当使用与当地燃气相适配的燃气燃烧器具；
（三）无正当理由不得拒绝持有合法证件的燃气工作人员入户进行燃气使用安全检查及正常业务活动；
（四）不得违反规定擅自安装、改装、拆迁管道燃气设施和燃气器具或者进行危害燃气设施安全的装饰装修等活动；
（五）不得加热、摔砸、倒卧、曝晒气瓶和改换气瓶检验标记；
（六）不得倒灌瓶装燃气、倾倒瓶装燃气残液；
（七）不得盗用管道燃气；
（八）不得转卖燃气。
分项义务 · 「燃气用户应当遵守下列规定：」
-/
def check_f34796336f02_27 := review .obligation 8
theorem rule_f34796336f02_27 (xs : List Item) :
    check_f34796336f02_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f34796336f02_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f34796336f02_27 (List.replicate 8 .yes) = .clear := by decide
example : check_f34796336f02_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_f34796336f02_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第二条　本条例适用于本省行政区域内的物业管理活动。
本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本省行政区域内的物业管理活动。」
-/
def domain_f6cb45b649f8_2 : Domain := ⟨"湖南省", "", "的物业管理活动", false⟩
def check_f6cb45b649f8_2 := route domain_f6cb45b649f8_2
theorem rule_f6cb45b649f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6cb45b649f8_2 p c fact other = .included ↔ territory domain_f6cb45b649f8_2 p c ∧
    fact domain_f6cb45b649f8_2.subject = .yes ∧ (domain_f6cb45b649f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6cb45b649f8_2 p c fact other
example : check_f6cb45b649f8_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f6cb45b649f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6cb45b649f8_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第四条　县级以上人民政府物业管理行政主管部门负责本行政区域内物业管理活动的监督管理工作，依法履行下列职责：
（一）对物业服务质量进行监督管理；
（二）对物业招投标活动进行监督管理；
（三）对物业承接查验、物业服务企业退出交接活动进行指导和监督；
（四）处理物业管理中的投诉；
（五）对专项维修资金缴存、使用情况进行监督管理；
（六）法律、法规规定的其他职责。
县级以上人民政府其他有关行政管理部门按照各自职责，做好物业管理活动相关监督管理工作。
分项义务 · 「县级以上人民政府物业管理行政主管部门负责本行政区域内物业管理活动的监督管理工作，依法履行下列职责：」
-/
def check_f6cb45b649f8_4 := review .obligation 6
theorem rule_f6cb45b649f8_4 (xs : List Item) :
    check_f6cb45b649f8_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f6cb45b649f8_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f6cb45b649f8_4 (List.replicate 6 .yes) = .clear := by decide
example : check_f6cb45b649f8_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_f6cb45b649f8_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第二十七条　实施承接查验的物业，应当符合下列要求：
（一）建设工程竣工验收合格，取得规划、消防、环保等部门出具的认可或者准许使用文件，并报建设行政主管部门备案；
（二）水、电已纳入城市管网，安装了分户计量装置和控制装置，并对物业服务用房、物业共用部位、共用设施设备及本物业管理区域内的非住宅用户配置了独立的水、电计量装置；
（三）管道燃气、集中供热主管网覆盖的区域，完成了住宅室内外燃气、供热管道的敷设且与相应管网连接，并按照规划要求安装了分户计量装置和控制装置；
（四）光纤、有线电视传输通信线路及电话、宽带和有线电视端口敷设到户，地下通信管道敷设到位且与城市公用通信管道相衔接，安全监控装置及其他安全防范设施设备按照规划设计要求配置到位；
（五）电梯、二次供水、高压供电、消防设施、压力容器、电子监控系统等公共设施设备取得使用合格证书；
（六）按照规划要求完成了教育、邮政、文化、医疗卫生、体育、环境卫生等设施以及社区管理用房建设；
（七）按照规划要求完成了小区道路建设，并与城市道路或者公路相连；
（八）按照规划要求完成了绿化建设及车库、车位配置；
（九）建筑物及其配套设施标志标识完整、清晰；
（十）法律、法规和前期物业服务合同规定的其他条件。
鼓励实行住宅物业住房品质分类。规划设计对住宅物业住房品质有明确标准要求的，前期物业服务企业应当按要求进行查验。
分项义务 · 「实施承接查验的物业，应当符合下列要求：」
-/
def check_f6cb45b649f8_27 := review .obligation 10
theorem rule_f6cb45b649f8_27 (xs : List Item) :
    check_f6cb45b649f8_27 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_f6cb45b649f8_27 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_f6cb45b649f8_27 (List.replicate 10 .yes) = .clear := by decide
example : check_f6cb45b649f8_27 (List.replicate 10 .unknown) = .pending := by decide
example : check_f6cb45b649f8_27 (List.replicate 9 .no) = .wrongCount := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第四十八条　物业管理区域内禁止下列行为：
（一）改变房屋、人民防空工程承重结构、主体结构；
（二）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层卧室、客厅、餐厅、书房、厨房之上；
（三）擅自将住宅改变为经营性用房或者以其他形式擅自改变物业规划用途；
（四）侵占、损坏共用的屋顶、地面架空层等物业共用部位、共用设施设备；
（五）擅自改变房屋外观或者违法搭建建筑物、构筑物；
（六）违反规定存放易燃、易爆、剧毒、腐蚀性或者放射性等危险物品；
（七）高空抛物、随意弃置垃圾、排放污水；
（八）排放有毒、有害等污染环境的物质；
（九）侵占绿地、毁坏绿化和绿化设施；
（十）占用、堵塞、封闭疏散通道、安全出口、消防通道、消防登高面，损坏消防设施及器材；
（十一）使用地锁、石墩、栅栏等障碍物占用公共道路、公共停车泊位，违反规定停放车辆；
（十二）违反规定饲养动物；
（十三）法律、法规和管理规约、临时管理规约禁止的其他行为。
违反前款规定的，物业服务企业、业主委员会应当予以劝阻、制止。业主、物业使用人有权投诉、举报，物业服务企业、业主委员会应当及时处理。劝阻、制止无效的，应当及时报告有关行政主管部门，有关行政主管部门应当依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_f6cb45b649f8_48 := review .prohibition 13
theorem rule_f6cb45b649f8_48 (xs : List Item) :
    check_f6cb45b649f8_48 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_f6cb45b649f8_48 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_f6cb45b649f8_48 (List.replicate 13 .no) = .clear := by decide
example : check_f6cb45b649f8_48 (List.replicate 13 .unknown) = .pending := by decide
example : check_f6cb45b649f8_48 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文
第三十条　有下列情形之一的，省人民政府及其生态环境主管部门负责人应当约谈下级人民政府主要负责人，并将约谈针对的主要问题、整改措施和要求等情况向社会公开：
（一）超过重点污染物排放总量控制指标的；
（二）未完成环境质量目标的；
（三）可能发生重大、特别重大突发环境事件不及时采取预防措施的；
（四）存在公众反映强烈、影响社会稳定、屡查屡犯、严重环境违法行为长期未纠正等突出环境问题的；
（五）触犯生态保护红线，对生态环境造成严重威胁和破坏的；
（六）建设项目环境违法、矿业环境问题突出的；
（七）干预、伪造监测数据问题突出的；
（八）影响环境独立执法问题突出的；
（九）核与辐射安全监管有关事项需要约谈的；
（十）其他应当约谈的情形。
省人民政府生态环境主管部门应当会同有关部门督促被约谈地区的人民政府采取措施落实约谈要求，并对整改情况进行监督检查。
有本条第一款第一项、第二项情形的，省人民政府生态环境主管部门应当按照国家有关规定暂停审批该地区新增重点污染物排放总量的建设项目环境影响评价文件。
列举情形之一 · 「有下列情形之一的，省人民政府及其生态环境主管部门负责人应当约谈下级人民政府主要负责人，并将约谈针对的主要问题、整改措施和要求等情况向社会公开：」
-/
def check_42e9a6b7bb1e_30 := review .alternative 10
theorem rule_42e9a6b7bb1e_30 (xs : List Item) :
    check_42e9a6b7bb1e_30 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_42e9a6b7bb1e_30 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_42e9a6b7bb1e_30 (List.replicate 10 .no) = .clear := by decide
example : check_42e9a6b7bb1e_30 (List.replicate 10 .unknown) = .pending := by decide
example : check_42e9a6b7bb1e_30 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第二条　本省行政区域内的电力设施保护和供用电秩序维护及相关活动，适用本条例。
本条例所称电力设施，包括已建和在建的发电设施、变电设施和电力线路设施及其有关辅助设施。
地域和事项 · 「本省行政区域内的电力设施保护和供用电秩序维护及相关活动，适用本条例。」
-/
def domain_bde946273f03_2 : Domain := ⟨"湖南省", "", "的电力设施保护和供用电秩序维护及相关活动", false⟩
def check_bde946273f03_2 := route domain_bde946273f03_2
theorem rule_bde946273f03_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bde946273f03_2 p c fact other = .included ↔ territory domain_bde946273f03_2 p c ∧
    fact domain_bde946273f03_2.subject = .yes ∧ (domain_bde946273f03_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bde946273f03_2 p c fact other
example : check_bde946273f03_2 "湖南省" "" (fun _ => .yes) .no = .included := by decide
example : check_bde946273f03_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bde946273f03_2 "湖南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文
第二十条　任何单位和个人不得实施下列危害电力设施的行为：
（一）盗窃、破坏、哄抢电力设施及器材；
（二）损坏发电厂、变电站、水电站的建、构筑物；
（三）拆卸变压器及其附属设施，堵塞发电设施附属的输油、供水、供热、排灰、送汽等管道；
（四）损坏、封堵发电厂、变电站的铁路专用线、专用公路或者专用码头；
（五）损坏、擅自移动、涂改电力设施标志；
（六）在火力发电厂冷却池、输水管道、沟渠的进出水口禁区范围内游泳、捕鱼；
（七）在水电厂禁区范围内游泳、捕鱼、停泊船筏、挖沙取土；
（八）在电力线路杆塔、拉线基础规定范围内和地下电缆保护区内取土、开挖、打桩、钻探或者倾倒酸、碱、盐及其他有害化学物品；
（九）违章攀爬变压器台架、电力杆塔，擅自在电力杆塔上搭挂各类缆线、广播器材和广告牌等外挂装置；
（十）向导线抛掷物体；
（十一）擅自在电缆沟道中铺设各类缆线；
（十二）在电力设施保护范围或者保护区内钓鱼、燃放烟花鞭炮或者放风筝、气球及其他空中物体；
（十三）法律、法规禁止的危害电力设施的其他行为。
分项禁止 · 「任何单位和个人不得实施下列危害电力设施的行为：」
-/
def check_bde946273f03_20 := review .prohibition 13
theorem rule_bde946273f03_20 (xs : List Item) :
    check_bde946273f03_20 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_bde946273f03_20 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_bde946273f03_20 (List.replicate 13 .no) = .clear := by decide
example : check_bde946273f03_20 (List.replicate 13 .unknown) = .pending := by decide
example : check_bde946273f03_20 (List.replicate 12 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
