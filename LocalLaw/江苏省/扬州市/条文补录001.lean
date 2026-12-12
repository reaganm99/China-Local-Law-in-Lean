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

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文
第二十五条　在古城遗址区范围内，禁止下列行为：
（一）擅自占用或者破坏历代城池遗址；
（二）擅自挖掘或者破坏已探明的古代建（构）筑物基址；
（三）破坏历史形成的具有保护价值的道路和地形地貌；
（四）擅自挖掘、填埋、破坏、污染历史河道（床）；
（五）工程建设破坏古城遗址区的文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑的传统格局和历史风貌；
（六）其他涉及古城遗址区保护的违法行为。
禁止行为 · 「在古城遗址区范围内，禁止下列行为：」
-/
def check_234192e19514_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_234192e19514_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_234192e19514_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_234192e19514_25, and_assoc]
example : (check_234192e19514_25 false false false false false false, check_234192e19514_25 false false false false false true, check_234192e19514_25 true false false false false false) =
    (false, true, true) := by decide

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文
第三十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_a3dfeb309317_39 := reached 20240301
theorem rule_a3dfeb309317_39 (d : Nat) (h : check_a3dfeb309317_39 d) (later : Nat) (le : d ≤ later) :
    check_a3dfeb309317_39 later := reached_later h le
example : ¬ check_a3dfeb309317_39 20240229 ∧ check_a3dfeb309317_39 20240301 := by
  unfold check_a3dfeb309317_39 reached
  decide

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文
第三十条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_ff80da77009e_30 := reached 20260501
theorem rule_ff80da77009e_30 (d : Nat) (h : check_ff80da77009e_30 d) (later : Nat) (le : d ≤ later) :
    check_ff80da77009e_30 later := reached_later h le
example : ¬ check_ff80da77009e_30 20260430 ∧ check_ff80da77009e_30 20260501 := by
  unfold check_ff80da77009e_30 reached
  decide

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文
第十条　有关部门应当深化商事制度改革，简化市场主体登记办理流程，压缩办理时间。推进线下企业开办专区建设，推广线上企业开办全链通平台运用和“政银邮”联合服务，提供企业登记、公章刻制、申领发票、银行预约开户、社保登记、住房公积金缴存登记等一站式集成服务。除依法需要实质审查、前置性许可或者涉及金融的许可外，企业开办手续应当在一个工作日内办结。
推广企业登记信息变更网上办理。优化企业跨区域迁移服务，除法律、法规、规章另有规定外，企业迁移后其持有的有效许可证件不再重复办理。不得对企业变更住所地等设置障碍。
工作日数余量 · 「一个工作日内」
-/
def check_e58a39aaac9d_10 := remaining .workday 1
theorem rule_e58a39aaac9d_10 (used : Nat) :
    (∃ r : Int, check_e58a39aaac9d_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_e58a39aaac9d_10 .workday 0, check_e58a39aaac9d_10 .workday 1, check_e58a39aaac9d_10 .workday 2, check_e58a39aaac9d_10 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文
第六十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_e58a39aaac9d_64 := reached 20250301
theorem rule_e58a39aaac9d_64 (d : Nat) (h : check_e58a39aaac9d_64 d) (later : Nat) (le : d ≤ later) :
    check_e58a39aaac9d_64 later := reached_later h le
example : ¬ check_e58a39aaac9d_64 20250228 ∧ check_e58a39aaac9d_64 20250301 := by
  unfold check_e58a39aaac9d_64 reached
  decide

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文
第四条　电动自行车所有人、使用人应当在符合消防要求的场所充电，遵守充电安全规定，服从管理，履行充电安全义务。
禁止在住宅小区实施下列行为：
（一）在建筑内的公共门厅、共用走道、楼梯间、楼道、安全出口等公共区域和不符合消防要求的室内场所充电；
（二）违反用电安全要求，私拉电线电缆、插座充电；
（三）使用改装、破损等不符合安全要求的蓄电池、充电器充电；
（四）携带电动自行车或者其蓄电池乘坐电梯入户充电；
（五）在电动自行车充电设施或者其周边存放易燃易爆危险品；
（六）损坏、挪用或者擅自拆除、停用电动自行车充电设施配套的消防设施、器材；
（七）其他影响充电安全的行为。
禁止行为 · 「禁止在住宅小区实施下列行为：」
-/
def check_66d0d0cc69d0_4 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_66d0d0cc69d0_4 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_66d0d0cc69d0_4 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_66d0d0cc69d0_4, and_assoc]
example : (check_66d0d0cc69d0_4 false false false false false false false, check_66d0d0cc69d0_4 false false false false false false true, check_66d0d0cc69d0_4 true false false false false false false) =
    (false, true, true) := by decide

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文
第十二条　本规定自2024年10月1日起施行。
施行日 · 「本规定自2024年10月1日起施行。」
-/
def check_66d0d0cc69d0_12 := reached 20241001
theorem rule_66d0d0cc69d0_12 (d : Nat) (h : check_66d0d0cc69d0_12 d) (later : Nat) (le : d ≤ later) :
    check_66d0d0cc69d0_12 later := reached_later h le
example : ¬ check_66d0d0cc69d0_12 20240930 ∧ check_66d0d0cc69d0_12 20241001 := by
  unfold check_66d0d0cc69d0_12 reached
  decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第七条　新建住宅小区符合召开首次业主大会会议条件的，街道办事处（乡镇人民政府）应当自收到建设单位或者十人以上业主公开联名提出的书面申请之日起六十日内组织成立筹备组，并自筹备组成立之日起九十日内组织召开首次业主大会会议。
筹备召开首次业主大会会议所需费用由建设单位承担，建设单位应当在办理房屋所有权首次登记前，将筹备经费交至街道办事处（乡镇人民政府）设立的专用账户。
筹备召开首次业主大会会议所需费用的指导标准，由市物业管理主管部门会同发展和改革部门根据物业管理区域规模、建筑面积和业主户数等因素制定。
日数余量 · 「自收到建设单位或者十人以上业主公开联名提出的书面申请之日起六十日内」
-/
def check_e2d6534afc19_7 := remaining .day 60
theorem rule_e2d6534afc19_7 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e2d6534afc19_7 .day 59, check_e2d6534afc19_7 .day 60, check_e2d6534afc19_7 .day 61, check_e2d6534afc19_7 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十一条　业主委员会应当自选举产生之日起三十日内，向物业所在地的街道办事处（乡镇人民政府）备案。
业主委员会可以凭街道办事处（乡镇人民政府）出具的备案证明申请刻制业主大会、业主委员会印章，开立业主大会银行账户，并应当将印章式样和银行账号报街道办事处（乡镇人民政府）备案。
街道办事处（乡镇人民政府）应当将前两款规定的备案材料抄送县（市、区）物业管理主管部门。
业主大会会议应当对业主大会、业主委员会印章和业主大会银行账户的使用和管理作出规定。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_e2d6534afc19_11 := remaining .day 30
theorem rule_e2d6534afc19_11 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2d6534afc19_11 .day 29, check_e2d6534afc19_11 .day 30, check_e2d6534afc19_11 .day 31, check_e2d6534afc19_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十四条　业主委员会及其成员不得有下列行为：
（一）违反规定使用业主大会或者业主委员会印章；
（二）转移、隐匿、篡改、毁弃有关文件资料，或者拒绝提供业主有权查询的文件、资料；
（三）未经业主大会决定，擅自签订或者解除物业服务合同；
（四）骗取、挪用、侵占建筑物及其附属设施的维修资金或者公共收益等业主共有财产；
（五）索取或者接受建设单位、物业服务企业的财物或者其他利益；
（六）其他侵害业主合法权益的行为。
禁止行为 · 「业主委员会及其成员不得有下列行为：」
-/
def check_e2d6534afc19_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e2d6534afc19_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e2d6534afc19_14 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e2d6534afc19_14, and_assoc]
example : (check_e2d6534afc19_14 false false false false false false, check_e2d6534afc19_14 false false false false false true, check_e2d6534afc19_14 true false false false false false) =
    (false, true, true) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十五条　担任业主委员会成员后出现本条例第十条第三款情形之一的，由业主大会或者业主委员会根据业主大会的授权终止其资格，并在物业管理区域内显著位置公告。
