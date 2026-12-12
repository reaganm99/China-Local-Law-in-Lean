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

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文
第十六条　公共停车场经营者或者管理者应当遵守下列规定：
（一）建立健全车辆停放、安全保障、设施维护、消防等管理制度；
（二）在显著位置公示公共停车场名称、停放车型、收费标准和监督电话等信息；
（三）佩戴规范的服务标志，引导车辆有序停放，维护停放秩序；
（四）按照收费标准收费；
（五）法律、法规的其他规定。
分项义务 · 「公共停车场经营者或者管理者应当遵守下列规定：」
-/
def check_27469e382ad1_16 := review .obligation 5
theorem rule_27469e382ad1_16 (xs : List Item) :
    check_27469e382ad1_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_27469e382ad1_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_27469e382ad1_16 (List.replicate 5 .yes) = .clear := by decide
example : check_27469e382ad1_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_27469e382ad1_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文
第十七条　车辆停放人应当遵守下列规定：
（一）遵守停车场所的管理规定；
（二）接受指挥调度，按照车辆类型、交通标志、标线有序停放车辆；
（三）不得违规占用人行通道、消防通道或者无障碍通道；
（四）因交通管制、突发事件处置、应急抢险等需要停放车辆立即驶离的，应当服从处置要求；
（五）法律、法规的其他规定。
分项义务 · 「车辆停放人应当遵守下列规定：」
-/
def check_27469e382ad1_17 := review .obligation 5
theorem rule_27469e382ad1_17 (xs : List Item) :
    check_27469e382ad1_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_27469e382ad1_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_27469e382ad1_17 (List.replicate 5 .yes) = .clear := by decide
