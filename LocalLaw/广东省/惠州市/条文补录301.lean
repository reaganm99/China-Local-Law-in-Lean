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

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文
第二条　本条例适用于本市行政区域内的供电设施管理、供电服务以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的供电设施管理、供电服务以及相关监督管理活动。」
-/
def domain_8f5ab9f310b9_2 : Domain := ⟨"广东省", "惠州市", "的供电设施管理、供电服务以及相关监督管理活动", false⟩
def check_8f5ab9f310b9_2 := route domain_8f5ab9f310b9_2
theorem rule_8f5ab9f310b9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8f5ab9f310b9_2 p c fact other = .included ↔ territory domain_8f5ab9f310b9_2 p c ∧
    fact domain_8f5ab9f310b9_2.subject = .yes ∧ (domain_8f5ab9f310b9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8f5ab9f310b9_2 p c fact other
example : check_8f5ab9f310b9_2 "广东省" "惠州市" (fun _ => .yes) .no = .included := by decide
example : check_8f5ab9f310b9_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8f5ab9f310b9_2 "广东省" "惠州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第十六条　重点管理区内犬只出户应当由成年人携带。
重点管理区内携带犬只出户应当遵守下列规定：
（一）使用两米以内的犬绳牵领或者装入犬笼；
（二）为犬只佩戴嘴套或者口嚼；
（三）携带智能犬牌；
（四）主动避让行人，尤其是老年人、残疾人、孕妇和儿童；
（五）乘坐电梯避开高峰时段，同时采取收紧犬绳、怀抱犬只或者将犬只装入犬笼等措施；
（六）不乘坐公共汽车等公共交通工具，盲人携带导盲犬和肢体重残人携带扶助犬除外；
（七）乘坐出租车、网约车的，需要征得驾驶员和其他搭乘人的同意；
（八）即时清除犬只粪便等排泄物；
（九）法律法规的其他规定。
分项义务 · 「重点管理区内携带犬只出户应当遵守下列规定：」
-/
def check_88a671645e71_16 := review .obligation 9
theorem rule_88a671645e71_16 (xs : List Item) :
    check_88a671645e71_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_88a671645e71_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_88a671645e71_16 (List.replicate 9 .yes) = .clear := by decide
example : check_88a671645e71_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_88a671645e71_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第二十一条　从事犬只销售、寄养、训练、美容等经营活动应当遵守下列规定：
（一）依法办理相关登记、证明；
（二）场所符合市容和环境卫生要求，按规定配备冲洗、消毒、污物处理等设施；
（三）场所符合动物防疫要求，做好免疫、消毒等动物疫病预防工作；
（四）告知犬只买受人关于养犬管理的相关规定，如实记录销售犬只的品种、数量；
（五）法律法规的其他规定。
不得违反法律、法规以及管理规约将住宅改变为从事犬只销售、寄养、训练、美容的经营性用房。将住宅改变为上述经营性用房的，除遵守法律、法规以及管理规约外，应当经有利害关系的业主一致同意。
分项义务 · 「从事犬只销售、寄养、训练、美容等经营活动应当遵守下列规定：」
-/
def check_88a671645e71_21 := review .obligation 5
theorem rule_88a671645e71_21 (xs : List Item) :
    check_88a671645e71_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_88a671645e71_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_88a671645e71_21 (List.replicate 5 .yes) = .clear := by decide
example : check_88a671645e71_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_88a671645e71_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第三十条　有下列情形之一的，十年内不予办理养犬登记：
（一）遗弃或者虐待犬只的；
（二）违法饲养烈性犬并伤害他人的；
（三）驱使犬只伤害他人的。
养犬人非因前款情形，违反本条例规定两年内累计被行政处罚三次以上的，自最后一次行政处罚作出之日起三年内不予办理养犬登记。
列举情形之一 · 「有下列情形之一的，十年内不予办理养犬登记：」
-/
def check_88a671645e71_30 := review .alternative 3
theorem rule_88a671645e71_30 (xs : List Item) :
    check_88a671645e71_30 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_88a671645e71_30 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_88a671645e71_30 (List.replicate 3 .no) = .clear := by decide
example : check_88a671645e71_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_88a671645e71_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文
第十六条　历史建筑保护规划应当包括下列内容：
（一）历史资料情况；
（二）保护利用原则和规划重点内容；
（三）历史建筑价值评估和存在问题；
（四）划定核心保护范围和建设控制地带界限，制定相应的保护控制要求；
（五）分类保护要求；
（六）历史建筑保护图则；
（七）实施措施与建议。
分项义务 · 「历史建筑保护规划应当包括下列内容：」
-/
def check_635bac02ae35_16 := review .obligation 7
theorem rule_635bac02ae35_16 (xs : List Item) :
    check_635bac02ae35_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_635bac02ae35_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_635bac02ae35_16 (List.replicate 7 .yes) = .clear := by decide
example : check_635bac02ae35_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_635bac02ae35_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文
第二条　本条例适用于本市行政区域内扬尘污染的防治和监督管理活动。
本条例所称扬尘污染，是指建设工程施工、建（构）筑物拆除、物料运输与堆放、道路保洁和绿化养护等活动以及地面裸露产生的颗粒物造成的大气污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染的防治和监督管理活动。」
-/
def domain_48f6f62d7d98_2 : Domain := ⟨"广东省", "惠州市", "扬尘污染的防治和监督管理活动", false⟩
def check_48f6f62d7d98_2 := route domain_48f6f62d7d98_2
theorem rule_48f6f62d7d98_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48f6f62d7d98_2 p c fact other = .included ↔ territory domain_48f6f62d7d98_2 p c ∧
    fact domain_48f6f62d7d98_2.subject = .yes ∧ (domain_48f6f62d7d98_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48f6f62d7d98_2 p c fact other
example : check_48f6f62d7d98_2 "广东省" "惠州市" (fun _ => .yes) .no = .included := by decide
example : check_48f6f62d7d98_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48f6f62d7d98_2 "广东省" "惠州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文
第二条　本市行政区域内的文明行为促进及相关工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，遵守宪法和法律法规，彰显社会公德、职业道德、家庭美德、个人品德，维护公序良俗，体现社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及相关工作，适用本条例。」
-/
def domain_43dc1652ebf3_2 : Domain := ⟨"广东省", "惠州市", "的文明行为促进及相关工作", false⟩
def check_43dc1652ebf3_2 := route domain_43dc1652ebf3_2
theorem rule_43dc1652ebf3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43dc1652ebf3_2 p c fact other = .included ↔ territory domain_43dc1652ebf3_2 p c ∧
    fact domain_43dc1652ebf3_2.subject = .yes ∧ (domain_43dc1652ebf3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43dc1652ebf3_2 p c fact other
example : check_43dc1652ebf3_2 "广东省" "惠州市" (fun _ => .yes) .no = .included := by decide
example : check_43dc1652ebf3_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43dc1652ebf3_2 "广东省" "惠州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文
第二条　本条例适用于本市行政区域内暴雨灾害的预警、响应及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内暴雨灾害的预警、响应及其相关管理活动。」
-/
def domain_827649f3ef20_2 : Domain := ⟨"广东省", "惠州市", "暴雨灾害的预警、响应及其相关管理活动", false⟩
def check_827649f3ef20_2 := route domain_827649f3ef20_2
theorem rule_827649f3ef20_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_827649f3ef20_2 p c fact other = .included ↔ territory domain_827649f3ef20_2 p c ∧
    fact domain_827649f3ef20_2.subject = .yes ∧ (domain_827649f3ef20_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_827649f3ef20_2 p c fact other
example : check_827649f3ef20_2 "广东省" "惠州市" (fun _ => .yes) .no = .included := by decide
example : check_827649f3ef20_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_827649f3ef20_2 "广东省" "惠州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第二条　本条例适用于本市行政区域内西枝江流域的干流、支流、湖泊、水库、渠道等地表水体和地下水体水质保护。
地域和事项 · 「本条例适用于本市行政区域内西枝江流域的干流、支流、湖泊、水库、渠道等地表水体和地下水体水质保护。」
-/
def domain_0faa1de155e8_2 : Domain := ⟨"广东省", "惠州市", "西枝江流域的干流、支流、湖泊、水库、渠道等地表水体和地下水体水质保护", false⟩
def check_0faa1de155e8_2 := route domain_0faa1de155e8_2
theorem rule_0faa1de155e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0faa1de155e8_2 p c fact other = .included ↔ territory domain_0faa1de155e8_2 p c ∧
    fact domain_0faa1de155e8_2.subject = .yes ∧ (domain_0faa1de155e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0faa1de155e8_2 p c fact other
example : check_0faa1de155e8_2 "广东省" "惠州市" (fun _ => .yes) .no = .included := by decide
example : check_0faa1de155e8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0faa1de155e8_2 "广东省" "惠州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文
第二条　本条例适用于本市行政区域内的野外用火管理。
本条例所称野外，是指居民点外的林地、耕地、农田、山地、绿地、荒地、滩涂、堤岸等区域。
地域和事项 · 「本条例适用于本市行政区域内的野外用火管理。」
-/
def domain_7d65edd5e64d_2 : Domain := ⟨"广东省", "惠州市", "的野外用火管理", false⟩
def check_7d65edd5e64d_2 := route domain_7d65edd5e64d_2
theorem rule_7d65edd5e64d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7d65edd5e64d_2 p c fact other = .included ↔ territory domain_7d65edd5e64d_2 p c ∧
    fact domain_7d65edd5e64d_2.subject = .yes ∧ (domain_7d65edd5e64d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7d65edd5e64d_2 p c fact other
example : check_7d65edd5e64d_2 "广东省" "惠州市" (fun _ => .yes) .no = .included := by decide
example : check_7d65edd5e64d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7d65edd5e64d_2 "广东省" "惠州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文
第八条　森林防火区野外禁止下列行为：
（一）上坟烧纸、烧香点烛等；
（二）燃放烟花爆竹、孔明灯等；
（三）携带易燃易爆物品；
（四）吸烟、野炊、烧烤、烤火、使用火把照明；
（五）烧黄蜂、熏蛇鼠、烧山狩猎；
（六）炼山、烧杂、烧灰积肥、烧荒烧炭或者烧秸秆、田基草、果园草等；
（七）其他容易引起森林火灾的用火行为。
在森林防火区因特殊情况确需野外用火的，应当依照《广东省森林防火条例》的有关规定执行。
分项禁止 · 「森林防火区野外禁止下列行为：」
-/
def check_7d65edd5e64d_8 := review .prohibition 7
theorem rule_7d65edd5e64d_8 (xs : List Item) :
    check_7d65edd5e64d_8 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_7d65edd5e64d_8 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_7d65edd5e64d_8 (List.replicate 7 .no) = .clear := by decide
example : check_7d65edd5e64d_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_7d65edd5e64d_8 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第四条　市人民政府设置的惠州西湖风景名胜区管理机构负责惠州西湖风景名胜区的保护、利用和统一管理工作，履行下列职责：
（一）宣传贯彻有关法律、法规和政策；
（二）参与编制和实施风景名胜区规划；
（三）保护风景名胜资源及其生态环境；
（四）组织合理开发利用风景名胜资源；
（五）维护和管理风景名胜区基础设施和公共服务设施，改善游览服务条件；
（六）制定风景名胜区的游览、观光等公共守则，负责风景名胜区内游览秩序、环境卫生、商业和服务业的管理；
（七）负责风景名胜区森林防火宣传、火灾隐患排查；
（八）负责风景名胜区档案资料的收集、保存、查询和利用；
（九）法律、法规规定和市人民政府依法赋予的其他职责。
分项义务 · 「市人民政府设置的惠州西湖风景名胜区管理机构负责惠州西湖风景名胜区的保护、利用和统一管理工作，履行下列职责：」
-/
def check_ac2da1bd71ad_4 := review .obligation 9
theorem rule_ac2da1bd71ad_4 (xs : List Item) :
    check_ac2da1bd71ad_4 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ac2da1bd71ad_4 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ac2da1bd71ad_4 (List.replicate 9 .yes) = .clear := by decide
example : check_ac2da1bd71ad_4 (List.replicate 9 .unknown) = .pending := by decide
example : check_ac2da1bd71ad_4 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement
