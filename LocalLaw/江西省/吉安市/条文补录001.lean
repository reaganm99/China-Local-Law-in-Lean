import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第九条　新建住宅区内的公共配套设施设备，建设单位交付时应当具备下列条件：
（一）供水、排水、供电、供气、通信、公共照明、有线电视等设施设备按照规划要求建成且达到国家、本省有关建设标准，供水、供电、供气已安装独立计量表具；
（二）按照规划要求配建的生活购物场所、幼儿园、养老服务、邮政、医疗卫生、文化体育、环卫、社区服务等公共服务设施已建成；
（三）道路、绿地、车位、车库和物业服务用房等公共配套设施已按照规划要求建成，并满足使用功能要求；
（四）电梯、二次供水、高压供电、消防、压力容器、电子监控系统等共用设施设备依照法律、法规规定取得合法使用手续，需要进行检测的，还应当由具备相应资质的检测机构检测合格；
（五）按照规划要求配置的非机动车停车场、电动自行车充电场所已建成；
（六）建筑物及其配套设施标志标识完整、清晰，消防车道、消防车登高操作场地、人防工程、安全出口、应急通道已设置显著标志；
（七）法律、法规规定的其他条件。
全部条件 · 「新建住宅区内的公共配套设施设备，建设单位交付时应当具备下列条件：」
-/
def check_a557d4ea7abe_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_a557d4ea7abe_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a557d4ea7abe_9 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_a557d4ea7abe_9, and_assoc]
example : (check_a557d4ea7abe_9 true true true true true true true, check_a557d4ea7abe_9 true true true true true true false, check_a557d4ea7abe_9 false true true true true true true) =
    (true, false, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第十五条　物业服务区域内，房屋出售并交付的建筑总面积达到百分之五十以上的，建设单位应当在三十日内向物业所在地街道办事处或者乡镇人民政府提出召开首次业主大会的书面报告。建设单位未及时书面报告以及未成立业主大会的原有住宅小区，十名以上的业主可以联名向物业所在地的街道办事处、乡镇人民政府提出召开首次业主大会的书面要求。
街道办事处、乡镇人民政府应当在接到书面报告或者书面要求后的六十日内，会同县（市、区）人民政府物业管理主管部门依法组织成立业主大会会议筹备组，组织召开首次业主大会会议，并选举产生业主委员会。
建设单位或者其委托的物业服务企业应当依法向街道办事处、乡镇人民政府报送筹备成立首次业主大会会议必要的资料。建设单位、物业服务企业未依法报送或者建设单位注销的，街道办事处、乡镇人民政府可以向不动产登记机构申请查询，不动产登记机构应当无偿提供。
召开首次业主大会会议所需筹备经费由建设单位承担，具体标准由市物业管理主管部门会同发展改革主管部门制定。建设单位应当在办理不动产权属首次登记前将首次业主大会会议筹备经费交存至县（市、区）人民政府物业管理主管部门设立的专用账户，供首次业主大会会议筹备组使用。老旧住宅小区召开首次业主大会会议所需筹备经费由业主承担，物业所在地街道办事处、乡镇人民政府可以给予适当补助。
日数余量 · 「三十日内」
-/
def check_a557d4ea7abe_15 := remaining .day 30
theorem rule_a557d4ea7abe_15 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a557d4ea7abe_15 .day 29, check_a557d4ea7abe_15 .day 30, check_a557d4ea7abe_15 .day 31, check_a557d4ea7abe_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第十七条　业主委员会由业主大会会议依法选举产生，负责执行业主大会会议决定的事项，由五至十一人的单数组成，每届任期五年，成员可以连选连任，并履行下列职责：
（一）召集业主大会会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务企业签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（四）监督建筑物及其附属设施的维修资金的使用；
（五）督促业主按时支付物业服务费用；
（六）监督管理规约的实施；
（七）调解业主间因物业使用、维护和管理产生的纠纷；
（八）劝阻业主或者物业使用人违法装饰装修房屋；
（九）业主大会赋予的其他职责。
业主委员会应当在业主大会成立之日起三十日内，就业主大会成立事项向物业所在地的县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府备案，备案证明应当载明业主大会名称，业主委员会名称、届别、任期、负责人和办公地址。业主委员会符合非营利法人登记条件的，可以向物业所在地县（市、区）人民政府民政部门申请登记。
业主委员会应当依法刻制业主大会和业主委员会印章，业主委员会印章印文中应当包含业主委员会名称以及届别。业主大会印章应当根据业主大会议事规则的规定或者业主大会的决定使用，业主委员会印章应当经全体委员半数以上签字同意方可使用。
日数余量 · 「三十日内」
-/
def check_a557d4ea7abe_17 := remaining .day 30
theorem rule_a557d4ea7abe_17 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a557d4ea7abe_17 .day 29, check_a557d4ea7abe_17 .day 30, check_a557d4ea7abe_17 .day 31, check_a557d4ea7abe_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第十八条　业主委员会按照业主大会的决定及议事规则召开会议，应当于会议召开七日前将会议议程予以公示，听取业主的意见和建议。
业主委员会会议应当有过半数的成员出席，作出的决定应当经全体成员过半数同意，并形成书面记录。
业主委员会会议作出的决定事项，应当经出席会议的业主委员会成员签名后加盖业主委员会印章，并自作出决定之日起三日内将决定事项予以公示。
日数余量 · 「自作出决定之日起三日内」
-/
def check_a557d4ea7abe_18 := remaining .day 3
theorem rule_a557d4ea7abe_18 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a557d4ea7abe_18 .day 2, check_a557d4ea7abe_18 .day 3, check_a557d4ea7abe_18 .day 4, check_a557d4ea7abe_18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二十四条　业主委员会成员不再具备业主身份，不具备完全民事行为能力或者因疾病等原因丧失履行职务能力，以书面形式向业主大会或者业主委员会提出辞职并获批准，以及符合管理规约、业主大会议事规则约定的其他资格终止条件的，其成员资格自行终止。
业主委员会成员有下列情形之一的，业主委员会应当决定中止其成员资格，并予以公示，提请下一次业主大会会议终止其成员资格：
（一）违反本条例第十九条第一款规定，侵害业主合法权益，情节严重的；
（二）利用业主委员会成员身份牟取不正当利益，损害业主合法权益的；
（三）不履行业主委员会成员职责，无故连续缺席业主委员会会议三次以上的；
（四）故意诱导、唆使业主拒交物业服务费用；
（五）泄露业主信息或者将业主信息用于与物业服务无关的活动；
（六）法律、法规、业主大会议事规则规定的其他情形。
业主委员会未按照前款规定中止相关成员资格或者相关成员具有本条例第二十一条第一款情形的，物业所在地的县（市、区）人民政府物业管理主管部门、街道办事处或者乡镇人民政府调查核实后，应当责令该成员暂停履行职务，并按照业主大会确定的规则终止其成员资格。
业主委员会成员资格终止的，业主委员会应当予以公示，通告全体业主。业主委员会成员应当自终止资格之日起三日内将其保管的档案资料、印章及属于业主共有的其他财物移交业主委员会。拒不移交的，业主委员会、业主或者居（村）民委员会可以请求街道办事处、乡镇人民政府督促移交。必要时，由公安机关依法予以协助。
日数余量 · 「自终止资格之日起三日内」
-/
def check_a557d4ea7abe_24 := remaining .day 3
theorem rule_a557d4ea7abe_24 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a557d4ea7abe_24 .day 2, check_a557d4ea7abe_24 .day 3, check_a557d4ea7abe_24 .day 4, check_a557d4ea7abe_24 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二十五条　业主委员会应当于任期届满六十日前筹备召开业主大会会议进行换届选举。无正当理由逾期未换届的，物业所在地街道办事处、乡镇人民政府应当协调督促其限期换届选举或者组织业主召开业主大会会议进行换届选举。
换届期间业主委员会不得就选聘、解聘物业服务企业等共同管理事项组织召开业主大会会议，但发生危及房屋安全和人身财产安全的紧急情况，需要立即使用建筑物及其附属设施的维修资金进行维护、更新、改造的除外。
新一届业主委员会产生后，原业主委员会应当在十日内，将其保管的印章、档案资料、财务资料以及其他属于全体业主所有的财物，移交给新一届业主委员会，并做好交接工作。新一届业主委员会未产生的，移交给居（村）民委员会代管。拒不移交的，街道办事处、乡镇人民政府应当责令其移交，公安机关应当依法协助。
新一届业主委员会应当对上一届业主委员会的工作经费和经营性收益等情况进行审核，审核时可以邀请街道办事处、乡镇人民政府或者居（村）民委员会进行核查，也可以委托第三方进行审计。审核结果应当予以公示，公示期限不少于十五日。
日数余量 · 「十日内」
-/
def check_a557d4ea7abe_25 := remaining .day 10
theorem rule_a557d4ea7abe_25 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a557d4ea7abe_25 .day 9, check_a557d4ea7abe_25 .day 10, check_a557d4ea7abe_25 .day 11, check_a557d4ea7abe_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二十六条　住宅小区不具备成立业主大会条件的，或者具备成立业主大会条件但未成立，经物业所在地的县（市、区）人民政府物业管理主管部门或者街道办事处、乡镇人民政府指导后仍不能成立的，街道办事处、乡镇人民政府应当及时组织成立物业管理委员会，代行业主委员会的职责。
物业管理委员会人数应当为五至十一人的单数，由业主代表和街道办事处、乡镇人民政府、居（村）民委员会、公安机关等派员组成，其中业主成员人数应当超过总人数的百分之五十，并符合本条例规定的业主委员会成员的任职要求。
物业管理委员会成立之日起三十日内，街道办事处、乡镇人民政府应当将成立情况书面告知县（市、区）人民政府物业管理主管部门。物业管理主管部门应当加强对物业管理委员会的指导和监督。
符合业主大会成立条件的，物业所在地街道办事处、乡镇人民政府应当及时组织召开首次业主大会会议，选举产生业主委员会。物业管理委员会自业主大会成立之日起停止履行职责，并在七日内与业主委员会办理移交手续后由街道办事处、乡镇人民政府书面公告解散。
日数余量 · 「三十日内」
-/
def check_a557d4ea7abe_26 := remaining .day 30
theorem rule_a557d4ea7abe_26 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a557d4ea7abe_26 .day 29, check_a557d4ea7abe_26 .day 30, check_a557d4ea7abe_26 .day 31, check_a557d4ea7abe_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第二十七条　业主认为业主大会、业主委员会作出的决定违反法律、法规规定的，可以向县（市、区）人民政府物业管理主管部门或者乡镇人民政府、街道办事处书面提出撤销申请；认为物业管理委员会作出的决定违反法律、法规规定的，可以向县（市、区）人民政府物业管理主管部门书面提出撤销申请。
县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府应当在接到申请之日起十五个工作日内将审查结果书面告知申请人。业主大会、业主委员会、物业管理委员会作出的决定违反法律、法规的，物业所在地市、县（市、区）人民政府物业管理主管部门或者街道办事处、乡镇人民政府应当责令限期改正或者撤销其决定，并及时向全体业主通告。
工作日数余量 · 「十五个工作日内」
-/
def check_a557d4ea7abe_27 := remaining .workday 15
theorem rule_a557d4ea7abe_27 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a557d4ea7abe_27 .workday 14, check_a557d4ea7abe_27 .workday 15, check_a557d4ea7abe_27 .workday 16, check_a557d4ea7abe_27 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第三十五条　自住宅物业交接后三十日内，物业服务企业应当将承接查验情况和建设单位整修情况予以公示，并持下列资料向物业所在地市、县（市、区）人民政府物业管理主管部门办理备案手续：
（一）前期物业服务合同、临时管理规约；
（二）物业承接查验协议；
（三）建设单位移交资料清单；
（四）物业承接查验记录；
（五）物业交接记录；
（六）其他与物业承接查验有关的资料。
物业服务企业应当在备案后十五日内将承接查验情况和建设单位整修情况以及备案情况予以公示。
物业服务企业应当及时将承接查验有关的文件、资料和记录建立档案，并妥善保管。前期物业服务合同终止，业主大会选聘新的物业服务企业的，前期物业服务企业应当在前期物业服务合同终止之日起十日内，在业主委员会的监督确认下，向新选聘的物业服务企业移交物业承接查验档案，或者向业主委员会移交。
日数余量 · 「三十日内」
-/
def check_a557d4ea7abe_35 := remaining .day 30
theorem rule_a557d4ea7abe_35 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a557d4ea7abe_35 .day 29, check_a557d4ea7abe_35 .day 30, check_a557d4ea7abe_35 .day 31, check_a557d4ea7abe_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第三十七条　业主委员会应当与业主大会选聘的物业服务企业签订书面的物业服务合同。物业服务合同应当载明下列内容：
（一）物业服务区域范围、基本情况和项目负责人；
（二）物业服务合同期限、服务内容、服务标准、收费价格和收取办法；
（三）各分项服务的标准（含人员配置）和费用分项测算；
（四）物业服务标准的评估方式；
（五）调整物业服务收费的约定；
（六）业主和物业服务企业的权利和义务；
（七）利用业主共用部位、共用设施设备开展经营活动所得收益的核算和分配办法；
（八）物业服务用房、业主委员会办公室用房的分配比例；
（九）物业维修、更新、改造费用的账务管理；
（十）物业使用中对禁止性行为的管理措施；
（十一）违约责任、履约保证措施和合同解除的条件；
（十二）与物业服务有关的其他事项。
物业服务合同应当对物业服务企业在有关业主、物业使用人人身、财产安全防范方面的义务和责任作出约定。业主、物业使用人就人身、财产安全防范方面有特殊要求的，由业主、物业使用人与物业服务企业另行约定。物业服务企业未履行物业服务合同义务或者履行合同义务不符合约定，导致业主、物业使用人人身、财产受到损害的，应当依法承担相应的法律责任。
物业服务企业应当自物业服务合同签订之日起十日内，向物业所在地县（市、区）人民政府物业管理主管部门备案。物业管理主管部门应当自物业服务合同备案后七日内将备案情况抄送物业所在地街道办事处、乡镇人民政府。
日数余量 · 「自物业服务合同签订之日起十日内」
-/
def check_a557d4ea7abe_37 := remaining .day 10
theorem rule_a557d4ea7abe_37 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a557d4ea7abe_37 .day 9, check_a557d4ea7abe_37 .day 10, check_a557d4ea7abe_37 .day 11, check_a557d4ea7abe_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第四十一条　业主委员会应当在物业服务合同期满三个月前组织召开业主大会会议，决定续聘或者选聘新的物业服务企业。
业主大会决定续聘且物业服务企业接受的，业主委员会与物业服务企业在物业服务合同届满前续订物业服务合同。物业服务企业不同意续聘的，应当在物业服务合同期限届满前九十日书面通知业主或者业主委员会，但是物业服务合同对通知期限另有约定的除外。
业主大会决定解聘物业服务企业的，应当提前六十日书面通知物业服务企业，但是物业服务合同对通知期限另有约定的除外；解除物业服务合同造成物业服务企业损失的，除不可归责于业主的事由外，业主应当赔偿损失。被解聘的物业服务企业应当自物业服务合同期限届满或者解除之日起十五日内退出物业项目，但与业主委员会另有约定的除外；被解聘的物业服务企业在约定的退出时间内，应当维持正常的物业管理秩序。
物业服务合同届满后，业主大会未作出续聘或者重新选聘物业服务企业决定，原物业服务企业按照合同继续提供服务的，原物业服务合同权利义务延续。在合同延续期间，任何一方提出终止合同的，应当提前六十日书面告知对方。
日数余量 · 「自物业服务合同期限届满或者解除之日起十五日内」
-/
def check_a557d4ea7abe_41 := remaining .day 15
theorem rule_a557d4ea7abe_41 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a557d4ea7abe_41 .day 14, check_a557d4ea7abe_41 .day 15, check_a557d4ea7abe_41 .day 16, check_a557d4ea7abe_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第四十七条　物业服务企业不得有下列行为：
（一）违反物业服务合同约定，减少专业人员数量和物业服务面积，降低物业服务质量和标准；
（二）擅自提高物业服务收费标准；
（三）将一个物业服务区域内的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（四）擅自改变物业服务区域内按照规划建设的公共建筑和公共设施用途的；
（五）擅自占用、挖掘物业服务区域内道路、场地，损害业主共同利益；
（六）擅自利用物业共用部位、共用设施设备进行经营；
（七）未经业主大会同意，擅自改变物业服务用房的用途；
（八）法律、法规禁止的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_a557d4ea7abe_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a557d4ea7abe_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a557d4ea7abe_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a557d4ea7abe_47, and_assoc]
example : (check_a557d4ea7abe_47 false false false false false false false false, check_a557d4ea7abe_47 false false false false false false false true, check_a557d4ea7abe_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第四十九条　住宅物业交付时，业主应当向建设单位、业主委员会或者物业服务企业登记业主本人相关信息，并留存紧急状况联系人的联系方式。
业主转让或者出租物业时，应当将临时管理规约、管理规约、物业服务收费标准等事项告知受让人或者承租人。产权转让的，转让人应当结清物业服务费，并自转让合同签订之日起三十日内采取书面报告、手机短信、电子邮件等有效方式将转让事项（包括受让人、联系方式等相关信息）告知业主委员会和物业服务企业。物业出租的，出租人应当在租赁合同签订后十日内将承租人及其联系方式、租赁期限、物业服务费交纳的约定等情况书面告知业主委员会和物业服务企业。
除有关国家机关依法调取外，未经业主、物业使用人书面同意，业主委员会、物业服务企业不得向其他单位和个人出售或者提供业主、物业使用人的个人信息。
日数余量 · 「自转让合同签订之日起三十日内」
-/
def check_a557d4ea7abe_49 := remaining .day 30
theorem rule_a557d4ea7abe_49 (used : Nat) :
    (∃ r : Int, check_a557d4ea7abe_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a557d4ea7abe_49 .day 29, check_a557d4ea7abe_49 .day 30, check_a557d4ea7abe_49 .day 31, check_a557d4ea7abe_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第六十二条　建设单位有下列行为之一的，由县（市、区）人民政府物业主管部门依照下列规定处罚：
（一）违反本条例第十二条第一款规定，未按照规定配置必要的物业服务用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
（二）违反本条例第十五条第一款、第三款规定，未将物业服务区域符合业主大会成立条件的情况书面报告物业所在地的街道办事处、乡镇人民政府，或者未按照规定提供有关资料的，责令限期改正；逾期不改正的，处两千元以上一万元以下罚款。
（三）违反本条例第十五条第四款规定，未按照规定交存首次业主大会筹备经费的，责令限期改正；逾期不交存的，处一万元以上五万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a557d4ea7abe_62 := inBand 10000000 50000000
theorem rule_a557d4ea7abe_62 (fen : Nat) :
    check_a557d4ea7abe_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a557d4ea7abe_62 9999999, check_a557d4ea7abe_62 10000000, check_a557d4ea7abe_62 50000000, check_a557d4ea7abe_62 50000001) =
    (false, true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第六十三条　建设单位、物业服务企业违反本条例第三十三条、第三十五条规定，未履行承接查验义务的，由县（市、区）人民政府物业管理主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
建设单位、物业服务企业在前期物业承接查验过程中恶意串通、弄虚作假，侵害业主利益的，由县（市、区）人民政府物业管理主管部门处五万元以上二十万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a557d4ea7abe_63 := inBand 1000000 10000000
theorem rule_a557d4ea7abe_63 (fen : Nat) :
    check_a557d4ea7abe_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a557d4ea7abe_63 999999, check_a557d4ea7abe_63 1000000, check_a557d4ea7abe_63 10000000, check_a557d4ea7abe_63 10000001) =
    (false, true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第六十四条　建设单位或者物业服务企业违反本条例第三十条、第三十五条第一款、第三十七条第三款、第四十二条第二款规定，未按照规定将相关资料报送备案的，由县（市、区）人民政府物业管理主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a557d4ea7abe_64 := inBand 500000 1000000
theorem rule_a557d4ea7abe_64 (fen : Nat) :
    check_a557d4ea7abe_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a557d4ea7abe_64 499999, check_a557d4ea7abe_64 500000, check_a557d4ea7abe_64 1000000, check_a557d4ea7abe_64 1000001) =
    (false, true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第六十五条　物业服务企业违反本条例第四十六条第一款第一项规定，未持续公示收费项目、收费标准等内容的，由市场监督管理部门依法予以查处。
物业服务企业违反本条例第四十六条第一款第二项、第四项和第五项规定，未履行相关公示义务或者公示信息失实的，由物业管理主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_a557d4ea7abe_65 := inBand 500000 1000000
theorem rule_a557d4ea7abe_65 (fen : Nat) :
    check_a557d4ea7abe_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_a557d4ea7abe_65 499999, check_a557d4ea7abe_65 500000, check_a557d4ea7abe_65 1000000, check_a557d4ea7abe_65 1000001) =
    (false, true, true, false) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第六十六条　业主或者物业使用人违反本条例第五十一条第一款规定，给他人造成损失的，依法承担民事责任。有下列情形之一的，由相关行政主管部门按照下列规定进行查处：
（一）违反第一项、第二项、第三项、第五项、第十项、第十一项、第十二项规定的，由城市管理主管部门依法查处；
（二）违反第四项、第六项规定的，由物业管理主管部门依法查处；
（三）违反第七项、第八项规定的，由公安机关依法查处；
（四）违反第九项规定的，由消防救援机构依法查处。
任一情形 · 「有下列情形之一的，由相关行政主管部门按照下列规定进行查处：」
-/
def check_a557d4ea7abe_66 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a557d4ea7abe_66 (x1 x2 x3 x4 : Bool) :
    check_a557d4ea7abe_66 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a557d4ea7abe_66, and_assoc]
example : (check_a557d4ea7abe_66 false false false false, check_a557d4ea7abe_66 false false false true, check_a557d4ea7abe_66 true false false false) =
    (false, true, true) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第二十四条　禁止下列影响城市环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物；
（二）宠物携带人不即时清除宠物在道路以及其他公共场所产生的粪便；
（三）踩踏或者污损候车亭、宣传栏、值勤岗亭、报刊亭、电话亭、休息椅、体育锻炼器材等公共设施；
（四）在城市绿地、住宅小区等公共区域内种植蔬菜、饲养家畜家禽；
（五）高空抛撒废弃物，乱排放污水、粪便，乱扔动物尸体；
（六）在城市露天场所或者垃圾收集容器内焚烧物品；
（七）在主要街道和重点区域沿街游丧、抛撒冥纸、焚烧祭品、燃放鞭炮；
（八）其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响城市环境卫生的行为：」
-/
def check_8c7b31f3f7b5_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8c7b31f3f7b5_24 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8c7b31f3f7b5_24 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8c7b31f3f7b5_24, and_assoc]
example : (check_8c7b31f3f7b5_24 false false false false false false false false, check_8c7b31f3f7b5_24 false false false false false false false true, check_8c7b31f3f7b5_24 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第三十八条　市容和环境卫生责任区责任人不履行本条例第十一条规定的责任区义务的，由市容和环境卫生主管部门责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8c7b31f3f7b5_38 := inBand 20000 200000
theorem rule_8c7b31f3f7b5_38 (fen : Nat) :
    check_8c7b31f3f7b5_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8c7b31f3f7b5_38 19999, check_8c7b31f3f7b5_38 20000, check_8c7b31f3f7b5_38 200000, check_8c7b31f3f7b5_38 200001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第三十九条　违反本条例第十三条第三款规定，在主要街道和重点区域临街建筑物、构筑物的外立面、屋顶、阳台外、窗外、平台、外走廊，堆放、悬挂、安装有碍市容的物品的，由市容和环境卫生主管部门责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8c7b31f3f7b5_39 := inBand 20000 200000
theorem rule_8c7b31f3f7b5_39 (fen : Nat) :
    check_8c7b31f3f7b5_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8c7b31f3f7b5_39 19999, check_8c7b31f3f7b5_39 20000, check_8c7b31f3f7b5_39 200000, check_8c7b31f3f7b5_39 200001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十条　违反本条例第十五条第一款、第二款、第三款规定，影响市容和环境卫生的，由市容和环境卫生主管部门责令改正；拒不改正的，对单位处五百元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
违反本条例第十五条第四款规定，占用城市道路、公共场所堆放废品或者从事有碍市容的经营活动的，由市容和环境卫生主管部门责令限期改正；逾期未改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_8c7b31f3f7b5_40 := inBand 50000 200000
theorem rule_8c7b31f3f7b5_40 (fen : Nat) :
    check_8c7b31f3f7b5_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8c7b31f3f7b5_40 49999, check_8c7b31f3f7b5_40 50000, check_8c7b31f3f7b5_40 200000, check_8c7b31f3f7b5_40 200001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十一条　违反本条例第十七条规定，超出门、窗进行店外经营、作业或者展示商品以及在店外安装附属设施的，由市容和环境卫生主管部门责令限期改正；逾期未改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8c7b31f3f7b5_41 := inBand 20000 100000
theorem rule_8c7b31f3f7b5_41 (fen : Nat) :
    check_8c7b31f3f7b5_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8c7b31f3f7b5_41 19999, check_8c7b31f3f7b5_41 20000, check_8c7b31f3f7b5_41 100000, check_8c7b31f3f7b5_41 100001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十二条　违反本条例第十九条第二款规定，擅自设置大型户外广告，影响市容的，由市容和环境卫生主管部门责令限期拆除，并处二千元以上一万元以下罚款。
违反前款规定，逾期未拆除的，依法强制拆除。
违反本条例第十九条第三款规定，户外广告影响市容的，由市容和环境卫生主管部门责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8c7b31f3f7b5_42 := inBand 200000 1000000
theorem rule_8c7b31f3f7b5_42 (fen : Nat) :
    check_8c7b31f3f7b5_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8c7b31f3f7b5_42 199999, check_8c7b31f3f7b5_42 200000, check_8c7b31f3f7b5_42 1000000, check_8c7b31f3f7b5_42 1000001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十四条　违反本条例第二十一条第一款第二项、第四项、第六项规定，影响市容和环境卫生的，由市容和环境卫生主管部门责令限期改正，并处一万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款。逾期未改正的，责令停工整治。
违反本条例第二十一条第一款第五项规定，将渣土、泥浆等废弃物直接排入城市市政设施管网的，由市容和环境卫生主管部门责令停止违法行为，限期采取治理措施，给予警告；造成严重后果的，处十万元以上五十万元以下罚款；逾期不采取治理措施的，市容和环境卫生主管部门可以指定有治理能力的单位代为治理，所需费用由当事人承担；造成损失的，依法承担赔偿责任。
违反本条例第二十一条第二款规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，影响市容和环境卫生的，由市容和环境卫生主管部门依照本条第一款规定予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8c7b31f3f7b5_44 := inBand 1000000 5000000
theorem rule_8c7b31f3f7b5_44 (fen : Nat) :
    check_8c7b31f3f7b5_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c7b31f3f7b5_44 999999, check_8c7b31f3f7b5_44 1000000, check_8c7b31f3f7b5_44 5000000, check_8c7b31f3f7b5_44 5000001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十五条　违反本条例第二十二条规定，闲置用地的临街面未规范设置隔离设施，影响市容和环境卫生的，由市容和环境卫生主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8c7b31f3f7b5_45 := inBand 1000000 5000000
theorem rule_8c7b31f3f7b5_45 (fen : Nat) :
    check_8c7b31f3f7b5_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c7b31f3f7b5_45 999999, check_8c7b31f3f7b5_45 1000000, check_8c7b31f3f7b5_45 5000000, check_8c7b31f3f7b5_45 5000001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十六条　违反本条例第二十三条规定，新建架空管线设施不符合城市容貌标准以及架空管线设施弃用后不按规定拆除的，由市容和环境卫生主管部门责令限期拆除；拒不拆除的，并处一千元以上一万元以下罚款。
违反前款规定，逾期未拆除的，依法强制拆除。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8c7b31f3f7b5_46 := inBand 100000 1000000
theorem rule_8c7b31f3f7b5_46 (fen : Nat) :
    check_8c7b31f3f7b5_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8c7b31f3f7b5_46 99999, check_8c7b31f3f7b5_46 100000, check_8c7b31f3f7b5_46 1000000, check_8c7b31f3f7b5_46 1000001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十七条　违反本条例第二十四条第一项至第三项规定，影响市容和环境卫生的，由市容和环境卫生主管部门责令限期改正，处二十元以上一百元以下罚款。
违反本条例第二十四条第四项规定，影响市容和环境卫生的，由市容和环境卫生主管部门责令限期处理或者予以没收，处二十元以上一百元以下罚款。
违反本条例第二十四条第五项规定的，由市容和环境卫生主管部门责令限期改正，处二百元以上二千元以下罚款。
违反本条例第二十四条第六项规定的，按照《中华人民共和国大气污染防治法》有关规定处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_8c7b31f3f7b5_47 := inBand 20000 200000
theorem rule_8c7b31f3f7b5_47 (fen : Nat) :
    check_8c7b31f3f7b5_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_8c7b31f3f7b5_47 19999, check_8c7b31f3f7b5_47 20000, check_8c7b31f3f7b5_47 200000, check_8c7b31f3f7b5_47 200001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十九条　违反本条例第二十七条第一款规定，损坏环境卫生设施的，由市容和环境卫生主管部门责令恢复原状或者补建；拒不恢复原状或者补建的，按照重置价格赔偿损失，并处重置价格一倍以上三倍以下罚款。
违反本条例第二十七条第二款规定，擅自关闭、闲置或者拆除环境卫生处置设施、场所的，由市容和环境卫生主管部门责令停止违法行为，限期改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8c7b31f3f7b5_49 := inBand 1000000 10000000
theorem rule_8c7b31f3f7b5_49 (fen : Nat) :
    check_8c7b31f3f7b5_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8c7b31f3f7b5_49 999999, check_8c7b31f3f7b5_49 1000000, check_8c7b31f3f7b5_49 10000000, check_8c7b31f3f7b5_49 10000001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第五十条　违反本条例第二十九条和第三十一条规定，随意倾倒、抛洒或者堆放垃圾的，由市容和环境卫生主管部门责令限期改正，给予警告，并对单位处五千元以上五万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8c7b31f3f7b5_50 := inBand 500000 5000000
theorem rule_8c7b31f3f7b5_50 (fen : Nat) :
    check_8c7b31f3f7b5_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8c7b31f3f7b5_50 499999, check_8c7b31f3f7b5_50 500000, check_8c7b31f3f7b5_50 5000000, check_8c7b31f3f7b5_50 5000001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第五十一条　违反本条例第三十二条第一款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由县（市、区）人民政府确定的监督管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第三十二条第二款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由县（市、区）人民政府确定的监督管理部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
违反本条例第三十二条第三款规定，在县（市、区）人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由县（市、区）人民政府确定的监督管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_8c7b31f3f7b5_51 := inBand 500000 5000000
theorem rule_8c7b31f3f7b5_51 (fen : Nat) :
    check_8c7b31f3f7b5_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8c7b31f3f7b5_51 499999, check_8c7b31f3f7b5_51 500000, check_8c7b31f3f7b5_51 5000000, check_8c7b31f3f7b5_51 5000001) =
    (false, true, true, false) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第五十二条　违反本条例第三十四条规定，未采取密闭、覆盖或者其他有效措施，导致物料泄漏、遗撒或者飞扬，造成道路污染和扬尘污染的，由市容和环境卫生主管部门责令立即清除，处二千元以上二万元以下的罚款。拒不清除的，运输车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8c7b31f3f7b5_52 := inBand 200000 2000000