业主委员会成员出现本条例第十四条禁止行为之一的，由业主大会或者业主委员会根据业主大会的授权罢免其职务，并在物业管理区域内显著位置公告。
业主委员会成员书面提出辞职请求的，或者不再是本物业管理区域内业主的，其职务自行终止，由业主委员会在物业管理区域内显著位置公告。
被罢免或者终止职务的业主委员会成员，应当自罢免决定作出或者职务终止之日起五日内将其保管的档案资料、印章及其他属于业主或者业主委员会所有的财物移交业主委员会。
业主委员会任期内成员出缺的，按照法律、法规以及业主大会议事规则规定递补或者补选。
日数余量 · 「自罢免决定作出或者职务终止之日起五日内」
-/
def check_e2d6534afc19_15 := remaining .day 5
theorem rule_e2d6534afc19_15 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e2d6534afc19_15 .day 4, check_e2d6534afc19_15 .day 5, check_e2d6534afc19_15 .day 6, check_e2d6534afc19_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十六条　业主委员会任期届满前三个月内，应当按照有关规定组织换届选举。
业主委员会在规定时间内不组织换届选举的，街道办事处（乡镇人民政府）应当督促其限期组织换届选举，社区居（村）民委员会应当对业主委员会换届选举予以指导、协助。
换届选举后十日内，原业主委员会应当在街道办事处（乡镇人民政府）的指导和监督下，将保管的档案资料、印章及其他属于业主大会所有的财物移交新一届业主委员会。
日数余量 · 「十日内」
-/
def check_e2d6534afc19_16 := remaining .day 10
theorem rule_e2d6534afc19_16 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_e2d6534afc19_16 .day 9, check_e2d6534afc19_16 .day 10, check_e2d6534afc19_16 .day 11, check_e2d6534afc19_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第十九条　物业管理委员会成立之日起三十日内，街道办事处（乡镇人民政府）应当告知物业所在地的县（市、区）物业管理主管部门，并抄送有关资料。
物业管理委员会可以凭街道办事处（乡镇人民政府）开具的介绍信，申请刻制印章，开立银行账户，并将印章式样和银行账号报街道办事处（乡镇人民政府）备案。
日数余量 · 「三十日内」
-/
def check_e2d6534afc19_19 := remaining .day 30
theorem rule_e2d6534afc19_19 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2d6534afc19_19 .day 29, check_e2d6534afc19_19 .day 30, check_e2d6534afc19_19 .day 31, check_e2d6534afc19_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第二十条　物业管理委员会会议由主任召集，会议应当有过半数成员且过半数业主成员参加。三分之一以上成员提出召开物业管理委员会会议的，主任应当组织召开会议。
物业管理委员会作出决定应当经全体成员过半数同意。会议结束后三日内，物业管理委员会应当将会议情况以及决定的事项在物业管理区域内显著位置公布，公布期不少于十个工作日。
业主认为物业管理委员会作出的决定违反法律、法规规定的，可以向物业管理主管部门或者街道办事处（乡镇人民政府）投诉。物业管理主管部门或者街道办事处（乡镇人民政府）应当及时处理并答复业主。
日数余量 · 「三日内」
-/
def check_e2d6534afc19_20 := remaining .day 3
theorem rule_e2d6534afc19_20 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_e2d6534afc19_20 .day 2, check_e2d6534afc19_20 .day 3, check_e2d6534afc19_20 .day 4, check_e2d6534afc19_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第二十一条　物业管理委员会自本条例第十七条第一款所列情形消除之日起自动解散，并在七日内向新一届业主委员会移交相关资料和财物。
物业管理委员会的任期不超过三年。街道办事处（乡镇人民政府）应当在物业管理委员会任期内推动成立业主大会、选举业主委员会，期满仍未成立业主大会、选举产生业主委员会的，由街道办事处（乡镇人民政府）重新组建物业管理委员会。
日数余量 · 「七日内」
-/
def check_e2d6534afc19_21 := remaining .day 7
theorem rule_e2d6534afc19_21 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e2d6534afc19_21 .day 6, check_e2d6534afc19_21 .day 7, check_e2d6534afc19_21 .day 8, check_e2d6534afc19_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第二十七条　前期物业服务企业应当自物业交接后三十日内，按照《江苏省物业管理条例》规定向县（市、区）物业管理主管部门备案。
前期物业服务企业应当在备案后将物业承接查验情况在物业管理区域内显著位置公告，公告时间不得少于一个月。
日数余量 · 「三十日内」
-/
def check_e2d6534afc19_27 := remaining .day 30
theorem rule_e2d6534afc19_27 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e2d6534afc19_27 .day 29, check_e2d6534afc19_27 .day 30, check_e2d6534afc19_27 .day 31, check_e2d6534afc19_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第三十三条　物业服务企业不得有下列行为：
（一）在物业管理招投标活动中提供虚假信息，骗取中标；
（二）出售、泄露或者非法提供业主信息；
（三）骗取、挪用或者侵占住宅专项维修资金、公共收益等业主共有财产；
（四）擅自改变物业管理区域内物业服务用房用途；
（五）被有关部门认定为乱收费或者收费不规范且未改正；
（六）其他违反法律、法规规定和合同约定的行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_e2d6534afc19_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e2d6534afc19_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e2d6534afc19_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e2d6534afc19_33, and_assoc]
example : (check_e2d6534afc19_33 false false false false false false, check_e2d6534afc19_33 false false false false false true, check_e2d6534afc19_33 true false false false false false) =
    (false, true, true) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第四十一条　物业保修期限届满后，发生下列危及房屋安全以及人身、财产安全的紧急情形之一，需要立即对物业共有部分、共用设施设备进行应急维修、更新和改造的，业主大会或者业主委员会可以申请使用建筑物及其附属设施的维修资金，提出应急处置方案，经住宅专项维修资金代管部门复核后进行应急处置：
（一）屋面防水损坏造成渗漏的；
（二）电梯故障危及人身安全的；
（三）公共护（围）栏破损严重，危及人身安全的；
（四）楼体单侧外立面有脱落危险的；
（五）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身、财产安全的；
（六）消防设施设备出现功能障碍，存在重大安全隐患的；
（七）其他危及房屋安全和人身、财产安全的紧急情况。
发生前款规定的情形之一，业主大会或者业主委员会可以凭应急维修工程项目说明、维修工程实施方案，依法向住宅专项维修资金管理部门提出资金使用申请。
住宅专项维修资金管理部门应当自收到应急维修资金使用书面申请之日起五个工作日内完成审核。应急维修工程竣工验收后，应当将使用维修资金总额及业主分摊情况在物业管理区域内显著位置公布。
住宅专项维修资金管理部门应当方便快捷地处理应急维修事项，加强监督管理，保障资金安全。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起五个工作日内」
-/
def check_e2d6534afc19_41 := remaining .workday 5
theorem rule_e2d6534afc19_41 (used : Nat) :
    (∃ r : Int, check_e2d6534afc19_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e2d6534afc19_41 .workday 4, check_e2d6534afc19_41 .workday 5, check_e2d6534afc19_41 .workday 6, check_e2d6534afc19_41 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第六十一条　建设单位有下列情形之一的，由县（市、区）物业管理主管部门按照下列规定处罚：
（一）违反本条例第七条第二款规定，未按照要求交纳首次业主大会会议筹备经费的，责令限期改正，处五万元以上十万元以下罚款；
（二）违反本条例第二十六条第二款规定，在承接查验中与物业服务企业恶意串通、弄虚作假、损害业主合法权益的，责令限期改正，处五万元以上十万元以下罚款。
任一情形 · 「建设单位有下列情形之一的，由县（市、区）物业管理主管部门按照下列规定处罚：」
-/
def check_e2d6534afc19_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e2d6534afc19_61 (x1 x2 : Bool) :
    check_e2d6534afc19_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e2d6534afc19_61]
