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

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文
第十六条　饲养犬只应当遵守下列规定：
（一）不得放任犬只恐吓他人；
（二）不得驱使犬只伤害他人；
（三）不得遗弃、虐待犬只；
（四）携带犬只出户时，避开市民出行高峰时段和人员密集区域，主动避让他人；
（五）不得携带犬只乘坐公共交通工具，乘坐出租车、网约车的，须征得驾驶员以及同乘人员的同意，并采取安全防护措施；
（六）一般管理区内，攻击性强的烈性犬圈养或者拴养，其他犬只提倡拴养；
（七）重点管理区内，个人饲养的犬只在住（居）所内饲养，单位饲养的犬只圈养或者拴养；
（八）重点管理区内携带犬只出户时，为犬只佩戴嘴套和识别标识，由完全民事行为能力人使用牵引带牵领，牵引带不得超过150厘米；
（九）携带犬只乘坐电梯时，采取为犬只佩戴嘴套、怀抱犬只、将犬只装入犬袋（笼）等措施；
（十）携带犬只出户时，及时清除犬只排泄物；
（十一）因犬吠等干扰他人正常生活的，及时采取有效措施予以处理；
（十二）法律法规的其他规定。
分项义务 · 「饲养犬只应当遵守下列规定：」
-/
def check_72b2bba249e7_16 := review .obligation 12
theorem rule_72b2bba249e7_16 (xs : List Item) :
    check_72b2bba249e7_16 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_72b2bba249e7_16 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_72b2bba249e7_16 (List.replicate 12 .yes) = .clear := by decide