theorem rule_8c7b31f3f7b5_52 (fen : Nat) :
    check_8c7b31f3f7b5_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8c7b31f3f7b5_52 199999, check_8c7b31f3f7b5_52 200000, check_8c7b31f3f7b5_52 2000000, check_8c7b31f3f7b5_52 2000001) =
    (false, true, true, false) := by decide

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文
第二十七条　违反本条例第十五条第一款规定，未建立工业固体废物管理台账并如实记录的，由生态环境主管部门责令限期改正，处以罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。涉及一般工业固体废物的，处五万元以上二十万元以下的罚款；涉及工业危险废物的，处十万元以上一百万元以下的罚款。
违反本条例第十五条第二款规定，未如实申报工业危险废物有关资料的，由生态环境主管部门责令限期改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_eae65785ef36_27 := inBand 5000000 20000000
theorem rule_eae65785ef36_27 (fen : Nat) :
    check_eae65785ef36_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_eae65785ef36_27 4999999, check_eae65785ef36_27 5000000, check_eae65785ef36_27 20000000, check_eae65785ef36_27 20000001) =
    (false, true, true, false) := by decide

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文
第三十三条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_eae65785ef36_33 := reached 20250301
theorem rule_eae65785ef36_33 (d : Nat) (h : check_eae65785ef36_33 d) (later : Nat) (le : d ≤ later) :
    check_eae65785ef36_33 later := reached_later h le
