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

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文
第十二条　申报柳州传统村落，应当提交下列材料：
（一）历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状；
（三）保护范围；
（四）不可移动文物、传统建筑、历史环境要素、非物质文化遗产的清单及照片；
（五）保护工作情况、保护目标和保护要求；
（六）村（居）民会议或者村民代表会议同意申报的意见。
分项义务 · 「申报柳州传统村落，应当提交下列材料：」
-/
def check_26db3c0682d0_12 := review .obligation 6
theorem rule_26db3c0682d0_12 (xs : List Item) :
    check_26db3c0682d0_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_26db3c0682d0_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_26db3c0682d0_12 (List.replicate 6 .yes) = .clear := by decide
example : check_26db3c0682d0_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_26db3c0682d0_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文
第十五条　公园广场管理机构应当履行下列职责：
（一）建立健全公园广场管理的各项制度；
（二）负责公园广场内的设备、设施、建（构）筑物和绿化景观等的维护与管理，制止破坏公园广场设施及景观的行为；
（三）负责公园广场内的安全管理、园林绿化、动植物保护、游览秩序维护；
（四）做好公园广场内的卫生保洁，使地面无明显积水、垃圾和废弃物；水体水面清洁无漂浮杂物，无异味；
（五）对公园广场内的游憩、纪念、集会、避险等活动进行管理和规范；
（六）结合公园广场的功能定位，组织或者协助有关部门开展各类宣传活动，弘扬社会主义核心价值观；
（七）引导公众、志愿者参与公园广场管理服务活动；
（八）加强日常巡查，发现有不文明和违法行为时应及时劝阻，劝阻无效的，向相关部门报告；
（九）法律法规及园林绿化主管部门规定的其他职责。
分项义务 · 「公园广场管理机构应当履行下列职责：」
-/
def check_fdcc39418e9d_15 := review .obligation 9
theorem rule_fdcc39418e9d_15 (xs : List Item) :
    check_fdcc39418e9d_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_fdcc39418e9d_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_fdcc39418e9d_15 (List.replicate 9 .yes) = .clear := by decide
example : check_fdcc39418e9d_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_fdcc39418e9d_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文
第二十九条　场内经营者应当遵守下列规定：
（一）按照市场管理的要求在指定的地点或者区域亮证亮照经营，临时销售少量农产品、农副产品的农民除外；
（二）使用合格计量器具，明码标价，诚信经营；
（三）经营需要检疫、检验的肉品，在摊档明显位置公示肉品的检疫检验合格证明；
（四）经营直接入口食品及熟食制品的，规范使用防尘、防蝇、防鼠等设施和洗涤、消毒等卫生器具，从业人员应当持有健康合格证明并按照食品安全要求规范着装；
（五）不得超出店（摊）范围、占道经营；
（六）不得擅自悬挂、张贴广告；
（七）及时清理经营所产生的垃圾、杂物、积水等；
（八）遵守合同约定和市场管理制度；
（九）法律、法规规定的其他责任。
分项义务 · 「场内经营者应当遵守下列规定：」
-/
def check_6182c57cd7c0_29 := review .obligation 9
theorem rule_6182c57cd7c0_29 (xs : List Item) :
    check_6182c57cd7c0_29 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_6182c57cd7c0_29 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_6182c57cd7c0_29 (List.replicate 9 .yes) = .clear := by decide
example : check_6182c57cd7c0_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_6182c57cd7c0_29 (List.replicate 8 .no) = .wrongCount := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文
第十八条　组织保护对象认定的主管部门负责建立列入保护名录的保护对象档案，相关单位和个人应当予以配合。保护档案应当包括下列内容：
（一）普查获取的资料；
（二）有关保护对象的文化艺术特征、历史特征、历史沿革、历史事件、名人轶事和技术资料等；
（三）使用现状和权属变化情况；
（四）保护规划；
（五）设计、测绘信息资料；
（六）修缮、维修、迁移、拆除过程中形成的文字、图纸、图片和影像等资料；
（七）其他需要保存的资料。
分项义务 · 「保护档案应当包括下列内容：」
-/
def check_9134ee6f3886_18 := review .obligation 7
theorem rule_9134ee6f3886_18 (xs : List Item) :
    check_9134ee6f3886_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9134ee6f3886_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9134ee6f3886_18 (List.replicate 7 .yes) = .clear := by decide
