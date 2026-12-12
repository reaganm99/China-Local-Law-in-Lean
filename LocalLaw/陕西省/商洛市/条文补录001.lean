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

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第十九条　筹备组应当依法履行下列职责：
（一）确定召开首次业主大会会议的时间、地点、形式和内容；
（二）拟定管理规约草案和业主大会议事规则草案；
（三）确认业主身份，制作业主名册，确定业主在首次业主大会会议上的投票权数；
（四）拟定业主委员会选举办法；
（五）提出业主委员会成员候选人名单；
（六）召开首次业主大会会议的其他筹备工作。
业主大会筹备组应当在首次业主大会会议召开十五日前将前款内容在物业服务区域内显著位置公告，公告时间不少于七日。业主对公告内容有异议的，应当在公告期间以书面形式向筹备组提出意见，筹备组应当自收到书面意见之日起七日内集体讨论决定是否采纳并予以书面答复。
业主大会筹备组应当自成立之日起九十日内，组织召开首次业主大会会议，并选举产生业主委员会。因特殊情况未能在九十日内组织召开首次业主大会会议的，可以延长三十日。
日数余量 · 「自收到书面意见之日起七日内」
-/
def check_fce4f4cb8ec2_19 := remaining .day 7
theorem rule_fce4f4cb8ec2_19 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fce4f4cb8ec2_19 .day 6, check_fce4f4cb8ec2_19 .day 7, check_fce4f4cb8ec2_19 .day 8, check_fce4f4cb8ec2_19 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第二十三条　业主委员会是业主大会的执行机构，由业主大会在全体业主中依法选举产生，按照有关法律、法规规定和业主大会议事规则约定履行工作职责，向业主大会负责并报告工作，受业主大会和业主监督。
业主委员会应当自选举产生之日起三十日内，持管理规约、业主大会议事规则、业主大会会议记录和会议决定、业主委员会成员名单及其基本情况，向物业所在地的镇人民政府或者街道办事处及县（区）物业管理行政主管部门备案，并持备案回执向公安机关申请刻制业主大会印章和业主委员会印章。
业主委员会由委员单数组成。委员每届任期一般为三年，可连选连任。业主委员会主任、副主任在业主委员会委员中推举产生。业主委员会委员不得委托其他人出席业主委员会会议。
业主委员会会议应当有过半数成员出席，未出席会议的成员可以以书面形式、书面委托代理人或者通过业主决策网络信息系统等方式参与表决；业主委员会会议作出决定须经成员半数以上表决同意。
业主委员会会议应当制作书面记录并存档。业主委员会会议作出的决定，应当由全体参会成员签字确认，并自决定作出之日起三日内在物业服务区域内显著位置公示不少于十五天。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_fce4f4cb8ec2_23 := remaining .day 30
theorem rule_fce4f4cb8ec2_23 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fce4f4cb8ec2_23 .day 29, check_fce4f4cb8ec2_23 .day 30, check_fce4f4cb8ec2_23 .day 31, check_fce4f4cb8ec2_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第二十六条　业主委员会成员有下列情形之一的，经业主共同决定，其业主委员会成员资格终止：
（一）不履行业主委员会成员职责或者无正当理由三次缺席业主委员会会议的；
（二）不履行业主义务、不遵守管理规约情节严重的；
（三）违反本条例第二十五条规定的；
（四）自行提出辞呈的；
（五）本人、配偶及其近亲属在本物业服务区域的物业服务企业任职的；
（六）其他原因不宜担任业主委员会成员的。
任一情形 · 「业主委员会成员有下列情形之一的，经业主共同决定，其业主委员会成员资格终止：」
-/
def check_fce4f4cb8ec2_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fce4f4cb8ec2_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fce4f4cb8ec2_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fce4f4cb8ec2_26, and_assoc]
example : (check_fce4f4cb8ec2_26 false false false false false false, check_fce4f4cb8ec2_26 false false false false false true, check_fce4f4cb8ec2_26 true false false false false false) =
    (false, true, true) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第二十八条　业主委员会任期届满三个月前，应当书面向镇人民政府或者街道办事处报告，并在其指导下召开业主大会进行换届选举。
业主委员会在规定时间内不组织换届选举的，镇人民政府或者街道办事处应当责令其限期组织换届选举；逾期仍不组织的，由镇人民政府或者街道办事处在社区居民委员会或者村民委员会的协助下，组织换届选举工作。
业主委员会不能正常开展工作的，在物业管理行政主管部门指导下，由镇人民政府或者街道办事处组织，社区居民委员会或者村民委员会协助，召开业主大会临时会议，对业主委员会进行改选、换届，选举产生新的业主委员会。
原业主委员会应当在新一届业主委员会成立后十日内将其保管的有关财务账簿凭证、档案等文件资料、印章及其他属于全体业主所有的财物移交新一届业主委员会，并做好交接工作。逾期不移交的，新一届业主委员会可以请求镇人民政府或者街道办事处督促移交。
日数余量 · 「十日内」
-/
def check_fce4f4cb8ec2_28 := remaining .day 10
theorem rule_fce4f4cb8ec2_28 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_fce4f4cb8ec2_28 .day 9, check_fce4f4cb8ec2_28 .day 10, check_fce4f4cb8ec2_28 .day 11, check_fce4f4cb8ec2_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第二十九条　住宅小区有下列情形之一的，业主可以申请组建物业管理委员会：
（一）业主大会筹备组未能在本条例第十九条规定的期限内召开业主大会会议的；
（二）具备成立业主大会条件，但因其他原因未成立的；
（三）不具备成立业主大会条件的；
（四）已召开首次业主大会，但未能选举产生业主委员会的。
任一情形 · 「住宅小区有下列情形之一的，业主可以申请组建物业管理委员会：」
-/
def check_fce4f4cb8ec2_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_fce4f4cb8ec2_29 (x1 x2 x3 x4 : Bool) :
    check_fce4f4cb8ec2_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_fce4f4cb8ec2_29, and_assoc]