example : ¬ check_eae65785ef36_33 20250228 ∧ check_eae65785ef36_33 20250301 := by
  unfold check_eae65785ef36_33 reached
  decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第十六条　任何单位和个人不得有下列行为：
（一）未经批准新建、迁建、改建、扩建殡葬设施；
（二）倒买倒卖公墓墓位、骨灰堂格位；
（三）未经批准将公益性公墓、骨灰堂变更为经营性公墓、骨灰堂；
（四）使用财政性资金、无偿取得的建设用地建设经营性公墓、骨灰堂；
（五）建立或者恢复宗族墓地和活人墓；
（六）在公墓以外的区域建造坟墓；
（七）擅自重建、扩建、硬化处理公墓区域以外的已有坟墓；
（八）法律、法规规定的其他禁止行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_2015f1aeed8e_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2015f1aeed8e_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2015f1aeed8e_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2015f1aeed8e_16, and_assoc]
example : (check_2015f1aeed8e_16 false false false false false false false false, check_2015f1aeed8e_16 false false false false false false false true, check_2015f1aeed8e_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文
第四十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_2015f1aeed8e_44 := reached 20220101
theorem rule_2015f1aeed8e_44 (d : Nat) (h : check_2015f1aeed8e_44 d) (later : Nat) (le : d ≤ later) :
    check_2015f1aeed8e_44 later := reached_later h le
example : ¬ check_2015f1aeed8e_44 20211231 ∧ check_2015f1aeed8e_44 20220101 := by
  unfold check_2015f1aeed8e_44 reached
  decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第三十九条　各级人民政府及其负有水库水质保护监督管理职责的部门违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违法实施行政许可、行政强制、行政处罚的；
（二）篡改、伪造或者指使篡改、伪造水质监测数据的；
（三）对污染和破坏水库水质违法行为进行包庇的，发现或者接到举报未及时进行查处的；
（四）将水库水质保护有关资金截留或者挪作他用的；
（五）不依法履行监督管理职责的其他违法行为。
任一情形 · 「各级人民政府及其负有水库水质保护监督管理职责的部门违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_63b72d68c5c6_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_63b72d68c5c6_39 (x1 x2 x3 x4 x5 : Bool) :
    check_63b72d68c5c6_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_63b72d68c5c6_39, and_assoc]