example : (check_e2d6534afc19_61 false false, check_e2d6534afc19_61 false true, check_e2d6534afc19_61 true false) =
    (false, true, true) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第六十二条　物业服务企业有下列情形之一的，由县（市、区）有关部门按照下列规定处罚：
（一）违反本条例第二十六条第二款规定，在承接查验中与建设单位恶意串通、弄虚作假、损害业主合法权益的，由物业管理主管部门责令限期改正，处五万元以上十万元以下罚款；
（二）违反本条例第三十二条规定，未按照要求在物业管理区域内显著位置公布第一项、第三项内容或者公布失实信息的，由物业管理主管部门责令限期改正，逾期仍不改正的，处一万元以上五万元以下罚款；
（三）违反本条例第三十二条规定，未按照要求在物业管理区域内显著位置公布第二项、第四项至第六项内容或者公布失实信息的，由市场监督管理部门责令限期改正，逾期仍不改正的，处一万元以上五万元以下罚款；
（四）违反本条例第三十五条第一款规定，在物业服务合同终止前擅自撤离物业管理区域的，由物业管理主管部门责令限期改正，逾期仍不改正的，处五万元以上十万元以下罚款；
（五）违反本条例第五十一条第二款规定，未将由其管理的公共收益单独列账的，由物业管理主管部门责令限期改正，逾期仍不改正的，处三万元以上十万元以下罚款。
物业服务企业有违反本条例第三十三条规定行为之一的，二年内不得在本市申报各类物业服务示范项目；行为改正前，物业管理主管部门不予开具诚信证明。项目负责人负有责任的，应当录入项目负责人信用档案。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_e2d6534afc19_62 := inBand 3000000 10000000
theorem rule_e2d6534afc19_62 (fen : Nat) :
    check_e2d6534afc19_62 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_e2d6534afc19_62 2999999, check_e2d6534afc19_62 3000000, check_e2d6534afc19_62 10000000, check_e2d6534afc19_62 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第十六条　电梯施工单位应当在电梯安装、改造完成并经监督检验合格后三十日内，将相关技术资料、文件、监督检验报告、电梯钥匙等移交给电梯使用单位，办理交付手续。电梯在交付前不得投入使用。
