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

/- 《阜新市互联网租赁自行车投放停放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5
原文
第二条　本市行政区域内投放停放互联网租赁自行车及监督管理工作，适用本规定。
本规定所称互联网租赁自行车，是指以互联网技术为依托，由经营者投放运营，通过分时租赁方式向用户提供出行服务，符合国家标准的自行车，包括人力自行车和电动自行车。
地域和事项 · 「本市行政区域内投放停放互联网租赁自行车及监督管理工作，适用本规定。」
-/
def domain_7913bbd32ba7_2 : Domain := ⟨"辽宁省", "阜新市", "投放停放互联网租赁自行车及监督管理工作", false⟩
def check_7913bbd32ba7_2 := route domain_7913bbd32ba7_2
theorem rule_7913bbd32ba7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7913bbd32ba7_2 p c fact other = .included ↔ territory domain_7913bbd32ba7_2 p c ∧
    fact domain_7913bbd32ba7_2.subject = .yes ∧ (domain_7913bbd32ba7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7913bbd32ba7_2 p c fact other
example : check_7913bbd32ba7_2 "辽宁省" "阜新市" (fun _ => .yes) .no = .included := by decide
example : check_7913bbd32ba7_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7913bbd32ba7_2 "辽宁省" "阜新市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文
第六十五条　有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：
（一）全国人民代表大会常务委员会、国务院和省人民代表大会常务委员会明确要求进行清理的；
（二）法律、行政法规和省地方性法规制定、修改或者废止后，地方性法规与其不一致的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他需要进行清理的情形。
对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
法规清理的具体工作由常务委员会法制工作机构负责实施。
列举情形之一 · 「有下列情形之一的，市人民代表大会常务委员会应当组织对地方性法规进行清理：」
-/
def check_d7aad9c26b2b_65 := review .alternative 5
theorem rule_d7aad9c26b2b_65 (xs : List Item) :
    check_d7aad9c26b2b_65 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_d7aad9c26b2b_65 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_d7aad9c26b2b_65 (List.replicate 5 .no) = .clear := by decide
example : check_d7aad9c26b2b_65 (List.replicate 5 .unknown) = .pending := by decide
example : check_d7aad9c26b2b_65 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文
第二十条　执行政府定价的停车设施经营单位，应当执行下列规定：
（一）停放时间不超过三十分钟停车免费；
（二）路内停车位夜间停车免费；
（三）公共交通枢纽驻车换乘停车场实行低价收费；
（四）军车、警车、消防车、救护车、工程抢险车在执行公务时停车免费；
（五）肢体残疾人驾驶或乘坐的机动车停车免费；
（六）法律法规和国家、省有关减免停车收费的规定。
因特殊时段导致停车位紧张的，市人民政府可以采取临时停车措施，实行临时停车收费优惠。
分项义务 · 「执行政府定价的停车设施经营单位，应当执行下列规定：」
-/
def check_51a6279df315_20 := review .obligation 6
theorem rule_51a6279df315_20 (xs : List Item) :
    check_51a6279df315_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_51a6279df315_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_51a6279df315_20 (List.replicate 6 .yes) = .clear := by decide
example : check_51a6279df315_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_51a6279df315_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文
第二条　本市行政区域内的文明行为促进及其相关活动，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，尊重他人合法权利和自由，体现社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关活动，适用本条例。」
-/
def domain_a14bdb803209_2 : Domain := ⟨"辽宁省", "阜新市", "的文明行为促进及其相关活动", false⟩
def check_a14bdb803209_2 := route domain_a14bdb803209_2
theorem rule_a14bdb803209_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a14bdb803209_2 p c fact other = .included ↔ territory domain_a14bdb803209_2 p c ∧
    fact domain_a14bdb803209_2.subject = .yes ∧ (domain_a14bdb803209_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a14bdb803209_2 p c fact other
example : check_a14bdb803209_2 "辽宁省" "阜新市" (fun _ => .yes) .no = .included := by decide
example : check_a14bdb803209_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a14bdb803209_2 "辽宁省" "阜新市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文
第二条　本市行政区域内实施清洁取暖工作，适用本条例。
本条例所称的清洁取暖，是指利用天然气、电、地热、生物质、太阳能、工业余热、清洁化燃煤、核能等清洁化能源实现低排放、低能耗的取暖方式。
法律法规对清洁取暖工作已作规定的，从其规定。
地域和事项 · 「本市行政区域内实施清洁取暖工作，适用本条例。」
-/
def domain_272fcc10bcc2_2 : Domain := ⟨"辽宁省", "阜新市", "实施清洁取暖工作", false⟩
def check_272fcc10bcc2_2 := route domain_272fcc10bcc2_2
theorem rule_272fcc10bcc2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_272fcc10bcc2_2 p c fact other = .included ↔ territory domain_272fcc10bcc2_2 p c ∧
    fact domain_272fcc10bcc2_2.subject = .yes ∧ (domain_272fcc10bcc2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_272fcc10bcc2_2 p c fact other
example : check_272fcc10bcc2_2 "辽宁省" "阜新市" (fun _ => .yes) .no = .included := by decide
example : check_272fcc10bcc2_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_272fcc10bcc2_2 "辽宁省" "阜新市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文
第二条　本市行政区域内温泉水资源的保护、开发利用和管理，适用本条例。
地域和事项 · 「本市行政区域内温泉水资源的保护、开发利用和管理，适用本条例。」
-/
def domain_690f2cf3bbcb_2 : Domain := ⟨"辽宁省", "阜新市", "温泉水资源的保护、开发利用和管理", false⟩
def check_690f2cf3bbcb_2 := route domain_690f2cf3bbcb_2
theorem rule_690f2cf3bbcb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_690f2cf3bbcb_2 p c fact other = .included ↔ territory domain_690f2cf3bbcb_2 p c ∧
    fact domain_690f2cf3bbcb_2.subject = .yes ∧ (domain_690f2cf3bbcb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_690f2cf3bbcb_2 p c fact other
example : check_690f2cf3bbcb_2 "辽宁省" "阜新市" (fun _ => .yes) .no = .included := by decide
example : check_690f2cf3bbcb_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_690f2cf3bbcb_2 "辽宁省" "阜新市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
原文
第十一条　开发利用温泉水资源应当遵守下列规定：
（一）符合温泉水资源保护和开发利用规划；
（二）依法办理相关审批手续；
（三）按照国家技术标准安装取水计量设施，并保证计量设施正常运行；
（四）制定高效集约用水方案，采用低耗水、循环用水等节水技术、设备或者设施；
（五）温泉尾水应当进行处理，符合环境保护的相关规定后方可排放；
（六）符合相关法律法规所规定的其他条件。
分项义务 · 「开发利用温泉水资源应当遵守下列规定：」
-/
def check_690f2cf3bbcb_11 := review .obligation 6
theorem rule_690f2cf3bbcb_11 (xs : List Item) :
    check_690f2cf3bbcb_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_690f2cf3bbcb_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_690f2cf3bbcb_11 (List.replicate 6 .yes) = .clear := by decide
example : check_690f2cf3bbcb_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_690f2cf3bbcb_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文
第十六条　禁止在草原上实施下列行为：
（一）开垦草原；
（二）从事采挖植物等破坏草原植被的活动；
（三）擅自从事采土、采砂、采石等破坏草原植被的活动；
（四）擅自从事挖草炭等破坏草原植被的活动；
（五）在草原上使用剧毒、高残留以及可能导致二次中毒的农药；
（六）机动车辆擅自离开道路在草原上行驶的，抢险救灾的机动车辆除外；
（七）擅自野外用火；
（八）损毁、擅自移动草原管护设施或者标志；
（九）法律法规规定的其他禁止性行为。
分项禁止 · 「禁止在草原上实施下列行为：」
-/
def check_bdeef2c0502c_16 := review .prohibition 9
theorem rule_bdeef2c0502c_16 (xs : List Item) :
    check_bdeef2c0502c_16 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_bdeef2c0502c_16 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_bdeef2c0502c_16 (List.replicate 9 .no) = .clear := by decide
example : check_bdeef2c0502c_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_bdeef2c0502c_16 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文
第二条　在本市行政区域内从事土地沙化预防、沙化土地治理和利用活动，适用本条例。
地域和事项 · 「在本市行政区域内从事土地沙化预防、沙化土地治理和利用活动，适用本条例。」
-/
def domain_b8d03d69c54a_2 : Domain := ⟨"辽宁省", "阜新市", "从事土地沙化预防、沙化土地治理和利用活动", false⟩
def check_b8d03d69c54a_2 := route domain_b8d03d69c54a_2
theorem rule_b8d03d69c54a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8d03d69c54a_2 p c fact other = .included ↔ territory domain_b8d03d69c54a_2 p c ∧
    fact domain_b8d03d69c54a_2.subject = .yes ∧ (domain_b8d03d69c54a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8d03d69c54a_2 p c fact other
example : check_b8d03d69c54a_2 "辽宁省" "阜新市" (fun _ => .yes) .no = .included := by decide
example : check_b8d03d69c54a_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8d03d69c54a_2 "辽宁省" "阜新市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
