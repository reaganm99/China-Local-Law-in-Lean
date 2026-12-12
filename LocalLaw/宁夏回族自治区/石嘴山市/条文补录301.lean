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

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第二十四条　停车设施经营者应当遵守下列规定：
（一）在显著位置设置停车设施标志牌，标明停车设施位置、名称、泊位类型、泊位数量、收费依据、收费标准、监督电话、优惠及免费政策等；
（二）合理设置停车场出入口，规范施划车位标线、停泊方向指示和车辆进出引导标志；
（三）建立健全安全管理制度，确保消防通道通畅；
（四）工作人员应当维护停车秩序；
（五）禁止装载易燃、易爆、有毒、有害等危险品的车辆入场，定期清点场内车辆，发现可疑车辆及时向公安机关报告；
（六）按照公示标准收费；
（七）制定设施维护保养计划并落实定期检修措施；
（八）法律、法规规定的其他情形。
分项义务 · 「停车设施经营者应当遵守下列规定：」
-/
def check_7678dc79ca7b_24 := review .obligation 8
theorem rule_7678dc79ca7b_24 (xs : List Item) :
    check_7678dc79ca7b_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7678dc79ca7b_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7678dc79ca7b_24 (List.replicate 8 .yes) = .clear := by decide
example : check_7678dc79ca7b_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_7678dc79ca7b_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第二十五条　在公共停车场、专用停车场停放车辆，应当遵守下列规定：
（一）遵守停车场管理制度，服从管理人员指挥，按照标志标线规范停放车辆；
（二）正确使用场内设施设备，不得损坏停车场相关设施；
（三）按照规定支付停车服务费；
（四）禁止装载易燃、易爆、毒害、腐蚀、放射性等危险物品；
（五）无障碍停车位优先供肢体残疾人驾驶或者乘坐的机动车使用；
（六）非新能源车辆、非充电状态新能源车辆不得占用充电停车泊位；
（七）法律、法规规定的其他情形。
分项义务 · 「在公共停车场、专用停车场停放车辆，应当遵守下列规定：」
-/
def check_7678dc79ca7b_25 := review .obligation 7
theorem rule_7678dc79ca7b_25 (xs : List Item) :
    check_7678dc79ca7b_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7678dc79ca7b_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7678dc79ca7b_25 (List.replicate 7 .yes) = .clear := by decide
example : check_7678dc79ca7b_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_7678dc79ca7b_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第二十六条　在道路停车泊位停放机动车辆，应当遵守下列规定：
（一）在划设停车泊位的路段，按照限定时段停放；
（二）按照停车泊位标示方向或者道路通行顺向停放，不得压线、跨线；
（三）不得在禁止停车或者妨碍交通的地点停放；
（四）因自然灾害、恶劣气象条件或者重大交通事故等影响交通安全而采取交通管制措施时，按照要求立即驶离；
（五）法律、法规规定的其他情形。
分项义务 · 「在道路停车泊位停放机动车辆，应当遵守下列规定：」
-/
def check_7678dc79ca7b_26 := review .obligation 5
theorem rule_7678dc79ca7b_26 (xs : List Item) :
    check_7678dc79ca7b_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7678dc79ca7b_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7678dc79ca7b_26 (List.replicate 5 .yes) = .clear := by decide
example : check_7678dc79ca7b_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_7678dc79ca7b_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第二十九条　任何单位和个人不得实施下列行为：
（一）擅自设置、撤除道路停车泊位，或者设置障碍影响停车泊位使用；
（二）擅自设置地桩、地锁、链条、石墩等固定或者可移动障碍物侵占停车泊位；
（三）在消防通道、医疗救护通道、无障碍设施、大型公共建筑附近的疏散通道和未划设停车泊位的道路范围内停放机动车辆；
（四）擅自从事停车服务经营活动；
（五）在道路停车泊位上进行车辆销售、修理、装饰、清洗等经营性活动；
（六）法律、法规禁止的其他行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_7678dc79ca7b_29 := review .prohibition 6
theorem rule_7678dc79ca7b_29 (xs : List Item) :
    check_7678dc79ca7b_29 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_7678dc79ca7b_29 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_7678dc79ca7b_29 (List.replicate 6 .no) = .clear := by decide
example : check_7678dc79ca7b_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_7678dc79ca7b_29 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第三十一条　有下列情形之一的，应当免收机动车停放服务费：
（一）停车不超过三十分钟的；
（二）执行任务的军车、警车、消防车、救护车、抢险救援车、环卫车、市政设施维护维修车；
（三）法律、法规规定的其他情形。
鼓励延长免收停放服务费时间。
鼓励在法定节假日和旅游旺季免收停放服务费。
列举情形之一 · 「有下列情形之一的，应当免收机动车停放服务费：」
-/
def check_7678dc79ca7b_31 := review .alternative 3
theorem rule_7678dc79ca7b_31 (xs : List Item) :
    check_7678dc79ca7b_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_7678dc79ca7b_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_7678dc79ca7b_31 (List.replicate 3 .no) = .clear := by decide
example : check_7678dc79ca7b_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_7678dc79ca7b_31 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文
第二十五条　进入城市公园应当遵守公园管理规定、爱护公物、保护环境。
城市公园禁止下列行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖、包装盒（袋）等废弃物；
（二）踩踏草坪、损毁花卉、攀折树木、跨越围栏、攀爬建筑、雕塑、假山等；
（三）擅自在建（构）筑物、设施、树木等上面涂写、刻画或者张贴、悬挂广告宣传品；
（四）擅自垂钓、游泳、戏水；
（五）燃放烟花爆竹，放孔明灯、焚烧冥纸冥币等；
（六）携带犬只以及其他具有攻击性或者恐吓性的宠物入园，特种犬只和特定用途犬只除外；
（七）违反社会公序良俗、影响他人安全、妨碍城市公园安全；
（八）法律法规禁止的其他行为。
分项禁止 · 「城市公园禁止下列行为：」
-/
def check_216f9cbd1eb5_25 := review .prohibition 8
theorem rule_216f9cbd1eb5_25 (xs : List Item) :
    check_216f9cbd1eb5_25 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_216f9cbd1eb5_25 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_216f9cbd1eb5_25 (List.replicate 8 .no) = .clear := by decide