example : (check_63b72d68c5c6_39 false false false false false, check_63b72d68c5c6_39 false false false false true, check_63b72d68c5c6_39 true false false false false) =
    (false, true, true) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十一条　违反本条例规定，在水库水域毒鱼、电鱼、炸鱼，以及使用其他禁用的渔具、捕捞方法进行捕捞的，由渔业主管部门没收渔获物和违法所得，处五千元以上五万元以下罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_63b72d68c5c6_41 := inBand 500000 5000000
theorem rule_63b72d68c5c6_41 (fen : Nat) :
    check_63b72d68c5c6_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_63b72d68c5c6_41 499999, check_63b72d68c5c6_41 500000, check_63b72d68c5c6_41 5000000, check_63b72d68c5c6_41 5000001) =
    (false, true, true, false) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十二条　违反本条例规定，有下列行为之一的，由生态环境主管部门或者其他有关部门责令停止违法行为，限期采取治理措施，消除污染；逾期不采取治理措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（二）向水库水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（三）在水库最高水位线以下的滩地和岸坡堆放、存贮、填埋废弃物或者其他污染物的；
（四）向水体排放油类、酸液、碱液和剧毒废液；
（五）向水体排放、倾倒含有高、中放射性物质的废水和放射性固体废弃物；
（六）将含汞、镉、砷、铬、铅、氰化物、黄磷等可溶性剧毒物品及其废渣向水库水体排放、倾倒或者直接埋入地下。
有前款第一项、第二项、第三项行为之一的，处二万元以上十万元以下的罚款；有前款第四项、第五项、第六项行为之一的，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_63b72d68c5c6_42 := inBand 2000000 10000000
theorem rule_63b72d68c5c6_42 (fen : Nat) :
    check_63b72d68c5c6_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_63b72d68c5c6_42 1999999, check_63b72d68c5c6_42 2000000, check_63b72d68c5c6_42 10000000, check_63b72d68c5c6_42 10000001) =
    (false, true, true, false) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十三条　违反本条例规定，未经生态环境主管部门审查同意，擅自设置排污口的，由生态环境主管部门责令限期拆除，处五万元以上十万元以下的罚款；逾期不拆除的，强制拆除，处十万元以上五十万元以下的罚款；情节严重的，可以责令停产整治。
