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

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文
第五条　市人民政府文物行政主管部门负责对城墙保护工作进行监管和指导,履行下列职责：
（一）申报、组织实施城墙保护工程项目；
（二）监测城墙安全，制定实施城墙安全事故应急预案；
（三）为城墙保护管理机构提供专业指导；
（四）搜集、整理与城墙有关的实物资料并分类保护，设立城墙保护标志；
（五）建立专家咨询机制，开展城墙历史文化保护研究和交流；
（六）法律、法规规定的其他职责。
分项义务 · 「市人民政府文物行政主管部门负责对城墙保护工作进行监管和指导,履行下列职责：」
-/
def check_7613adcc27f1_5 := review .obligation 6
theorem rule_7613adcc27f1_5 (xs : List Item) :
    check_7613adcc27f1_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7613adcc27f1_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7613adcc27f1_5 (List.replicate 6 .yes) = .clear := by decide
example : check_7613adcc27f1_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_7613adcc27f1_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文
第十一条　护城河内禁止下列行为：
（一）填河造地，设置排污口；
（二）洗涤、排放污水、倾倒垃圾；
（三）擅自种植、养殖、捕鱼；
（四）使用汽油、柴油等为燃料的船舶开展水上活动；
（五）其他破坏护城河环境的行为。
市人民政府应当加强护城河环境综合治理，适时开展河道清淤，推进护城河贯通，改善护城河景观。
分项禁止 · 「护城河内禁止下列行为：」
-/
def check_7613adcc27f1_11 := review .prohibition 5
theorem rule_7613adcc27f1_11 (xs : List Item) :
    check_7613adcc27f1_11 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_7613adcc27f1_11 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_7613adcc27f1_11 (List.replicate 5 .no) = .clear := by decide
example : check_7613adcc27f1_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_7613adcc27f1_11 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文
第七条　县（市、区）人民政府、开发区管委会负责本行政区域内的农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，具体履行下列职责：
（一）确定本地农村生活垃圾治理的主管部门，明确相关部门职责；
（二）按照标准落实农村生活垃圾治理财政经费；
（三）制定本地农村生活垃圾治理专项计划；
（四）统筹规划建设乡镇（街道）生活垃圾中转站和县级生活垃圾处置设施，为村级生活垃圾收集、分类设施建设提供技术和专业支持；
（五）合理安排收购网点，支持、引导市场主体参与废塑料、废玻璃、废织物等低附加值可回收垃圾的回收利用；
（六）建立农村生活垃圾治理综合考核制度，并纳入对各职能部门、乡镇人民政府和街道办事处的绩效考评体系；
（七）法律、法规规定的其他事项。
分项义务 · 「县（市、区）人民政府、开发区管委会负责本行政区域内的农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，具体履行下列职责：」
-/
def check_3b262f58a21a_7 := review .obligation 7
theorem rule_3b262f58a21a_7 (xs : List Item) :
    check_3b262f58a21a_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3b262f58a21a_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3b262f58a21a_7 (List.replicate 7 .yes) = .clear := by decide
example : check_3b262f58a21a_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_3b262f58a21a_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文
第八条　乡镇人民政府、街道办事处组织实施本辖区的农村生活垃圾治理工作，具体履行下列职责：
（一）制定农村生活垃圾治理工作方案；
（二）协助推进生活垃圾中转站建设；
（三）负责组织农村生活垃圾的转运，保证生活垃圾中转站的正常运行；
（四）督促、指导、考评村（居）民委员会的生活垃圾治理工作；
（五）法律、法规规定的其他事项。
分项义务 · 「乡镇人民政府、街道办事处组织实施本辖区的农村生活垃圾治理工作，具体履行下列职责：」
-/
def check_3b262f58a21a_8 := review .obligation 5
theorem rule_3b262f58a21a_8 (xs : List Item) :
    check_3b262f58a21a_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b262f58a21a_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b262f58a21a_8 (List.replicate 5 .yes) = .clear := by decide
