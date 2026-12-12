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

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文
第二条　本市行政区域内开展的公共卫生服务活动，适用本条例。
本条例所称公共卫生服务，是指政府主导，社会力量参与，为满足城乡居民公共卫生需求，提高全民健康水平提供的公益性公共卫生产品、卫生服务以及其他相关活动。
地域和事项 · 「本市行政区域内开展的公共卫生服务活动，适用本条例。」
-/
def domain_e6dcb20bf463_2 : Domain := ⟨"河北省", "廊坊市", "开展的公共卫生服务活动", false⟩
def check_e6dcb20bf463_2 := route domain_e6dcb20bf463_2
theorem rule_e6dcb20bf463_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6dcb20bf463_2 p c fact other = .included ↔ territory domain_e6dcb20bf463_2 p c ∧
    fact domain_e6dcb20bf463_2.subject = .yes ∧ (domain_e6dcb20bf463_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6dcb20bf463_2 p c fact other
example : check_e6dcb20bf463_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_e6dcb20bf463_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6dcb20bf463_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第十九条　养犬人饲养犬只，应当遵守下列规定：
（一）禁止占用住宅小区楼道、通道、绿化带等公共区域饲养犬只；
（二）不得影响他人正常生活，犬吠影响他人时，应当采取有效措施予以制止；
（三）禁止放任犬只恐吓他人或者驱使犬只伤害他人；
（四）禁止影响环境卫生；
（五）禁止虐待、遗弃饲养的犬只；
（六）法律、法规的其他规定。
分项义务 · 「养犬人饲养犬只，应当遵守下列规定：」
-/
def check_c37eababe586_19 := review .obligation 6
theorem rule_c37eababe586_19 (xs : List Item) :
    check_c37eababe586_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c37eababe586_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c37eababe586_19 (List.replicate 6 .yes) = .clear := by decide
example : check_c37eababe586_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_c37eababe586_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第二十条　重点管理区内，养犬人携带犬只外出的，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）由完全民事行为能力人使用两米以内的束犬绳（链）牵领犬只，或者怀抱、装入犬袋犬笼，必要时采取收紧束犬绳（链）等防止伤害他人的有效措施；
（三）主动避让老年人、残疾人、孕妇和儿童；
（四）乘坐电梯或者上下楼梯的，应当为犬只佩戴嘴套，避开高峰时间并主动避让他人；
（五）携犬出户时，应当携带清除犬只粪便物品，即时清除犬只粪便；
（六）不得乘坐公共汽车等公共交通工具，乘坐出租汽车等小型交通工具的，应当征得驾驶人同意；
（七）法律、法规的其他规定。
单位饲养的护卫犬只不得离开护卫场所。因免疫、登记、诊疗等原因确需离开护卫场所的，养犬人应当将犬只装入犬袋犬笼。
分项义务 · 「重点管理区内，养犬人携带犬只外出的，应当遵守下列规定：」
-/
def check_c37eababe586_20 := review .obligation 7
theorem rule_c37eababe586_20 (xs : List Item) :
    check_c37eababe586_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c37eababe586_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c37eababe586_20 (List.replicate 7 .yes) = .clear := by decide
example : check_c37eababe586_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_c37eababe586_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文
第二条　本市行政区域内养老机构的建设服务、运营管理及其监督检查活动，适用本条例。
本条例所称养老机构是指依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构。养老机构包括营利性养老机构和非营利性养老机构。
地域和事项 · 「本市行政区域内养老机构的建设服务、运营管理及其监督检查活动，适用本条例。」
-/
def domain_33cafc872240_2 : Domain := ⟨"河北省", "廊坊市", "养老机构的建设服务、运营管理及其监督检查活动", false⟩
def check_33cafc872240_2 := route domain_33cafc872240_2
theorem rule_33cafc872240_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_33cafc872240_2 p c fact other = .included ↔ territory domain_33cafc872240_2 p c ∧
    fact domain_33cafc872240_2.subject = .yes ∧ (domain_33cafc872240_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_33cafc872240_2 p c fact other
example : check_33cafc872240_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_33cafc872240_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_33cafc872240_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文
第十条　养老机构办理备案，应当向民政部门提交备案申请书、养老机构登记证书、符合本条例第四条要求的承诺书等材料，并对真实性负责。
备案申请书应当包括下列内容：
（一）养老机构基本情况，包括名称、住所、法定代表人或者主要负责人信息等；
（二）服务场所权属；
（三）养老床位数量；
（四）服务设施面积；
（五）联系人和联系方式。
民政部门应当加强信息化建设，逐步实现网上备案。
分项义务 · 「备案申请书应当包括下列内容：」
-/
def check_33cafc872240_10 := review .obligation 5
theorem rule_33cafc872240_10 (xs : List Item) :
    check_33cafc872240_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_33cafc872240_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_33cafc872240_10 (List.replicate 5 .yes) = .clear := by decide
example : check_33cafc872240_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_33cafc872240_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文
第二条　本条例适用于本市行政区域内的农村人居环境治理及其有关活动。
本条例所称农村人居环境治理，是指以垃圾治理、生活污水治理、厕所改造与粪污治理、村容村貌治理等为主要内容，对农村人居环境进行规划、建设、管理和监督等活动。
地域和事项 · 「本条例适用于本市行政区域内的农村人居环境治理及其有关活动。」
-/
def domain_863980df5f08_2 : Domain := ⟨"河北省", "廊坊市", "的农村人居环境治理及其有关活动", false⟩
def check_863980df5f08_2 := route domain_863980df5f08_2
theorem rule_863980df5f08_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_863980df5f08_2 p c fact other = .included ↔ territory domain_863980df5f08_2 p c ∧
    fact domain_863980df5f08_2.subject = .yes ∧ (domain_863980df5f08_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_863980df5f08_2 p c fact other
example : check_863980df5f08_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_863980df5f08_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_863980df5f08_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文
第十八条　任何单位和个人都应当自觉维护水体清洁，不得实施下列行为：
（一）向村庄道路、河道、沟渠、坑塘或者其他公共场所排放生活污水；
（二）损毁污水管网或者生活污水处理设施；
（三）其他影响水体清洁的行为。
分项禁止 · 「任何单位和个人都应当自觉维护水体清洁，不得实施下列行为：」
-/
def check_863980df5f08_18 := review .prohibition 3
theorem rule_863980df5f08_18 (xs : List Item) :
    check_863980df5f08_18 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_863980df5f08_18 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_863980df5f08_18 (List.replicate 3 .no) = .clear := by decide
example : check_863980df5f08_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_863980df5f08_18 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文
第二十四条　任何单位和个人不得实施下列行为：
（一）擅自拆除、占用公共厕所；
（二）破坏、损毁公共厕所设施设备；
（三）擅自改变公共厕所使用性质和用途；
（四）非法排放、倾倒厕所粪污；
（五）其他影响公厕清洁卫生的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_863980df5f08_24 := review .prohibition 5
theorem rule_863980df5f08_24 (xs : List Item) :
    check_863980df5f08_24 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_863980df5f08_24 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_863980df5f08_24 (List.replicate 5 .no) = .clear := by decide
example : check_863980df5f08_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_863980df5f08_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文
第二条　本条例适用于本市行政区域内农村公路的规划、建设、管理、养护和运营及其相关活动。
本条例所称农村公路，是指纳入农村公路规划，并按照国家和省公路工程技术标准修建的县道、乡道、村道及其附属设施。
地域和事项 · 「本条例适用于本市行政区域内农村公路的规划、建设、管理、养护和运营及其相关活动。」
-/
def domain_3fee6be7c462_2 : Domain := ⟨"河北省", "廊坊市", "农村公路的规划、建设、管理、养护和运营及其相关活动", false⟩
def check_3fee6be7c462_2 := route domain_3fee6be7c462_2
theorem rule_3fee6be7c462_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3fee6be7c462_2 p c fact other = .included ↔ territory domain_3fee6be7c462_2 p c ∧
    fact domain_3fee6be7c462_2.subject = .yes ∧ (domain_3fee6be7c462_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3fee6be7c462_2 p c fact other
example : check_3fee6be7c462_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_3fee6be7c462_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3fee6be7c462_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文
第二条　本规定适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本规定适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_e3cf3aa6b199_2 : Domain := ⟨"河北省", "廊坊市", "的大气污染防治及其监督管理活动", false⟩
def check_e3cf3aa6b199_2 := route domain_e3cf3aa6b199_2
theorem rule_e3cf3aa6b199_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3cf3aa6b199_2 p c fact other = .included ↔ territory domain_e3cf3aa6b199_2 p c ∧
    fact domain_e3cf3aa6b199_2.subject = .yes ∧ (domain_e3cf3aa6b199_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3cf3aa6b199_2 p c fact other
example : check_e3cf3aa6b199_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_e3cf3aa6b199_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3cf3aa6b199_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第二条　本市行政区域内国土绿化的规划、建设、保护和管理等活动，适用本条例。
本条例所称国土绿化，是指植树造林、种植花草、恢复植被及其抚育管理等活动。
法律、法规对森林、古树名木、公园、风景名胜区绿化工作有规定的，适用其规定。
地域和事项 · 「本市行政区域内国土绿化的规划、建设、保护和管理等活动，适用本条例。」
-/
def domain_ed712c418b8c_2 : Domain := ⟨"河北省", "廊坊市", "国土绿化的规划、建设、保护和管理等活动", false⟩
def check_ed712c418b8c_2 := route domain_ed712c418b8c_2
theorem rule_ed712c418b8c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed712c418b8c_2 p c fact other = .included ↔ territory domain_ed712c418b8c_2 p c ∧
    fact domain_ed712c418b8c_2.subject = .yes ∧ (domain_ed712c418b8c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed712c418b8c_2 p c fact other
example : check_ed712c418b8c_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_ed712c418b8c_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed712c418b8c_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第二十五条　有下列情形之一，需要砍伐城市绿地树木的，应当由具有审批权限的行政主管部门批准：
（一）妨碍交通或者对人身安全构成威胁的；
（二）危及建筑物、构筑物和其他设施安全的；
（三）发生检疫性病虫害无保留价值或者发生其他严重病虫害的；
（四）法律、法规规定的其他情形。
因不可抗力致使树木倾斜危及管线安全时，管线管理单位可以先行扶正或者砍伐树木，但应当及时报告相关行政主管部门和绿地管理单位。
列举情形之一 · 「有下列情形之一，需要砍伐城市绿地树木的，应当由具有审批权限的行政主管部门批准：」
-/
def check_ed712c418b8c_25 := review .alternative 4
theorem rule_ed712c418b8c_25 (xs : List Item) :
    check_ed712c418b8c_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ed712c418b8c_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ed712c418b8c_25 (List.replicate 4 .no) = .clear := by decide
example : check_ed712c418b8c_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_ed712c418b8c_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第二条　本条例适用于本市行政区域内城市建成区、县（市、区）人民政府所在地、镇（乡）建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域的市容和环境卫生管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市建成区、县（市、区）人民政府所在地、镇（乡）建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域的市容和环境卫生管理活动。」
-/
def domain_7b42560fa6aa_2 : Domain := ⟨"河北省", "廊坊市", "城市建成区、县（市、区）人民政府所在地、镇（乡）建成区以及市、县（市、区）人民政府划定并公布的其他实行城市化管理的区域的市容和环境卫生管理活动", false⟩
def check_7b42560fa6aa_2 := route domain_7b42560fa6aa_2
theorem rule_7b42560fa6aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7b42560fa6aa_2 p c fact other = .included ↔ territory domain_7b42560fa6aa_2 p c ∧
    fact domain_7b42560fa6aa_2.subject = .yes ∧ (domain_7b42560fa6aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7b42560fa6aa_2 p c fact other
example : check_7b42560fa6aa_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_7b42560fa6aa_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7b42560fa6aa_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第十三条　市容和环境卫生责任区域责任人应当履行下列责任：
（一）保持市容整洁有序，无违反规定停车、设摊、搭建、涂写、刻画、吊挂、堆放物品等行为；
（二）保持环境卫生清洁，无暴露垃圾、粪便、污水、渣土和引发病媒生物孳生的其他污染源，无露天焚烧树叶、秸秆、垃圾；
（三）按照规定设置环境卫生设施，保持其整洁、完好；
（四）法律、法规规定的其他市容和环境卫生责任。
分项义务 · 「市容和环境卫生责任区域责任人应当履行下列责任：」
-/
def check_7b42560fa6aa_13 := review .obligation 4
theorem rule_7b42560fa6aa_13 (xs : List Item) :
    check_7b42560fa6aa_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b42560fa6aa_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b42560fa6aa_13 (List.replicate 4 .yes) = .clear := by decide
example : check_7b42560fa6aa_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b42560fa6aa_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第十七条　城市道路及其附属设施的容貌应当符合下列规定：
（一）道路路面平坦，路缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离墩、交通指示牌、防护墙、声屏障和照明、排水等设施保持整洁、完好、有效；
（三）道路上设置的井（箱）盖等保持齐全、完好、正位；
（四）报刊（信息）亭、电话亭、岗亭、候车亭、邮政信箱、箱式变电间等设施保持完好、整洁。
城市道路及其附属设施污损、缺失、移位的，应当及时清洗、修复、更换。
分项义务 · 「城市道路及其附属设施的容貌应当符合下列规定：」
-/
def check_7b42560fa6aa_17 := review .obligation 4
theorem rule_7b42560fa6aa_17 (xs : List Item) :
    check_7b42560fa6aa_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7b42560fa6aa_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7b42560fa6aa_17 (List.replicate 4 .yes) = .clear := by decide
example : check_7b42560fa6aa_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_7b42560fa6aa_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文
第二条　本条例适用于本市行政区域内组织开展的志愿服务以及与志愿服务有关的活动。
本条例所称志愿服务，是指志愿者、志愿服务组织自愿、无偿为社会或者他人提供服务的公益行为。
地域和事项 · 「本条例适用于本市行政区域内组织开展的志愿服务以及与志愿服务有关的活动。」
-/
def domain_17ad3fe628fc_2 : Domain := ⟨"河北省", "廊坊市", "组织开展的志愿服务以及与志愿服务有关的活动", false⟩
def check_17ad3fe628fc_2 := route domain_17ad3fe628fc_2
theorem rule_17ad3fe628fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_17ad3fe628fc_2 p c fact other = .included ↔ territory domain_17ad3fe628fc_2 p c ∧
    fact domain_17ad3fe628fc_2.subject = .yes ∧ (domain_17ad3fe628fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_17ad3fe628fc_2 p c fact other
example : check_17ad3fe628fc_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_17ad3fe628fc_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_17ad3fe628fc_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_f0b9aacd1562_2 : Domain := ⟨"河北省", "廊坊市", "的文明行为促进工作", false⟩
def check_f0b9aacd1562_2 := route domain_f0b9aacd1562_2
theorem rule_f0b9aacd1562_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0b9aacd1562_2 p c fact other = .included ↔ territory domain_f0b9aacd1562_2 p c ∧
    fact domain_f0b9aacd1562_2.subject = .yes ∧ (domain_f0b9aacd1562_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0b9aacd1562_2 p c fact other
example : check_f0b9aacd1562_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_f0b9aacd1562_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0b9aacd1562_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第十一条　公民应当维护公共秩序，不得实施下列行为：
（一）在公共场所任意堆放杂物，私搭乱建，私占、损坏绿地和公共设施；
（二）从建筑物、构筑物内向外抛掷物品；
（三）违规占道经营、沿街摆放；
（四）携带犬只（导盲犬、警用犬等特殊用途的除外）以及其它宠物、动物进入公园、广场、商场、医院、学校、幼儿园等公共场所、乘坐公共交通工具，不及时清除在公共场所产生的排泄物，携犬出户不束犬链；
（五）在互联网等媒体上编造、发布和传播虚假、低俗淫秽信息以及损害他人合法权益等违反法律法规、违背公序良俗的信息；
（六）在医院、学校聚众闹事、侮辱、谩骂、威胁、殴打医务人员和教职工；
（七）酗酒滋事、聚众赌博；
（八）其他危害公共秩序的不文明行为。
分项禁止 · 「公民应当维护公共秩序，不得实施下列行为：」
-/
def check_f0b9aacd1562_11 := review .prohibition 8
theorem rule_f0b9aacd1562_11 (xs : List Item) :
    check_f0b9aacd1562_11 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_f0b9aacd1562_11 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_f0b9aacd1562_11 (List.replicate 8 .no) = .clear := by decide
example : check_f0b9aacd1562_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_f0b9aacd1562_11 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第十二条　公民应当爱护环境卫生，不得实施下列行为：
（一）在学校、医院、超市、影剧院和有禁烟标志公共场所吸烟；
（二）随地吐痰、便溺，乱扔塑料袋、烟蒂、纸屑、饮料罐、口香糖、果皮等废弃物，乱倒垃圾、污水；
（三）在公共场所、市政公用设施、树木等非法张贴、涂写、刻画及挂置宣传物品，发放小广告；
（四）露天烧烤，违反规定燃放烟花爆竹，焚烧生产、生活垃圾，焚烧祭祀用品；
（五）在公园、广场、街道等公共场所大声喧哗、音响器材音量超标，干扰周围环境；
（六）其他破坏公共环境的不文明行为。
分项禁止 · 「公民应当爱护环境卫生，不得实施下列行为：」
-/
def check_f0b9aacd1562_12 := review .prohibition 6
theorem rule_f0b9aacd1562_12 (xs : List Item) :
    check_f0b9aacd1562_12 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_f0b9aacd1562_12 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_f0b9aacd1562_12 (List.replicate 6 .no) = .clear := by decide
example : check_f0b9aacd1562_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_f0b9aacd1562_12 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第十三条　公民应当遵守交通规则，不得实施下列行为：
（一）行人闯红灯，不走人行横道或者过街设施，在机动车道上行走，随意横穿马路，跨越交通护栏；
（二）驾驶和乘坐机动车、非机动车向车外抛撒物品；
（三）驾驶机动车行经人行横道不减速行驶，遇行人正在通过人行横道时不停车让行；
（四）驾驶机动车接打电话，浏览电子设备，违反规定使用远光灯、鸣笛、变更车道、超速行驶、追逐竞驶；违反规定停放车辆和占用非机动车道、人行道；
（五）擅自在公共道路设置车档、地桩、地锁等障碍物占用公共停车泊位；
（六）驾驶电动自行车超速行驶、逆向行驶；
（七）驾驶机动车不避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，非紧急情况占用应急车道；
（八）其他违反交通文明规范的不文明行为。
分项禁止 · 「公民应当遵守交通规则，不得实施下列行为：」
-/
def check_f0b9aacd1562_13 := review .prohibition 8
theorem rule_f0b9aacd1562_13 (xs : List Item) :
    check_f0b9aacd1562_13 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_f0b9aacd1562_13 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_f0b9aacd1562_13 (List.replicate 8 .no) = .clear := by decide
example : check_f0b9aacd1562_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_f0b9aacd1562_13 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文
第十二条　急救中心应当符合医疗机构基本标准，并履行下列职责：
（一）通过院前医疗急救呼救专用电话"120"接受呼救，收集、处理和贮存院前医疗急救信息；
（二）承担院前医疗急救，指挥、调度本行政区域急救网络医院、急救站（点）执行院前医疗急救任务；
（三）建立、健全院前医疗急救网络管理，完善统计报告等制度，保障院前医疗急救网络的正常运作；
（四）组织开展急救知识、技能的宣传培训和急救医学科研及其学术交流；
（五）接受同级人民政府或者卫生健康行政主管部门的指派，参与大型活动的院前医疗急救保障及突发事件的紧急医疗救援工作；
（六）法律、法规规定的院前医疗急救的其他相关职责。
分项义务 · 「急救中心应当符合医疗机构基本标准，并履行下列职责：」
-/
def check_47fff0524dc5_12 := review .obligation 6
theorem rule_47fff0524dc5_12 (xs : List Item) :
    check_47fff0524dc5_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_47fff0524dc5_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_47fff0524dc5_12 (List.replicate 6 .yes) = .clear := by decide
example : check_47fff0524dc5_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_47fff0524dc5_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第二条　本条例适用于本市行政区域内餐厨废弃物的产生、收集、运输、处置及其相关的监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内餐厨废弃物的产生、收集、运输、处置及其相关的监督管理活动。」
-/
def domain_c3fdeebea18a_2 : Domain := ⟨"河北省", "廊坊市", "餐厨废弃物的产生、收集、运输、处置及其相关的监督管理活动", false⟩
def check_c3fdeebea18a_2 := route domain_c3fdeebea18a_2
theorem rule_c3fdeebea18a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c3fdeebea18a_2 p c fact other = .included ↔ territory domain_c3fdeebea18a_2 p c ∧
    fact domain_c3fdeebea18a_2.subject = .yes ∧ (domain_c3fdeebea18a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c3fdeebea18a_2 p c fact other
example : check_c3fdeebea18a_2 "河北省" "廊坊市" (fun _ => .yes) .no = .included := by decide
example : check_c3fdeebea18a_2 "河北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c3fdeebea18a_2 "河北省" "廊坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第十一条　餐厨废弃物产生单位和个人应当遵守下列规定：
（一）使用专用收集容器单独存放餐厨废弃物，并按规定交给收集运输单位；
（二）保持餐厨废弃物收集容器密闭整洁及周边环境干净卫生，不得影响食品卫生安全和市容环境卫生；
（三）将餐厨废弃物交由具备相应资质条件的单位进行无害化处理；
（四）建立餐厨废弃物产生台账，详细记录种类、数量、去向等信息；
（五）产生废弃食用油脂的，应当安装符合有关技术要求的油水分离器或者隔油池等污染防治设施设备；
（六）按照相关规定缴纳处理费；
（七）不得将餐厨废弃物出售，随意倾倒、抛撒、堆放或者焚烧；
（八）法律、法规的其他规定。
分项义务 · 「餐厨废弃物产生单位和个人应当遵守下列规定：」
-/
def check_c3fdeebea18a_11 := review .obligation 8
theorem rule_c3fdeebea18a_11 (xs : List Item) :
    check_c3fdeebea18a_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c3fdeebea18a_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c3fdeebea18a_11 (List.replicate 8 .yes) = .clear := by decide
example : check_c3fdeebea18a_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_c3fdeebea18a_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第十二条　从事餐厨废弃物收集和运输的企业应当遵守下列规定：
（一）提供餐厨废弃物专用收集容器，协助餐厨废弃物产生单位维护周边环境卫生；
（二）按照协议约定收集、运输餐厨废弃物，每日至少收运一次；
（三）建立餐厨废弃物收集、运输台账，每月向环境卫生主管部门报送餐厨废弃物的来源、种类、数量等资料；
（四）收集、运输餐厨废弃物的容器和车辆喷涂运输单位统一标识标志；确保装卸计量、运输监管系统正常运行，并定期进行检验、校准，接受环境卫生主管部门的监督；
（五）不得在收集、运输过程中丢弃、遗撒，不得将餐厨废弃物交由不符合规定的单位处置；
（六）不得擅自停业、歇业；
（七）法律、法规的其他规定。
分项义务 · 「从事餐厨废弃物收集和运输的企业应当遵守下列规定：」
-/
def check_c3fdeebea18a_12 := review .obligation 7
theorem rule_c3fdeebea18a_12 (xs : List Item) :
    check_c3fdeebea18a_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c3fdeebea18a_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c3fdeebea18a_12 (List.replicate 7 .yes) = .clear := by decide
example : check_c3fdeebea18a_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_c3fdeebea18a_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第十三条　从事餐厨废弃物经营性处置服务的企业应当遵守下列规定：
（一）保持餐厨废弃物处置场地和周边环境整洁；
（二）建立餐厨废弃物接收、处置台账，详细记录接收和处置餐厨废弃物的种类、数量、来源等信息；
（三）按照约定接收收集和运输单位运送的餐厨废弃物；
（四）按照相关规定和技术标准对餐厨废弃物进行资源化利用和无害化处理；
（五）定期对餐厨废弃物处理设施的性能和环保指标进行检测，及时向市容和环境卫生主管部门和生态环境主管部门报告检测结果；
（六）禁止接收、处理未经过许可的单位或者个人运送的餐厨废弃物；
（七）不得擅自改变餐厨废弃物处理地点，随意处理餐厨废弃物；
（八）不得擅自停业、歇业；
（九）法律、法规的其他规定。
分项义务 · 「从事餐厨废弃物经营性处置服务的企业应当遵守下列规定：」
-/
def check_c3fdeebea18a_13 := review .obligation 9
theorem rule_c3fdeebea18a_13 (xs : List Item) :
    check_c3fdeebea18a_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c3fdeebea18a_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c3fdeebea18a_13 (List.replicate 9 .yes) = .clear := by decide
example : check_c3fdeebea18a_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_c3fdeebea18a_13 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
