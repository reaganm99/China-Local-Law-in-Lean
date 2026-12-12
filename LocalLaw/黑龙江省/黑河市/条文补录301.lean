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

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第三条　地方立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动本行政区域法治建设；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动本行政区域高质量发展；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威，不得与宪法、法律、法规相抵触；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持从实际出发，适应经济社会发展和全面深化改革的要求，坚持问题导向，体现地方特色，地方性法规的规定应当明确、具体，具有针对性和可执行性，对上位法已经明确规定的，一般不作重复性规定；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在推进市域治理体系和治理能力现代化中的重要作用。
分项义务 · 「地方立法应当遵循下列原则：」
-/
def check_d1e809aaf680_3 := review .obligation 7
theorem rule_d1e809aaf680_3 (xs : List Item) :
    check_d1e809aaf680_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d1e809aaf680_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d1e809aaf680_3 (List.replicate 7 .yes) = .clear := by decide
example : check_d1e809aaf680_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_d1e809aaf680_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文
第二条　本条例适用于本市行政区域内反餐饮浪费及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内反餐饮浪费及其监督管理活动。」
-/
def domain_4bab1cb1801d_2 : Domain := ⟨"黑龙江省", "黑河市", "反餐饮浪费及其监督管理活动", false⟩
def check_4bab1cb1801d_2 := route domain_4bab1cb1801d_2
theorem rule_4bab1cb1801d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4bab1cb1801d_2 p c fact other = .included ↔ territory domain_4bab1cb1801d_2 p c ∧
    fact domain_4bab1cb1801d_2.subject = .yes ∧ (domain_4bab1cb1801d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4bab1cb1801d_2 p c fact other
example : check_4bab1cb1801d_2 "黑龙江省" "黑河市" (fun _ => .yes) .no = .included := by decide
example : check_4bab1cb1801d_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4bab1cb1801d_2 "黑龙江省" "黑河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文
第二条　本条例适用于本市行政区域内寒区试车产业服务有关工作。
地域和事项 · 「本条例适用于本市行政区域内寒区试车产业服务有关工作。」
-/
def domain_886aef6abb1e_2 : Domain := ⟨"黑龙江省", "黑河市", "寒区试车产业服务有关工作", false⟩
def check_886aef6abb1e_2 := route domain_886aef6abb1e_2
theorem rule_886aef6abb1e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_886aef6abb1e_2 p c fact other = .included ↔ territory domain_886aef6abb1e_2 p c ∧
    fact domain_886aef6abb1e_2.subject = .yes ∧ (domain_886aef6abb1e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_886aef6abb1e_2 p c fact other
example : check_886aef6abb1e_2 "黑龙江省" "黑河市" (fun _ => .yes) .no = .included := by decide
example : check_886aef6abb1e_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_886aef6abb1e_2 "黑龙江省" "黑河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第三十五条　居民小区容貌应当符合下列要求：
（一）路面完好整洁；
（二）环境整洁卫生，无乱堆杂物、违法搭建和摆摊设点现象，无侵占公共场地现象；
（三）施划停车泊位，车辆在划定的车位内有序停放，不堵塞道路；
（四）楼道、电梯无乱张贴、乱刻画、乱涂写现象；
（五）绿化、美化，绿地以及绿化植物定期养护，无侵占绿地或者毁绿种地现象；
（六）其他应符合居民小区容貌要求的。
分项义务 · 「居民小区容貌应当符合下列要求：」
-/
def check_0667f4dd3dec_35 := review .obligation 6
theorem rule_0667f4dd3dec_35 (xs : List Item) :
    check_0667f4dd3dec_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0667f4dd3dec_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0667f4dd3dec_35 (List.replicate 6 .yes) = .clear := by decide
example : check_0667f4dd3dec_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_0667f4dd3dec_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗，弘扬时代新风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_b6d9d8eb846f_2 : Domain := ⟨"黑龙江省", "黑河市", "的文明行为促进工作", false⟩
def check_b6d9d8eb846f_2 := route domain_b6d9d8eb846f_2
theorem rule_b6d9d8eb846f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b6d9d8eb846f_2 p c fact other = .included ↔ territory domain_b6d9d8eb846f_2 p c ∧
    fact domain_b6d9d8eb846f_2.subject = .yes ∧ (domain_b6d9d8eb846f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b6d9d8eb846f_2 p c fact other
example : check_b6d9d8eb846f_2 "黑龙江省" "黑河市" (fun _ => .yes) .no = .included := by decide
example : check_b6d9d8eb846f_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b6d9d8eb846f_2 "黑龙江省" "黑河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文
第二条　本条例适用于本市行政区域内网格化管理服务以及相关活动。
本条例所称网格化管理服务，是指以网格为基本依托，坚持党建引领，统筹基层管理服务工作，整合各方力量，运用数字化、信息化等技术手段，为群众提供服务和进行管理的活动。
地域和事项 · 「本条例适用于本市行政区域内网格化管理服务以及相关活动。」
-/
def domain_0b076f2f1946_2 : Domain := ⟨"黑龙江省", "黑河市", "网格化管理服务以及相关活动", false⟩
def check_0b076f2f1946_2 := route domain_0b076f2f1946_2
theorem rule_0b076f2f1946_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0b076f2f1946_2 p c fact other = .included ↔ territory domain_0b076f2f1946_2 p c ∧
    fact domain_0b076f2f1946_2.subject = .yes ∧ (domain_0b076f2f1946_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0b076f2f1946_2 p c fact other
example : check_0b076f2f1946_2 "黑龙江省" "黑河市" (fun _ => .yes) .no = .included := by decide
example : check_0b076f2f1946_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0b076f2f1946_2 "黑龙江省" "黑河市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护及相关管理活动。
本条例所称饮用水水源，是指通过输水管网提供饮用水，且供水人口一千人以上的集中式饮用水水源，包括饮用水地表水源和饮用水地下水源。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护及相关管理活动。」
-/
def domain_a86f8e2c5bfa_2 : Domain := ⟨"黑龙江省", "黑河市", "饮用水水源的保护及相关管理活动", false⟩
def check_a86f8e2c5bfa_2 := route domain_a86f8e2c5bfa_2
theorem rule_a86f8e2c5bfa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a86f8e2c5bfa_2 p c fact other = .included ↔ territory domain_a86f8e2c5bfa_2 p c ∧
    fact domain_a86f8e2c5bfa_2.subject = .yes ∧ (domain_a86f8e2c5bfa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a86f8e2c5bfa_2 p c fact other
example : check_a86f8e2c5bfa_2 "黑龙江省" "黑河市" (fun _ => .yes) .no = .included := by decide
example : check_a86f8e2c5bfa_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a86f8e2c5bfa_2 "黑龙江省" "黑河市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