example : check_3b262f58a21a_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b262f58a21a_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文
第九条　村（居）民委员会组织开展本村（社区）生活垃圾的清扫、分类、收集工作，具体履行下列职责：
（一）通过村（居）民会议或者村（居）民代表会议，将生活垃圾治理纳入村规民约，宣传引导村（居）民、驻村单位与个人自觉开展垃圾分类，积极参与生活垃圾治理；
（二）建立生活垃圾分类管理制度，制定生活垃圾分类减量计划；
（三）组建保洁员队伍，落实生活垃圾分类收集责任；
（四）配备生活垃圾清扫、收集、运输设备和工具，建设生活垃圾收集转运房（点）、分类暂存场所和有机垃圾集中堆肥点；
（五）定期组织开展环境卫生整治，保持村容整洁卫生；
（六）指导、监督村（居）民、驻村单位与个人分类投放生活垃圾，对不符合规定的投放行为予以劝阻；
（七）法律、法规规定的其他事项。
实施农村生活垃圾治理市场化运作的区域，村（居）民委员会可以根据实际确定有关市场主体承担村（社区）生活垃圾治理相关职责。
分项义务 · 「村（居）民委员会组织开展本村（社区）生活垃圾的清扫、分类、收集工作，具体履行下列职责：」
-/
def check_3b262f58a21a_9 := review .obligation 7
theorem rule_3b262f58a21a_9 (xs : List Item) :
    check_3b262f58a21a_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3b262f58a21a_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3b262f58a21a_9 (List.replicate 7 .yes) = .clear := by decide
example : check_3b262f58a21a_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_3b262f58a21a_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文
第十七条　农村生活垃圾的运输主体应当遵守下列规定：
（一）定期清运农村生活垃圾；
（二）对已经分类的生活垃圾分装运输，不得混装混运；
（三）采取密闭等措施防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（四）及时清理作业场地，保持生活垃圾中转站、生活垃圾收集转运房（点）和周边环境干净整洁；
（五）法律、法规的其他规定。
分项义务 · 「农村生活垃圾的运输主体应当遵守下列规定：」
-/
def check_3b262f58a21a_17 := review .obligation 5
theorem rule_3b262f58a21a_17 (xs : List Item) :
    check_3b262f58a21a_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3b262f58a21a_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3b262f58a21a_17 (List.replicate 5 .yes) = .clear := by decide
example : check_3b262f58a21a_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_3b262f58a21a_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第二十九条　纳入建筑垃圾运输企业管理名录的企业，应当符合下列条件：
（一）有合法的道路运输经营许可证、车辆行驶证；
（二）有健全的运输车辆营运管理制度；
（三）有符合规定数量、标准的运输车辆和配套工程机械；
（四）运输车辆厢体密闭、配备可与建筑垃圾处置监管平台相连接的定位跟踪装置；
（五）有相应的车辆停放场地和车辆清洗设备；
（六）法律、法规规定的其他条件。
纳入管理名录的建筑垃圾运输企业或者其运输车辆信息发生变化的，应当及时向所在县（市、区）、开发区管委会城市管理部门申请变更。
纳入管理名录的建筑垃圾运输企业实行记分管理和退出机制。
具体办法由市城市管理部门另行制定。
分项义务 · 「纳入建筑垃圾运输企业管理名录的企业，应当符合下列条件：」
-/
def check_98cb4917326c_29 := review .obligation 6
theorem rule_98cb4917326c_29 (xs : List Item) :
    check_98cb4917326c_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_98cb4917326c_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_98cb4917326c_29 (List.replicate 6 .yes) = .clear := by decide
example : check_98cb4917326c_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_98cb4917326c_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第三十条　运输企业在运输建筑垃圾过程中应当遵守下列规定：
（一）密闭运输，不得冒载或者沿途泄漏、遗撒；
（二）保持车体整洁，不得带泥上路；
（三）车辆安装放大反光号牌，并在车体显著位置喷涂企业名称标识；
（四）按照规定的时间、路线行驶；
（五）将建筑垃圾运送至符合规定的消纳、综合利用场所；
（六）法律、法规规定的其他要求。
分项义务 · 「运输企业在运输建筑垃圾过程中应当遵守下列规定：」
-/
def check_98cb4917326c_30 := review .obligation 6
theorem rule_98cb4917326c_30 (xs : List Item) :
    check_98cb4917326c_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_98cb4917326c_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_98cb4917326c_30 (List.replicate 6 .yes) = .clear := by decide
