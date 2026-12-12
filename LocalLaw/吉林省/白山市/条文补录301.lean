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

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第十三条　申请养犬登记，应当提交下列材料：
（一）养犬登记申请书；
（二）养犬人身份证明；
（三）养犬人住所证明；
（四）有效犬只免疫证明；
（五）登记机关认为应当提交的其他材料。
分项义务 · 「申请养犬登记，应当提交下列材料：」
-/
def check_95e45d76a4ab_13 := review .obligation 5
theorem rule_95e45d76a4ab_13 (xs : List Item) :
    check_95e45d76a4ab_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_95e45d76a4ab_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_95e45d76a4ab_13 (List.replicate 5 .yes) = .clear := by decide
example : check_95e45d76a4ab_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_95e45d76a4ab_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第二十三条　携带犬只出户，应当遵守下列规定：
（一）为犬只佩戴犬只识别牌；
（二）用长度1.5米以下且不具有伸缩功能的犬绳控制犬只；
（三）避让他人；
（四）即时制止犬只吠叫和攻击行为；
（五）即时清理犬只粪便和呕吐物；
（六）不得交由无民事行为能力或者限制民事行为能力的人携带犬只；
（七）进入楼道、电梯，应当将犬只装入犬袋、犬笼或者将犬只贴身约束。携带犬只乘坐出租车，应当征得出租车驾驶员和同车乘客的同意。
因免疫、诊疗携带烈性犬只或者大型犬只进入本条例实施范围内，养犬人应当将犬只装入犬袋、犬笼。
分项义务 · 「携带犬只出户，应当遵守下列规定：」
-/
def check_95e45d76a4ab_23 := review .obligation 7
theorem rule_95e45d76a4ab_23 (xs : List Item) :
    check_95e45d76a4ab_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_95e45d76a4ab_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_95e45d76a4ab_23 (List.replicate 7 .yes) = .clear := by decide