example : (check_fce4f4cb8ec2_29 false false false false, check_fce4f4cb8ec2_29 false false false true, check_fce4f4cb8ec2_29 true false false false) =
    (false, true, true) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第三十一条　物业管理委员会应当依法履行职责，依照法律、法规的规定，就住宅小区共同管理事项征求全体业主意见，形成业主共同决定。
已召开业主大会并选举产生业主委员会，或者因物业服务区域调整、房屋灭失等原因物业管理委员会无存续必要的，镇人民政府或者街道办事处应当在该事由发生之日起三十日内解散物业管理委员会，并在物业服务区域内显著位置公示。
日数余量 · 「三十日内」
-/
def check_fce4f4cb8ec2_31 := remaining .day 30
theorem rule_fce4f4cb8ec2_31 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fce4f4cb8ec2_31 .day 29, check_fce4f4cb8ec2_31 .day 30, check_fce4f4cb8ec2_31 .day 31, check_fce4f4cb8ec2_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第四十一条　建设单位应当在销售物业之前，按照省建设行政主管部门制发的示范文本制定临时管理规约。临时管理规约应当包括下列内容：
（一）业主定期交纳前期物业服务费用的时间、标准和方式；
（二）业主对物业专有部分使用以及出租等规定；
（三）建设单位履行监督物业服务企业服务质量的义务；
（四）建设单位对物业服务企业服务质量的评估标准和评估办法等；
（五）建设单位更换前期物业服务企业的条件；
（六）物业屋面、外墙、门窗及户外设施保洁和装修规则；
（七）业主共有部分的使用和维护规则；
（八）共用部位、共用设施设备产生的供水、供电、供气、供热等费用的分担方式；
（九）维护物业服务区域公共秩序的权利和义务；
（十）违反临时管理规约应当承担的责任；
（十一）与住宅物业管理有关的其他事项。
临时管理规约不得侵害物业买受人的合法权益。
建设单位应当在房屋销售时将临时管理规约向房屋买受人明示，并予以说明。
物业买受人在与建设单位签订物业买卖合同时，应当对遵守临时管理规约予以书面承诺。
临时管理规约应当自前期物业服务合同签订之日起十五日内，报物业所在地县（区）物业管理行政主管部门备案，并在销售场所公示。
物业买受人认为临时管理规约侵害其合法权益的，可以申请县（区）物业管理行政主管部门处理，县（区）物业管理行政主管部门应当在三个工作日内反馈处理结果。
日数余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def check_fce4f4cb8ec2_41 := remaining .day 15
theorem rule_fce4f4cb8ec2_41 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fce4f4cb8ec2_41 .day 14, check_fce4f4cb8ec2_41 .day 15, check_fce4f4cb8ec2_41 .day 16, check_fce4f4cb8ec2_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第四十二条　建设单位和物业服务企业办理物业承接手续时，应当在县（区）物业管理行政主管部门和镇人民政府或者街道办事处的监督下，共同对物业服务区域的共有部分、共用设施设备进行承接查验，并公开承接查验结果。物业服务企业应当将共有部分、共用设施设备的数量以及质量不符合约定或者规定的情形，书面通知建设单位，建设单位应当及时处理并组织物业服务企业复验。复验仍与竣工验收资料不符的，不得承接。
办理物业管理交接查验手续时，建设单位应当向物业服务企业移交下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）设施设备的安装、使用和维护保养等技术资料；
（三）建筑物及其附属设施质量保修文件和使用说明文件；
（四）物业服务区域划分的相关文件；
（五）物业服务所必需的其他资料。
建筑物及其附属设施已投入使用，上述资料未移交的，应当及时移交；资料不全的，应当补齐。
物业服务企业应当自物业交接后三十日内，将上述资料向县（区）物业管理行政主管部门备案。
物业服务企业应当在前期物业服务合同终止时将上述资料及时移交业主委员会或者物业管理委员会。
日数余量 · 「三十日内」
-/
def check_fce4f4cb8ec2_42 := remaining .day 30
theorem rule_fce4f4cb8ec2_42 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fce4f4cb8ec2_42 .day 29, check_fce4f4cb8ec2_42 .day 30, check_fce4f4cb8ec2_42 .day 31, check_fce4f4cb8ec2_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第四十四条　业主委员会应当与选聘的物业服务企业签订书面物业服务合同。物业服务合同应当包括以下主要内容：
（一）物业的基本情况；
（二）物业管理服务事项和服务标准要求；
（三）物业管理服务费、停车费等收费标准和收取办法；
（四）委托方和受托方的权利义务；
（五）物业服务用房；
（六）物业的养护和维修要求；
（七）专项维修资金的管理与使用；
（八）合同的期限、变更和解除；
（九）合同终止时物业资料、财物的移交方式；
（十）违约责任及解决纠纷的途径；
（十一）双方当事人约定的其他事项。
物业服务企业公开作出的有利于业主的服务承诺，视为物业服务合同的组成部分。
物业服务合同参照省建设行政主管部门制定的合同示范文本。
物业服务企业应当自与业主委员会签订合同之日起十五日内，将物业服务合同报物业所在地的县（区）物业管理行政主管部门备案。
物业服务企业应当按合同约定提供服务，不得以通知、声明、告示等方式作出对业主不公平、不合理的规定，或者减轻、免除其损害业主合法权益应当承担的责任。
日数余量 · 「自与业主委员会签订合同之日起十五日内」
-/
def check_fce4f4cb8ec2_44 := remaining .day 15
theorem rule_fce4f4cb8ec2_44 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fce4f4cb8ec2_44 .day 14, check_fce4f4cb8ec2_44 .day 15, check_fce4f4cb8ec2_44 .day 16, check_fce4f4cb8ec2_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第五十条　物业服务企业不得有下列行为：
（一）擅自改变物业服务用房和共用部位、场地以及共用设施设备的用途；
（二）擅自利用物业共用部位、场地和共用设施设备进行经营；
（三）物业服务合同终止时，拒不退出或者不按照规定移交物业服务用房和有关财物、资料；
（四）擅自退出物业服务区域等不履行物业服务合同的行为；
（五）泄露业主信息；
（六）对业主、业主委员会委员进行恶意骚扰，采取暴力行为或者打击报复；
（七）擅自停水停电；
（八）其他严重损害业主权益的行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_fce4f4cb8ec2_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fce4f4cb8ec2_50 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fce4f4cb8ec2_50 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fce4f4cb8ec2_50, and_assoc]
example : (check_fce4f4cb8ec2_50 false false false false false false false false, check_fce4f4cb8ec2_50 false false false false false false false true, check_fce4f4cb8ec2_50 true false false false false false false false) =
    (false, true, true) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第五十四条　物业服务合同期限届满九十日前，业主委员会或者物业管理委员会应当组织业主共同决定选聘或者续聘物业服务企业。