日数余量 · 「三十日内」
-/
def check_a3a0b2eb69ac_16 := remaining .day 30
theorem rule_a3a0b2eb69ac_16 (used : Nat) :
    (∃ r : Int, check_a3a0b2eb69ac_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a3a0b2eb69ac_16 .day 29, check_a3a0b2eb69ac_16 .day 30, check_a3a0b2eb69ac_16 .day 31, check_a3a0b2eb69ac_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第二十一条　物业服务企业接受委托承担电梯使用单位职责的，除履行本条例第二十条规定的义务外，还应当遵守下列规定：
（一）在物业服务合同中约定电梯安全使用管理方面的权利和义务，接受业主、业主大会、业主委员会或者物业管理委员会的监督；
（二）在物业管理区域内显著位置及时公开电梯更新、改造、重大修理、动用专项维修资金等重大事项相关信息；
（三）委托依法取得相应许可的单位进行日常维护保养，并自电梯维护保养合同签订之日起七日内，在物业管理区域显著位置公布维护保养单位的名称、办公场所、联系电话、负责人等信息，接受业主、业主大会、业主委员会或者物业管理委员会的监督。
物业服务企业不再作为电梯使用单位时，应当按照物业服务合同约定的期限，没有约定期限的应当在合同终止之日起十五日内，向业主委员会移交完整的电梯安全技术档案等相关资料；未成立业主委员会的，向所在地乡镇人民政府、街道办事处移交。
日数余量 · 「自电梯维护保养合同签订之日起七日内」
-/
def check_a3a0b2eb69ac_21 := remaining .day 7
theorem rule_a3a0b2eb69ac_21 (used : Nat) :
    (∃ r : Int, check_a3a0b2eb69ac_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a3a0b2eb69ac_21 .day 6, check_a3a0b2eb69ac_21 .day 7, check_a3a0b2eb69ac_21 .day 8, check_a3a0b2eb69ac_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第二十九条　电梯维护保养单位发现有下列情形之一的，应当及时向电梯使用单位提出停止使用电梯的书面意见，配合电梯使用单位采取有效的安全措施，并及时向电梯所在地市场监督管理部门报告：
（一）使用未经检验或者检验不合格电梯的；
（二）使用已经报停、报废电梯的；
（三）违规进行电梯改造、修理的；
（四）其他严重危及电梯使用安全的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当及时向电梯使用单位提出停止使用电梯的书面意见，配合电梯使用单位采取有效的安全措施，并及时向电梯所在地市场监督管理部门报告：」
-/
def check_a3a0b2eb69ac_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a3a0b2eb69ac_29 (x1 x2 x3 x4 : Bool) :
    check_a3a0b2eb69ac_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a3a0b2eb69ac_29, and_assoc]
example : (check_a3a0b2eb69ac_29 false false false false, check_a3a0b2eb69ac_29 false false false true, check_a3a0b2eb69ac_29 true false false false) =
    (false, true, true) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第三十三条　从事电梯检验、检测工作的机构应当依照有关法律、法规的规定具备相应的条件，并经过核准。
在本市从事电梯检验、检测工作的机构，应当在首次开展检验、检测工作三十日前，将从业资质、人员、固定办公场所、质量管理体系等相关信息书面告知市场监督管理部门。相关信息发生变更的，应当自变更之日起五个工作日内，书面告知市场监督管理部门。
电梯检验、检测机构应当在收到电梯使用单位定期检验、检测申请后一个工作日内受理，与申请人约定现场检验、检测时间，按期实施检验、检测，并在形成检验、检测结论后五个工作日内出具检验、检测报告。
工作日数余量 · 「自变更之日起五个工作日内」
-/
def check_a3a0b2eb69ac_33 := remaining .workday 5
theorem rule_a3a0b2eb69ac_33 (used : Nat) :
    (∃ r : Int, check_a3a0b2eb69ac_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a3a0b2eb69ac_33 .workday 4, check_a3a0b2eb69ac_33 .workday 5, check_a3a0b2eb69ac_33 .workday 6, check_a3a0b2eb69ac_33 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第四十五条　电梯制造单位违反本条例第十二条第二项规定，采用技术手段限制电梯正常的修理、维护保养或者影响电梯正常使用的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a3a0b2eb69ac_45 := inBand 1000000 5000000
theorem rule_a3a0b2eb69ac_45 (fen : Nat) :
    check_a3a0b2eb69ac_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3a0b2eb69ac_45 999999, check_a3a0b2eb69ac_45 1000000, check_a3a0b2eb69ac_45 5000000, check_a3a0b2eb69ac_45 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第四十六条　电梯使用单位未依照本条例第二十条第三项至第五项、第八项规定履行日常管理义务的，由市场监督管理部门责令限期改正；逾期未改正的，处三千元以下罚款。
电梯使用单位未依照本条例第二十条第十项规定履行日常管理义务的，由市场监督管理部门责令限期改正，处一万元以上五万元以下罚款。
电梯使用单位违反本条例第二十三条规定，电梯存在事故隐患，未对其进行全面检查，消除事故隐患，继续使用的，由市场监督管理部门责令停止使用，处三万元以上三十万元以下罚款。
电梯使用单位违反本条例第三十六条第一款第二项规定，收到电梯困人报告后，未立即通知电梯维护保养单位实施救援并采取措施安抚被困人员的，由市场监督管理部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a3a0b2eb69ac_46 := inBand 1000000 5000000
theorem rule_a3a0b2eb69ac_46 (fen : Nat) :
    check_a3a0b2eb69ac_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3a0b2eb69ac_46 999999, check_a3a0b2eb69ac_46 1000000, check_a3a0b2eb69ac_46 5000000, check_a3a0b2eb69ac_46 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第四十七条　物业服务企业违反本条例第二十条第一项规定，未设置电梯安全管理机构或者配备安全管理人员的，由市场监督管理部门责令限期改正；逾期未改正的，责令停止使用，处二万元以上十万元以下罚款。
物业服务企业违反本条例第二十一条第二项、第三项规定，未在物业管理区域内显著位置及时公开重大事项相关信息，或者未委托依法取得相应许可的单位进行日常维护保养的，由住房和城乡建设部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
物业服务企业违反本条例第二十五条第一款规定，电梯运行费未专款专用，或者未按照规定公布的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a3a0b2eb69ac_47 := inBand 2000000 10000000
theorem rule_a3a0b2eb69ac_47 (fen : Nat) :
    check_a3a0b2eb69ac_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a3a0b2eb69ac_47 1999999, check_a3a0b2eb69ac_47 2000000, check_a3a0b2eb69ac_47 10000000, check_a3a0b2eb69ac_47 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第四十八条　电梯维护保养单位违反本条例第二十八条第五项规定，未在物业管理区域内显著位置公示维护保养信息的，由市场监督管理部门责令限期改正；逾期未改正的，处三千元以上三万元以下罚款。
电梯维护保养单位未依照本条例第二十八条第六项、第八项至第十项、第二十九条规定履行电梯维护保养义务的，由市场监督管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_a3a0b2eb69ac_48 := inBand 300000 3000000
theorem rule_a3a0b2eb69ac_48 (fen : Nat) :
    check_a3a0b2eb69ac_48 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_a3a0b2eb69ac_48 299999, check_a3a0b2eb69ac_48 300000, check_a3a0b2eb69ac_48 3000000, check_a3a0b2eb69ac_48 3000001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第四十九条　电梯检验、检测机构违反本条例第三十三条第三款规定，未按期实施检验、检测或者未及时出具检验、检测报告的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a3a0b2eb69ac_49 := inBand 1000000 5000000
theorem rule_a3a0b2eb69ac_49 (fen : Nat) :
    check_a3a0b2eb69ac_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3a0b2eb69ac_49 999999, check_a3a0b2eb69ac_49 1000000, check_a3a0b2eb69ac_49 5000000, check_a3a0b2eb69ac_49 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第五十条　乘用人违反本条例第二十四条第一款规定乘用电梯的，业主、业主委员会、物业管理委员会、物业服务企业或者其他电梯使用单位等有权予以劝阻，经劝阻仍不停止违法行为的，由公安机关处二十元以上二百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_a3a0b2eb69ac_50 := inBand 2000 20000
theorem rule_a3a0b2eb69ac_50 (fen : Nat) :
    check_a3a0b2eb69ac_50 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_a3a0b2eb69ac_50 1999, check_a3a0b2eb69ac_50 2000, check_a3a0b2eb69ac_50 20000, check_a3a0b2eb69ac_50 20001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第五十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_a3a0b2eb69ac_54 := reached 20240501
theorem rule_a3a0b2eb69ac_54 (d : Nat) (h : check_a3a0b2eb69ac_54 d) (later : Nat) (le : d ≤ later) :
    check_a3a0b2eb69ac_54 later := reached_later h le
example : ¬ check_a3a0b2eb69ac_54 20240430 ∧ check_a3a0b2eb69ac_54 20240501 := by
  unfold check_a3a0b2eb69ac_54 reached
  decide

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文
第二十九条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_f52c6c48e12c_29 := reached 20250301
theorem rule_f52c6c48e12c_29 (d : Nat) (h : check_f52c6c48e12c_29 d) (later : Nat) (le : d ≤ later) :
    check_f52c6c48e12c_29 later := reached_later h le
example : ¬ check_f52c6c48e12c_29 20250228 ∧ check_f52c6c48e12c_29 20250301 := by
  unfold check_f52c6c48e12c_29 reached
  decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文
第四十二条　公园内禁止下列行为：
（一）乱扔果皮、纸屑、烟蒂等废弃物，随地吐痰、便溺；
（二）在建（构）筑物、标志标牌、树木上涂写、刻画；
（三）在非指定区域游泳、滑冰、垂钓、烧烤、宿营；
（四）恐吓动物或者在非投喂区投喂动物；
（五）伤害、捕杀动物；
（六）擅自砍伐、移植公园内树木；
（七）损毁、采挖花草，损坏各类设施、设备；
（八）营火和在禁火区使用明火；
（九）算命、占卜等活动；
（十）散发商业性广告宣传品、流动兜售物品；
（十一）其他影响园容、景观和环境卫生，或者妨碍人身、财产安全的行为。
禁止行为 · 「公园内禁止下列行为：」
-/
def check_8f2a63b7cb35_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_8f2a63b7cb35_42 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_8f2a63b7cb35_42 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_8f2a63b7cb35_42, and_assoc]
example : (check_8f2a63b7cb35_42 false false false false false false false false false false false, check_8f2a63b7cb35_42 false false false false false false false false false false true, check_8f2a63b7cb35_42 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文
第四十四条　公园建设单位违反本条例规定，有下列行为之一的，由有关机关责令改正，依法给予处罚：
（一）不按照公园规划和设计方案建设的；
（二）不按照依法批准的土地用途和规划建设的；
（三）未组织竣工验收或者验收不合格擅自交付使用的，以及对不合格的建设工程按照合格工程验收的。
任一情形 · 「公园建设单位违反本条例规定，有下列行为之一的，由有关机关责令改正，依法给予处罚：」
-/
def check_8f2a63b7cb35_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8f2a63b7cb35_44 (x1 x2 x3 : Bool) :
    check_8f2a63b7cb35_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8f2a63b7cb35_44, and_assoc]
example : (check_8f2a63b7cb35_44 false false false, check_8f2a63b7cb35_44 false false true, check_8f2a63b7cb35_44 true false false) =
    (false, true, true) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文
第四十五条　违反本条例第三十六条第一款规定，利用公园场地或者设施临时举办展览、宣传、演出、影视剧拍摄、商业摄影等活动，损坏公园设施或者景观的，由公园行政主管部门责令改正；拒不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8f2a63b7cb35_45 := inBand 100000 500000
theorem rule_8f2a63b7cb35_45 (fen : Nat) :
    check_8f2a63b7cb35_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8f2a63b7cb35_45 99999, check_8f2a63b7cb35_45 100000, check_8f2a63b7cb35_45 500000, check_8f2a63b7cb35_45 500001) =
    (false, true, true, false) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文