违反本条例规定，以逃避监管的方式向水库水体违法排放水污染物的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_63b72d68c5c6_43 := inBand 5000000 10000000
theorem rule_63b72d68c5c6_43 (fen : Nat) :
    check_63b72d68c5c6_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_63b72d68c5c6_43 4999999, check_63b72d68c5c6_43 5000000, check_63b72d68c5c6_43 10000000, check_63b72d68c5c6_43 10000001) =
    (false, true, true, false) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十五条　违反本条例规定，向水库水体投放无机肥、有机肥、生物复合肥、动物性饲料或者畜禽粪便等进行水产养殖的，由渔业主管部门责令改正；造成水库水体严重污染的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_63b72d68c5c6_45 := inBand 1000000 5000000
theorem rule_63b72d68c5c6_45 (fen : Nat) :
    check_63b72d68c5c6_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_63b72d68c5c6_45 999999, check_63b72d68c5c6_45 1000000, check_63b72d68c5c6_45 5000000, check_63b72d68c5c6_45 5000001) =
    (false, true, true, false) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十六条　违反本条例规定，在水库水质保护区范围内建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报本级人民政府批准，责令拆除或关闭。
违反本条例规定，未建设污染防治配套设施或者自行建设的配套设施不合格，也未委托他人对畜禽养殖废弃物进行综合利用和无害化处理，畜禽养殖场、养殖小区即投入生产、使用，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令停止生产或者使用，可以处一万元以上五万元以下罚款；造成严重后果的，可以处五万元以上十万元以下罚款。
违反本条例规定，未经无害化处理直接排放畜禽养殖废弃物的，由生态环境主管部门责令限期治理，可以处一万元以上五万元以下罚款。生态环境主管部门作出限期治理决定后，应当会同农业农村等有关主管部门对整改措施的落实情况及时进行核查，并向社会公开核查结果。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_63b72d68c5c6_46 := inBand 3000000 10000000
theorem rule_63b72d68c5c6_46 (fen : Nat) :
    check_63b72d68c5c6_46 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_63b72d68c5c6_46 2999999, check_63b72d68c5c6_46 3000000, check_63b72d68c5c6_46 10000000, check_63b72d68c5c6_46 10000001) =
    (false, true, true, false) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十七条　违反本条例规定的，在水库水域航行、停泊、作业的船舶，未按照国家有关规范、标准配置防污染设备、器材，或者未持有合法有效的防止水域环境污染的证书与文书的，由海事管理机构、渔业主管部门按照职责分工责令限期改正，处二千元以上二万元以下的罚款；逾期不改正的，责令船舶临时停航。