example : check_98cb4917326c_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_98cb4917326c_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文
第三十一条　建筑垃圾消纳场所运营单位应当遵守下列规定：
（一）不得擅自关闭建筑垃圾消纳场或者拒绝消纳建筑垃圾；
（二）按照规定受纳建筑垃圾，不得受纳生活垃圾、工业垃圾和其他有毒有害垃圾；
（三）采取必要的降尘、降噪、覆盖、绿化等措施，防止污染周边环境；
（四）保证相关设备、设施装置完好并正常使用；
（五）记录进入场内的建筑垃圾运输车辆、消纳建筑垃圾数量等信息，并定期向城市管理部门报告；
（六）保持作业场地清洁卫生，确保离场车辆清洁；
（七）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾消纳场所运营单位应当遵守下列规定：」
-/
def check_98cb4917326c_31 := review .obligation 7
theorem rule_98cb4917326c_31 (xs : List Item) :
    check_98cb4917326c_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_98cb4917326c_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_98cb4917326c_31 (List.replicate 7 .yes) = .clear := by decide
example : check_98cb4917326c_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_98cb4917326c_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第七条　市、县（市、区）人民政府及开发区管委会城市管理部门是本辖区生活垃圾治理的主管部门，履行下列职责：
（一）每五年编制生活垃圾治理规划，拟定生活垃圾治理实施目标；
（二）制定生活垃圾分类管理实施方案、年度试点计划及相关配套制度，并向社会公示；
（三）依法对违反生活垃圾管理规范的行为进行处罚；
（四）建立生活垃圾管理信息平台，定期公布相关信息；
（五）建立生活垃圾清扫、收集、运输、处理服务企业的信用评价机制，加强监管；
（六）制定生活垃圾收运处置应急预案，建立生活垃圾应急处理机制；
（七）对生活垃圾治理工作进行指导、考核和监督；
（八）法律、法规规定的其他事项。
分项义务 · 「市、县（市、区）人民政府及开发区管委会城市管理部门是本辖区生活垃圾治理的主管部门，履行下列职责：」
-/
def check_c79171b821f6_7 := review .obligation 8
theorem rule_c79171b821f6_7 (xs : List Item) :
    check_c79171b821f6_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c79171b821f6_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c79171b821f6_7 (List.replicate 8 .yes) = .clear := by decide
example : check_c79171b821f6_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_c79171b821f6_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第八条　市、县（市、区）人民政府及开发区管委会相关部门主要履行下列职责：
（一）财政部门负责落实生活垃圾治理经费保障，并纳入财政预算；
（二）生态环境部门负责设置有害垃圾集中贮存场所，并对有害垃圾贮存、运输、处理过程中的污染防治进行监督管理；
（三）住房和城市更新部门负责督促物业服务企业开展生活垃圾分类减量工作，并纳入物业服务企业的信用管理体系；
（四）商务部门负责编制可回收物目录和回收网点布局规划，并会同城市管理部门加强再生资源回收体系和生活垃圾分类收运体系的衔接；
（五）供销部门负责建设和运营与生活垃圾分类收运设施相配套的可回收物分拣中转站和分拣中心，建立可回收物回收利用信息平台，向社会公众提供预约回收服务以及可回收物目录、交易价格、回收方式等信息。
发展改革、教育、公安、自然资源和城乡建设、交通运输、卫生健康、文化和旅游等部门在各自职责范围内，做好生活垃圾治理的相关工作。
分项义务 · 「市、县（市、区）人民政府及开发区管委会相关部门主要履行下列职责：」
-/
def check_c79171b821f6_8 := review .obligation 5
theorem rule_c79171b821f6_8 (xs : List Item) :
    check_c79171b821f6_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c79171b821f6_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c79171b821f6_8 (List.replicate 5 .yes) = .clear := by decide
example : check_c79171b821f6_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_c79171b821f6_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第十七条　管理责任人应当履行下列职责：
（一）建立生活垃圾日常管理制度；
（二）按照规定设置生活垃圾分类收集容器，并保持生活垃圾分类收集容器齐全、完好、整洁；
（三）宣传、指导、监督生活垃圾分类投放，对不符合规定的投放行为予以劝阻；
（四）组建保洁队伍，落实管理区域保洁责任；
（五）将生活垃圾分类交由符合规定的生活垃圾收集运输单位；
（六）法律、法规规定的其他事项。
分项义务 · 「管理责任人应当履行下列职责：」
-/
def check_c79171b821f6_17 := review .obligation 6
theorem rule_c79171b821f6_17 (xs : List Item) :
    check_c79171b821f6_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c79171b821f6_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c79171b821f6_17 (List.replicate 6 .yes) = .clear := by decide
