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

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第二十四条　携带犬只外出时，应当遵守下列规定：
（一）在重点管理区内给犬只佩戴犬牌；
（二）由完全民事行为能力人束两米以内的牵引带牵领或者装入犬笼、犬袋；
（三）在人多拥挤场合应当收紧牵引带，贴身携带犬只；
（四）避让老年人、残疾人、孕妇和儿童；
（五）携带犬只乘坐电梯的，应当避开高峰期，并采取有效措施防止犬只伤人；
（六）乘坐出租汽车的，应当征得驾乘人员同意，并将犬只装入犬笼、犬袋；进入候船室、乘坐客运船舶的，应当将犬只装入犬笼、犬袋，不得带入客舱，不得放出喂养；
（七）不得携带犬只进入河道等水体；
（八）随身携带犬只粪便清洁物品，即时清理犬只排泄的粪便。
每日8时至18时不得携带大型犬只外出。其他时段携带大型犬只外出的，应当为犬只戴上嘴套，并避开人群集中区域。
单位饲养的犬只不得离开护卫场所，因登记、免疫、诊疗等正当事由需要离开护卫场所的，养犬人应当将犬只装入犬笼、犬袋。
因辅助、导盲、导听等需要携带服务犬不适用本条第一款第五项、第六项和第二款规定。
分项义务 · 「携带犬只外出时，应当遵守下列规定：」
-/
def check_771c48d5516c_24 := review .obligation 8
theorem rule_771c48d5516c_24 (xs : List Item) :
    check_771c48d5516c_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_771c48d5516c_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_771c48d5516c_24 (List.replicate 8 .yes) = .clear := by decide
example : check_771c48d5516c_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_771c48d5516c_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文
第三十二条　从事犬只经营活动的单位和个人，应当遵守下列规定：
（一）经营场所应当配备冲洗、消毒和污水、污物无害化处理等设施；
（二）除免疫、诊疗、训练、配种和交易外，不得将犬只带出经营场所；
（三）对经营的犬只按规定进行狂犬病免疫；
（四）采取有效措施防止犬只干扰他人正常生活；
（五）建立病死犬只处理台账和记录，并保存两年以上。
分项义务 · 「从事犬只经营活动的单位和个人，应当遵守下列规定：」
-/
def check_771c48d5516c_32 := review .obligation 5
theorem rule_771c48d5516c_32 (xs : List Item) :
    check_771c48d5516c_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_771c48d5516c_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_771c48d5516c_32 (List.replicate 5 .yes) = .clear := by decide
example : check_771c48d5516c_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_771c48d5516c_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文
第二十九条　在保护区内从事贝藻类捕捞活动的单位和个人，应当向保护区所在地县（区）渔业行政主管部门申请捕捞许可证。未取得捕捞许可证的，不得从事贝藻类捕捞活动。贝藻类捕捞应当优先安排当地生计渔民。
申请贝藻类捕捞许可证的单位和个人应当符合下列条件：
（一）单位具有法人资格，个人具有完全民事行为能力；
（二）单位应当建立安全管理制度、落实安全管理人员、配备安全设施，个人应当具有自我安全保护能力；
（三）法律、法规规定的其他条件。
从事贝藻类捕捞的单位和个人应当按照捕捞许可证载明的种类、数量、可捕标准、方法、工具、区域和期限等要求进行捕捞。
贝藻类捕捞的具体管理办法由市渔业行政主管部门制定。
分项义务 · 「申请贝藻类捕捞许可证的单位和个人应当符合下列条件：」
-/
def check_8ea69aa23dd1_29 := review .obligation 3
theorem rule_8ea69aa23dd1_29 (xs : List Item) :
    check_8ea69aa23dd1_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_8ea69aa23dd1_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_8ea69aa23dd1_29 (List.replicate 3 .yes) = .clear := by decide