决定续聘的，业主委员会或者物业管理委员会应当在物业服务合同期限届满前与物业服务企业续签物业服务合同。决定选聘新的物业服务企业的，应当提前六十日书面通知原物业服务企业；原物业服务企业应当在物业服务合同终止之日起十五日内退出物业服务区域。合同对通知期限另有约定的除外。
物业服务企业决定不再续签物业服务合同的，应当在物业服务合同期限届满九十日前书面告知业主委员会或者物业管理委员会，合同对通知期限另有约定的除外。
物业服务期限届满后，业主委员会或者物业管理委员会没有依法作出续聘或者另聘物业服务企业的决定，物业服务企业继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。双方当事人可以随时解除不定期物业服务合同，应当提前六十日书面通知对方。
日数余量 · 「十五日内」
-/
def check_fce4f4cb8ec2_54 := remaining .day 15
theorem rule_fce4f4cb8ec2_54 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fce4f4cb8ec2_54 .day 14, check_fce4f4cb8ec2_54 .day 15, check_fce4f4cb8ec2_54 .day 16, check_fce4f4cb8ec2_54 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第五十五条　物业服务企业应当在物业服务合同终止之日起十五日内，在县（区）物业管理行政主管部门和镇人民政府或者街道办事处的监督下，向业主委员会或者物业管理委员会移交下列资料和财物，并配合新的物业服务企业做好交接工作：
（一）业主共有的结余资金；
（二）移交本条例第四十二条第二款规定的相关资料；
（三）移交本条例第四十五条规定的档案和资料；
（四）移交物业管理期间配置的属于业主共有的设施设备；
（五）物业服务用房；
（六）法律、法规规定的其他事项。
物业服务企业不得损坏、隐匿、销毁物业资料和财物。
日数余量 · 「十五日内」
-/
def check_fce4f4cb8ec2_55 := remaining .day 15
theorem rule_fce4f4cb8ec2_55 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fce4f4cb8ec2_55 .day 14, check_fce4f4cb8ec2_55 .day 15, check_fce4f4cb8ec2_55 .day 16, check_fce4f4cb8ec2_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第七十七条　任何单位和个人对违反本条例的行为，可以向县（区）物业管理行政主管部门、物业所在地的镇人民政府或者街道办事处及其他有关单位投诉举报，有关单位应当及时调查核实，并依法处理。
有关单位接到投诉、举报后应当登记，对属于本单位职权范围的事项，应当受理，并在五个工作日内回复办理情况；对不属于本单位职权范围的事项，应当及时移交有权单位。接受移交单位对管辖权有异议的，由物业所在地县（区）人民政府指定管辖，不得再移交。对于十名以上业主联名、业主委员会、居民委员会或者物业服务企业投诉、举报的违法违规行为，有关单位应当于二个工作日内回复是否受理，并按时回复办理情况。
行政执法部门需要进入住宅小区开展执法工作的，物业服务企业、业主委员会、物业管理委员会应当积极配合并提供便利。
工作日数余量 · 「五个工作日内」
-/
def check_fce4f4cb8ec2_77 := remaining .workday 5
theorem rule_fce4f4cb8ec2_77 (used : Nat) :
    (∃ r : Int, check_fce4f4cb8ec2_77 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_fce4f4cb8ec2_77 .workday 4, check_fce4f4cb8ec2_77 .workday 5, check_fce4f4cb8ec2_77 .workday 6, check_fce4f4cb8ec2_77 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第七十八条　违反本条例第三十七条第三款、第六十条第二款规定，建设单位未明示、公示相关信息的，由县（区）物业管理行政主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_fce4f4cb8ec2_78 := inBand 500000 3000000
theorem rule_fce4f4cb8ec2_78 (fen : Nat) :
    check_fce4f4cb8ec2_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fce4f4cb8ec2_78 499999, check_fce4f4cb8ec2_78 500000, check_fce4f4cb8ec2_78 3000000, check_fce4f4cb8ec2_78 3000001) =
    (false, true, true, false) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第七十九条　违反本条例第五十二条规定，物业服务区域内发生重大事件，物业服务企业未及时报告的，由县（区）物业管理行政主管部门给予警告，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_fce4f4cb8ec2_79 := inBand 500000 2000000