example : check_c79171b821f6_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_c79171b821f6_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第二十二条　从事生活垃圾收集、运输的单位应当遵守下列规定：
（一）按照规定要求配备分类收集、运输车辆和作业人员；
（二）按照服务区域内生活垃圾的类别、数量、作业时间等要求，及时将生活垃圾收集、运输至规定场所；
（三）运输车辆应当密闭、防渗漏，不得在运输过程中丢弃、遗撒生活垃圾或者滴漏污水；
（四）实行生活垃圾分类管理的区域，运输车辆应当清晰标示所运生活垃圾的类别标识，不得将已经分类投放的生活垃圾混合收运；
（五）运输车辆应当安装定位和监控系统并保持正常运行；
（六）及时清理作业场地，保持生活垃圾收集、转运设施和周边环境干净整洁；
（七）建立生活垃圾分类收集、运输管理台账，定期向所在地县（市、区）及开发区管委会城市管理部门报告；
（八）法律、法规规定的其他事项。
分项义务 · 「从事生活垃圾收集、运输的单位应当遵守下列规定：」
-/
def check_c79171b821f6_22 := review .obligation 8
theorem rule_c79171b821f6_22 (xs : List Item) :
    check_c79171b821f6_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c79171b821f6_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c79171b821f6_22 (List.replicate 8 .yes) = .clear := by decide
example : check_c79171b821f6_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_c79171b821f6_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文
第二十三条　从事生活垃圾处理的单位应当遵守下列规定：
（一）按照规定配置处理设施以及合格的管理人员和操作人员；
（二）建立生活垃圾处理台账，记录每日生活垃圾的来源、种类、数量、运输单位等相关信息，并按照规定报送相关数据等；
（三）配备污染物治理设施并保持其正常运行，按照规定及时处置生活垃圾处理过程中产生的废水、废气、废渣、噪声等，防止对周边环境造成污染；
（四）按照国家规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时向社会公开；监测设备应当与生态环境部门的监控设备联网；
（五）制定应急预案，应对设施故障、事故等突发事件；
（六）未经批准不得擅自停业、歇业，确需停业、歇业的，应当依法提请市、县（市）城市管理部门核准；
（七）生活垃圾填埋场停止使用的，应当按照相关技术规范和环保标准实施封场；
（八）法律、法规规定的其他事项。
分项义务 · 「从事生活垃圾处理的单位应当遵守下列规定：」
-/
def check_c79171b821f6_23 := review .obligation 8
theorem rule_c79171b821f6_23 (xs : List Item) :
    check_c79171b821f6_23 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c79171b821f6_23 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c79171b821f6_23 (List.replicate 8 .yes) = .clear := by decide