example : check_9134ee6f3886_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_9134ee6f3886_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文
第二条　本市行政区域内新能源汽车充电基础设施的规划建设、运营服务、发展促进等相关活动，适用本条例。
地域和事项 · 「本市行政区域内新能源汽车充电基础设施的规划建设、运营服务、发展促进等相关活动，适用本条例。」
-/
def domain_3d6189a46710_2 : Domain := ⟨"广西壮族自治区", "柳州市", "新能源汽车充电基础设施的规划建设、运营服务、发展促进等相关活动", false⟩
def check_3d6189a46710_2 := route domain_3d6189a46710_2
theorem rule_3d6189a46710_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d6189a46710_2 p c fact other = .included ↔ territory domain_3d6189a46710_2 p c ∧
    fact domain_3d6189a46710_2.subject = .yes ∧ (domain_3d6189a46710_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d6189a46710_2 p c fact other
example : check_3d6189a46710_2 "广西壮族自治区" "柳州市" (fun _ => .yes) .no = .included := by decide
example : check_3d6189a46710_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d6189a46710_2 "广西壮族自治区" "柳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文
第二十三条　有下列情形之一的，充电服务企业、公共停车场经营者或者管理者可以对机动车驾驶人实施差别化车辆停放服务收费：
（一）占用道路停车泊位以外的公共充电车位停放非新能源汽车或者不充电的新能源汽车；
（二）完成充电后未在规定时限内将新能源汽车驶离公共充电车位。
实行政府定价的，收费标准由市人民政府价格主管部门核定；实行市场调节价的，收费标准由充电服务企业、公共停车场经营者或者管理者依照公平合理的原则自主确定，并在公示后执行。
差别化车辆停放服务收费政策由市人民政府价格主管部门制定。
列举情形之一 · 「有下列情形之一的，充电服务企业、公共停车场经营者或者管理者可以对机动车驾驶人实施差别化车辆停放服务收费：」
-/
def check_3d6189a46710_23 := review .alternative 2
theorem rule_3d6189a46710_23 (xs : List Item) :
    check_3d6189a46710_23 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_3d6189a46710_23 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_3d6189a46710_23 (List.replicate 2 .no) = .clear := by decide
example : check_3d6189a46710_23 (List.replicate 2 .unknown) = .pending := by decide
example : check_3d6189a46710_23 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第六条　除依法履行法律、法规规定的职责以外，市、村寨所在地的县人民政府在村寨消防工作中还应当履行下列工作职责：
（一）加强对消防工作的领导，督促、落实消防安全责任制，协调解决消防安全重大问题；
（二）建立应急反应和处置机制，组织制定应急预案；
（三）组织开展经常性的消防宣传教育；
（四）组织开展消防安全检查和专项治理；
（五）加强公共消防基础设施建设，鼓励和推广智慧消防等信息技术在村寨消防安全领域的应用；
（六）制定村民购买家用消防器材补贴政策。
分项义务 · 「除依法履行法律、法规规定的职责以外，市、村寨所在地的县人民政府在村寨消防工作中还应当履行下列工作职责：」
-/
def check_adef084d0f67_6 := review .obligation 6
theorem rule_adef084d0f67_6 (xs : List Item) :
    check_adef084d0f67_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_adef084d0f67_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_adef084d0f67_6 (List.replicate 6 .yes) = .clear := by decide
example : check_adef084d0f67_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_adef084d0f67_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第七条　除依法履行法律、法规规定的职责以外，村寨所在地的乡镇人民政府在村寨消防工作中还应当履行下列工作职责：
（一）按照国家有关标准建立乡镇专职消防队、消防工作站；
（二）根据村寨火灾发生的规律、特点，结合农村坡会等重大活动的需要，每月组织开展不少于一次的消防安全检查；
（三）在醒目位置设置消防宣传栏或者固定宣传牌，设立防火警示标志，每季度组织不少于一次的应急疏散演练；
（四）建立并落实消防安全联防机制，组织召开联席会议，研究解决消防安全突出问题；
（五）协助开展消防安全举报、投诉的处理工作。
分项义务 · 「除依法履行法律、法规规定的职责以外，村寨所在地的乡镇人民政府在村寨消防工作中还应当履行下列工作职责：」
-/
def check_adef084d0f67_7 := review .obligation 5
theorem rule_adef084d0f67_7 (xs : List Item) :
    check_adef084d0f67_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_adef084d0f67_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_adef084d0f67_7 (List.replicate 5 .yes) = .clear := by decide
example : check_adef084d0f67_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_adef084d0f67_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第八条　除依法履行法律、法规规定的职责以外，市、村寨所在地的县消防救援机构在村寨消防工作中还应当履行下列工作职责：
（一）牵头开展消防工作，并向同级人民政府报告消防工作情况；
（二）制定监督检查计划，指导乡镇人民政府组织实施消防安全检查，并依法进行监督；
（三）开展消防法律、法规和消防安全知识的宣传教育；对消防志愿者开展消防安全知识、技能的教育培训；
（四）提供火灾风险提示、消防安全咨询、隐患整改指导等便民服务。
分项义务 · 「除依法履行法律、法规规定的职责以外，市、村寨所在地的县消防救援机构在村寨消防工作中还应当履行下列工作职责：」
-/
def check_adef084d0f67_8 := review .obligation 4
theorem rule_adef084d0f67_8 (xs : List Item) :
    check_adef084d0f67_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_adef084d0f67_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_adef084d0f67_8 (List.replicate 4 .yes) = .clear := by decide
example : check_adef084d0f67_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_adef084d0f67_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第九条　除依法履行法律、法规规定的职责以外，市、村寨所在地的县人民政府相关部门在村寨消防工作中还应当履行下列工作职责：
（一）应急管理部门依法监督、管理、指导、协调消防安全工作；
（二）市场监督管理部门负责电器产品、燃气用具、消防产品质量监督工作；
（三）教育部门应当将消防安全教育的内容纳入村寨所在地中小学校教育的范围，每学期不少于两课时，村寨所在地中小学校应当每年至少开展一次消防安全演练；
（四）发展改革、公安、住房和城乡建设、工业和信息化、财政、水利、民政、商务、文化广电和旅游等部门负责各自职责范围内的消防安全工作。
分项义务 · 「除依法履行法律、法规规定的职责以外，市、村寨所在地的县人民政府相关部门在村寨消防工作中还应当履行下列工作职责：」
-/
def check_adef084d0f67_9 := review .obligation 4
theorem rule_adef084d0f67_9 (xs : List Item) :
    check_adef084d0f67_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_adef084d0f67_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_adef084d0f67_9 (List.replicate 4 .yes) = .clear := by decide
example : check_adef084d0f67_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_adef084d0f67_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第十条　除依法履行法律、法规规定的职责以外，村寨所在地的村民委员会在村寨消防工作中还应当履行下列工作职责：
（一）建立志愿消防队，开展群众性自防自救工作；
（二）建立巡寨喊寨工作机制，配备巡寨喊寨员，发现火情立即报警；
（三）督促村民安全用火用电用油用气，协助乡镇人民政府和有关部门对志愿消防队以及村民开展灭火和逃生疏散演练，掌握初期火灾扑救和安全疏散、逃生自救的方法；
（四）督促实施村规民约有关防火安全内容；
（五）协助乡镇人民政府和有关部门开展防火安全检查，督促火灾隐患的整改，可以根据防火安全公约对消防安全检查情况和整改情况进行公布；
（六）配合落实消防安全联防机制，合力开展互助互救；
（七）建立消防档案，明确专人管理。
分项义务 · 「除依法履行法律、法规规定的职责以外，村寨所在地的村民委员会在村寨消防工作中还应当履行下列工作职责：」
-/
def check_adef084d0f67_10 := review .obligation 7
theorem rule_adef084d0f67_10 (xs : List Item) :
    check_adef084d0f67_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_adef084d0f67_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_adef084d0f67_10 (List.replicate 7 .yes) = .clear := by decide
example : check_adef084d0f67_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_adef084d0f67_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文
第十八条　村寨所在地的村民委员会建立的村寨消防档案应当包括下列内容：
（一）村寨基本情况、村寨平面图、消防通道平面图、消防水源分布图、村寨消防设施分布图等；
（二）志愿消防队、消防安全员、消防安全联防机制等信息；
（三）消防安全检查情况以及整改情况记录；
（四）防火安全公约；
（五）消防安全宣传活动记录；
（六）消防技能培训、消防安全演练记录以及消防器材、装备、设施等情况。
分项义务 · 「村寨所在地的村民委员会建立的村寨消防档案应当包括下列内容：」
-/
def check_adef084d0f67_18 := review .obligation 6
theorem rule_adef084d0f67_18 (xs : List Item) :
    check_adef084d0f67_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_adef084d0f67_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_adef084d0f67_18 (List.replicate 6 .yes) = .clear := by decide
example : check_adef084d0f67_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_adef084d0f67_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文
第十六条　有下列情形之一的，设置部门应当及时调整或者撤除道路停车泊位：
（一）道路停车泊位不符合设置条件；
（二）道路交通状况发生变化，道路停车泊位妨碍车辆、行人通行；
（三）道路需要改建、扩建及维修、养护；
（四）道路周边的其他停车场已经满足停车需求；
（五）法律法规规定的其他情形。
单位和个人认为已设置的道路停车泊位应当调整或者撤除的，可以向设置道路停车泊位的部门提出意见，相关部门收到意见后应当予以核实并依职责处理。
道路停车泊位确需调整或者撤除的，除占道抢修、发生突发性公共事件等情形需要临时调整或者撤除外，设置部门应当于调整或者撤除停车泊位五日前向社会公告。
列举情形之一 · 「有下列情形之一的，设置部门应当及时调整或者撤除道路停车泊位：」
-/
def check_892e1d1ea7c3_16 := review .alternative 5
theorem rule_892e1d1ea7c3_16 (xs : List Item) :
    check_892e1d1ea7c3_16 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_892e1d1ea7c3_16 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_892e1d1ea7c3_16 (List.replicate 5 .no) = .clear := by decide
example : check_892e1d1ea7c3_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_892e1d1ea7c3_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文
第二十八条　公共停车场和道路停车泊位的经营者应当遵守下列规定：
（一）制定并落实机动车停放、安全保障、设施维护、消防、应急处置等管理制度，确保各项设施设备齐全、运行正常，保持场内环境卫生整洁；
（二）在显著位置公示公共停车场和道路停车泊位名称、泊位数量、运营时间、收费依据、收费对象、收费范围、收费标准、期限和方式以及监督投诉电话等事项；
（三）划设明显的车位标志、停泊方向标志、车辆进出引导标志；
（四）公共停车场设置视频监控、出入口控制、车辆识别等安全技术防范系统，并保障其正常运行；
（五）实行信息化管理的，应当及时将停车泊位相关信息数据上传至全市停车信息管理平台；
（六）按照核定的标准收费；
（七）法律法规规定的其他事项。
分项义务 · 「公共停车场和道路停车泊位的经营者应当遵守下列规定：」
-/
def check_892e1d1ea7c3_28 := review .obligation 7
theorem rule_892e1d1ea7c3_28 (xs : List Item) :
    check_892e1d1ea7c3_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_892e1d1ea7c3_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_892e1d1ea7c3_28 (List.replicate 7 .yes) = .clear := by decide
example : check_892e1d1ea7c3_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_892e1d1ea7c3_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文
第二条　在本市行政区域内从事柳州螺蛳粉的原材料种植养殖、生产加工、营销流通、质量监控、品牌建设与保护、产业融合、文化传承与发展等相关活动，适用本条例。
地域和事项 · 「在本市行政区域内从事柳州螺蛳粉的原材料种植养殖、生产加工、营销流通、质量监控、品牌建设与保护、产业融合、文化传承与发展等相关活动，适用本条例。」
-/
def domain_5515cb2c5de3_2 : Domain := ⟨"广西壮族自治区", "柳州市", "从事柳州螺蛳粉的原材料种植养殖、生产加工、营销流通、质量监控、品牌建设与保护、产业融合、文化传承与发展等相关活动", false⟩
def check_5515cb2c5de3_2 := route domain_5515cb2c5de3_2
theorem rule_5515cb2c5de3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5515cb2c5de3_2 p c fact other = .included ↔ territory domain_5515cb2c5de3_2 p c ∧
    fact domain_5515cb2c5de3_2.subject = .yes ∧ (domain_5515cb2c5de3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5515cb2c5de3_2 p c fact other
example : check_5515cb2c5de3_2 "广西壮族自治区" "柳州市" (fun _ => .yes) .no = .included := by decide
example : check_5515cb2c5de3_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5515cb2c5de3_2 "广西壮族自治区" "柳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文
第一条　本市行政区域内电动车停放、充电涉及消防安全管理的活动，适用本规定。
本规定所称电动车，包括电动自行车、电动摩托车（电动两轮摩托车和电动三轮摩托车）、电动轻便摩托车（电动轻便两轮摩托车和电动轻便三轮摩托车）。
地域和事项 · 「本市行政区域内电动车停放、充电涉及消防安全管理的活动，适用本规定。」
-/
def domain_75b5ee52b50e_1 : Domain := ⟨"广西壮族自治区", "柳州市", "电动车停放、充电涉及消防安全管理的活动", false⟩
def check_75b5ee52b50e_1 := route domain_75b5ee52b50e_1
theorem rule_75b5ee52b50e_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_75b5ee52b50e_1 p c fact other = .included ↔ territory domain_75b5ee52b50e_1 p c ∧
    fact domain_75b5ee52b50e_1.subject = .yes ∧ (domain_75b5ee52b50e_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_75b5ee52b50e_1 p c fact other
example : check_75b5ee52b50e_1 "广西壮族自治区" "柳州市" (fun _ => .yes) .no = .included := by decide
example : check_75b5ee52b50e_1 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_75b5ee52b50e_1 "广西壮族自治区" "柳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文
第五十条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、县（区）人民代表大会常务委员会，可以向市人民代表大会常务委员会书面提出地方性法规解释要求。
地方性法规解释要求应当载明下列事项：
（一）地方性法规名称及需要解释的具体条款；
（二）主要争议内容及理由。
分项义务 · 「地方性法规解释要求应当载明下列事项：」
-/
def check_625dff11d637_50 := review .obligation 2
theorem rule_625dff11d637_50 (xs : List Item) :
    check_625dff11d637_50 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_625dff11d637_50 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_625dff11d637_50 (List.replicate 2 .yes) = .clear := by decide
example : check_625dff11d637_50 (List.replicate 2 .unknown) = .pending := by decide
example : check_625dff11d637_50 (List.replicate 1 .no) = .wrongCount := by decide

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文
第二条　本市行政区域内职业教育产教融合以及相关活动，适用本条例。
本条例所称职业教育产教融合，是指政府、行业、企业、职业学校协同推进，促进职业教育和产业体系两方面的要素集聚融合，培养高素质技术技能人才，服务高质量发展的活动。
地域和事项 · 「本市行政区域内职业教育产教融合以及相关活动，适用本条例。」
-/
def domain_e7f245f3fbe7_2 : Domain := ⟨"广西壮族自治区", "柳州市", "职业教育产教融合以及相关活动", false⟩
def check_e7f245f3fbe7_2 := route domain_e7f245f3fbe7_2
theorem rule_e7f245f3fbe7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7f245f3fbe7_2 p c fact other = .included ↔ territory domain_e7f245f3fbe7_2 p c ∧
    fact domain_e7f245f3fbe7_2.subject = .yes ∧ (domain_e7f245f3fbe7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7f245f3fbe7_2 p c fact other
example : check_e7f245f3fbe7_2 "广西壮族自治区" "柳州市" (fun _ => .yes) .no = .included := by decide
example : check_e7f245f3fbe7_2 "广西壮族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7f245f3fbe7_2 "广西壮族自治区" "柳州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第十一条　餐厨垃圾产生者应当遵守下列规定：
（一）将餐厨垃圾与其他城市生活垃圾分类收集投放；
（二）使用符合标准的餐厨垃圾全密闭专用收集容器，并保持容器完好、密闭、整洁；
（三）将餐厨垃圾交由取得餐厨垃圾收集、运输服务许可证的企业收集、运输；
（四）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾产生者应当遵守下列规定：」
-/
def check_fc52fb5af7e9_11 := review .obligation 4
theorem rule_fc52fb5af7e9_11 (xs : List Item) :
    check_fc52fb5af7e9_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fc52fb5af7e9_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fc52fb5af7e9_11 (List.replicate 4 .yes) = .clear := by decide
example : check_fc52fb5af7e9_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_fc52fb5af7e9_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第十二条　餐厨垃圾收集运输企业应当遵守下列规定：
（一）按照环境卫生作业标准、规范和餐厨垃圾收集、运输服务协议的约定，及时收集、运输餐厨垃圾；
（二）将收集、运输的餐厨垃圾交由取得餐厨垃圾处置服务许可证的企业处置；
（三）收集餐厨垃圾后，应当及时清理作业场地；
（四）使用喷涂规定标识标志的专用运输车辆密闭化运输餐厨垃圾，保持专用运输车辆的整洁；
（五）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾收集运输企业应当遵守下列规定：」
-/
def check_fc52fb5af7e9_12 := review .obligation 5
theorem rule_fc52fb5af7e9_12 (xs : List Item) :
    check_fc52fb5af7e9_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fc52fb5af7e9_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fc52fb5af7e9_12 (List.replicate 5 .yes) = .clear := by decide
example : check_fc52fb5af7e9_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_fc52fb5af7e9_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文
第十三条　餐厨垃圾处置企业应当遵守下列规定：
（一）按照要求配备餐厨垃圾处置设施、设备，并保证其运行良好；
（二）按照规定接收和处置取得餐厨垃圾收集、运输服务许可证的企业运送的餐厨垃圾；
（三）严格按照相关规定和技术标准，处理餐厨垃圾处置过程中产生的废水、废气、废渣、粉尘、废油等，防止二次污染；
（四）对每日收集、运输、进出场站、处置的餐厨垃圾进行计量，按照要求将统计数据和报表报送市城市管理执法主管部门；
（五）保持餐厨垃圾处置场地和周边环境整洁；
（六）法律、法规规定的其他要求。
分项义务 · 「餐厨垃圾处置企业应当遵守下列规定：」
-/
def check_fc52fb5af7e9_13 := review .obligation 6
theorem rule_fc52fb5af7e9_13 (xs : List Item) :
    check_fc52fb5af7e9_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fc52fb5af7e9_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fc52fb5af7e9_13 (List.replicate 6 .yes) = .clear := by decide
example : check_fc52fb5af7e9_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_fc52fb5af7e9_13 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
