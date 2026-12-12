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

/- 《湘潭市住宅小区电动车充电和停放安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c
原文
第三条　电动车所有人、使用人是电动车充电和停放安全第一责任人，应当遵守下列规定：
（一）不得携带拆卸后的电动车电池入户充电；
（二）不得超出电动车使用说明规定的时长为电动车充电；
（三）不得擅自占用、损坏电动车停放场所和充电设施；
（四）其他法律、法规、规章的有关规定。
鼓励电动车所有人或者使用人投保车辆第三者责任保险、驾乘人员人身意外伤害保险和财产损失保险等相关保险。
分项义务 · 「电动车所有人、使用人是电动车充电和停放安全第一责任人，应当遵守下列规定：」
-/
def check_dbb88ad2360d_3 := review .obligation 4
theorem rule_dbb88ad2360d_3 (xs : List Item) :
    check_dbb88ad2360d_3 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dbb88ad2360d_3 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dbb88ad2360d_3 (List.replicate 4 .yes) = .clear := by decide
example : check_dbb88ad2360d_3 (List.replicate 4 .unknown) = .pending := by decide
example : check_dbb88ad2360d_3 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文
第一条　本规定适用于本市行政区域内中小学校园餐的食品安全、营养健康、膳食经费等监督管理活动。
本规定所称中小学校，包括普通中小学校、中等职业学校、特殊教育学校、专门学校。幼儿园参照本规定执行。
本规定所称校园餐，是指学校通过食堂供餐或者从供餐单位订餐等形式，集中向学生提供的膳食。
地域和事项 · 「本规定适用于本市行政区域内中小学校园餐的食品安全、营养健康、膳食经费等监督管理活动。」
-/
def domain_c987b08b0e09_1 : Domain := ⟨"湖南省", "湘潭市", "中小学校园餐的食品安全、营养健康、膳食经费等监督管理活动", false⟩
def check_c987b08b0e09_1 := route domain_c987b08b0e09_1
theorem rule_c987b08b0e09_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c987b08b0e09_1 p c fact other = .included ↔ territory domain_c987b08b0e09_1 p c ∧
    fact domain_c987b08b0e09_1.subject = .yes ∧ (domain_c987b08b0e09_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_c987b08b0e09_1 p c fact other
example : check_c987b08b0e09_1 "湖南省" "湘潭市" (fun _ => .yes) .no = .included := by decide
example : check_c987b08b0e09_1 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c987b08b0e09_1 "湖南省" "湘潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文
第二条　本条例适用于本市行政区域内历史建筑和历史文化街区的保护和管理。
本条例所称历史建筑，是指经市、县(市)人民政府确定公布的具有一定保护价值，能够反映历史风貌和地方特色，未公布为文物保护单位，也未登记为不可移动文物的建(构)筑物。
本条例所称历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并有一定规模的区域。
地域和事项 · 「本条例适用于本市行政区域内历史建筑和历史文化街区的保护和管理。」
-/
def domain_082a4fa46c50_2 : Domain := ⟨"湖南省", "湘潭市", "历史建筑和历史文化街区的保护和管理", false⟩
def check_082a4fa46c50_2 := route domain_082a4fa46c50_2
theorem rule_082a4fa46c50_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_082a4fa46c50_2 p c fact other = .included ↔ territory domain_082a4fa46c50_2 p c ∧
    fact domain_082a4fa46c50_2.subject = .yes ∧ (domain_082a4fa46c50_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_082a4fa46c50_2 p c fact other
example : check_082a4fa46c50_2 "湖南省" "湘潭市" (fun _ => .yes) .no = .included := by decide
example : check_082a4fa46c50_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_082a4fa46c50_2 "湖南省" "湘潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文
第一条　本规定适用于本市行政区域内老年人的居家养老服务及其监督管理工作。
本规定所称居家养老服务，是指以家庭为基础，以村（社区）为依托，由政府提供的基本公共服务、企业事业单位和社会组织提供的专业化服务、基层群众性自治组织和志愿者提供的公益服务组成，为居家的老年人提供生活照料、紧急救援、医疗护理、精神慰藉、心理咨询等多种形式的养老服务。
地域和事项 · 「本规定适用于本市行政区域内老年人的居家养老服务及其监督管理工作。」
-/
def domain_1dd55f92e894_1 : Domain := ⟨"湖南省", "湘潭市", "老年人的居家养老服务及其监督管理工作", false⟩
def check_1dd55f92e894_1 := route domain_1dd55f92e894_1
theorem rule_1dd55f92e894_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1dd55f92e894_1 p c fact other = .included ↔ territory domain_1dd55f92e894_1 p c ∧
    fact domain_1dd55f92e894_1.subject = .yes ∧ (domain_1dd55f92e894_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_1dd55f92e894_1 p c fact other
example : check_1dd55f92e894_1 "湖南省" "湘潭市" (fun _ => .yes) .no = .included := by decide
example : check_1dd55f92e894_1 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1dd55f92e894_1 "湖南省" "湘潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文
第二条　本市行政区域内的平安建设及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的平安建设及其监督管理活动，适用本条例。」
-/
def domain_12f1d109c61f_2 : Domain := ⟨"湖南省", "湘潭市", "的平安建设及其监督管理活动", false⟩
def check_12f1d109c61f_2 := route domain_12f1d109c61f_2
theorem rule_12f1d109c61f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12f1d109c61f_2 p c fact other = .included ↔ territory domain_12f1d109c61f_2 p c ∧
    fact domain_12f1d109c61f_2.subject = .yes ∧ (domain_12f1d109c61f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12f1d109c61f_2 p c fact other
example : check_12f1d109c61f_2 "湖南省" "湘潭市" (fun _ => .yes) .no = .included := by decide
example : check_12f1d109c61f_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12f1d109c61f_2 "湖南省" "湘潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法、法律和法规规定，体现社会主义核心价值观，符合湘潭市民文明公约，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_d06fbeb054ee_2 : Domain := ⟨"湖南省", "湘潭市", "的文明行为促进工作", false⟩
def check_d06fbeb054ee_2 := route domain_d06fbeb054ee_2
theorem rule_d06fbeb054ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d06fbeb054ee_2 p c fact other = .included ↔ territory domain_d06fbeb054ee_2 p c ∧
    fact domain_d06fbeb054ee_2.subject = .yes ∧ (domain_d06fbeb054ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d06fbeb054ee_2 p c fact other
example : check_d06fbeb054ee_2 "湖南省" "湘潭市" (fun _ => .yes) .no = .included := by decide
example : check_d06fbeb054ee_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d06fbeb054ee_2 "湖南省" "湘潭市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第十二条　在城市广场、道路临时停车泊位等公共场所连续停放时长超过三十日，且无法联系到车辆所有人的，可以认定为滞留机动车。
任何单位和个人不得将废弃机动车在城市道路、城市广场、公共停车场等公共场所停放。在公共场所停放的机动车有下列情形之一的，可以认定为废弃机动车：
（一）零部件残缺失去驾驶功能的；
（二）经认定为报废的；
（三）其他可认定为废弃机动车的情形。
公安机关交通管理部门、城市管理部门按照职责权限，可以将滞留、废弃机动车依法拖移至不妨碍交通的地点或者指定场所。
列举情形之一 · 「在公共场所停放的机动车有下列情形之一的，可以认定为废弃机动车：」
-/
def check_64764830dd78_12 := review .alternative 3
theorem rule_64764830dd78_12 (xs : List Item) :
    check_64764830dd78_12 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_64764830dd78_12 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_64764830dd78_12 (List.replicate 3 .no) = .clear := by decide
example : check_64764830dd78_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_64764830dd78_12 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第十条　电梯乘用人应当遵守电梯安全使用规定，不得实施下列行为：
（一）采用非安全手段开启电梯层门、轿门，或者使用禁止使用的电梯；
（二）携带易燃、易爆等危险物品以及其他可能影响电梯安全运行的物品乘坐电梯；
（三）使用乘客电梯运载电动摩托车等带电瓶的交通工具；
（四）在电梯内打闹、蹦跳、敲打等影响电梯正常运行的行为；
（五）损坏电梯操作按键、标识标志、报警装置及其他附属设施；
（六）其他影响电梯安全运行的行为。
乘用人违规使用电梯的，电梯使用管理责任人有权对其进行制止；由此造成的相关损失，由当事人承担。构成违反治安管理行为的，由公安部门依法给予治安管理处罚。
分项禁止 · 「电梯乘用人应当遵守电梯安全使用规定，不得实施下列行为：」
-/
def check_8e4e9413bee0_10 := review .prohibition 6
theorem rule_8e4e9413bee0_10 (xs : List Item) :
    check_8e4e9413bee0_10 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_8e4e9413bee0_10 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_8e4e9413bee0_10 (List.replicate 6 .no) = .clear := by decide
example : check_8e4e9413bee0_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_8e4e9413bee0_10 (List.replicate 5 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
