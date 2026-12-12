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

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文
第二条　本市行政区域内新时代“两个健康”先行区建设促进工作，适用本条例。
本条例所称“两个健康”，是指非公有制经济健康发展和非公有制经济人士健康成长。
地域和事项 · 「本市行政区域内新时代“两个健康”先行区建设促进工作，适用本条例。」
-/
def domain_9fe79acee7f5_2 : Domain := ⟨"浙江省", "温州市", "新时代“两个健康”先行区建设促进工作", false⟩
def check_9fe79acee7f5_2 := route domain_9fe79acee7f5_2
theorem rule_9fe79acee7f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9fe79acee7f5_2 p c fact other = .included ↔ territory domain_9fe79acee7f5_2 p c ∧
    fact domain_9fe79acee7f5_2.subject = .yes ∧ (domain_9fe79acee7f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9fe79acee7f5_2 p c fact other
example : check_9fe79acee7f5_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_9fe79acee7f5_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9fe79acee7f5_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文
第二条　本规定适用于本市行政区域内企业商业秘密保护活动。
本规定所称商业秘密，依照《中华人民共和国反不正当竞争法》《浙江省反不正当竞争条例》的规定确定。
地域和事项 · 「本规定适用于本市行政区域内企业商业秘密保护活动。」
-/
def domain_6d815f93018e_2 : Domain := ⟨"浙江省", "温州市", "企业商业秘密保护活动", false⟩
def check_6d815f93018e_2 := route domain_6d815f93018e_2
theorem rule_6d815f93018e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d815f93018e_2 p c fact other = .included ↔ territory domain_6d815f93018e_2 p c ∧
    fact domain_6d815f93018e_2.subject = .yes ∧ (domain_6d815f93018e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d815f93018e_2 p c fact other
example : check_6d815f93018e_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_6d815f93018e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d815f93018e_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文
第二条　本市行政区域内儿童友好城市建设促进工作，适用本条例。
本条例所称儿童友好城市建设，是指通过完善儿童政策体系，优化儿童公共服务，加强儿童权利保障，拓展儿童成长空间，改善儿童发展环境，为儿童成长发展提供适宜的条件、环境和服务，切实保障其生存权、发展权、受保护权、参与权等权利的城市建设相关活动。
地域和事项 · 「本市行政区域内儿童友好城市建设促进工作，适用本条例。」
-/
def domain_004aaa24975e_2 : Domain := ⟨"浙江省", "温州市", "儿童友好城市建设促进工作", false⟩
def check_004aaa24975e_2 := route domain_004aaa24975e_2
theorem rule_004aaa24975e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_004aaa24975e_2 p c fact other = .included ↔ territory domain_004aaa24975e_2 p c ∧
    fact domain_004aaa24975e_2.subject = .yes ∧ (domain_004aaa24975e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_004aaa24975e_2 p c fact other
example : check_004aaa24975e_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_004aaa24975e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_004aaa24975e_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文
第十条　市人民代表大会及其常务委员会制定地方性法规，市、县（市、区）人民代表大会及其常务委员会作出决议、决定，市人民政府制定规章，市、县（市、区）人民政府及其有关部门制定规范性文件、作出重大行政决策以及开展重大项目建设，涉及儿童权益的，应当开展儿童影响评价。
儿童影响评价应当包括下列内容：
（一）是否符合法律、法规等规定中涉及儿童权益保护的内容；
（二）是否符合国家、省以及本市有关儿童发展确定的指导思想、基本原则、主要目标和策略措施要求；
（三）是否充分考虑儿童与成人的现实差异、儿童特殊利益，落实儿童特殊、优先保护要求；
（四）是否对儿童权益产生不利影响。
开展儿童影响评价，起草或者实施单位应当综合开展自查、公开征求意见、专家论证、实施后评估等方式，有效避免、纠正对儿童权益产生不利影响的内容。
分项义务 · 「儿童影响评价应当包括下列内容：」
-/
def check_004aaa24975e_10 := review .obligation 4
theorem rule_004aaa24975e_10 (xs : List Item) :
    check_004aaa24975e_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_004aaa24975e_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_004aaa24975e_10 (List.replicate 4 .yes) = .clear := by decide
example : check_004aaa24975e_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_004aaa24975e_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文
第二条　本市行政区域内全民健身设施的规划、建设、开放、管理和全民健身活动的开展以及服务、保障，适用本条例。
地域和事项 · 「本市行政区域内全民健身设施的规划、建设、开放、管理和全民健身活动的开展以及服务、保障，适用本条例。」
-/
def domain_3a8e44e9d056_2 : Domain := ⟨"浙江省", "温州市", "全民健身设施的规划、建设、开放、管理和全民健身活动的开展以及服务、保障", false⟩
def check_3a8e44e9d056_2 := route domain_3a8e44e9d056_2
theorem rule_3a8e44e9d056_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a8e44e9d056_2 p c fact other = .included ↔ territory domain_3a8e44e9d056_2 p c ∧
    fact domain_3a8e44e9d056_2.subject = .yes ∧ (domain_3a8e44e9d056_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a8e44e9d056_2 p c fact other
example : check_3a8e44e9d056_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_3a8e44e9d056_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a8e44e9d056_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文
第二条　本条例适用于本市行政区域内全民阅读促进工作。
地域和事项 · 「本条例适用于本市行政区域内全民阅读促进工作。」
-/
def domain_880459fb8959_2 : Domain := ⟨"浙江省", "温州市", "全民阅读促进工作", false⟩
def check_880459fb8959_2 := route domain_880459fb8959_2
theorem rule_880459fb8959_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_880459fb8959_2 p c fact other = .included ↔ territory domain_880459fb8959_2 p c ∧
    fact domain_880459fb8959_2.subject = .yes ∧ (domain_880459fb8959_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_880459fb8959_2 p c fact other
example : check_880459fb8959_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_880459fb8959_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_880459fb8959_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第六条　城市管理行政主管部门是养犬管理主管部门，履行下列职责：
（一）建立、运行和维护养犬管理服务信息系统；
（二）收容、留检、救助、处置犬只；
（三）法律、法规规定的其他职责。
分项义务 · 「城市管理行政主管部门是养犬管理主管部门，履行下列职责：」
-/
def check_997e8192ec38_6 := review .obligation 3
theorem rule_997e8192ec38_6 (xs : List Item) :
    check_997e8192ec38_6 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_997e8192ec38_6 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_997e8192ec38_6 (List.replicate 3 .yes) = .clear := by decide
example : check_997e8192ec38_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_997e8192ec38_6 (List.replicate 2 .no) = .wrongCount := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第七条　公安机关履行下列职责：
（一）办理养犬登记；
（二）捕捉无主犬；
（三）捕杀狂犬、疑似狂犬；
（四）法律、法规规定的其他职责。
前款第一项、第二项规定的职责，可以委托给城市管理行政主管部门实施，并予以公告。
分项义务 · 「公安机关履行下列职责：」
-/
def check_997e8192ec38_7 := review .obligation 4
theorem rule_997e8192ec38_7 (xs : List Item) :
    check_997e8192ec38_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_997e8192ec38_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_997e8192ec38_7 (List.replicate 4 .yes) = .clear := by decide
example : check_997e8192ec38_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_997e8192ec38_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第十六条　限养区内个人养犬的，养犬人应当具有完全民事行为能力，有固定居所且独户居住，每一户籍限养一只犬只，不得饲养烈性犬、大型犬。
限养区内个人申请养犬登记时应当提供下列材料：
（一）个人身份证明和户口簿；
（二）房产证明或者房屋租赁合同；
（三）犬只狂犬病免疫证明。
限养区内个人因导盲、导听、扶助等助残需要的，可以饲养必要数量的犬只，可以饲养大型犬，在登记时应当提供养犬人残疾人证和犬只相关专业训练证明。
分项义务 · 「限养区内个人申请养犬登记时应当提供下列材料：」
-/
def check_997e8192ec38_16 := review .obligation 3
theorem rule_997e8192ec38_16 (xs : List Item) :
    check_997e8192ec38_16 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_997e8192ec38_16 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_997e8192ec38_16 (List.replicate 3 .yes) = .clear := by decide
example : check_997e8192ec38_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_997e8192ec38_16 (List.replicate 2 .no) = .wrongCount := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第十七条　限养区内单位不得饲养犬只，确因工作或护卫需要必须养犬的，应当配备犬笼、犬舍、围墙等封闭安全防护设施，树立明显的养犬标志，安排专人饲养和管理犬只，并进行登记。
限养区内单位申请养犬登记时应当提供下列材料：
（一）统一社会信用代码；
（二）养犬必要性用途说明；
（三）养犬安全管理制度；
（四）犬只专门管理人身份证明；
（五）饲养犬只专门场所和设施的证明；
（六）犬只狂犬病免疫证明。
分项义务 · 「限养区内单位申请养犬登记时应当提供下列材料：」
-/
def check_997e8192ec38_17 := review .obligation 6
theorem rule_997e8192ec38_17 (xs : List Item) :
    check_997e8192ec38_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_997e8192ec38_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_997e8192ec38_17 (List.replicate 6 .yes) = .clear := by decide
example : check_997e8192ec38_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_997e8192ec38_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第十九条　养犬人应当依法养犬、文明养犬，不得损害社会公共利益和他人合法权益。养犬人应当遵守下列规定：
（一）即时有效制止犬只干扰、恐吓、伤害他人的行为；
（二）即时清除犬只在公共场所的便溺物；
（三）携犬进入公共楼道、电梯以及其他人员密集场所，应当采取为犬只戴嘴套、怀抱、收紧牵引带、装入犬笼或犬袋等安全措施；
（四）携带犬只乘坐小型出租汽车的，须征得驾驶员以及同乘人员同意；
（五）禁止在公共楼道、楼顶、绿地、地下室等公共区域饲养犬只；
（六）禁止遗弃、虐待或者虐杀犬只。
鼓励养犬人为犬只实施绝育措施。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_997e8192ec38_19 := review .obligation 6
theorem rule_997e8192ec38_19 (xs : List Item) :
    check_997e8192ec38_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_997e8192ec38_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_997e8192ec38_19 (List.replicate 6 .yes) = .clear := by decide
example : check_997e8192ec38_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_997e8192ec38_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第二十条　限养区内，养犬人携犬外出时应当遵守下列规定：
（一）由完全民事行为能力人携带；
（二）在犬只颈部佩戴犬牌；
（三）遛犬时使用两米以下的牵引带牵领犬只；
（四）遇人主动避让。
分项义务 · 「限养区内，养犬人携犬外出时应当遵守下列规定：」
-/
def check_997e8192ec38_20 := review .obligation 4
theorem rule_997e8192ec38_20 (xs : List Item) :
    check_997e8192ec38_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_997e8192ec38_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_997e8192ec38_20 (List.replicate 4 .yes) = .clear := by decide
example : check_997e8192ec38_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_997e8192ec38_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第二十八条　从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动的，应当遵守下列规定：
（一）场所配备冲洗、消毒和污水、污物无害化处理等设施；
（二）按照规定对犬只进行免疫、健康检查；
（三）采取有效措施防止犬只扰乱公共秩序、影响他人生产生活、破坏环境卫生；
（四）除免疫、销售、诊疗、美容、训练、展览、表演、配种外，不得将犬只带出经营场所；
（五）对犬只诊疗、美容产生的废弃物，死亡犬只，犬只摘除的组织、器官进行无害化处理。
禁止在住宅小区、写字楼内新设犬只经营性养殖、销售场所。
禁止占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动。
分项义务 · 「从事犬只养殖、销售、诊疗、美容、训练、展览、表演等经营活动的，应当遵守下列规定：」
-/
def check_997e8192ec38_28 := review .obligation 5
theorem rule_997e8192ec38_28 (xs : List Item) :
    check_997e8192ec38_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_997e8192ec38_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_997e8192ec38_28 (List.replicate 5 .yes) = .clear := by decide
example : check_997e8192ec38_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_997e8192ec38_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《温州市危险住宅处置规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d
原文
第二条　本规定适用于本市行政区域内危险住宅的处置及其相关管理活动。
本规定所称危险住宅，是指住宅承重结构成为危险结构，整体不能满足安全使用要求，按照有关标准鉴定为D级的住宅。
地域和事项 · 「本规定适用于本市行政区域内危险住宅的处置及其相关管理活动。」
-/
def domain_23340c0303dc_2 : Domain := ⟨"浙江省", "温州市", "危险住宅的处置及其相关管理活动", false⟩
def check_23340c0303dc_2 := route domain_23340c0303dc_2
theorem rule_23340c0303dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_23340c0303dc_2 p c fact other = .included ↔ territory domain_23340c0303dc_2 p c ∧
    fact domain_23340c0303dc_2.subject = .yes ∧ (domain_23340c0303dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_23340c0303dc_2 p c fact other
example : check_23340c0303dc_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_23340c0303dc_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_23340c0303dc_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文
第二条　本市行政区域内开展家政服务以及相关活动，适用本条例。
本条例所称的家政服务，是指以家庭为服务对象，在家庭成员的住所或者其指定的场所有偿提供照护、保洁、烹饪等满足家庭日常生活需求的活动。
地域和事项 · 「本市行政区域内开展家政服务以及相关活动，适用本条例。」
-/
def domain_a77f55251856_2 : Domain := ⟨"浙江省", "温州市", "开展家政服务以及相关活动", false⟩
def check_a77f55251856_2 := route domain_a77f55251856_2
theorem rule_a77f55251856_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a77f55251856_2 p c fact other = .included ↔ territory domain_a77f55251856_2 p c ∧
    fact domain_a77f55251856_2.subject = .yes ∧ (domain_a77f55251856_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a77f55251856_2 p c fact other
example : check_a77f55251856_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_a77f55251856_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a77f55251856_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文
第十条　家政服务机构为家政服务人员建立的工作档案，应当包括下列内容：
（一）个人身份信息；
（二）从业经历、职业教育和职业技能信息；
（三）健康证明、体检结论查询结果信息；
（四）家政服务人员提供的本人有无违法犯罪记录查询结果信息以及信用信息等查询结果信息；
（五）劳动合同、服务协议、家政服务合同、中介合同等；
（六）家政服务评价、服务纠纷及其处理情况；
（七）参加家政服务相关保险以及理赔信息；
（八）建立工作档案所需的其他信息。
有关单位应当为核实家政服务人员信息依法提供便利。
分项义务 · 「家政服务机构为家政服务人员建立的工作档案，应当包括下列内容：」
-/
def check_a77f55251856_10 := review .obligation 8
theorem rule_a77f55251856_10 (xs : List Item) :
    check_a77f55251856_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a77f55251856_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a77f55251856_10 (List.replicate 8 .yes) = .clear := by decide
example : check_a77f55251856_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_a77f55251856_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文
第二条　本市行政区域内居家养老服务及其监督管理活动，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以村居（社区）为依托，以社会保障制度为支撑，由政府基本公共服务、企事业单位和社会组织专业化服务、基层群众自治组织和志愿者公益互助服务共同组成的，为居住在家的老年人（以下称居家老年人）提供的养老服务。
居家养老服务主要包括以下内容：
（一）助餐、助洁、助行、助购、代办、日间托养等生活照料服务；
（二）健康体检、医疗康复、保健指导、健康教育等健康照护服务;
（三）关怀访视、生活陪伴、情绪疏导、心理咨询、临终关怀等精神慰藉服务;
（四）文体活动、学习娱乐、安全指导、紧急救援等其他服务。
地域和事项 · 「本市行政区域内居家养老服务及其监督管理活动，适用本条例。」
-/
def domain_bbae76bc49ab_2 : Domain := ⟨"浙江省", "温州市", "居家养老服务及其监督管理活动", false⟩
def check_bbae76bc49ab_2 := route domain_bbae76bc49ab_2
theorem rule_bbae76bc49ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bbae76bc49ab_2 p c fact other = .included ↔ territory domain_bbae76bc49ab_2 p c ∧
    fact domain_bbae76bc49ab_2.subject = .yes ∧ (domain_bbae76bc49ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bbae76bc49ab_2 p c fact other
example : check_bbae76bc49ab_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_bbae76bc49ab_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bbae76bc49ab_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文
第五条　市、县（市、区）人民政府在居家养老服务工作中履行下列职责：
（一）将居家养老服务工作纳入国民经济和社会发展规划以及政府年度工作计划；
（二）建立健全与经济社会发展水平、人口老龄化和居家养老服务需求相适应的财政保障机制；
（三）建立健全工作机制，加强统筹协调、监督检查和绩效考核；
（四）引导培育规范居家养老服务产业，支持社会力量参与居家养老服务工作；
（五）其他居家养老服务相关工作。
分项义务 · 「市、县（市、区）人民政府在居家养老服务工作中履行下列职责：」
-/
def check_bbae76bc49ab_5 := review .obligation 5
theorem rule_bbae76bc49ab_5 (xs : List Item) :
    check_bbae76bc49ab_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bbae76bc49ab_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bbae76bc49ab_5 (List.replicate 5 .yes) = .clear := by decide
example : check_bbae76bc49ab_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_bbae76bc49ab_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第二条　本条例适用于本市行政区域内城市建成区、县人民政府所在地镇（街道）建成区以及县级以上人民政府划定并公布的其他实行城市化管理的区域的市容环境卫生管理活动。
地域和事项 · 「本条例适用于本市行政区域内城市建成区、县人民政府所在地镇（街道）建成区以及县级以上人民政府划定并公布的其他实行城市化管理的区域的市容环境卫生管理活动。」
-/
def domain_82ed56df4de1_2 : Domain := ⟨"浙江省", "温州市", "城市建成区、县人民政府所在地镇（街道）建成区以及县级以上人民政府划定并公布的其他实行城市化管理的区域的市容环境卫生管理活动", false⟩
def check_82ed56df4de1_2 := route domain_82ed56df4de1_2
theorem rule_82ed56df4de1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_82ed56df4de1_2 p c fact other = .included ↔ territory domain_82ed56df4de1_2 p c ∧
    fact domain_82ed56df4de1_2.subject = .yes ∧ (domain_82ed56df4de1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_82ed56df4de1_2 p c fact other
example : check_82ed56df4de1_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_82ed56df4de1_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_82ed56df4de1_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第十九条　城市道路及其附属设施的容貌应当符合下列规定：
（一）道路路面平坦、完好，道缘石整齐、无缺损，无障碍设施畅通、完好；
（二）交通护栏、隔离墩、交通指示牌、防护墙、声屏障和照明、排水等设施保持整洁、完好、有效；
（三）道路上设置的检查井、箱盖等保持齐全、完好、正位；
（四）报刊亭、信息亭、电话亭、候车亭、岗亭、邮政信箱、箱式变电间等公用设施保持完好、整洁。
城市道路及其附属设施污损、缺失、移位的，应当及时清洗、修复、更换。
任何单位和个人不得擅自挖掘城市道路。新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因建设工程施工确需挖掘的，报县级以上人民政府批准。
挖掘道路应当防止影响市容、污染环境。挖掘现场应当设置明显标志和安全防围设施。挖掘完工后，应当及时拆除临时设施、清理现场、恢复原状。
分项义务 · 「城市道路及其附属设施的容貌应当符合下列规定：」
-/
def check_82ed56df4de1_19 := review .obligation 4
theorem rule_82ed56df4de1_19 (xs : List Item) :
    check_82ed56df4de1_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_82ed56df4de1_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_82ed56df4de1_19 (List.replicate 4 .yes) = .clear := by decide
example : check_82ed56df4de1_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_82ed56df4de1_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第二十五条　设置户外广告应当符合市容标准和技术规范。
设置非广告的招牌、电子显示牌、灯箱、画廊、条幅、旗帜、充气装置、实物造型等其他户外设施，应当符合城市容貌标准。
有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）妨碍生产或者人民生活，损害市容市貌的；
（四）利用行道树或者损毁绿地的；
（五）在国家机关、文物保护单位等建筑控制地带设置的；
（六）在市、县（市、区）人民政府禁止设置户外广告的区域设置的。
大型户外广告的设置必须征得市容环境卫生主管部门同意后，按照有关规定办理审批手续。
列举情形之一 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_82ed56df4de1_25 := review .alternative 6
theorem rule_82ed56df4de1_25 (xs : List Item) :
    check_82ed56df4de1_25 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_82ed56df4de1_25 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_82ed56df4de1_25 (List.replicate 6 .no) = .clear := by decide
example : check_82ed56df4de1_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_82ed56df4de1_25 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第四十二条　运输建筑垃圾应当遵守下列规定：
（一）随车（船）携带城市建筑垃圾处置核准证件，规范使用行驶记录仪、装卸记录仪；
（二）按照指定的地点装载和消纳；
（三）按照规定的时间、路线行驶；
（四）装载适量，覆盖严密，不得沿途丢弃、遗撒、倾倒。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_82ed56df4de1_42 := review .obligation 4
theorem rule_82ed56df4de1_42 (xs : List Item) :
    check_82ed56df4de1_42 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_82ed56df4de1_42 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_82ed56df4de1_42 (List.replicate 4 .yes) = .clear := by decide
example : check_82ed56df4de1_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_82ed56df4de1_42 (List.replicate 3 .no) = .wrongCount := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第二十二条　占用、挖掘、养护、维修城镇道路的单位和个人应当遵守下列规定：
（一）在现场规范设置明显标志、安全防护设施和作业铭牌，公示相关许可信息；
（二）采取有效措施降低噪声、控制扬尘；
（三）影响道路交通的，按照交通组织方案采取临时措施保障通行、维护交通秩序，并接受公安交通管理主管部门的监督指导；
（四）涉及供水、排水、燃气、电力、通信等地下管线安全的，查明地下管线情况，并会同管线产权单位制定相应保护措施；
（五）期限届满或者作业结束后及时清理现场，拆除临时设施，按照相应技术要求恢复城镇道路，并接受城市管理部门检查验收；
（六）法律、法规、规章规定的其他要求。
分项义务 · 「占用、挖掘、养护、维修城镇道路的单位和个人应当遵守下列规定：」
-/
def check_dc034aa30139_22 := review .obligation 6
theorem rule_dc034aa30139_22 (xs : List Item) :
    check_dc034aa30139_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dc034aa30139_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dc034aa30139_22 (List.replicate 6 .yes) = .clear := by decide
example : check_dc034aa30139_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_dc034aa30139_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文
第二条　本市行政区域内教育设施的规划建设及其监督管理，适用本条例。
本条例所称教育设施，是指幼儿园、普通中小学、中等职业学校（含技工学校）、特殊教育学校、专门学校和中小学生实践学校的教育教学、行政办公、文化体育、生活服务以及其他辅助用途设施。
地域和事项 · 「本市行政区域内教育设施的规划建设及其监督管理，适用本条例。」
-/
def domain_3a601538e98a_2 : Domain := ⟨"浙江省", "温州市", "教育设施的规划建设及其监督管理", false⟩
def check_3a601538e98a_2 := route domain_3a601538e98a_2
theorem rule_3a601538e98a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a601538e98a_2 p c fact other = .included ↔ territory domain_3a601538e98a_2 p c ∧
    fact domain_3a601538e98a_2.subject = .yes ∧ (domain_3a601538e98a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a601538e98a_2 p c fact other
example : check_3a601538e98a_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_3a601538e98a_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a601538e98a_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_32d176ff7408_2 : Domain := ⟨"浙江省", "温州市", "的文明行为促进工作", false⟩
def check_32d176ff7408_2 := route domain_32d176ff7408_2
theorem rule_32d176ff7408_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32d176ff7408_2 p c fact other = .included ↔ territory domain_32d176ff7408_2 p c ∧
    fact domain_32d176ff7408_2.subject = .yes ∧ (domain_32d176ff7408_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32d176ff7408_2 p c fact other
example : check_32d176ff7408_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_32d176ff7408_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32d176ff7408_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文
第二条　在本市行政区域内从事气候资源保护和利用活动，适用本条例。
本条例所称气候资源，是指能为人类生产生活所利用的太阳辐射、风、热量、云水、大气成分等自然物质和能量。
地域和事项 · 「在本市行政区域内从事气候资源保护和利用活动，适用本条例。」
-/
def domain_a4f1dc7cdb2e_2 : Domain := ⟨"浙江省", "温州市", "从事气候资源保护和利用活动", false⟩
def check_a4f1dc7cdb2e_2 := route domain_a4f1dc7cdb2e_2
theorem rule_a4f1dc7cdb2e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a4f1dc7cdb2e_2 p c fact other = .included ↔ territory domain_a4f1dc7cdb2e_2 p c ∧
    fact domain_a4f1dc7cdb2e_2.subject = .yes ∧ (domain_a4f1dc7cdb2e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a4f1dc7cdb2e_2 p c fact other
example : check_a4f1dc7cdb2e_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_a4f1dc7cdb2e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a4f1dc7cdb2e_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文
第二条　本市行政区域内永嘉昆曲的资源保护、传承发展和展示传播，适用本条例。
地域和事项 · 「本市行政区域内永嘉昆曲的资源保护、传承发展和展示传播，适用本条例。」
-/
def domain_322ca1b35b72_2 : Domain := ⟨"浙江省", "温州市", "永嘉昆曲的资源保护、传承发展和展示传播", false⟩
def check_322ca1b35b72_2 := route domain_322ca1b35b72_2
theorem rule_322ca1b35b72_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_322ca1b35b72_2 p c fact other = .included ↔ territory domain_322ca1b35b72_2 p c ∧
    fact domain_322ca1b35b72_2.subject = .yes ∧ (domain_322ca1b35b72_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_322ca1b35b72_2 p c fact other
example : check_322ca1b35b72_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_322ca1b35b72_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_322ca1b35b72_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第二条　本市行政区域内物业管理活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内物业管理活动及其监督管理，适用本条例。」
-/
def domain_a02c5e47175c_2 : Domain := ⟨"浙江省", "温州市", "物业管理活动及其监督管理", false⟩
def check_a02c5e47175c_2 := route domain_a02c5e47175c_2
theorem rule_a02c5e47175c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a02c5e47175c_2 p c fact other = .included ↔ territory domain_a02c5e47175c_2 p c ∧
    fact domain_a02c5e47175c_2.subject = .yes ∧ (domain_a02c5e47175c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a02c5e47175c_2 p c fact other
example : check_a02c5e47175c_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_a02c5e47175c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a02c5e47175c_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第三十二条　业主委员会等业主组织及其成员不得有下列行为：
（一）骗取、侵占、挪用业主共有财物；
（二）利用职务之便，非法索取或者收受物业服务人、有利害关系的业主的财物、报酬，或者谋取可能妨碍公正履行职务的其他利益；
（三）向物业服务人销售商品、承揽业务；
（四）向他人出售或者提供业主资料用于与物业管理无关的活动；
（五）阻挠、抗拒业主组织行使职权；
（六）审计期间弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供有关文件、资料；
（七）违规使用业主大会或者业主委员会公章；
（八）打击、报复、诽谤、陷害有关举报人；
（九）怠于履行职责，导致物业管理活动无法正常进行；
（十）其他侵害业主合法权益的行为。
业主委员会及其成员有前款规定行为之一的，业主可以根据法律、法规、业主大会议事规则的规定提请业主共同决定终止业主委员会或者其成员职务，并及时选举产生新的业主委员会或者补选、递补成员缺额。
分项禁止 · 「业主委员会等业主组织及其成员不得有下列行为：」
-/
def check_a02c5e47175c_32 := review .prohibition 10
theorem rule_a02c5e47175c_32 (xs : List Item) :
    check_a02c5e47175c_32 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_a02c5e47175c_32 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_a02c5e47175c_32 (List.replicate 10 .no) = .clear := by decide
example : check_a02c5e47175c_32 (List.replicate 10 .unknown) = .pending := by decide
example : check_a02c5e47175c_32 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第三十六条　有下列情形之一的，街道办事处、乡镇人民政府应当及时组建物业管理委员会，县（市、区）物业管理主管部门应当予以指导：
（一）具备成立业主大会条件，未能召开首届业主大会会议的；
（二）业主大会成立后，未能选举产生业主委员会的；
（三）业主委员会任期届满或者任期届满前依法需要重新选举，但是未能选举产生新的业主委员会的。
列举情形之一 · 「有下列情形之一的，街道办事处、乡镇人民政府应当及时组建物业管理委员会，县（市、区）物业管理主管部门应当予以指导：」
-/
def check_a02c5e47175c_36 := review .alternative 3
theorem rule_a02c5e47175c_36 (xs : List Item) :
    check_a02c5e47175c_36 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_a02c5e47175c_36 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_a02c5e47175c_36 (List.replicate 3 .no) = .clear := by decide
example : check_a02c5e47175c_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_a02c5e47175c_36 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文
第二条　本市行政区域内瓯柑保护发展活动及其监督管理，适用本条例。
本条例所称的瓯柑，是指原产于温州，以温州古称“瓯”为名的芸香科柑橘属宽皮类柑橘，其果实呈圆球形或者短圆锥形，具有酸甜微苦、耐贮藏等特点，是温州传统特色名果。
本条例所称的瓯柑产品，是指瓯柑鲜果和以瓯柑鲜果、花等为原材料加工而成的相关产品。
地域和事项 · 「本市行政区域内瓯柑保护发展活动及其监督管理，适用本条例。」
-/
def domain_0c1985eb45d7_2 : Domain := ⟨"浙江省", "温州市", "瓯柑保护发展活动及其监督管理", false⟩
def check_0c1985eb45d7_2 := route domain_0c1985eb45d7_2
theorem rule_0c1985eb45d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c1985eb45d7_2 p c fact other = .included ↔ territory domain_0c1985eb45d7_2 p c ∧
    fact domain_0c1985eb45d7_2.subject = .yes ∧ (domain_0c1985eb45d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c1985eb45d7_2 p c fact other
example : check_0c1985eb45d7_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_0c1985eb45d7_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c1985eb45d7_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第二条　本条例适用于本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置及其安全监督管理活动。
本条例所称电梯，包括载人（货）电梯、自动扶梯和自动人行道等。具体范围按照国家规定的特种设备目录确定。
地域和事项 · 「本条例适用于本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置及其安全监督管理活动。」
-/
def domain_66a98cf0ce13_2 : Domain := ⟨"浙江省", "温州市", "电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置及其安全监督管理活动", false⟩
def check_66a98cf0ce13_2 := route domain_66a98cf0ce13_2
theorem rule_66a98cf0ce13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66a98cf0ce13_2 p c fact other = .included ↔ territory domain_66a98cf0ce13_2 p c ∧
    fact domain_66a98cf0ce13_2.subject = .yes ∧ (domain_66a98cf0ce13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66a98cf0ce13_2 p c fact other
example : check_66a98cf0ce13_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_66a98cf0ce13_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66a98cf0ce13_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第十三条　有下列情形之一的，电梯所有权人或者电梯使用管理单位可以委托依法取得相应许可的单位进行电梯安装、改造、修理：
（一）原电梯制造单位已经注销或者已被吊销营业执照的；
（二）原电梯制造单位不再具备相应许可资格的；
（三）原电梯制造单位无法提供安装、改造、修理的其他情形。
依照前款规定承担电梯安装、改造、修理的单位，对电梯质量安全负责，并向电梯使用管理单位提供电梯安装、改造、修理的技术资料。改造单位应当更换电梯产品铭牌，并承担电梯生产单位的义务。
列举情形之一 · 「有下列情形之一的，电梯所有权人或者电梯使用管理单位可以委托依法取得相应许可的单位进行电梯安装、改造、修理：」
-/
def check_66a98cf0ce13_13 := review .alternative 3
theorem rule_66a98cf0ce13_13 (xs : List Item) :
    check_66a98cf0ce13_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_66a98cf0ce13_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_66a98cf0ce13_13 (List.replicate 3 .no) = .clear := by decide
example : check_66a98cf0ce13_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_66a98cf0ce13_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第十六条　乘客应当按照电梯安全注意事项和警示标识使用电梯，不得实施下列行为：
（一）乘坐明示处于停止使用或者正在施工的电梯；
（二）超过额定负荷使用电梯；
（三）采用非安全手段开启电梯层门、轿厢门；
（四）拆除、破坏电梯的部件及其附属设施、标识；
（五）携带易燃易爆物品、危险化学品以及可能影响电梯安全运行的其他物品；
（六）在电梯内吸烟、嬉戏、打闹、蹦跳；
（七）在运行的自动扶梯、自动人行道上逆行以及在其出入口滞留；
（八）其他危及电梯安全运行的行为。
分项禁止 · 「乘客应当按照电梯安全注意事项和警示标识使用电梯，不得实施下列行为：」
-/
def check_66a98cf0ce13_16 := review .prohibition 8
theorem rule_66a98cf0ce13_16 (xs : List Item) :
    check_66a98cf0ce13_16 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_66a98cf0ce13_16 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_66a98cf0ce13_16 (List.replicate 8 .no) = .clear := by decide
example : check_66a98cf0ce13_16 (List.replicate 8 .unknown) = .pending := by decide
example : check_66a98cf0ce13_16 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第二十一条　有下列情形之一的，电梯使用管理单位可以委托具有电梯检验、检测或型式试验资质的独立第三方机构进行安全风险评估，并根据评估结论确定电梯继续使用的条件或者对电梯进行修理、改造、更新：
（一）因电梯故障导致人员伤亡的；
（二）电梯主要部件严重损坏的；
（三）受水灾、火灾、地震等灾害影响的；
（四）电梯使用超过十五年的；
（五）故障频率高、电梯使用管理单位认为需要安全风险评估且所有权人同意的。
电梯安全风险评估机构应当客观、公正、及时出具评估结论，并对评估结论负责。
住宅小区电梯经安全风险评估后，电梯使用管理单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
列举情形之一 · 「有下列情形之一的，电梯使用管理单位可以委托具有电梯检验、检测或型式试验资质的独立第三方机构进行安全风险评估，并根据评估结论确定电梯继续使用的条件或者对电梯进行修理、改造、更新：」
-/
def check_66a98cf0ce13_21 := review .alternative 5
theorem rule_66a98cf0ce13_21 (xs : List Item) :
    check_66a98cf0ce13_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_66a98cf0ce13_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_66a98cf0ce13_21 (List.replicate 5 .no) = .clear := by decide
example : check_66a98cf0ce13_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_66a98cf0ce13_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文
第十三条　荣誉市民有下列情形之一的，市人民政府应当及时提出撤销其荣誉市民称号的议案，提请市人民代表大会常务委员会审议决定：
（一）骗取荣誉市民称号的；
（二）因犯罪被依法判处刑罚的；
（三）有其他与荣誉市民称号严重不相称的行为的。
荣誉市民主动放弃荣誉市民称号的，可以向市人民政府提出申请，市人民政府应当及时提出终止其荣誉市民称号的议案，提请市人民代表大会常务委员会审议决定。
市人民代表大会常务委员会决定撤销或者终止荣誉市民称号的，应当向社会公告。
列举情形之一 · 「荣誉市民有下列情形之一的，市人民政府应当及时提出撤销其荣誉市民称号的议案，提请市人民代表大会常务委员会审议决定：」
-/
def check_3539a86ca16b_13 := review .alternative 3
theorem rule_3539a86ca16b_13 (xs : List Item) :
    check_3539a86ca16b_13 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3539a86ca16b_13 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3539a86ca16b_13 (List.replicate 3 .no) = .clear := by decide
example : check_3539a86ca16b_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_3539a86ca16b_13 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第二条　本条例适用于本市行政区域内轨道交通的规划、建设、运营、综合开发及其相关监督管理活动。
本条例所称的轨道交通，是指采用专用轨道导向运行、提供公交化服务的公共客运交通系统，包括市域铁路和地铁等。
本条例所称的轨道交通设施设备，是指轨道、隧道、桥梁、路基、车站（含附属配套）、车辆基地、控制中心、车辆、机电设备、供电系统、通信系统、信号系统、票务系统、综合监控系统，以及为保障轨道交通正常运营而设置的其他相关设施设备。
地域和事项 · 「本条例适用于本市行政区域内轨道交通的规划、建设、运营、综合开发及其相关监督管理活动。」
-/
def domain_c206b574bfef_2 : Domain := ⟨"浙江省", "温州市", "轨道交通的规划、建设、运营、综合开发及其相关监督管理活动", false⟩
def check_c206b574bfef_2 := route domain_c206b574bfef_2
theorem rule_c206b574bfef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c206b574bfef_2 p c fact other = .included ↔ territory domain_c206b574bfef_2 p c ∧
    fact domain_c206b574bfef_2.subject = .yes ∧ (domain_c206b574bfef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c206b574bfef_2 p c fact other
example : check_c206b574bfef_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_c206b574bfef_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c206b574bfef_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文
第二十九条　禁止下列危害轨道交通运营安全的行为：
（一）拦截列车、强行上下列车，或者阻碍列车正常运行；
（二）向列车、轨道、通风亭（井）、接触轨（网）等轨道交通设施设备投掷物品，或者在轨道交通线路上放置、丢弃障碍物；
（三）干扰、阻碍轨道交通车辆驾驶员安全驾驶；
（四）擅自进入轨道交通线路；
（五）非法占用轨道交通场站或者出入口；
（六）擅自在出入口周围五米范围内停放车辆、摆摊设点、发放传单、揽客拉客等，妨碍乘客通行或者救援疏散；
（七）擅自进入轨道交通车辆基地、控制中心、列车驾驶室、变电所或者其他禁止非工作人员进入的区域；
（八）在非紧急状态下擅自操作有安全警示标志的安全设备以及阻挡车门、屏蔽门（安全门）的正常开启或者关闭；
（九）攀爬或者跨越隔离围墙、围栏、护栏（网）、门闸、屏蔽门（安全门）等设施；
（十）在出入口、通风口、疏散通道五十米范围内存放有毒、有害、易燃、易爆、放射性、腐蚀性等危险物品；
（十一）在列车车厢内吸烟、用火；
（十二）在地面线路或者高架线路两侧各一百米范围内升放风筝、孔明灯、气球等低空飘浮物体和开展未经审批的无人机等低空飞行器飞行作业；
（十三）在轨道交通地面线路和高架线路的弯道内侧修建妨碍行车视线的建（构）筑物，种植妨碍行车视线或者可能侵入轨道交通线路限界的植物；
（十四）使用、占用轨道交通高架线路桥下空间，危害或者可能危害轨道交通运营安全；
（十五）其他危害轨道交通运营安全的行为。
分项禁止 · 「禁止下列危害轨道交通运营安全的行为：」
-/
def check_c206b574bfef_29 := review .prohibition 15
theorem rule_c206b574bfef_29 (xs : List Item) :
    check_c206b574bfef_29 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_c206b574bfef_29 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_c206b574bfef_29 (List.replicate 15 .no) = .clear := by decide
example : check_c206b574bfef_29 (List.replicate 15 .unknown) = .pending := by decide
example : check_c206b574bfef_29 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文
第二条　本市行政区域内烟花爆竹的销售、燃放以及相关管理活动，适用本规定。
地域和事项 · 「本市行政区域内烟花爆竹的销售、燃放以及相关管理活动，适用本规定。」
-/
def domain_1944cb4d62f2_2 : Domain := ⟨"浙江省", "温州市", "烟花爆竹的销售、燃放以及相关管理活动", false⟩
def check_1944cb4d62f2_2 := route domain_1944cb4d62f2_2
theorem rule_1944cb4d62f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1944cb4d62f2_2 p c fact other = .included ↔ territory domain_1944cb4d62f2_2 p c ∧
    fact domain_1944cb4d62f2_2.subject = .yes ∧ (domain_1944cb4d62f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1944cb4d62f2_2 p c fact other
example : check_1944cb4d62f2_2 "浙江省" "温州市" (fun _ => .yes) .no = .included := by decide
example : check_1944cb4d62f2_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1944cb4d62f2_2 "浙江省" "温州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文
第七条　任何单位和个人应当安全燃放烟花爆竹，及时清理燃放后的残留物，并不得有下列行为：
（一）燃放非法渠道获取的或者已经超过保质期的烟花爆竹；
（二）向建筑物、构筑物、地下管线、化粪池等发射、抛掷点燃的烟花爆竹，或者从建筑物、构筑物向外发射、抛掷烟花爆竹；
（三）妨碍道路交通、水上交通和飞行安全；
（四）以其他危害公共安全以及人身、财产安全的方式燃放烟花爆竹。
未成年人燃放烟花爆竹，应当由监护人或者其他成年人陪同看护。
分项禁止 · 「任何单位和个人应当安全燃放烟花爆竹，及时清理燃放后的残留物，并不得有下列行为：」
-/
def check_1944cb4d62f2_7 := review .prohibition 4
theorem rule_1944cb4d62f2_7 (xs : List Item) :
    check_1944cb4d62f2_7 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_1944cb4d62f2_7 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_1944cb4d62f2_7 (List.replicate 4 .no) = .clear := by decide
example : check_1944cb4d62f2_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_1944cb4d62f2_7 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
