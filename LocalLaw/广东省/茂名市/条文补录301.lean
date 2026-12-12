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

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文
第六十三条　地方性法规有下列情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会以及区、县级市人民代表大会常务委员会可以向常务委员会提出解释要求：
（一）地方性法规的规定需要进一步明确具体含义的；
（二）地方性法规公布施行后出现新的情况，需要明确适用法规依据的。
地方性法规中援引法律、行政法规和本省地方性法规的条文，常务委员会不作解释。
列举情形之一 · 「地方性法规有下列情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关的专门委员会以及区、县级市人民代表大会常务委员会可以向常务委员会提出解释要求：」
-/
def check_ef6133525b40_63 := review .alternative 2
theorem rule_ef6133525b40_63 (xs : List Item) :
    check_ef6133525b40_63 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_ef6133525b40_63 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_ef6133525b40_63 (List.replicate 2 .no) = .clear := by decide
example : check_ef6133525b40_63 (List.replicate 2 .unknown) = .pending := by decide
example : check_ef6133525b40_63 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文
第二条　本条例适用于本市行政区域内地理标志产品保护范围内化橘红的道地性保护、产业发展、文化传承与传播以及监督管理等活动。
本条例所称化橘红，是指以化州柚未成熟或者近成熟的果实为原料，采用特定工艺加工而成的干燥胎果或者果皮。
本条例所称化州柚，是指在国家公告的化橘红地理标志产品保护范围内种植的一种芸香科常绿乔木，拉丁文为Citrus grandis‘Tomentosa’。
地域和事项 · 「本条例适用于本市行政区域内地理标志产品保护范围内化橘红的道地性保护、产业发展、文化传承与传播以及监督管理等活动。」
-/
def domain_b07f33457eb2_2 : Domain := ⟨"广东省", "茂名市", "地理标志产品保护范围内化橘红的道地性保护、产业发展、文化传承与传播以及监督管理等活动", false⟩
def check_b07f33457eb2_2 := route domain_b07f33457eb2_2
theorem rule_b07f33457eb2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b07f33457eb2_2 p c fact other = .included ↔ territory domain_b07f33457eb2_2 p c ∧
    fact domain_b07f33457eb2_2.subject = .yes ∧ (domain_b07f33457eb2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b07f33457eb2_2 p c fact other
example : check_b07f33457eb2_2 "广东省" "茂名市" (fun _ => .yes) .no = .included := by decide
example : check_b07f33457eb2_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b07f33457eb2_2 "广东省" "茂名市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文
第二条　本条例适用于本市行政区域内古荔枝树的养护、保护、管理和利用等活动。
本条例所称古荔枝树，是指树龄在一百年以上的荔枝树木。所称古荔枝树群，是指一定区域范围内十株以上相对集中生长、形成特定生境的古荔枝树群体。
地域和事项 · 「本条例适用于本市行政区域内古荔枝树的养护、保护、管理和利用等活动。」
-/
def domain_d84363101a41_2 : Domain := ⟨"广东省", "茂名市", "古荔枝树的养护、保护、管理和利用等活动", false⟩
def check_d84363101a41_2 := route domain_d84363101a41_2
theorem rule_d84363101a41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d84363101a41_2 p c fact other = .included ↔ territory domain_d84363101a41_2 p c ∧
    fact domain_d84363101a41_2.subject = .yes ∧ (domain_d84363101a41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d84363101a41_2 p c fact other
example : check_d84363101a41_2 "广东省" "茂名市" (fun _ => .yes) .no = .included := by decide
example : check_d84363101a41_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d84363101a41_2 "广东省" "茂名市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文
第二条　本条例适用于本市行政区域内具有产业形态混合、功能融合等特点的新业态经营场所的消防安全管理及其监督活动。
本条例所称新业态经营场所包括：
（一）剧本娱乐经营场所、点播影院等商业娱乐经营场所；
（二）产后康养服务机构、医养结合服务机构等服务经营场所；
（三）校外托管机构、校外培训机构等教育服务经营场所；
（四）民宿、露营基地等住宿餐饮服务经营场所；
（五）无人棋牌室等自助共享服务经营场所；
（六）其他符合国家、省和本市有关规定的新业态经营场所。
地域和事项 · 「本条例适用于本市行政区域内具有产业形态混合、功能融合等特点的新业态经营场所的消防安全管理及其监督活动。」
-/
def domain_070dc95d1ae0_2 : Domain := ⟨"广东省", "茂名市", "具有产业形态混合、功能融合等特点的新业态经营场所的消防安全管理及其监督活动", false⟩
def check_070dc95d1ae0_2 := route domain_070dc95d1ae0_2
theorem rule_070dc95d1ae0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_070dc95d1ae0_2 p c fact other = .included ↔ territory domain_070dc95d1ae0_2 p c ∧
    fact domain_070dc95d1ae0_2.subject = .yes ∧ (domain_070dc95d1ae0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_070dc95d1ae0_2 p c fact other
example : check_070dc95d1ae0_2 "广东省" "茂名市" (fun _ => .yes) .no = .included := by decide
example : check_070dc95d1ae0_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_070dc95d1ae0_2 "广东省" "茂名市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文
第二条　本条例适用于本市行政区域内森林防火区的防火联防工作。
本条例所称森林防火区是指林地以及距离林地边缘五十米范围内的区域。
地域和事项 · 「本条例适用于本市行政区域内森林防火区的防火联防工作。」
-/
def domain_5b644322a57e_2 : Domain := ⟨"广东省", "茂名市", "森林防火区的防火联防工作", false⟩
def check_5b644322a57e_2 := route domain_5b644322a57e_2
theorem rule_5b644322a57e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b644322a57e_2 p c fact other = .included ↔ territory domain_5b644322a57e_2 p c ∧
    fact domain_5b644322a57e_2.subject = .yes ∧ (domain_5b644322a57e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b644322a57e_2 p c fact other
example : check_5b644322a57e_2 "广东省" "茂名市" (fun _ => .yes) .no = .included := by decide
example : check_5b644322a57e_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b644322a57e_2 "广东省" "茂名市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第二条　本条例适用于本市行政区域内烟花爆竹的经营、运输、储存、燃放及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内烟花爆竹的经营、运输、储存、燃放及相关监督管理活动。」
-/
def domain_e8afcb552413_2 : Domain := ⟨"广东省", "茂名市", "烟花爆竹的经营、运输、储存、燃放及相关监督管理活动", false⟩
def check_e8afcb552413_2 := route domain_e8afcb552413_2
theorem rule_e8afcb552413_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e8afcb552413_2 p c fact other = .included ↔ territory domain_e8afcb552413_2 p c ∧
    fact domain_e8afcb552413_2.subject = .yes ∧ (domain_e8afcb552413_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e8afcb552413_2 p c fact other
example : check_e8afcb552413_2 "广东省" "茂名市" (fun _ => .yes) .no = .included := by decide
example : check_e8afcb552413_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e8afcb552413_2 "广东省" "茂名市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文
第二条　本条例适用于本市行政区域内生活垃圾分类投放、分类收集、分类运输、分类处理及其相关的监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾分类投放、分类收集、分类运输、分类处理及其相关的监督管理活动。」
-/
def domain_c7d9b1925f80_2 : Domain := ⟨"广东省", "茂名市", "生活垃圾分类投放、分类收集、分类运输、分类处理及其相关的监督管理活动", false⟩
def check_c7d9b1925f80_2 := route domain_c7d9b1925f80_2
theorem rule_c7d9b1925f80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c7d9b1925f80_2 p c fact other = .included ↔ territory domain_c7d9b1925f80_2 p c ∧
    fact domain_c7d9b1925f80_2.subject = .yes ∧ (domain_c7d9b1925f80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c7d9b1925f80_2 p c fact other
example : check_c7d9b1925f80_2 "广东省" "茂名市" (fun _ => .yes) .no = .included := by decide
example : check_c7d9b1925f80_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c7d9b1925f80_2 "广东省" "茂名市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文
第二条　本条例适用于本市行政区域内畜禽养殖场、养殖专业户和散养户的养殖污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内畜禽养殖场、养殖专业户和散养户的养殖污染防治及其监督管理活动。」
-/
def domain_4f70fd66c3ac_2 : Domain := ⟨"广东省", "茂名市", "畜禽养殖场、养殖专业户和散养户的养殖污染防治及其监督管理活动", false⟩
def check_4f70fd66c3ac_2 := route domain_4f70fd66c3ac_2
theorem rule_4f70fd66c3ac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f70fd66c3ac_2 p c fact other = .included ↔ territory domain_4f70fd66c3ac_2 p c ∧
    fact domain_4f70fd66c3ac_2.subject = .yes ∧ (domain_4f70fd66c3ac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f70fd66c3ac_2 p c fact other
example : check_4f70fd66c3ac_2 "广东省" "茂名市" (fun _ => .yes) .no = .included := by decide
example : check_4f70fd66c3ac_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f70fd66c3ac_2 "广东省" "茂名市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第六条　生态公园管理机构依法履行下列职责：
（一）配合相关部门做好生态公园的自然资源、矿业遗迹、地质遗迹、生态环境和人文景观的保护工作；
（二）建立健全生态公园管理制度并组织实施；
（三）管理、维护和完善生态公园相关设施；
（四）负责绿化美化建设和卫生保洁工作；
（五）根据市人民政府公布的范围标定、设立和维护界桩、界碑；
（六）开展科学普及和文化教育活动；
（七）维护生态公园公共秩序，编制和实施安全应急预案；
（八）其他日常保护和管理工作。
分项义务 · 「生态公园管理机构依法履行下列职责：」
-/
def check_1bec510dfbeb_6 := review .obligation 8
theorem rule_1bec510dfbeb_6 (xs : List Item) :
    check_1bec510dfbeb_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1bec510dfbeb_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1bec510dfbeb_6 (List.replicate 8 .yes) = .clear := by decide
example : check_1bec510dfbeb_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_1bec510dfbeb_6 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