第四十八条　违反本条例第四十二条第一项规定的，由城市管理主管部门责令改正、采取补救措施，可以给予警告，并可以处二十元以上二百元以下罚款。
违反本条例第四十二条第二项规定的，由城市管理主管部门责令限期改正，采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款。其中，对有组织地利用涂写、刻画进行宣传的，可以处二千元以上二万元以下罚款。
违反本条例第四十二条第三项、第四项、第八项、第九项、第十项规定，劝阻无效的，由公园行政主管部门给予警告，责令改正；拒不改正的，处以二十元以上五十元以下罚款。
违反本条例第四十二条第五项规定，劝阻无效的，由公园行政主管部门给予警告，责令改正；拒不改正的，处以五十元以上二百元以下罚款。
违反本条例第四十二条第六项、第七项规定的，由公园行政主管部门责令停止侵害，可以并处树木价值一倍以上五倍以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_8f2a63b7cb35_48 := inBand 2000 20000
theorem rule_8f2a63b7cb35_48 (fen : Nat) :
    check_8f2a63b7cb35_48 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_8f2a63b7cb35_48 1999, check_8f2a63b7cb35_48 2000, check_8f2a63b7cb35_48 20000, check_8f2a63b7cb35_48 20001) =
    (false, true, true, false) := by decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文
第三十条　农贸市场开办者违反本条例第十一条规定，有下列情形之一的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处五千元以上三万元以下罚款：
（一）未建立或者落实食品安全管理制度的；
（二）未按照要求配备食品安全管理人员、专业技术人员，或者未按照要求组织食品安全知识培训的；
（三）未查验食用农产品产地证明或者购货凭证、合格证明文件的；
（四）未经抽样检验或者快速检测合格，允许无产地证明或者购货凭证、合格证明文件的食用农产品入场销售的。
农贸市场开办者违反本条例第十一条第六项规定，经营动物、动物产品不具备国务院农业农村主管部门规定的动物防疫条件的，由农业农村部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_033bdbfc7ceb_30 := inBand 500000 3000000
theorem rule_033bdbfc7ceb_30 (fen : Nat) :
    check_033bdbfc7ceb_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_033bdbfc7ceb_30 499999, check_033bdbfc7ceb_30 500000, check_033bdbfc7ceb_30 3000000, check_033bdbfc7ceb_30 3000001) =
    (false, true, true, false) := by decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文
第三十一条　农贸市场开办者有违反本条例第十二条规定情形的，依照下列规定处罚：
（一）消防设施、器材或者消防安全标志的配置、设置不符合有关标准，或者未保持完好有效的，由消防救援机构责令改正，处五千元以上五万元以下罚款；
（二）未将事故隐患排查治理情况如实记录或者未向从业人员通报的，由应急管理部门或者其他负有安全生产监督管理职责的部门责令限期改正，处一万元以上十万元以下罚款；逾期不改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款；
（三）未按照规定制定生产安全事故应急救援预案或者未定期组织应急演练的，依照前项规定处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_033bdbfc7ceb_31 := inBand 500000 5000000
theorem rule_033bdbfc7ceb_31 (fen : Nat) :
    check_033bdbfc7ceb_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_033bdbfc7ceb_31 499999, check_033bdbfc7ceb_31 500000, check_033bdbfc7ceb_31 5000000, check_033bdbfc7ceb_31 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文
第三十三条　农贸市场开办者有违反本条例第十四条规定情形的，依照下列规定处罚：
（一）未按照规定实行分区销售的，由市场监督管理部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款；
（二）未核验和复印保存场内经营者的营业执照、许可证件等资料的，由市场监督管理部门责令改正，可以根据情节单处或者并处警告、五千元以上五万元以下罚款；情节严重的，责令停业整顿；
（三）未在农贸市场醒目位置及时公布食品安全、投诉举报电话等信息的，由市场监督管理部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款；
（四）未设置方便消费者使用的公平秤的，由市场监督管理部门责令限期改正，处五百元以上一千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_033bdbfc7ceb_33 := inBand 500000 5000000
theorem rule_033bdbfc7ceb_33 (fen : Nat) :
    check_033bdbfc7ceb_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_033bdbfc7ceb_33 499999, check_033bdbfc7ceb_33 500000, check_033bdbfc7ceb_33 5000000, check_033bdbfc7ceb_33 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文
第三十四条　场内经营者有违反本条例第十五条规定情形的，依照下列规定处罚：
（一）不执行市场分区销售规定的，由市场监督管理部门责令限期改正；逾期不改正的，可以处五百元以上二千元以下罚款；
（二）未如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，未保存相关凭证，或者记录和凭证保存期限少于六个月的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证；
（三）经营直接入口食品、豆制品、熟食制品等商品，未配备使用防尘、防蝇、防鼠、防虫等设备或者设施的，由市场监督管理部门责令限期改正，可以处五十元以上五百元以下罚款；
（四）使用不合格的计量器具，造成消费者损失，或者故意破坏计量器具精准度的，由市场监督管理部门责令赔偿损失，没收计量器具和违法所得，可以并处一千元以上二千元以下罚款；
（五）乱泼污水、乱倒垃圾的，由城市管理部门责令纠正违法行为，采取补救措施，可以处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_033bdbfc7ceb_34 := inBand 50000 200000
theorem rule_033bdbfc7ceb_34 (fen : Nat) :
    check_033bdbfc7ceb_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_033bdbfc7ceb_34 49999, check_033bdbfc7ceb_34 50000, check_033bdbfc7ceb_34 200000, check_033bdbfc7ceb_34 200001) =
    (false, true, true, false) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第五十七条　地方性法规经市人民代表大会或者常务委员会会议通过后，应当在通过之日起十五日内将报请批准的地方性法规的书面报告、文本、说明和有关资料报送省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_3416fc61315e_57 := remaining .day 15
theorem rule_3416fc61315e_57 (used : Nat) :
    (∃ r : Int, check_3416fc61315e_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3416fc61315e_57 .day 14, check_3416fc61315e_57 .day 15, check_3416fc61315e_57 .day 16, check_3416fc61315e_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第六十五条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，及时在《扬州市人民代表大会常务委员会会报》、扬州人大网和《扬州日报》上刊载，并在公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_3416fc61315e_65 := remaining .day 30
theorem rule_3416fc61315e_65 (used : Nat) :
    (∃ r : Int, check_3416fc61315e_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3416fc61315e_65 .day 29, check_3416fc61315e_65 .day 30, check_3416fc61315e_65 .day 31, check_3416fc61315e_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文
第二十五条　在大运河物质文化遗产保护范围和建设控制地带内，禁止下列行为：
（一）刻划、涂污或者损毁、擅自修缮、拆除不可移动文物、历史建筑；
（二）涂污、损毁或者擅自移动、拆除大运河文化遗产保护标识标志、界桩界标；
（三）损毁闸、坝、堤岸等水工设施，大运河水文、水质监测等设施，交通标识、标志、助航导航设施，通讯、照明设施，防护、警示设施；
（四）擅自占用、填堵、围圈、覆盖或者挖掘河道；
（五）擅自打井、挖塘、采砂、挖渠、取土、建坟、立碑、深翻土地、平整土丘等可能影响大运河文化遗产安全及其环境的活动；
（六）向水体或者在坡岸倾倒、堆放垃圾、废料、泥沙、泥浆、工程渣土等废弃物；
（七）其他破坏大运河文化遗产的行为。
禁止行为 · 「在大运河物质文化遗产保护范围和建设控制地带内，禁止下列行为：」
-/
def check_cf5176a3d232_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cf5176a3d232_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cf5176a3d232_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cf5176a3d232_25, and_assoc]
example : (check_cf5176a3d232_25 false false false false false false false, check_cf5176a3d232_25 false false false false false false true, check_cf5176a3d232_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文
第四十三条　违反本条例第十八条第二款规定，擅自在文物保护单位的保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，或者在文物保护单位的建设控制地带内进行建设工程，其工程设计方案未依法履行报批程序，对文物保护单位的历史风貌造成破坏的，由文化广电和旅游（文物）部门责令改正；造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_cf5176a3d232_43 := inBand 5000000 50000000
theorem rule_cf5176a3d232_43 (fen : Nat) :
    check_cf5176a3d232_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_cf5176a3d232_43 4999999, check_cf5176a3d232_43 5000000, check_cf5176a3d232_43 50000000, check_cf5176a3d232_43 50000001) =
    (false, true, true, false) := by decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文
第四十四条　违反本条例第二十五条第二项规定，涂污、损毁或者擅自移动、拆除大运河文化遗产保护标识标志、界桩界标的，由文化广电和旅游（文物）部门责令改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cf5176a3d232_44 := inBand 1000000 5000000
theorem rule_cf5176a3d232_44 (fen : Nat) :
    check_cf5176a3d232_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cf5176a3d232_44 999999, check_cf5176a3d232_44 1000000, check_cf5176a3d232_44 5000000, check_cf5176a3d232_44 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文
第四十一条　违反本条例第十六条第二款规定，养老服务机构或者从业人员侵害老年人合法权益的，由民政部门责令改正，予以警告；情节严重的，对机构处以三千元以上三万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚；造成老年人人身伤害或者财产损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_4c8ef561e37f_41 := inBand 300000 3000000
theorem rule_4c8ef561e37f_41 (fen : Nat) :
    check_4c8ef561e37f_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_4c8ef561e37f_41 299999, check_4c8ef561e37f_41 300000, check_4c8ef561e37f_41 3000000, check_4c8ef561e37f_41 3000001) =
    (false, true, true, false) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第三十三条　任何单位和个人不得有下列行为：