example : check_c79171b821f6_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_c79171b821f6_23 (List.replicate 7 .no) = .wrongCount := by decide

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_67eb48eeb82e_2 : Domain := ⟨"湖北省", "襄阳市", "文明行为促进工作", false⟩
def check_67eb48eeb82e_2 := route domain_67eb48eeb82e_2
theorem rule_67eb48eeb82e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67eb48eeb82e_2 p c fact other = .included ↔ territory domain_67eb48eeb82e_2 p c ∧
    fact domain_67eb48eeb82e_2.subject = .yes ∧ (domain_67eb48eeb82e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67eb48eeb82e_2 p c fact other
example : check_67eb48eeb82e_2 "湖北省" "襄阳市" (fun _ => .yes) .no = .included := by decide
example : check_67eb48eeb82e_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67eb48eeb82e_2 "湖北省" "襄阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第二条　本条例适用于本市行政区域内汉江流域（以下简称汉江流域）地表水体、地下水体的水污染防治和水生态保护。
地域和事项 · 「本条例适用于本市行政区域内汉江流域（以下简称汉江流域）地表水体、地下水体的水污染防治和水生态保护。」
-/
def domain_2abe3c5e78cf_2 : Domain := ⟨"湖北省", "襄阳市", "汉江流域（以下简称汉江流域）地表水体、地下水体的水污染防治和水生态保护", false⟩
def check_2abe3c5e78cf_2 := route domain_2abe3c5e78cf_2
theorem rule_2abe3c5e78cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2abe3c5e78cf_2 p c fact other = .included ↔ territory domain_2abe3c5e78cf_2 p c ∧
    fact domain_2abe3c5e78cf_2.subject = .yes ∧ (domain_2abe3c5e78cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2abe3c5e78cf_2 p c fact other
example : check_2abe3c5e78cf_2 "湖北省" "襄阳市" (fun _ => .yes) .no = .included := by decide
example : check_2abe3c5e78cf_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2abe3c5e78cf_2 "湖北省" "襄阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文
第八条　市、县（市、区）人民政府有关部门在汉江流域水环境保护工作中，主要履行下列职责：
（一）水行政（水产）主管部门负责会同环境保护等部门编制流域内水资源保护规划、水功能区划、渔业水域发展规划，监测水功能区水质状况，监管河道采砂、淘金，监督水产养殖活动的污染防治；
（二）农业主管部门依法管理农药、化肥等农业投入品的使用，指导、监督畜禽养殖的水污染防治，防治农业面源污染；
（三）城乡建设主管部门负责城镇污水集中处理设施及配套管网建设和运营管理，治理城市黑臭水体，组织推进港口、码头及农村生活污水、垃圾收集处理体系建设；
（四）林业主管部门负责湿地、汉江防护林、水源涵养林、岸线保护生态隔离带的建设和管理；
（五）城市管理主管部门负责查处向城区堤内岸坡倾倒工业废物、建筑垃圾、生活垃圾等废弃物以及在城区岸边洗涤、洗车、洗浴等可能污染水体的行为；
（六）交通主管部门负责监管船舶、趸船、港口、码头的水污染防治和航运污染事故的防范及应急处置，查处水上非法营运的船舶、趸船；
（七）卫生主管部门负责对饮用水安全卫生的监管，参与饮用水水源保护区的划定、饮用水水源污染突发事故预防及应急处置，监督医疗机构污水、废弃物的处置；
（八）国土资源主管部门负责勘探、采矿、开采地下水等过程中的水污染防治监督管理。
市、县（市、区）人民政府应当根据实际需要，指定相关部门对汉江流域重要水域有碍水生态保护的漂浮物进行定期清理。
分项义务 · 「市、县（市、区）人民政府有关部门在汉江流域水环境保护工作中，主要履行下列职责：」
-/
def check_2abe3c5e78cf_8 := review .obligation 8
theorem rule_2abe3c5e78cf_8 (xs : List Item) :
    check_2abe3c5e78cf_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2abe3c5e78cf_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2abe3c5e78cf_8 (List.replicate 8 .yes) = .clear := by decide
example : check_2abe3c5e78cf_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_2abe3c5e78cf_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文
第二条　本条例适用于本市行政区域内海绵城市的规划建设、运行维护及其监督管理活动。
本条例所称海绵城市，是指通过加强城市规划建设管理，综合采用渗、滞、蓄、净、用、排等技术措施，保护和利用城市自然山体、河湖湿地、耕地、林地、草地等生态空间，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划建设、运行维护及其监督管理活动。」
-/
def domain_bc82e1c760da_2 : Domain := ⟨"湖北省", "襄阳市", "海绵城市的规划建设、运行维护及其监督管理活动", false⟩
def check_bc82e1c760da_2 := route domain_bc82e1c760da_2
theorem rule_bc82e1c760da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc82e1c760da_2 p c fact other = .included ↔ territory domain_bc82e1c760da_2 p c ∧
    fact domain_bc82e1c760da_2.subject = .yes ∧ (domain_bc82e1c760da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc82e1c760da_2 p c fact other
example : check_bc82e1c760da_2 "湖北省" "襄阳市" (fun _ => .yes) .no = .included := by decide
example : check_bc82e1c760da_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc82e1c760da_2 "湖北省" "襄阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文
第二条　本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
地域和事项 · 「本市行政区域内电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动，适用本条例。」
-/
def domain_21b60e3b6c96_2 : Domain := ⟨"湖北省", "襄阳市", "电动自行车的生产、销售、登记、通行、停放、充电及相关管理活动", false⟩
def check_21b60e3b6c96_2 := route domain_21b60e3b6c96_2
theorem rule_21b60e3b6c96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_21b60e3b6c96_2 p c fact other = .included ↔ territory domain_21b60e3b6c96_2 p c ∧
    fact domain_21b60e3b6c96_2.subject = .yes ∧ (domain_21b60e3b6c96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_21b60e3b6c96_2 p c fact other
example : check_21b60e3b6c96_2 "湖北省" "襄阳市" (fun _ => .yes) .no = .included := by decide
example : check_21b60e3b6c96_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_21b60e3b6c96_2 "湖北省" "襄阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文
第二条　本条例适用于本市行政区域内长渠遗产的规划、保护、管理、传承、利用等活动。
本条例所称长渠遗产是指列入《世界灌溉工程遗产名录》的长渠灌溉工程遗产，包括：
（一）在用类灌溉工程：以长渠渠首枢纽工程为源头，以长渠干渠、支渠、斗渠为脉络，以鲤鱼桥、胡岗、安乐堰等水库、堰塘为调蓄水源的“长藤结瓜”式水利灌溉工程；
（二）遗址类灌溉工程：已经不能发挥灌溉功能但仍然具有历史文化价值的灵溪堰、木渠古渠道、长渠水碾遗址等工程遗址；
（三）其他相关遗产：奉承宪禁碑、重修武安灵溪堰记碑、涨水碑等碑刻、题刻，张公祠、白马庙、火神庙遗址，以及长渠“分时轮灌”技术、乡规民俗、历史传说、文献资料等相关遗产。
长渠遗产中涉及文物、非物质文化遗产的，应当执行文物和非物质文化遗产等相关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内长渠遗产的规划、保护、管理、传承、利用等活动。」
-/
def domain_43be02072cd9_2 : Domain := ⟨"湖北省", "襄阳市", "长渠遗产的规划、保护、管理、传承、利用等活动", false⟩
def check_43be02072cd9_2 := route domain_43be02072cd9_2
theorem rule_43be02072cd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43be02072cd9_2 p c fact other = .included ↔ territory domain_43be02072cd9_2 p c ∧
    fact domain_43be02072cd9_2.subject = .yes ∧ (domain_43be02072cd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43be02072cd9_2 p c fact other
example : check_43be02072cd9_2 "湖北省" "襄阳市" (fun _ => .yes) .no = .included := by decide
example : check_43be02072cd9_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43be02072cd9_2 "湖北省" "襄阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文
第二条　本市行政区域内非物质文化遗产的保护及相关管理工作，适用本条例。
本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
（一）刘秀传说、三国传说、黑暗传等传统口头文学以及作为其载体的语言；
（二）襄阳花鼓戏、越调、老河口丝弦、锣鼓艺术、唢呐艺术、老河口木版年画、程河柳编、高跷花鼓、襄河道坠子等传统戏剧、音乐、美术、书法、舞蹈、曲艺和杂技；
（三）枣阳粗布制作技艺、熊银匠手工银器制作技艺、襄阳大头菜腌制技艺、七星镇痛膏制作技艺等传统技艺、医药和历法；
（四）穿天节、汉江石赏石习俗等民俗；
（五）玄门太极功夫、卧龙吴氏舞狮等传统体育和游艺；
（六）其他非物质文化遗产。
属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用《中华人民共和国文物保护法》的有关规定。
地域和事项 · 「本市行政区域内非物质文化遗产的保护及相关管理工作，适用本条例。」
-/
def domain_0211900403ca_2 : Domain := ⟨"湖北省", "襄阳市", "非物质文化遗产的保护及相关管理工作", false⟩
def check_0211900403ca_2 := route domain_0211900403ca_2
theorem rule_0211900403ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0211900403ca_2 p c fact other = .included ↔ territory domain_0211900403ca_2 p c ∧
    fact domain_0211900403ca_2.subject = .yes ∧ (domain_0211900403ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0211900403ca_2 p c fact other
example : check_0211900403ca_2 "湖北省" "襄阳市" (fun _ => .yes) .no = .included := by decide
example : check_0211900403ca_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0211900403ca_2 "湖北省" "襄阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文
第十三条　任何单位和个人都应当保护鱼梁洲生态环境，不得实施下列行为：
（一）随意倾倒、堆放、丢弃、遗撒生活垃圾等废弃物；
（二）攀折、践踏、损毁花草竹木；
（三）露天焚烧秸秆、落叶等产生烟尘污染的物质；
（四）非法猎捕、杀害野生动物，或者非法收购、运输、出售野生动物及其制品；
（五）擅自摆摊设点、兜售物品；
（六）法律法规禁止的其他行为。
分项禁止 · 「任何单位和个人都应当保护鱼梁洲生态环境，不得实施下列行为：」
-/
def check_af7edc5a3775_13 := review .prohibition 6
theorem rule_af7edc5a3775_13 (xs : List Item) :
    check_af7edc5a3775_13 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_af7edc5a3775_13 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_af7edc5a3775_13 (List.replicate 6 .no) = .clear := by decide
example : check_af7edc5a3775_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_af7edc5a3775_13 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