theorem rule_fce4f4cb8ec2_79 (fen : Nat) :
    check_fce4f4cb8ec2_79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fce4f4cb8ec2_79 499999, check_fce4f4cb8ec2_79 500000, check_fce4f4cb8ec2_79 2000000, check_fce4f4cb8ec2_79 2000001) =
    (false, true, true, false) := by decide

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第八十条　违反本条例第三十九条规定，建设单位未按规定配备安保设施的，由县（区）公安机关责令限期改正，给予警告，对建设单位处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_fce4f4cb8ec2_80 := inBand 500000 3000000
theorem rule_fce4f4cb8ec2_80 (fen : Nat) :
    check_fce4f4cb8ec2_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_fce4f4cb8ec2_80 499999, check_fce4f4cb8ec2_80 500000, check_fce4f4cb8ec2_80 3000000, check_fce4f4cb8ec2_80 3000001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第六条　村（居）民委员会、物业服务企业、其他物业管理单位应当开展依法养犬、文明养犬和狂犬病防治等宣传，督促养犬人及时进行养犬登记，依法调解因养犬引起的矛盾纠纷，对违法养犬行为予以劝阻、制止，及时向有关养犬管理部门报告，并协助处理。
养犬人应当自养犬之日起五日内告知物业服务企业或者其他物业管理单位。未实施物业管理的，告知养犬地村（居）民委员会。
日数余量 · 「自养犬之日起五日内」
-/
def check_2c9f7054c36e_6 := remaining .day 5
theorem rule_2c9f7054c36e_6 (used : Nat) :
    (∃ r : Int, check_2c9f7054c36e_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_2c9f7054c36e_6 .day 4, check_2c9f7054c36e_6 .day 5, check_2c9f7054c36e_6 .day 6, check_2c9f7054c36e_6 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第十条　养犬实行强制免疫制度。养犬人应当自饲养犬只之日起十五日内、幼犬出生后三个月内、犬只免疫有效期满前携犬到动物诊疗机构或动物防疫机构进行免疫接种狂犬病疫苗。
养犬实行登记制度。养犬人应当自取得犬只免疫证明之日起十五日内向公安机关申请办理养犬登记。未经登记，不得饲养。
日数余量 · 「自饲养犬只之日起十五日内」
-/
def check_2c9f7054c36e_10 := remaining .day 15
theorem rule_2c9f7054c36e_10 (used : Nat) :
    (∃ r : Int, check_2c9f7054c36e_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2c9f7054c36e_10 .day 14, check_2c9f7054c36e_10 .day 15, check_2c9f7054c36e_10 .day 16, check_2c9f7054c36e_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第十一条　个人申请养犬登记的，应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有固定住所；
（三）取得有效的犬只免疫证明；
（四）近三年内无伤害、遗弃犬只行为记录。
全部条件 · 「个人申请养犬登记的，应当符合下列条件：」
-/
def check_2c9f7054c36e_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_2c9f7054c36e_11 (x1 x2 x3 x4 : Bool) :
    check_2c9f7054c36e_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_2c9f7054c36e_11, and_assoc]
example : (check_2c9f7054c36e_11 true true true true, check_2c9f7054c36e_11 true true true false, check_2c9f7054c36e_11 false true true true) =
    (true, false, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第十四条　公安机关应当自收到养犬登记申请之日起五个工作日内对符合条件的犬只予以登记，并自登记之日起十日内发放养犬登记证和犬只标识牌;对不符合条件的，不予登记并说明理由;对超过限养数量的，应当同时告知申请人五日内自行处置或者送至犬只收容救助场所。单位申请养犬登记的，应当进行实地核查。
公安机关在发放养犬登记证时，应当书面告知养犬管理规定。养犬人在领取养犬登记证时，应当签订依法文明养犬承诺书。
养犬登记证、犬牌、电子标识样式、规格由公安机关统一制定。养犬登记证、犬牌损毁、遗失的，养犬人应当到原受理公安机关申请补办。
禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证件、证明。
工作日数余量 · 「自收到养犬登记申请之日起五个工作日内」
-/
def check_2c9f7054c36e_14 := remaining .workday 5
theorem rule_2c9f7054c36e_14 (used : Nat) :
    (∃ r : Int, check_2c9f7054c36e_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2c9f7054c36e_14 .workday 4, check_2c9f7054c36e_14 .workday 5, check_2c9f7054c36e_14 .workday 6, check_2c9f7054c36e_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第二十六条　违反本条例第九条第一款规定，超过限养数量的，由公安机关责令限期改正，每只犬可以处二百元以上一千元以下的罚款；逾期不改正的，没收超过限养数量的犬只。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_2c9f7054c36e_26 := inBand 20000 100000
theorem rule_2c9f7054c36e_26 (fen : Nat) :
    check_2c9f7054c36e_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2c9f7054c36e_26 19999, check_2c9f7054c36e_26 20000, check_2c9f7054c36e_26 100000, check_2c9f7054c36e_26 100001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第二十七条　违反本条例第九条第二款规定，重点限养区内个人饲养烈性犬、大型犬的，由公安机关责令限期改正，每只犬可以处五百元以上两千元以下的罚款；逾期不改正的，没收犬只。
罚款区间 · 「五百元以上两千元以下的罚款」
-/
def check_2c9f7054c36e_27 := inBand 50000 200000
theorem rule_2c9f7054c36e_27 (fen : Nat) :
    check_2c9f7054c36e_27 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_2c9f7054c36e_27 49999, check_2c9f7054c36e_27 50000, check_2c9f7054c36e_27 200000, check_2c9f7054c36e_27 200001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第二十八条　违反本条例第十条第一款规定，未定期对饲养的犬只进行狂犬病免疫接种的,由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构或无害化处理场所等代为处理，所需费用由养犬人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_2c9f7054c36e_28 := inBand 100000 500000
theorem rule_2c9f7054c36e_28 (fen : Nat) :
    check_2c9f7054c36e_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_2c9f7054c36e_28 99999, check_2c9f7054c36e_28 100000, check_2c9f7054c36e_28 500000, check_2c9f7054c36e_28 500001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第二十九条　违反本条例第十条第二款、第十五条规定，养犬人饲养犬只未进行登记或者年检的，由公安机关责令限期改正，每只犬可以处二百元以上一千元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_2c9f7054c36e_29 := inBand 20000 100000
theorem rule_2c9f7054c36e_29 (fen : Nat) :
    check_2c9f7054c36e_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_2c9f7054c36e_29 19999, check_2c9f7054c36e_29 20000, check_2c9f7054c36e_29 100000, check_2c9f7054c36e_29 100001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第三十条　违反本条例第十八条第一项规定，一般限养区内未对烈性犬圈养或者拴养的，重点限养区内单位饲养的犬只未圈养或者拴养的，由公安机关责令改正，每只犬可以处二百元以上五百元以下罚款。
违反本条例第十八条第二项、第三项规定，由公安机关依照《中华人民共和国治安管理处罚法》相关规定处罚。
违反本条例第十八条第四项规定，伤害和遗弃犬只的，由公安机关处二百元以上五百元以下罚款。
违反本条例第二十五条第二款规定，乱丢弃犬只尸体的，由城市管理等部门责令改正，并可以对个人处二十元以上二百元以下罚款，对单位处二百元以上二千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_2c9f7054c36e_30 := inBand 2000 20000
theorem rule_2c9f7054c36e_30 (fen : Nat) :
    check_2c9f7054c36e_30 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_2c9f7054c36e_30 1999, check_2c9f7054c36e_30 2000, check_2c9f7054c36e_30 20000, check_2c9f7054c36e_30 20001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第三十一条　违反本条例第十九条第一项至第四项规定，由公安机关责令改正，可以处一百元以上五百元以下罚款；违反第十九条第五项规定，由城市管理部门责令清除粪便，根据情节轻重给予警告，可以处二十元以上一百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_2c9f7054c36e_31 := inBand 10000 50000
theorem rule_2c9f7054c36e_31 (fen : Nat) :
    check_2c9f7054c36e_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_2c9f7054c36e_31 9999, check_2c9f7054c36e_31 10000, check_2c9f7054c36e_31 50000, check_2c9f7054c36e_31 50001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第三十二条　违反本条例第二十条第一款规定，携犬进入犬只禁入区域场所的，由公安机关责令改正，每只犬可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_2c9f7054c36e_32 := inBand 5000 20000
theorem rule_2c9f7054c36e_32 (fen : Nat) :
    check_2c9f7054c36e_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_2c9f7054c36e_32 4999, check_2c9f7054c36e_32 5000, check_2c9f7054c36e_32 20000, check_2c9f7054c36e_32 20001) =
    (false, true, true, false) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第三十八条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_2c9f7054c36e_38 := reached 20230801
theorem rule_2c9f7054c36e_38 (d : Nat) (h : check_2c9f7054c36e_38 d) (later : Nat) (le : d ≤ later) :
    check_2c9f7054c36e_38 later := reached_later h le
example : ¬ check_2c9f7054c36e_38 20230731 ∧ check_2c9f7054c36e_38 20230801 := by
  unfold check_2c9f7054c36e_38 reached
  decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第三十八条　在饮水水源保护区内设置排污口的，由县级以上地方人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
违反本条例第十二条第一款第一项，第十三条第一款第一项，第十四条第一款第一项、第三项、第四项、第七项规定，依照《中华人民共和国生态环境法典》的有关规定处罚。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_fa45f9e20bd7_38 := inBand 10000000 50000000
theorem rule_fa45f9e20bd7_38 (fen : Nat) :
    check_fa45f9e20bd7_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_fa45f9e20bd7_38 9999999, check_fa45f9e20bd7_38 10000000, check_fa45f9e20bd7_38 50000000, check_fa45f9e20bd7_38 50000001) =
    (false, true, true, false) := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第四十一条　供水单位违反本条例规定，供水水质不符合国家规定标准的，由供水主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿。
供水单位违反本条例规定，有下列行为之一的，由县（区）以上供水主管部门责令限期改正，可处五千元以上五万元以下罚款；造成损失的，赔偿损失：
（一）在正常供水情况下，供水水压达不到国家规定标准的；
（二）擅自停止供水或者未履行停水通知义务的；
（三）供水设施发生故障，未及时组织抢修的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_fa45f9e20bd7_41 := inBand 2000000 20000000
theorem rule_fa45f9e20bd7_41 (fen : Nat) :
    check_fa45f9e20bd7_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_fa45f9e20bd7_41 1999999, check_fa45f9e20bd7_41 2000000, check_fa45f9e20bd7_41 20000000, check_fa45f9e20bd7_41 20000001) =
    (false, true, true, false) := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上供水主管部门按照以下规定予以处罚；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）用水户盗用公共供水的，责令改正，补交水费，对单位可处三千元以上二万元以下罚款，对个人可处二百元以上一千元以下罚款；
