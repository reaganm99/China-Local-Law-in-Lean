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

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_d031c4f9c2b2_2 : Domain := ⟨"河南省", "驻马店市", "的优化营商环境工作", false⟩
def check_d031c4f9c2b2_2 := route domain_d031c4f9c2b2_2
theorem rule_d031c4f9c2b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d031c4f9c2b2_2 p c fact other = .included ↔ territory domain_d031c4f9c2b2_2 p c ∧
    fact domain_d031c4f9c2b2_2.subject = .yes ∧ (domain_d031c4f9c2b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d031c4f9c2b2_2 p c fact other
example : check_d031c4f9c2b2_2 "河南省" "驻马店市" (fun _ => .yes) .no = .included := by decide
example : check_d031c4f9c2b2_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d031c4f9c2b2_2 "河南省" "驻马店市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文
第十二条　农村生活垃圾的收集、运输应当遵守下列规定：
（一）做到日产日清；
（二）对已分类的生活垃圾分装运输；
（三）采取密闭等措施防止运输过程中遗撒、滴漏；
（四）及时清理作业场地，保持生活垃圾收集站点和周边环境干净整洁；
（五）法律、法规的其他规定。
分项义务 · 「农村生活垃圾的收集、运输应当遵守下列规定：」
-/
def check_31768060d934_12 := review .obligation 5
theorem rule_31768060d934_12 (xs : List Item) :
    check_31768060d934_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_31768060d934_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_31768060d934_12 (List.replicate 5 .yes) = .clear := by decide
example : check_31768060d934_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_31768060d934_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文
第十四条　任何单位和个人不得实施下列行为：
（一）盗窃、侵占、毁损农村生活垃圾收集设施；
（二）擅自关闭、闲置或者拆除农村生活垃圾处理设施、场所；
（三）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧农村生活垃圾；
（四）将染疫畜禽、病死或者死因不明畜禽尸体等混入农村生活垃圾；
（五）法律、法规规定的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_31768060d934_14 := review .prohibition 5
theorem rule_31768060d934_14 (xs : List Item) :
    check_31768060d934_14 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_31768060d934_14 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_31768060d934_14 (List.replicate 5 .no) = .clear := by decide
example : check_31768060d934_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_31768060d934_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文
第二条　本市行政区域内城市公共汽车客运的规划、建设、运营、管理等活动，适用本条例。
本条例所称城市公共汽车客运，是指在市、县人民政府确定的区域内，运用符合国家有关标准和规定的公共汽车和城市公共汽车客运服务设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务的活动。
本条例所称城市公共汽车客运服务设施，是指保障城市公共汽车客运服务的停车场、保养场、首末站、换乘枢纽、站务用房、候车亭、站台、站牌、充（换）电站等相关设施。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内城市公共汽车客运的规划、建设、运营、管理等活动，适用本条例。」
-/
def domain_a33f5a33cc2b_2 : Domain := ⟨"河南省", "驻马店市", "城市公共汽车客运的规划、建设、运营、管理等活动", false⟩
def check_a33f5a33cc2b_2 := route domain_a33f5a33cc2b_2
theorem rule_a33f5a33cc2b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a33f5a33cc2b_2 p c fact other = .included ↔ territory domain_a33f5a33cc2b_2 p c ∧
    fact domain_a33f5a33cc2b_2.subject = .yes ∧ (domain_a33f5a33cc2b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a33f5a33cc2b_2 p c fact other
example : check_a33f5a33cc2b_2 "河南省" "驻马店市" (fun _ => .yes) .no = .included := by decide
example : check_a33f5a33cc2b_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a33f5a33cc2b_2 "河南省" "驻马店市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第十一条　市容环境卫生责任区的责任人应当履行下列责任：
（一）保持市容整洁有序，对违反规定停车、设摊、搭建、张贴、刻画、涂写、吊挂和堆放物品等行为进行劝阻或者举报；
（二）保持环境卫生整洁，及时清除塑料袋、饮料盒、烟蒂、纸屑、粪便、渣土等裸露垃圾；
（三）按照规定设置环境卫生设施，保持整洁、完好；
（四）及时清除影响通行的积雪、残冰等；
（五）保持责任区内水域无明显聚集漂浮物；
（六）其他应当履行的责任。
分项义务 · 「市容环境卫生责任区的责任人应当履行下列责任：」
-/
def check_6e0584873b33_11 := review .obligation 6
theorem rule_6e0584873b33_11 (xs : List Item) :
    check_6e0584873b33_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6e0584873b33_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6e0584873b33_11 (List.replicate 6 .yes) = .clear := by decide
example : check_6e0584873b33_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_6e0584873b33_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第十六条　城市道路及其公共设施的容貌应当符合下列规定：
（一）路面平坦，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离设施、交通指示牌、排水等设施保持整洁、完好、有效；
（三）城市道路上设置的雨箅、井（箱）盖等保持齐全、完好、正位；
城市道路及其公共设施出现污损、缺失、移位的，产权单位或者管理单位应当及时清洗、维修、更换；无法及时维修、更换的，应当立即采取有效的安全防护措施，并在二十四小时内进行维修、更换。
分项义务 · 「城市道路及其公共设施的容貌应当符合下列规定：」
-/
def check_6e0584873b33_16 := review .obligation 3
theorem rule_6e0584873b33_16 (xs : List Item) :
    check_6e0584873b33_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6e0584873b33_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6e0584873b33_16 (List.replicate 3 .yes) = .clear := by decide
example : check_6e0584873b33_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_6e0584873b33_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文
第三十七条　建设施工现场的施工单位应当遵守下列规定：
（一）设置硬质密闭围挡；
（二）建设施工现场道路进行硬化处理，实行湿法作业，物料堆放全覆盖；
（三）配置车辆清洗专用水道、排水设施、污水沉淀设施和车辆高压冲洗设备，并保持有效使用；
（四）不得私自安装排放泥浆、污水的管道等设施；
（五）如实记录渣土运输情况，运营台账齐全；
（六）及时清理产生的垃圾，保持建设施工现场整洁。
分项义务 · 「建设施工现场的施工单位应当遵守下列规定：」
-/
def check_6e0584873b33_37 := review .obligation 6
theorem rule_6e0584873b33_37 (xs : List Item) :
    check_6e0584873b33_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6e0584873b33_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6e0584873b33_37 (List.replicate 6 .yes) = .clear := by decide
example : check_6e0584873b33_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_6e0584873b33_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文
第十八条　房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工以及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：
（一）建设项目开工前，在施工现场周边设置硬质围挡并进行维护；暂未开工的建设用地，对裸露地面进行覆盖；超过三个月未开工的，应当采取绿化、铺装或者遮盖等防尘措施；
（二）在施工现场出入口公示建设单位、施工单位、监理单位、网格员、监督员、管理员、扬尘污染控制措施、举报电话等信息；
（三）在施工现场出口处设置车辆冲洗设施并配套设置排水、泥浆沉淀设施，施工车辆不得带泥上路行驶，施工现场道路以及出口周边的道路不得存留建筑垃圾和泥土；
（四）施工现场出入口、主要道路、加工区等采取硬化处理措施，确因生态和耕种等原因不能硬化的，应当采取其他有效措施进行抑尘；
（五）对在施工工地内堆放的水泥、灰土、砂石等易产生扬尘污染的物料，以及工地堆存的工程渣土等建筑垃圾、建筑土方应当采取遮盖、密闭或者其他抑尘措施；
（六）规模以上施工工地应当安装在线监测和视频监控，并与当地行业主管部门联网；
（七）其他应当采取的防尘措施。
在城市建成区内，线性工程应当分段施工、按期完工。
建筑垃圾应当及时清运，不得无许可证清运和随意倾倒。
分项义务 · 「房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工以及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：」
-/
def check_814908832c88_18 := review .obligation 7
theorem rule_814908832c88_18 (xs : List Item) :
    check_814908832c88_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_814908832c88_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_814908832c88_18 (List.replicate 7 .yes) = .clear := by decide
example : check_814908832c88_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_814908832c88_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文
第十九条　在城市建成区内，施工单位禁止下列行为：
（一）现场搅拌混凝土、配置砂浆；
（二）采用干式方法切割各类瓷砖、石材等装饰块件；
（三）风速达到四级以上时，从事土石方作业、建筑物拆除以及其他可能产生扬尘污染的施工。
确因工程技术等原因需要现场搅拌混凝土、配置砂浆的，应当采取防尘措施。
分项禁止 · 「在城市建成区内，施工单位禁止下列行为：」
-/
def check_814908832c88_19 := review .prohibition 3
theorem rule_814908832c88_19 (xs : List Item) :
    check_814908832c88_19 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_814908832c88_19 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_814908832c88_19 (List.replicate 3 .no) = .clear := by decide
example : check_814908832c88_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_814908832c88_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文
第二条　本市行政区域内居民住宅区消防安全管理，适用本规定。
本规定所称居民住宅区是指供居民居住使用的建筑及配套的设施、设备所在的区域和相关场地，包括城镇居民住宅区、农村居民集中居住区等。
本规定未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内居民住宅区消防安全管理，适用本规定。」
-/
def domain_3a3abd587f2f_2 : Domain := ⟨"河南省", "驻马店市", "居民住宅区消防安全管理", false⟩
def check_3a3abd587f2f_2 := route domain_3a3abd587f2f_2
theorem rule_3a3abd587f2f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a3abd587f2f_2 p c fact other = .included ↔ territory domain_3a3abd587f2f_2 p c ∧
    fact domain_3a3abd587f2f_2.subject = .yes ∧ (domain_3a3abd587f2f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a3abd587f2f_2 p c fact other
example : check_3a3abd587f2f_2 "河南省" "驻马店市" (fun _ => .yes) .no = .included := by decide
example : check_3a3abd587f2f_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a3abd587f2f_2 "河南省" "驻马店市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文
第三十二条　国家机关及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分：
（一）违反山体保护规划审批建设项目的；
（二）未履行监督检查职责或者发现违法行为未予查处的；
（三）接到举报后应当调查处理未调查处理的；
（四）发现违法行为未及时报告的；
（五）为违法人员通风报信的；
（六）擅自修改山体保护规划的；
（七）对未达到验收条件通过验收的；
（八）拒不执行联席会议决定的；
（九）其他滥用职权、玩忽职守、徇私舞弊的。
国家机关工作人员之外的其他人员，违反前款第四项、第五项规定，属于监察对象的，由监察机关依法给予政务处分。
列举情形之一 · 「国家机关及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分：」
-/
def check_5feb71f4ca71_32 := review .alternative 9
theorem rule_5feb71f4ca71_32 (xs : List Item) :
    check_5feb71f4ca71_32 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_5feb71f4ca71_32 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_5feb71f4ca71_32 (List.replicate 9 .no) = .clear := by decide
example : check_5feb71f4ca71_32 (List.replicate 9 .unknown) = .pending := by decide
example : check_5feb71f4ca71_32 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第二十条　瓶装燃气经营者除遵守本条例第十八条规定外，还应当遵守下列规定：
（一）按照燃气经营许可证规定的经营区域从事燃气经营活动；
（二）建立气瓶管理台帐制度，对进出站气瓶实行登记管理，利用物联网技术实现气瓶信息化跟踪管理；
（三）充装重量符合国家标准，实行残液计量和退还制度；
（四）做好气瓶充装前后的检查，按照安全技术规范要求进行充装，并做好充装和检查记录；
（五）负责气瓶的维护、保养，并按照国家规定将气瓶送检验机构进行检验；
（六）不得在不具备安全条件的场所储存燃气；
（七）不得超过供应站等级规定的容积存放瓶装燃气；
（八）配有符合规定的送气车辆和人员；
（九）不得违规排放燃气或者倾倒残液。
任何单位和个人不得利用气瓶倒灌方式充装瓶装燃气。
分项义务 · 「瓶装燃气经营者除遵守本条例第十八条规定外，还应当遵守下列规定：」
-/
def check_7a125f218c58_20 := review .obligation 9
theorem rule_7a125f218c58_20 (xs : List Item) :
    check_7a125f218c58_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7a125f218c58_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7a125f218c58_20 (List.replicate 9 .yes) = .clear := by decide
example : check_7a125f218c58_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_7a125f218c58_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第二十一条　瓶装燃气送气工应当遵守下列规定：
（一）接受受聘的燃气经营者的管理和监督；
（二）穿着统一的送气工服装、佩戴岗位从业证（牌），遵守服务规范；
（三）在约定时间内将气瓶送至用户指定的地点；
（四）未能及时送出的气瓶应当送回服务站点或者储配站存放；
（五）不得超经营区域配送瓶装燃气；
（六）向用户宣传安全用气知识，做好安全用气提示；
（七）法律、法规作出的其他规定。
分项义务 · 「瓶装燃气送气工应当遵守下列规定：」
-/
def check_7a125f218c58_21 := review .obligation 7
theorem rule_7a125f218c58_21 (xs : List Item) :
    check_7a125f218c58_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7a125f218c58_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7a125f218c58_21 (List.replicate 7 .yes) = .clear := by decide
example : check_7a125f218c58_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_7a125f218c58_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第二十二条　汽车加气经营者除遵守本条例第十八条规定外，还应当遵守下列规定：
（一）制定安全操作规程，指导用户遵守安全规定；
（二）气瓶车或者槽车不得超过核定的容量，并在划定的固定车位内停放；
（三）定期检验燃气泄漏报警系统，不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等不安全情况下进行加气或者卸气作业；
（四）加气前检查机动车储气瓶、车载储气瓶组及装置状况，不得向无特种设备使用证或者与特种设备使用证登记信息不一致的机动车储气瓶（罐）加气；
（五）不得向机动车储气瓶以外的其他气瓶或者装置加气。
分项义务 · 「汽车加气经营者除遵守本条例第十八条规定外，还应当遵守下列规定：」
-/
def check_7a125f218c58_22 := review .obligation 5
theorem rule_7a125f218c58_22 (xs : List Item) :
    check_7a125f218c58_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7a125f218c58_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7a125f218c58_22 (List.replicate 5 .yes) = .clear := by decide
example : check_7a125f218c58_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_7a125f218c58_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文
第二十三条　燃气用户应当遵守下列规定：
（一）购买和使用符合国家安全标准的燃气燃烧器具和气瓶，及时更换国家明令淘汰或者使用年限已届满的燃气燃烧器具、连接管等；
（二）计量装置不能正常运转时及时报修；
（三）配合燃气经营者对燃气设施进行入户安全检查、维护、查表、收费等；
（四）按时支付燃气费。
单位燃气用户应当建立健全安全管理制度，加强对操作维护人员燃气安全知识和操作技能的培训，对燃气设施定期进行检查、维修和保养。
分项义务 · 「燃气用户应当遵守下列规定：」
-/
def check_7a125f218c58_23 := review .obligation 4
theorem rule_7a125f218c58_23 (xs : List Item) :
    check_7a125f218c58_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7a125f218c58_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7a125f218c58_23 (List.replicate 4 .yes) = .clear := by decide
example : check_7a125f218c58_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_7a125f218c58_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第十五条　电梯乘用人应当按照电梯安全注意事项和警示标志，安全、文明乘用电梯，不得实施下列行为：
（一）乘用明示禁止使用的电梯；
（二）超过额定载荷使用电梯；
（三）强行开启或者阻挡关闭电梯门；
（四）在轿厢内蹦跳、打闹、吸烟、使用明火，或者在运行的自动扶梯、自动人行道上攀爬、逆行以及在出入口滞留；
（五）拆除、损坏电梯的零部件、通话报警装置、附属设施、安全注意事项或者电梯安全相关的标志、标识；
（六）未采取安全防护、防洒漏措施，运送装修材料以及家具、电器等易造成电梯损坏的物品；
（七）将电动车或者电动车电池、易燃易爆、腐蚀性等物品带入电梯；
（八）其他影响电梯安全使用的行为。
监护人应当对被监护人安全、文明使用电梯履行监护职责。
分项禁止 · 「电梯乘用人应当按照电梯安全注意事项和警示标志，安全、文明乘用电梯，不得实施下列行为：」
-/
def check_a070b3695fb3_15 := review .prohibition 8
theorem rule_a070b3695fb3_15 (xs : List Item) :
    check_a070b3695fb3_15 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_a070b3695fb3_15 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_a070b3695fb3_15 (List.replicate 8 .no) = .clear := by decide
example : check_a070b3695fb3_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_a070b3695fb3_15 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文
第二十二条　电梯有下列情形之一的，使用单位应当委托具有相应资质的机构进行电梯检验或者安全评估：
（一）使用年限超过十五年的；
（二）故障频发影响正常使用的；
（三）遭遇水浸、火灾、雷击、地震等灾害影响的；
（四）其他需要进行检验或者安全评估的情形。
出现前款第三项情形的，使用单位应当立即停止电梯使用。
使用单位应当根据检验或者评估意见确定电梯继续使用或者进行修理、改造、更新、报废。
列举情形之一 · 「电梯有下列情形之一的，使用单位应当委托具有相应资质的机构进行电梯检验或者安全评估：」
-/
def check_a070b3695fb3_22 := review .alternative 4
theorem rule_a070b3695fb3_22 (xs : List Item) :
    check_a070b3695fb3_22 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a070b3695fb3_22 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a070b3695fb3_22 (List.replicate 4 .no) = .clear := by decide
example : check_a070b3695fb3_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_a070b3695fb3_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护。
本条例所称的饮用水水源，包括板桥水库、薄山水库和宋家场水库的库区及其汇水面积内的地表水域、陆域。
省人民政府批准调整确认的其他水库饮用水水源，适用本条例。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护。」
-/
def domain_21aab0de83b8_2 : Domain := ⟨"河南省", "驻马店市", "饮用水水源的保护", false⟩
def check_21aab0de83b8_2 := route domain_21aab0de83b8_2
theorem rule_21aab0de83b8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21aab0de83b8_2 p c fact other = .included ↔ territory domain_21aab0de83b8_2 p c ∧
    fact domain_21aab0de83b8_2.subject = .yes ∧ (domain_21aab0de83b8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21aab0de83b8_2 p c fact other
example : check_21aab0de83b8_2 "河南省" "驻马店市" (fun _ => .yes) .no = .included := by decide
example : check_21aab0de83b8_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21aab0de83b8_2 "河南省" "驻马店市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第十五条　在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为以外，还禁止下列行为：
（一）修建墓地或者丢弃、掩埋动物尸体；
（二）围水造田、筑土拦坝；
（三）露营、野炊、擅自引进、释放或者丢弃外来物种；
（四）开发房地产、从事水上餐饮以及其他水上娱乐活动；
（五）建设畜禽养殖场；
（六）矿山开采；
（七）设置排污口；
（八）对饮用水水源造成污染的其他行为。
在饮用水水源二级保护区内的风景区（点）及其游船应当设置生活污水和垃圾收集处理设施，防止污染饮用水水源。
分项禁止 · 「在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为以外，还禁止下列行为：」
-/
def check_21aab0de83b8_15 := review .prohibition 8
theorem rule_21aab0de83b8_15 (xs : List Item) :
    check_21aab0de83b8_15 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_21aab0de83b8_15 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_21aab0de83b8_15 (List.replicate 8 .no) = .clear := by decide
example : check_21aab0de83b8_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_21aab0de83b8_15 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第十九条　市人民政府对饮用水环境质量和饮用水安全负责。
饮用水水源所在地县级人民政府应当履行下列职责：
（一）加强对本辖区内饮用水水源保护工作的领导，建立责任制，并督促落实；
（二）按照饮用水水源保护专项规划，制定保护方案；
（三）对污水、垃圾进行无害化处理；
（四）排除水污染事故隐患，做好突发水污染事故的应急处置工作。
饮用水水源所在地乡、镇人民政府应当在职责范围内依法做好饮用水水源保护工作。
分项义务 · 「饮用水水源所在地县级人民政府应当履行下列职责：」
-/
def check_21aab0de83b8_19 := review .obligation 4
theorem rule_21aab0de83b8_19 (xs : List Item) :
    check_21aab0de83b8_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_21aab0de83b8_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_21aab0de83b8_19 (List.replicate 4 .yes) = .clear := by decide
example : check_21aab0de83b8_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_21aab0de83b8_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第二十条　生态环境主管部门应当履行下列职责：
（一）按照饮用水水源保护专项规划，编制饮用水水源保护区水污染防治方案；
（二）对水库和汇入水库的河流断面的水质状况进行动态监测，对影响饮用水水源水质的行为依法查处；
（三）监督企事业单位落实水污染事故应急准备工作；
（四）每月10日前向社会公开上月的水质监测信息；
（五）其他应当履行的职责。
分项义务 · 「生态环境主管部门应当履行下列职责：」
-/
def check_21aab0de83b8_20 := review .obligation 5
theorem rule_21aab0de83b8_20 (xs : List Item) :
    check_21aab0de83b8_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_21aab0de83b8_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_21aab0de83b8_20 (List.replicate 5 .yes) = .clear := by decide
example : check_21aab0de83b8_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_21aab0de83b8_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第二十一条　水行政主管部门应当履行下列职责：
（一）制定水量分配方案和年度水量调度计划，合理配置水资源，优先保证饮用水的供应；
（二）监测水库水位、入库水量等；
（三）做好水土保持、水土流失状况监测；
（四）加强涉水工程建设项目的监督管理工作；
（五）其他应当履行的职责。
分项义务 · 「水行政主管部门应当履行下列职责：」
-/
def check_21aab0de83b8_21 := review .obligation 5
theorem rule_21aab0de83b8_21 (xs : List Item) :
    check_21aab0de83b8_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_21aab0de83b8_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_21aab0de83b8_21 (List.replicate 5 .yes) = .clear := by decide
example : check_21aab0de83b8_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_21aab0de83b8_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文
第二十三条　水库管理机构应当履行下列职责：
（一）配合生态环境、卫生健康主管部门在水库合理布设水质监测点；
（二）负责库区、管理范围内供水工程设施的保护和管理；
（三）依法制止管理范围内损害水源、损毁供水工程设施的行为；
（四）对管理范围内违反本条例规定的禁止性行为进行劝阻、制止，并及时向有关部门报告，提供必要的证据资料；
（五）做好饮用水水源保护法律、法规的宣传教育；
（六）其他应当履行的职责。
分项义务 · 「水库管理机构应当履行下列职责：」
-/
def check_21aab0de83b8_23 := review .obligation 6
theorem rule_21aab0de83b8_23 (xs : List Item) :
    check_21aab0de83b8_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_21aab0de83b8_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_21aab0de83b8_23 (List.replicate 6 .yes) = .clear := by decide
example : check_21aab0de83b8_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_21aab0de83b8_23 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
