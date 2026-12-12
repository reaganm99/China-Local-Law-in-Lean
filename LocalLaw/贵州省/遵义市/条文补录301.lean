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

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文
第二条　本市行政区域内农村公路的管理、养护及其相关活动，适用本条例。
本条例所称农村公路（含公路桥梁、隧道和渡口），包括县道、乡道、村道、组道及其附属设施。
地域和事项 · 「本市行政区域内农村公路的管理、养护及其相关活动，适用本条例。」
-/
def domain_be816bd445be_2 : Domain := ⟨"贵州省", "遵义市", "农村公路的管理、养护及其相关活动", false⟩
def check_be816bd445be_2 := route domain_be816bd445be_2
theorem rule_be816bd445be_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be816bd445be_2 p c fact other = .included ↔ territory domain_be816bd445be_2 p c ∧
    fact domain_be816bd445be_2.subject = .yes ∧ (domain_be816bd445be_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be816bd445be_2 p c fact other
example : check_be816bd445be_2 "贵州省" "遵义市" (fun _ => .yes) .no = .included := by decide
example : check_be816bd445be_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be816bd445be_2 "贵州省" "遵义市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文
第二条　本办法适用于本市行政区域内制止餐饮浪费行为及其监督管理等活动。
本办法所称餐饮浪费行为，是指在餐饮服务和食材采购、加工、消费过程中，消耗的食品超出了本身所需要的数量，致使对食品不充分、不合理利用和不必要废弃的行为。
地域和事项 · 「本办法适用于本市行政区域内制止餐饮浪费行为及其监督管理等活动。」
-/
def domain_ae4a7c487d4c_2 : Domain := ⟨"贵州省", "遵义市", "制止餐饮浪费行为及其监督管理等活动", false⟩
def check_ae4a7c487d4c_2 := route domain_ae4a7c487d4c_2
theorem rule_ae4a7c487d4c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae4a7c487d4c_2 p c fact other = .included ↔ territory domain_ae4a7c487d4c_2 p c ∧
    fact domain_ae4a7c487d4c_2.subject = .yes ∧ (domain_ae4a7c487d4c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae4a7c487d4c_2 p c fact other
example : check_ae4a7c487d4c_2 "贵州省" "遵义市" (fun _ => .yes) .no = .included := by decide
example : check_ae4a7c487d4c_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae4a7c487d4c_2 "贵州省" "遵义市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文
第二条　本市行政区域内城镇燃气的规划建设、经营、使用等活动的安全管理，适用本条例。
地域和事项 · 「本市行政区域内城镇燃气的规划建设、经营、使用等活动的安全管理，适用本条例。」
-/
def domain_4d130ce14541_2 : Domain := ⟨"贵州省", "遵义市", "城镇燃气的规划建设、经营、使用等活动的安全管理", false⟩
def check_4d130ce14541_2 := route domain_4d130ce14541_2
theorem rule_4d130ce14541_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d130ce14541_2 p c fact other = .included ↔ territory domain_4d130ce14541_2 p c ∧
    fact domain_4d130ce14541_2.subject = .yes ∧ (domain_4d130ce14541_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d130ce14541_2 p c fact other
example : check_4d130ce14541_2 "贵州省" "遵义市" (fun _ => .yes) .no = .included := by decide
example : check_4d130ce14541_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d130ce14541_2 "贵州省" "遵义市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文
第二条　本条例适用于本市行政区域内的居家养老服务及其监督管理工作。
本条例所称居家养老服务，是指在家庭成员承担赡养、扶养义务的基础上，以村（社区）服务为依托，由基本养老服务、市场化服务、公益性服务、互助性服务等共同组成，为居家老年人提供生活照料、医疗保健、康复护理、安宁疗护、文体娱乐、精神慰藉、紧急救援、法律援助等的养老服务。
地域和事项 · 「本条例适用于本市行政区域内的居家养老服务及其监督管理工作。」
-/
def domain_512b1c21eed5_2 : Domain := ⟨"贵州省", "遵义市", "的居家养老服务及其监督管理工作", false⟩
def check_512b1c21eed5_2 := route domain_512b1c21eed5_2
theorem rule_512b1c21eed5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_512b1c21eed5_2 p c fact other = .included ↔ territory domain_512b1c21eed5_2 p c ∧
    fact domain_512b1c21eed5_2.subject = .yes ∧ (domain_512b1c21eed5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_512b1c21eed5_2 p c fact other
example : check_512b1c21eed5_2 "贵州省" "遵义市" (fun _ => .yes) .no = .included := by decide
example : check_512b1c21eed5_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_512b1c21eed5_2 "贵州省" "遵义市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文
第二条　本条例适用于本市行政区域内促进现代山地特色高效农业发展相关活动。
本条例所称现代山地特色高效农业，是指立足本市山地地理条件与资源禀赋，具有地域产业特色鲜明、链条完整、产出高效、品牌突出、生态绿色、联农带农紧密的现代农业形态。
地域和事项 · 「本条例适用于本市行政区域内促进现代山地特色高效农业发展相关活动。」
-/
def domain_6e353f3c5383_2 : Domain := ⟨"贵州省", "遵义市", "促进现代山地特色高效农业发展相关活动", false⟩
def check_6e353f3c5383_2 := route domain_6e353f3c5383_2
theorem rule_6e353f3c5383_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6e353f3c5383_2 p c fact other = .included ↔ territory domain_6e353f3c5383_2 p c ∧
    fact domain_6e353f3c5383_2.subject = .yes ∧ (domain_6e353f3c5383_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6e353f3c5383_2 p c fact other
example : check_6e353f3c5383_2 "贵州省" "遵义市" (fun _ => .yes) .no = .included := by decide
example : check_6e353f3c5383_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6e353f3c5383_2 "贵州省" "遵义市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
