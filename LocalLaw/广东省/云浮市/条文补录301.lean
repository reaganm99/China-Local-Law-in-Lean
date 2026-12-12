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

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文
第二条　本条例适用于本市行政区域内的全民阅读服务、促进、保障等活动。
地域和事项 · 「本条例适用于本市行政区域内的全民阅读服务、促进、保障等活动。」
-/
def domain_e2026add92f2_2 : Domain := ⟨"广东省", "云浮市", "的全民阅读服务、促进、保障等活动", false⟩
def check_e2026add92f2_2 := route domain_e2026add92f2_2
theorem rule_e2026add92f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2026add92f2_2 p c fact other = .included ↔ territory domain_e2026add92f2_2 p c ∧
    fact domain_e2026add92f2_2.subject = .yes ∧ (domain_e2026add92f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2026add92f2_2 p c fact other
example : check_e2026add92f2_2 "广东省" "云浮市" (fun _ => .yes) .no = .included := by decide
example : check_e2026add92f2_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2026add92f2_2 "广东省" "云浮市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第二条　本条例适用于本市行政区域内城市建成区以及其他由市、县（市、区）人民政府确定并公布实行城市化管理区域的市容和环境卫生管理。
地域和事项 · 「本条例适用于本市行政区域内城市建成区以及其他由市、县（市、区）人民政府确定并公布实行城市化管理区域的市容和环境卫生管理。」
-/
def domain_00aef399f7f7_2 : Domain := ⟨"广东省", "云浮市", "城市建成区以及其他由市、县（市、区）人民政府确定并公布实行城市化管理区域的市容和环境卫生管理", false⟩
def check_00aef399f7f7_2 := route domain_00aef399f7f7_2
theorem rule_00aef399f7f7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_00aef399f7f7_2 p c fact other = .included ↔ territory domain_00aef399f7f7_2 p c ∧
    fact domain_00aef399f7f7_2.subject = .yes ∧ (domain_00aef399f7f7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_00aef399f7f7_2 p c fact other
example : check_00aef399f7f7_2 "广东省" "云浮市" (fun _ => .yes) .no = .included := by decide
example : check_00aef399f7f7_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_00aef399f7f7_2 "广东省" "云浮市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文
第二条　本条例适用于本市行政区域内工业园区的规划建设、服务保障和交流合作等活动。
本条例所称工业园区，是指由国务院或者省人民政府批准设立的，以发展工业为主的经济技术开发区、高新技术产业开发区、产业园等各类园区。
地域和事项 · 「本条例适用于本市行政区域内工业园区的规划建设、服务保障和交流合作等活动。」
-/
def domain_116f64bd05ae_2 : Domain := ⟨"广东省", "云浮市", "工业园区的规划建设、服务保障和交流合作等活动", false⟩
def check_116f64bd05ae_2 := route domain_116f64bd05ae_2
theorem rule_116f64bd05ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_116f64bd05ae_2 p c fact other = .included ↔ territory domain_116f64bd05ae_2 p c ∧
    fact domain_116f64bd05ae_2.subject = .yes ∧ (domain_116f64bd05ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_116f64bd05ae_2 p c fact other
example : check_116f64bd05ae_2 "广东省" "云浮市" (fun _ => .yes) .no = .included := by decide
example : check_116f64bd05ae_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_116f64bd05ae_2 "广东省" "云浮市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求，不违背公序良俗，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及相关活动。」
-/
def domain_d797307f3cdf_2 : Domain := ⟨"广东省", "云浮市", "的文明行为促进工作及相关活动", false⟩
def check_d797307f3cdf_2 := route domain_d797307f3cdf_2
theorem rule_d797307f3cdf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d797307f3cdf_2 p c fact other = .included ↔ territory domain_d797307f3cdf_2 p c ∧
    fact domain_d797307f3cdf_2.subject = .yes ∧ (domain_d797307f3cdf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d797307f3cdf_2 p c fact other
example : check_d797307f3cdf_2 "广东省" "云浮市" (fun _ => .yes) .no = .included := by decide
example : check_d797307f3cdf_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d797307f3cdf_2 "广东省" "云浮市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文
第二条　本条例适用于本市行政区域内的暴雨灾害预防、监测、预报、预警、应急处置、防御保障及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内的暴雨灾害预防、监测、预报、预警、应急处置、防御保障及其相关管理活动。」
-/
def domain_a3bfdf7b4694_2 : Domain := ⟨"广东省", "云浮市", "的暴雨灾害预防、监测、预报、预警、应急处置、防御保障及其相关管理活动", false⟩
def check_a3bfdf7b4694_2 := route domain_a3bfdf7b4694_2
theorem rule_a3bfdf7b4694_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3bfdf7b4694_2 p c fact other = .included ↔ territory domain_a3bfdf7b4694_2 p c ∧
    fact domain_a3bfdf7b4694_2.subject = .yes ∧ (domain_a3bfdf7b4694_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3bfdf7b4694_2 p c fact other
example : check_a3bfdf7b4694_2 "广东省" "云浮市" (fun _ => .yes) .no = .included := by decide
example : check_a3bfdf7b4694_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3bfdf7b4694_2 "广东省" "云浮市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文
第二条　本条例适用于本市行政区域内城乡生活垃圾的源头减量，分类投放、收集、运输、处理及监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内城乡生活垃圾的源头减量，分类投放、收集、运输、处理及监督管理等活动。」
-/
def domain_00da94801d25_2 : Domain := ⟨"广东省", "云浮市", "城乡生活垃圾的源头减量，分类投放、收集、运输、处理及监督管理等活动", false⟩
def check_00da94801d25_2 := route domain_00da94801d25_2
theorem rule_00da94801d25_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_00da94801d25_2 p c fact other = .included ↔ territory domain_00da94801d25_2 p c ∧
    fact domain_00da94801d25_2.subject = .yes ∧ (domain_00da94801d25_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_00da94801d25_2 p c fact other
example : check_00da94801d25_2 "广东省" "云浮市" (fun _ => .yes) .no = .included := by decide
example : check_00da94801d25_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_00da94801d25_2 "广东省" "云浮市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文
第二条　本条例适用于本市行政区域内畜禽养殖场和养殖户的养殖污染防治。
地域和事项 · 「本条例适用于本市行政区域内畜禽养殖场和养殖户的养殖污染防治。」
-/
def domain_212ff0d5ddb7_2 : Domain := ⟨"广东省", "云浮市", "畜禽养殖场和养殖户的养殖污染防治", false⟩
def check_212ff0d5ddb7_2 := route domain_212ff0d5ddb7_2
theorem rule_212ff0d5ddb7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_212ff0d5ddb7_2 p c fact other = .included ↔ territory domain_212ff0d5ddb7_2 p c ∧
    fact domain_212ff0d5ddb7_2.subject = .yes ∧ (domain_212ff0d5ddb7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_212ff0d5ddb7_2 p c fact other
example : check_212ff0d5ddb7_2 "广东省" "云浮市" (fun _ => .yes) .no = .included := by decide
example : check_212ff0d5ddb7_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_212ff0d5ddb7_2 "广东省" "云浮市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文
第十四条　在磨刀山遗址的保护范围内，禁止下列行为：
（一）存放危害磨刀山遗址安全的易燃、易爆、放射性、腐蚀性危险物品；
（二）擅自从事采石、采矿、取土；
（三）新建坟墓；
（四）违法排放、贮存污水、废气、危险废物和其他污染物；
（五）刻划、涂污或者损坏遗址；
（六）损毁、拆除或者擅自移动遗址保护标志、地理界标；
（七）打井、挖塘、挖砂、挖渠、垦荒、深翻土地、平整土丘等；
（八）种植危害遗址安全的深根系植物；
（九）其他可能影响磨刀山遗址安全及其环境的活动。
前款第八项规定的危害遗址安全的深根系植物名录由郁南县人民政府制定并公布。
分项禁止 · 「在磨刀山遗址的保护范围内，禁止下列行为：」
-/
def check_ff5339fdfd24_14 := review .prohibition 9
theorem rule_ff5339fdfd24_14 (xs : List Item) :
    check_ff5339fdfd24_14 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_ff5339fdfd24_14 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_ff5339fdfd24_14 (List.replicate 9 .no) = .clear := by decide
example : check_ff5339fdfd24_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_ff5339fdfd24_14 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文
第二十八条　任何单位和个人不得从事下列行为：
（一）擅自使用或者伪造郁南无核黄皮地理标志产品名称及专用标志；
（二）伪造、擅自制造郁南无核黄皮地理标志证明商标标识或者销售伪造、擅自制造的郁南无核黄皮地理标志证明商标标识；
（三）其他侵犯郁南无核黄皮知识产权的行为。
分项禁止 · 「任何单位和个人不得从事下列行为：」
-/
def check_1f38f23d24cc_28 := review .prohibition 3
theorem rule_1f38f23d24cc_28 (xs : List Item) :
    check_1f38f23d24cc_28 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_1f38f23d24cc_28 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_1f38f23d24cc_28 (List.replicate 3 .no) = .clear := by decide
example : check_1f38f23d24cc_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_1f38f23d24cc_28 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