（一）擅自设置道路停车泊位；
（二）擅自通过设置地桩、地锁、锥筒等障碍物以及使用其他物品占用道路停车泊位，影响机动车在泊位内停车；
（三）在道路停车泊位不按照停车种类、停放方向、停放时段停放，停放时车身超出停车泊位；
（四）在道路停车泊位设施、设备上涂抹刻划或者张贴悬挂广告、招牌、标语等；
（五）损坏道路停车泊位设施、设备；
（六）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_0512061ac914_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0512061ac914_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0512061ac914_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0512061ac914_33, and_assoc]
example : (check_0512061ac914_33 false false false false false false, check_0512061ac914_33 false false false false false true, check_0512061ac914_33 true false false false false false) =
    (false, true, true) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第四十七条　违反本条例第二十三条规定，有下列情形之一的，由公安机关责令改正；拒不改正的，处二百元以上五百元以下罚款：
（一）未制定经营、车辆停放、环境卫生、设施和设备维护保养等管理制度的；
（二）标志、标线不清晰、不醒目、不规范，设施、设备运行不正常的；
（三）工作人员未佩戴统一标志上岗的；
（四）未将停车泊位使用信息实时上传停车信息综合管理服务平台的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0512061ac914_47 := inBand 20000 50000
theorem rule_0512061ac914_47 (fen : Nat) :
    check_0512061ac914_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0512061ac914_47 19999, check_0512061ac914_47 20000, check_0512061ac914_47 50000, check_0512061ac914_47 50001) =
    (false, true, true, false) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第五十条　违反本条例第三十八条第一款规定，互联网租赁非机动车经营单位未及时清理违规停放车辆，影响市容环卫的，由城市管理主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0512061ac914_50 := inBand 500000 5000000
theorem rule_0512061ac914_50 (fen : Nat) :
    check_0512061ac914_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0512061ac914_50 499999, check_0512061ac914_50 500000, check_0512061ac914_50 5000000, check_0512061ac914_50 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第五十一条　负有停车场建设和管理职责的部门及其工作人员有下列情形之一，由有权机关对直接负责的主管人员和其他直接责任人员给予处分：
（一）未按照规定制定停车场专项规划的；
（二）不执行或者擅自变更停车场专项规划的；
（三）未按照规定制定停车场建设年度计划或者未按照年度计划开展停车场建设工作的；
（四）未按照要求组织建设停车信息综合管理服务平台的；
（五）不履行监督检查职责或者发现违法行为不予查处的；
（六）其他未依法履行职责的行为。
任一情形 · 「负有停车场建设和管理职责的部门及其工作人员有下列情形之一，由有权机关对直接负责的主管人员和其他直接责任人员给予处分：」
-/
def check_0512061ac914_51 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0512061ac914_51 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0512061ac914_51 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0512061ac914_51, and_assoc]
example : (check_0512061ac914_51 false false false false false false, check_0512061ac914_51 false false false false false true, check_0512061ac914_51 true false false false false false) =
    (false, true, true) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第三十一条　违反本条例规定，工程建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由住房和城乡建设等主管部门责令改正，处以一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6a78c034ec17_31 := inBand 1000000 10000000
theorem rule_6a78c034ec17_31 (fen : Nat) :
    check_6a78c034ec17_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6a78c034ec17_31 999999, check_6a78c034ec17_31 1000000, check_6a78c034ec17_31 10000000, check_6a78c034ec17_31 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第三十二条　违反本条例规定，工程施工单位有下列行为之一的，由住房和城乡建设、交通运输、水利、生态环境等主管部门按照职责责令限期改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的；
（二）建筑土方未及时清运，或者在场地内堆存时未采用密闭式防尘网遮盖的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6a78c034ec17_32 := inBand 1000000 10000000
theorem rule_6a78c034ec17_32 (fen : Nat) :
    check_6a78c034ec17_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6a78c034ec17_32 999999, check_6a78c034ec17_32 1000000, check_6a78c034ec17_32 10000000, check_6a78c034ec17_32 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第三十四条　违反本条例规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，或者未按照规定路线行驶的，由城市管理、公安机关交通管理部门、交通运输等主管部门按照职责分工责令改正，处以二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_6a78c034ec17_34 := inBand 200000 2000000
theorem rule_6a78c034ec17_34 (fen : Nat) :
    check_6a78c034ec17_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6a78c034ec17_34 199999, check_6a78c034ec17_34 200000, check_6a78c034ec17_34 2000000, check_6a78c034ec17_34 2000001) =
    (false, true, true, false) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第三十五条　违反本条例规定，易产生扬尘污染的工业企业物料堆场和填埋场、消纳场、混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站等有下列行为之一的，由生态环境等主管部门责令改正，处以一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治：
（一）未密闭贮存煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、铁矿石等易产生扬尘的物料的；
（二）对不能密闭贮存的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的；
（三）装卸物料未采取密闭或者喷淋等方式防治扬尘污染的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_6a78c034ec17_35 := inBand 1000000 10000000
theorem rule_6a78c034ec17_35 (fen : Nat) :
    check_6a78c034ec17_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6a78c034ec17_35 999999, check_6a78c034ec17_35 1000000, check_6a78c034ec17_35 10000000, check_6a78c034ec17_35 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第三十六条　违反本条例规定，绿化作业施工单位有下列行为之一的，由住房和城乡建设等主管部门责令改正；拒不改正的，处以二千元以上二万元以下的罚款：
（一）施工和养护作业结束后二十四小时内未清运种植土、弃土且不采取覆盖、洒水抑尘等防尘措施的；
（二）栽植行道树所挖树穴在二十四小时内不能栽植，未对树穴和种植土采取覆盖、洒水等防尘措施的；
（三）对城市道路绿化带、行道树下的裸露地面未进行绿化和覆盖的；
（四）对道路中心隔离带、分车带以及路边进行绿化，回填土边缘未低于路缘石的。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_6a78c034ec17_36 := inBand 200000 2000000
theorem rule_6a78c034ec17_36 (fen : Nat) :
    check_6a78c034ec17_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6a78c034ec17_36 199999, check_6a78c034ec17_36 200000, check_6a78c034ec17_36 2000000, check_6a78c034ec17_36 2000001) =
    (false, true, true, false) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第三十七条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒不接受监督检查，或者在接受监督检查和调查处理时弄虚作假或者拒不提供必要资料的，由负有扬尘污染防治监督管理职责的部门责令改正，处五万元以上二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_6a78c034ec17_37 := inBand 5000000 20000000