违反本条例规定，在水库水域航行、停泊、作业的船舶向水库水体倾倒船舶垃圾或者排放船舶的残油、废油的，船舶及有关作业单位从事有污染风险的作业活动，未按照有关法律、法规和标准采取污染防治措施的，由海事管理机构、渔业主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，海事管理机构、渔业主管部门按照职责分工可以指定有治理能力的单位代为治理，所需费用由船舶承担。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_63b72d68c5c6_47 := inBand 200000 2000000
theorem rule_63b72d68c5c6_47 (fen : Nat) :
    check_63b72d68c5c6_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_63b72d68c5c6_47 199999, check_63b72d68c5c6_47 200000, check_63b72d68c5c6_47 2000000, check_63b72d68c5c6_47 2000001) =
    (false, true, true, false) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十八条　违反本条例规定，水库库区周边企业事业单位不按照规定制定水污染事故的应急方案，或者水污染事故发生后，未及时启动水污染事故的应急方案，采取有关应急措施的，由生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_63b72d68c5c6_48 := inBand 2000000 10000000
theorem rule_63b72d68c5c6_48 (fen : Nat) :
    check_63b72d68c5c6_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_63b72d68c5c6_48 1999999, check_63b72d68c5c6_48 2000000, check_63b72d68c5c6_48 10000000, check_63b72d68c5c6_48 10000001) =
    (false, true, true, false) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文
