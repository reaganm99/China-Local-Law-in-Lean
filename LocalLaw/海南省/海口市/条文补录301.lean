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

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文
第九条　万绿园内禁止下列行为：
（一）践踏、损毁、偷盗树木花草；
（二）擅自在树木上悬挂、张贴广告；
（三）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（四）损坏座凳、雕塑、护栏、喷灌等园林绿化设施；
（五）搞封建迷信活动；
（六）机动车辆、电动自行车进入园内，但园内工作或专用游览的车辆除外；
（七）其他损害万绿园的行为及法律、法规禁止的其他行为。
分项禁止 · 「万绿园内禁止下列行为：」
-/
def check_3e6b904af512_9 := review .prohibition 7
theorem rule_3e6b904af512_9 (xs : List Item) :
    check_3e6b904af512_9 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_3e6b904af512_9 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_3e6b904af512_9 (List.replicate 7 .no) = .clear := by decide
example : check_3e6b904af512_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_3e6b904af512_9 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文
第二条　本市行政区域内传统村落的保护和发展，适用本规定。
本规定所称传统村落，是指村落形成较早，拥有较丰富的传统资源，具有一定的历史、文化、科学、艺术、经济、社会价值，列入传统村落名录的村落。
传统村落保护范围内涉及文物、非物质文化遗产、历史文化名村、古树名木等保护的，依照相关法律、法规的规定执行。
地域和事项 · 「本市行政区域内传统村落的保护和发展，适用本规定。」
-/
def domain_4ad65a9a9418_2 : Domain := ⟨"海南省", "海口市", "传统村落的保护和发展", false⟩
def check_4ad65a9a9418_2 := route domain_4ad65a9a9418_2
theorem rule_4ad65a9a9418_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ad65a9a9418_2 p c fact other = .included ↔ territory domain_4ad65a9a9418_2 p c ∧
    fact domain_4ad65a9a9418_2.subject = .yes ∧ (domain_4ad65a9a9418_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ad65a9a9418_2 p c fact other
example : check_4ad65a9a9418_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_4ad65a9a9418_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ad65a9a9418_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文
第五条　传统村落所在地镇人民政府、街道办事处应当履行下列职责：
（一）协助编制并负责实施传统村落保护发展规划，组织宣传传统村落保护基本知识；
（二）挖掘传统民风民俗，鼓励村（居）民按照传统习俗开展体现社会主义核心价值观的文化活动，并保护与之相关的空间场所、物质载体；
（三）落实消防安全措施，做好抗震、防风、白蚁防治等工作；
（四）配备专兼职管理人员开展传统村落保护情况监督检查，依法制止违反传统村落保护发展规划的行为；
（五）指导、督促村（居）民委员会做好传统村落日常管理、安全隐患排查等工作；
（六）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地镇人民政府、街道办事处应当履行下列职责：」
-/
def check_4ad65a9a9418_5 := review .obligation 6
theorem rule_4ad65a9a9418_5 (xs : List Item) :
    check_4ad65a9a9418_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4ad65a9a9418_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4ad65a9a9418_5 (List.replicate 6 .yes) = .clear := by decide
example : check_4ad65a9a9418_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_4ad65a9a9418_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文
第二条　本市行政区域内会展业的促进与发展、服务与保障，适用本条例。
本条例所称会展业，是指通过举办会议、展览等活动，配套策划、设计、物流、餐饮、住宿等服务，促进贸易、旅游、科技、医疗、文化、体育等领域发展的综合性现代服务产业。
地域和事项 · 「本市行政区域内会展业的促进与发展、服务与保障，适用本条例。」
-/
def domain_a0e81457488b_2 : Domain := ⟨"海南省", "海口市", "会展业的促进与发展、服务与保障", false⟩
def check_a0e81457488b_2 := route domain_a0e81457488b_2
theorem rule_a0e81457488b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0e81457488b_2 p c fact other = .included ↔ territory domain_a0e81457488b_2 p c ∧
    fact domain_a0e81457488b_2.subject = .yes ∧ (domain_a0e81457488b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0e81457488b_2 p c fact other
example : check_a0e81457488b_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_a0e81457488b_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0e81457488b_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文
第二十七条　举办单位应当客观、准确、真实地发布会展活动招商招展信息和宣传广告，加强展前、展中、展后全流程管理，确保会展活动合法、安全、有序。
在会展活动期间，参展单位不得有下列行为：
（一）侵犯他人知识产权；
（二）展示和展销伪劣、不合格产品或者法律、法规禁止流通的物品；
（三）进行虚假或者引人误解的宣传；
（四）法律、法规禁止的其他行为。
参展单位违反前款规定的，由有关部门依法处理；举办单位可以按照约定，采取遮盖、下架展品或者取消参展资格等措施。
分项禁止 · 「在会展活动期间，参展单位不得有下列行为：」
-/
def check_a0e81457488b_27 := review .prohibition 4
theorem rule_a0e81457488b_27 (xs : List Item) :
    check_a0e81457488b_27 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_a0e81457488b_27 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_a0e81457488b_27 (List.replicate 4 .no) = .clear := by decide
example : check_a0e81457488b_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_a0e81457488b_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第二十八条　养犬人和犬只经营者应当遵守下列规定：
（一）不得放任犬吠影响他人正常生活；
（二）不得污染环境，犬只产生异味或者造成其他污染时及时予以清理；
（三）不得在犬类养殖场和犬类交易场所以外的公共场所从事犬只交易活动；
（四）不得经营未经依法检疫、免疫，或者检疫不合格的犬只；
（五）不得遗弃犬只；
（六）法律、法规的其他规定。
重点管理区养犬，养犬人应当在居住场所饲养，不得占用楼道等住宅公共区域饲养；一般管理区饲养被列入重点管理区禁养名录的犬只，养犬人应当进行圈养或者拴养，其他犬只提倡拴养。
分项义务 · 「养犬人和犬只经营者应当遵守下列规定：」
-/
def check_46551f9efa12_28 := review .obligation 6
theorem rule_46551f9efa12_28 (xs : List Item) :
    check_46551f9efa12_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_46551f9efa12_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_46551f9efa12_28 (List.replicate 6 .yes) = .clear := by decide
example : check_46551f9efa12_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_46551f9efa12_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第二十五条　经营者应当遵守下列规定：
（一）按规定组织驾驶员参加业务培训，接受职业道德、交通安全和治安防范知识教育；
（二）建立健全安全管理制度，定期检查各项安全防范措施落实情况，保证运营安全；
（三）依法办理车辆注册登记和机动车交通事故责任强制保险以及国家规定的其他强制保险；
（四）按时向市交通部门报送运营报表及其他统计资料；
（五）建立完善车辆和驾驶员的档案及台账；
（六）定期维护、消毒和检测运营车辆，保持运营车辆技术性能和设施完好，车容整洁卫生；
（七）建立并执行出租汽车运营交接班制度，在上下班高峰时段不得进行运营交接班；
（八）法律、法规的其他规定。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_eb2336caf7cb_25 := review .obligation 8
theorem rule_eb2336caf7cb_25 (xs : List Item) :
    check_eb2336caf7cb_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_eb2336caf7cb_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_eb2336caf7cb_25 (List.replicate 8 .yes) = .clear := by decide
example : check_eb2336caf7cb_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_eb2336caf7cb_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第二十七条　驾驶员运营时应当遵守下列规定：
（一）遵守道路交通安全法律、法规，服从经营者的管理，规范操作，文明服务；
（二）携带、佩戴相关证件；
（三）按规定使用计价器，按计价器显示的金额收费，主动出具出租汽车专用发票；
（四）下班途中、接受预约前往提供服务途中或者有其他不能运营的情况，应使用暂停运营标志；空车或者停车候客时应显示空车待租标志且不得拒载；
（五）上、下客时按照规定停车，在运营站点候客时，应当服从调度、依序载客，不得在站外揽客或者组织从事乘车中介活动；
（六）按乘客选择的线路或距离最短的线路行驶，确需绕道的，应事先向乘客说明；
（七）不得强迫他人乘车或无故中途甩客；
（八）按照乘客要求使用空调；
（九）未经乘客同意，不得招揽他人同乘；
（十）乘客下车时应当提示其携带随身物品，对遗失在运营车辆上的物品应当及时归还，无法归还的，及时上交所在经营企业或者市交通部门、公安机关。
驾驶员在营运过程中应当自觉接受市交通部门和市公交客运管理机构对其服务质量的监督检查，防止出现服务质量事件。
分项义务 · 「驾驶员运营时应当遵守下列规定：」
-/
def check_eb2336caf7cb_27 := review .obligation 10
theorem rule_eb2336caf7cb_27 (xs : List Item) :
    check_eb2336caf7cb_27 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_eb2336caf7cb_27 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_eb2336caf7cb_27 (List.replicate 10 .yes) = .clear := by decide
example : check_eb2336caf7cb_27 (List.replicate 10 .unknown) = .pending := by decide
example : check_eb2336caf7cb_27 (List.replicate 9 .no) = .wrongCount := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文
第十条　保护规划应当包括下列内容：
（一）保护原则、保护内容和保护范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局和历史风貌保护要求；
（四）历史文化街区的核心保护范围和建设控制地带；
（五）保护规划分期实施方案。
分项义务 · 「保护规划应当包括下列内容：」
-/
def check_606fdc3be4c2_10 := review .obligation 5
theorem rule_606fdc3be4c2_10 (xs : List Item) :
    check_606fdc3be4c2_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_606fdc3be4c2_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_606fdc3be4c2_10 (List.replicate 5 .yes) = .clear := by decide
example : check_606fdc3be4c2_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_606fdc3be4c2_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文
第二十九条　任何单位和个人不得实施下列行为：
（一）损坏或者擅自迁移、拆除历史建筑；
（二）在历史建筑及其附属建筑设施内，安装影响历史建筑使用寿命的设备；
（三）在历史建筑及其附属建筑设施内，修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在历史建筑上刻划、张贴、涂污；
（五）其他危害、损毁历史建筑或者影响历史建筑风貌的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_606fdc3be4c2_29 := review .prohibition 5
theorem rule_606fdc3be4c2_29 (xs : List Item) :
    check_606fdc3be4c2_29 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_606fdc3be4c2_29 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_606fdc3be4c2_29 (List.replicate 5 .no) = .clear := by decide
example : check_606fdc3be4c2_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_606fdc3be4c2_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文
第二条　本办法适用于本市行政区域内的噪声污染防治。
本办法所称噪声，是指在工业生产、建筑施工、交通运输和社会生活中产生的干扰周围生活环境的声音。
本办法所称噪声污染，是指超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象。
地域和事项 · 「本办法适用于本市行政区域内的噪声污染防治。」
-/
def domain_c6b1965e2153_2 : Domain := ⟨"海南省", "海口市", "的噪声污染防治", false⟩
def check_c6b1965e2153_2 := route domain_c6b1965e2153_2
theorem rule_c6b1965e2153_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6b1965e2153_2 p c fact other = .included ↔ territory domain_c6b1965e2153_2 p c ∧
    fact domain_c6b1965e2153_2.subject = .yes ∧ (domain_c6b1965e2153_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6b1965e2153_2 p c fact other
example : check_c6b1965e2153_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_c6b1965e2153_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6b1965e2153_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第二条　本市行政区域内城乡规划的制定、实施、修改、监督检查以及相关城乡建设活动，适用本条例。
本条例所称城乡规划，包括城市规划、镇规划、特定地区规划和村庄规划。城市规划、镇规划、特定地区规划分为总体规划和详细规划。详细规划分为控制性详细规划和修建性详细规划。
本条例所称特定地区，是指国有农（林）场，依法确定的重点景区、沿海重点区域，经国家、省或市人民政府批准设置的旅游度假区、开发区、产业园区、成片开发区域，以及省或市人民政府确定的其他区域。
地域和事项 · 「本市行政区域内城乡规划的制定、实施、修改、监督检查以及相关城乡建设活动，适用本条例。」
-/
def domain_bfbbf9ab7d58_2 : Domain := ⟨"海南省", "海口市", "城乡规划的制定、实施、修改、监督检查以及相关城乡建设活动", false⟩
def check_bfbbf9ab7d58_2 := route domain_bfbbf9ab7d58_2
theorem rule_bfbbf9ab7d58_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bfbbf9ab7d58_2 p c fact other = .included ↔ territory domain_bfbbf9ab7d58_2 p c ∧
    fact domain_bfbbf9ab7d58_2.subject = .yes ∧ (domain_bfbbf9ab7d58_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bfbbf9ab7d58_2 p c fact other
example : check_bfbbf9ab7d58_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_bfbbf9ab7d58_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bfbbf9ab7d58_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第三十一条　驾驶员、乘务员从事运营服务时，应当遵守下列规定：
（一）着装整洁，文明安全行车，规范作业；
（二）服从管理，携带、佩戴相关证件；
（三）按照规定报清线路名称、车辆开往方向和停靠站点名称；设置电子报站设备的，应当正确使用电子报站设备；
（四）依次进站，在规定的区域停靠；
（五）按照运营线路、班次、时间发车和行车，不得滞站、甩站、拒载、中途逐客、强行拉客，不得无故半途返回；
（六）维护乘车秩序，为老、弱、病、残、孕等特殊乘客提供必要的帮助；
（七）向乘客提供合法有效的等额车票。
分项义务 · 「驾驶员、乘务员从事运营服务时，应当遵守下列规定：」
-/
def check_11d0d8697cc2_31 := review .obligation 7
theorem rule_11d0d8697cc2_31 (xs : List Item) :
    check_11d0d8697cc2_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_11d0d8697cc2_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_11d0d8697cc2_31 (List.replicate 7 .yes) = .clear := by decide
example : check_11d0d8697cc2_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_11d0d8697cc2_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第三十五条　乘客应当遵守下列规定：
（一）在站点区域内候车，有序上下车；
（二）不得携带易燃、易爆、有毒等危险物品；
（三）不得携带无安全或卫生防护措施的动物；
（四）不损坏车内设备，不妨碍车辆行驶、停靠，不实施危及他人安全的行为；
（五）《城市公共交通车船乘坐规则》的其他规定。
乘客违反前款规定，经劝阻拒不改正的，驾驶员、乘务员可以拒绝为其提供客运服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_11d0d8697cc2_35 := review .obligation 5
theorem rule_11d0d8697cc2_35 (xs : List Item) :
    check_11d0d8697cc2_35 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_11d0d8697cc2_35 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_11d0d8697cc2_35 (List.replicate 5 .yes) = .clear := by decide
example : check_11d0d8697cc2_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_11d0d8697cc2_35 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第二十七条　大型户外广告设施设置人应当遵守下列规定：
（一）保持大型户外广告设施整洁、完好，广告画面、图案、文字、灯光有污损、残缺、严重褪色或者显示不全的，应当及时进行维护、更新；
（二）定期对大型户外广告设施进行安全检查，在台风、暴雨等恶劣天气多发期，应当采取相应的安全防范措施；
（三）每年应当委托具有检测资质的单位对大型户外广告设施进行一次安全检测，并向城市容貌行政主管部门提交安全检测报告；安全检测不合格的，设置人应当立即进行整修或者拆除；
（四）不得空置版面，新广告未能及时发布的，应当以公益性广告补充版面。
违反前款第一项、第二项规定的，由综合行政执法部门责令限期改正；逾期不改正的，处四百元以上二千元以下的罚款。
违反本条第一款第三项规定，未按规定进行安全检测和报送检测报告的，由综合行政执法部门责令限期进行安全检测，报送检测报告，处四百元以上二千元以下的罚款；逾期不进行安全检测和报送检测报告的，吊销大型户外广告设施设置许可证。对安全检测不合格的大型户外广告设施未进行整修的，由综合行政执法部门责令限期改正，逾期不改正的，吊销大型户外广告设施设置许可证并责令限期自行拆除；逾期未自行拆除的，依法强制拆除。
分项义务 · 「大型户外广告设施设置人应当遵守下列规定：」
-/
def check_383742da7f32_27 := review .obligation 4
theorem rule_383742da7f32_27 (xs : List Item) :
    check_383742da7f32_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_383742da7f32_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_383742da7f32_27 (List.replicate 4 .yes) = .clear := by decide
example : check_383742da7f32_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_383742da7f32_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文
第二条　本条例适用于本市行政区域内的城市管理综合行政执法活动。
本条例所称的城市管理综合行政执法（以下简称综合执法）是指城市管理综合行政执法部门（以下简称综合执法部门）依法集中行使有关行政管理部门在与城市管理密切相关领域的全部或者部分行政处罚权和相关的行政强制措施的行为。
地域和事项 · 「本条例适用于本市行政区域内的城市管理综合行政执法活动。」
-/
def domain_d98fb19957b8_2 : Domain := ⟨"海南省", "海口市", "的城市管理综合行政执法活动", false⟩
def check_d98fb19957b8_2 := route domain_d98fb19957b8_2
theorem rule_d98fb19957b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d98fb19957b8_2 p c fact other = .included ↔ territory domain_d98fb19957b8_2 p c ∧
    fact domain_d98fb19957b8_2.subject = .yes ∧ (domain_d98fb19957b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d98fb19957b8_2 p c fact other
example : check_d98fb19957b8_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_d98fb19957b8_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d98fb19957b8_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文
第二条　本办法适用于本市行政区域内城市黄线的划定和监督管理。
地域和事项 · 「本办法适用于本市行政区域内城市黄线的划定和监督管理。」
-/
def domain_4d59b310d134_2 : Domain := ⟨"海南省", "海口市", "城市黄线的划定和监督管理", false⟩
def check_4d59b310d134_2 := route domain_4d59b310d134_2
theorem rule_4d59b310d134_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d59b310d134_2 p c fact other = .included ↔ territory domain_4d59b310d134_2 p c ∧
    fact domain_4d59b310d134_2.subject = .yes ∧ (domain_4d59b310d134_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d59b310d134_2 p c fact other
example : check_4d59b310d134_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_4d59b310d134_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d59b310d134_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文
第八条　划定城市黄线应当符合下列要求：
（一）与同阶段城乡规划的内容和深度保持一致；
（二）合理确定和预留城市基础设施用地规模，集约节约用地，清晰界定控制范围；
（三）统筹考虑城市地下综合管廊建设和公共用地地下空间开发利用等；
（四）符合国家有关技术标准、规范。
分项义务 · 「划定城市黄线应当符合下列要求：」
-/
def check_4d59b310d134_8 := review .obligation 4
theorem rule_4d59b310d134_8 (xs : List Item) :
    check_4d59b310d134_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4d59b310d134_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4d59b310d134_8 (List.replicate 4 .yes) = .clear := by decide
example : check_4d59b310d134_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_4d59b310d134_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文
第二条　本市行政区域内居家养老服务及其监督管理，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成的，为居家老年人提供的养老服务。
居家养老服务主要包括下列内容：
（一）日间照料、助餐、助浴、助行、助洁、短期托养以及代购代缴等生活照料服务；
（二）体检、医疗、康复、保健、安宁疗护等医疗护理服务；
（三）关怀探访、生活陪伴、情绪疏导等精神慰藉服务；
（四）文化娱乐、体育健身、知识讲座等文化教育服务；
（五）紧急救援、安全指导、心理咨询、法律咨询等其他服务。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理，适用本条例。」
-/
def domain_53b99561f587_2 : Domain := ⟨"海南省", "海口市", "居家养老服务及其监督管理", false⟩
def check_53b99561f587_2 := route domain_53b99561f587_2
theorem rule_53b99561f587_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_53b99561f587_2 p c fact other = .included ↔ territory domain_53b99561f587_2 p c ∧
    fact domain_53b99561f587_2.subject = .yes ∧ (domain_53b99561f587_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_53b99561f587_2 p c fact other
example : check_53b99561f587_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_53b99561f587_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_53b99561f587_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文
第十三条　志愿者应当履行下列义务：
（一）参加志愿服务活动时服从组织者的管理，接受必要的培训；
（二）履行志愿服务承诺或者志愿服务协议约定的义务，因故不能按照约定提供志愿服务时，及时告知志愿服务组织或者志愿服务对象；
（三）尊重志愿服务对象的意愿、人格，保守在志愿服务中获悉的个人隐私、商业秘密和其他依法受保护的信息；
（四）维护志愿者和志愿服务组织的形象和声誉；
（五）法律、法规以及志愿服务组织章程规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_fd2b0c6a2d57_13 := review .obligation 5
theorem rule_fd2b0c6a2d57_13 (xs : List Item) :
    check_fd2b0c6a2d57_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fd2b0c6a2d57_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fd2b0c6a2d57_13 (List.replicate 5 .yes) = .clear := by decide
example : check_fd2b0c6a2d57_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_fd2b0c6a2d57_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文
第十七条　志愿服务组织应当履行下列职责：
（一）制定志愿服务工作计划并组织实施；
（二）发布志愿服务信息；
（三）负责志愿者的招募、注册、培训、考核和激励等工作，并建立和完善志愿服务档案；
（四）依法筹集、使用和管理志愿服务活动的经费、物资，并定期公开，接受有关部门和捐赠者、资助者、志愿者以及社会的监督；
（五）提供必要的帮助和保障，维护志愿者的合法权益；
（六）开展志愿服务的宣传、交流与合作、研究等；
（七）法律、法规以及志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_fd2b0c6a2d57_17 := review .obligation 7
theorem rule_fd2b0c6a2d57_17 (xs : List Item) :
    check_fd2b0c6a2d57_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fd2b0c6a2d57_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fd2b0c6a2d57_17 (List.replicate 7 .yes) = .clear := by decide
example : check_fd2b0c6a2d57_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_fd2b0c6a2d57_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第十四条　禁止从事下列危害房屋使用安全的行为：
（一）未经原设计单位或者具有相应资质等级的设计单位提出设计方案，擅自变动建筑主体和承重结构；
（二）超过设计标准、规范，增加房屋使用荷载；
（三）降低底层室内标高；
（四）拆改公共建筑中具有房屋抗震、防火整体功能的非承重结构；
（五）违法存放爆炸性、毒害性、放射性、腐蚀性等危险物品；
（六）安装设施、设备影响房屋结构安全；
（七）法律、法规、规章禁止的其他危及房屋使用安全的行为。
分项禁止 · 「禁止从事下列危害房屋使用安全的行为：」
-/
def check_60382a2061a4_14 := review .prohibition 7
theorem rule_60382a2061a4_14 (xs : List Item) :
    check_60382a2061a4_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_60382a2061a4_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_60382a2061a4_14 (List.replicate 7 .no) = .clear := by decide
example : check_60382a2061a4_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_60382a2061a4_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第十二条　房屋出租人在房屋租赁活动中应当遵守下列规定：
（一）向承租人出示出租房屋的合法权属证明，查验承租人的有效身份证件；
（二）按照合同约定或者法律、法规的相关规定定期检查和维护出租房屋与设施、设备的安全，及时发现和排除安全隐患，确保使用安全；
（三）不得损害公共利益或者妨碍他人正常工作、生活；
（四）如实申报租金，依法纳税；
（五）协助相关行政管理部门依法实施房屋租赁管理，配合做好房屋租赁信息采集工作；
（六）发现出租房屋内有涉嫌违法犯罪行为的，及时报告公安机关或者其他有关行政管理部门；
（七）法律、法规的其他相关规定。
分项义务 · 「房屋出租人在房屋租赁活动中应当遵守下列规定：」
-/
def check_817aa7a2d896_12 := review .obligation 7
theorem rule_817aa7a2d896_12 (xs : List Item) :
    check_817aa7a2d896_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_817aa7a2d896_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_817aa7a2d896_12 (List.replicate 7 .yes) = .clear := by decide
example : check_817aa7a2d896_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_817aa7a2d896_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第十三条　房屋承租人在房屋租赁活动中应当遵守下列规定：
（一）向出租人出示有效身份证件；
（二）合理、安全使用房屋及设施、设备，不得擅自改变房屋使用性质、结构或者实施其他违法搭建行为，发现承租房屋有安全隐患的，及时告知出租人；
（三）不得损害公共利益或者妨碍他人正常工作、生活；
（四）将住宅房屋改变为经营性用房的，除遵守法律、法规以及管理规约外，应当经有利害关系的业主同意；
（五）配合相关部门工作人员的信息采集和检查工作，如实说明居住人员情况，属流动人口的，入住后按照规定申办暂（居）住证；属境外人员的，应当在入住房屋后二十四小时内持有效身份证件到房屋所在地公安派出所进行住宿登记；
（六）不得留宿无有效身份证明人员，发现租赁房屋内或者同住人员有涉嫌违法犯罪行为的，应当及时向公安机关或者其他有关行政管理部门报告；
（七）利用承租房屋从事生产、经营的，应当符合安全生产、环境保护等相关规定，并依法办理相关手续；
（八）法律、法规的其他相关规定。
分项义务 · 「房屋承租人在房屋租赁活动中应当遵守下列规定：」
-/
def check_817aa7a2d896_13 := review .obligation 8
theorem rule_817aa7a2d896_13 (xs : List Item) :
    check_817aa7a2d896_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_817aa7a2d896_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_817aa7a2d896_13 (List.replicate 8 .yes) = .clear := by decide
example : check_817aa7a2d896_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_817aa7a2d896_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文
第二条　本市行政区域内的消防工作和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的消防工作和相关应急救援工作，适用本条例。」
-/
def domain_bb1b3e249e94_2 : Domain := ⟨"海南省", "海口市", "的消防工作和相关应急救援工作", false⟩
def check_bb1b3e249e94_2 := route domain_bb1b3e249e94_2
theorem rule_bb1b3e249e94_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb1b3e249e94_2 p c fact other = .included ↔ territory domain_bb1b3e249e94_2 p c ∧
    fact domain_bb1b3e249e94_2.subject = .yes ∧ (domain_bb1b3e249e94_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb1b3e249e94_2 p c fact other
example : check_bb1b3e249e94_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_bb1b3e249e94_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb1b3e249e94_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文
第二条　本市行政区域内湿地的保护和相关管理活动，适用本规定。
地域和事项 · 「本市行政区域内湿地的保护和相关管理活动，适用本规定。」
-/
def domain_0ce9a4b9a5e4_2 : Domain := ⟨"海南省", "海口市", "湿地的保护和相关管理活动", false⟩
def check_0ce9a4b9a5e4_2 := route domain_0ce9a4b9a5e4_2
theorem rule_0ce9a4b9a5e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ce9a4b9a5e4_2 p c fact other = .included ↔ territory domain_0ce9a4b9a5e4_2 p c ∧
    fact domain_0ce9a4b9a5e4_2.subject = .yes ∧ (domain_0ce9a4b9a5e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ce9a4b9a5e4_2 p c fact other
example : check_0ce9a4b9a5e4_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_0ce9a4b9a5e4_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ce9a4b9a5e4_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文
第二条　本市行政区域内烟花爆竹的生产、经营、运输和燃放等管理活动，适用本规定。
地域和事项 · 「本市行政区域内烟花爆竹的生产、经营、运输和燃放等管理活动，适用本规定。」
-/
def domain_5e25d388b7e0_2 : Domain := ⟨"海南省", "海口市", "烟花爆竹的生产、经营、运输和燃放等管理活动", false⟩
def check_5e25d388b7e0_2 := route domain_5e25d388b7e0_2
theorem rule_5e25d388b7e0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5e25d388b7e0_2 p c fact other = .included ↔ territory domain_5e25d388b7e0_2 p c ∧
    fact domain_5e25d388b7e0_2.subject = .yes ∧ (domain_5e25d388b7e0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5e25d388b7e0_2 p c fact other
example : check_5e25d388b7e0_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_5e25d388b7e0_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5e25d388b7e0_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第二条　本市行政区域内燃气的规划、建设和储存、输配、经营、使用及其管理，适用本条例。
地域和事项 · 「本市行政区域内燃气的规划、建设和储存、输配、经营、使用及其管理，适用本条例。」
-/
def domain_a85441047056_2 : Domain := ⟨"海南省", "海口市", "燃气的规划、建设和储存、输配、经营、使用及其管理", false⟩
def check_a85441047056_2 := route domain_a85441047056_2
theorem rule_a85441047056_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a85441047056_2 p c fact other = .included ↔ territory domain_a85441047056_2 p c ∧
    fact domain_a85441047056_2.subject = .yes ∧ (domain_a85441047056_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a85441047056_2 p c fact other
example : check_a85441047056_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_a85441047056_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a85441047056_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第八条　燃气经营实行许可证制度。从事燃气经营活动的企业，应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
管道燃气经营许可证有效期为五年，瓶装燃气和车用燃气经营许可证有效期为三年。有效期满后，燃气经营企业继续从事燃气经营活动的，应当在许可证有效期满九十日前向原核发部门提出换证申请，经审查合格后换领新证。
分项义务 · 「从事燃气经营活动的企业，应当具备下列条件：」
-/
def check_a85441047056_8 := review .obligation 5
theorem rule_a85441047056_8 (xs : List Item) :
    check_a85441047056_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a85441047056_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a85441047056_8 (List.replicate 5 .yes) = .clear := by decide
example : check_a85441047056_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_a85441047056_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第十一条　燃气经营企业不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）燃气汽车加气站从事其他用途的加气充装。
禁止在液化石油气瓶装供应站（点）经营场所内为电动自行车充电。
分项禁止 · 「燃气经营企业不得有下列行为：」
-/
def check_a85441047056_11 := review .prohibition 10
theorem rule_a85441047056_11 (xs : List Item) :
    check_a85441047056_11 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_a85441047056_11 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_a85441047056_11 (List.replicate 10 .no) = .clear := by decide
example : check_a85441047056_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_a85441047056_11 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第十一条　市、区爱卫会履行下列职责：
（一）宣传、贯彻实施爱国卫生相关法律、法规和方针政策；
（二）制定爱国卫生工作规划、计划、规范和标准；
（三）动员、指导、协调爱国卫生工作；
（四）开展爱国卫生监督、考核工作；
（五）组织爱国卫生科学研究和交流合作；
（六）组织开展其他爱国卫生工作。
分项义务 · 「市、区爱卫会履行下列职责：」
-/
def check_6b5b02c7cf71_11 := review .obligation 6
theorem rule_6b5b02c7cf71_11 (xs : List Item) :
    check_6b5b02c7cf71_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6b5b02c7cf71_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6b5b02c7cf71_11 (List.replicate 6 .yes) = .clear := by decide
example : check_6b5b02c7cf71_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_6b5b02c7cf71_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第二条　本办法适用于本市行政区域内电动自行车的生产、销售、登记、通行和停放管理。
本办法所称电动自行车，是指以蓄电池作为辅助能源，具有两个车轮，能实现人力骑行、电动或者电助动功能的特种自行车。
符合《电动自行车通用技术条件》（国家标准）的电动自行车属于非机动车。其设计最高时速应当不超过20千米（公里），整车质量（重量）应不大于40千克（公斤），制动性能、外形尺寸等应当符合国家强制性标准。国家标准如有修改，应当符合新的标准。
地域和事项 · 「本办法适用于本市行政区域内电动自行车的生产、销售、登记、通行和停放管理。」
-/
def domain_c6156c519629_2 : Domain := ⟨"海南省", "海口市", "电动自行车的生产、销售、登记、通行和停放管理", false⟩
def check_c6156c519629_2 := route domain_c6156c519629_2
theorem rule_c6156c519629_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c6156c519629_2 p c fact other = .included ↔ territory domain_c6156c519629_2 p c ∧
    fact domain_c6156c519629_2.subject = .yes ∧ (domain_c6156c519629_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c6156c519629_2 p c fact other
example : check_c6156c519629_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_c6156c519629_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c6156c519629_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第十二条　任何单位和个人不得有下列行为：
（一）拆除或者改动电动自行车、超标电动自行车限速器、脚踏装置等影响车辆安全的部件；
（二）在电动自行车、超标电动自行车上安装音响、高音喇叭等产生噪音污染的部件；
（三）其他违法改装、拼装电动自行车、超标电动自行车的行为。
驾驶违法改装、拼装的不符合国家标准的电动自行车，按照超标电动自行车进行处罚。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_c6156c519629_12 := review .prohibition 3
theorem rule_c6156c519629_12 (xs : List Item) :
    check_c6156c519629_12 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_c6156c519629_12 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_c6156c519629_12 (List.replicate 3 .no) = .clear := by decide
example : check_c6156c519629_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_c6156c519629_12 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第十四条　电梯乘用人应当遵守电梯安全使用说明和安全注意事项的要求，服从有关工作人员的管理和指挥，安全、文明乘用电梯，不得有下列行为：
（一）乘用明示停止使用的电梯；
（二）乘用超过额定载荷的电梯；
（三）在电梯内蹦跳、打闹，或者在运行的自动扶梯、自动人行道逆行以及在其出入口滞留；
（四）强行开启电梯层门、轿厢门；
（五）拆除、损坏电梯的零部件、附属设施或者标志；
（六）以非正常使用方式按压电梯按键；
（七）用载人（货）电梯运载电动自行车、摩托车；
（八）在电梯轿厢内吸烟；
（九）其他危及电梯安全运行或者不文明乘用电梯的行为。
学龄前儿童应当在成年人的陪同下乘用电梯。
任何单位和个人对危及电梯安全运行或者不文明乘用电梯的行为，有权进行劝阻和举报；发现电梯故障或者存在事故隐患的，应当及时告知电梯使用管理单位或者报告有关单位。
分项禁止 · 「电梯乘用人应当遵守电梯安全使用说明和安全注意事项的要求，服从有关工作人员的管理和指挥，安全、文明乘用电梯，不得有下列行为：」
-/
def check_fd313632330b_14 := review .prohibition 9
theorem rule_fd313632330b_14 (xs : List Item) :
    check_fd313632330b_14 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_fd313632330b_14 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_fd313632330b_14 (List.replicate 9 .no) = .clear := by decide
example : check_fd313632330b_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_fd313632330b_14 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第十六条　电梯维护保养单位应当履行下列职责：
（一）按照电梯安全技术规范和合同约定对电梯进行维护保养，建立电梯维护保养档案和维护保养记录，并将近期维护保养记录置于电梯的显著位置；
（二）制定应急措施和救援预案，每年至少对作业人员进行一次安全教育和技能培训，每半年至少对维护保养的不同类别的电梯进行一次应急演练；
（三）在维护保养期间采取设置护栏、警示等现场安全防护措施，保证施工安全；
（四）每十五日至少对电梯进行一次清洁、润滑、调整和检查等维护保养；
（五）更换的电梯零部件应当具有产品质量合格证明，属于安全保护装置的，还应当具有型式试验证明；
（六）实行二十四小时值班制度，接到电梯发生故障导致乘客被困的通知后，按照规定及时实施救援；
（七）法律、法规规定的其他职责。
鼓励电梯维护保养单位建立区域性电梯安全救援网络，实现快速安全救援。
分项义务 · 「电梯维护保养单位应当履行下列职责：」
-/
def check_fd313632330b_16 := review .obligation 7
theorem rule_fd313632330b_16 (xs : List Item) :
    check_fd313632330b_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fd313632330b_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fd313632330b_16 (List.replicate 7 .yes) = .clear := by decide
example : check_fd313632330b_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_fd313632330b_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文
第五条　市、区爱卫会在本级人民政府领导下负责统一组织、统筹协调本行政区域的病媒生物预防控制工作，履行下列职责：
（一）组织开展病媒生物预防控制宣传教育；
（二）制定病媒生物预防控制工作规划和计划,组织开展病媒生物预防控制活动；
（三）组织开展病媒生物预防控制工作检查和监督指导；
（四）组织病媒生物预防控制效果的考核；
（五）协调各成员部门做好职责范围内的病媒生物预防控制工作；
（六）市、区人民政府规定的其他职责。
市、区爱卫会办公室（以下简称爱卫办）承担同级爱卫会的日常工作，组织开展病媒生物预防控制。
分项义务 · 「市、区爱卫会在本级人民政府领导下负责统一组织、统筹协调本行政区域的病媒生物预防控制工作，履行下列职责：」
-/
def check_8d2962a991d6_5 := review .obligation 6
theorem rule_8d2962a991d6_5 (xs : List Item) :
    check_8d2962a991d6_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8d2962a991d6_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8d2962a991d6_5 (List.replicate 6 .yes) = .clear := by decide
example : check_8d2962a991d6_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_8d2962a991d6_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文
第十六条　各责任单位预防控制病媒生物孳生应当采取下列措施：
（一）清除易孳生病媒生物的积水、垃圾、堆积杂物、残留食物等，保持室内外环境整洁；
（二）设置和完善垃圾屋、防蝇门、防蝇窗、防鼠门、防鼠网、防蚊闸板等基础设施；
（三）对管道、垃圾储运设施、存水处、厕所等病媒生物易孳生地，采取定期冲洗、消杀、平整、疏通等措施；
（四）实行垃圾袋装化和垃圾收集运输封闭化，并做到日产日清；
（五）采取涂墙抹缝等措施防止蟑螂藏匿孳生；
（六）及时妥善处理被杀灭的老鼠、蟑螂等病媒生物的尸体；
（七）采取机械或者生物、化学等方法控制病媒生物密度的其他措施。
分项义务 · 「各责任单位预防控制病媒生物孳生应当采取下列措施：」
-/
def check_8d2962a991d6_16 := review .obligation 7
theorem rule_8d2962a991d6_16 (xs : List Item) :
    check_8d2962a991d6_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_8d2962a991d6_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_8d2962a991d6_16 (List.replicate 7 .yes) = .clear := by decide
example : check_8d2962a991d6_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_8d2962a991d6_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文
第二条　本市行政区域内开展科学技术普及活动，适用本条例。
本条例所称科学技术普及（以下简称科普），是指采用公众易于理解、接受和参与的方式，向公众普及自然科学和社会科学知识、倡导科学方法、传播科学思想、弘扬科学精神、推广应用科学技术知识的活动。
地域和事项 · 「本市行政区域内开展科学技术普及活动，适用本条例。」
-/
def domain_beea3571e9a6_2 : Domain := ⟨"海南省", "海口市", "开展科学技术普及活动", false⟩
def check_beea3571e9a6_2 := route domain_beea3571e9a6_2
theorem rule_beea3571e9a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_beea3571e9a6_2 p c fact other = .included ↔ territory domain_beea3571e9a6_2 p c ∧
    fact domain_beea3571e9a6_2.subject = .yes ∧ (domain_beea3571e9a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_beea3571e9a6_2 p c fact other
example : check_beea3571e9a6_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_beea3571e9a6_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_beea3571e9a6_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文
第二条　本市行政区域内科技创新促进及其服务管理活动，适用本条例。
地域和事项 · 「本市行政区域内科技创新促进及其服务管理活动，适用本条例。」
-/
def domain_199af14e04bf_2 : Domain := ⟨"海南省", "海口市", "科技创新促进及其服务管理活动", false⟩
def check_199af14e04bf_2 := route domain_199af14e04bf_2
theorem rule_199af14e04bf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_199af14e04bf_2 p c fact other = .included ↔ territory domain_199af14e04bf_2 p c ∧
    fact domain_199af14e04bf_2.subject = .yes ∧ (domain_199af14e04bf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_199af14e04bf_2 p c fact other
example : check_199af14e04bf_2 "海南省" "海口市" (fun _ => .yes) .no = .included := by decide
example : check_199af14e04bf_2 "海南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_199af14e04bf_2 "海南省" "海口市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文
第十七条　城镇违法建筑有下列情形之一的，属于本规定第十六条所称不能拆除的城镇违法建筑：
（一）部分拆除影响建筑物、构筑物主体结构安全或者整体拆除影响相邻建筑物、构筑物主体结构安全的；
（二）现有拆除技术条件和地理环境无法实施拆除的；
（三）拆除将对公共利益造成重大损害或者其他严重后果的。
城管执法部门在认定不能拆除的城镇违法建筑时，应当会同规划、土地、住建等部门组织专家进行论证，并委托有相应资质的建设工程设计单位或者建设工程质量鉴定单位进行鉴定；案情重大、复杂的，还应当征求该违法建筑所在地的区人民政府的意见。
列举情形之一 · 「城镇违法建筑有下列情形之一的，属于本规定第十六条所称不能拆除的城镇违法建筑：」
-/
def check_8ed4966f512e_17 := review .alternative 3
theorem rule_8ed4966f512e_17 (xs : List Item) :
    check_8ed4966f512e_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8ed4966f512e_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8ed4966f512e_17 (List.replicate 3 .no) = .clear := by decide
example : check_8ed4966f512e_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_8ed4966f512e_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文
第十六条　革命历史文化遗存保护责任人应当履行下列职责：
（一）进行日常保养、维护；
（二）落实防火、防盗、防毁损等安全措施，发现重大安全隐患或者发生重大险情时，立即采取相应的抢救保护措施，并及时向退役军人事务主管部门或者应急管理部门、消防救援机构等有关部门报告；
（三）保持不可移动的革命历史文化遗存环境整洁，不得损毁或者擅自改建、拆除其所依存的建（构）筑物及其附属设施；
（四）配合有关部门进行监督检查、宣传教育、保护利用等工作；
（五）法律、法规规定的其他保护管理职责。
分项义务 · 「革命历史文化遗存保护责任人应当履行下列职责：」
-/
def check_b695aa2c037e_16 := review .obligation 5
theorem rule_b695aa2c037e_16 (xs : List Item) :
    check_b695aa2c037e_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b695aa2c037e_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b695aa2c037e_16 (List.replicate 5 .yes) = .clear := by decide
example : check_b695aa2c037e_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_b695aa2c037e_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文
第九条　龙塘饮用水水源保护区及准保护区的水质应当符合下列规定：
（一）一级、二级保护区内的水质，应当不低于国家《地表水环境质量标准》Ⅱ类标准；
（二）准保护区内的水质，应当不低于国家《地表水环境质量标准》Ⅲ类标准。
分项义务 · 「龙塘饮用水水源保护区及准保护区的水质应当符合下列规定：」
-/
def check_c3860c10e9f3_9 := review .obligation 2
theorem rule_c3860c10e9f3_9 (xs : List Item) :
    check_c3860c10e9f3_9 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_c3860c10e9f3_9 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_c3860c10e9f3_9 (List.replicate 2 .yes) = .clear := by decide
example : check_c3860c10e9f3_9 (List.replicate 2 .unknown) = .pending := by decide
example : check_c3860c10e9f3_9 (List.replicate 1 .no) = .wrongCount := by decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文
第十条　在龙塘饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
（二）非更新性、非抚育性砍伐和其他破坏饮用水水源涵养林、护岸林及其他植被的行为；
（三）使用剧毒、高毒农药或者国家和本省禁止使用的其他有毒有害物质；
（四）进行毒鱼、炸鱼、电鱼等捕捞活动；
（五）取土、采石、采砂或者其他采矿行为；
（六）向水体排放、倾倒垃圾及其他废弃物；
（七）法律、法规规定的其他可能污染饮用水水源的行为。
直接或者间接向龙塘饮用水水源准保护区排放废水、污水的，必须符合国家及本省规定的排放标准，禁止超标排放；当排放总量可能造成水质超标时，应当暂停排放，并削减排污负荷。
分项禁止 · 「在龙塘饮用水水源准保护区内，禁止下列行为：」
-/
def check_c3860c10e9f3_10 := review .prohibition 7
theorem rule_c3860c10e9f3_10 (xs : List Item) :
    check_c3860c10e9f3_10 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_c3860c10e9f3_10 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_c3860c10e9f3_10 (List.replicate 7 .no) = .clear := by decide
example : check_c3860c10e9f3_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3860c10e9f3_10 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文
第十一条　在龙塘饮用水水源二级保护区内，除本规定第十条规定的禁止行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建规模化养殖场、高尔夫球场、制胶、制糖、化工以及其他排放污染物的建设项目或者设施；
（三）使用农药；
（四）与供水设施建设和保护水源无关的载货汽车从龙塘水坝通行；
（五）船舶向水体排放残油、废油、垃圾或者违反规定排放含油污水、生活污水等污染物；
（六）丢弃或者掩埋动物尸体；
（七）法律、法规规定的其他可能污染饮用水水源的行为。
在龙塘饮用水水源二级保护区内禁止建造坟墓；对现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，应当限期迁移。
在龙塘饮用水水源二级保护区内的居民点、道路、码头和可能威胁饮用水水源安全的设施或者装置，应当设置独立的污染物收集、排放和处理系统及隔离设施。
在龙塘饮用水水源二级保护区内已建成的排放污染物的建设项目，市、区人民政府应当责令限期拆除或者关闭。
分项禁止 · 「在龙塘饮用水水源二级保护区内，除本规定第十条规定的禁止行为外，还禁止下列行为：」
-/
def check_c3860c10e9f3_11 := review .prohibition 7
theorem rule_c3860c10e9f3_11 (xs : List Item) :
    check_c3860c10e9f3_11 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_c3860c10e9f3_11 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_c3860c10e9f3_11 (List.replicate 7 .no) = .clear := by decide
example : check_c3860c10e9f3_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3860c10e9f3_11 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文
第十二条　在龙塘饮用水水源一级保护区内，除本规定第十条、第十一条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）使用化肥以及其他可能污染饮用水水体的化学物品；
（三）放养畜禽、网箱养殖、旅游、游泳、洗涤、垂钓；
（四）法律、法规规定的其他可能污染饮用水水源的行为。
在龙塘饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，市、区人民政府应当责令限期拆除或者关闭。
分项禁止 · 「在龙塘饮用水水源一级保护区内，除本规定第十条、第十一条禁止的行为外，还禁止下列行为：」
-/
def check_c3860c10e9f3_12 := review .prohibition 4
theorem rule_c3860c10e9f3_12 (xs : List Item) :
    check_c3860c10e9f3_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c3860c10e9f3_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c3860c10e9f3_12 (List.replicate 4 .no) = .clear := by decide
example : check_c3860c10e9f3_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_c3860c10e9f3_12 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