theorem rule_6a78c034ec17_37 (fen : Nat) :
    check_6a78c034ec17_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6a78c034ec17_37 4999999, check_6a78c034ec17_37 5000000, check_6a78c034ec17_37 20000000, check_6a78c034ec17_37 20000001) =
    (false, true, true, false) := by decide

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文
第二十八条　在河道管理范围内禁止下列行为：
（一）设置妨碍行洪、排涝、输水的阻水设施和建（构）筑物；
（二）在行洪、排涝、输水的主要河道或者通道上设置拦河渔具、鱼罾、鱼簖等捕鱼设施；
（三）弃置、堆放废渣、垃圾等，向河道中倾倒渣土、排放泥浆；
（四）擅自砍伐护堤、护岸林木；
（五）在堤防和护堤地建房、放牧、开渠、打井、殡葬、扒翻种植等；
（六）炸鱼、毒鱼、电鱼；
（七）损坏堤防、护岸、闸坝等各类水工程建筑物以及防汛、水文、通讯、供电、观测等设施；
（八）其他妨碍河道运行、危害防洪安全、影响河势稳定和破坏河道水环境的行为。
禁止行为 · 「在河道管理范围内禁止下列行为：」
-/
def check_dbd6dfd775c8_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_dbd6dfd775c8_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_dbd6dfd775c8_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_dbd6dfd775c8_28, and_assoc]
example : (check_dbd6dfd775c8_28 false false false false false false false false, check_dbd6dfd775c8_28 false false false false false false false true, check_dbd6dfd775c8_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文
第三十三条　违反本条例第二十八条规定，有下列行为之一的，由水行政主管部门按照下列规定予以处罚：
（一）设置拦河渔具、鱼罾、鱼簖等捕鱼设施，影响行洪、排涝、输水的，责令停止违法行为，限期拆除；逾期不拆除的，依法强制拆除，可以处二百元以上一千元以下罚款；
（二）弃置、堆放废渣、垃圾等，向河道中倾倒渣土、排放泥浆的，责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下的罚款；
（三）擅自砍伐护堤、护岸林木的，责令纠正违法行为、赔偿损失、采取补救措施，没收违法所得，可以并处警告、一万元以下罚款；情节严重的或者造成重大损失的，可以并处一万元以上十万元以下罚款；
（四）在堤防和护堤地有放牧、开渠、打井、殡葬、扒翻种植等行为的，责令停止违法行为，限期改正或者采取其他补救措施，处一万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
任一情形 · 「违反本条例第二十八条规定，有下列行为之一的，由水行政主管部门按照下列规定予以处罚：」
-/
def check_dbd6dfd775c8_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dbd6dfd775c8_33 (x1 x2 x3 x4 : Bool) :
    check_dbd6dfd775c8_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dbd6dfd775c8_33, and_assoc]
example : (check_dbd6dfd775c8_33 false false false false, check_dbd6dfd775c8_33 false false false true, check_dbd6dfd775c8_33 true false false false) =
    (false, true, true) := by decide

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文
第二十六条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_1085ac98ba93_26 := reached 20251201
theorem rule_1085ac98ba93_26 (d : Nat) (h : check_1085ac98ba93_26 d) (later : Nat) (le : d ≤ later) :
    check_1085ac98ba93_26 later := reached_later h le
example : ¬ check_1085ac98ba93_26 20251130 ∧ check_1085ac98ba93_26 20251201 := by
  unfold check_1085ac98ba93_26 reached
  decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文
第四十四条　违反本条例第十八条规定，物业服务企业有下列情形之一的，由消防救援机构责令限期改正；逾期不改正的，处二千元以上二万元以下罚款：
（一）未保持消防车通道、消防车登高操作场地等标线完好有效的；
（二）未制定消防安全制度的；
（三）未定期对共用部位、设施开展防火巡查、检查的；
（四）未制定灭火和应急疏散预案的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7479e7864e22_44 := inBand 200000 2000000
theorem rule_7479e7864e22_44 (fen : Nat) :
    check_7479e7864e22_44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7479e7864e22_44 199999, check_7479e7864e22_44 200000, check_7479e7864e22_44 2000000, check_7479e7864e22_44 2000001) =
    (false, true, true, false) := by decide

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文
第四十五条　违反本条例第二十条规定，设置消防控制室的单位未将消防设施运行状态信息接入城市消防远程监控中心监测系统，或者擅自拆除、停用联网设施和传输网络的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7479e7864e22_45 := inBand 100000 500000
theorem rule_7479e7864e22_45 (fen : Nat) :
    check_7479e7864e22_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7479e7864e22_45 99999, check_7479e7864e22_45 100000, check_7479e7864e22_45 500000, check_7479e7864e22_45 500001) =
    (false, true, true, false) := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第四十四条　违反本条例第二十一条第一款规定，未在指定的地点分类投放生活垃圾的，由城市管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处二十元以上二百元以下的罚款。
违反本条例第二十一条第三款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾的，由城市管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本条例第二十一条第三款规定，个人擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧个人产生的生活垃圾的，由城市管理部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_de53272b50a8_44 := inBand 5000000 50000000
theorem rule_de53272b50a8_44 (fen : Nat) :
    check_de53272b50a8_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_de53272b50a8_44 4999999, check_de53272b50a8_44 5000000, check_de53272b50a8_44 50000000, check_de53272b50a8_44 50000001) =
    (false, true, true, false) := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第四十六条　违反本条例第二十八条第二款第二项规定，生活垃圾收集、运输单位将已分类的生活垃圾混合收集、运输的，由城市管理部门责令改正，处五千元以上五万元以下的罚款。
违反本条例第三十条第一款第一项规定，生活垃圾处置单位未按照国家、省有关规定和技术标准分类处置生活垃圾的，由城市管理部门责令限期改正，处三万元以上十万元以下的罚款。
生活垃圾收集、运输、处置单位违反有关约定的，还应当依法承担违约责任。
市城市管理部门应当将企业事业单位和其他生产经营者关于生活垃圾分类管理的违法信息依法记入信用记录。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_de53272b50a8_46 := inBand 500000 5000000
theorem rule_de53272b50a8_46 (fen : Nat) :
    check_de53272b50a8_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_de53272b50a8_46 499999, check_de53272b50a8_46 500000, check_de53272b50a8_46 5000000, check_de53272b50a8_46 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文
第二十四条　违反本条例第十四条规定，在畜禽养殖禁止区域内新建畜禽养殖场（小区）、新增畜禽养殖户的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，对畜禽养殖场（小区）处三万元以上十万元以下的罚款，对畜禽养殖户处三千元以上三万元以下的罚款，并报市、县（市、区）人民政府责令拆除或者关闭。
在饮用水水源保护区建设畜禽养殖场（小区）、新增畜禽养殖户的，由生态环境主管部门责令停止违法行为，对畜禽养殖场（小区）处十万元以上五十万元以下的罚款，对畜禽养殖户处一万元以上五万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_71acaa7a4db3_24 := inBand 3000000 10000000
theorem rule_71acaa7a4db3_24 (fen : Nat) :
    check_71acaa7a4db3_24 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_71acaa7a4db3_24 2999999, check_71acaa7a4db3_24 3000000, check_71acaa7a4db3_24 10000000, check_71acaa7a4db3_24 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文
第二十六条　违反本条例第十八条第一款规定，未及时收集、贮存、清运粪便、污水等畜禽养殖废弃物的，由生态环境主管部门责令改正，对畜禽养殖场（小区）可以处一万元以上十万元以下的罚款，对畜禽养殖户可以处三百元以上三千元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_71acaa7a4db3_26 := inBand 1000000 10000000
theorem rule_71acaa7a4db3_26 (fen : Nat) :
    check_71acaa7a4db3_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_71acaa7a4db3_26 999999, check_71acaa7a4db3_26 1000000, check_71acaa7a4db3_26 10000000, check_71acaa7a4db3_26 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文
