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

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文
第二条　本条例适用于本市行政区域内专利纠纷的调解与裁决、专利违法行为的查处、专利创造与运用、专利管理与服务等专利保护和促进工作。
地域和事项 · 「本条例适用于本市行政区域内专利纠纷的调解与裁决、专利违法行为的查处、专利创造与运用、专利管理与服务等专利保护和促进工作。」
-/
def domain_6ee21cddb671_2 : Domain := ⟨"广东省", "汕头市", "专利纠纷的调解与裁决、专利违法行为的查处、专利创造与运用、专利管理与服务等专利保护和促进工作", false⟩
def check_6ee21cddb671_2 := route domain_6ee21cddb671_2
theorem rule_6ee21cddb671_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ee21cddb671_2 p c fact other = .included ↔ territory domain_6ee21cddb671_2 p c ∧
    fact domain_6ee21cddb671_2.subject = .yes ∧ (domain_6ee21cddb671_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ee21cddb671_2 p c fact other
example : check_6ee21cddb671_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_6ee21cddb671_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ee21cddb671_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文
第二条　本条例适用于本市行政区域内噪声污染的防治。
地域和事项 · 「本条例适用于本市行政区域内噪声污染的防治。」
-/
def domain_5c10fbd45c80_2 : Domain := ⟨"广东省", "汕头市", "噪声污染的防治", false⟩
def check_5c10fbd45c80_2 := route domain_5c10fbd45c80_2
theorem rule_5c10fbd45c80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c10fbd45c80_2 p c fact other = .included ↔ territory domain_5c10fbd45c80_2 p c ∧
    fact domain_5c10fbd45c80_2.subject = .yes ∧ (domain_5c10fbd45c80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c10fbd45c80_2 p c fact other
example : check_5c10fbd45c80_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_5c10fbd45c80_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c10fbd45c80_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文
第二条　本条例适用于本市行政区域内城市供水用水及相关活动。
地域和事项 · 「本条例适用于本市行政区域内城市供水用水及相关活动。」
-/
def domain_1483ca679844_2 : Domain := ⟨"广东省", "汕头市", "城市供水用水及相关活动", false⟩
def check_1483ca679844_2 := route domain_1483ca679844_2
theorem rule_1483ca679844_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1483ca679844_2 p c fact other = .included ↔ territory domain_1483ca679844_2 p c ∧
    fact domain_1483ca679844_2.subject = .yes ∧ (domain_1483ca679844_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1483ca679844_2 p c fact other
example : check_1483ca679844_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_1483ca679844_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1483ca679844_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文
第二条　本市行政区域内国家举办的幼儿园、小学、普通中学和特殊教育学校（以下统称基础教育学校）经费的筹措、使用和管理，适用本条例。
地域和事项 · 「本市行政区域内国家举办的幼儿园、小学、普通中学和特殊教育学校（以下统称基础教育学校）经费的筹措、使用和管理，适用本条例。」
-/
def domain_807c81afc841_2 : Domain := ⟨"广东省", "汕头市", "国家举办的幼儿园、小学、普通中学和特殊教育学校（以下统称基础教育学校）经费的筹措、使用和管理", false⟩
def check_807c81afc841_2 := route domain_807c81afc841_2
theorem rule_807c81afc841_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_807c81afc841_2 p c fact other = .included ↔ territory domain_807c81afc841_2 p c ∧
    fact domain_807c81afc841_2.subject = .yes ∧ (domain_807c81afc841_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_807c81afc841_2 p c fact other
example : check_807c81afc841_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_807c81afc841_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_807c81afc841_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文
第五条　各级民政部门是殡葬管理工作的行政主管部门，履行下列职责：
（一）宣传贯彻殡葬管理的法律、法规、规章和政策；
（二）制定殡葬管理的规划和措施；
（三）管理殡葬管理所、殡仪馆、火葬场及公墓、骨灰堂塔、陵园等骨灰存放场所或殡葬服务单位；
（四）会同有关部门制止和查处违反殡葬管理规定的行为。
各级公安、农业、林业、规划与国土、卫生、外事侨务、工商、建设、环境保护、宣传、宗教、财政、人事和监察等部门，应当按照各自职责，协同民政部门做好殡葬管理工作。
分项义务 · 「各级民政部门是殡葬管理工作的行政主管部门，履行下列职责：」
-/
def check_f739e30f605d_5 := review .obligation 4
theorem rule_f739e30f605d_5 (xs : List Item) :
    check_f739e30f605d_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f739e30f605d_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f739e30f605d_5 (List.replicate 4 .yes) = .clear := by decide
example : check_f739e30f605d_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_f739e30f605d_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文
第二条　本条例适用于本市行政区域内潮剧的保护、传承、传播与发展。
地域和事项 · 「本条例适用于本市行政区域内潮剧的保护、传承、传播与发展。」
-/
def domain_9eb90714e863_2 : Domain := ⟨"广东省", "汕头市", "潮剧的保护、传承、传播与发展", false⟩
def check_9eb90714e863_2 := route domain_9eb90714e863_2
theorem rule_9eb90714e863_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9eb90714e863_2 p c fact other = .included ↔ territory domain_9eb90714e863_2 p c ∧
    fact domain_9eb90714e863_2.subject = .yes ∧ (domain_9eb90714e863_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9eb90714e863_2 p c fact other
example : check_9eb90714e863_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_9eb90714e863_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9eb90714e863_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文
第二条　本条例适用于本市行政区域内从事潮汕菜特色品牌的创建、发展、保护和传承以及相关监督管理、服务等活动。
地域和事项 · 「本条例适用于本市行政区域内从事潮汕菜特色品牌的创建、发展、保护和传承以及相关监督管理、服务等活动。」
-/
def domain_ec445cf7a004_2 : Domain := ⟨"广东省", "汕头市", "从事潮汕菜特色品牌的创建、发展、保护和传承以及相关监督管理、服务等活动", false⟩
def check_ec445cf7a004_2 := route domain_ec445cf7a004_2
theorem rule_ec445cf7a004_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec445cf7a004_2 p c fact other = .included ↔ territory domain_ec445cf7a004_2 p c ∧
    fact domain_ec445cf7a004_2.subject = .yes ∧ (domain_ec445cf7a004_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec445cf7a004_2 p c fact other
example : check_ec445cf7a004_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_ec445cf7a004_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec445cf7a004_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作及其相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作及其相关监督管理活动。」
-/
def domain_35bcfddca7e8_2 : Domain := ⟨"广东省", "汕头市", "的爱国卫生工作及其相关监督管理活动", false⟩
def check_35bcfddca7e8_2 := route domain_35bcfddca7e8_2
theorem rule_35bcfddca7e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_35bcfddca7e8_2 p c fact other = .included ↔ territory domain_35bcfddca7e8_2 p c ∧
    fact domain_35bcfddca7e8_2.subject = .yes ∧ (domain_35bcfddca7e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_35bcfddca7e8_2 p c fact other
example : check_35bcfddca7e8_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_35bcfddca7e8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_35bcfddca7e8_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第二条　本市行政区域内电力设施的规划、建设和保护，适用本条例。
地域和事项 · 「本市行政区域内电力设施的规划、建设和保护，适用本条例。」
-/
def domain_efe8b96558f0_2 : Domain := ⟨"广东省", "汕头市", "电力设施的规划、建设和保护", false⟩
def check_efe8b96558f0_2 := route domain_efe8b96558f0_2
theorem rule_efe8b96558f0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efe8b96558f0_2 p c fact other = .included ↔ territory domain_efe8b96558f0_2 p c ∧
    fact domain_efe8b96558f0_2.subject = .yes ∧ (domain_efe8b96558f0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efe8b96558f0_2 p c fact other
example : check_efe8b96558f0_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_efe8b96558f0_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efe8b96558f0_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第九条　电力设施建设规划的编制应当符合下列要求：
（一）坚持发电、输电、配电、供电协调发展，遵循提高综合利用效率、发展清洁能源和有利于环境保护的原则；
（二）电力设施的选址、选线、电源布局科学合理；
（三）规划的变电站尽量接近电力负荷中心，方便高低压各侧进出线；
（四）经过人口密集地区架空输电线路段的曲折系数不超过1.6，电缆线路段不超过1.2；经过非人口密集地区架空输电线路段的曲折系数不超过1.4，电缆线路段不超过1.2；
（五）架空输电线路尽量沿城市边缘地带架设，不得穿越中心城区，不得跨越已建和已批建的储存易燃、易爆物品仓库的区域，并尽量避开已建和已批建的建（构）筑物；
（六）架空输电线路跨越河道、公路的净空高度必须符合防洪、航运和公路营运的安全要求；
（七）中心城区、非中心城区城市建成区的新建输电线路应当规划为地下电缆线路，因确需经过山地、水域、耕地、林地等受地质地貌条件限制不适合埋地敷设的除外；其他区域的新建输电线路，一般规划为地下电缆线路；现状220千伏以下架空输电线路，应当逐步改造成地下电缆线路。
分项义务 · 「电力设施建设规划的编制应当符合下列要求：」
-/
def check_efe8b96558f0_9 := review .obligation 7
theorem rule_efe8b96558f0_9 (xs : List Item) :
    check_efe8b96558f0_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_efe8b96558f0_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_efe8b96558f0_9 (List.replicate 7 .yes) = .clear := by decide
example : check_efe8b96558f0_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_efe8b96558f0_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第四十二条　任何单位和个人未经电力设施所有人或者其委托的管理人同意，不得实施下列行为：
（一）在电缆保护区及电力设施附属的输水、输油、输煤、排灰、供热、送气等管道保护区内取土、使用机械掘土、堆放杂物或者倾倒酸、碱、盐及其他有害化学物品；
（二）在电缆管道内埋设其他管道；
（三）在电力线路上搭挂通信、广播等其他线路或者安装广播喇叭、悬挂广告牌等物体；
（四）建设、安装变电设施、器材，拉接电力线路及使用电器。
分项禁止 · 「任何单位和个人未经电力设施所有人或者其委托的管理人同意，不得实施下列行为：」
-/
def check_efe8b96558f0_42 := review .prohibition 4
theorem rule_efe8b96558f0_42 (xs : List Item) :
    check_efe8b96558f0_42 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_efe8b96558f0_42 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_efe8b96558f0_42 (List.replicate 4 .no) = .clear := by decide
example : check_efe8b96558f0_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_efe8b96558f0_42 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第四十三条　禁止实施下列危害发电、变电设施的行为：
（一）扰乱发电厂、变电站生产和工作秩序；
（二）危及电力设施附属的输水、输油、供热、排水、排灰等管道（沟）的安全运行；
（三）阻碍进厂、进站道路的畅通及使用；
（四）向电力线路、变电站投掷物品；
（五）其他危害发电、变电设施的行为。
分项禁止 · 「禁止实施下列危害发电、变电设施的行为：」
-/
def check_efe8b96558f0_43 := review .prohibition 5
theorem rule_efe8b96558f0_43 (xs : List Item) :
    check_efe8b96558f0_43 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_efe8b96558f0_43 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_efe8b96558f0_43 (List.replicate 5 .no) = .clear := by decide
example : check_efe8b96558f0_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_efe8b96558f0_43 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文
第四十四条　任何单位和个人不得实施下列行为：
（一）在变电站和发电厂周边500米以内、电力线路保护区内建设易燃易爆污染厂矿和仓库；
（二）在发电厂、变电站区及围墙外缘500米以内、电力线路保护区内烧窑、烧荒及堆放或者焚烧垃圾、杂物等；
（三）在变电站围墙外缘300米，架空电力线路两侧各300米范围内放风筝、无人飞机、镀膜气球等空中飞行物、悬浮物；
（四）在发电厂、变电站围墙外缘10米范围内取土、堆物、打桩、钻探、开挖或者倾倒酸、碱、盐及其他有害化学物品。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_efe8b96558f0_44 := review .prohibition 4
theorem rule_efe8b96558f0_44 (xs : List Item) :
    check_efe8b96558f0_44 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_efe8b96558f0_44 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_efe8b96558f0_44 (List.replicate 4 .no) = .clear := by decide
example : check_efe8b96558f0_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_efe8b96558f0_44 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文
第三十二条　列入常务委员会会议议程的法规案，由有关专门委员会、常务委员会工作机构进行审议、审查，提出审议、审查意见，印发常务委员会会议。
审议、审查意见应当包括下列内容：
（一）立法必要性；
（二）主要立法依据；
（三）法规草案主要制度的合法性、合理性和可行性；
（四）主要修改建议；
（五）其他需要说明的问题。
有关专门委员会、常务委员会工作机构审议、审查法规案时，可以邀请法制委员会的成员列席会议，发表意见。
分项义务 · 「审议、审查意见应当包括下列内容：」
-/
def check_93fd6904b1ab_32 := review .obligation 5
theorem rule_93fd6904b1ab_32 (xs : List Item) :
    check_93fd6904b1ab_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_93fd6904b1ab_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_93fd6904b1ab_32 (List.replicate 5 .yes) = .clear := by decide
example : check_93fd6904b1ab_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_93fd6904b1ab_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文
第十八条　青年志愿者应当履行下列义务：
（一）遵守法律、法规和青年志愿服务组织的章程；
（二）履行志愿服务承诺或者志愿服务协议约定的义务；
（三）维护青年志愿者的形象和声誉，不得向服务对象收取报酬或者谋求其他利益；
（四）保守在从事志愿服务过程中获悉的国家秘密、商业秘密和个人隐私，维护服务对象的合法权益；
（五）自觉接受青年志愿服务组织的管理、培训和考核；
（六）法律、法规及青年志愿服务组织章程规定的其他义务。
分项义务 · 「青年志愿者应当履行下列义务：」
-/
def check_5c67d4ab7ea2_18 := review .obligation 6
theorem rule_5c67d4ab7ea2_18 (xs : List Item) :
    check_5c67d4ab7ea2_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5c67d4ab7ea2_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5c67d4ab7ea2_18 (List.replicate 6 .yes) = .clear := by decide
example : check_5c67d4ab7ea2_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_5c67d4ab7ea2_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文
第二条　本市行政区域内窃电行为的预防和查处，适用本条例。
地域和事项 · 「本市行政区域内窃电行为的预防和查处，适用本条例。」
-/
def domain_a2babab9d3f5_2 : Domain := ⟨"广东省", "汕头市", "窃电行为的预防和查处", false⟩
def check_a2babab9d3f5_2 := route domain_a2babab9d3f5_2
theorem rule_a2babab9d3f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2babab9d3f5_2 p c fact other = .included ↔ territory domain_a2babab9d3f5_2 p c ∧
    fact domain_a2babab9d3f5_2.subject = .yes ∧ (domain_a2babab9d3f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2babab9d3f5_2 p c fact other
example : check_a2babab9d3f5_2 "广东省" "汕头市" (fun _ => .yes) .no = .included := by decide
example : check_a2babab9d3f5_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2babab9d3f5_2 "广东省" "汕头市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
