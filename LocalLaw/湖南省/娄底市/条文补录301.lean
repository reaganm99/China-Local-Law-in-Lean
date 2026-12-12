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

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文
第十六条　在森林公园内禁止下列行为：
（一）采石、采砂、取土、采矿、放养畜禽、围湖造地、毁林开垦、毁损溶洞资源等破坏景观、植被和地形地貌的；
（二）损毁、采伐或者擅自移植古树名木、珍稀植物；
（三）擅自围、填、堵、截自然水系，改变自然水系状态；
（四）猎捕、伤害野生动物或者妨碍野生动物生息繁衍；
（五）在禁火区燃放孔明灯、吸烟和使用明火，在非指定区域生火烧烤、焚烧香烛、燃放烟花爆竹；
（六）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（七）擅自设置、发布户外广告；
（八）损毁公共服务设施、设备；
（九）刻划、涂污竹木、岩石、建筑物、构筑物以及其他设施；
（十）砍柴，采折花草、树枝，擅自采挖树根（兜）、竹笋、药材等野生植物；
（十一）擅自进入生态保育区和其他禁止进入的区域，或者在未开放区域开展野外探险、攀岩等危险性活动；
（十二）擅自摆摊设点、兜售物品；
（十三）法律、法规禁止的其他行为。
分项禁止 · 「在森林公园内禁止下列行为：」
-/
def check_61a10b6a14ea_16 := review .prohibition 13
theorem rule_61a10b6a14ea_16 (xs : List Item) :
    check_61a10b6a14ea_16 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_61a10b6a14ea_16 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_61a10b6a14ea_16 (List.replicate 13 .no) = .clear := by decide