example : check_8ea69aa23dd1_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_8ea69aa23dd1_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文
第二条　本市行政区域内客运出租汽车（以下简称出租汽车）的经营、服务和监督管理活动，适用本条例。
本条例所称出租汽车是指巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本市行政区域内客运出租汽车（以下简称出租汽车）的经营、服务和监督管理活动，适用本条例。」
-/
def domain_f6201bbfb285_2 : Domain := ⟨"浙江省", "舟山市", "客运出租汽车（以下简称出租汽车）的经营、服务和监督管理活动", false⟩
def check_f6201bbfb285_2 := route domain_f6201bbfb285_2
theorem rule_f6201bbfb285_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6201bbfb285_2 p c fact other = .included ↔ territory domain_f6201bbfb285_2 p c ∧
    fact domain_f6201bbfb285_2.subject = .yes ∧ (domain_f6201bbfb285_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6201bbfb285_2 p c fact other
example : check_f6201bbfb285_2 "浙江省" "舟山市" (fun _ => .yes) .no = .included := by decide
example : check_f6201bbfb285_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6201bbfb285_2 "浙江省" "舟山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文
第十二条　有下列情形之一的，原许可机关应当注销相应的车辆营运证：
（一）车辆改变使用性质，或者车辆转让、注销；
（二）营运权期限届满或者营运权使用合同解除；
（三）法律、法规规定的其他情形。
车辆营运证被注销的，在网约车平台注册登记的车辆，应当及时退出平台；巡游车专用标识应当及时拆除、清除。
列举情形之一 · 「有下列情形之一的，原许可机关应当注销相应的车辆营运证：」
-/
def check_f6201bbfb285_12 := review .alternative 3
theorem rule_f6201bbfb285_12 (xs : List Item) :
    check_f6201bbfb285_12 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_f6201bbfb285_12 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_f6201bbfb285_12 (List.replicate 3 .no) = .clear := by decide
example : check_f6201bbfb285_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_f6201bbfb285_12 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文
第二条　本条例适用于本市行政区域内的居家养老服务及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内的居家养老服务及其监督管理工作。」
-/
def domain_85b183fcd6e9_2 : Domain := ⟨"浙江省", "舟山市", "的居家养老服务及其监督管理工作", false⟩
def check_85b183fcd6e9_2 := route domain_85b183fcd6e9_2
theorem rule_85b183fcd6e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_85b183fcd6e9_2 p c fact other = .included ↔ territory domain_85b183fcd6e9_2 p c ∧
    fact domain_85b183fcd6e9_2.subject = .yes ∧ (domain_85b183fcd6e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_85b183fcd6e9_2 p c fact other
example : check_85b183fcd6e9_2 "浙江省" "舟山市" (fun _ => .yes) .no = .included := by decide
example : check_85b183fcd6e9_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_85b183fcd6e9_2 "浙江省" "舟山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_93f0a4f444e3_2 : Domain := ⟨"浙江省", "舟山市", "的文明行为促进工作", false⟩
def check_93f0a4f444e3_2 := route domain_93f0a4f444e3_2
theorem rule_93f0a4f444e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93f0a4f444e3_2 p c fact other = .included ↔ territory domain_93f0a4f444e3_2 p c ∧
    fact domain_93f0a4f444e3_2.subject = .yes ∧ (domain_93f0a4f444e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93f0a4f444e3_2 p c fact other
example : check_93f0a4f444e3_2 "浙江省" "舟山市" (fun _ => .yes) .no = .included := by decide
example : check_93f0a4f444e3_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93f0a4f444e3_2 "浙江省" "舟山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第九条　公民应当遵守公共环境文明行为规范，不得实施下列行为：
（一）在建筑物、构筑物、电杆、树木或者其他设施上任意刻画、涂写和张贴、挂置宣传物品；
（二）随地吐痰、便溺，乱扔塑料袋、口香糖、果皮纸屑等废弃物，不按照规定分类投放生活垃圾，乱倒生活垃圾、污水、粪便，以及在垃圾收集容器内焚烧垃圾及其他废弃物；
（三）破坏草坪、绿篱、花卉、树木、植被等城市公共绿地和绿化设施；
（四）在室内公共场所和公共交通工具内吸烟；
（五）在饮用水水源地和市、县（区）人民政府公告确定的水库、山塘、景观河道内洗涤、游泳、捕（钓）鱼；
（六）运输水产品、垃圾、渣土、砂石、土方、灰浆、粪便等散装、流体物料的车辆和船舶，未采取密闭或者其他有效措施防止物料遗撒；
（七）其他损害公共环境的行为。
分项禁止 · 「公民应当遵守公共环境文明行为规范，不得实施下列行为：」
-/
def check_93f0a4f444e3_9 := review .prohibition 7
theorem rule_93f0a4f444e3_9 (xs : List Item) :
    check_93f0a4f444e3_9 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_93f0a4f444e3_9 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_93f0a4f444e3_9 (List.replicate 7 .no) = .clear := by decide
example : check_93f0a4f444e3_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_93f0a4f444e3_9 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第十条　公民应当遵守公共秩序文明行为规范，不得实施下列行为：
（一）在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放、悬挂危及安全的物品；
（二）从建筑物、构筑物内向外抛撒物品；
（三）在城市街道、广场、公园等公共场所组织娱乐活动等，使用音响器材产生过大音量干扰周围生活环境；
（四）占道经营或者采用高音量音响促销；
（五）饲养宠物干扰他人正常生活，携犬只出户时不牵领或者由无民事行为能力人牵领，随意遗弃宠物；
（六）在互联网上编造、散布虚假信息，传播暴力、淫秽等违背公序良俗的信息；
（七）其他危害公共秩序的行为。
分项禁止 · 「公民应当遵守公共秩序文明行为规范，不得实施下列行为：」
-/
def check_93f0a4f444e3_10 := review .prohibition 7
theorem rule_93f0a4f444e3_10 (xs : List Item) :
    check_93f0a4f444e3_10 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_93f0a4f444e3_10 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_93f0a4f444e3_10 (List.replicate 7 .no) = .clear := by decide
example : check_93f0a4f444e3_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_93f0a4f444e3_10 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第十一条　公民应当遵守交通文明行为规范，不得实施下列行为：
（一）驾驶机动车行经人行横道时不减速，遇行人正在通过人行横道时不停车让行，行经没有交通信号的道路遇行人横过道路时不避让；
（二）驾驶机动车时抽烟或者以手持方式使用移动通讯工具等影响安全行车；
（三）驾驶或者乘坐机动车时向车外抛掷物品；
（四）驾驶电动自行车和其他非机动车不按照规定在非机动车道上行驶，不按照交通信号指示灯通行，任意占用机动车道、人行道行驶，违反规定载人载物；
（五）车辆不按照规定地点停放，占用消防通道、应急通道以及人行道、盲道等；
（六）在车行道兜售、发送物品妨碍交通安全；
（七）其他危害交通秩序的行为。
分项禁止 · 「公民应当遵守交通文明行为规范，不得实施下列行为：」
-/
def check_93f0a4f444e3_11 := review .prohibition 7
theorem rule_93f0a4f444e3_11 (xs : List Item) :
    check_93f0a4f444e3_11 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_93f0a4f444e3_11 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_93f0a4f444e3_11 (List.replicate 7 .no) = .clear := by decide
example : check_93f0a4f444e3_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_93f0a4f444e3_11 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第十二条　公民应当遵守社区公共文明行为规范，不得实施下列行为：
（一）违反规定在物业管理区域内搭建建筑物或者构筑物；
（二）擅自改建、占用物业共用部位，损坏或者擅自占用、移装共用设施设备；
（三）不按小区规定停放车辆，阻碍物业管理区域内道路交通；
（四）违反规定饲养家禽、家畜、信鸽等动物；
（五）房屋装修未按照小区规定时间进行或者产生噪声、粉尘等妨碍他人正常生活、学习、工作；
（六）其他违反社区公共文明规范的行为。
分项禁止 · 「公民应当遵守社区公共文明行为规范，不得实施下列行为：」
-/
def check_93f0a4f444e3_12 := review .prohibition 6
theorem rule_93f0a4f444e3_12 (xs : List Item) :
    check_93f0a4f444e3_12 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_93f0a4f444e3_12 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_93f0a4f444e3_12 (List.replicate 6 .no) = .clear := by decide
example : check_93f0a4f444e3_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_93f0a4f444e3_12 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文
第十三条　公民应当遵守旅游文明行为规范，不得实施下列行为：
（一）毁损旅游设施；
（二）在景物上刻划、涂污；
（三）不服从景区安全管理；
（四）其他违反旅游文明规范的行为。
分项禁止 · 「公民应当遵守旅游文明行为规范，不得实施下列行为：」
-/
def check_93f0a4f444e3_13 := review .prohibition 4
theorem rule_93f0a4f444e3_13 (xs : List Item) :
    check_93f0a4f444e3_13 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_93f0a4f444e3_13 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_93f0a4f444e3_13 (List.replicate 4 .no) = .clear := by decide
example : check_93f0a4f444e3_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_93f0a4f444e3_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《舟山市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
原文
第二条　本市行政区域内烟花爆竹的经营、燃放以及相关监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内烟花爆竹的经营、燃放以及相关监督管理活动，适用本规定。」
-/
def domain_e0cfd87f881b_2 : Domain := ⟨"浙江省", "舟山市", "烟花爆竹的经营、燃放以及相关监督管理活动", false⟩
def check_e0cfd87f881b_2 := route domain_e0cfd87f881b_2
theorem rule_e0cfd87f881b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0cfd87f881b_2 p c fact other = .included ↔ territory domain_e0cfd87f881b_2 p c ∧
    fact domain_e0cfd87f881b_2.subject = .yes ∧ (domain_e0cfd87f881b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0cfd87f881b_2 p c fact other
example : check_e0cfd87f881b_2 "浙江省" "舟山市" (fun _ => .yes) .no = .included := by decide
example : check_e0cfd87f881b_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0cfd87f881b_2 "浙江省" "舟山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第二十二条　业主委员会履行下列职责：
（一）执行业主大会的决定，处理业主大会的日常管理事务；
（二）召集业主大会会议，报告物业管理实施情况；
（三）编制业主大会年度财务预决算方案；
（四）拟定业主大会管理制度及共有物业、共有资金的管理和使用办法；
（五）拟定物业服务企业选聘方案，物业服务内容、标准以及收费方案和其他公摊费用的收取标准；
（六）与业主大会选聘的物业服务企业签订物业服务合同；
（七）收集、了解业主和非业主使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（八）监督管理规约的实施，督促业主交纳物业服务费及其他费用；
（九）组织和监督建筑物及其附属设施的维修资金的筹集和使用；
（十）调解因物业使用、维护和管理产生的纠纷；
（十一）配合街道办事处、乡（镇）人民政府、社区居（村）民委员会做好物业管理区域的社区建设工作；
（十二）业主大会赋予的其他职责。
业主委员会应当在成立九十日内与业主大会选聘的物业服务企业签订物业服务合同。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_74c4a0b62f43_22 := review .obligation 12
theorem rule_74c4a0b62f43_22 (xs : List Item) :
    check_74c4a0b62f43_22 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_74c4a0b62f43_22 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_74c4a0b62f43_22 (List.replicate 12 .yes) = .clear := by decide
example : check_74c4a0b62f43_22 (List.replicate 12 .unknown) = .pending := by decide
example : check_74c4a0b62f43_22 (List.replicate 11 .no) = .wrongCount := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文
第五十条　物业管理区域禁止下列行为：
（一）损坏或者擅自改变房屋主体结构或者承重结构，擅自挖掘地下空间；
（二）违法搭建建筑物、构筑物，破坏或者擅自改变房屋外立面，擅自在外墙上开门窗；
（三）将无防水要求的房间、阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房上方；
（四）损坏、挪用或者擅自拆除、停用公共消防和人防设施、器材，妨碍疏散通道、安全出口、消防通道畅通；
（五）毁坏或者擅自占用物业管理区域内的公共绿地、公共道路和公共过道、楼梯间等其他共用部位、共用设施设备；
（六）擅自拆改管道（烟道）设施，擅自改动、接驳共用管线；
（七）在楼梯间、楼梯口、疏散通道等共用部位私拉电线为电动车辆及其他电动设备充电；
（八）随意堆放杂物、弃置垃圾、排放污水和油烟废气、露天焚烧、高空抛物以及高空堆放、悬挂危及安全的物品等影响环境卫生和居住安全；
（九）房屋装修未按照小区规定时间进行或者产生噪声、粉尘等妨碍他人正常生活；
（十）违反安全规定存放易燃、易爆、剧毒、放射性物质等物品；
（十一）擅自将车棚、车库、储物间改为居住场所或者生产经营场所；
（十二）违反规定饲养宠物、家禽、家畜等动物；
（十三）违反房屋出租管理规定出租房屋；
（十四）法律、法规及管理规约禁止的其他行为。
有前款所列行为之一的，物业服务企业、业主委员会应当及时劝阻、制止；劝阻、制止无效的，应当向相关行政管理部门报告。业主委员会可以按照管理规约的约定或者业主大会的决定，对侵害业主共同利益的行为依法向人民法院提起诉讼。
分项禁止 · 「物业管理区域禁止下列行为：」
-/
def check_74c4a0b62f43_50 := review .prohibition 14
theorem rule_74c4a0b62f43_50 (xs : List Item) :
    check_74c4a0b62f43_50 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_74c4a0b62f43_50 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_74c4a0b62f43_50 (List.replicate 14 .no) = .clear := by decide
example : check_74c4a0b62f43_50 (List.replicate 14 .unknown) = .pending := by decide
example : check_74c4a0b62f43_50 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文
第二条　本市行政区域内瓶装燃气的运输、配送及其相关安全管理、应急处置等活动，适用本规定。
地域和事项 · 「本市行政区域内瓶装燃气的运输、配送及其相关安全管理、应急处置等活动，适用本规定。」
-/
def domain_d280b65c46e7_2 : Domain := ⟨"浙江省", "舟山市", "瓶装燃气的运输、配送及其相关安全管理、应急处置等活动", false⟩
def check_d280b65c46e7_2 := route domain_d280b65c46e7_2
theorem rule_d280b65c46e7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d280b65c46e7_2 p c fact other = .included ↔ territory domain_d280b65c46e7_2 p c ∧
    fact domain_d280b65c46e7_2.subject = .yes ∧ (domain_d280b65c46e7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d280b65c46e7_2 p c fact other
example : check_d280b65c46e7_2 "浙江省" "舟山市" (fun _ => .yes) .no = .included := by decide
example : check_d280b65c46e7_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d280b65c46e7_2 "浙江省" "舟山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文
第十七条　瓶装燃气配送人员在配送活动中应当遵守下列规定：
（一）佩戴瓶装燃气销售服务证；
（二）按照约定时间进行配送；
（三）负责瓶装燃气的安装和安全检查，并按规定记录、上传相关情况；
（四）向用户宣传安全用气知识，指导用户安全用气；
（五）不得吸烟或者使用明火；
（六）不得在未经核准的储存场所随意储存瓶装燃气；
（七）法律、法规、规章和相关技术规范、标准的其他规定。
物业服务企业不得限制持有瓶装燃气销售服务证的配送人员进入物业管理区域配送瓶装燃气。
分项义务 · 「瓶装燃气配送人员在配送活动中应当遵守下列规定：」
-/
def check_d280b65c46e7_17 := review .obligation 7
theorem rule_d280b65c46e7_17 (xs : List Item) :
    check_d280b65c46e7_17 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d280b65c46e7_17 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d280b65c46e7_17 (List.replicate 7 .yes) = .clear := by decide
example : check_d280b65c46e7_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_d280b65c46e7_17 (List.replicate 6 .no) = .wrongCount := by decide

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文
第二条　本条例适用于本市行政区域内科学研究、技术开发、科技成果转化和科技创新环境优化等活动。
地域和事项 · 「本条例适用于本市行政区域内科学研究、技术开发、科技成果转化和科技创新环境优化等活动。」
-/
def domain_f721f1f9ba54_2 : Domain := ⟨"浙江省", "舟山市", "科学研究、技术开发、科技成果转化和科技创新环境优化等活动", false⟩
def check_f721f1f9ba54_2 := route domain_f721f1f9ba54_2
theorem rule_f721f1f9ba54_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f721f1f9ba54_2 p c fact other = .included ↔ territory domain_f721f1f9ba54_2 p c ∧
    fact domain_f721f1f9ba54_2.subject = .yes ∧ (domain_f721f1f9ba54_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f721f1f9ba54_2 p c fact other
example : check_f721f1f9ba54_2 "浙江省" "舟山市" (fun _ => .yes) .no = .included := by decide
example : check_f721f1f9ba54_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f721f1f9ba54_2 "浙江省" "舟山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文
第二条　本市行政区域内的陆源污水间接排放海洋及其监督管理活动，适用本规定。
本规定所称陆源污水间接排放海洋，是指企业事业单位和其他生产经营者（以下称排污单位）向污水集中处理设施排放陆源污水并经处理后排向海洋的行为。
地域和事项 · 「本市行政区域内的陆源污水间接排放海洋及其监督管理活动，适用本规定。」
-/
def domain_46095584ded9_2 : Domain := ⟨"浙江省", "舟山市", "的陆源污水间接排放海洋及其监督管理活动", false⟩
def check_46095584ded9_2 := route domain_46095584ded9_2
theorem rule_46095584ded9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46095584ded9_2 p c fact other = .included ↔ territory domain_46095584ded9_2 p c ∧
    fact domain_46095584ded9_2.subject = .yes ∧ (domain_46095584ded9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46095584ded9_2 p c fact other
example : check_46095584ded9_2 "浙江省" "舟山市" (fun _ => .yes) .no = .included := by decide
example : check_46095584ded9_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46095584ded9_2 "浙江省" "舟山市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