example : check_72b2bba249e7_16 (List.replicate 12 .unknown) = .pending := by decide
example : check_72b2bba249e7_16 (List.replicate 11 .no) = .wrongCount := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文
第二条　本条例适用于本市行政区域内农村供水用水及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内农村供水用水及其相关管理活动。」
-/
def domain_0f646405c291_2 : Domain := ⟨"陕西省", "延安市", "农村供水用水及其相关管理活动", false⟩
def check_0f646405c291_2 := route domain_0f646405c291_2
theorem rule_0f646405c291_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f646405c291_2 p c fact other = .included ↔ territory domain_0f646405c291_2 p c ∧
    fact domain_0f646405c291_2.subject = .yes ∧ (domain_0f646405c291_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f646405c291_2 p c fact other
example : check_0f646405c291_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_0f646405c291_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f646405c291_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文
第二十三条　用水户应当履行下列义务：
（一）按时交纳水费，不得拖欠或者拒付；
（二）不得擅自改变用水性质；
（三）不得盗用或者擅自向其他单位和个人转供用水；
（四）不得在公共供水管道上直接装泵抽水；
（五）负责户内供水设施设备的管护；
（六）变更或者终止用水，应当到供水单位办理相关手续；
（七）法律法规规定的其他义务。
分项义务 · 「用水户应当履行下列义务：」
-/
def check_0f646405c291_23 := review .obligation 7
theorem rule_0f646405c291_23 (xs : List Item) :
    check_0f646405c291_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0f646405c291_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0f646405c291_23 (List.replicate 7 .yes) = .clear := by decide
example : check_0f646405c291_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_0f646405c291_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文
第二条　本市行政区域内农村集体聚餐食品安全监督管理活动，适用本条例。
本条例所称的农村集体聚餐，是指农村居民在家庭或者非餐饮经营场所举办一次五十人以上的，主要由举办者自行承担或者委托他人承办加工烹饪的聚餐活动。
地域和事项 · 「本市行政区域内农村集体聚餐食品安全监督管理活动，适用本条例。」
-/
def domain_0cfe4cb3aca7_2 : Domain := ⟨"陕西省", "延安市", "农村集体聚餐食品安全监督管理活动", false⟩
def check_0cfe4cb3aca7_2 := route domain_0cfe4cb3aca7_2
theorem rule_0cfe4cb3aca7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0cfe4cb3aca7_2 p c fact other = .included ↔ territory domain_0cfe4cb3aca7_2 p c ∧
    fact domain_0cfe4cb3aca7_2.subject = .yes ∧ (domain_0cfe4cb3aca7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0cfe4cb3aca7_2 p c fact other
example : check_0cfe4cb3aca7_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_0cfe4cb3aca7_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0cfe4cb3aca7_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文
第十二条　食品加工制作人员应当遵守下列规定：
（一）操作时穿戴清洁的工作衣帽，佩戴口罩，头发不外露，不留长指甲，不涂指甲油；
（二）操作前洗净手部，操作过程中保持手部清洁，接触不洁物品后重新洗净手部；
（三）规范使用天然气灶、液化气灶、电加热设备等炊事灶具，防止漏气、漏电；
（四）其他需要遵守的规定。
分项义务 · 「食品加工制作人员应当遵守下列规定：」
-/
def check_0cfe4cb3aca7_12 := review .obligation 4
theorem rule_0cfe4cb3aca7_12 (xs : List Item) :
    check_0cfe4cb3aca7_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0cfe4cb3aca7_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0cfe4cb3aca7_12 (List.replicate 4 .yes) = .clear := by decide
example : check_0cfe4cb3aca7_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_0cfe4cb3aca7_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文
第二条　本条例适用于本市行政区域内大气污染防治活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治活动。」
-/
def domain_9baf11b4df71_2 : Domain := ⟨"陕西省", "延安市", "大气污染防治活动", false⟩
def check_9baf11b4df71_2 := route domain_9baf11b4df71_2
theorem rule_9baf11b4df71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9baf11b4df71_2 p c fact other = .included ↔ territory domain_9baf11b4df71_2 p c ∧
    fact domain_9baf11b4df71_2.subject = .yes ∧ (domain_9baf11b4df71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9baf11b4df71_2 p c fact other
example : check_9baf11b4df71_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_9baf11b4df71_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9baf11b4df71_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文
第十二条　安塞腰鼓代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）参与理论研究；
（三）妥善保管相关实物、资料；
（四）配合有关部门开展调查和记录；
（五）参加宣传、展示、展演和交流等公益性活动。
分项义务 · 「安塞腰鼓代表性传承人应当履行下列义务：」
-/
def check_dc808ef86621_12 := review .obligation 5
theorem rule_dc808ef86621_12 (xs : List Item) :
    check_dc808ef86621_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dc808ef86621_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dc808ef86621_12 (List.replicate 5 .yes) = .clear := by decide
example : check_dc808ef86621_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_dc808ef86621_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文
第二十五条　革命旧址建设控制地带内的建设活动，应当符合下列规定：
（一）市区建筑类革命旧址建设控制地带内的建筑密度应当控制在15％以下，田野遗址类革命旧址建设控制地带内的建筑密度应当控制在5％以下；
（二）与建筑类革命旧址相协调、具有保护价值的民居窑洞类建筑高度应当控制在4米(一层)以内，两坡顶建筑高度应当控制在6米(一层)以内；
（三）田野遗址类革命旧址建设控制地带内的建设活动，应当避免因地面和高程变化对革命旧址历史风貌的影响；
（四）法律、法规规定的其他要求。
分项义务 · 「革命旧址建设控制地带内的建设活动，应当符合下列规定：」
-/
def check_424ec1f04578_25 := review .obligation 4
theorem rule_424ec1f04578_25 (xs : List Item) :
    check_424ec1f04578_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_424ec1f04578_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_424ec1f04578_25 (List.replicate 4 .yes) = .clear := by decide
example : check_424ec1f04578_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_424ec1f04578_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文
第二条　本条例适用于本市行政区域内海绵城市的规划建设、运营维护及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划建设、运营维护及其监督管理等活动。」
-/
def domain_4c81fa3ef5d0_2 : Domain := ⟨"陕西省", "延安市", "海绵城市的规划建设、运营维护及其监督管理等活动", false⟩
def check_4c81fa3ef5d0_2 := route domain_4c81fa3ef5d0_2
theorem rule_4c81fa3ef5d0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c81fa3ef5d0_2 p c fact other = .included ↔ territory domain_4c81fa3ef5d0_2 p c ∧
    fact domain_4c81fa3ef5d0_2.subject = .yes ∧ (domain_4c81fa3ef5d0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c81fa3ef5d0_2 p c fact other
example : check_4c81fa3ef5d0_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_4c81fa3ef5d0_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c81fa3ef5d0_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文
第二条　本市行政区域内从事苹果种植、加工、经营以及为其提供相关服务活动，适用本条例。
地域和事项 · 「本市行政区域内从事苹果种植、加工、经营以及为其提供相关服务活动，适用本条例。」
-/
def domain_3cef652fa6bf_2 : Domain := ⟨"陕西省", "延安市", "从事苹果种植、加工、经营以及为其提供相关服务活动", false⟩
def check_3cef652fa6bf_2 := route domain_3cef652fa6bf_2
theorem rule_3cef652fa6bf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3cef652fa6bf_2 p c fact other = .included ↔ territory domain_3cef652fa6bf_2 p c ∧
    fact domain_3cef652fa6bf_2.subject = .yes ∧ (domain_3cef652fa6bf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3cef652fa6bf_2 p c fact other
example : check_3cef652fa6bf_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_3cef652fa6bf_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3cef652fa6bf_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文
第十五条　中介服务机构、从业人员不得有下列行为：
（一）未经依法登记擅自开展中介服务；
（二）违反法律法规规定聘用无执业资格人员执业；
（三）通过分解收费项目、重复收费、扩大收费范围、减少服务内容等方式变相提高收费；
（四）伪造检验结果、出具虚假证明或报告；
（五）采取欺诈、胁迫、贿赂等不正当手段承揽业务；
（六）泄露国家秘密、商业秘密、技术秘密及个人隐私；
（七）法律法规规定的其他行为。
中介服务机构及其从业人员违反本规定的，由行业主管部门或者其他执法部门依法处置；构成犯罪的，依法追究刑事责任。
分项禁止 · 「中介服务机构、从业人员不得有下列行为：」
-/
def check_46148f3ee559_15 := review .prohibition 7
theorem rule_46148f3ee559_15 (xs : List Item) :
    check_46148f3ee559_15 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_46148f3ee559_15 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_46148f3ee559_15 (List.replicate 7 .no) = .clear := by decide
example : check_46148f3ee559_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_46148f3ee559_15 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文
第二条　本市行政区域内陕北民歌的保护传承、创新发展、传播交流及其监督管理等活动，适用本条例。
本条例所称陕北民歌，是指流传于陕西省北部地区各类民间歌曲的统称。主要包括信天游、小调、号子等。
地域和事项 · 「本市行政区域内陕北民歌的保护传承、创新发展、传播交流及其监督管理等活动，适用本条例。」
-/
def domain_b33a8b7e0bf3_2 : Domain := ⟨"陕西省", "延安市", "陕北民歌的保护传承、创新发展、传播交流及其监督管理等活动", false⟩
def check_b33a8b7e0bf3_2 := route domain_b33a8b7e0bf3_2
theorem rule_b33a8b7e0bf3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b33a8b7e0bf3_2 p c fact other = .included ↔ territory domain_b33a8b7e0bf3_2 p c ∧
    fact domain_b33a8b7e0bf3_2.subject = .yes ∧ (domain_b33a8b7e0bf3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b33a8b7e0bf3_2 p c fact other
example : check_b33a8b7e0bf3_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_b33a8b7e0bf3_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b33a8b7e0bf3_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文
第十条　陕北民歌国家级非物质文化遗产项目保护单位具体承担陕北民歌的保护传承发展工作，履行下列职责：
（一）收集与陕北民歌相关的实物、资料，并登记、整理、建档；
（二）推荐陕北民歌代表性传承人；
（三）保护与陕北民歌相关的场所；
（四）开展陕北民歌创作、传承、传播等活动；
（五）为陕北民歌的传承及相关活动提供必要条件；
（六）定期报告项目保护实施情况，并接受监督。
分项义务 · 「陕北民歌国家级非物质文化遗产项目保护单位具体承担陕北民歌的保护传承发展工作，履行下列职责：」
-/
def check_b33a8b7e0bf3_10 := review .obligation 6
theorem rule_b33a8b7e0bf3_10 (xs : List Item) :
    check_b33a8b7e0bf3_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b33a8b7e0bf3_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b33a8b7e0bf3_10 (List.replicate 6 .yes) = .clear := by decide
example : check_b33a8b7e0bf3_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_b33a8b7e0bf3_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文
第十五条　市、县（市、区）人民政府及其有关部门应当依法认定陕北民歌代表性传承人，建立健全代表性传承人管理体系，对陕北民歌代表性传承人给予场所、经费等支持，保障其开展传承传播活动。
陕北民歌代表性传承人应当履行下列义务：
（一）开展授徒、传艺、展演等传承活动；
（二）配合文化和旅游主管部门及其他有关部门进行资源调查；
（三）妥善保存相关实物和资料；
（四）参与陕北民歌公益性宣传。
文化和旅游主管部门应当每年对陕北民歌代表性传承人进行考评，考评结果作为对代表性传承人发放补助、晋级、奖励、取消资格等的重要依据。
分项义务 · 「陕北民歌代表性传承人应当履行下列义务：」
-/
def check_b33a8b7e0bf3_15 := review .obligation 4
theorem rule_b33a8b7e0bf3_15 (xs : List Item) :
    check_b33a8b7e0bf3_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b33a8b7e0bf3_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b33a8b7e0bf3_15 (List.replicate 4 .yes) = .clear := by decide
example : check_b33a8b7e0bf3_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_b33a8b7e0bf3_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第二条　本市行政区域内集中供热的规划、建设、经营、使用和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内集中供热的规划、建设、经营、使用和管理等活动，适用本条例。」
-/
def domain_670cafe70ca9_2 : Domain := ⟨"陕西省", "延安市", "集中供热的规划、建设、经营、使用和管理等活动", false⟩
def check_670cafe70ca9_2 := route domain_670cafe70ca9_2
theorem rule_670cafe70ca9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_670cafe70ca9_2 p c fact other = .included ↔ territory domain_670cafe70ca9_2 p c ∧
    fact domain_670cafe70ca9_2.subject = .yes ∧ (domain_670cafe70ca9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_670cafe70ca9_2 p c fact other
example : check_670cafe70ca9_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_670cafe70ca9_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_670cafe70ca9_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文
第四条　市城市管理执法部门是市集中供热行政主管部门，县（市、区）人民政府应当根据管理职责确定本行政区域内的集中供热行政主管部门。
集中供热行政主管部门主要履行下列职责：
（一）制定集中供热管理相关政策、规范；
（二）落实集中供热联席会议的决定；
（三）开展集中供热宣传和培训；
（四）监督检查供热企业的运营活动；
（五）规范用户用热行为；
（六）开展集中供热执法检查，依法查处影响供热设施安全的行为；
（七）法律法规规定的其他职责。
分项义务 · 「集中供热行政主管部门主要履行下列职责：」
-/
def check_670cafe70ca9_4 := review .obligation 7
theorem rule_670cafe70ca9_4 (xs : List Item) :
    check_670cafe70ca9_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_670cafe70ca9_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_670cafe70ca9_4 (List.replicate 7 .yes) = .clear := by decide
example : check_670cafe70ca9_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_670cafe70ca9_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第十条　公民、法人和其他组织可以对某项非物质文化遗产向县级以上人民政府及其文化主管部门提出列入非物质文化遗产代表性项目名录的建议。
县级非物质文化遗产保护单位可以向县（市、区）文化主管部门推荐县级非物质文化遗产代表性项目。
县（市、区）人民政府、市直非物质文化遗产保护单位可以向市文化主管部门推荐市级非物质文化遗产代表性项目。
提出建议或者推荐时应当提交下列材料：
（一）项目介绍，包括项目的名称、历史、现状和价值；
（二）传承情况介绍，包括传承范围、传承谱系、传承人的技艺水平、传承活动的社会影响；
（三）保护要求，包括保护应当达到的目标和采取的措施、步骤、管理制度；
（四）有助于说明项目的实物、图片、音像等资料。
分项义务 · 「提出建议或者推荐时应当提交下列材料：」
-/
def check_1a8d9de1585a_10 := review .obligation 4
theorem rule_1a8d9de1585a_10 (xs : List Item) :
    check_1a8d9de1585a_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1a8d9de1585a_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1a8d9de1585a_10 (List.replicate 4 .yes) = .clear := by decide
example : check_1a8d9de1585a_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_1a8d9de1585a_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第十四条　列入非物质文化遗产代表性项目名录的项目，同级文化主管部门应当确定项目保护单位。保护单位应当具备实施保护规划和开展传承、传播的能力，并履行下列职责：
（一）依据项目保护规划制定并实施年度保护计划；
（二）收集实物、资料，并登记、整理、建档；
（三）为传承及相关活动提供必要条件和保障；
（四）保护相关场所；
（五）积极开展传承、传播、展示、交流和利用活动；
（六）按规定使用保护资金；
（七）推荐本项目代表性传承人，支持其开展传承活动；
（八）定期报告项目保护实施情况。
分项义务 · 「保护单位应当具备实施保护规划和开展传承、传播的能力，并履行下列职责：」
-/
def check_1a8d9de1585a_14 := review .obligation 8
theorem rule_1a8d9de1585a_14 (xs : List Item) :
    check_1a8d9de1585a_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1a8d9de1585a_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1a8d9de1585a_14 (List.replicate 8 .yes) = .clear := by decide
example : check_1a8d9de1585a_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_1a8d9de1585a_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第十六条　市、县（市、区）文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人。申请或者被推荐为非物质文化遗产代表性传承人，应当符合下列条件：
（一）爱国敬业，遵纪守法，德艺双馨；
（二）长期从事某项非物质文化遗产传承实践，熟练掌握其传承的非物质文化遗产代表性项目知识和技艺；
（三）在特定领域或者行业内具有代表性，并在一定区域具有较大影响；
（四）本地户籍人员，或者长期居住在本行政区域内且对本地非物质文化遗产工作具有突出贡献、广泛影响的非本地户籍人员；
（五）具备传习、传播的身体条件。
从事非物质文化遗产资料收集、整理和研究的工作人员不得认定为非物质文化遗产代表性传承人。
分项义务 · 「申请或者被推荐为非物质文化遗产代表性传承人，应当符合下列条件：」
-/
def check_1a8d9de1585a_16 := review .obligation 5
theorem rule_1a8d9de1585a_16 (xs : List Item) :
    check_1a8d9de1585a_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1a8d9de1585a_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1a8d9de1585a_16 (List.replicate 5 .yes) = .clear := by decide
example : check_1a8d9de1585a_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_1a8d9de1585a_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第十七条　公民、法人和其他组织可以向所在地县级文化主管部门提出非物质文化遗产代表性传承人申请；项目保护单位可以向文化主管部门推荐该项目代表性传承人，但应当征得被推荐人同意。提出申请或者推荐时应当提交下列材料：
（一）基本情况；
（二）传承谱系或者师承脉络、学习与实践经历；
（三）所掌握的知识和技艺特点、成就及相关证明；
（四）持有该项目的相关实物、资料等情况；
（五）志愿从事非物质文化遗产传承活动，履行代表性传承人相关义务的声明；
（六）授徒传艺、参与社会公益活动等其他有助于说明申请人代表性和影响力的材料。
分项义务 · 「提出申请或者推荐时应当提交下列材料：」
-/
def check_1a8d9de1585a_17 := review .obligation 6
theorem rule_1a8d9de1585a_17 (xs : List Item) :
    check_1a8d9de1585a_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1a8d9de1585a_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1a8d9de1585a_17 (List.replicate 6 .yes) = .clear := by decide
example : check_1a8d9de1585a_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_1a8d9de1585a_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文
第十九条　非物质文化遗产代表性传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）妥善保存相关实物、资料；
（三）配合文化主管部门及其他有关部门进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性展示、展演、传习、传播等活动。
分项义务 · 「非物质文化遗产代表性传承人应当履行下列义务：」
-/
def check_1a8d9de1585a_19 := review .obligation 4
theorem rule_1a8d9de1585a_19 (xs : List Item) :
    check_1a8d9de1585a_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1a8d9de1585a_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1a8d9de1585a_19 (List.replicate 4 .yes) = .clear := by decide
example : check_1a8d9de1585a_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_1a8d9de1585a_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文
第二条　本条例适用于本市行政区域内魏长城的保护、管理、传承、利用等活动。
本条例所称魏长城，是指位于今富县、黄陵县、黄龙县等区域内战国时期魏国修筑的长城遗存，包括墙体、敌台、烽火台以及相关设施。
魏长城保护范围和建设控制地带，按照省人民政府公布的范围执行。
地域和事项 · 「本条例适用于本市行政区域内魏长城的保护、管理、传承、利用等活动。」
-/
def domain_e7cd2e14b1ae_2 : Domain := ⟨"陕西省", "延安市", "魏长城的保护、管理、传承、利用等活动", false⟩
def check_e7cd2e14b1ae_2 := route domain_e7cd2e14b1ae_2
theorem rule_e7cd2e14b1ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7cd2e14b1ae_2 p c fact other = .included ↔ territory domain_e7cd2e14b1ae_2 p c ∧
    fact domain_e7cd2e14b1ae_2.subject = .yes ∧ (domain_e7cd2e14b1ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7cd2e14b1ae_2 p c fact other
example : check_e7cd2e14b1ae_2 "陕西省" "延安市" (fun _ => .yes) .no = .included := by decide
example : check_e7cd2e14b1ae_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7cd2e14b1ae_2 "陕西省" "延安市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