（二）擅自拆卸、启封、围压、堆占用于结算水表的，责令改正，可处五十元以上五百元以下罚款；
（三）擅自转供公共供水的，责令改正，拆除转供水设施；转供公共供水牟利的，没收其违法所得，并处三千元以上三万元以下罚款；
（四）擅自改变用水性质的，责令改正，补交水费，处二千元以上一万元以下罚款；
（五）在公共供水管道上直接装泵抽水的，责令改正，没收抽水装置，并处二百元以上一千元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_fa45f9e20bd7_42 := inBand 300000 2000000
theorem rule_fa45f9e20bd7_42 (fen : Nat) :
    check_fa45f9e20bd7_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_fa45f9e20bd7_42 299999, check_fa45f9e20bd7_42 300000, check_fa45f9e20bd7_42 2000000, check_fa45f9e20bd7_42 2000001) =
    (false, true, true, false) := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第四十三条　违反本条例规定，有下列行为之一的，由县（区）以上供水主管部门责令改正，按照以下规定予以处罚；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）将生产、使用有毒有害物质的设施与城镇公共供水管道或者乡村集中供水管道连接的，处五万元以上三十万元以下罚款；
（二）擅自将自建的供水设施与城镇公共供水管道或者乡村集中供水管道连接的，处五千元以上三万元以下罚款；
（三）危害城镇公共供水、乡村集中供水设施安全的，处二千元以上一万元以下罚款；
（四）擅自改装、迁移或者拆除城镇公共供水、乡村集中供水设施的，处二千元以上二万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_fa45f9e20bd7_43 := inBand 5000000 30000000
theorem rule_fa45f9e20bd7_43 (fen : Nat) :
    check_fa45f9e20bd7_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_fa45f9e20bd7_43 4999999, check_fa45f9e20bd7_43 5000000, check_fa45f9e20bd7_43 30000000, check_fa45f9e20bd7_43 30000001) =
    (false, true, true, false) := by decide

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文
第六十条　起草地方性法规草案，起草单位应当在年度立法计划下达之日起三十日内确定起草班子、起草进度和经费，并报告常务委员会法制工作委员会和有关的委员会。
日数余量 · 「三十日内」
-/
def check_00137d7bc0d4_60 := remaining .day 30
theorem rule_00137d7bc0d4_60 (used : Nat) :
    (∃ r : Int, check_00137d7bc0d4_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_00137d7bc0d4_60 .day 29, check_00137d7bc0d4_60 .day 30, check_00137d7bc0d4_60 .day 31, check_00137d7bc0d4_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文
第二十九条　违反本条例第十四条规定，建设单位未按照要求设置和建设窨井的，由城市排水主管部门责令改正，处以警告，并可处以五百元以上五千元以下的罚款；造成他人人身伤害和财产损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_25738959af5e_29 := inBand 50000 500000
theorem rule_25738959af5e_29 (fen : Nat) :
    check_25738959af5e_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_25738959af5e_29 49999, check_25738959af5e_29 50000, check_25738959af5e_29 500000, check_25738959af5e_29 500001) =
    (false, true, true, false) := by decide

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文
第三十条　违反本条例第十五条第一款规定，城市排水设施未经验收或验收不合格投入使用的，由城市排水主管部门责令改正，对建设单位处以工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第十五条第二款规定，城市排水设施建设竣工后，建设单位未交付竣工图纸及相关档案资料的，由城市排水主管部门责令限期改正；逾期未改正的，处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_25738959af5e_30 := inBand 1000000 10000000
theorem rule_25738959af5e_30 (fen : Nat) :
    check_25738959af5e_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_25738959af5e_30 999999, check_25738959af5e_30 1000000, check_25738959af5e_30 10000000, check_25738959af5e_30 10000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第五十二条　违反本条例规定，未依法取得排污许可证排放污染物的，由生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。拒不停止排放污染物的，由生态环境主管部门将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留；情节较轻的，处五日以上十日以下拘留。
