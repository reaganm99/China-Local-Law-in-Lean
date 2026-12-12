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

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第二条　本条例适用于本市行政区域内城镇居民住宅生活饮用水二次供水的规划、建设、运行、维护及其相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内城镇居民住宅生活饮用水二次供水的规划、建设、运行、维护及其相关监督管理活动。」
-/
def domain_294fc514050a_2 : Domain := ⟨"陕西省", "榆林市", "城镇居民住宅生活饮用水二次供水的规划、建设、运行、维护及其相关监督管理活动", false⟩
def check_294fc514050a_2 := route domain_294fc514050a_2
theorem rule_294fc514050a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_294fc514050a_2 p c fact other = .included ↔ territory domain_294fc514050a_2 p c ∧
    fact domain_294fc514050a_2.subject = .yes ∧ (domain_294fc514050a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_294fc514050a_2 p c fact other
example : check_294fc514050a_2 "陕西省" "榆林市" (fun _ => .yes) .no = .included := by decide
example : check_294fc514050a_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_294fc514050a_2 "陕西省" "榆林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染是指建设工程施工、道路养护与保洁、物料运输与堆放、矿产资源开发与利用等活动以及因裸露地面产生的空气颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_c17c298c4dee_2 : Domain := ⟨"陕西省", "榆林市", "扬尘污染防治及其监督管理活动", false⟩
def check_c17c298c4dee_2 := route domain_c17c298c4dee_2
theorem rule_c17c298c4dee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c17c298c4dee_2 p c fact other = .included ↔ territory domain_c17c298c4dee_2 p c ∧
    fact domain_c17c298c4dee_2.subject = .yes ∧ (domain_c17c298c4dee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c17c298c4dee_2 p c fact other
example : check_c17c298c4dee_2 "陕西省" "榆林市" (fun _ => .yes) .no = .included := by decide
example : check_c17c298c4dee_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c17c298c4dee_2 "陕西省" "榆林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_e047652abb26_2 : Domain := ⟨"陕西省", "榆林市", "的文明行为促进工作", false⟩
def check_e047652abb26_2 := route domain_e047652abb26_2
theorem rule_e047652abb26_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e047652abb26_2 p c fact other = .included ↔ territory domain_e047652abb26_2 p c ∧
    fact domain_e047652abb26_2.subject = .yes ∧ (domain_e047652abb26_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e047652abb26_2 p c fact other
example : check_e047652abb26_2 "陕西省" "榆林市" (fun _ => .yes) .no = .included := by decide
example : check_e047652abb26_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e047652abb26_2 "陕西省" "榆林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文
第十二条　在文明旅游方面，应当遵守下列文明行为规范：
（一）尊重当地风俗习惯、文化传统和宗教信仰；
（二）爱护旅游资源，保护生态环境，不得刻划、涂污或者以其他方式故意损坏景区景观和旅游设施；
（三）服从景区景点管理，不得违反规定拍照、录像，不得伤害、不得违规投喂动物等；
（四）其他文明旅游行为规范。
旅游从业人员应当诚信经营，不得欺诈强卖，不得提供有损国家利益、民族尊严、有违社会公德、有悖当地风俗习惯、文化传统、宗教信仰的商品或者服务。
分项义务 · 「在文明旅游方面，应当遵守下列文明行为规范：」
-/
def check_e047652abb26_12 := review .obligation 4
theorem rule_e047652abb26_12 (xs : List Item) :
    check_e047652abb26_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e047652abb26_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e047652abb26_12 (List.replicate 4 .yes) = .clear := by decide
example : check_e047652abb26_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_e047652abb26_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文
第十三条　在维护社区文明方面，应当遵守下列文明行为规范：
（一）邻里之间和睦相处，团结互助，依法、友善处理矛盾纠纷；
（二）不得乱搭乱建，不得乱堆乱放；
（三）使用家用电器、乐器或者进行其他家庭场所活动，应当控制音量或者采取其他有效措施，防止噪声污染；
（四）规范电动车停放充电行为，不得在建筑物内的共用通道、楼梯间、安全出口处等公共区域停放电动车或者为电动车充电，不得违反规定私拉电线（缆）为电动车充电或者电动车辆进楼入户充电；
（五）饲养犬只应当尽到管理义务，携犬出户采取系犬绳等安全措施，及时清理犬只粪便；
（六）其他维护社区文明的行为规范。
分项义务 · 「在维护社区文明方面，应当遵守下列文明行为规范：」
-/
def check_e047652abb26_13 := review .obligation 6
theorem rule_e047652abb26_13 (xs : List Item) :
    check_e047652abb26_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e047652abb26_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e047652abb26_13 (List.replicate 6 .yes) = .clear := by decide
example : check_e047652abb26_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_e047652abb26_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文
第十四条　在校园文明建设方面，应当遵守下列文明行为规范：
（一）坚持尊师重教、立德树人，养成优良校风、教风、学风；
（二）强化师德师风建设，规范教育教学行为，不得歧视、侮辱、体罚学生；
（三）弘扬中华优秀传统文化，加强学生思想品德教育、健康教育、劳动教育、节能环保教育、安全教育；
（四）落实未成年人保护法，防止校园欺凌，建设平安校园；
（五）完善校园文化设施，开展形式多样的校园文化活动；
（六）其他校园文明行为规范。
分项义务 · 「在校园文明建设方面，应当遵守下列文明行为规范：」
-/
def check_e047652abb26_14 := review .obligation 6
theorem rule_e047652abb26_14 (xs : List Item) :
    check_e047652abb26_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e047652abb26_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e047652abb26_14 (List.replicate 6 .yes) = .clear := by decide
example : check_e047652abb26_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_e047652abb26_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文
第十五条　在家庭文明建设方面，应当遵守下列文明行为规范：
（一）培育、传承和弘扬良好家风家训；
（二）孝敬长辈，关心照料老人；
（三）夫妻和睦，勤俭持家；
（四）兄弟姐妹友善关爱，相互扶助；
（五）重视家庭教育，关心爱护未成年人健康成长，教育其养成文明行为习惯；
（六）其他家庭文明行为规范。
分项义务 · 「在家庭文明建设方面，应当遵守下列文明行为规范：」
-/
def check_e047652abb26_15 := review .obligation 6
theorem rule_e047652abb26_15 (xs : List Item) :
    check_e047652abb26_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e047652abb26_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e047652abb26_15 (List.replicate 6 .yes) = .clear := by decide
example : check_e047652abb26_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_e047652abb26_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文
第十七条　在推进移风易俗，建设文明新风方面，应当遵守下列文明行为规范：
（一）喜事新办，不铺张浪费，不相互攀比，不恶俗闹婚；
（二）丧事简办，简化治丧仪式，缩短治丧时间，倡导办理丧事控制在三天以内；
（三）践行绿色殡葬，倡导采用火葬等符合节地生态要求的安葬方式；
（四）实行文明环保祭祀，不得违反规定焚烧纸钱、冥币等祭祀用品；
（五）崇尚科学，不搞封建迷信活动。
分项义务 · 「在推进移风易俗，建设文明新风方面，应当遵守下列文明行为规范：」
-/
def check_e047652abb26_17 := review .obligation 5
theorem rule_e047652abb26_17 (xs : List Item) :
    check_e047652abb26_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e047652abb26_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e047652abb26_17 (List.replicate 5 .yes) = .clear := by decide
example : check_e047652abb26_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_e047652abb26_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第二条　本条例适用于本市行政区域内无定河流域的河流、湖泊、渠道、水库等地表水体以及地下水体的污染防治。
本条例所称无定河流域指向无定河干流及其海流兔河、芦河、榆溪河、大理河、淮宁河等支流汇水的区域。
地域和事项 · 「本条例适用于本市行政区域内无定河流域的河流、湖泊、渠道、水库等地表水体以及地下水体的污染防治。」
-/
def domain_4454751c6179_2 : Domain := ⟨"陕西省", "榆林市", "无定河流域的河流、湖泊、渠道、水库等地表水体以及地下水体的污染防治", false⟩
def check_4454751c6179_2 := route domain_4454751c6179_2
theorem rule_4454751c6179_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4454751c6179_2 p c fact other = .included ↔ territory domain_4454751c6179_2 p c ∧
    fact domain_4454751c6179_2.subject = .yes ∧ (domain_4454751c6179_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4454751c6179_2 p c fact other
example : check_4454751c6179_2 "陕西省" "榆林市" (fun _ => .yes) .no = .included := by decide
example : check_4454751c6179_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4454751c6179_2 "陕西省" "榆林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第十九条　榆林市人民政府生态环境主管部门应当按照国务院生态环境主管部门的规定，根据有毒有害物质排放等情况，制定公布无定河流域的土壤污染重点监管单位名录并适时更新。
土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向生态环境主管部门报告排放情况；
（二）建立土壤、地下水污染隐患排查整治制度，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）制定、实施自行监测方案，并将监测数据报送生态环境主管部门；
（四）将贮存有毒有害物质的地下储罐信息报送生态环境主管部门。
前款规定的义务应当在排污许可证中记载。
生态环境主管部门发现土壤污染重点监管单位监测数据异常，应当及时进行调查。榆林市人民政府生态环境主管部门应当定期对土壤污染重点监管单位周边土壤、地下水进行监测。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_4454751c6179_19 := review .obligation 4
theorem rule_4454751c6179_19 (xs : List Item) :
    check_4454751c6179_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4454751c6179_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4454751c6179_19 (List.replicate 4 .yes) = .clear := by decide
example : check_4454751c6179_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_4454751c6179_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文
第十八条　市、县（市、区）公安机关交通管理部门可以根据交通安全、承载状况和停车需求科学合理施划道路停车泊位。道路停车泊位施划方案应当向社会公告，并听取周边单位和居民的意见，组织专家论证。
施划道路停车泊位应当符合下列要求：
（一）不得影响行人、车辆正常通行；
（二）不得占压盲道、绿地、窨井盖；
（三）依法严格控制总量；
（四）与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应；
（五）法律、法规规定的其他要求。
分项义务 · 「施划道路停车泊位应当符合下列要求：」
-/
def check_1e93dbdc540a_18 := review .obligation 5
theorem rule_1e93dbdc540a_18 (xs : List Item) :
    check_1e93dbdc540a_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1e93dbdc540a_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1e93dbdc540a_18 (List.replicate 5 .yes) = .clear := by decide
example : check_1e93dbdc540a_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_1e93dbdc540a_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文
第二十七条　停车场经营服务单位应当遵守下列规定：
（一）在显著位置设置统一的停车场标志牌，标明停车场名称、车位数量、开放时间、收费依据、收费标准、收费主体、服务电话和监督电话等要素；
（二）按照标准收费并出具合规票据；
（三）制定车辆停放、安全保卫、消防、防汛等管理制度；
（四）按照要求配备照明、消防、监控等设施，并确保正常使用；
（五）维护车辆停放和行驶秩序，规范设置停车标志、标线，并保持标志、标线清晰、完整；
（六）法律、法规规定的其他要求。
分项义务 · 「停车场经营服务单位应当遵守下列规定：」
-/
def check_1e93dbdc540a_27 := review .obligation 6
theorem rule_1e93dbdc540a_27 (xs : List Item) :
    check_1e93dbdc540a_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1e93dbdc540a_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1e93dbdc540a_27 (List.replicate 6 .yes) = .clear := by decide
example : check_1e93dbdc540a_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_1e93dbdc540a_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文
第三十条　机动车驾驶人停车应当遵守下列规定：
（一）在停车泊位内停放车辆并服从管理人员指挥；
（二）按照规定缴纳停车费用；
（三）不得损坏停车设施、设备；
（四）不得占用残疾人专用停车泊位或者盲道；
（五）不得占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为；
（六）不得占用、堵塞、封闭消防车通道，妨碍消防车通行；
（七）不得违法停放装载易燃易爆、有毒有害等危险物品的机动车；
（八）法律、法规规定的其他要求。
分项义务 · 「机动车驾驶人停车应当遵守下列规定：」
-/
def check_1e93dbdc540a_30 := review .obligation 8
theorem rule_1e93dbdc540a_30 (xs : List Item) :
    check_1e93dbdc540a_30 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1e93dbdc540a_30 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1e93dbdc540a_30 (List.replicate 8 .yes) = .clear := by decide
example : check_1e93dbdc540a_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_1e93dbdc540a_30 (List.replicate 7 .no) = .wrongCount := by decide

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文
第二条　本规定适用于本市行政区域内气象灾害防御重点单位的确定、气象灾害防御和监督检查等气象安全管理活动。
本规定所称气象灾害防御重点单位（以下简称重点单位），是指易遭受暴雨（雪）、雷电、大风、干旱、冰雹、沙尘暴、寒潮、霜冻、低温、大雾、高温、冰冻、冻雨等气象灾害的影响，并可能造成较大人员伤亡、财产损失或者发生较严重安全事故的单位。
地域和事项 · 「本规定适用于本市行政区域内气象灾害防御重点单位的确定、气象灾害防御和监督检查等气象安全管理活动。」
-/
def domain_bfac67d6177d_2 : Domain := ⟨"陕西省", "榆林市", "气象灾害防御重点单位的确定、气象灾害防御和监督检查等气象安全管理活动", false⟩
def check_bfac67d6177d_2 := route domain_bfac67d6177d_2
theorem rule_bfac67d6177d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bfac67d6177d_2 p c fact other = .included ↔ territory domain_bfac67d6177d_2 p c ∧
    fact domain_bfac67d6177d_2.subject = .yes ∧ (domain_bfac67d6177d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bfac67d6177d_2 p c fact other
example : check_bfac67d6177d_2 "陕西省" "榆林市" (fun _ => .yes) .no = .included := by decide
example : check_bfac67d6177d_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bfac67d6177d_2 "陕西省" "榆林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文
第五条　市、县（市、区）人民政府相关部门应当依法履行下列职责：
（一）环境卫生主管部门负责生活垃圾分类工作的组织协调、检查指导和监督管理；
（二）发展和改革部门负责将生活垃圾分类工作纳入国民经济和社会发展规划，推进生活垃圾分类收运及处理设施建设相关项目的立项审批等工作；
（三）自然资源规划部门负责生活垃圾处理终端设施建设项目选址调规工作，解决项目建设用地问题，规划设置中心城区新建商业开发项目及居民小区生活垃圾分类设施；
（四）生态环境部门监督、指导生活垃圾处置污染防治工作，负责制定有害垃圾处理处置管理规范，加强处置过程中的环境监管工作，加快推进有害生活垃圾处置体系建设；
（五）住房和城乡建设部门负责监督、指导物业服务企业做好生活垃圾分类工作；
（六）市场监督管理部门负责监督、指导企业做好限制商品过度包装的工作，指导农贸市场、餐饮行业、药店、医疗器械销售门店等场所做好生活垃圾分类工作；
（七）商务部门负责监督、指导商贸物流行业、商业综合体、大型超市等做好生活垃圾分类工作，推进再生资源回收体系建设。
财政、教育、工信、交通运输、农业农村、文化旅游、卫生健康、邮政管理等部门在各自职责范围内，共同做好生活垃圾分类监督管理工作。
分项义务 · 「市、县（市、区）人民政府相关部门应当依法履行下列职责：」
-/
def check_470d261d03ac_5 := review .obligation 7
theorem rule_470d261d03ac_5 (xs : List Item) :
    check_470d261d03ac_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_470d261d03ac_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_470d261d03ac_5 (List.replicate 7 .yes) = .clear := by decide
example : check_470d261d03ac_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_470d261d03ac_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文
第十六条　生活垃圾分类投放管理责任主体应当履行下列责任：
（一）制定生活垃圾分类日常管理制度；
（二）开展生活垃圾分类知识宣传，普及分类投放知识；
（三）合理确定不同类别生活垃圾的投放时间、地点，组织责任区域内的分类收集工作，建立管理台账，记录区域内不同类别生活垃圾的产量、流向等情况；
（四）依据相关规定，结合生活垃圾产量、投放模式，合理设置生活垃圾分类收集点，配备分类收集容器，并保持收集容器完好和整洁；现有生活垃圾分类投放收集设施不符合生活垃圾分类标准的，应当予以改造；收集容器出现破旧、污损、溢出或者数量不足的，应当及时维修、更换、清洗或者补充；
（五）引导、监督单位和个人分类投放生活垃圾，纠正不按照分类标准投放、混合已分类生活垃圾的行为；
（六）将分类投放的生活垃圾交由符合规定的单位收集、运输；
（七）国家、省和本市的其他规定。
分项义务 · 「生活垃圾分类投放管理责任主体应当履行下列责任：」
-/
def check_470d261d03ac_16 := review .obligation 7
theorem rule_470d261d03ac_16 (xs : List Item) :
    check_470d261d03ac_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_470d261d03ac_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_470d261d03ac_16 (List.replicate 7 .yes) = .clear := by decide
example : check_470d261d03ac_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_470d261d03ac_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文
第二条　本条例适用于本市行政区域内取水、供水、用水、排水等各环节的节约用水及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内取水、供水、用水、排水等各环节的节约用水及其监督管理活动。」
-/
def domain_749cf656eb43_2 : Domain := ⟨"陕西省", "榆林市", "取水、供水、用水、排水等各环节的节约用水及其监督管理活动", false⟩
def check_749cf656eb43_2 := route domain_749cf656eb43_2
theorem rule_749cf656eb43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_749cf656eb43_2 p c fact other = .included ↔ territory domain_749cf656eb43_2 p c ∧
    fact domain_749cf656eb43_2.subject = .yes ∧ (domain_749cf656eb43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_749cf656eb43_2 p c fact other
example : check_749cf656eb43_2 "陕西省" "榆林市" (fun _ => .yes) .no = .included := by decide
example : check_749cf656eb43_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_749cf656eb43_2 "陕西省" "榆林市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文
第五条　市、县(市、区)人民政府水行政主管部门负责本行政区域内节约用水监督管理工作，履行下列职责：
（一）组织编制并监督实施节约用水规划和年度计划，实施水资源消耗总量和强度双控管理、计划用水和定额管理等制度；
（二）指导和推动节水型社会建设；
（三）指导煤炭矿井水、再生水等非常规水开发利用工作；
（四）组织开展节约用水宣传教育、科学研究和技术推广；
（五）法律、法规等规定的其他职责。
市、县(市、区)发展和改革、住房和城乡建设、生态环境、工业和信息化、农业农村、财政等部门，应当依照各自职责共同做好节约用水相关工作。
分项义务 · 「市、县(市、区)人民政府水行政主管部门负责本行政区域内节约用水监督管理工作，履行下列职责：」
-/
def check_749cf656eb43_5 := review .obligation 5
theorem rule_749cf656eb43_5 (xs : List Item) :
    check_749cf656eb43_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_749cf656eb43_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_749cf656eb43_5 (List.replicate 5 .yes) = .clear := by decide
example : check_749cf656eb43_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_749cf656eb43_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文
第十七条　计划用水单位有下列情形之一的，水行政主管部门应当核减其年计划用水总量：
（一）用水水平未达到用水定额标准的；
（二）使用国家明令淘汰的用水技术、工艺、设备或者产品的；
（三）具备利用雨水、再生水等非常规水源条件而不利用的；
（四）未按规定进行水平衡测试或者不接受水行政主管部门监督管理的；
（五）其他严重浪费水行为的。
因重大旱情或者突发水污染事件等原因无法满足正常供水的，市、县（市、区）人民政府水行政主管部门应当制定应急用水方案，经本级人民政府批准后，可以核减计划用水单位的计划用水量。影响解除后，应当即时恢复原用水状况。
列举情形之一 · 「计划用水单位有下列情形之一的，水行政主管部门应当核减其年计划用水总量：」
-/
def check_749cf656eb43_17 := review .alternative 5
theorem rule_749cf656eb43_17 (xs : List Item) :
    check_749cf656eb43_17 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_749cf656eb43_17 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_749cf656eb43_17 (List.replicate 5 .no) = .clear := by decide
example : check_749cf656eb43_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_749cf656eb43_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文
第二条　本市行政区域内陕北民歌的保护传承、创新发展、传播交流及其监督管理等活动，适用本条例。
本条例所称陕北民歌，是指流传于陕西省北部地区各类民间歌曲的统称。主要包括信天游、小调、号子等。
地域和事项 · 「本市行政区域内陕北民歌的保护传承、创新发展、传播交流及其监督管理等活动，适用本条例。」
-/
def domain_ec45eede29ec_2 : Domain := ⟨"陕西省", "榆林市", "陕北民歌的保护传承、创新发展、传播交流及其监督管理等活动", false⟩
def check_ec45eede29ec_2 := route domain_ec45eede29ec_2
theorem rule_ec45eede29ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec45eede29ec_2 p c fact other = .included ↔ territory domain_ec45eede29ec_2 p c ∧
    fact domain_ec45eede29ec_2.subject = .yes ∧ (domain_ec45eede29ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec45eede29ec_2 p c fact other
example : check_ec45eede29ec_2 "陕西省" "榆林市" (fun _ => .yes) .no = .included := by decide
example : check_ec45eede29ec_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec45eede29ec_2 "陕西省" "榆林市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
