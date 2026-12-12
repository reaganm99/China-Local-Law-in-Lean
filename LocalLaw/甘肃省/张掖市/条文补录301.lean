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

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文
第二十二条　机动车驾驶人应当遵守下列规定：
（一）按照交通信号通行；
（二）通过路口、人行横道时礼让行人；
（三）不在禁止鸣喇叭区域或路段鸣喇叭，警车、消防救援车、救护车、工程救险车等特种车辆非执行紧急任务时，不得使用警报器、标志灯具；
（四）不得违规停放。
分项义务 · 「机动车驾驶人应当遵守下列规定：」
-/
def check_36941edfa4e5_22 := review .obligation 4
theorem rule_36941edfa4e5_22 (xs : List Item) :
    check_36941edfa4e5_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_36941edfa4e5_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_36941edfa4e5_22 (List.replicate 4 .yes) = .clear := by decide
example : check_36941edfa4e5_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_36941edfa4e5_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文
第二十三条　行人、乘车人应当遵守下列规定：
（一）通过有交通信号灯的路口应当按照道路交通信号指示通行，不得闯红灯；
（二）不得在车行道上等候、招引、拦截车辆、玩耍、追逐、赶骑牲畜或者发放广告、兜售物品等；
（三）不得跨越、穿越、倚坐道路隔离设施；
（四）不得携带易燃易爆等危险物品乘车；
（五）不得向车外抛洒物品；
（六）乘坐公交车，应当在停靠站点排队乘车，不得在公交车前后逗留或者横穿；
（七）不得干扰驾驶或有其他影响驾驶人安全驾驶的行为。
分项义务 · 「行人、乘车人应当遵守下列规定：」
-/
def check_36941edfa4e5_23 := review .obligation 7
theorem rule_36941edfa4e5_23 (xs : List Item) :
    check_36941edfa4e5_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_36941edfa4e5_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_36941edfa4e5_23 (List.replicate 7 .yes) = .clear := by decide
example : check_36941edfa4e5_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_36941edfa4e5_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文
第四十三条　驾驶电动车在城市道路行驶应当遵守下列规定：
（一）不得穿插通行；
（二）不得逆向行驶；
（三）不得在城市限行或者禁行道路上通行；
（四）按规定佩戴安全头盔；
（五）不得驾驶拼装、改装的电动车；
（六）不得违反道路交通安全法律、法规的其他规定。
分项义务 · 「驾驶电动车在城市道路行驶应当遵守下列规定：」
-/
def check_36941edfa4e5_43 := review .obligation 6
theorem rule_36941edfa4e5_43 (xs : List Item) :
    check_36941edfa4e5_43 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_36941edfa4e5_43 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_36941edfa4e5_43 (List.replicate 6 .yes) = .clear := by decide
example : check_36941edfa4e5_43 (List.replicate 6 .unknown) = .pending := by decide
example : check_36941edfa4e5_43 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_6f8457095d3f_2 : Domain := ⟨"甘肃省", "张掖市", "大气污染防治及其监督管理活动", false⟩
def check_6f8457095d3f_2 := route domain_6f8457095d3f_2
theorem rule_6f8457095d3f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f8457095d3f_2 p c fact other = .included ↔ territory domain_6f8457095d3f_2 p c ∧
    fact domain_6f8457095d3f_2.subject = .yes ∧ (domain_6f8457095d3f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f8457095d3f_2 p c fact other
example : check_6f8457095d3f_2 "甘肃省" "张掖市" (fun _ => .yes) .no = .included := by decide
example : check_6f8457095d3f_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f8457095d3f_2 "甘肃省" "张掖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文
第二条　本条例适用于本市行政区域内文明行为的促进及相关工作。
本条例所称文明行为，是指遵守宪法和法律法规规定，践行社会主义核心价值观，恪守社会主义道德，维护公序良俗，倡导绿色环保，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内文明行为的促进及相关工作。」
-/
def domain_f91168fe104d_2 : Domain := ⟨"甘肃省", "张掖市", "文明行为的促进及相关工作", false⟩
def check_f91168fe104d_2 := route domain_f91168fe104d_2
theorem rule_f91168fe104d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f91168fe104d_2 p c fact other = .included ↔ territory domain_f91168fe104d_2 p c ∧
    fact domain_f91168fe104d_2.subject = .yes ∧ (domain_f91168fe104d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f91168fe104d_2 p c fact other
example : check_f91168fe104d_2 "甘肃省" "张掖市" (fun _ => .yes) .no = .included := by decide
example : check_f91168fe104d_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f91168fe104d_2 "甘肃省" "张掖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文
第二条　本市行政区域内促进社会信用环境建设、社会信用信息管理和应用、信用主体权益保障、信用服务业监管等社会信用体系建设相关活动，适用本条例。法律、法规另有规定的，依照其规定执行。
地域及另有规定 · 「本市行政区域内促进社会信用环境建设、社会信用信息管理和应用、信用主体权益保障、信用服务业监管等社会信用体系建设相关活动，适用本条例。法律、法规另有规定的，依照其规定执行。」
-/
def domain_409d5a319aa2_2 : Domain := ⟨"甘肃省", "张掖市", "促进社会信用环境建设、社会信用信息管理和应用、信用主体权益保障、信用服务业监管等社会信用体系建设相关活动", true⟩
def check_409d5a319aa2_2 := route domain_409d5a319aa2_2
theorem rule_409d5a319aa2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_409d5a319aa2_2 p c fact other = .included ↔ territory domain_409d5a319aa2_2 p c ∧
    fact domain_409d5a319aa2_2.subject = .yes ∧ (domain_409d5a319aa2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_409d5a319aa2_2 p c fact other
example : check_409d5a319aa2_2 "甘肃省" "张掖市" (fun _ => .yes) .no = .included := by decide
example : check_409d5a319aa2_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_409d5a319aa2_2 "甘肃省" "张掖市" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_409d5a319aa2_2 "甘肃省" "张掖市" (fun _ => .yes) .yes = .refer := by decide
example : check_409d5a319aa2_2 "甘肃省" "张掖市" (fun _ => .yes) .unknown = .unconfirmed := by decide

end LocalLaw.Supplement