example : check_27469e382ad1_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_27469e382ad1_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗要求，推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_b9cd9e1204d7_2 : Domain := ⟨"四川省", "雅安市", "的文明行为促进及其相关工作", false⟩
def check_b9cd9e1204d7_2 := route domain_b9cd9e1204d7_2
theorem rule_b9cd9e1204d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9cd9e1204d7_2 p c fact other = .included ↔ territory domain_b9cd9e1204d7_2 p c ∧
    fact domain_b9cd9e1204d7_2.subject = .yes ∧ (domain_b9cd9e1204d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9cd9e1204d7_2 p c fact other
example : check_b9cd9e1204d7_2 "四川省" "雅安市" (fun _ => .yes) .no = .included := by decide
example : check_b9cd9e1204d7_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9cd9e1204d7_2 "四川省" "雅安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文
第十二条　自主管理委员会主要履行下列职责：
（一）执行居民讨论新村聚居点管理事项的决定；
（二）组织起草居民管理公约草案；
（三）监督居民管理公约的实施；
（四）管理容貌秩序和治理环境卫生；
（五）联系有关方面保障公共设施设备的正常运行；
（六）按照居民管理公约收取、使用和管理相关费用；
（七）建立和管理档案；
（八）配合相关部门以及新村聚居点所在地村民委员会做好治安、消防、卫计、防疫、旅游、宣传等工作。
分项义务 · 「自主管理委员会主要履行下列职责：」
-/
def check_4242d7f52e37_12 := review .obligation 8
theorem rule_4242d7f52e37_12 (xs : List Item) :
    check_4242d7f52e37_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4242d7f52e37_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4242d7f52e37_12 (List.replicate 8 .yes) = .clear := by decide
example : check_4242d7f52e37_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_4242d7f52e37_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文
第二条　本市行政区域内电动车停放、充电消防安全及其监督管理活动，适用本规定。
本规定所称电动车，是指以车载蓄电池为能源，实现电助力或者电驱动的电动自行车、电动摩托车（电动两轮摩托车和电动三轮摩托车）、电动轻便摩托车（电动轻便两轮摩托车和电动轻便三轮摩托车）。
地域和事项 · 「本市行政区域内电动车停放、充电消防安全及其监督管理活动，适用本规定。」
-/
def domain_8a7b007d5b76_2 : Domain := ⟨"四川省", "雅安市", "电动车停放、充电消防安全及其监督管理活动", false⟩
def check_8a7b007d5b76_2 := route domain_8a7b007d5b76_2
theorem rule_8a7b007d5b76_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8a7b007d5b76_2 p c fact other = .included ↔ territory domain_8a7b007d5b76_2 p c ∧
    fact domain_8a7b007d5b76_2.subject = .yes ∧ (domain_8a7b007d5b76_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8a7b007d5b76_2 p c fact other
example : check_8a7b007d5b76_2 "四川省" "雅安市" (fun _ => .yes) .no = .included := by decide
example : check_8a7b007d5b76_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8a7b007d5b76_2 "四川省" "雅安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文
第六条　单位和个人有维护电动车停放、充电消防安全的义务，不得实施下列行为：
（一）在建筑物的公共门厅、疏散通道、安全出口、消防车通道、楼梯间以及不符合消防安全条件的室内场所停放电动车、放置电动车蓄电池或者为电动车及其蓄电池充电；
（二）携带电动车及其蓄电池进入电梯轿厢；
（三）违反安全用电要求乱拉电线和插座为电动车及其蓄电池充电；
（四）其他违反消防安全规定的行为。
任何单位和个人发现违反电动车停放、充电消防安全管理规定的行为，有权劝阻；劝阻无效的，及时向乡（镇）人民政府、街道办事处或者消防救援部门、公安机关报告，有关单位应当依法及时处理。
分项禁止 · 「单位和个人有维护电动车停放、充电消防安全的义务，不得实施下列行为：」
-/
def check_8a7b007d5b76_6 := review .prohibition 4
theorem rule_8a7b007d5b76_6 (xs : List Item) :
    check_8a7b007d5b76_6 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_8a7b007d5b76_6 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_8a7b007d5b76_6 (List.replicate 4 .no) = .clear := by decide
example : check_8a7b007d5b76_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_8a7b007d5b76_6 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文
第二条　本规定适用于本市行政区域内自然灾害应急避险活动。
本规定所称自然灾害是指危害或者可能危害人民生命和财产安全的洪涝灾害、气象灾害、地质灾害、地震灾害、森林火灾等事件。
本规定所称应急避险，是指对受到或者可能受到自然灾害危害的区域内人员，由人民政府及其有关部门、单位组织的防范及转移避险等应急处置措施。
地域和事项 · 「本规定适用于本市行政区域内自然灾害应急避险活动。」
-/
def domain_fadea460627b_2 : Domain := ⟨"四川省", "雅安市", "自然灾害应急避险活动", false⟩
def check_fadea460627b_2 := route domain_fadea460627b_2
theorem rule_fadea460627b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fadea460627b_2 p c fact other = .included ↔ territory domain_fadea460627b_2 p c ∧
    fact domain_fadea460627b_2.subject = .yes ∧ (domain_fadea460627b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fadea460627b_2 p c fact other
example : check_fadea460627b_2 "四川省" "雅安市" (fun _ => .yes) .no = .included := by decide
example : check_fadea460627b_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fadea460627b_2 "四川省" "雅安市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文
第十六条　有下列情形之一的，对登记建档的茶树实行异地保护：
（一）原生长环境发生改变不适宜茶树继续生长，可能导致茶树死亡的；
（二）可能对公众生命安全造成危害，且无法采取防护措施消除隐患的；
（三）因生产经营需要移植的。
对登记建档的茶树实行异地保护的具体办法，由市人民政府制定。
列举情形之一 · 「有下列情形之一的，对登记建档的茶树实行异地保护：」
-/
def check_38cd5cd7c107_16 := review .alternative 3
theorem rule_38cd5cd7c107_16 (xs : List Item) :
    check_38cd5cd7c107_16 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_38cd5cd7c107_16 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_38cd5cd7c107_16 (List.replicate 3 .no) = .clear := by decide
example : check_38cd5cd7c107_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_38cd5cd7c107_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文
第十三条　禁止在青衣江流域内实施下列行为：
（一）通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行污染防治设施等逃避监管的方式排放污染物；
（二）在禁渔区、禁渔期进行捕捞，或者使用禁用渔具以及炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（三）使用外来种、杂交种、转基因种以及其他不符合生态要求的水生生物物种进行增殖放流；
（四）在河道管理范围内围垦河道、围湖造地、围库造地，修建围堤、阻水渠道、阻水道路和妨碍行洪的建筑物、构筑物，种植高杆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；
（五）在河道管理范围内堆放、倾倒、掩埋、排放污染水体的物体，清洗装贮过油类或者有毒污染物的车辆、容器；
（六）向水体排放、倾倒有毒有害固体废物、废水废渣或者其他废弃物，在水体清洗装贮过油类或者有毒有害污染物的车辆、容器；
（七）法律法规禁止的其他行为。
分项禁止 · 「禁止在青衣江流域内实施下列行为：」
-/
def check_8eb83104e554_13 := review .prohibition 7
theorem rule_8eb83104e554_13 (xs : List Item) :
    check_8eb83104e554_13 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_8eb83104e554_13 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_8eb83104e554_13 (List.replicate 7 .no) = .clear := by decide
example : check_8eb83104e554_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_8eb83104e554_13 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
