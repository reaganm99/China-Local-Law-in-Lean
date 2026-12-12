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

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文
第二条　本市行政区域内中小学校、幼儿园的规划建设活动，适用本条例。
本条例所称中小学校，是指实施初等教育和中等教育的学校，包括小学、初级中学、高级中学等学校。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内中小学校、幼儿园的规划建设活动，适用本条例。」
-/
def domain_1854fdbb75aa_2 : Domain := ⟨"河南省", "安阳市", "中小学校、幼儿园的规划建设活动", false⟩
def check_1854fdbb75aa_2 := route domain_1854fdbb75aa_2
theorem rule_1854fdbb75aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1854fdbb75aa_2 p c fact other = .included ↔ territory domain_1854fdbb75aa_2 p c ∧
    fact domain_1854fdbb75aa_2.subject = .yes ∧ (domain_1854fdbb75aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1854fdbb75aa_2 p c fact other
example : check_1854fdbb75aa_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_1854fdbb75aa_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1854fdbb75aa_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文
第二条　本市行政区域内南海泉域水资源的保护、管理等活动，适用本条例。
本条例所称南海泉域水资源，包括小南海水库和彰武水库水体、南海泉涌水以及水库汇水区内的地表水和地下水。
本条例未作规定的，适用有关法律、法规规定。
地域和事项 · 「本市行政区域内南海泉域水资源的保护、管理等活动，适用本条例。」
-/
def domain_fb2c2dd231f7_2 : Domain := ⟨"河南省", "安阳市", "南海泉域水资源的保护、管理等活动", false⟩
def check_fb2c2dd231f7_2 := route domain_fb2c2dd231f7_2
theorem rule_fb2c2dd231f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb2c2dd231f7_2 p c fact other = .included ↔ territory domain_fb2c2dd231f7_2 p c ∧
    fact domain_fb2c2dd231f7_2.subject = .yes ∧ (domain_fb2c2dd231f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb2c2dd231f7_2 p c fact other
example : check_fb2c2dd231f7_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_fb2c2dd231f7_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb2c2dd231f7_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文
第七条　市水行政主管部门所属管理机构负责南海泉域的日常管理工作，履行下列职责：
（一）贯彻实施相关法律、法规和政策；
（二）协助保护区内建设项目的审核工作；
（三）巡查管理范围内污染水资源、破坏水生态环境等行为，并通报相关行政主管部门；
（四）组织开展南海泉域水资源的动态监测；
（五）南海泉域水资源保护和管理的其他工作。
分项义务 · 「市水行政主管部门所属管理机构负责南海泉域的日常管理工作，履行下列职责：」
-/
def check_fb2c2dd231f7_7 := review .obligation 5
theorem rule_fb2c2dd231f7_7 (xs : List Item) :
    check_fb2c2dd231f7_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fb2c2dd231f7_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fb2c2dd231f7_7 (List.replicate 5 .yes) = .clear := by decide
example : check_fb2c2dd231f7_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_fb2c2dd231f7_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第十条　城市市容和环境卫生责任区的责任人应当履行下列责任：
（一）保持环境卫生，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源，及时清除影响通行的积水、积雪、残冰；
（二）按照规定设置和维护环境卫生设施，并保持其整洁、完好；
（三）法律、法规规定的其他城市市容和环境卫生管理责任。
分项义务 · 「城市市容和环境卫生责任区的责任人应当履行下列责任：」
-/
def check_9c84fe52b9f0_10 := review .obligation 3
theorem rule_9c84fe52b9f0_10 (xs : List Item) :
    check_9c84fe52b9f0_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9c84fe52b9f0_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9c84fe52b9f0_10 (List.replicate 3 .yes) = .clear := by decide
example : check_9c84fe52b9f0_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_9c84fe52b9f0_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第二十七条　城市河道、人工湖等景观水系应当符合下列要求：
（一）水面保持清洁，及时清除塑料袋、油污、动物尸体、有害水生植物等漂浮废物，水体无发绿、发黑、发臭等污染现象；
（二）岸坡保持整洁完好，无破损，无堆放垃圾，无定置渔网、鱼箱，亲水平台等休闲设施安全、整洁、完好；
（三）临水建筑物、构筑物和船舶保持容貌整洁。
分项义务 · 「城市河道、人工湖等景观水系应当符合下列要求：」
-/
def check_9c84fe52b9f0_27 := review .obligation 3
theorem rule_9c84fe52b9f0_27 (xs : List Item) :
    check_9c84fe52b9f0_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9c84fe52b9f0_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9c84fe52b9f0_27 (List.replicate 3 .yes) = .clear := by decide
example : check_9c84fe52b9f0_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_9c84fe52b9f0_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文
第二条　本条例适用于本市行政区域内的城市更新及其监督管理活动。
本条例所称城市更新，是指对城市空间形态与功能的优化调整和持续完善，主要包括：
（一）既有建筑安全隐患消除；
（二）老旧住区宜居改善；
（三）低效产业用地提质增效；
（四）市政基础设施、公共服务设施完善；
（五）公共设施安全韧性提升；
（六）城市生态空间优化修复；
（七）历史文化保护传承；
（八）城市数字化智慧化提升；
（九）国家和省、市确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新及其监督管理活动。」
-/
def domain_5c2b80da91fe_2 : Domain := ⟨"河南省", "安阳市", "的城市更新及其监督管理活动", false⟩
def check_5c2b80da91fe_2 := route domain_5c2b80da91fe_2
theorem rule_5c2b80da91fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c2b80da91fe_2 p c fact other = .included ↔ territory domain_5c2b80da91fe_2 p c ∧
    fact domain_5c2b80da91fe_2.subject = .yes ∧ (domain_5c2b80da91fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c2b80da91fe_2 p c fact other
example : check_5c2b80da91fe_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_5c2b80da91fe_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c2b80da91fe_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文
第二十九条　具有下列情形之一的，城管执法部门在作出行政处罚决定前应当举行听证：
（一）当事人、利害关系人依法申请听证的；
（二）城管执法部门认为有必要听证的；
（三）法律、法规、规章规定应当举行听证的其他情形。
当事人、利害关系人不承担城管执法部门组织听证的费用。
列举情形之一 · 「具有下列情形之一的，城管执法部门在作出行政处罚决定前应当举行听证：」
-/
def check_075d1a84ec31_29 := review .alternative 3
theorem rule_075d1a84ec31_29 (xs : List Item) :
    check_075d1a84ec31_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_075d1a84ec31_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_075d1a84ec31_29 (List.replicate 3 .no) = .clear := by decide
example : check_075d1a84ec31_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_075d1a84ec31_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_69e1f0ff1adc_2 : Domain := ⟨"河南省", "安阳市", "大气污染防治及其监督管理活动", false⟩
def check_69e1f0ff1adc_2 := route domain_69e1f0ff1adc_2
theorem rule_69e1f0ff1adc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_69e1f0ff1adc_2 p c fact other = .included ↔ territory domain_69e1f0ff1adc_2 p c ∧
    fact domain_69e1f0ff1adc_2.subject = .yes ∧ (domain_69e1f0ff1adc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_69e1f0ff1adc_2 p c fact other
example : check_69e1f0ff1adc_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_69e1f0ff1adc_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_69e1f0ff1adc_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第二十五条　房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：
（一）建设项目开工前，在施工现场周边设置硬质围挡并进行维护；暂未开工的建设用地，对裸露地面进行覆盖；超过三个月未开工的，应当采取绿化、铺装或者遮盖等防尘措施；
（二）在施工现场出入口公示施工企业负责人、环保监督员、扬尘污染控制措施、举报电话等信息；
（三）在施工现场出口处设置车辆冲洗设施并配套设置排水、泥浆沉淀设施，施工车辆不得带泥上路行驶，施工现场道路以及出口周边的道路不得存留建筑垃圾和泥土；
（四）施工现场出入口、主要道路、加工区等采取硬化处理措施，确因生态和耕种等原因不能硬化的，应当采取其他有效措施进行抑尘；
（五）对在施工工地内堆放的水泥、灰土、砂石等易产生扬尘污染的物料，以及工地堆存的建筑垃圾、工程渣土、建筑土方应当采取遮盖、密闭或者其他抑尘措施；建筑垃圾应当及时清运，不得无许可证清运和随意倾倒；
（六）规模以上施工工地应当安装在线监测和视频监控设备，并与当地行业主管部门联网；
（七）其他应当采取的防尘措施。
工程监理单位应当将扬尘污染防治纳入工程监理细则，对发现的扬尘污染行为，应当要求施工单位立即改正；对不立即整改的，及时报告建设单位和有关主管部门。
分项义务 · 「房屋建筑、拆迁改造、市政基础设施施工、城市规划区内水利工程施工和道路建设工程施工及园林绿化施工等可能产生扬尘污染活动的施工现场，应当采取下列措施：」
-/
def check_69e1f0ff1adc_25 := review .obligation 7
theorem rule_69e1f0ff1adc_25 (xs : List Item) :
    check_69e1f0ff1adc_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_69e1f0ff1adc_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_69e1f0ff1adc_25 (List.replicate 7 .yes) = .clear := by decide
example : check_69e1f0ff1adc_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_69e1f0ff1adc_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文
第十八条　小型生产经营场所用电应当遵守下列规定：
（一）选用符合消防安全要求的合格产品；
（二）电气线路敷设、电气设备安装和维修由具备职业资格的电工进行，留存施工图纸或者线路改造记录；
（三）电器产品靠近可燃物时，采取隔热、散热等防火措施；
（四）营业结束时，切断营业场所的非必要电源；
（五）禁止在建筑物的公共门厅、疏散走道、楼梯间、安全出口停放电动车辆或者为其充电；
（六）其他用电消防安全管理规定。
分项义务 · 「小型生产经营场所用电应当遵守下列规定：」
-/
def check_ed58b16a7439_18 := review .obligation 6
theorem rule_ed58b16a7439_18 (xs : List Item) :
    check_ed58b16a7439_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ed58b16a7439_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ed58b16a7439_18 (List.replicate 6 .yes) = .clear := by decide
example : check_ed58b16a7439_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_ed58b16a7439_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文
第二条　本市行政区域内的居家社区养老服务及其发展促进、监督管理活动，适用本条例。
本条例所称居家社区养老服务，是指以家庭为基础，以社区（村）为依托，由政府提供的基本公共服务、企业事业单位和社会组织提供的专业化服务、基层群众性自治组织和志愿者提供的公益服务组成，满足老年人需求的养老服务。
居家社区养老服务主要包括下列内容：
（一）日间照护、居家照护、居住托养等照护服务；
（二）堂食、送餐等助餐服务；
（三）居家护理、健康管理、医疗康复、安宁疗护等健康护理服务；
（四）关怀访视、心理咨询、情绪疏导等精神慰藉服务；
（五）安全防护、急救援助等安全保障服务；
（六）教育培训、文化娱乐、体育健身、休闲养生等精神文化服务；
（七）法律咨询与法律援助、康复辅助器具租赁、养老顾问、委托代办等个性化服务；
（八）其他适合老年人的服务。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内的居家社区养老服务及其发展促进、监督管理活动，适用本条例。」
-/
def domain_0f3e22b9d0dd_2 : Domain := ⟨"河南省", "安阳市", "的居家社区养老服务及其发展促进、监督管理活动", false⟩
def check_0f3e22b9d0dd_2 := route domain_0f3e22b9d0dd_2
theorem rule_0f3e22b9d0dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f3e22b9d0dd_2 p c fact other = .included ↔ territory domain_0f3e22b9d0dd_2 p c ∧
    fact domain_0f3e22b9d0dd_2.subject = .yes ∧ (domain_0f3e22b9d0dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f3e22b9d0dd_2 p c fact other
example : check_0f3e22b9d0dd_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_0f3e22b9d0dd_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f3e22b9d0dd_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文
第二条　本市行政区域内文明行为的规范和管理及其相关促进工作，适用本条例。
地域和事项 · 「本市行政区域内文明行为的规范和管理及其相关促进工作，适用本条例。」
-/
def domain_72fe52c6eb0c_2 : Domain := ⟨"河南省", "安阳市", "文明行为的规范和管理及其相关促进工作", false⟩
def check_72fe52c6eb0c_2 := route domain_72fe52c6eb0c_2
theorem rule_72fe52c6eb0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72fe52c6eb0c_2 p c fact other = .included ↔ territory domain_72fe52c6eb0c_2 p c ∧
    fact domain_72fe52c6eb0c_2.subject = .yes ∧ (domain_72fe52c6eb0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72fe52c6eb0c_2 p c fact other
example : check_72fe52c6eb0c_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_72fe52c6eb0c_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72fe52c6eb0c_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文
第二条　本市行政区域内海绵城市规划建设、运行维护、监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内海绵城市规划建设、运行维护、监督管理等活动，适用本条例。」
-/
def domain_91f45789c93e_2 : Domain := ⟨"河南省", "安阳市", "海绵城市规划建设、运行维护、监督管理等活动", false⟩
def check_91f45789c93e_2 := route domain_91f45789c93e_2
theorem rule_91f45789c93e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91f45789c93e_2 p c fact other = .included ↔ territory domain_91f45789c93e_2 p c ∧
    fact domain_91f45789c93e_2.subject = .yes ∧ (domain_91f45789c93e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91f45789c93e_2 p c fact other
example : check_91f45789c93e_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_91f45789c93e_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91f45789c93e_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第二条　本市行政区域内燃气规划建设、经营服务、使用和安全管理等活动，适用本条例。
本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气、人工煤气等。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内燃气规划建设、经营服务、使用和安全管理等活动，适用本条例。」
-/
def domain_d80167cab51c_2 : Domain := ⟨"河南省", "安阳市", "燃气规划建设、经营服务、使用和安全管理等活动", false⟩
def check_d80167cab51c_2 := route domain_d80167cab51c_2
theorem rule_d80167cab51c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d80167cab51c_2 p c fact other = .included ↔ territory domain_d80167cab51c_2 p c ∧
    fact domain_d80167cab51c_2.subject = .yes ∧ (domain_d80167cab51c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d80167cab51c_2 p c fact other
example : check_d80167cab51c_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_d80167cab51c_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d80167cab51c_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第十三条　燃气经营者应当遵守下列规定：
（一）制定安全用气操作规程，建立健全安全生产管理及规范用气服务等制度；
（二）定期对供气范围内的燃气设施进行巡查、检测、维修和维护，确保燃气设施的安全运行；
（三）与燃气用户签订供用气合同，建立健全燃气用户档案；
（四）供应的燃气符合国家质量标准，并向社会公布气质报告；
（五）在服务营业场所公布业务流程、服务项目、收费标准、服务热线、抢险维修电话和投诉电话等内容；
（六）接到用户泄漏报告后，立即到现场进行抢修；
（七）法律、法规规定的其他情形。
分项义务 · 「燃气经营者应当遵守下列规定：」
-/
def check_d80167cab51c_13 := review .obligation 7
theorem rule_d80167cab51c_13 (xs : List Item) :
    check_d80167cab51c_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d80167cab51c_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d80167cab51c_13 (List.replicate 7 .yes) = .clear := by decide
example : check_d80167cab51c_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_d80167cab51c_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第十四条　管道燃气经营者除遵守本条例第十三条规定外，还应当遵守下列规定：
（一）建立并及时更新地下燃气管网地理信息系统，同时向住房城乡建设部门报送燃气管网现状资料；
（二）公布管道燃气报装、改装条件，不得拒绝报装、改装申请；
（三）按照物价部门批准或者备案的服务项目和标准收取费用；
（四）法律、法规规定的其他情形。
分项义务 · 「管道燃气经营者除遵守本条例第十三条规定外，还应当遵守下列规定：」
-/
def check_d80167cab51c_14 := review .obligation 4
theorem rule_d80167cab51c_14 (xs : List Item) :
    check_d80167cab51c_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d80167cab51c_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d80167cab51c_14 (List.replicate 4 .yes) = .clear := by decide
example : check_d80167cab51c_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_d80167cab51c_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第十五条　瓶装燃气经营者除遵守本条例第十三条规定外，还应当遵守下列规定：
（一）实名销售，建立完备的用户服务信息和销售台账；
（二）建立瓶装燃气信息管理系统，对气瓶充装、储存、运输、销售、检验、报废等实施全过程跟踪追溯；
（三）配备与经营规模相适应的送气服务人员和车辆，对餐饮场所燃气用户实行统一送气服务；
（四）对燃气用户送气时，免费对用气场所、燃气燃烧器具、连接管进行安全检查；
（五）不得向未安装防泄漏、自闭功能角阀的气瓶以及非自有气瓶充装燃气；
（六）不得向餐饮场所供应气液两相瓶装燃气；
（七）法律、法规规定的其他情形。
分项义务 · 「瓶装燃气经营者除遵守本条例第十三条规定外，还应当遵守下列规定：」
-/
def check_d80167cab51c_15 := review .obligation 7
theorem rule_d80167cab51c_15 (xs : List Item) :
    check_d80167cab51c_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d80167cab51c_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d80167cab51c_15 (List.replicate 7 .yes) = .clear := by decide
example : check_d80167cab51c_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_d80167cab51c_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第十六条　车用燃气经营者除遵守本条例第十三条规定外，还应当遵守下列规定：
（一）不得向未经登记或者与登记证不一致的车用气瓶充装燃气；
（二）不得向车用气瓶以外的其他气瓶或者装置充装燃气；
（三）不得向超期未检验、检验不合格，或者超过设计使用年限的车用气瓶充装燃气；
（四）法律、法规规定的其他情形。
分项义务 · 「车用燃气经营者除遵守本条例第十三条规定外，还应当遵守下列规定：」
-/
def check_d80167cab51c_16 := review .obligation 4
theorem rule_d80167cab51c_16 (xs : List Item) :
    check_d80167cab51c_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d80167cab51c_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d80167cab51c_16 (List.replicate 4 .yes) = .clear := by decide
example : check_d80167cab51c_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_d80167cab51c_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第十七条　燃气燃烧器具安装、维修经营企业应当遵守下列规定：
（一）不得安装不符合国家标准的燃气燃烧器具和配件；
（二）不得维修使用年限已届满的燃气燃烧器具；
（三）法律、法规规定的其他情形。
分项义务 · 「燃气燃烧器具安装、维修经营企业应当遵守下列规定：」
-/
def check_d80167cab51c_17 := review .obligation 3
theorem rule_d80167cab51c_17 (xs : List Item) :
    check_d80167cab51c_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d80167cab51c_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d80167cab51c_17 (List.replicate 3 .yes) = .clear := by decide
example : check_d80167cab51c_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_d80167cab51c_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第十八条　燃气用户应当遵守下列规定：
（一）购买和使用符合国家安全标准的燃气燃烧器具和气瓶，及时更换国家明令淘汰或者使用年限已届满的燃气燃烧器具、连接管等；
（二）燃气安全保护装置、计量装置不能正常运行时及时报修；
（三）配合燃气经营者对燃气设施进行入户安全检查、维护；
（四）法律、法规规定的其他情形。
分项义务 · 「燃气用户应当遵守下列规定：」
-/
def check_d80167cab51c_18 := review .obligation 4
theorem rule_d80167cab51c_18 (xs : List Item) :
    check_d80167cab51c_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d80167cab51c_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d80167cab51c_18 (List.replicate 4 .yes) = .clear := by decide
example : check_d80167cab51c_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_d80167cab51c_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第十九条　餐饮场所燃气用户，除遵守本条例第十八条的规定外，还应当遵守下列规定：
（一）建立健全安全管理制度，严格执行安全用气操作规程；
（二）配备安全操作人员，定期开展燃气安全知识和操作技能培训，对燃气设施定期进行检查并做好记录；
（三）安装燃气泄漏报警装置和自动切断装置，并保障其正常使用；
（四）不得使用压缩天然气和气液两相瓶装燃气。
鼓励餐饮场所使用管道燃气。
大型商业综合体内的餐饮场所不得使用瓶装燃气。
分项义务 · 「餐饮场所燃气用户，除遵守本条例第十八条的规定外，还应当遵守下列规定：」
-/
def check_d80167cab51c_19 := review .obligation 4
theorem rule_d80167cab51c_19 (xs : List Item) :
    check_d80167cab51c_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d80167cab51c_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d80167cab51c_19 (List.replicate 4 .yes) = .clear := by decide
example : check_d80167cab51c_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_d80167cab51c_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第二十条　燃气用户以及相关单位或者个人不得实施下列行为：
（一）从事危害室内燃气设施安全的装饰、装修活动；
（二）擅自安装、改装、移动、拆除室内管道燃气设施和燃气计量装置；
（三）将管道燃气设施砌入墙体或者遮盖、隐蔽管道燃气设施；
（四）初装、改装管道燃气自行开通点火；
（五）在安装管道燃气设施的房间存放易燃、易爆物品；
（六）加热、摔砸、倒卧、曝晒气瓶或者拆修气瓶阀件、改换气瓶检验标志和漆色；
（七）倾倒气瓶残液，用贮罐、槽车直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（八）使用明火检查燃气泄漏；
（九）法律、法规禁止的其他情形。
分项禁止 · 「燃气用户以及相关单位或者个人不得实施下列行为：」
-/
def check_d80167cab51c_20 := review .prohibition 9
theorem rule_d80167cab51c_20 (xs : List Item) :
    check_d80167cab51c_20 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_d80167cab51c_20 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_d80167cab51c_20 (List.replicate 9 .no) = .clear := by decide
example : check_d80167cab51c_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_d80167cab51c_20 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文
第二条　本市行政区域内的社会治理及其监督活动，适用本条例。
本条例所称的社会治理，是指运用法治、德治、自治、智治等方式开展的社会治安防控、公共安全保障、矛盾纠纷化解等活动。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内的社会治理及其监督活动，适用本条例。」
-/
def domain_04113739a785_2 : Domain := ⟨"河南省", "安阳市", "的社会治理及其监督活动", false⟩
def check_04113739a785_2 := route domain_04113739a785_2
theorem rule_04113739a785_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04113739a785_2 p c fact other = .included ↔ territory domain_04113739a785_2 p c ∧
    fact domain_04113739a785_2.subject = .yes ∧ (domain_04113739a785_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04113739a785_2 p c fact other
example : check_04113739a785_2 "河南省" "安阳市" (fun _ => .yes) .no = .included := by decide
example : check_04113739a785_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04113739a785_2 "河南省" "安阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第十三条　餐厨垃圾产生者应当遵守下列规定：
（一）在经营场所适当位置放置餐厨垃圾收集容器，并保持容器完好、密闭、整洁，不得影响食品卫生安全和市容环境卫生；
（二）按照城市生活垃圾分类要求，使用收集容器存放餐厨垃圾，不得混入餐具、废纸等其他垃圾；
（三）与餐厨垃圾收集、运输者签订收集运输协议，约定餐厨垃圾的收集地点、时间、频次等内容；
（四）及时将餐厨垃圾交由取得服务许可的餐厨垃圾收集、运输者；
（五）建立餐厨垃圾产生台账，真实、完整、详细记录种类、数量、去向等信息；
（六）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾产生者应当遵守下列规定：」
-/
def check_e2ec6d5a174b_13 := review .obligation 6
theorem rule_e2ec6d5a174b_13 (xs : List Item) :
    check_e2ec6d5a174b_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e2ec6d5a174b_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e2ec6d5a174b_13 (List.replicate 6 .yes) = .clear := by decide
example : check_e2ec6d5a174b_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_e2ec6d5a174b_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第十四条　餐厨垃圾收集、运输者应当遵守下列规定：
（一）与餐厨垃圾产生者、处理者签订收集运输服务协议；
（二）按照环境卫生作业标准和规范以及收集运输服务协议约定的地点、时间和频次收运餐厨垃圾；
（三）使用具有统一标识的专用收集运输车辆，安装行驶、装卸记录仪和监控设备；
（四）保持收集运输车辆整洁，实行密闭运输，防止滴漏和遗撒；
（五）及时将餐厨垃圾交由取得服务许可的餐厨垃圾处理者；
（六）制定餐厨垃圾的收集、运输活动突发事件的应急预案，并报市、县（市）、区城市管理部门备案；
（七）建立餐厨垃圾收集、运输台账，每月向城市管理部门报送餐厨垃圾的来源、种类、数量、去向等资料；
（八）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾收集、运输者应当遵守下列规定：」
-/
def check_e2ec6d5a174b_14 := review .obligation 8
theorem rule_e2ec6d5a174b_14 (xs : List Item) :
    check_e2ec6d5a174b_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e2ec6d5a174b_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e2ec6d5a174b_14 (List.replicate 8 .yes) = .clear := by decide
example : check_e2ec6d5a174b_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_e2ec6d5a174b_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第十五条　餐厨垃圾处理者应当遵守下列规定：
（一）按照有关规定和运营合同接收餐厨垃圾；
（二）严格按照有关规定和技术标准，对餐厨垃圾开展合理利用和无害化处理；
（三）按照国家有关规定配备污染物治理设施并保持其正常运行，及时处理废气、废水、废渣等排放物，达标排放防止二次污染；
（四）按照规定安装使用监测设备，实时监测污染物的排放情况，并与所在地生态环境主管部门的监控设备联网；
（五）建立完整的餐厨垃圾接收台账、处理台账和餐厨垃圾资源化产品销售台账，报所在地市、县（市）城市管理部门备案；
（六）制定餐厨垃圾处理活动突发事件的应急预案，并报市、县（市）城市管理部门备案；
（七）发现收到的餐厨垃圾数量变动幅度较大时，及时报城市管理部门；
（八）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾处理者应当遵守下列规定：」
-/
def check_e2ec6d5a174b_15 := review .obligation 8
theorem rule_e2ec6d5a174b_15 (xs : List Item) :
    check_e2ec6d5a174b_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e2ec6d5a174b_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e2ec6d5a174b_15 (List.replicate 8 .yes) = .clear := by decide
example : check_e2ec6d5a174b_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_e2ec6d5a174b_15 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