example : check_216f9cbd1eb5_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_216f9cbd1eb5_25 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文
第二条　本市行政区域内城市建成区餐厨垃圾的产生、收运、处置及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市建成区餐厨垃圾的产生、收运、处置及相关管理活动，适用本条例。」
-/
def domain_abb49b143a3f_2 : Domain := ⟨"宁夏回族自治区", "石嘴山市", "城市建成区餐厨垃圾的产生、收运、处置及相关管理活动", false⟩
def check_abb49b143a3f_2 := route domain_abb49b143a3f_2
theorem rule_abb49b143a3f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_abb49b143a3f_2 p c fact other = .included ↔ territory domain_abb49b143a3f_2 p c ∧
    fact domain_abb49b143a3f_2.subject = .yes ∧ (domain_abb49b143a3f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_abb49b143a3f_2 p c fact other
example : check_abb49b143a3f_2 "宁夏回族自治区" "石嘴山市" (fun _ => .yes) .no = .included := by decide
example : check_abb49b143a3f_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_abb49b143a3f_2 "宁夏回族自治区" "石嘴山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文
第七条　餐厨垃圾产生单位和个体经营者应当遵守下列规定：
（一）建立餐厨垃圾处置台账制度，载明餐厨垃圾的种类、数量及流向，与取得餐厨垃圾收运经营权的单位签订收运协议，将餐厨垃圾交由收运单位统一收运；
（二）设置符合标准和足够数量的餐厨垃圾收集容器，保持收集容器完好密闭及周边环境的干净整洁；
（三）将餐厨垃圾单独收集存放，按规定设置油水分离器或者隔油池等污染防治设施；
（四）不得将餐厨垃圾与一次性餐饮具、酒水饮料容器、塑料袋（台布）等其它固体生活垃圾相混合；
（五）不得将餐厨垃圾裸露存放，或者随意倾倒、抛撒、丢弃；
（六）不得将餐厨垃圾排入雨水管道、污水管道、河道、沟渠、公共厕所等处；
（七）不得将餐厨垃圾交给无餐厨垃圾收运和处置特许经营许可证的单位或者个人；
（八）法律、法规规定的其他行为。
分项义务 · 「餐厨垃圾产生单位和个体经营者应当遵守下列规定：」
-/
def check_abb49b143a3f_7 := review .obligation 8
theorem rule_abb49b143a3f_7 (xs : List Item) :
    check_abb49b143a3f_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_abb49b143a3f_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_abb49b143a3f_7 (List.replicate 8 .yes) = .clear := by decide
example : check_abb49b143a3f_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_abb49b143a3f_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文
第九条　餐厨垃圾收运单位应当遵守下列规定：
（一）按照收运服务协议约定的时间和频次清运餐厨垃圾，做到应收尽收、日产日清；
（二）将餐厨垃圾和其它垃圾分开收运，餐厨垃圾的种类和数量记录应当由餐厨垃圾产生单位确认；
（三）收集后及时将收集容器复位，保持收集容器周边环境干净整洁；
（四）收运餐厨垃圾的容器和车辆，应当保持密闭和整洁，并喷涂统一的标识标志；
（五）确保行驶、装卸计量系统正常运行，定期进行检验、校对，应当接受市、县（区）城市管理主管部门的监督；
（六）将餐厨垃圾运送至具有许可资质的处置单位，不得擅自倾倒、填埋、买卖、处置；
（七）建立餐厨垃圾收运台账制度，真实、完整记录餐厨垃圾的来源、数量、去向等情况；
（八）制定餐厨垃圾收运突发事件应急预案，并向所在县（区）城市管理主管部门报送备案；
（九）法律、法规规定的其他义务。
分项义务 · 「餐厨垃圾收运单位应当遵守下列规定：」
-/
def check_abb49b143a3f_9 := review .obligation 9
theorem rule_abb49b143a3f_9 (xs : List Item) :
    check_abb49b143a3f_9 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_abb49b143a3f_9 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_abb49b143a3f_9 (List.replicate 9 .yes) = .clear := by decide
example : check_abb49b143a3f_9 (List.replicate 9 .unknown) = .pending := by decide
example : check_abb49b143a3f_9 (List.replicate 8 .no) = .wrongCount := by decide

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文
第二条　本条例适用于本市行政区域内工业企业大气污染防治及其监督管理。
本条例所称工业企业，是指直接从事工业性生产经营活动的经济组织。
地域和事项 · 「本条例适用于本市行政区域内工业企业大气污染防治及其监督管理。」
-/
def domain_cf4631e12b72_2 : Domain := ⟨"宁夏回族自治区", "石嘴山市", "工业企业大气污染防治及其监督管理", false⟩
def check_cf4631e12b72_2 := route domain_cf4631e12b72_2
theorem rule_cf4631e12b72_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf4631e12b72_2 p c fact other = .included ↔ territory domain_cf4631e12b72_2 p c ∧
    fact domain_cf4631e12b72_2.subject = .yes ∧ (domain_cf4631e12b72_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf4631e12b72_2 p c fact other
example : check_cf4631e12b72_2 "宁夏回族自治区" "石嘴山市" (fun _ => .yes) .no = .included := by decide
example : check_cf4631e12b72_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf4631e12b72_2 "宁夏回族自治区" "石嘴山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第十三条　市容和环境卫生责任区的环境卫生应当符合下列标准：
（一）保持市容整洁，无乱设摊、乱搭建、乱涂写、乱刻画、乱张贴、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，按照规定投放垃圾；无粪便、污水、污迹、杂物，无渣土和引发病媒生物孳生的其他污染源；及时清除责任区内的积水、积雪、残冰；
（三）按照规定设置环境卫生设施，保持其整洁、完好；
（四）水域、河道、岸坡无漂浮垃圾。
分项义务 · 「市容和环境卫生责任区的环境卫生应当符合下列标准：」
-/
def check_049b5ff1637b_13 := review .obligation 4
theorem rule_049b5ff1637b_13 (xs : List Item) :
    check_049b5ff1637b_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_049b5ff1637b_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_049b5ff1637b_13 (List.replicate 4 .yes) = .clear := by decide
example : check_049b5ff1637b_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_049b5ff1637b_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文
第八条　祭祀活动应当遵守法律法规和社会公德。
开展祭祀活动不得实施下列行为：
（一）在道路、公园、景区、广场等公共区域，或者住宅小区业主共有区域搭建灵棚、摆设花圈挽幛，妨碍公共秩序和安全；
（二）在城区街道、居民区随意抛撒祭祀用品、逝者遗物；
（三）高音量播放、吹奏哀乐等干扰居民正常生活；
（四）法律、法规禁止的其他行为。
分项禁止 · 「开展祭祀活动不得实施下列行为：」
-/
def check_c60ebdb02dd1_8 := review .prohibition 4
theorem rule_c60ebdb02dd1_8 (xs : List Item) :
    check_c60ebdb02dd1_8 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_c60ebdb02dd1_8 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_c60ebdb02dd1_8 (List.replicate 4 .no) = .clear := by decide
example : check_c60ebdb02dd1_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_c60ebdb02dd1_8 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文
第二条　本市行政区域内湿地的保护、利用、修复以及相关管理等活动，适用本条例。
地域和事项 · 「本市行政区域内湿地的保护、利用、修复以及相关管理等活动，适用本条例。」
-/
def domain_01a1ca8ec1fb_2 : Domain := ⟨"宁夏回族自治区", "石嘴山市", "湿地的保护、利用、修复以及相关管理等活动", false⟩
def check_01a1ca8ec1fb_2 := route domain_01a1ca8ec1fb_2
theorem rule_01a1ca8ec1fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01a1ca8ec1fb_2 p c fact other = .included ↔ territory domain_01a1ca8ec1fb_2 p c ∧
    fact domain_01a1ca8ec1fb_2.subject = .yes ∧ (domain_01a1ca8ec1fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01a1ca8ec1fb_2 p c fact other
example : check_01a1ca8ec1fb_2 "宁夏回族自治区" "石嘴山市" (fun _ => .yes) .no = .included := by decide
example : check_01a1ca8ec1fb_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01a1ca8ec1fb_2 "宁夏回族自治区" "石嘴山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文
第七条　沙湖、星海湖、简泉湖、天河湾等重要湿地的管理，按照国家和自治区的有关规定执行。重要湿地以外的湿地为一般湿地。
一般湿地名录及范围的确定和调整，由市、县（区）人民政府自然资源主管部门会同有关部门提出，报本级人民政府批准并发布，同时确定每个湿地的管护责任单位。湿地管护责任单位应当履行下列义务：
（一）协助有关部门实施湿地资源调查、监测工作；
（二）组织巡护管理，及时劝阻、报告破坏湿地的违法行为，并配合湿地保护执法工作；
（三）开展湿地保护宣传教育和科学知识普及工作；
（四）制定并实施与湿地保护有关的各项管理制度和应急预案；
（五）依法进行湿地合理利用，配合开展湿地生态修复工作；
（六）其他与湿地保护、利用、修复等相关工作。
分项义务 · 「湿地管护责任单位应当履行下列义务：」
-/
def check_01a1ca8ec1fb_7 := review .obligation 6
theorem rule_01a1ca8ec1fb_7 (xs : List Item) :
    check_01a1ca8ec1fb_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_01a1ca8ec1fb_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_01a1ca8ec1fb_7 (List.replicate 6 .yes) = .clear := by decide
example : check_01a1ca8ec1fb_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_01a1ca8ec1fb_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第二条　本市行政区域内的物业服务及其监督管理活动，适用本条例。
本条例所称物业管理，是指业主通过选聘物业服务人或者按照物业服务合同约定，对物业管理区域内的建筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业服务及其监督管理活动，适用本条例。」
-/
def domain_e18d872fbe8c_2 : Domain := ⟨"宁夏回族自治区", "石嘴山市", "的物业服务及其监督管理活动", false⟩
def check_e18d872fbe8c_2 := route domain_e18d872fbe8c_2
theorem rule_e18d872fbe8c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e18d872fbe8c_2 p c fact other = .included ↔ territory domain_e18d872fbe8c_2 p c ∧
    fact domain_e18d872fbe8c_2.subject = .yes ∧ (domain_e18d872fbe8c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e18d872fbe8c_2 p c fact other
example : check_e18d872fbe8c_2 "宁夏回族自治区" "石嘴山市" (fun _ => .yes) .no = .included := by decide
example : check_e18d872fbe8c_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e18d872fbe8c_2 "宁夏回族自治区" "石嘴山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第二十条　业主应当履行下列义务：
（一）遵守管理规约和业主大会议事规则；
（二）遵守物业管理区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度要求；
（三）执行业主大会和业主大会授权业主委员会作出的决定；
（四）配合物业服务人提供物业服务；
（五）按照国家和自治区有关规定交纳专项维修资金；
（六）按时足额交纳物业费；
（七）履行房屋安全使用责任；
（八）按照规定分类投放生活垃圾；
（九）法律法规规定的其他义务。
业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利为由不履行义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_e18d872fbe8c_20 := review .obligation 9
theorem rule_e18d872fbe8c_20 (xs : List Item) :
    check_e18d872fbe8c_20 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e18d872fbe8c_20 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e18d872fbe8c_20 (List.replicate 9 .yes) = .clear := by decide
example : check_e18d872fbe8c_20 (List.replicate 9 .unknown) = .pending := by decide
example : check_e18d872fbe8c_20 (List.replicate 8 .no) = .wrongCount := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第二十九条　业主委员会是业主大会的执行机构，由业主大会选举产生，接受业主监督，履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（三）组织、监督专项维修资金的筹集和使用；
（四）及时了解业主、物业使用人的意见和建议，督促业主交纳物业费，监督物业服务人履行物业服务合同；
（五）监督管理规约的实施；
（六）协调解决因物业使用、维护和管理产生的纠纷；
（七）在物业管理区域内配合行政执法机关工作；
（八）配合、支持居（村）民委员会依法履行职责，并接受其指导和监督；
（九）业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，由业主大会选举产生，接受业主监督，履行下列职责：」
-/
def check_e18d872fbe8c_29 := review .obligation 9
theorem rule_e18d872fbe8c_29 (xs : List Item) :
    check_e18d872fbe8c_29 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e18d872fbe8c_29 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e18d872fbe8c_29 (List.replicate 9 .yes) = .clear := by decide
example : check_e18d872fbe8c_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_e18d872fbe8c_29 (List.replicate 8 .no) = .wrongCount := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第三十五条　业主委员会委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）将业主共有财产借给他人或者设定担保等挪用、侵占业主共有财产；
（七）与物业服务人有可能影响其公正履行职务的经济往来或者利益交换；
（八）非法使用、转让或者泄露业主、物业使用人信息；
（九）侵害业主合法权益的其他行为。
业主委员会委员有前款规定的第一项至第五项行为的，业主委员会提请业主大会罢免其委员资格。其委员资格被罢免前，业主委员会应当停止其履行职责，并向业主公示。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_e18d872fbe8c_35 := review .prohibition 9
theorem rule_e18d872fbe8c_35 (xs : List Item) :
    check_e18d872fbe8c_35 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_e18d872fbe8c_35 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_e18d872fbe8c_35 (List.replicate 9 .no) = .clear := by decide
example : check_e18d872fbe8c_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_e18d872fbe8c_35 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第二条　本市行政区域内经批准用于城乡集中式供水的饮用水水源保护区，适用本条例。
地域和事项 · 「本市行政区域内经批准用于城乡集中式供水的饮用水水源保护区，适用本条例。」
-/
def domain_ee218804171f_2 : Domain := ⟨"宁夏回族自治区", "石嘴山市", "经批准用于城乡集中式供水的饮用水水源保护区", false⟩
def check_ee218804171f_2 := route domain_ee218804171f_2
theorem rule_ee218804171f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee218804171f_2 p c fact other = .included ↔ territory domain_ee218804171f_2 p c ∧
    fact domain_ee218804171f_2.subject = .yes ∧ (domain_ee218804171f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee218804171f_2 p c fact other
example : check_ee218804171f_2 "宁夏回族自治区" "石嘴山市" (fun _ => .yes) .no = .included := by decide
example : check_ee218804171f_2 "宁夏回族自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee218804171f_2 "宁夏回族自治区" "石嘴山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第二十一条　市人民政府生态环境保护主管部门应当对饮用水水源保护履行下列职责：
（一）编制饮用水水源保护区环境保护和污染防治规划；
（二）组织对本行政区域内饮用水水源保护区的水环境质量进行监测评估，定期发布饮用水水源水质信息；
（三）组织开展饮用水水源保护区、准保护区污染防治工作；
（四）对本行政区域内影响饮用水水源水质的污染排放进行调查和处理；
（五）法律、法规规定的其他监管事项。
分项义务 · 「市人民政府生态环境保护主管部门应当对饮用水水源保护履行下列职责：」
-/
def check_ee218804171f_21 := review .obligation 5
theorem rule_ee218804171f_21 (xs : List Item) :
    check_ee218804171f_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ee218804171f_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ee218804171f_21 (List.replicate 5 .yes) = .clear := by decide
example : check_ee218804171f_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_ee218804171f_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第二十二条　市、县（区）人民政府水行政主管部门应当对饮用水水源保护履行下列职责：
（一）指导饮用水水源保护有关工作；
（二）负责饮用水水源取水许可管理；
（三）负责保护区水土保持工作；
（四）合理配置水资源，协调做好饮用水水源宏观调控；
（五）法律、法规规定的其他监管事项。
分项义务 · 「市、县（区）人民政府水行政主管部门应当对饮用水水源保护履行下列职责：」
-/
def check_ee218804171f_22 := review .obligation 5
theorem rule_ee218804171f_22 (xs : List Item) :
    check_ee218804171f_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ee218804171f_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ee218804171f_22 (List.replicate 5 .yes) = .clear := by decide
example : check_ee218804171f_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_ee218804171f_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第二十八条　供水单位应当履行下列职责：
（一）在饮用水水源保护区内进行日常巡查，并设置监控设施、实施实时监测；
（二）对供水水质负责，确保供水设施安全可靠运行，保证供水水质符合国家有关标准；
（三）发现异常情况，应当采取有效措施并按照有关规定立即向水行政、生态环境等主管部门报告；
（四）制定突发事件应急方案，储备应急物资，定期进行演练。
分项义务 · 「供水单位应当履行下列职责：」
-/
def check_ee218804171f_28 := review .obligation 4
theorem rule_ee218804171f_28 (xs : List Item) :
    check_ee218804171f_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ee218804171f_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ee218804171f_28 (List.replicate 4 .yes) = .clear := by decide
example : check_ee218804171f_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_ee218804171f_28 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