第二十八条　违反本条例第十九条规定，排放畜禽养殖废弃物不符合国家或者地方规定的污染物排放标准或者总量控制指标，或者未经无害化处理直接向环境排放畜禽养殖废弃物的，由生态环境主管部门责令限期治理，对畜禽养殖场（小区）可以处五千元以上五万元以下的罚款。生态环境主管部门作出限期治理决定后，应当会同农业农村等有关部门对整改措施的落实情况及时进行核查，并向社会公布核查结果。
违反本条例第十九条规定，畜禽养殖废弃物未经处理向环境排放的，由生态环境保护主管部门责令改正，对畜禽养殖户处三千元以上三万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_71acaa7a4db3_28 := inBand 500000 5000000
theorem rule_71acaa7a4db3_28 (fen : Nat) :
    check_71acaa7a4db3_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_71acaa7a4db3_28 499999, check_71acaa7a4db3_28 500000, check_71acaa7a4db3_28 5000000, check_71acaa7a4db3_28 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文
第二十九条　违反本条例第二十条规定，对染疫畜禽及其排泄物、染疫畜禽产品等未按照规定处置的，由农业农村主管部门责令限期处理；逾期不处理的，由农业农村主管部门委托有关单位代为处理，所需费用由违法行为人承担，处五千元以上五万元以下的罚款。对病死或者死因不明的畜禽尸体等未按照规定处置的，由农业农村主管部门责令改正，处三千元以上三万元以下的罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_71acaa7a4db3_29 := inBand 500000 5000000
theorem rule_71acaa7a4db3_29 (fen : Nat) :
    check_71acaa7a4db3_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_71acaa7a4db3_29 499999, check_71acaa7a4db3_29 500000, check_71acaa7a4db3_29 5000000, check_71acaa7a4db3_29 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文
第三十一条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_71acaa7a4db3_31 := reached 20240301
theorem rule_71acaa7a4db3_31 (d : Nat) (h : check_71acaa7a4db3_31 d) (later : Nat) (le : d ≤ later) :
    check_71acaa7a4db3_31 later := reached_later h le
example : ¬ check_71acaa7a4db3_31 20240229 ∧ check_71acaa7a4db3_31 20240301 := by
  unfold check_71acaa7a4db3_31 reached
  decide

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文
第四十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_cf29c02bb1a5_46 := reached 20250101
theorem rule_cf29c02bb1a5_46 (d : Nat) (h : check_cf29c02bb1a5_46 d) (later : Nat) (le : d ≤ later) :
    check_cf29c02bb1a5_46 later := reached_later h le
example : ¬ check_cf29c02bb1a5_46 20241231 ∧ check_cf29c02bb1a5_46 20250101 := by
  unfold check_cf29c02bb1a5_46 reached
  decide

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文
第二十九条　在风景名胜区内禁止下列破坏景观、设施以及自然资源和生态环境的行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）未经批准擅自引进、释放或者丢弃外来物种；
（四）使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（五）捕杀野生动物；
（六）未经批准砍伐林木；
（七）在禁火区内吸烟、生火或者在指定地点以外的区域烧香点烛；
（八）在建（构）筑物、树木等景物或者设施上刻划、涂污；
（九）有关法律、法规禁止的其他行为。
禁止行为 · 「在风景名胜区内禁止下列破坏景观、设施以及自然资源和生态环境的行为：」
-/
def check_d20a6d265fb1_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_d20a6d265fb1_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_d20a6d265fb1_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_d20a6d265fb1_29, and_assoc]
example : (check_d20a6d265fb1_29 false false false false false false false false false, check_d20a6d265fb1_29 false false false false false false false false true, check_d20a6d265fb1_29 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文
第三十八条　进入或者居住在风景名胜区内的人员，应当自觉遵守风景名胜区的有关规定，共同维护风景名胜区管理秩序。
风景名胜区内禁止下列违反管理秩序的行为：
（一）在禁止区域游泳、垂钓、宿营；
（二）擅自开展非机动车辆营运活动；
（三）强行向游客提供服务或者兜售商品；
（四）擅自搭棚、设摊、设点、扩面经营；
（五）反复纠缠、强行讨要或者以其他滋扰他人的方式乞讨；
（六）假冒宗教教职人员从事宗教活动或者骗取钱财等违法活动；
（七）其他违反风景名胜区管理秩序的行为。
禁止行为 · 「风景名胜区内禁止下列违反管理秩序的行为：」
-/
def check_d20a6d265fb1_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d20a6d265fb1_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d20a6d265fb1_38 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d20a6d265fb1_38, and_assoc]
example : (check_d20a6d265fb1_38 false false false false false false false, check_d20a6d265fb1_38 false false false false false false true, check_d20a6d265fb1_38 true false false false false false false) =
    (false, true, true) := by decide

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文
第四十一条　违反本条例第十五条规定，在风景名胜区内从事禁止范围以外的建设活动，未经风景名胜区管委会审核的，由风景名胜区管委会责令停止建设、限期拆除，对个人处二万元以上五万元以下的罚款，对单位处二十万元以上五十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d20a6d265fb1_41 := inBand 2000000 5000000
theorem rule_d20a6d265fb1_41 (fen : Nat) :
    check_d20a6d265fb1_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d20a6d265fb1_41 1999999, check_d20a6d265fb1_41 2000000, check_d20a6d265fb1_41 5000000, check_d20a6d265fb1_41 5000001) =
    (false, true, true, false) := by decide

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文
第四十二条　违反本条例第二十九条第七项规定的，由风景名胜区管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，并处五十元以上二百元以下的罚款；造成损失的，应当予以赔偿，并依法承担相应的责任。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_d20a6d265fb1_42 := inBand 5000 20000
theorem rule_d20a6d265fb1_42 (fen : Nat) :
    check_d20a6d265fb1_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d20a6d265fb1_42 4999, check_d20a6d265fb1_42 5000, check_d20a6d265fb1_42 20000, check_d20a6d265fb1_42 20001) =
    (false, true, true, false) := by decide

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文
第四十三条　违反本条例第三十一条规定的，由风景名胜区管委会依据国务院《风景名胜区条例》责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_d20a6d265fb1_43 := inBand 5000000 10000000
theorem rule_d20a6d265fb1_43 (fen : Nat) :
    check_d20a6d265fb1_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d20a6d265fb1_43 4999999, check_d20a6d265fb1_43 5000000, check_d20a6d265fb1_43 10000000, check_d20a6d265fb1_43 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文
第四十六条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_d20a6d265fb1_46 := reached 20260201
theorem rule_d20a6d265fb1_46 (d : Nat) (h : check_d20a6d265fb1_46 d) (later : Nat) (le : d ≤ later) :
    check_d20a6d265fb1_46 later := reached_later h le
example : ¬ check_d20a6d265fb1_46 20260131 ∧ check_d20a6d265fb1_46 20260201 := by
  unfold check_d20a6d265fb1_46 reached
  decide

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文
第二十四条　本条例自2025年7月15日起施行。
施行日 · 「本条例自2025年7月15日起施行。」
-/
def check_e68fea1272ce_24 := reached 20250715
theorem rule_e68fea1272ce_24 (d : Nat) (h : check_e68fea1272ce_24 d) (later : Nat) (le : d ≤ later) :
    check_e68fea1272ce_24 later := reached_later h le
example : ¬ check_e68fea1272ce_24 20250714 ∧ check_e68fea1272ce_24 20250715 := by
  unfold check_e68fea1272ce_24 reached
  decide

end LocalLaw.Supplement