example : check_95e45d76a4ab_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_95e45d76a4ab_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第二条　本条例适用于本市行政区域内农村人居环境治理工作。
本条例所称农村人居环境治理，是指以规划建设与管理、村容村貌建设与管理、粪污治理、垃圾治理、生活污水治理为主要内容，对农村人居环境进行规划、建设、管护和监督的活动。
地域和事项 · 「本条例适用于本市行政区域内农村人居环境治理工作。」
-/
def domain_1b4b68a579c9_2 : Domain := ⟨"吉林省", "白山市", "农村人居环境治理工作", false⟩
def check_1b4b68a579c9_2 := route domain_1b4b68a579c9_2
theorem rule_1b4b68a579c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b4b68a579c9_2 p c fact other = .included ↔ territory domain_1b4b68a579c9_2 p c ∧
    fact domain_1b4b68a579c9_2.subject = .yes ∧ (domain_1b4b68a579c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b4b68a579c9_2 p c fact other
example : check_1b4b68a579c9_2 "吉林省" "白山市" (fun _ => .yes) .no = .included := by decide
example : check_1b4b68a579c9_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b4b68a579c9_2 "吉林省" "白山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第二十九条　农村生活垃圾的日常管理应当遵守下列规定：
（一）定期清运；
（二）采取密闭等措施防止运输过程中丢弃、扬撒、遗漏垃圾以及滴漏污水；
（三）及时清理垃圾作业场地，保持生活垃圾中转站、生活垃圾转运房（点）和周边环境干净整洁；
（四）其他法律法规的有关规定。
分项义务 · 「农村生活垃圾的日常管理应当遵守下列规定：」
-/
def check_1b4b68a579c9_29 := review .obligation 4
theorem rule_1b4b68a579c9_29 (xs : List Item) :
    check_1b4b68a579c9_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1b4b68a579c9_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1b4b68a579c9_29 (List.replicate 4 .yes) = .clear := by decide
example : check_1b4b68a579c9_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_1b4b68a579c9_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文
第二十三条　城市供水禁止下列行为：
（一）擅自将自建设施供水管网系统与城市公共供水管网系统直接连接；
（二）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接；
（三）用户将自来水管道与供热管道混接；
（四）用户擅自开、关城市供水管道阀门；
（五）危害城市供水的其他行为。
因特殊情况确需将自建设施供水管网系统与城市公共供水管网系统连接的，应当经城市公共供水企业同意，并在管道连接处采取必要的防护措施。
分项禁止 · 「城市供水禁止下列行为：」
-/
def check_7c72b167ed04_23 := review .prohibition 5
theorem rule_7c72b167ed04_23 (xs : List Item) :
    check_7c72b167ed04_23 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_7c72b167ed04_23 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_7c72b167ed04_23 (List.replicate 5 .no) = .clear := by decide
example : check_7c72b167ed04_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_7c72b167ed04_23 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文
第十四条　设置招牌应当符合下列规定：
（一）建筑物、构筑物设置招牌，应当与建筑物、构筑物本身风格相统一，与市容景观和周围环境相协调；
（二）重点区域、主要道路两侧建筑物、构筑物设置招牌，体量、规格应当与所附着的建筑物、构筑物大小比例适当，与相邻招牌的高度、形式、造型、规格、色彩等和谐统一；
（三）除临街底层经营性用房外，多个单位共用同一建筑物且需设置招牌的，应当由该建筑物的所有权人或者管理人在建筑物及其附属设施或者建筑用地范围内的场地上，统一规划、规范设置；
（四）符合招牌设置技术规范。
分项义务 · 「设置招牌应当符合下列规定：」
-/
def check_966d6c2c0b57_14 := review .obligation 4
theorem rule_966d6c2c0b57_14 (xs : List Item) :
    check_966d6c2c0b57_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_966d6c2c0b57_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_966d6c2c0b57_14 (List.replicate 4 .yes) = .clear := by decide
example : check_966d6c2c0b57_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_966d6c2c0b57_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文
第二条　本市行政区域内城市管理行政执法活动，适用本条例。
本条例所称城市管理行政执法，是指由城市管理行政执法部门依法相对集中行使相关行政主管部门在城市管理领域的全部或部分行政处罚权，以及实施法律法规规定的与行政处罚权有关的行政强制措施等执法职责的行为。
本条例所称城市管理行政执法部门，是指经依法确定行使相对集中行政处罚权、且具有行政执法主体资格的城市管理综合行政执法部门。
地域和事项 · 「本市行政区域内城市管理行政执法活动，适用本条例。」
-/
def domain_081176c8c6fd_2 : Domain := ⟨"吉林省", "白山市", "城市管理行政执法活动", false⟩
def check_081176c8c6fd_2 := route domain_081176c8c6fd_2
theorem rule_081176c8c6fd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_081176c8c6fd_2 p c fact other = .included ↔ territory domain_081176c8c6fd_2 p c ∧
    fact domain_081176c8c6fd_2.subject = .yes ∧ (domain_081176c8c6fd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_081176c8c6fd_2 p c fact other
example : check_081176c8c6fd_2 "吉林省" "白山市" (fun _ => .yes) .no = .included := by decide
example : check_081176c8c6fd_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_081176c8c6fd_2 "吉林省" "白山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文
第二条　本条例适用于本市行政区域内室外公共体育设施的规划建设、维护管理活动。
本条例所称室外公共体育设施，是指由各级人民政府或者社会力量投资建设，不以营利为目的、向公众开放，用于开展体育健身活动的室外体育场地、器材和设备。
地域和事项 · 「本条例适用于本市行政区域内室外公共体育设施的规划建设、维护管理活动。」
-/
def domain_c542d4b2f023_2 : Domain := ⟨"吉林省", "白山市", "室外公共体育设施的规划建设、维护管理活动", false⟩
def check_c542d4b2f023_2 := route domain_c542d4b2f023_2
theorem rule_c542d4b2f023_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c542d4b2f023_2 p c fact other = .included ↔ territory domain_c542d4b2f023_2 p c ∧
    fact domain_c542d4b2f023_2.subject = .yes ∧ (domain_c542d4b2f023_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c542d4b2f023_2 p c fact other
example : check_c542d4b2f023_2 "吉林省" "白山市" (fun _ => .yes) .no = .included := by decide
example : check_c542d4b2f023_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c542d4b2f023_2 "吉林省" "白山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文
第二条　本市行政区域内居民住宅区消防安全管理，适用本条例。
地域和事项 · 「本市行政区域内居民住宅区消防安全管理，适用本条例。」
-/
def domain_2fd8bc6eea64_2 : Domain := ⟨"吉林省", "白山市", "居民住宅区消防安全管理", false⟩
def check_2fd8bc6eea64_2 := route domain_2fd8bc6eea64_2
theorem rule_2fd8bc6eea64_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2fd8bc6eea64_2 p c fact other = .included ↔ territory domain_2fd8bc6eea64_2 p c ∧
    fact domain_2fd8bc6eea64_2.subject = .yes ∧ (domain_2fd8bc6eea64_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2fd8bc6eea64_2 p c fact other
example : check_2fd8bc6eea64_2 "吉林省" "白山市" (fun _ => .yes) .no = .included := by decide
example : check_2fd8bc6eea64_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2fd8bc6eea64_2 "吉林省" "白山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文
第二条　本条例适用于本市行政区域内文明行为促进工作及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作及其相关活动。」
-/
def domain_bc323a212755_2 : Domain := ⟨"吉林省", "白山市", "文明行为促进工作及其相关活动", false⟩
def check_bc323a212755_2 := route domain_bc323a212755_2
theorem rule_bc323a212755_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc323a212755_2 p c fact other = .included ↔ territory domain_bc323a212755_2 p c ∧
    fact domain_bc323a212755_2.subject = .yes ∧ (domain_bc323a212755_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc323a212755_2 p c fact other
example : check_bc323a212755_2 "吉林省" "白山市" (fun _ => .yes) .no = .included := by decide
example : check_bc323a212755_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc323a212755_2 "吉林省" "白山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文
第二条　本市行政区域内海绵城市规划建设、运营维护和监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路、绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市规划建设、运营维护和监督管理等活动，适用本条例。」
-/
def domain_521d6bdf6a3e_2 : Domain := ⟨"吉林省", "白山市", "海绵城市规划建设、运营维护和监督管理等活动", false⟩
def check_521d6bdf6a3e_2 := route domain_521d6bdf6a3e_2
theorem rule_521d6bdf6a3e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_521d6bdf6a3e_2 p c fact other = .included ↔ territory domain_521d6bdf6a3e_2 p c ∧
    fact domain_521d6bdf6a3e_2.subject = .yes ∧ (domain_521d6bdf6a3e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_521d6bdf6a3e_2 p c fact other
example : check_521d6bdf6a3e_2 "吉林省" "白山市" (fun _ => .yes) .no = .included := by decide
example : check_521d6bdf6a3e_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_521d6bdf6a3e_2 "吉林省" "白山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文
第十三条　建设、施工、监理单位应当遵守下列规定：
（一）海绵城市设施应当与建设工程项目主体工程同步设计、同步施工、同步交付使用；
（二）建设单位应当组织设计、施工、监理等相关参与单位，全面落实海绵城市设施建设的相关标准和技术规范，不得降低海绵城市建设工程质量；
（三）施工单位应当对海绵城市建设使用的原材料、半成品、构配件和设备进行检验；隐蔽工程在隐蔽前应当通知建设单位和建设工程质量监督机构进行检查；
（四）监理单位应当依照法律、法规以及设计文件、建设工程承包合同，对施工质量实施监理。
分项义务 · 「建设、施工、监理单位应当遵守下列规定：」
-/
def check_521d6bdf6a3e_13 := review .obligation 4
theorem rule_521d6bdf6a3e_13 (xs : List Item) :
    check_521d6bdf6a3e_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_521d6bdf6a3e_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_521d6bdf6a3e_13 (List.replicate 4 .yes) = .clear := by decide
example : check_521d6bdf6a3e_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_521d6bdf6a3e_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文
第二条　本市行政区域内的生态文明建设，适用本条例。
地域和事项 · 「本市行政区域内的生态文明建设，适用本条例。」
-/
def domain_5aec7c0eed10_2 : Domain := ⟨"吉林省", "白山市", "的生态文明建设", false⟩
def check_5aec7c0eed10_2 := route domain_5aec7c0eed10_2
theorem rule_5aec7c0eed10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5aec7c0eed10_2 p c fact other = .included ↔ territory domain_5aec7c0eed10_2 p c ∧
    fact domain_5aec7c0eed10_2.subject = .yes ∧ (domain_5aec7c0eed10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5aec7c0eed10_2 p c fact other
example : check_5aec7c0eed10_2 "吉林省" "白山市" (fun _ => .yes) .no = .included := by decide
example : check_5aec7c0eed10_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5aec7c0eed10_2 "吉林省" "白山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第三十二条　市、江源区人民政府及其相关部门在饮用水水源保护工作中有下列行为之一的，由市或者江源区监察机关追究主管人员和直接人员的责任：
（一）未按照相关法律法规及本条例规定在水源保护区内审批、核准建设项目的；
（二）未按照相关法律法规及本条例规定开展饮用水水源巡查、水质监测和综合评估的；
（三）未按照相关法律法规及本条例规定处置饮用水水源污染事故，造成严重后果的；
（四）未按照相关法律法规及本条例规定及时上报水污染事故的；
（五）利用职务之便将水源一级保护区承包给他人或者个人用于营利活动的；
（六）其他应当追究行政责任的行为。
国家机关工作人员在饮用水水源保护工作中因玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任。
列举情形之一 · 「市、江源区人民政府及其相关部门在饮用水水源保护工作中有下列行为之一的，由市或者江源区监察机关追究主管人员和直接人员的责任：」
-/
def check_4c3cfbd4396d_32 := review .alternative 6
theorem rule_4c3cfbd4396d_32 (xs : List Item) :
    check_4c3cfbd4396d_32 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_4c3cfbd4396d_32 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_4c3cfbd4396d_32 (List.replicate 6 .no) = .clear := by decide
example : check_4c3cfbd4396d_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_4c3cfbd4396d_32 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文
第七条　餐厨垃圾产生单位和其他生产经营者应当遵守下列规定：
（一）与依法确定的餐厨垃圾收运单位签订收运协议书；
（二）将餐厨垃圾投入收运单位提供的专用收集容器内，并保持专用收集容器完好、密闭、整洁；
（三）不得将一次性餐饮具、酒水饮料容器、塑料袋（台布）等与餐厨垃圾相混合；
（四）不得将餐厨垃圾交由第六条规定以外的单位和个人收运、处理；
（五）不得随意倾倒、抛撒、堆放、焚烧餐厨垃圾，或者将餐厨垃圾投放到其他生活垃圾收集设施、市政排水设施及河道、渠道、湖泊、水库等场所；
（六）应当遵守的其他规定。
分项义务 · 「餐厨垃圾产生单位和其他生产经营者应当遵守下列规定：」
-/
def check_807655db570e_7 := review .obligation 6
theorem rule_807655db570e_7 (xs : List Item) :
    check_807655db570e_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_807655db570e_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_807655db570e_7 (List.replicate 6 .yes) = .clear := by decide
example : check_807655db570e_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_807655db570e_7 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