example : check_61a10b6a14ea_16 (List.replicate 13 .unknown) = .pending := by decide
example : check_61a10b6a14ea_16 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关工作。」
-/
def domain_b0d5e4261d63_2 : Domain := ⟨"湖南省", "娄底市", "的文明行为促进及其相关工作", false⟩
def check_b0d5e4261d63_2 := route domain_b0d5e4261d63_2
theorem rule_b0d5e4261d63_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0d5e4261d63_2 p c fact other = .included ↔ territory domain_b0d5e4261d63_2 p c ∧
    fact domain_b0d5e4261d63_2.subject = .yes ∧ (domain_b0d5e4261d63_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0d5e4261d63_2 p c fact other
example : check_b0d5e4261d63_2 "湖南省" "娄底市" (fun _ => .yes) .no = .included := by decide
example : check_b0d5e4261d63_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0d5e4261d63_2 "湖南省" "娄底市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文
第四条　市、县（市、区）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
市、县（市、区）精神文明建设指导委员会的办事机构具体负责本行政区域内的文明行为促进工作，履行下列职责：
（一）拟定文明行为促进工作规划、计划；
（二）开展精神文明创建活动；
（三）建立联席会议制度，指导、协调、检查、考核和通报文明行为促进工作；
（四）督促有关单位查处不文明行为；
（五）总结推广文明行为先进典型和经验；
（六）依法应当履行的其他职责。
分项义务 · 「市、县（市、区）精神文明建设指导委员会的办事机构具体负责本行政区域内的文明行为促进工作，履行下列职责：」
-/
def check_b0d5e4261d63_4 := review .obligation 6
theorem rule_b0d5e4261d63_4 (xs : List Item) :
    check_b0d5e4261d63_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b0d5e4261d63_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b0d5e4261d63_4 (List.replicate 6 .yes) = .clear := by decide
example : check_b0d5e4261d63_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_b0d5e4261d63_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文
第一条　本条例适用于本市行政区域内城市、县城建成区以及县级人民政府确定的具备机动车停车管理条件的其他区域的停车设施和停车行为的管理活动。
本条例所称停车设施，是指供机动车停放的公共停车场、专用停车场和道路临时停车泊位。公共停车场是指在城市道路外供公众停放车辆的场所；专用停车场是指主要供本单位或者本住宅区停放车辆的场所；道路临时停车泊位是指城市道路上供公众临时停放车辆的场所。
地域和事项 · 「本条例适用于本市行政区域内城市、县城建成区以及县级人民政府确定的具备机动车停车管理条件的其他区域的停车设施和停车行为的管理活动。」
-/
def domain_a03aa7bff4ff_1 : Domain := ⟨"湖南省", "娄底市", "城市、县城建成区以及县级人民政府确定的具备机动车停车管理条件的其他区域的停车设施和停车行为的管理活动", false⟩
def check_a03aa7bff4ff_1 := route domain_a03aa7bff4ff_1
theorem rule_a03aa7bff4ff_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a03aa7bff4ff_1 p c fact other = .included ↔ territory domain_a03aa7bff4ff_1 p c ∧
    fact domain_a03aa7bff4ff_1.subject = .yes ∧ (domain_a03aa7bff4ff_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_a03aa7bff4ff_1 p c fact other
example : check_a03aa7bff4ff_1 "湖南省" "娄底市" (fun _ => .yes) .no = .included := by decide
example : check_a03aa7bff4ff_1 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a03aa7bff4ff_1 "湖南省" "娄底市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文
第十二条　机动车驾驶人在停车场停放车辆，应当遵守下列规定：
（一）将车辆停放在停车泊位内；
（二）按照标识、标线要求停放；
（三）服从管理人员的指挥；
（四）非残疾人驾驶的机动车不得占用残疾人专用车位，非电动车不得占用电动车充电车位；
（五）法律法规关于停车行为的其他规定。
分项义务 · 「机动车驾驶人在停车场停放车辆，应当遵守下列规定：」
-/
def check_a03aa7bff4ff_12 := review .obligation 5
theorem rule_a03aa7bff4ff_12 (xs : List Item) :
    check_a03aa7bff4ff_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a03aa7bff4ff_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a03aa7bff4ff_12 (List.replicate 5 .yes) = .clear := by decide
example : check_a03aa7bff4ff_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_a03aa7bff4ff_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文
第十三条　机动车驾驶人在道路上停放车辆或者临时停车，应当遵守下列规定：
（一）机动车应当在规定的时间、地点停放，除依照本条例第六条规定施划的停车泊位外，禁止在人行道上停放机动车；
（二）在划有道路临时停车泊位的路段，机动车应当在停车泊位内按顺行方向或者标示方向停放，不得跨车位停车；
（三）机动车在道路上临时停车的，不得妨碍其他车辆和行人通行；
（四）法律法规关于停车行为的其他规定。
违反第一款第一项至第三项规定的，由城市管理部门和公安机关交通管理部门按照职责权限，依法采取责令改正、警告、罚款、拖移车辆等方式进行处置。
分项义务 · 「机动车驾驶人在道路上停放车辆或者临时停车，应当遵守下列规定：」
-/
def check_a03aa7bff4ff_13 := review .obligation 4
theorem rule_a03aa7bff4ff_13 (xs : List Item) :
    check_a03aa7bff4ff_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a03aa7bff4ff_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a03aa7bff4ff_13 (List.replicate 4 .yes) = .clear := by decide
example : check_a03aa7bff4ff_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_a03aa7bff4ff_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文
第二十九条　在湄江风景名胜区核心景区内，禁止从事本条例第二十八条规定的行为，同时禁止从事下列行为：
（一）在非指定区域放牧；
（二）在饮用水水源保护区内垂钓、游泳；
（三）携带犬类等可能威胁他人人身安全的动物，盲人携带导盲犬除外。
分项禁止 · 「在湄江风景名胜区核心景区内，禁止从事本条例第二十八条规定的行为，同时禁止从事下列行为：」
-/
def check_b65071f4cc50_29 := review .prohibition 3
theorem rule_b65071f4cc50_29 (xs : List Item) :
    check_b65071f4cc50_29 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_b65071f4cc50_29 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_b65071f4cc50_29 (List.replicate 3 .no) = .clear := by decide
example : check_b65071f4cc50_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_b65071f4cc50_29 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