违反本条例规定，未按照排污许可证载明的污染物排放种类，或者超过载明的许可排放浓度、许可排放量、许可排放限值排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_b5e6b62656eb_52 := inBand 20000000 100000000
theorem rule_b5e6b62656eb_52 (fen : Nat) :
    check_b5e6b62656eb_52 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_b5e6b62656eb_52 19999999, check_b5e6b62656eb_52 20000000, check_b5e6b62656eb_52 100000000, check_b5e6b62656eb_52 100000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第五十三条　违反本条例规定，未按照排污许可证的规定运行和维护污染防治设施的，由生态环境主管部门责令改正，处二万元以上五万元以下的罚款；致使污染防治设施不能正常发挥作用，但不属于以逃避监管方式排放污染物的，由生态环境主管部门责令改正，处五万元以上二十万元以下的罚款；情节严重的，责令限制生产、停产整治。
违反本条例规定，擅自拆除污染防治设施的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款；拒不改正的，责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_b5e6b62656eb_53 := inBand 2000000 5000000
theorem rule_b5e6b62656eb_53 (fen : Nat) :
    check_b5e6b62656eb_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_b5e6b62656eb_53 1999999, check_b5e6b62656eb_53 2000000, check_b5e6b62656eb_53 5000000, check_b5e6b62656eb_53 5000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第五十四条　违反本条例规定，通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，责令限制生产、停产整治，并将案件移送公安机关，由公安机关对其直接负责的主管人员和其他直接责任人员，处五日以上十日以下拘留；情节严重的，吊销排污许可证，报经有批准权的地方人民政府批准，责令停业、关闭，并由公安机关对其直接负责的主管人员和其他直接责任人员，处十日以上十五日以下拘留。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_b5e6b62656eb_54 := inBand 10000000 100000000
theorem rule_b5e6b62656eb_54 (fen : Nat) :
    check_b5e6b62656eb_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_b5e6b62656eb_54 9999999, check_b5e6b62656eb_54 10000000, check_b5e6b62656eb_54 100000000, check_b5e6b62656eb_54 100000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第五十五条　违反本条例和其他法律法规、国务院生态环境主管部门的规定、排污许可证规定设置排污口的，除本条第二款规定外，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
违反本条例规定，在饮用水水源保护区内设置排污口的，或者在自然保护地水体等具有特殊经济文化价值的水体、生态保护红线区域及其他需要特别保护的区域新设排污口的，由市、县（区）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_b5e6b62656eb_55 := inBand 2000000 10000000
theorem rule_b5e6b62656eb_55 (fen : Nat) :
    check_b5e6b62656eb_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b5e6b62656eb_55 1999999, check_b5e6b62656eb_55 2000000, check_b5e6b62656eb_55 10000000, check_b5e6b62656eb_55 10000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第五十六条　违反本条例规定，有下列情形之一的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款：
