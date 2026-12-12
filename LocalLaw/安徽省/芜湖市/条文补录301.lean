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

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文
第二条　本条例适用于本市行政区域内的优化营商环境工作。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件，主要包括市场环境、产业环境、政务环境、人文环境和法治环境等。
地域和事项 · 「本条例适用于本市行政区域内的优化营商环境工作。」
-/
def domain_8ab36ce845a7_2 : Domain := ⟨"安徽省", "芜湖市", "的优化营商环境工作", false⟩
def check_8ab36ce845a7_2 := route domain_8ab36ce845a7_2
theorem rule_8ab36ce845a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8ab36ce845a7_2 p c fact other = .included ↔ territory domain_8ab36ce845a7_2 p c ∧
    fact domain_8ab36ce845a7_2.subject = .yes ∧ (domain_8ab36ce845a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8ab36ce845a7_2 p c fact other
example : check_8ab36ce845a7_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_8ab36ce845a7_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8ab36ce845a7_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第十七条　重点管理区内，携带犬只外出，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）为犬只束犬绳，实行全程牵引，犬绳长度不得超过1.5米；
（三）不得将犬只交由无民事行为能力人或者限制民事行为能力人单独携带；
（四）主动避让行人特别是老年人、残疾人、孕妇和儿童；
（五）在人群拥挤场所自觉收紧犬绳，必要时怀抱犬只或者为犬只佩戴嘴套；
（六）制止犬只追逐、攻击他人等危险行为；
（七）即时清除犬只排泄物；
（八）接受并配合养犬管理部门的监督检查。
分项义务 · 「重点管理区内，携带犬只外出，应当遵守下列规定：」
-/
def check_4442d830991b_17 := review .obligation 8
theorem rule_4442d830991b_17 (xs : List Item) :
    check_4442d830991b_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4442d830991b_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4442d830991b_17 (List.replicate 8 .yes) = .clear := by decide
example : check_4442d830991b_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_4442d830991b_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文
第十六条　在不影响消防安全、城市交通和环境卫生的前提下，县（市）区人民政府可以划定设摊经营区域并向社会公布。
在设摊经营区域内的经营活动，应当符合下列规定：
（一）在规定的时间段内经营；
（二）保持经营设施整洁完好；
（三）配备相应的卫生设施；
（四）按照规定倾倒污水和垃圾；
（五）使用电、燃气等清洁能源；
（六）符合环保和安全方面的其他要求。
任何单位和个人不得擅自占用城市人行道、桥梁、地下通道以及其他公共场所设摊经营、兜售物品。
分项义务 · 「在设摊经营区域内的经营活动，应当符合下列规定：」
-/
def check_f4b7ae0af577_16 := review .obligation 6
theorem rule_f4b7ae0af577_16 (xs : List Item) :
    check_f4b7ae0af577_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f4b7ae0af577_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f4b7ae0af577_16 (List.replicate 6 .yes) = .clear := by decide
example : check_f4b7ae0af577_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_f4b7ae0af577_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文
第二条　本条例适用于本市行政区域内居家养老服务活动及其监督管理工作。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务活动及其监督管理工作。」
-/
def domain_1904fff16654_2 : Domain := ⟨"安徽省", "芜湖市", "居家养老服务活动及其监督管理工作", false⟩
def check_1904fff16654_2 := route domain_1904fff16654_2
theorem rule_1904fff16654_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1904fff16654_2 p c fact other = .included ↔ territory domain_1904fff16654_2 p c ∧
    fact domain_1904fff16654_2.subject = .yes ∧ (domain_1904fff16654_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1904fff16654_2 p c fact other
example : check_1904fff16654_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_1904fff16654_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1904fff16654_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文
第十六条　居家养老服务机构应当履行下列义务：
（一）在服务场所显著位置公示服务项目、服务内容以及收费标准等；
（二）与接受服务的老年人或者其代理人签订服务协议，并建立服务档案；
（三）保护老年人的隐私；
（四）对服务人员进行职业道德教育和专业技能培训；
（五）法律、法规规定的其他义务。
居家养老服务机构及其工作人员不得侵害老年人的人身和财产权益。
分项义务 · 「居家养老服务机构应当履行下列义务：」
-/
def check_1904fff16654_16 := review .obligation 5
theorem rule_1904fff16654_16 (xs : List Item) :
    check_1904fff16654_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1904fff16654_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1904fff16654_16 (List.replicate 5 .yes) = .clear := by decide
example : check_1904fff16654_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_1904fff16654_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文
第二条　本条例适用于本市行政区域内建筑垃圾的排放、运输、消纳、利用及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内建筑垃圾的排放、运输、消纳、利用及其监督管理等活动。」
-/
def domain_307eb7b3cb39_2 : Domain := ⟨"安徽省", "芜湖市", "建筑垃圾的排放、运输、消纳、利用及其监督管理等活动", false⟩
def check_307eb7b3cb39_2 := route domain_307eb7b3cb39_2
theorem rule_307eb7b3cb39_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_307eb7b3cb39_2 p c fact other = .included ↔ territory domain_307eb7b3cb39_2 p c ∧
    fact domain_307eb7b3cb39_2.subject = .yes ∧ (domain_307eb7b3cb39_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_307eb7b3cb39_2 p c fact other
example : check_307eb7b3cb39_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_307eb7b3cb39_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_307eb7b3cb39_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文
第十七条　建筑垃圾消纳场的运营单位应当履行下列义务：
（一）对建筑垃圾进行无害化处理；
（二）防治消纳过程中的污染；
（三）法律、法规规定的其他义务。
分项义务 · 「建筑垃圾消纳场的运营单位应当履行下列义务：」
-/
def check_307eb7b3cb39_17 := review .obligation 3
theorem rule_307eb7b3cb39_17 (xs : List Item) :
    check_307eb7b3cb39_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_307eb7b3cb39_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_307eb7b3cb39_17 (List.replicate 3 .yes) = .clear := by decide
example : check_307eb7b3cb39_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_307eb7b3cb39_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文
第十一条　禁止实施下列危害房屋安全的行为：
（一）在装修过程中擅自拆除、变动房屋屋盖、楼盖、支撑、基础等建筑主体或者梁、柱、楼板、承重墙体等承重结构；
（二）在装修过程中擅自超过设计标准或者规范增加楼面荷载；
（三）分割房屋基本单元，或者增设、扩大卫生间、厨房、阳台，对房屋安全造成危害；
（四）擅自改变房屋使用功能、用途，对房屋安全造成危害；
（五）搭盖建筑物和构筑物、挖掘房屋地下空间，对房屋安全造成危害；
（六）在承重墙体、梁柱构件和楼面、楼梯结构层凿槽、钻孔，危害结构安全和耐久性；
（七）其他危害房屋安全的行为。
分项禁止 · 「禁止实施下列危害房屋安全的行为：」
-/
def check_c2db54eb4bf2_11 := review .prohibition 7
theorem rule_c2db54eb4bf2_11 (xs : List Item) :
    check_c2db54eb4bf2_11 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_c2db54eb4bf2_11 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_c2db54eb4bf2_11 (List.replicate 7 .no) = .clear := by decide
example : check_c2db54eb4bf2_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_c2db54eb4bf2_11 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文
第二条　本条例适用于本市行政区域内的文明行为促进活动。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进活动。」
-/
def domain_aa450d498e0e_2 : Domain := ⟨"安徽省", "芜湖市", "的文明行为促进活动", false⟩
def check_aa450d498e0e_2 := route domain_aa450d498e0e_2
theorem rule_aa450d498e0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa450d498e0e_2 p c fact other = .included ↔ territory domain_aa450d498e0e_2 p c ∧
    fact domain_aa450d498e0e_2.subject = .yes ∧ (domain_aa450d498e0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa450d498e0e_2 p c fact other
example : check_aa450d498e0e_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_aa450d498e0e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa450d498e0e_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文
第二条　本条例适用于本市行政区域内河道的规划管控、生态治理、保护利用及其监督保障等活动。
本条例所称河道，是指江河、湖泊、人工水道、行洪区、蓄洪区、滞洪区以及列入河道名录的其他水道。
河道名录由市、县（市）区人民政府水行政主管部门按照管理权限制定，报本级人民政府批准后公布。
地域和事项 · 「本条例适用于本市行政区域内河道的规划管控、生态治理、保护利用及其监督保障等活动。」
-/
def domain_f9994dfa1545_2 : Domain := ⟨"安徽省", "芜湖市", "河道的规划管控、生态治理、保护利用及其监督保障等活动", false⟩
def check_f9994dfa1545_2 := route domain_f9994dfa1545_2
theorem rule_f9994dfa1545_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9994dfa1545_2 p c fact other = .included ↔ territory domain_f9994dfa1545_2 p c ∧
    fact domain_f9994dfa1545_2.subject = .yes ∧ (domain_f9994dfa1545_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9994dfa1545_2 p c fact other
example : check_f9994dfa1545_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_f9994dfa1545_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9994dfa1545_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文
第十六条　在河道管理范围内，禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路；
（二）种植高秆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；
（三）设置拦河渔具；
（四）弃置矿渣、石渣、煤灰、泥土、垃圾等；
（五）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（六）堆放、倾倒、掩埋、排放污染水体的物体；
（七）在河道内清洗装贮过油类或者有毒污染物的车辆、容器；
（八）损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施；
（九）非管理人员操作河道上的涵闸闸门；
（十）法律、法规禁止的其他行为。
分项禁止 · 「在河道管理范围内，禁止下列行为：」
-/
def check_f9994dfa1545_16 := review .prohibition 10
theorem rule_f9994dfa1545_16 (xs : List Item) :
    check_f9994dfa1545_16 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_f9994dfa1545_16 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_f9994dfa1545_16 (List.replicate 10 .no) = .clear := by decide
example : check_f9994dfa1545_16 (List.replicate 10 .unknown) = .pending := by decide
example : check_f9994dfa1545_16 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文
第二条　本条例适用于本市行政区域内海绵城市的规划、建设、运营维护及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内海绵城市的规划、建设、运营维护及其监督管理等活动。」
-/
def domain_20a3838f59d5_2 : Domain := ⟨"安徽省", "芜湖市", "海绵城市的规划、建设、运营维护及其监督管理等活动", false⟩
def check_20a3838f59d5_2 := route domain_20a3838f59d5_2
theorem rule_20a3838f59d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20a3838f59d5_2 p c fact other = .included ↔ territory domain_20a3838f59d5_2 p c ∧
    fact domain_20a3838f59d5_2.subject = .yes ∧ (domain_20a3838f59d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20a3838f59d5_2 p c fact other
example : check_20a3838f59d5_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_20a3838f59d5_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20a3838f59d5_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文
第十九条　海绵城市设施的运营维护单位应当履行下列义务：
（一）建立健全海绵城市设施维护管理制度和操作规程，配备专人管理；
（二）对海绵城市设施进行登记，对隐蔽工程和存在安全风险的海绵城市设施进行标识；
（三）开展日常巡查、养护和维修，保障海绵城市设施正常运行；
（四）暴雨、台风等特殊天气来临前后对海绵城市设施和警示标识进行巡查，及时维护；
（五）法律、法规规定的其他义务。
分项义务 · 「海绵城市设施的运营维护单位应当履行下列义务：」
-/
def check_20a3838f59d5_19 := review .obligation 5
theorem rule_20a3838f59d5_19 (xs : List Item) :
    check_20a3838f59d5_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_20a3838f59d5_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_20a3838f59d5_19 (List.replicate 5 .yes) = .clear := by decide
example : check_20a3838f59d5_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_20a3838f59d5_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_01d12d6e9bbe_2 : Domain := ⟨"安徽省", "芜湖市", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_01d12d6e9bbe_2 := route domain_01d12d6e9bbe_2
theorem rule_01d12d6e9bbe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01d12d6e9bbe_2 p c fact other = .included ↔ territory domain_01d12d6e9bbe_2 p c ∧
    fact domain_01d12d6e9bbe_2.subject = .yes ∧ (domain_01d12d6e9bbe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01d12d6e9bbe_2 p c fact other
example : check_01d12d6e9bbe_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_01d12d6e9bbe_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01d12d6e9bbe_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第二条　本条例适用于本市行政区域内瓶装燃气的生产、经营、运输、配送、用户管理、安全事故预防与处理等活动。
地域和事项 · 「本条例适用于本市行政区域内瓶装燃气的生产、经营、运输、配送、用户管理、安全事故预防与处理等活动。」
-/
def domain_ad0bf28ba75d_2 : Domain := ⟨"安徽省", "芜湖市", "瓶装燃气的生产、经营、运输、配送、用户管理、安全事故预防与处理等活动", false⟩
def check_ad0bf28ba75d_2 := route domain_ad0bf28ba75d_2
theorem rule_ad0bf28ba75d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ad0bf28ba75d_2 p c fact other = .included ↔ territory domain_ad0bf28ba75d_2 p c ∧
    fact domain_ad0bf28ba75d_2.subject = .yes ∧ (domain_ad0bf28ba75d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ad0bf28ba75d_2 p c fact other
example : check_ad0bf28ba75d_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_ad0bf28ba75d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ad0bf28ba75d_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第十四条　配送人员应当遵守下列规定：
（一）通过所从业的燃气经营企业组织参加的培训考核；
（二）按照配送车辆的核载重量装载瓶装燃气；
（三）不通过电梯配送瓶装燃气；
（四）配送时进行安全检查，并保留检查记录；
（五）向用户宣传安全用气知识，发放安全用气告知单；
（六）法律、法规的其他规定。
分项义务 · 「配送人员应当遵守下列规定：」
-/
def check_ad0bf28ba75d_14 := review .obligation 6
theorem rule_ad0bf28ba75d_14 (xs : List Item) :
    check_ad0bf28ba75d_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ad0bf28ba75d_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ad0bf28ba75d_14 (List.replicate 6 .yes) = .clear := by decide
example : check_ad0bf28ba75d_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_ad0bf28ba75d_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第十九条　非居民用户使用瓶装燃气的，除应当遵守本条例第十八条规定外，还应当建立健全安全管理制度，按照国家标准、行业标准配置消防设施、器材，保证其完好有效，并接受灭火等消防知识培训。
在已经配套建设管道燃气设施的场所内从事餐饮服务活动的，应当接装管道燃气，不得使用瓶装燃气。
使用瓶装燃气从事餐饮服务活动的，还应当遵守下列规定：
（一）安装可燃气体报警装置，并保障其正常使用；
（二）不得在用气房间内使用含瓶装燃气在内的两种以上燃料；
（三）不得将气瓶和燃气燃烧器具安装、放置在经营场所的唯一安全出口附近。
使用瓶装燃气的流动摊贩应当在城市管理部门设置的规范摊点群经营。
分项义务 · 「使用瓶装燃气从事餐饮服务活动的，还应当遵守下列规定：」
-/
def check_ad0bf28ba75d_19 := review .obligation 3
theorem rule_ad0bf28ba75d_19 (xs : List Item) :
    check_ad0bf28ba75d_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ad0bf28ba75d_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ad0bf28ba75d_19 (List.replicate 3 .yes) = .clear := by decide
example : check_ad0bf28ba75d_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_ad0bf28ba75d_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文
第二条　本条例适用于本市行政区域内生活垃圾分类、投放、收集、运输、处理及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内生活垃圾分类、投放、收集、运输、处理及其监督管理活动。」
-/
def domain_2488ea1ba969_2 : Domain := ⟨"安徽省", "芜湖市", "生活垃圾分类、投放、收集、运输、处理及其监督管理活动", false⟩
def check_2488ea1ba969_2 := route domain_2488ea1ba969_2
theorem rule_2488ea1ba969_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2488ea1ba969_2 p c fact other = .included ↔ territory domain_2488ea1ba969_2 p c ∧
    fact domain_2488ea1ba969_2.subject = .yes ∧ (domain_2488ea1ba969_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2488ea1ba969_2 p c fact other
example : check_2488ea1ba969_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_2488ea1ba969_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2488ea1ba969_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文
第十四条　生活垃圾分类收集、运输单位应当遵守下列规定：
（一）使用符合规定的标有生活垃圾类别标志、标识的密闭化运输车辆；
（二）按照规定的时间、频次将分类收集的生活垃圾运输至规定的地点；
（三）不得将分类投放的生活垃圾混合收集、运输；
（四）收集生活垃圾后，及时将垃圾收集容器复位，清扫作业场地，保持生活垃圾收运设施和周边环境清洁；
（五）建立生活垃圾管理台账，记录生活垃圾来源、种类、数量、去向等；
（六）法律、法规关于生活垃圾管理的其他规定。
分项义务 · 「生活垃圾分类收集、运输单位应当遵守下列规定：」
-/
def check_2488ea1ba969_14 := review .obligation 6
theorem rule_2488ea1ba969_14 (xs : List Item) :
    check_2488ea1ba969_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2488ea1ba969_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2488ea1ba969_14 (List.replicate 6 .yes) = .clear := by decide
example : check_2488ea1ba969_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_2488ea1ba969_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文
第十五条　生活垃圾分类处理单位应当遵守下列规定：
（一）按照规定配置生活垃圾处理设施、设备；
（二）按照国家有关规定和技术标准处理生活垃圾；
（三）建立生活垃圾管理台账，记录生活垃圾来源、数量和处理情况等；
（四）法律、法规关于生活垃圾管理的其他规定。
分项义务 · 「生活垃圾分类处理单位应当遵守下列规定：」
-/
def check_2488ea1ba969_15 := review .obligation 4
theorem rule_2488ea1ba969_15 (xs : List Item) :
    check_2488ea1ba969_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2488ea1ba969_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2488ea1ba969_15 (List.replicate 4 .yes) = .clear := by decide
example : check_2488ea1ba969_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_2488ea1ba969_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文
第二条　本条例适用于本市行政区域内电梯的选型配置、安装、改造、修理、更新、使用、维护保养、检验检测、应急救援及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内电梯的选型配置、安装、改造、修理、更新、使用、维护保养、检验检测、应急救援及其监督管理等活动。」
-/
def domain_6ff06faa899d_2 : Domain := ⟨"安徽省", "芜湖市", "电梯的选型配置、安装、改造、修理、更新、使用、维护保养、检验检测、应急救援及其监督管理等活动", false⟩
def check_6ff06faa899d_2 := route domain_6ff06faa899d_2
theorem rule_6ff06faa899d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ff06faa899d_2 p c fact other = .included ↔ territory domain_6ff06faa899d_2 p c ∧
    fact domain_6ff06faa899d_2.subject = .yes ∧ (domain_6ff06faa899d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ff06faa899d_2 p c fact other
example : check_6ff06faa899d_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_6ff06faa899d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ff06faa899d_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文
第十四条　电梯使用单位应当履行下列义务：
（一）保持电梯紧急报警装置有效应答；
（二）将应急救援电话号码置于易为乘客注意的电梯显著位置并保持完好；
（三）法律、法规、规章及安全技术规范规定的其他义务。
电梯使用单位发现乘客有损坏电梯或者不当使用电梯的行为，应当予以制止。
分项义务 · 「电梯使用单位应当履行下列义务：」
-/
def check_6ff06faa899d_14 := review .obligation 3
theorem rule_6ff06faa899d_14 (xs : List Item) :
    check_6ff06faa899d_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6ff06faa899d_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6ff06faa899d_14 (List.replicate 3 .yes) = .clear := by decide
example : check_6ff06faa899d_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_6ff06faa899d_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文
第二条　本条例适用于本市行政区域内芜湖铁画的保护、传承、创新和发展等活动。
地域和事项 · 「本条例适用于本市行政区域内芜湖铁画的保护、传承、创新和发展等活动。」
-/
def domain_6c5f913967a1_2 : Domain := ⟨"安徽省", "芜湖市", "芜湖铁画的保护、传承、创新和发展等活动", false⟩
def check_6c5f913967a1_2 := route domain_6c5f913967a1_2
theorem rule_6c5f913967a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6c5f913967a1_2 p c fact other = .included ↔ territory domain_6c5f913967a1_2 p c ∧
    fact domain_6c5f913967a1_2.subject = .yes ∧ (domain_6c5f913967a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6c5f913967a1_2 p c fact other
example : check_6c5f913967a1_2 "安徽省" "芜湖市" (fun _ => .yes) .no = .included := by decide
example : check_6c5f913967a1_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6c5f913967a1_2 "安徽省" "芜湖市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文
第十三条　对芜湖铁画锻制技艺代表性传承人以及参与芜湖铁画锻制技艺传承工作的中国工艺美术大师、安徽省工艺美术大师和芜湖铁画大师，市和有关县（区）人民政府应当给予相应的补助。
依照前款规定获得补助的人员应当履行下列义务：
（一）传授芜湖铁画锻制技艺，培养后继人才；
（二）收集、整理和保存与芜湖铁画锻制技艺相关的实物、资料；
（三）参加与芜湖铁画保护和发展有关的公益性宣传。
分项义务 · 「依照前款规定获得补助的人员应当履行下列义务：」
-/
def check_6c5f913967a1_13 := review .obligation 3
theorem rule_6c5f913967a1_13 (xs : List Item) :
    check_6c5f913967a1_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_6c5f913967a1_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_6c5f913967a1_13 (List.replicate 3 .yes) = .clear := by decide
example : check_6c5f913967a1_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_6c5f913967a1_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文
第二十一条　任何组织和个人不得实施下列行为：
（一）盗窃、损毁博物馆等公共文化机构或者其他公共场所展示的芜湖铁画及相关实物、资料；
（二）侵占、破坏与芜湖铁画锻制技艺直接关联的建筑物、场所、遗迹及其附属物；
（三）危害芜湖铁画保护与传承的其他行为。
分项禁止 · 「任何组织和个人不得实施下列行为：」
-/
def check_6c5f913967a1_21 := review .prohibition 3
theorem rule_6c5f913967a1_21 (xs : List Item) :
    check_6c5f913967a1_21 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_6c5f913967a1_21 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_6c5f913967a1_21 (List.replicate 3 .no) = .clear := by decide
example : check_6c5f913967a1_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_6c5f913967a1_21 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
