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

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文
第二条　本市行政区域内产业工人的教育培训、职业发展、权益维护、服务保障以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内产业工人的教育培训、职业发展、权益维护、服务保障以及相关活动，适用本条例。」
-/
def domain_4877aba88b40_2 : Domain := ⟨"贵州省", "贵阳市", "产业工人的教育培训、职业发展、权益维护、服务保障以及相关活动", false⟩
def check_4877aba88b40_2 := route domain_4877aba88b40_2
theorem rule_4877aba88b40_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4877aba88b40_2 p c fact other = .included ↔ territory domain_4877aba88b40_2 p c ∧
    fact domain_4877aba88b40_2.subject = .yes ∧ (domain_4877aba88b40_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4877aba88b40_2 p c fact other
example : check_4877aba88b40_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_4877aba88b40_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4877aba88b40_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文
第二十七条　县级以上人民政府司法行政部门指导本行政区域人民调解工作，履行下列职责：
（一）制定本行政区域人民调解工作发展规划；
（二）建立和完善人民调解工作制度，规范人民调解工作；
（三）制定培训计划，组织开展对人民调解员的培训；
（四）总结交流人民调解工作经验，调查研究民间纠纷的特点和规律，指导人民调解委员会改进工作；
（五）加强与人民法院以及相关机关的协调配合。
分项义务 · 「县级以上人民政府司法行政部门指导本行政区域人民调解工作，履行下列职责：」
-/
def check_619a5241e8c3_27 := review .obligation 5
theorem rule_619a5241e8c3_27 (xs : List Item) :
    check_619a5241e8c3_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_619a5241e8c3_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_619a5241e8c3_27 (List.replicate 5 .yes) = .clear := by decide
example : check_619a5241e8c3_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_619a5241e8c3_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文
第二十八条　司法所具体指导本辖区人民调解工作，履行下列职责：
（一）指导和检查人民调解委员会开展民间纠纷排查和调解工作；
（二）解答人民调解委员会就人民调解工作提出的咨询；
（三）解答、处理当事人就人民调解工作提出的咨询和投诉；
（四）根据需要或者应人民调解委员会的请求，协助、参与调解工作，监督人民调解员依法履行职责；
（五）检查人民调解委员会主持达成的调解协议，发现违反法律、法规、规章、政策的，应当予以纠正。
分项义务 · 「司法所具体指导本辖区人民调解工作，履行下列职责：」
-/
def check_619a5241e8c3_28 := review .obligation 5
theorem rule_619a5241e8c3_28 (xs : List Item) :
    check_619a5241e8c3_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_619a5241e8c3_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_619a5241e8c3_28 (List.replicate 5 .yes) = .clear := by decide
example : check_619a5241e8c3_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_619a5241e8c3_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文
第二条　本办法适用于本市行政区域内一切人防工程的建设、维护、管理和使用。
地域和事项 · 「本办法适用于本市行政区域内一切人防工程的建设、维护、管理和使用。」
-/
def domain_c198bf5948d9_2 : Domain := ⟨"贵州省", "贵阳市", "一切人防工程的建设、维护、管理和使用", false⟩
def check_c198bf5948d9_2 := route domain_c198bf5948d9_2
theorem rule_c198bf5948d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c198bf5948d9_2 p c fact other = .included ↔ territory domain_c198bf5948d9_2 p c ∧
    fact domain_c198bf5948d9_2.subject = .yes ∧ (domain_c198bf5948d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c198bf5948d9_2 p c fact other
example : check_c198bf5948d9_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_c198bf5948d9_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c198bf5948d9_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第八条　出租住房应当遵守下列规定：
（一）符合国家、省和本市建筑、消防、治安、防灾、卫生、环保等方面的标准和要求；
（二）具备供水、供电等必要的生活条件；
（三）以原规划设计的房间为最小出租单位，不得打隔断改变房屋内部结构；
（四）原规划设计为客厅、餐厅、厨房、卫生间、阳台、过厅、过道、储藏室、车库、地下室、半地下室等非居住空间，不得单独出租用于居住；
（五）法律、法规、规章的其他规定。
分项义务 · 「出租住房应当遵守下列规定：」
-/
def check_ced654bb83db_8 := review .obligation 5
theorem rule_ced654bb83db_8 (xs : List Item) :
    check_ced654bb83db_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ced654bb83db_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ced654bb83db_8 (List.replicate 5 .yes) = .clear := by decide
example : check_ced654bb83db_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_ced654bb83db_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第十四条　出租人应当遵守下列规定：
（一）向承租人提供合法有效身份证明、房屋权属证明或者住房合法来源资料；
（二）向业主委员会、物业服务人或者村（居）民委员会提供承租人联系方式，告知承租人、实际居住人遵守与租赁住房安全管理相关规定；
（三）发现治安隐患或者涉嫌利用租赁住房进行违法犯罪活动的，立即报告公安机关；
（四）接到涉及租赁住房的投诉后，及时通知承租人、实际居住人处理，或者到场督促承租人、实际居住人处理投诉事宜；涉及重大安全隐患的，立即报告乡镇人民政府、街道办事处或者有关部门；
（五）不得向无法提供合法有效身份证明的个人或者未经监护人同意的未成年人出租住房；
（六）法律、法规、规章的其他规定。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_ced654bb83db_14 := review .obligation 6
theorem rule_ced654bb83db_14 (xs : List Item) :
    check_ced654bb83db_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ced654bb83db_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ced654bb83db_14 (List.replicate 6 .yes) = .clear := by decide
example : check_ced654bb83db_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_ced654bb83db_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文
第十五条　承租人、实际居住人应当遵守下列规定：
（一）向出租人提供合法有效身份证明；
（二）安全使用租赁住房及配套设施设备，发现安全隐患及时处理或者通知出租人处理，重大安全隐患立即报告乡镇人民政府、街道办事处或者有关部门；
（三）不得利用出租房屋进行违法犯罪活动，发现治安隐患的，立即报告公安机关；
（四）法律、法规、规章的其他规定。
分项义务 · 「承租人、实际居住人应当遵守下列规定：」
-/
def check_ced654bb83db_15 := review .obligation 4
theorem rule_ced654bb83db_15 (xs : List Item) :
    check_ced654bb83db_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ced654bb83db_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ced654bb83db_15 (List.replicate 4 .yes) = .clear := by decide
example : check_ced654bb83db_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_ced654bb83db_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文
第二条　本市行政区域内促进旅游业发展的有关活动，适用本办法。
地域和事项 · 「本市行政区域内促进旅游业发展的有关活动，适用本办法。」
-/
def domain_fbcf66140d21_2 : Domain := ⟨"贵州省", "贵阳市", "促进旅游业发展的有关活动", false⟩
def check_fbcf66140d21_2 := route domain_fbcf66140d21_2
theorem rule_fbcf66140d21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fbcf66140d21_2 p c fact other = .included ↔ territory domain_fbcf66140d21_2 p c ∧
    fact domain_fbcf66140d21_2.subject = .yes ∧ (domain_fbcf66140d21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fbcf66140d21_2 p c fact other
example : check_fbcf66140d21_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_fbcf66140d21_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fbcf66140d21_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第三条　市人民政府交通主管部门是本市行政区域内停车场的主管部门，具体履行下列职责：
（一）负责停车场的监督管理工作；
（二）组织编制、调整、实施停车场专项规划和建设计划；
（三）建设相关信息系统；
（四）指导、监督县级人民政府停车场主管部门开展相关工作；
（五）指导停车场行业协会开展行业自律和服务工作；
（六）法律、法规规定的其他职责。
分项义务 · 「市人民政府交通主管部门是本市行政区域内停车场的主管部门，具体履行下列职责：」
-/
def check_c803c10c221d_3 := review .obligation 6
theorem rule_c803c10c221d_3 (xs : List Item) :
    check_c803c10c221d_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c803c10c221d_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c803c10c221d_3 (List.replicate 6 .yes) = .clear := by decide
example : check_c803c10c221d_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_c803c10c221d_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第四条　县级人民政府交通主管部门是本行政区域停车场的主管部门，具体履行下列职责：
（一）负责停车场的监督管理工作；
（二）配合编制、调整、实施停车场专项规划和建设计划；
（三）受理经营性停车场备案；
（四）做好道路停车泊位管理的相关工作；
（五）法律、法规规定的其他职责。
分项义务 · 「县级人民政府交通主管部门是本行政区域停车场的主管部门，具体履行下列职责：」
-/
def check_c803c10c221d_4 := review .obligation 5
theorem rule_c803c10c221d_4 (xs : List Item) :
    check_c803c10c221d_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c803c10c221d_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c803c10c221d_4 (List.replicate 5 .yes) = .clear := by decide
example : check_c803c10c221d_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_c803c10c221d_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文
第十五条　机动车停放者在停车场内应当遵守下列规定：
（一）遵守停车场管理制度，服从管理人员引导，在规定的停车泊位停车；
（二）按照规定支付停车服务费用；
（三）不得损坏停车场设施设备；
（四）不得装载易燃、易爆、有毒、有害等危险物品进入停车场；
（五）不得在停车场内使用明火、试车、乱扔垃圾；
（六）不得在停车场内从事仓储、售卖、展览等与停车无关的活动；
（七）法律、法规的其他规定。
分项义务 · 「机动车停放者在停车场内应当遵守下列规定：」
-/
def check_c803c10c221d_15 := review .obligation 7
theorem rule_c803c10c221d_15 (xs : List Item) :
    check_c803c10c221d_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c803c10c221d_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c803c10c221d_15 (List.replicate 7 .yes) = .clear := by decide
example : check_c803c10c221d_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_c803c10c221d_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第三条　本办法适用于本市行政区域内公园、绿化广场的规划、建设和管理。
地域和事项 · 「本办法适用于本市行政区域内公园、绿化广场的规划、建设和管理。」
-/
def domain_6ed1ba1ef240_3 : Domain := ⟨"贵州省", "贵阳市", "公园、绿化广场的规划、建设和管理", false⟩
def check_6ed1ba1ef240_3 := route domain_6ed1ba1ef240_3
theorem rule_6ed1ba1ef240_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ed1ba1ef240_3 p c fact other = .included ↔ territory domain_6ed1ba1ef240_3 p c ∧
    fact domain_6ed1ba1ef240_3.subject = .yes ∧ (domain_6ed1ba1ef240_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ed1ba1ef240_3 p c fact other
example : check_6ed1ba1ef240_3 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_6ed1ba1ef240_3 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ed1ba1ef240_3 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第十四条　公园、绿化广场管理单位履行下列职责：
（一）保护公园、绿化广场内的自然、人文景观，绿化种植，水源，湖泊，河流，湿地；
（二）制定安全制度，落实安全防范措施；
（三）保持环境整洁、设施完好；
（四）定时开放灯饰、喷泉、音影等设施；
（五）加强动物管护。
公园、绿化广场因施工等原因需要关闭的，管理单位应当于3日前通过媒体公告关闭时间、范围。
分项义务 · 「公园、绿化广场管理单位履行下列职责：」
-/
def check_6ed1ba1ef240_14 := review .obligation 5
theorem rule_6ed1ba1ef240_14 (xs : List Item) :
    check_6ed1ba1ef240_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6ed1ba1ef240_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6ed1ba1ef240_14 (List.replicate 5 .yes) = .clear := by decide
example : check_6ed1ba1ef240_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_6ed1ba1ef240_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文
第十八条　公园、绿化广场禁止下列行为：
（一）损毁绿化、公共设施；
（二）擅自宿营、烧烤食品；
（三）在树木上拴挂吊床，践踏草坪花坛、采挖树木花草；
（四）捕鱼、捕鸟、狩猎；
（五）恐吓、伤害动物，翻越动物保护围栏；
（六）开荒种地、凿山取石、挖泥取土；
（七）新建墓地；
（八）违反法律、法规规定的其他行为。
禁止在绿化广场摆摊设点、搭棚盖房、设立经营性游乐设施。
分项禁止 · 「公园、绿化广场禁止下列行为：」
-/
def check_6ed1ba1ef240_18 := review .prohibition 8
theorem rule_6ed1ba1ef240_18 (xs : List Item) :
    check_6ed1ba1ef240_18 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_6ed1ba1ef240_18 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_6ed1ba1ef240_18 (List.replicate 8 .no) = .clear := by decide
example : check_6ed1ba1ef240_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_6ed1ba1ef240_18 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第二条　本条例适用于本市行政区域内具有农村集体经济组织成员身份的农村村民利用宅基地新建、改建、扩建住宅的活动及其监督管理。
本条例所称宅基地，是指农村村民依法取得用于建造住宅及附属设施的农村集体建设用地，包括住宅、附属用房和庭院用地。
地域和事项 · 「本条例适用于本市行政区域内具有农村集体经济组织成员身份的农村村民利用宅基地新建、改建、扩建住宅的活动及其监督管理。」
-/
def domain_bb6772669a0f_2 : Domain := ⟨"贵州省", "贵阳市", "具有农村集体经济组织成员身份的农村村民利用宅基地新建、改建、扩建住宅的活动及其监督管理", false⟩
def check_bb6772669a0f_2 := route domain_bb6772669a0f_2
theorem rule_bb6772669a0f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bb6772669a0f_2 p c fact other = .included ↔ territory domain_bb6772669a0f_2 p c ∧
    fact domain_bb6772669a0f_2.subject = .yes ∧ (domain_bb6772669a0f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bb6772669a0f_2 p c fact other
example : check_bb6772669a0f_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_bb6772669a0f_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bb6772669a0f_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第十条　农村村民一户只能拥有一处宅基地。
农村村民新建住宅，宅基地面积、住宅占地面积、建筑面积和层高，应当执行下列标准：
（一）宅基地涉及占用耕地的，每户宅基地面积不超过一百七十平方米；不涉及占用耕地的，每户宅基地面积不超过二百平方米；
（二）住宅占地面积不超过一百二十平方米，总层数不超过三层，首层层高不超过三点六米，其他层层高不超过三点三米；
（三）市辖各区，清镇市、修文县、开阳县、息烽县国土空间总体规划确定的中心城区范围内，每户住宅建筑面积不超过二百四十平方米；其他区域，每户住宅建筑面积不超过三百二十平方米；
（四）附属用房层数不超过一层、层高不超过三点三米，建筑面积不超过五十平方米；
（五）法律、法规规定的其他标准。
农村村民改建、扩建住宅的，应当按照前款规定的标准执行；确需新增面积的，应当连同原有面积一并计算。
分项义务 · 「农村村民新建住宅，宅基地面积、住宅占地面积、建筑面积和层高，应当执行下列标准：」
-/
def check_bb6772669a0f_10 := review .obligation 5
theorem rule_bb6772669a0f_10 (xs : List Item) :
    check_bb6772669a0f_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bb6772669a0f_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bb6772669a0f_10 (List.replicate 5 .yes) = .clear := by decide
example : check_bb6772669a0f_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_bb6772669a0f_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文
第十三条　农村村民申请宅基地建设住宅，应当提交下列材料：
（一）农村宅基地、乡村建设规划许可证申请书；
（二）户口簿及有效身份证件；
（三）依法登记结婚的，提供结婚证；
（四）在农村住宅通用图集中选中的设计图，或者具有设计资质单位的设计图；
（五）异地新建住宅的，需提供农村宅基地使用承诺书。
前款规定的申请书格式文本，由市人民政府自然资源和规划主管部门会同农业农村、住房城乡建设主管部门统一制作，由村级组织免费提供。
分项义务 · 「农村村民申请宅基地建设住宅，应当提交下列材料：」
-/
def check_bb6772669a0f_13 := review .obligation 5
theorem rule_bb6772669a0f_13 (xs : List Item) :
    check_bb6772669a0f_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bb6772669a0f_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bb6772669a0f_13 (List.replicate 5 .yes) = .clear := by decide
example : check_bb6772669a0f_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_bb6772669a0f_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文
第十五条　收集、运输农村生活垃圾，应当遵守下列规定：
（一）根据服务区域农村生活垃圾的类别、数量，配备具有分类收集、密闭运输功能的作业车辆，按照规定喷涂标志、配备作业人员；
（二）按照规定将农村生活垃圾分类收集、运输到指定处理场所；
（三）及时清扫作业场地，保持垃圾收集容器、集中存放点、转运站及周边环境干净整洁；
（四）将集中收集的，属于危险废物的有害垃圾，交由具有相应危险废物经营许可证的单位进行利用处置；
（五）禁止将已分类投放的农村生活垃圾混合收集；
（六）禁止将已分类收集的农村生活垃圾混合运输；
（七）禁止随意倾倒、丢弃、堆放、抛撒、遗漏农村生活垃圾和滴漏渗滤液，并保持作业车辆外观整洁；
（八）建立管理台账，如实记录农村生活垃圾来源、种类、数量、去向等情况；
（九）向社会公布服务电话；
（十）法律、法规和相关标准规范的其他规定。
分项义务 · 「收集、运输农村生活垃圾，应当遵守下列规定：」
-/
def check_5d5472d2cef0_15 := review .obligation 10
theorem rule_5d5472d2cef0_15 (xs : List Item) :
    check_5d5472d2cef0_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_5d5472d2cef0_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_5d5472d2cef0_15 (List.replicate 10 .yes) = .clear := by decide
example : check_5d5472d2cef0_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_5d5472d2cef0_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文
第八条　劳动保障主管部门实施劳动保障监察，履行下列职责：
（一）宣传贯彻劳动保障法律、法规；
（二）检查用人单位以及职业中介、职业技能培训和职业技能考核鉴定机构执行劳动保障法律、法规的情况；
（三）受理对违反劳动保障法律、法规行为的举报、投诉；
（四）依法查处违反劳动保障法律、法规的行为。
分项义务 · 「劳动保障主管部门实施劳动保障监察，履行下列职责：」
-/
def check_5978dd261ea6_8 := review .obligation 4
theorem rule_5978dd261ea6_8 (xs : List Item) :
    check_5978dd261ea6_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5978dd261ea6_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5978dd261ea6_8 (List.replicate 4 .yes) = .clear := by decide
example : check_5978dd261ea6_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_5978dd261ea6_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文
第十五条　急救网络医疗机构应当遵守下列规定：
（一）按照规定配备医疗急救人员；
（二）按照规定配置急救车辆及车载医疗设备、器械，并及时维护、更新，确保正常使用，因年审、维修、保养需暂时停用急救车辆的，应当提前报告市急救中心；
（三）按照规定配备、更新急救药品和急救物资，确保正常使用；
（四）服从市急救中心的统一指挥调度和院前医疗急救业务管理，每天24小时应诊；
（五）按照调度指令承担院前医疗急救任务，转送患者，支援相邻区域的医疗急救活动；
（六）实施重大社会活动院前医疗急救保障和突发事件紧急医学救援；
（七）保证值班急救车辆为执行急救任务专用；
（八）设置急救车辆通道和专用停靠区域并保持畅通；
（九）执行统计报告制度，登记、管理和报告院前医疗急救信息；
（十）法律、法规的其他规定。
分项义务 · 「急救网络医疗机构应当遵守下列规定：」
-/
def check_6f5108229b78_15 := review .obligation 10
theorem rule_6f5108229b78_15 (xs : List Item) :
    check_6f5108229b78_15 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6f5108229b78_15 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6f5108229b78_15 (List.replicate 10 .yes) = .clear := by decide
example : check_6f5108229b78_15 (List.replicate 10 .unknown) = .pending := by decide
example : check_6f5108229b78_15 (List.replicate 9 .no) = .wrongCount := by decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文
第四条　市人民政府应当履行下列职责：
（一）统一领导全市南明河流域保护工作；
（二）将南明河流域保护管理纳入国民经济和社会发展规划；
（三）建立工作机制，统筹解决有关重大事项；
（四）督促县级人民政府按照职责做好南明河流域保护工作；
（五）法律、法规规定和上级人民政府明确的其他职责。
分项义务 · 「市人民政府应当履行下列职责：」
-/
def check_2ff558437581_4 := review .obligation 5
theorem rule_2ff558437581_4 (xs : List Item) :
    check_2ff558437581_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2ff558437581_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2ff558437581_4 (List.replicate 5 .yes) = .clear := by decide
example : check_2ff558437581_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_2ff558437581_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文
第五条　县级人民政府应当履行下列职责：
（一）组织开展南明河流域保护工作；
（二）组织实施南明河流域保护综合规划和相关配套规划；
（三）法律、法规规定和上级人民政府明确的其他职责。
分项义务 · 「县级人民政府应当履行下列职责：」
-/
def check_2ff558437581_5 := review .obligation 3
theorem rule_2ff558437581_5 (xs : List Item) :
    check_2ff558437581_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2ff558437581_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2ff558437581_5 (List.replicate 3 .yes) = .clear := by decide
example : check_2ff558437581_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_2ff558437581_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文
第二十二条　南明河干流、支流河道管理范围内禁止下列行为：
（一）擅自调整河道水系；
（二）擅自占用河道管理范围；
（三）擅自截弯取直；
（四）填堵、缩减、覆盖和硬化河道；
（五）法律、法规规定的其他禁止行为。
禁止在河道内种植蔬菜、花卉。
分项禁止 · 「南明河干流、支流河道管理范围内禁止下列行为：」
-/
def check_2ff558437581_22 := review .prohibition 5
theorem rule_2ff558437581_22 (xs : List Item) :
    check_2ff558437581_22 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_2ff558437581_22 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_2ff558437581_22 (List.replicate 5 .no) = .clear := by decide
example : check_2ff558437581_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_2ff558437581_22 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文
第五条　县级以上人民政府应当加强地下空间开发利用的组织领导和统筹协调，履行下列职责：
（一）将地下空间开发利用纳入国民经济和社会发展规划；
（二）建立地下空间开发利用联席会议制度，研究解决重大问题；
（三）组织开展地下空间自然状况、资源条件、权属状况、利用现状、开发利用制约因素等方面的基础调查和资源评估；
（四）督促相关主管部门依法履行地下空间开发利用监督管理职责；
（五）将地下空间基础调查、资源评估、规划编制、综合管理信息平台建设运行维护等所需经费列入本级财政预算；
（六）法律、法规规定和上级人民政府明确的其他职责。
分项义务 · 「县级以上人民政府应当加强地下空间开发利用的组织领导和统筹协调，履行下列职责：」
-/
def check_6af9e89ced0c_5 := review .obligation 6
theorem rule_6af9e89ced0c_5 (xs : List Item) :
    check_6af9e89ced0c_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6af9e89ced0c_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6af9e89ced0c_5 (List.replicate 6 .yes) = .clear := by decide
example : check_6af9e89ced0c_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_6af9e89ced0c_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文
第二十八条　维护管理责任人应当履行下列责任：
（一）按照规划和设计用途合理使用地下建（构）筑物；
（二）做好地下空间标识和指引的设置、管理工作，保持公共通道和出入口畅通；
（三）做好给排水、消防、通风、照明、监控、通信等设施设备的日常维护检查，保持正常运行；
（四）开展经常性的安全隐患排查，及时消除安全隐患；
（五）配合其他维护管理责任人的维护管理活动。
地下空间向公众开放的，维护管理责任人除履行前款规定责任外，还应当配备必要的应急救援物资和器材，建立健全安全责任制，防范危害公共安全、人身健康、公共卫生、生态环境等事件发生。
分项义务 · 「维护管理责任人应当履行下列责任：」
-/
def check_6af9e89ced0c_28 := review .obligation 5
theorem rule_6af9e89ced0c_28 (xs : List Item) :
    check_6af9e89ced0c_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6af9e89ced0c_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6af9e89ced0c_28 (List.replicate 5 .yes) = .clear := by decide
example : check_6af9e89ced0c_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_6af9e89ced0c_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文
第四十九条　本市地方性法规有下列情形之一的，有关专门委员会、常务委员会工作机构根据常务委员会立法后评估计划，可以组织进行立法后评估，评估情况应当向常务委员会报告：
（一）实施满三年的；
（二）拟废止或者作重大修改的；
（三）公民、法人和其他组织反映强烈的；
（四）主任会议认为需要评估的。
经过立法后评估提出修改或者废止地方性法规的，应当对存在的主要问题、原因，以及修改的主要条文内容等，作出具体说明。
列举情形之一 · 「本市地方性法规有下列情形之一的，有关专门委员会、常务委员会工作机构根据常务委员会立法后评估计划，可以组织进行立法后评估，评估情况应当向常务委员会报告：」
-/
def check_01f462d4213f_49 := review .alternative 4
theorem rule_01f462d4213f_49 (xs : List Item) :
    check_01f462d4213f_49 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_01f462d4213f_49 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_01f462d4213f_49 (List.replicate 4 .no) = .clear := by decide
example : check_01f462d4213f_49 (List.replicate 4 .unknown) = .pending := by decide
example : check_01f462d4213f_49 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文
第二十四条　建设单位或者个人向城乡规划主管部门申请办理建设工程规划许可证，应当提交下列材料：
（一）建设工程规划许可证申请书；
（二）建设项目用地批准文件；
（三）建设项目批准、核准、备案文件；
（四）建筑工程总平面图和建筑单体设计方案或者重大城乡基础设施建设工程初步设计方案；
（五）法律、法规规定的其他材料。
需要编制修建性详细规划的建设项目应当提交经城乡规划主管部门审查通过的修建性详细规划设计方案；需经环保、消防、交通、气象、人防等部门技术审查的建设项目，应当提交相关主管部门的审查意见；需进行技术经济指标审核、日照分析以及交通影响评价的建设项目，应当提交相关报告；涉及房屋拆迁的建设项目，应当提交房屋拆迁结案表。
城乡规划主管部门对经审核符合相关要求的建设项目，发出建设工程放线通知单以及附图。由建设单位或者个人委托具有相应资质的测绘单位实地放线，经城乡规划主管部门验核无误后，核发建设工程规划许可证及其附件、附图。
分项义务 · 「建设单位或者个人向城乡规划主管部门申请办理建设工程规划许可证，应当提交下列材料：」
-/
def check_134f0ac6503e_24 := review .obligation 5
theorem rule_134f0ac6503e_24 (xs : List Item) :
    check_134f0ac6503e_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_134f0ac6503e_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_134f0ac6503e_24 (List.replicate 5 .yes) = .clear := by decide
example : check_134f0ac6503e_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_134f0ac6503e_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第十一条　城市供水用户应当遵守下列规定：
（一）配合城市供水企业抄验表，协助做好供水设施的更换和维修；
（二）按照规定按时足额缴纳水费；
（三）更名过户的，由双方到供水企业办理变更手续；
（四）改变用水性质的，向城市供水企业提出书面申请，办理手续。
分项义务 · 「城市供水用户应当遵守下列规定：」
-/
def check_22bbf3183a68_11 := review .obligation 4
theorem rule_22bbf3183a68_11 (xs : List Item) :
    check_22bbf3183a68_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_22bbf3183a68_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_22bbf3183a68_11 (List.replicate 4 .yes) = .clear := by decide
example : check_22bbf3183a68_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_22bbf3183a68_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文
第二十一条　任何单位和个人不得进行下列行为：
（一）损坏、侵占或者擅自改装、迁移、拆除城市公共供水设施；
（二）盗用或者转供城市公共供水；
（三）擅自开启消防、市政、城市绿化、环境卫生等公益性用水设施取水；
（四）擅自启闭城市供水输配管道上的闸门及附属设施；
（五）擅自改变用水性质；
（六）擅自将自建设施供水管网或者二次供水系统直接与城市公共供水管网连接；
（七）利用城市公共供水管道直接装泵抽水；
（八）将产生、使用有毒、有害物质的生产用水管网系统与城市公共供水管网系统直接连接。
分项禁止 · 「任何单位和个人不得进行下列行为：」
-/
def check_22bbf3183a68_21 := review .prohibition 8
theorem rule_22bbf3183a68_21 (xs : List Item) :
    check_22bbf3183a68_21 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_22bbf3183a68_21 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_22bbf3183a68_21 (List.replicate 8 .no) = .clear := by decide
example : check_22bbf3183a68_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_22bbf3183a68_21 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第十二条　线路、站点、场站设置应当符合下列要求：
（一）线路、站点根据国家规范标准、本市道路状况设置；
（二）标志、文字规范醒目，场站名称中、英文对照准确；
（三）本站、下站、沿线站名、运行方向以及首末班次发车时间清晰准确；
（四）乘车须知、里程价格对照表、服务公约和监督电话号码齐备；
（五）有方便乘客候车、乘车的服务设施；
（六）夜间亮化符合规定。
分项义务 · 「线路、站点、场站设置应当符合下列要求：」
-/
def check_77ce5fab741e_12 := review .obligation 6
theorem rule_77ce5fab741e_12 (xs : List Item) :
    check_77ce5fab741e_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_77ce5fab741e_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_77ce5fab741e_12 (List.replicate 6 .yes) = .clear := by decide
example : check_77ce5fab741e_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_77ce5fab741e_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第十五条　经营者应当遵守下列规定：
（一）车辆技术、安全性能符合标准；
（二）车辆依法投保；
（三）车厢内设施齐备完好，标志设置规范；
（四）按照规定安装、送检计价器；
（五）按照规定线路、站点、班次、时间营运，按期轮休，定期保养车辆；
（六）车辆按照规定标明经营单位、车辆编号、线路站名、收费标准和投诉电话；
（七）不擅自停业、歇业、终止营运；
（八）不指使、强迫从业人员违章作业。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_77ce5fab741e_15 := review .obligation 8
theorem rule_77ce5fab741e_15 (xs : List Item) :
    check_77ce5fab741e_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_77ce5fab741e_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_77ce5fab741e_15 (List.replicate 8 .yes) = .clear := by decide
example : check_77ce5fab741e_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_77ce5fab741e_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第十六条　驾驶员、乘务员应当遵守下列规定：
（一）持有国家规定的证、照；
（二）按时、准确播报站名、乘车注意事项；
（三）保持车辆整洁卫生，维护车内秩序；
（四）按照规定标准或者计价器显示金额收费，出具合法票据；
（五）不滞站揽客、甩站甩客、站外带客；
（六）对老、弱、病、残、孕、幼，以及需要紧急救助人员优先提供服务。
分项义务 · 「驾驶员、乘务员应当遵守下列规定：」
-/
def check_77ce5fab741e_16 := review .obligation 6
theorem rule_77ce5fab741e_16 (xs : List Item) :
    check_77ce5fab741e_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_77ce5fab741e_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_77ce5fab741e_16 (List.replicate 6 .yes) = .clear := by decide
example : check_77ce5fab741e_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_77ce5fab741e_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文
第十七条　出租汽车驾驶员还应当遵守下列规定：
（一）按照最佳线路或者乘客要求的路线行驶；
（二）不划地经营；
（三）按照规定使用计价器；
（四）营运时间不拒载乘客；
（五）未经乘客同意不另载客。
分项义务 · 「出租汽车驾驶员还应当遵守下列规定：」
-/
def check_77ce5fab741e_17 := review .obligation 5
theorem rule_77ce5fab741e_17 (xs : List Item) :
    check_77ce5fab741e_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_77ce5fab741e_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_77ce5fab741e_17 (List.replicate 5 .yes) = .clear := by decide
example : check_77ce5fab741e_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_77ce5fab741e_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第十四条　施工单位在开工10日前，应当与城市市容和环境卫生主管部门签订环境卫生责任书。
施工单位应当遵守下列规定：
（一）用实体性材料围场作业；
（二）硬化进出场地路面；
（三）混凝土搅拌、运输车辆密闭完好；
（四）设置车辆清洗设施；
（五）及时清除施工期间产生的废料；
（六）按照规定排放施工用水；
（七）竣工场地干净、平整。
分项义务 · 「施工单位应当遵守下列规定：」
-/
def check_6b2af3438952_14 := review .obligation 7
theorem rule_6b2af3438952_14 (xs : List Item) :
    check_6b2af3438952_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6b2af3438952_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6b2af3438952_14 (List.replicate 7 .yes) = .clear := by decide
example : check_6b2af3438952_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_6b2af3438952_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第十五条　产生建筑垃圾的单位，应当遵守下列规定：
（一）承担处置责任，交纳建筑垃圾处置费用；
（二）不随意堆放、倾倒建筑垃圾；
（三）交由经核准从事建筑垃圾运输的单位承运；
（四）按照核准的时间、路线将建筑垃圾运到指定地点。
核定的建筑垃圾处置费标准、核准从事建筑垃圾运输的单位，城市市容和环境卫生主管部门应当公布。
分项义务 · 「产生建筑垃圾的单位，应当遵守下列规定：」
-/
def check_6b2af3438952_15 := review .obligation 4
theorem rule_6b2af3438952_15 (xs : List Item) :
    check_6b2af3438952_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6b2af3438952_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6b2af3438952_15 (List.replicate 4 .yes) = .clear := by decide
example : check_6b2af3438952_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_6b2af3438952_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文
第二十四条　公共厕所的管理，应当符合下列规定：
（一）设施完好、卫生整洁；
（二）有专人负责管理；
（三）定期喷洒药物；
（四）无蛆、无蝇、无外溢、无臭味；
（五）收费厕所明示收费标准。
分项义务 · 「公共厕所的管理，应当符合下列规定：」
-/
def check_6b2af3438952_24 := review .obligation 5
theorem rule_6b2af3438952_24 (xs : List Item) :
    check_6b2af3438952_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6b2af3438952_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6b2af3438952_24 (List.replicate 5 .yes) = .clear := by decide
example : check_6b2af3438952_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_6b2af3438952_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第二条　本条例适用于本市行政区域内城市轨道交通及其设施的规划建设、安全管理、运营服务、综合开发和应急管理等相关活动。
地域和事项 · 「本条例适用于本市行政区域内城市轨道交通及其设施的规划建设、安全管理、运营服务、综合开发和应急管理等相关活动。」
-/
def domain_eb030e4753ed_2 : Domain := ⟨"贵州省", "贵阳市", "城市轨道交通及其设施的规划建设、安全管理、运营服务、综合开发和应急管理等相关活动", false⟩
def check_eb030e4753ed_2 := route domain_eb030e4753ed_2
theorem rule_eb030e4753ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb030e4753ed_2 p c fact other = .included ↔ territory domain_eb030e4753ed_2 p c ∧
    fact domain_eb030e4753ed_2.subject = .yes ∧ (domain_eb030e4753ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb030e4753ed_2 p c fact other
example : check_eb030e4753ed_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_eb030e4753ed_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb030e4753ed_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第二十二条　在城市轨道交通线路安全控制保护区内，按照相关技术规范实施对城市轨道交通安全有重大影响作业的，作业单位或者个人，应当采取下列措施：
（一）委托有资质的第三方机构对作业影响的城市轨道交通区域进行安全评估，并将安全评估结果报给城市轨道交通运营单位；
（二）在施工前与城市轨道交通运营单位签订安全生产管理协议，并委托具备监测资质的第三方机构对作业影响区域的城市轨道交通区域进行动态监测和安全监控。
分项义务 · 「在城市轨道交通线路安全控制保护区内，按照相关技术规范实施对城市轨道交通安全有重大影响作业的，作业单位或者个人，应当采取下列措施：」
-/
def check_eb030e4753ed_22 := review .obligation 2
theorem rule_eb030e4753ed_22 (xs : List Item) :
    check_eb030e4753ed_22 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_eb030e4753ed_22 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_eb030e4753ed_22 (List.replicate 2 .yes) = .clear := by decide
example : check_eb030e4753ed_22 (List.replicate 2 .unknown) = .pending := by decide
example : check_eb030e4753ed_22 (List.replicate 1 .no) = .wrongCount := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第二十五条　禁止下列危害城市轨道交通运营安全的行为：
（一）擅自进入列车驾驶室、控制中心、车辆基地、轨道、隧道或者其他禁止非工作人员进入的区域；
（二）在车站、车厢和其他与城市轨道交通运行相关的区域携带国家管制的器具，携入或者放置易燃、易爆、有毒和放射性、腐蚀性以及其他可能危及人身和财产安全的危险物品；
（三）非法拦截列车运行、阻断运输；
（四）强行上下列车；
（五）攀爬或者翻越围墙、栏杆、闸机、电扶梯等；
（六）擅自操作有警示标识的按钮、开关装置，非紧急状态下动用紧急或者安全装置；
（七）故意损坏或者擅自移动、遮盖、污损安全消防警示标识、疏散导向标识、轨道交通指示标识、测量设施以及安全防护、监视等设备；
（八）在轨行区上放置、丢弃障碍物，向列车、维修工程车以及其他设施等投掷物品；
（九）损坏路基、隧道、高架道路（含桥梁）、轨道、车站、车辆及其附属设施等；
（十）损坏和干扰机电设备、电缆、通信信号系统；
（十一）在地面线路轨道上擅自铺设平交道口、平交人行道；
（十二）在地面线路或者高架线路轨道两侧修建妨碍行车瞭望的建（构）筑物或者种植妨碍行车瞭望的树木；
（十三）在城市轨道交通地面线路或者高架桥线路轨道两侧各100米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（十四）其他危害城市轨道交通安全的行为。
前款第二项禁止携带的物品目录由市公安机关、交通主管部门公告，并由城市轨道交通运营单位在显著位置公示。
分项禁止 · 「禁止下列危害城市轨道交通运营安全的行为：」
-/
def check_eb030e4753ed_25 := review .prohibition 14
theorem rule_eb030e4753ed_25 (xs : List Item) :
    check_eb030e4753ed_25 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_eb030e4753ed_25 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_eb030e4753ed_25 (List.replicate 14 .no) = .clear := by decide
example : check_eb030e4753ed_25 (List.replicate 14 .unknown) = .pending := by decide
example : check_eb030e4753ed_25 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文
第二十六条　市交通主管部门履行下列职责：
（一）制定轨道交通服务规范；
（二）制定轨道交通乘客守则；
（三）制定并组织实施轨道交通沿线各站点公交线路接驳换乘方案；
（四）对轨道交通服务质量进行监督和考核，并向社会公布；
（五）监督城市轨道交通运营单位履行安全运营责任；
（六）受理公众对城市轨道交通运营单位的投诉；
（七）依法查处轨道交通运营管理中的违法行为；
（八）法律、法规、规章和市人民政府规定的其他职责。
分项义务 · 「市交通主管部门履行下列职责：」
-/
def check_eb030e4753ed_26 := review .obligation 8
theorem rule_eb030e4753ed_26 (xs : List Item) :
    check_eb030e4753ed_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_eb030e4753ed_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_eb030e4753ed_26 (List.replicate 8 .yes) = .clear := by decide
example : check_eb030e4753ed_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_eb030e4753ed_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第十条　公安机关是养犬管理工作的主管部门，应当履行下列职责：
（一）统筹本辖区养犬管理工作；
（二）管理维护养犬管理信息系统；
（三）负责养犬登记，发放电子犬证；
（四）调解养犬引起的治安纠纷，承办养犬治安案件；
（五）捕杀狂犬；
（六）组织编制《文明养犬手册》；
（七）法律、法规规定的其他职责。
分项义务 · 「公安机关是养犬管理工作的主管部门，应当履行下列职责：」
-/
def check_36189ff49cb2_10 := review .obligation 7
theorem rule_36189ff49cb2_10 (xs : List Item) :
    check_36189ff49cb2_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_36189ff49cb2_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_36189ff49cb2_10 (List.replicate 7 .yes) = .clear := by decide
example : check_36189ff49cb2_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_36189ff49cb2_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第十一条　农业农村部门应当履行下列职责：
（一）负责犬只防疫工作，监督检查犬只强制免疫情况，并对强制免疫情况及其效果进行评估，每年向社会公布评估结果；
（二）受理犬只检疫申报，根据检疫结果出具犬只检疫合格证明；
（三）监测犬只疫病情况；
（四）向社会公布烈性犬名录和大型犬标准，指导免疫机构对烈性犬和大型犬进行识别；
（五）监督管理犬只诊疗、收容等活动和无害化处理场所动物防疫条件执行情况；
（六）指导对病死犬只的无害化处理；
（七）负责收容犬只的安置和监督管理；
（八）法律、法规规定的其他职责。
分项义务 · 「农业农村部门应当履行下列职责：」
-/
def check_36189ff49cb2_11 := review .obligation 8
theorem rule_36189ff49cb2_11 (xs : List Item) :
    check_36189ff49cb2_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_36189ff49cb2_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_36189ff49cb2_11 (List.replicate 8 .yes) = .clear := by decide
example : check_36189ff49cb2_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_36189ff49cb2_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第十三条　卫生健康部门应当履行下列职责：
（一）负责狂犬病等疾病的健康教育；
（二）人患狂犬病疫情的监测；
（三）人用狂犬病疫苗注射和狂犬病病人诊治的监督管理；
（四）法律、法规规定的其他职责。
分项义务 · 「卫生健康部门应当履行下列职责：」
-/
def check_36189ff49cb2_13 := review .obligation 4
theorem rule_36189ff49cb2_13 (xs : List Item) :
    check_36189ff49cb2_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_36189ff49cb2_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_36189ff49cb2_13 (List.replicate 4 .yes) = .clear := by decide
example : check_36189ff49cb2_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_36189ff49cb2_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第十五条　乡镇人民政府、街道办事处应当履行下列职责：
（一）将养犬管理纳入社会综合治理；
（二）配合有关部门做好养犬管理工作；
（三）做好本辖区流浪犬的控制和处置；
（四）组织协调村（居）民委员会参与养犬管理；
（五）法律、法规规定的其他职责。
分项义务 · 「乡镇人民政府、街道办事处应当履行下列职责：」
-/
def check_36189ff49cb2_15 := review .obligation 5
theorem rule_36189ff49cb2_15 (xs : List Item) :
    check_36189ff49cb2_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_36189ff49cb2_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_36189ff49cb2_15 (List.replicate 5 .yes) = .clear := by decide
example : check_36189ff49cb2_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_36189ff49cb2_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第二十七条　养犬人应当遵守下列规定：
（一）不得饲养烈性犬；
（二）控制或者制止犬只吠叫，防止产生社会生活噪声干扰他人正常生活；
（三）不得在公共区域搭设犬舍、放置犬笼及其他养犬器具或者为犬只梳理毛发、洗澡等；
（四）不得组织、参与斗犬；
（五）不得遗弃、虐待所饲养的犬只；
（六）法律、法规的其他规定。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_36189ff49cb2_27 := review .obligation 6
theorem rule_36189ff49cb2_27 (xs : List Item) :
    check_36189ff49cb2_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_36189ff49cb2_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_36189ff49cb2_27 (List.replicate 6 .yes) = .clear := by decide
example : check_36189ff49cb2_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_36189ff49cb2_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第二十八条　携带犬只外出时，应当遵守下列规定：
（一）不得由无民事行为能力人或者限制民事行为能力人单独牵引或者携带犬只；
（二）用犬绳牵引犬只，且犬绳长度不得超过一点五米；
（三）在公共楼道、电梯及其他拥挤场所为犬只戴嘴套、怀抱犬只或者采取其他安全措施；
（四）乘坐电梯或者上下楼梯避开高峰时段，主动避让他人；
（五）制止犬只追咬行人、持续吠叫、在人员聚集处追逐嬉闹；
（六）即时清理犬只排泄物；
（七）法律、法规的其他规定。
携带大型犬外出时，除遵守前款规定外，还应当佩戴嘴套。
分项义务 · 「携带犬只外出时，应当遵守下列规定：」
-/
def check_36189ff49cb2_28 := review .obligation 7
theorem rule_36189ff49cb2_28 (xs : List Item) :
    check_36189ff49cb2_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_36189ff49cb2_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_36189ff49cb2_28 (List.replicate 7 .yes) = .clear := by decide
example : check_36189ff49cb2_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_36189ff49cb2_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文
第三十四条　销售犬只的经营者，应当遵守下列规定：
（一）在指定场所销售，不得占用城市道路、桥梁、人行天桥、地下通道等公共场地；
（二）销售的犬只具有合法有效免疫证明，出生未满三个月的幼犬除外；
（三）建立犬只销售台账，如实记录销售犬只的品种、数量、去向等信息；
（四）发现犬只染疫或者疑似染疫的，立即报告所在地县级人民政府农业农村部门，不得隐匿、转移、出售或者屠宰犬只；
（五）向犬只买受人发放《文明养犬手册》；
（六）法律、法规的其他规定。
县级人民政府应当指定本辖区犬只销售场所，并向社会公布。
分项义务 · 「销售犬只的经营者，应当遵守下列规定：」
-/
def check_36189ff49cb2_34 := review .obligation 6
theorem rule_36189ff49cb2_34 (xs : List Item) :
    check_36189ff49cb2_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_36189ff49cb2_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_36189ff49cb2_34 (List.replicate 6 .yes) = .clear := by decide
example : check_36189ff49cb2_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_36189ff49cb2_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文
第三条　县级以上人民政府应当履行下列职责：
（一）加强对配套养老服务设施建设管理工作的组织领导；
（二）建立由民政、发展改革、自然资源和规划、生态环境、住房城乡建设、卫生健康、财政、应急等部门以及消防救援机构参与的养老服务工作联席会议制度；
（三）研究处理配套养老服务设施建设管理中的重大事项；
（四）将配套养老服务设施建设管理工作经费和需要政府投资建设的经费列入同级财政预算；
（五）法律、法规规定的其他职责。
民政主管部门负责统筹、组织实施配套养老服务设施建设管理工作和养老服务工作联席会议的日常工作。
分项义务 · 「县级以上人民政府应当履行下列职责：」
-/
def check_f8a46b64dcfa_3 := review .obligation 5
theorem rule_f8a46b64dcfa_3 (xs : List Item) :
    check_f8a46b64dcfa_3 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f8a46b64dcfa_3 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f8a46b64dcfa_3 (List.replicate 5 .yes) = .clear := by decide
example : check_f8a46b64dcfa_3 (List.replicate 5 .unknown) = .pending := by decide
example : check_f8a46b64dcfa_3 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文
第八条　新建居住区建设项目配套养老服务设施建设，应当遵守下列规定：
（一）按照国家、省、市有关标准规范建设，且单处养老服务用房建筑面积不少于350平方米；
（二）临近医疗卫生设施；
（三）单独设置主要出入口；
（四）设置在建筑的第一层、第二层或者第三层，不得设置在建筑的地下层、半地下层或者夹层；
（五）按照相关设计标准规范设置、安装无障碍设施；
（六）建筑间距、日照、消防、安全、房屋层高等符合相关标准规范；
（七）房屋内的水、电、气等设施设置配套齐全，预留食堂排烟管道，有线电话、有线电视、宽带网线等留有端口；
（八）法律、法规和国家、省、市的其他规定。
分项义务 · 「新建居住区建设项目配套养老服务设施建设，应当遵守下列规定：」
-/
def check_f8a46b64dcfa_8 := review .obligation 8
theorem rule_f8a46b64dcfa_8 (xs : List Item) :
    check_f8a46b64dcfa_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f8a46b64dcfa_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f8a46b64dcfa_8 (List.replicate 8 .yes) = .clear := by decide
example : check_f8a46b64dcfa_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_f8a46b64dcfa_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第二十三条　管理责任人应当遵守下列规定：
（一）按照因地制宜、简便易行的原则合理设置生活垃圾收集容器，并加强维护管理，保持收集容器完好、整洁；
（二）明确管理范围内生活垃圾分类管理岗位责任；
（三）明确不同种类生活垃圾的投放时间、地点，并在其管理范围的显著位置公示，分类收集、分类贮存生活垃圾；
（四）对不符合分类投放要求和翻拣、混合已分类生活垃圾的行为予以劝告，劝告无效的，及时报告所在地县级人民政府市容环境卫生主管部门处理；
（五）建立管理台账，如实记录管理范围内产生生活垃圾的种类、数量、去向等情况；
（六）法律、法规的其他规定。
分项义务 · 「管理责任人应当遵守下列规定：」
-/
def check_2e9920133357_23 := review .obligation 6
theorem rule_2e9920133357_23 (xs : List Item) :
    check_2e9920133357_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2e9920133357_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2e9920133357_23 (List.replicate 6 .yes) = .clear := by decide
example : check_2e9920133357_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_2e9920133357_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第二十六条　收集、运输服务企业和单位应当遵守下列规定：
（一）根据服务区域生活垃圾的类别、数量，配备具有分类收集、密闭运输功能的作业车辆，按照规定喷涂标志、配备作业人员；
（二）向社会公布服务电话和收集时间；
（三）按照规定的时间、频次、路线和作业技术规程，将生活垃圾分类收集、运输到指定处理场所；
（四）运输过程中不得随意倾倒、丢弃、堆放、抛撒、遗漏生活垃圾和滴漏渗滤液，并保持车辆外观整洁；
（五）收集、运输作业完成后，及时对收集、运输设施、场地和周边环境进行清理、保洁；
（六）建立管理台账，每日如实记录生活垃圾来源、种类、数量、去向等情况；
（七）法律、法规的其他规定。
分项义务 · 「收集、运输服务企业和单位应当遵守下列规定：」
-/
def check_2e9920133357_26 := review .obligation 7
theorem rule_2e9920133357_26 (xs : List Item) :
    check_2e9920133357_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2e9920133357_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2e9920133357_26 (List.replicate 7 .yes) = .clear := by decide
example : check_2e9920133357_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_2e9920133357_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文
第三十二条　处理服务企业应当遵守下列规定：
（一）配置相应处理设施及其管理操作人员，保证设施正常运行；
（二）按照规定的时间和要求接收生活垃圾；
（三）按照规定和技术标准、规范处理生活垃圾；
（四）按照规定对生活垃圾处理过程中产生的污水、废气、废渣、粉尘等进行处理，防止二次污染；
（五）按照要求定期进行水、气、土壤等环境影响监测，检测评价生活垃圾处理设施的性能和环保指标，并将监测情况和检测评价结果报所在地县级人民政府市容环境卫生主管部门；
（六）建立管理台账，每日如实记录生活垃圾来源、种类、数量、处理方式等情况；
（七）保证处理场所环境整洁；
（八）法律、法规的其他规定。
分项义务 · 「处理服务企业应当遵守下列规定：」
-/
def check_2e9920133357_32 := review .obligation 8
theorem rule_2e9920133357_32 (xs : List Item) :
    check_2e9920133357_32 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2e9920133357_32 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2e9920133357_32 (List.replicate 8 .yes) = .clear := by decide
example : check_2e9920133357_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_2e9920133357_32 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第二条　本办法适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本办法适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_660c78b131a2_2 : Domain := ⟨"贵州省", "贵阳市", "的大气污染防治及其监督管理活动", false⟩
def check_660c78b131a2_2 := route domain_660c78b131a2_2
theorem rule_660c78b131a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_660c78b131a2_2 p c fact other = .included ↔ territory domain_660c78b131a2_2 p c ∧
    fact domain_660c78b131a2_2.subject = .yes ∧ (domain_660c78b131a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_660c78b131a2_2 p c fact other
example : check_660c78b131a2_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_660c78b131a2_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_660c78b131a2_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第二十四条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的企业事业单位和其他生产经营者，应当遵守下列规定：
（一）保持车身清洁，密闭运输或者采取覆盖等其他措施防止物料遗撒造成扬尘污染；
（二）按照规定的时间、路线、区域和速度行驶；
（三）符合安装卫星定位系统要求的营运车辆，安装、使用卫星定位系统。
分项义务 · 「运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的企业事业单位和其他生产经营者，应当遵守下列规定：」
-/
def check_660c78b131a2_24 := review .obligation 3
theorem rule_660c78b131a2_24 (xs : List Item) :
    check_660c78b131a2_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_660c78b131a2_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_660c78b131a2_24 (List.replicate 3 .yes) = .clear := by decide
example : check_660c78b131a2_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_660c78b131a2_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第二十五条　码头、矿山、填埋场、消纳场、砂石土加工场等企业事业单位和其他生产经营者，应当遵守下列规定：
（一）制定扬尘污染防治实施方案，在项目投产或者作业前15个工作日内报送所在地县级生态环境主管部门；
（二）按照扬尘污染防治要求对地面采取硬化处理措施；
（三）划分物料区和道路界限，及时清除散落物料，保持道路整洁；
（四）生产区、作业区围挡作业，安装除尘、喷淋装置；
（五）采用不低于堆放物料高度的混凝土围墙或者天棚储库，储库配备喷淋等抑尘设施；
（六）密闭输送设备作业落料、卸料处，配备吸尘、喷淋等防尘设施；
（七）设置车辆冲洗设施和排水、泥浆沉淀设施；
（八）安装、使用远程监控系统，接入生态环境主管部门监控平台。
堆放、转运煤炭、水泥、砂土等易产生扬尘污染物料的场、站，除遵守前款第二项至第四项、第六项、第七项的规定外，还应当采用密闭方式贮存物料，不能密闭的，设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
分项义务 · 「码头、矿山、填埋场、消纳场、砂石土加工场等企业事业单位和其他生产经营者，应当遵守下列规定：」
-/
def check_660c78b131a2_25 := review .obligation 8
theorem rule_660c78b131a2_25 (xs : List Item) :
    check_660c78b131a2_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_660c78b131a2_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_660c78b131a2_25 (List.replicate 8 .yes) = .clear := by decide
example : check_660c78b131a2_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_660c78b131a2_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文
第三十三条　从事产生有油烟的餐饮服务的生产经营户，应当遵守下列规定：
（一）安装与其生产经营规模相匹配的油烟净化设施，定期清洗，保证正常使用；
（二）记录油烟净化设施的运转和维护情况；
（三）通过专用烟道排放油烟，不得排入城市地下管道；
（四）油烟达标排放；
（五）法律、法规的其他规定。
分项义务 · 「从事产生有油烟的餐饮服务的生产经营户，应当遵守下列规定：」
-/
def check_660c78b131a2_33 := review .obligation 5
theorem rule_660c78b131a2_33 (xs : List Item) :
    check_660c78b131a2_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_660c78b131a2_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_660c78b131a2_33 (List.replicate 5 .yes) = .clear := by decide
example : check_660c78b131a2_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_660c78b131a2_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第十九条　经批准临时占用城市道路的单位和个人，应当遵守下列规定：
（一）将占道许可证悬挂在占道范围内的醒目处；
（二）按照批准的期限、范围和用途占用，不得转让、出租；
（三）建筑施工必须采取安全措施，文明施工，并且按照规定修筑临时围栏；
（四）占用期满及时清除占道物资，恢复城市道路原状，并且在48小时内通知市政设施管理部门验收。
分项义务 · 「经批准临时占用城市道路的单位和个人，应当遵守下列规定：」
-/
def check_4af20b95db40_19 := review .obligation 4
theorem rule_4af20b95db40_19 (xs : List Item) :
    check_4af20b95db40_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4af20b95db40_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4af20b95db40_19 (List.replicate 4 .yes) = .clear := by decide
example : check_4af20b95db40_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_4af20b95db40_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文
第二十三条　经批准挖掘城市道路的单位和个人，应当遵守下列规定：
（一）按照批准的位置、面积和期限挖掘；
（二）施工现场应当悬挂挖掘许可证，设置明显标志和安全防围设施，文明施工；
（三）横向挖掘城市道路铺设地下管线的，应当顶管施工；不能顶管施工的，应当按照路宽分半施工，保证车辆通行；
（四）涉及地下管线设备、测量标志、消防栓、架空杆线、排水管沟、人防工程、文物古迹以及其他地下、地上设施等，掘路单位和个人应当联系有关单位协同配合，妥为保护；
（五）不得回填混入垃圾的泥土及其他杂物，回填砂石料应当夯实，保证工程质量；
（六）施工完毕，及时清运施工作业弃置的物料和垃圾等，保持市容整洁，并在48小时内通知市政设施管理部门检查验收。
分项义务 · 「经批准挖掘城市道路的单位和个人，应当遵守下列规定：」
-/
def check_4af20b95db40_23 := review .obligation 6
theorem rule_4af20b95db40_23 (xs : List Item) :
    check_4af20b95db40_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4af20b95db40_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4af20b95db40_23 (List.replicate 6 .yes) = .clear := by decide
example : check_4af20b95db40_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_4af20b95db40_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文
第二条　本市行政区域内建设工程抗震管理工作，适用本办法。
前款所称建设工程，是指房屋建筑工程和市政及农村基础设施工程。
公路、水利设施等其他建设工程的抗震，按照有关规定执行。
地域和事项 · 「本市行政区域内建设工程抗震管理工作，适用本办法。」
-/
def domain_d8e6ea65a6e3_2 : Domain := ⟨"贵州省", "贵阳市", "建设工程抗震管理工作", false⟩
def check_d8e6ea65a6e3_2 := route domain_d8e6ea65a6e3_2
theorem rule_d8e6ea65a6e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d8e6ea65a6e3_2 p c fact other = .included ↔ territory domain_d8e6ea65a6e3_2 p c ∧
    fact domain_d8e6ea65a6e3_2.subject = .yes ∧ (domain_d8e6ea65a6e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d8e6ea65a6e3_2 p c fact other
example : check_d8e6ea65a6e3_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_d8e6ea65a6e3_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d8e6ea65a6e3_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文
第二十条　住房城乡建设主管部门在建设工程抗震管理工作中履行下列职责：
（一）开展建设工程抗震知识宣传、普及和培训；
（二）建立和实施建设工程抗震管理工作制度；
（三）建立建设工程抗震应急鉴定专家库和专家评审制度；
（四）对建设工程抗震有关法律法规、强制性标准的执行和专项规划、专篇的编制与实施情况进行督促检查；
（五）建立健全建设工程抗震设防档案信息管理制度。
分项义务 · 「住房城乡建设主管部门在建设工程抗震管理工作中履行下列职责：」
-/
def check_d8e6ea65a6e3_20 := review .obligation 5
theorem rule_d8e6ea65a6e3_20 (xs : List Item) :
    check_d8e6ea65a6e3_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d8e6ea65a6e3_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d8e6ea65a6e3_20 (List.replicate 5 .yes) = .clear := by decide
example : check_d8e6ea65a6e3_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_d8e6ea65a6e3_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文
第五条　市人民政府统一领导全市生态文明建设工作，履行下列职责：
（一）组织编制和实施生态文明城市建设规划；
（二）制定生态文明建设指标体系；
（三）制定资源有偿使用、生态产业扶持等政策措施；
（四）制定和实施生态文明建设目标责任体系、考核办法、奖惩机制；
（五）建立生态文明建设决策、协调、合作和激励机制；
（六）确定节能量、碳排放权、排污权、水权交易等试点与推广。
县、乡级人民政府领导本行政区域的生态文明建设工作。
分项义务 · 「市人民政府统一领导全市生态文明建设工作，履行下列职责：」
-/
def check_870b444ca203_5 := review .obligation 6
theorem rule_870b444ca203_5 (xs : List Item) :
    check_870b444ca203_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_870b444ca203_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_870b444ca203_5 (List.replicate 6 .yes) = .clear := by decide
example : check_870b444ca203_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_870b444ca203_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文
第二条　本规定适用于本市行政区域内志愿服务保障及其有关活动。
地域和事项 · 「本规定适用于本市行政区域内志愿服务保障及其有关活动。」
-/
def domain_ef55b5288561_2 : Domain := ⟨"贵州省", "贵阳市", "志愿服务保障及其有关活动", false⟩
def check_ef55b5288561_2 := route domain_ef55b5288561_2
theorem rule_ef55b5288561_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef55b5288561_2 p c fact other = .included ↔ territory domain_ef55b5288561_2 p c ∧
    fact domain_ef55b5288561_2.subject = .yes ∧ (domain_ef55b5288561_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef55b5288561_2 p c fact other
example : check_ef55b5288561_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_ef55b5288561_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef55b5288561_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文
第五条　接受捐献遗体和角膜的单位应当符合下列条件：
（一）有开展医学教学、科研能力的医学院校、医学科研单位及二级甲等以上医院；
（二）有相应的医学专业设施和必要的经费；
（三）有专门从事遗体处理、角膜移植等工作的专业技术人员和场地。
符合前款规定条件，经市卫生健康主管部门审核批准，发给《贵阳市接受捐献遗体和角膜资格证书》。
分项义务 · 「接受捐献遗体和角膜的单位应当符合下列条件：」
-/
def check_9ac3a00d9317_5 := review .obligation 3
theorem rule_9ac3a00d9317_5 (xs : List Item) :
    check_9ac3a00d9317_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9ac3a00d9317_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9ac3a00d9317_5 (List.replicate 3 .yes) = .clear := by decide
example : check_9ac3a00d9317_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_9ac3a00d9317_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文
第七条　登记应当载明下列事项：
（一）捐献内容；
（二）遗体或者角膜的接受单位；
（三）执行人姓名、住址、电话及通知接受单位接受遗体、角膜的方式；
（四）保密要求。
捐献人对所捐献的遗体、角膜明确接受单位的，登记机构应当按照捐献人的意愿办理；没有明确接受单位的，由登记机构负责联系接受单位。
分项义务 · 「登记应当载明下列事项：」
-/
def check_9ac3a00d9317_7 := review .obligation 4
theorem rule_9ac3a00d9317_7 (xs : List Item) :
    check_9ac3a00d9317_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ac3a00d9317_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ac3a00d9317_7 (List.replicate 4 .yes) = .clear := by decide
example : check_9ac3a00d9317_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ac3a00d9317_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文
第八条　全民健身设施管理维护责任主体应当遵守下列规定：
（一）建立全民健身设施安全管理服务制度；
（二）保障健身场地（所）通风照明、消防安全、应急疏散和卫生服务等功能配套完备；
（三）使用符合国家标准的设施，并定期检查、维护，保证设施安全完好和正常使用；
（四）公示服务项目、开放时间、收费标准、责任保险购买情况和联系方式等事项；
（五）在醒目位置标明设施的使用方法、注意事项和安全警示标志；
（六）向未成年人、老年人、残疾人开放的设施，应当根据未成年人、老年人、残疾人的生理和心理特点采取必要的安全防护措施；
（七）法律、法规的其他规定。
全民健身设施因维修等原因需要暂时停止开放的，应当至少提前7日公示停止开放的原因和时间，突发重大安全隐患等紧急情况不能开放的除外。
分项义务 · 「全民健身设施管理维护责任主体应当遵守下列规定：」
-/
def check_1ff56ce39906_8 := review .obligation 7
theorem rule_1ff56ce39906_8 (xs : List Item) :
    check_1ff56ce39906_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1ff56ce39906_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1ff56ce39906_8 (List.replicate 7 .yes) = .clear := by decide
example : check_1ff56ce39906_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_1ff56ce39906_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文
第十条　学校向社会开放体育设施可以采取自行管理,委托管理,与乡镇人民政府、街道办事处或者体育社会组织合作管理等方式管理体育设施，其管理维护责任主体除执行本规定第八条规定外，还应当履行下列职责：
（一）安装视频监控系统，并加强进出人员信息查验登记，配备专（兼）职安全管理人员；
（二）加大对开放体育设施所在区域的巡查力度，加强重点部位监控，及时处置意外突发事件；
（三）根据学校体育设施承载力，控制入校健身人员数量，并作好宣传解释工作。
分项义务 · 「学校向社会开放体育设施可以采取自行管理,委托管理,与乡镇人民政府、街道办事处或者体育社会组织合作管理等方式管理体育设施，其管理维护责任主体除执行本规定第八条规定外，还应当履行下列职责：」
-/
def check_1ff56ce39906_10 := review .obligation 3
theorem rule_1ff56ce39906_10 (xs : List Item) :
    check_1ff56ce39906_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1ff56ce39906_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1ff56ce39906_10 (List.replicate 3 .yes) = .clear := by decide
example : check_1ff56ce39906_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_1ff56ce39906_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文
第二条　本规定适用于本市行政区域内的文明城市建设推进工作。
前款所称文明城市建设推进工作，是指相关责任主体依据职责，按照全国文明城市建设标准和要求开展的城市建设以及相关的管理活动。
地域和事项 · 「本规定适用于本市行政区域内的文明城市建设推进工作。」
-/
def domain_25bb6aea62f4_2 : Domain := ⟨"贵州省", "贵阳市", "的文明城市建设推进工作", false⟩
def check_25bb6aea62f4_2 := route domain_25bb6aea62f4_2
theorem rule_25bb6aea62f4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_25bb6aea62f4_2 p c fact other = .included ↔ territory domain_25bb6aea62f4_2 p c ∧
    fact domain_25bb6aea62f4_2.subject = .yes ∧ (domain_25bb6aea62f4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_25bb6aea62f4_2 p c fact other
example : check_25bb6aea62f4_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_25bb6aea62f4_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_25bb6aea62f4_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文
第五条　县级以上精神文明建设指导工作机构履行下列职责：
（一）制订文明城市建设推进工作规划、计划和各类创建活动实施方案；
（二）建立和完善文明城市建设常态长效工作机制；
（三）建立联席会议制度，指导、协调、督促、考核文明城市建设推进工作；
（四）组织评定、表彰、宣传文明城市建设先进典型；
（五）督促有关单位和部门查处不文明行为；
（六）法律、法规和上级有关部门规定的其他职责。
分项义务 · 「县级以上精神文明建设指导工作机构履行下列职责：」
-/
def check_25bb6aea62f4_5 := review .obligation 6
theorem rule_25bb6aea62f4_5 (xs : List Item) :
    check_25bb6aea62f4_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_25bb6aea62f4_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_25bb6aea62f4_5 (List.replicate 6 .yes) = .clear := by decide
example : check_25bb6aea62f4_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_25bb6aea62f4_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文
第二条　政府投资项目应当遵循下列原则：
（一）科学民主、公开透明；
（二）注重经济、社会、环境效益；
（三）立足当前、兼顾发展；
（四）量入为出、综合平衡；
（五）集中资金、确保重点；
（六）概算控制预算、预算控制决算。
分项义务 · 「政府投资项目应当遵循下列原则：」
-/
def check_de214a59729b_2 := review .obligation 6
theorem rule_de214a59729b_2 (xs : List Item) :
    check_de214a59729b_2 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_de214a59729b_2 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_de214a59729b_2 (List.replicate 6 .yes) = .clear := by decide
example : check_de214a59729b_2 (List.replicate 6 .unknown) = .pending := by decide
example : check_de214a59729b_2 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文
第五条　政府投资项目立项应当具备下列条件：
（一）符合国民经济和社会发展规划、计划；
（二）符合城市总体规划、土地利用总体规划、生态城市建设规划以及相关行业规划；
（三）符合国家产业政策、环境保护标准。
政府投资新建、改建、扩建项目，不得进入一般性竞争领域。
分项义务 · 「政府投资项目立项应当具备下列条件：」
-/
def check_de214a59729b_5 := review .obligation 3
theorem rule_de214a59729b_5 (xs : List Item) :
    check_de214a59729b_5 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_de214a59729b_5 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_de214a59729b_5 (List.replicate 3 .yes) = .clear := by decide
example : check_de214a59729b_5 (List.replicate 3 .unknown) = .pending := by decide
example : check_de214a59729b_5 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文
第二条　本市行政区域内政府数据共享、开放行为及其相关管理活动，适用本条例。
本条例所称政府数据，是指市级、县级人民政府及其工作部门和派出机构、乡（镇）人民政府（以下简称行政机关）在依法履行职责过程中制作或者获取的，以一定形式记录、保存的各类数据资源。
本条例所称政府数据共享，是指行政机关因履行职责需要使用其他行政机关的政府数据或者为其他行政机关提供政府数据的行为。
本条例所称政府数据开放，是指行政机关面向公民、法人和其他组织提供政府数据的行为。
地域和事项 · 「本市行政区域内政府数据共享、开放行为及其相关管理活动，适用本条例。」
-/
def domain_d1a988b059d1_2 : Domain := ⟨"贵州省", "贵阳市", "政府数据共享、开放行为及其相关管理活动", false⟩
def check_d1a988b059d1_2 := route domain_d1a988b059d1_2
theorem rule_d1a988b059d1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d1a988b059d1_2 p c fact other = .included ↔ territory domain_d1a988b059d1_2 p c ∧
    fact domain_d1a988b059d1_2.subject = .yes ∧ (domain_d1a988b059d1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d1a988b059d1_2 p c fact other
example : check_d1a988b059d1_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_d1a988b059d1_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d1a988b059d1_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文
第二条　本条例适用于本市行政区域内促进数字经济发展的相关活动。
本条例所称数字经济，是指以数据资源为关键要素，以现代信息网络为主要载体，以信息通信技术融合应用、全要素数字化转型为重要推动力，促进公平与效率更加统一的新经济形态。
地域和事项 · 「本条例适用于本市行政区域内促进数字经济发展的相关活动。」
-/
def domain_db32acbd181b_2 : Domain := ⟨"贵州省", "贵阳市", "促进数字经济发展的相关活动", false⟩
def check_db32acbd181b_2 := route domain_db32acbd181b_2
theorem rule_db32acbd181b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_db32acbd181b_2 p c fact other = .included ↔ territory domain_db32acbd181b_2 p c ∧
    fact domain_db32acbd181b_2.subject = .yes ∧ (domain_db32acbd181b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_db32acbd181b_2 p c fact other
example : check_db32acbd181b_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_db32acbd181b_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_db32acbd181b_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文
第四条　市、县级档案管理部门主管本行政区域内的档案工作，履行下列职责：
（一）对档案工作统筹规划、组织协调和监督指导；
（二）监督、指导专业档案馆以及单位的档案管理，协调、指导同级国家机关现行文件收集和利用工作；
（三）开展档案法律、法规以及档案标准化的宣传普及和档案教育培训工作；
（四）支持、指导民营企业、个体工商户、科技示范户收集、保存、利用生产经营、科研开发等活动形成的档案；
（五）对从事档案业务咨询和技术服务的中介机构及人员进行业务监督和指导。
分项义务 · 「市、县级档案管理部门主管本行政区域内的档案工作，履行下列职责：」
-/
def check_aeb66d2ed47f_4 := review .obligation 5
theorem rule_aeb66d2ed47f_4 (xs : List Item) :
    check_aeb66d2ed47f_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aeb66d2ed47f_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aeb66d2ed47f_4 (List.replicate 5 .yes) = .clear := by decide
example : check_aeb66d2ed47f_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_aeb66d2ed47f_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文
第十五条　利用档案应当遵守下列规定：
（一）不得涂改、伪造、损毁、丢失；
（二）不得泄露保密内容；
（三）未经档案馆或者档案所有者同意，不得抄录、复制和公布；
（四）公布、利用涉及知识产权的档案，应当征得知识产权所有者的同意；
（五）利用档案编写的出版物或者其他资料，应当向档案馆提供样书或者副本；
（六）法律、法规的有关规定。
分项义务 · 「利用档案应当遵守下列规定：」
-/
def check_aeb66d2ed47f_15 := review .obligation 6
theorem rule_aeb66d2ed47f_15 (xs : List Item) :
    check_aeb66d2ed47f_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aeb66d2ed47f_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aeb66d2ed47f_15 (List.replicate 6 .yes) = .clear := by decide
example : check_aeb66d2ed47f_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_aeb66d2ed47f_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文
第二条　本市行政区域内新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理活动，适用本条例。
本条例所称民用建筑，是指居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等其他公共建筑。
本条例所称民用建筑节能，是指在民用建筑的建设、改造、使用过程中，按照有关法律、法规、技术标准的要求采取有效措施，降低建筑能源消耗，提高能源利用效率的活动。
地域和事项 · 「本市行政区域内新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理活动，适用本条例。」
-/
def domain_83ead596ad44_2 : Domain := ⟨"贵州省", "贵阳市", "新建民用建筑节能、既有民用建筑节能改造、民用建筑用能系统运行节能、可再生能源在民用建筑中的应用以及相关监督管理活动", false⟩
def check_83ead596ad44_2 := route domain_83ead596ad44_2
theorem rule_83ead596ad44_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83ead596ad44_2 p c fact other = .included ↔ territory domain_83ead596ad44_2 p c ∧
    fact domain_83ead596ad44_2.subject = .yes ∧ (domain_83ead596ad44_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83ead596ad44_2 p c fact other
example : check_83ead596ad44_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_83ead596ad44_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83ead596ad44_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文
第四条　县级以上人民政府在民用建筑节能工作中，应当履行下列职责：
（一）将民用建筑节能工作列入国民经济和社会发展规划、年度计划和年度目标考核；
（二）将民用建筑节能所需经费列入同级财政预算，安排专项资金保障和推进民用建筑节能工作的正常开展，定期对民用建筑节能专项资金的管理和使用情况进行监督检查；
（三）鼓励民用建筑节能的科学研究和技术开发，发挥科研机构、高等院校、企业、社会中介组织等在推进节能工作中的作用；
（四）建立绿色建筑发展机制，开展绿色建筑示范项目和绿色区域示范建设以及评价标识工作；
（五）鼓励和支持建筑节能服务市场的发展，健全民用建筑节能服务体系；
（六）对在民用建筑节能工作中作出显著成绩的单位和个人，给予表彰和奖励。
前款第二项规定的民用建筑节能专项资金的管理、使用办法，由市人民政府制定。
分项义务 · 「县级以上人民政府在民用建筑节能工作中，应当履行下列职责：」
-/
def check_83ead596ad44_4 := review .obligation 6
theorem rule_83ead596ad44_4 (xs : List Item) :
    check_83ead596ad44_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_83ead596ad44_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_83ead596ad44_4 (List.replicate 6 .yes) = .clear := by decide
example : check_83ead596ad44_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_83ead596ad44_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文
第十条　水库管理单位应当履行下列职责：
（一）建立健全水库有关管理制度；
（二）编制水库运行计划，落实管护责任制，确保水库安全和正常运行；
（三）编制度汛方案，执行调度运用计划和防汛抗洪命令，实行汛期全日值班制度；
（四）及时向水行政主管部门报告雨情、水情、工程安全状况；
（五）防治库区水土流失、做好环境绿化工作；
（六）制止毁损水库工程设施和危及工程安全的行为。
分项义务 · 「水库管理单位应当履行下列职责：」
-/
def check_b13b2f2ff1ec_10 := review .obligation 6
theorem rule_b13b2f2ff1ec_10 (xs : List Item) :
    check_b13b2f2ff1ec_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b13b2f2ff1ec_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b13b2f2ff1ec_10 (List.replicate 6 .yes) = .clear := by decide
example : check_b13b2f2ff1ec_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_b13b2f2ff1ec_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第七条　消防救援机构应当履行下列职责：
（一）贯彻执行消防技术标准和管理规定；
（二）参与编制、实施消防规划；
（三）依法实施公众聚集场所投入使用、营业前的消防安全检查；
（四）依法实施消防监督检查，督促整改火灾隐患，及时报告、通报重大火灾隐患情况；
（五）依法确定消防安全重点单位；
（六）组织、指导消防安全宣传和培训；
（七）督促、指导消防队伍建设，开展业务训练和灭火演练；
（八）负责消防技术服务机构和消防产品使用环节的监督检查；
（九）承担火灾扑救工作，调查火灾原因，统计火灾损失；
（十）按照规定承担重大灾害事故和其他以抢救人员生命为主的应急救援工作；
（十一）推进消防科学技术研究，推广消防科学技术研究成果。
分项义务 · 「消防救援机构应当履行下列职责：」
-/
def check_cf892b4be120_7 := review .obligation 11
theorem rule_cf892b4be120_7 (xs : List Item) :
    check_cf892b4be120_7 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_cf892b4be120_7 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_cf892b4be120_7 (List.replicate 11 .yes) = .clear := by decide
example : check_cf892b4be120_7 (List.replicate 11 .unknown) = .pending := by decide
example : check_cf892b4be120_7 (List.replicate 10 .no) = .wrongCount := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第九条　公安派出所应当履行下列职责：
（一）落实上级人民政府以及公安机关部署的消防宣传教育工作任务；
（二）督促、指导村（居）民委员会、辖区单位、个体工商户和物业服务企业，建立健全消防安全制度，指导志愿消防队伍建设；
（三）按照规定职责实施消防监督检查，建立消防工作台帐；
（四）开展群众性消防安全宣传教育工作，普及消防安全常识；
（五）组织扑救初起火灾，维护火场现场秩序，保护火灾现场，控制火灾肇事嫌疑人，协助调查火灾事故；
（六）依法接受处理消防违法行为和火灾隐患的举报、投诉。
分项义务 · 「公安派出所应当履行下列职责：」
-/
def check_cf892b4be120_9 := review .obligation 6
theorem rule_cf892b4be120_9 (xs : List Item) :
    check_cf892b4be120_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cf892b4be120_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cf892b4be120_9 (List.replicate 6 .yes) = .clear := by decide
example : check_cf892b4be120_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_cf892b4be120_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第十条　乡（镇）人民政府应当履行下列职责：
（一）建立消防工作责任制，配备消防工作人员，落实消防安全措施；
（二）协助消防救援机构和有关主管部门实施消防安全监督管理；
（三）指导村（居）民委员会制定防火安全公约，指导、支持开展群众性消防安全活动；
（四）根据需要建立专职消防队或者志愿消防队，配置相应的消防装备和器材；
（五）督促辖区单位、个体工商户和物业服务企业落实消防安全责任，组织、指导未实行物业管理的建筑物业主和使用人落实消防安全责任；
（六）协助处理火灾事故以及善后工作。
分项义务 · 「乡（镇）人民政府应当履行下列职责：」
-/
def check_cf892b4be120_10 := review .obligation 6
theorem rule_cf892b4be120_10 (xs : List Item) :
    check_cf892b4be120_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cf892b4be120_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cf892b4be120_10 (List.replicate 6 .yes) = .clear := by decide
example : check_cf892b4be120_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_cf892b4be120_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第十一条　街道办事处应当履行下列职责：
（一）建立消防工作责任制和志愿消防队，配备专(兼)职消防工作人员，开展消防法律、法规宣传；
（二）协助消防救援机构、派出所实施消防安全监督管理和开展消防培训；
（三）配合消防救援机构、派出所指导村（居）民委员会制定防火安全公约，支持开展群众性消防安全活动；
（四）配合消防救援机构、派出所督促辖区单位、个体工商户和物业服务企业落实消防安全责任，组织、指导未实行物业管理的建筑物业主和使用人落实消防安全责任。
分项义务 · 「街道办事处应当履行下列职责：」
-/
def check_cf892b4be120_11 := review .obligation 4
theorem rule_cf892b4be120_11 (xs : List Item) :
    check_cf892b4be120_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cf892b4be120_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cf892b4be120_11 (List.replicate 4 .yes) = .clear := by decide
example : check_cf892b4be120_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_cf892b4be120_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第十四条　建设工程施工现场的消防安全管理由施工单位负责，施工单位应当履行下列责任：
（一）建立施工现场消防安全责任制度，明确消防安全负责人；
（二）对施工人员进行消防安全教育培训；
（三）施工现场总平面布局、建筑防火、临时消防设施、防火管理符合消防技术标准；
（四）保持消防通道、水源、器材、安全标志等消防设施完好有效。
分项义务 · 「建设工程施工现场的消防安全管理由施工单位负责，施工单位应当履行下列责任：」
-/
def check_cf892b4be120_14 := review .obligation 4
theorem rule_cf892b4be120_14 (xs : List Item) :
    check_cf892b4be120_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cf892b4be120_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cf892b4be120_14 (List.replicate 4 .yes) = .clear := by decide
example : check_cf892b4be120_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_cf892b4be120_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文
第十五条　有固定生产经营场所并且具有一定规模的个体工商户，应当履行下列责任：
（一）制定消防安全制度、消防安全操作规程，落实消防安全责任制；
（二）组织防火检查，及时消除火灾隐患；
（三）按照国家标准、行业标准配置消防设施，设置消防安全标志，并且保持其完好有效；
（四）保证生产经营场所内的疏散通道、安全出口、消防车通道畅通。
分项义务 · 「有固定生产经营场所并且具有一定规模的个体工商户，应当履行下列责任：」
-/
def check_cf892b4be120_15 := review .obligation 4
theorem rule_cf892b4be120_15 (xs : List Item) :
    check_cf892b4be120_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cf892b4be120_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cf892b4be120_15 (List.replicate 4 .yes) = .clear := by decide
example : check_cf892b4be120_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_cf892b4be120_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文
第二条　本市行政区域内湿地公园的规划、建设、保护和管理，适用本规定。
本规定所称湿地公园，是指以有效保护和合理利用湿地为目的，以天然或者人工形成的湖泊、河流、库塘、沼泽地等生态资源为依托，经过批准进行适度建设，形成的可供开展游览休闲、宣传教育、科研、监测等活动的特定区域。
地域和事项 · 「本市行政区域内湿地公园的规划、建设、保护和管理，适用本规定。」
-/
def domain_c73f9a51d1e1_2 : Domain := ⟨"贵州省", "贵阳市", "湿地公园的规划、建设、保护和管理", false⟩
def check_c73f9a51d1e1_2 := route domain_c73f9a51d1e1_2
theorem rule_c73f9a51d1e1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c73f9a51d1e1_2 p c fact other = .included ↔ territory domain_c73f9a51d1e1_2 p c ∧
    fact domain_c73f9a51d1e1_2.subject = .yes ∧ (domain_c73f9a51d1e1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c73f9a51d1e1_2 p c fact other
example : check_c73f9a51d1e1_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_c73f9a51d1e1_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c73f9a51d1e1_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文
第十三条　湿地公园管理机构应当履行下列职责：
（一）宣传和贯彻有关湿地资源保护和管理的法律、法规；
（二）协同编制和实施总体规划，组织实施详细规划；
（三）建立保护和管理制度，明确和落实管理责任；
（四）管理、维护和完善公园配套设施；
（五）维护公园公共秩序，制定和实施安全应急预案；
（六）标定、设立界桩、界碑；
（七）设置游客须知、示意图、指示牌，公布收费项目、标准、依据和服务监督电话；
（八）配备、培训导游、解说和技术人员等。
分项义务 · 「湿地公园管理机构应当履行下列职责：」
-/
def check_c73f9a51d1e1_13 := review .obligation 8
theorem rule_c73f9a51d1e1_13 (xs : List Item) :
    check_c73f9a51d1e1_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c73f9a51d1e1_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c73f9a51d1e1_13 (List.replicate 8 .yes) = .clear := by decide
example : check_c73f9a51d1e1_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_c73f9a51d1e1_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第二条　本市行政区域内烟花爆竹生产、运输、销售、储存和燃放的安全管理，适用本办法。
地域和事项 · 「本市行政区域内烟花爆竹生产、运输、销售、储存和燃放的安全管理，适用本办法。」
-/
def domain_a840bd639631_2 : Domain := ⟨"贵州省", "贵阳市", "烟花爆竹生产、运输、销售、储存和燃放的安全管理", false⟩
def check_a840bd639631_2 := route domain_a840bd639631_2
theorem rule_a840bd639631_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a840bd639631_2 p c fact other = .included ↔ territory domain_a840bd639631_2 p c ∧
    fact domain_a840bd639631_2.subject = .yes ∧ (domain_a840bd639631_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a840bd639631_2 p c fact other
example : check_a840bd639631_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_a840bd639631_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a840bd639631_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第十条　燃放烟花爆竹，应当遵守下列规定：
（一）燃放符合规定品种、规格的烟花爆竹；
（二）不得在城市居民楼道内燃放或者从阳台、窗户向外抛掷烟花爆竹；
（三）不得向烟花爆竹零售点、人群、车辆、建筑物、构筑物、树木、河道、公共绿化地抛掷烟花爆竹；
（四）不得妨碍行人、车辆安全通行；
（五）不得采用其他危害国家、集体和他人人身、财产安全的方式燃放烟花爆竹。
未成年人燃放烟花爆竹，应当有监护人或者其他成年人陪同。
分项义务 · 「燃放烟花爆竹，应当遵守下列规定：」
-/
def check_a840bd639631_10 := review .obligation 5
theorem rule_a840bd639631_10 (xs : List Item) :
    check_a840bd639631_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a840bd639631_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a840bd639631_10 (List.replicate 5 .yes) = .clear := by decide
example : check_a840bd639631_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_a840bd639631_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第十五条　申请从事烟花爆竹批发，除符合国务院《烟花爆竹安全管理条例》的规定外，还应当遵守下列规定：
（一）有符合安全要求的储存烟花爆竹的专用仓库；
（二）有符合安全要求的烟花爆竹配送专用车辆；
（三）主要负责人、分管负责人、安全管理人员和仓库保管员、守护员应当取得应急主管部门核发的培训、考核合格证明；
（四）有完善的岗位责任制度、购销管理制度、配送制度、保管制度和岗位安全操作规程。
申请从事烟花爆竹零售应当具备的条件，按照国务院《烟花爆竹安全管理条例》的规定执行。
分项义务 · 「申请从事烟花爆竹批发，除符合国务院《烟花爆竹安全管理条例》的规定外，还应当遵守下列规定：」
-/
def check_a840bd639631_15 := review .obligation 4
theorem rule_a840bd639631_15 (xs : List Item) :
    check_a840bd639631_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a840bd639631_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a840bd639631_15 (List.replicate 4 .yes) = .clear := by decide
example : check_a840bd639631_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_a840bd639631_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文
第十六条　从事烟花爆竹经营活动，应当遵守下列规定：
（一）经应急主管部门许可；
（二）批发企业应当向经许可生产烟花爆竹的企业采购烟花
爆竹，零售网点应当向经许可经营烟花爆竹的批发企业采购烟花爆竹；
（三）采购、销售符合国家标准和本市规定品种、规格的烟花爆竹；
（四）零售点日常储存量应当符合有关安全管理规定；
（五）批发企业统一配送零售网点所销售的烟花爆竹；
（六）在销售场所明显位置悬挂销售许可证原件；
（七）烟花爆竹批发场所不得储存烟花爆竹实物，所陈设的样品应当为无药样品；
（八）批发企业的烟花爆竹储存仓库应当设在本市限制燃放烟花爆竹区域以外，周边安全距离符合国家相关标准、规范的要求。
分项义务 · 「从事烟花爆竹经营活动，应当遵守下列规定：」
-/
def check_a840bd639631_16 := review .obligation 8
theorem rule_a840bd639631_16 (xs : List Item) :
    check_a840bd639631_16 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a840bd639631_16 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a840bd639631_16 (List.replicate 8 .yes) = .clear := by decide
example : check_a840bd639631_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_a840bd639631_16 (List.replicate 7 .no) = .wrongCount := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文
第二条　本市行政区域内燃气的规划、工程建设、设施保护、生产、经营、使用和燃气器具的安装、维修以及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内燃气的规划、工程建设、设施保护、生产、经营、使用和燃气器具的安装、维修以及相关管理活动，适用本条例。」
-/
def domain_2daf069caf0e_2 : Domain := ⟨"贵州省", "贵阳市", "燃气的规划、工程建设、设施保护、生产、经营、使用和燃气器具的安装、维修以及相关管理活动", false⟩
def check_2daf069caf0e_2 := route domain_2daf069caf0e_2
theorem rule_2daf069caf0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2daf069caf0e_2 p c fact other = .included ↔ territory domain_2daf069caf0e_2 p c ∧
    fact domain_2daf069caf0e_2.subject = .yes ∧ (domain_2daf069caf0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2daf069caf0e_2 p c fact other
example : check_2daf069caf0e_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_2daf069caf0e_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2daf069caf0e_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文
第二条　本市行政区域内的社区建设和治理，服务和管理，适用本条例。
本条例所称社区，是指居住在一定区域的人群所组成，并且由经批准设立的组织机构提供公共服务和管理的社会生活共同体。
地域和事项 · 「本市行政区域内的社区建设和治理，服务和管理，适用本条例。」
-/
def domain_9eca3a134421_2 : Domain := ⟨"贵州省", "贵阳市", "的社区建设和治理，服务和管理", false⟩
def check_9eca3a134421_2 := route domain_9eca3a134421_2
theorem rule_9eca3a134421_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9eca3a134421_2 p c fact other = .included ↔ territory domain_9eca3a134421_2 p c ∧
    fact domain_9eca3a134421_2.subject = .yes ∧ (domain_9eca3a134421_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9eca3a134421_2 p c fact other
example : check_9eca3a134421_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_9eca3a134421_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9eca3a134421_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文
第十四条　除本条例第十一条、第十二条和第十三条规定外，社区服务管理机构还应当履行下列职责：
（一）宣传、贯彻、执行法律、法规和政策；
（二）为社区居民提供与其生活密切相关的政务、生活和文化等方面的公共服务，组织开展多种形式的便民、利民服务；
（三）指导社区内居（村）民委员会依法开展自治活动，组织社区居民、驻社区单位和社会组织共同参与社区建设和治理。
区（市、县）人民政府应当依照本条例规定制定社区服务管理指导目录，明确公共服务和社会管理的具体内容，并且报市人民政府备案。
凡本条例未明确规定和未列入社区服务管理指导目录，需要新增进入社区开展的工作事项，应当经区（市、县）人民政府审查批准。
分项义务 · 「除本条例第十一条、第十二条和第十三条规定外，社区服务管理机构还应当履行下列职责：」
-/
def check_9eca3a134421_14 := review .obligation 3
theorem rule_9eca3a134421_14 (xs : List Item) :
    check_9eca3a134421_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9eca3a134421_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9eca3a134421_14 (List.replicate 3 .yes) = .clear := by decide
example : check_9eca3a134421_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_9eca3a134421_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第二条　本市行政区域内的社区戒毒、社区康复（以下简称社区戒毒康复）工作以及有关服务管理活动，适用本条例。
本条例所称社区戒毒，是指乡（镇）人民政府、街道办事处根据公安机关的决定，对尚未构成强制隔离戒毒条件的吸毒成瘾人员依法采取的戒毒措施。
本条例所称社区康复，是指乡（镇）人民政府、街道办事处根据公安机关的决定，对被解除强制隔离戒毒人员依法采取的戒毒康复措施。
地域和事项 · 「本市行政区域内的社区戒毒、社区康复（以下简称社区戒毒康复）工作以及有关服务管理活动，适用本条例。」
-/
def domain_454554ce01c4_2 : Domain := ⟨"贵州省", "贵阳市", "的社区戒毒、社区康复（以下简称社区戒毒康复）工作以及有关服务管理活动", false⟩
def check_454554ce01c4_2 := route domain_454554ce01c4_2
theorem rule_454554ce01c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_454554ce01c4_2 p c fact other = .included ↔ territory domain_454554ce01c4_2 p c ∧
    fact domain_454554ce01c4_2.subject = .yes ∧ (domain_454554ce01c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_454554ce01c4_2 p c fact other
example : check_454554ce01c4_2 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_454554ce01c4_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_454554ce01c4_2 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第八条　禁毒委员会在社区戒毒康复工作中应当履行下列职责：
（一）制定工作规划、年度计划和相关政策措施；
（二）建立、实施无缝衔接工作机制；
（三）制定工作目标绩效考核和责任追究办法；
（四）检查、督促和指导有关工作任务完成情况，组织开展工作目标绩效考核；
（五）研究、解决重大问题，公布有关信息；
（六）定期听取有关工作情况汇报。
分项义务 · 「禁毒委员会在社区戒毒康复工作中应当履行下列职责：」
-/
def check_454554ce01c4_8 := review .obligation 6
theorem rule_454554ce01c4_8 (xs : List Item) :
    check_454554ce01c4_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_454554ce01c4_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_454554ce01c4_8 (List.replicate 6 .yes) = .clear := by decide
example : check_454554ce01c4_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_454554ce01c4_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第九条　公安机关在社区戒毒康复工作中应当履行下列职责：
（一）依法责令社区戒毒康复，告知应当遵守的有关规定；
（二）对社区戒毒康复人员进行登记、管控和吸毒检测；
（三）配合相关部门监督管理本辖区的戒毒医疗机构、戒毒药物维持治疗机构和社会力量依法开办的公益性戒毒康复场所；
（四）对在医疗机构设置的收治病残吸毒人员的专门区域进行安全管理；
（五）指导、支持、参与社区戒毒康复工作。
公安派出所应当与本辖区的乡（镇）人民政府、街道办事处建立联动工作机制，加强对社区戒毒康复人员的管控衔接。
分项义务 · 「公安机关在社区戒毒康复工作中应当履行下列职责：」
-/
def check_454554ce01c4_9 := review .obligation 5
theorem rule_454554ce01c4_9 (xs : List Item) :
    check_454554ce01c4_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_454554ce01c4_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_454554ce01c4_9 (List.replicate 5 .yes) = .clear := by decide
example : check_454554ce01c4_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_454554ce01c4_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第十条　司法主管部门在社区戒毒康复工作中应当履行下列职责：
（一）组织开展法制宣传教育；
（二）为符合条件的社区戒毒康复人员提供法律援助；
（三）指导社区戒毒康复人员的行为矫正等工作；
（四）指导戒毒医疗机构、社会力量依法开办的公益性戒毒康复场所规范运行。
分项义务 · 「司法主管部门在社区戒毒康复工作中应当履行下列职责：」
-/
def check_454554ce01c4_10 := review .obligation 4
theorem rule_454554ce01c4_10 (xs : List Item) :
    check_454554ce01c4_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_454554ce01c4_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_454554ce01c4_10 (List.replicate 4 .yes) = .clear := by decide
example : check_454554ce01c4_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_454554ce01c4_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第十一条　民政主管部门在社区戒毒康复工作中应当履行下列职责：
（一）指导社会化戒毒康复站的建设及其规范运行；
（二）按照规定将符合条件的社区戒毒康复人员及其家庭成员纳入最低生活保障、特困人员供养或者临时救助范围；
（三）引导、支持社会服务机构为社区戒毒康复人员提供专业服务。
分项义务 · 「民政主管部门在社区戒毒康复工作中应当履行下列职责：」
-/
def check_454554ce01c4_11 := review .obligation 3
theorem rule_454554ce01c4_11 (xs : List Item) :
    check_454554ce01c4_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_454554ce01c4_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_454554ce01c4_11 (List.replicate 3 .yes) = .clear := by decide
example : check_454554ce01c4_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_454554ce01c4_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第十二条　人力资源社会保障主管部门在社区戒毒康复工作中应当履行下列职责：
（一）落实对社区戒毒康复人员的就业支持和创业扶持政策；
（二）组织开展对社区戒毒康复人员的职业技能培训与鉴定等工作；
（三）按照规定为社区戒毒康复人员提供社会保险服务，对符合条件的人员提供社会保险补贴。
分项义务 · 「人力资源社会保障主管部门在社区戒毒康复工作中应当履行下列职责：」
-/
def check_454554ce01c4_12 := review .obligation 3
theorem rule_454554ce01c4_12 (xs : List Item) :
    check_454554ce01c4_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_454554ce01c4_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_454554ce01c4_12 (List.replicate 3 .yes) = .clear := by decide
example : check_454554ce01c4_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_454554ce01c4_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文
第十三条　卫生健康主管部门在社区戒毒康复工作中应当履行下列职责：
（一）会同有关部门编制戒毒医疗机构、戒毒药物维持治疗机构及其延伸服药点设置规划；
（二）组织实施和监督管理戒毒药物维持治疗工作；
（三）组织协调医疗机构设置专门区域收治病残吸毒人员；
（四）组织协调医疗机构在符合条件的戒毒康复场所设立分支机构为戒毒康复人员提供医疗服务。
分项义务 · 「卫生健康主管部门在社区戒毒康复工作中应当履行下列职责：」
-/
def check_454554ce01c4_13 := review .obligation 4
theorem rule_454554ce01c4_13 (xs : List Item) :
    check_454554ce01c4_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_454554ce01c4_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_454554ce01c4_13 (List.replicate 4 .yes) = .clear := by decide
example : check_454554ce01c4_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_454554ce01c4_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文
第三条　本市行政区域内的国家机关、社会团体、企业事业单位以及其他组织和个人开展科普活动，适用本条例。
地域和事项 · 「本市行政区域内的国家机关、社会团体、企业事业单位以及其他组织和个人开展科普活动，适用本条例。」
-/
def domain_c61c8de13d92_3 : Domain := ⟨"贵州省", "贵阳市", "的国家机关、社会团体、企业事业单位以及其他组织和个人开展科普活动", false⟩
def check_c61c8de13d92_3 := route domain_c61c8de13d92_3
theorem rule_c61c8de13d92_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c61c8de13d92_3 p c fact other = .included ↔ territory domain_c61c8de13d92_3 p c ∧
    fact domain_c61c8de13d92_3.subject = .yes ∧ (domain_c61c8de13d92_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_c61c8de13d92_3 p c fact other
example : check_c61c8de13d92_3 "贵州省" "贵阳市" (fun _ => .yes) .no = .included := by decide
example : check_c61c8de13d92_3 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c61c8de13d92_3 "贵州省" "贵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