（一）销售不符合质量标准的煤炭、石油焦；
（二）在禁燃区内销售高污染燃料；
（三）生产、销售挥发性有机物含量不符合质量标准或者要求的原辅材料和产品；
（四）生产、销售不符合标准的机动车船和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂。
任一情形 · 「违反本条例规定，有下列情形之一的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下的罚款：」
-/
def check_b5e6b62656eb_56 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5e6b62656eb_56 (x1 x2 x3 x4 : Bool) :
    check_b5e6b62656eb_56 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5e6b62656eb_56, and_assoc]
example : (check_b5e6b62656eb_56 false false false false, check_b5e6b62656eb_56 false false false true, check_b5e6b62656eb_56 true false false false) =
    (false, true, true) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第五十九条　违反本条例规定，有下列情形之一的，由能源主管部门责令改正，处十万元以上一百万元以下的罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭：
（一）煤矿未配套建设煤炭洗选设施；
（二）燃煤电厂和其他燃煤单位未配套建设除尘、脱硫、脱硝等装置或者未采取技术改造等其他控制大气污染物排放的措施；
（三）生产过程中排放粉尘、硫化物和氮氧化物的钢铁、建材、有色金属、石油、化工等企业未配套建设除尘、脱硫、脱硝等装置或者未采取技术改造等其他控制大气污染物排放的措施。
违反本条例规定，开采含放射性和砷等有毒有害物质超过规定标准的煤炭的，由市、县（区）人民政府按照国务院规定的权限责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_b5e6b62656eb_59 := inBand 10000000 100000000
theorem rule_b5e6b62656eb_59 (fen : Nat) :
    check_b5e6b62656eb_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_b5e6b62656eb_59 9999999, check_b5e6b62656eb_59 10000000, check_b5e6b62656eb_59 100000000, check_b5e6b62656eb_59 100000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第六十条　违反本条例规定，有下列情形之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）工业涂装企业等未使用低挥发性有机物含量的原辅材料和产品；
（二）生产和使用产生含挥发性有机物原辅材料和产品，未在密闭空间或者设备中进行并安装、使用污染防治设施或者未采取减少废气排放措施；
（三）石油、化工以及其他生产和使用有机溶剂的企业，未采取措施对管道、设备进行日常维护、维修，或者对泄漏的物料未及时收集处理；
（四）储油库、加油站和油罐车等，未按照国家规定安装并正常使用油气回收装置；
（五）钢铁、建材、有色金属、石油、化工、制药、矿产开采企业和其他工业生产企业，未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物的排放；
（六）工业生产、垃圾填埋或者其他活动产生的可燃性气体未回收利用，不具备回收利用条件未进行污染防治处理；
（七）可燃性气体回收利用装置不能正常作业，未及时修复或者更新；
（八）在可燃性气体回收利用装置不能正常作业期间排放可燃性气体，未采取控制大气污染物排放措施。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_b5e6b62656eb_60 := inBand 2000000 20000000
theorem rule_b5e6b62656eb_60 (fen : Nat) :
    check_b5e6b62656eb_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b5e6b62656eb_60 1999999, check_b5e6b62656eb_60 2000000, check_b5e6b62656eb_60 20000000, check_b5e6b62656eb_60 20000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第六十四条　违反本条例规定，施工单位有下列情形之一的，由住房和城乡建设等部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（二）建筑土方未及时清运，或者在场地内堆存时未采用密闭式防尘网遮盖。
违反本条例规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房和城乡建设等部门按照职责分工依照前款规定予以处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b5e6b62656eb_64 := inBand 1000000 10000000
theorem rule_b5e6b62656eb_64 (fen : Nat) :
    check_b5e6b62656eb_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b5e6b62656eb_64 999999, check_b5e6b62656eb_64 1000000, check_b5e6b62656eb_64 10000000, check_b5e6b62656eb_64 10000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第六十五条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，由市、县（区）人民政府确定的监督管理部门按照职责分工责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_b5e6b62656eb_65 := inBand 200000 2000000
theorem rule_b5e6b62656eb_65 (fen : Nat) :
    check_b5e6b62656eb_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b5e6b62656eb_65 199999, check_b5e6b62656eb_65 200000, check_b5e6b62656eb_65 2000000, check_b5e6b62656eb_65 2000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第六十六条　违反本条例规定，有下列情形之一的，由生态环境等部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）装卸物料未采取密闭或者喷淋等方式防治扬尘污染；
（二）未密闭贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料；
（三）对不能密闭贮存的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染；
（四）单位存放煤炭、煤矸石、煤渣、煤灰等物料，未采取防燃措施；
（五）码头、矿山、填埋场和消纳场未实施分区作业并采取有效措施防治扬尘污染；
（六）排放有毒有害大气污染物名录中所列有毒有害大气污染物的企业事业单位，未建设环境风险预警体系、排查环境安全隐患并采取有效措施防范环境风险；
（七）向大气排放持久性有机污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施的运营单位，未采取有利于减少持久性有机污染物排放的技术方法和工艺，配备有效的净化装置；
（八）未采取有效措施防止排放恶臭气体。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b5e6b62656eb_66 := inBand 1000000 10000000
theorem rule_b5e6b62656eb_66 (fen : Nat) :
    check_b5e6b62656eb_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b5e6b62656eb_66 999999, check_b5e6b62656eb_66 1000000, check_b5e6b62656eb_66 10000000, check_b5e6b62656eb_66 10000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第六十七条　违反本条例规定，在人口集中地区对树木、花草喷洒剧毒、高毒农药，或者在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由市、县（区）人民政府确定的监督管理部门责令改正，可以处五百元以上二千元以下的罚款。