第六十三条　本市地方性法规明确要求本市有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定，地方性法规对配套的具体规定制定期限另有规定的，从其规定。规定公布后的三十日内报常务委员会备案。
有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
日数余量 · 「三十日内」
-/
def check_66c67b599b06_63 := remaining .day 30
theorem rule_66c67b599b06_63 (used : Nat) :
    (∃ r : Int, check_66c67b599b06_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_66c67b599b06_63 .day 29, check_66c67b599b06_63 .day 30, check_66c67b599b06_63 .day 31, check_66c67b599b06_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文
第四十三条　违反本条例第二十八条第六项规定的，由安福武功山管委会责令改正；拒不改正的，处五十元以上五百元以下罚款。
违反本条例第二十八条第十项规定的，由安福武功山管委会责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1c5f80e3536d_43 := inBand 5000 50000
theorem rule_1c5f80e3536d_43 (fen : Nat) :
    check_1c5f80e3536d_43 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1c5f80e3536d_43 4999, check_1c5f80e3536d_43 5000, check_1c5f80e3536d_43 50000, check_1c5f80e3536d_43 50001) =
    (false, true, true, false) := by decide

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文
第四十四条　违反本条例[第二十九条]{.mark}规定,在吉安武功山景区内从事禁止范围以外的建设活动,未经安福武功山管委会审核的,由安福武功山管委会责令停止建设、限期拆除,对个人处二万元以上五万元以下罚款,对单位处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_1c5f80e3536d_44 := inBand 2000000 5000000
theorem rule_1c5f80e3536d_44 (fen : Nat) :
    check_1c5f80e3536d_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_1c5f80e3536d_44 1999999, check_1c5f80e3536d_44 2000000, check_1c5f80e3536d_44 5000000, check_1c5f80e3536d_44 5000001) =
    (false, true, true, false) := by decide

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文
第四十五条　违反本条例[第三十条]{.mark}规定,未经安福武功山管委会审核,在吉安武功山景区内进行下列活动的,由安福武功山管委会责令停止违法行为、限期恢复原状或者采取其他补救措施,没收违法所得,并处五万元以上十万元以下罚款;情节严重的,并处十万元以上二十万元以下罚款:
（一）设置、张贴商业广告的;
（二）举办大型游乐等活动的;
（三）改变水资源、水环境自然状态的活动的;
（四）其他影响生态和景观的活动。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1c5f80e3536d_45 := inBand 5000000 10000000
theorem rule_1c5f80e3536d_45 (fen : Nat) :
    check_1c5f80e3536d_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1c5f80e3536d_45 4999999, check_1c5f80e3536d_45 5000000, check_1c5f80e3536d_45 10000000, check_1c5f80e3536d_45 10000001) =
    (false, true, true, false) := by decide

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文
第四十六条　违反本条例[第二十五条第二款]{.mark}规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由安福武功山管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，[并]{.mark}处二万元以上十万元以下罚款;逾期未恢复原状或者采取有效措施的，由安福武功山管委会责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_1c5f80e3536d_46 := inBand 2000000 10000000
theorem rule_1c5f80e3536d_46 (fen : Nat) :
    check_1c5f80e3536d_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_1c5f80e3536d_46 1999999, check_1c5f80e3536d_46 2000000, check_1c5f80e3536d_46 10000000, check_1c5f80e3536d_46 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