违反本条例规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由县（区）人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b5e6b62656eb_67 := inBand 1000000 10000000
theorem rule_b5e6b62656eb_67 (fen : Nat) :
    check_b5e6b62656eb_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b5e6b62656eb_67 999999, check_b5e6b62656eb_67 1000000, check_b5e6b62656eb_67 10000000, check_b5e6b62656eb_67 10000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第六十八条　违反本条例规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县（区）人民政府确定的监督管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由市、县（区）人民政府确定的监督管理部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b5e6b62656eb_68 := inBand 500000 5000000
theorem rule_b5e6b62656eb_68 (fen : Nat) :
    check_b5e6b62656eb_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b5e6b62656eb_68 499999, check_b5e6b62656eb_68 500000, check_b5e6b62656eb_68 5000000, check_b5e6b62656eb_68 5000001) =
    (false, true, true, false) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第六十九条　违反本条例规定，在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（区）人民政府确定的监督管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_b5e6b62656eb_69 := inBand 50000 500000
theorem rule_b5e6b62656eb_69 (fen : Nat) :
    check_b5e6b62656eb_69 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b5e6b62656eb_69 49999, check_b5e6b62656eb_69 50000, check_b5e6b62656eb_69 500000, check_b5e6b62656eb_69 500001) =
    (false, true, true, false) := by decide

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文
第三十九条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_230b6b215b5e_39 := reached 20250101
theorem rule_230b6b215b5e_39 (d : Nat) (h : check_230b6b215b5e_39 d) (later : Nat) (le : d ≤ later) :
    check_230b6b215b5e_39 later := reached_later h le
example : ¬ check_230b6b215b5e_39 20241231 ∧ check_230b6b215b5e_39 20250101 := by
  unfold check_230b6b215b5e_39 reached
  decide

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文
第二十条　任何单位和个人不得危害海绵城市设施及其配套监测设施安全，禁止实施下列行为：
（一）向海绵城市设施倾倒厨余垃圾、渣土、施工泥浆、粪便等易堵塞物；
（二）向海绵城市设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（三）未经批准擅自挖掘、改动、迁移、占用或者拆除海绵城市设施；
（四）其他危害海绵城市设施的行为。
禁止行为 · 「任何单位和个人不得危害海绵城市设施及其配套监测设施安全，禁止实施下列行为：」
-/
def check_1b6df95c55ff_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1b6df95c55ff_20 (x1 x2 x3 x4 : Bool) :
    check_1b6df95c55ff_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1b6df95c55ff_20, and_assoc]
example : (check_1b6df95c55ff_20 false false false false, check_1b6df95c55ff_20 false false false true, check_1b6df95c55ff_20 true false false false) =
    (false, true, true) := by decide

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文
第三十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_1b6df95c55ff_34 := reached 20240501
theorem rule_1b6df95c55ff_34 (d : Nat) (h : check_1b6df95c55ff_34 d) (later : Nat) (le : d ≤ later) :
    check_1b6df95c55ff_34 later := reached_later h le
example : ¬ check_1b6df95c55ff_34 20240430 ∧ check_1b6df95c55ff_34 20240501 := by
  unfold check_1b6df95c55ff_34 reached
  decide

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文
第十六条　有下列行为之一的，由公安机关责令停止燃放，并按以下规定处罚；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成财产损失或人身伤害的，依法承担民事赔偿责任：
（一）违反本条例第十条、第十一条规定，在限制燃放区域内禁止燃放时间燃放烟花爆竹的，处一百元以上五百元以下罚款。
（二）违反本条例第七条、第八条规定，在禁放区域、地点燃放烟花爆竹的，处二百元以上五百元以下罚款。
（三）违反本条例第九条、第十二条规定，在禁放区以外禁止时段内和以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，处三百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_9c05a0e62d30_16 := inBand 10000 50000
theorem rule_9c05a0e62d30_16 (fen : Nat) :
    check_9c05a0e62d30_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9c05a0e62d30_16 9999, check_9c05a0e62d30_16 10000, check_9c05a0e62d30_16 50000, check_9c05a0e62d30_16 50001) =
    (false, true, true, false) := by decide

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文
第二十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_b5ce8fb7e257_28 := reached 20250301
theorem rule_b5ce8fb7e257_28 (d : Nat) (h : check_b5ce8fb7e257_28 d) (later : Nat) (le : d ≤ later) :
    check_b5ce8fb7e257_28 later := reached_later h le
example : ¬ check_b5ce8fb7e257_28 20250228 ∧ check_b5ce8fb7e257_28 20250301 := by
  unfold check_b5ce8fb7e257_28 reached
  decide

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文
第八条　市、县（区）人民政府应当根据非物质文化遗产保护工作的需要，依法组织开展非物质文化遗产调查。具体调查工作由同级文化主管部门负责。
市、县（区）人民政府有关部门可以对其工作领域内的非物质文化遗产开展调查。调查取得的非物质文化遗产实物图片、资料复制件以及电子档案，应当及时汇交同级文化主管部门。在调查中发现濒临消失的非物质文化遗产应当立即予以记录、收集有关实物，并在十五日内通报同级文化主管部门。
鼓励公民、法人和其他组织依法进行非物质文化遗产调查，并将调查报告、实物图片、资料复制件等及时交县（区）文化主管部门。
市、县（区）文化主管部门应当全面掌握本行政区域内非物质文化遗产的存续状况，负责收集调查取得的非物质文化遗产实物图片、资料复制件以及电子信息，建立电子信息档案和数据库，实行信息资源共享。
日数余量 · 「十五日内」
-/
def check_3a9cfdb4771e_8 := remaining .day 15
theorem rule_3a9cfdb4771e_8 (used : Nat) :
    (∃ r : Int, check_3a9cfdb4771e_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3a9cfdb4771e_8 .day 14, check_3a9cfdb4771e_8 .day 15, check_3a9cfdb4771e_8 .day 16, check_3a9cfdb4771e_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
