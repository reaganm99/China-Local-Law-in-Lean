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

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第十一条　建设单位应当在出售新建房屋前制定临时管理规约。前期物业服务合同和临时管理规约由建设单位在售房时向买受人明示并经买受人书面确认。
建设单位、物业服务企业应当自签订物业服务合同和制定临时管理规约之日起十日内，持上述资料向物业所在地住房和城乡建设主管部门、街道办事处（乡镇人民政府）备案。
日数余量 · 「自签订物业服务合同和制定临时管理规约之日起十日内」
-/
def check_59faf37ad97a_11 := remaining .day 10
theorem rule_59faf37ad97a_11 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_59faf37ad97a_11 .day 9, check_59faf37ad97a_11 .day 10, check_59faf37ad97a_11 .day 11, check_59faf37ad97a_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第十三条　物业交付十五日前，建设单位与前期物业服务企业应当在住房和城乡建设主管部门的监督下，完成物业共用部位、共用设施设备的承接查验，并签订物业承接查验协议，作为前期物业服务合同的补充协议。
在办理承接查验手续时，建设单位应当向前期物业服务企业移交下列资料：
（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、管线、地下管网工程竣工图等竣工验收资料；
（二）设施设备清单及其安装、使用和维护保养等技术资料、出厂资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）物业管理所必需的其他资料。
前期物业服务企业应当自物业承接查验完成之日起三十日内，持建设单位移交的资料以及承接查验形成的资料向住房和城乡建设主管部门备案。
日数余量 · 「自物业承接查验完成之日起三十日内」
-/
def check_59faf37ad97a_13 := remaining .day 30
theorem rule_59faf37ad97a_13 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_59faf37ad97a_13 .day 29, check_59faf37ad97a_13 .day 30, check_59faf37ad97a_13 .day 31, check_59faf37ad97a_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第十七条　一个物业管理区域内，房屋出售并交付的建筑面积达到建筑物总面积百分之五十以上的，建设单位应当在三十日内向物业所在地的街道办事处（乡镇人民政府）提出召开首次业主大会的书面报告，并提供相应资料。
建设单位未及时书面报告的以及未成立业主大会的原有住宅小区，十名以上业主可以联名向物业所在地的街道办事处（乡镇人民政府）提出召开首次业主大会的书面要求。
日数余量 · 「三十日内」
-/
def check_59faf37ad97a_17 := remaining .day 30
theorem rule_59faf37ad97a_17 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_59faf37ad97a_17 .day 29, check_59faf37ad97a_17 .day 30, check_59faf37ad97a_17 .day 31, check_59faf37ad97a_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第十八条　街道办事处（乡镇人民政府）应当在接到建设单位书面报告或者业主书面要求后的三十日内，会同住房和城乡建设主管部门组建业主大会筹备组（以下简称筹备组）。筹备组应当自成立之日起七日内，将成员名单在物业管理区域内公告。
筹备组由业主、建设单位代表，物业所在地的街道办事处（乡镇人民政府）、住房和城乡建设主管部门、居（村）民委员会代表组成。筹备组人数应当为五至十一人的单数，其中业主代表人数所占比例应当不低于筹备组总人数的二分之一。筹备组组长由街道办事处（乡镇人民政府）代表担任。
筹备组中的业主代表，由街道办事处（乡镇人民政府）或者居（村）民委员会组织业主推荐产生。街道办事处（乡镇人民政府）应当对拟进入筹备组的业主代表进行资格审查。
日数余量 · 「三十日内」
-/
def check_59faf37ad97a_18 := remaining .day 30
theorem rule_59faf37ad97a_18 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_59faf37ad97a_18 .day 29, check_59faf37ad97a_18 .day 30, check_59faf37ad97a_18 .day 31, check_59faf37ad97a_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第二十条　筹备组中的业主代表应当具有完全民事行为能力，遵守有关法律法规，热心公益事业，责任心强，具有一定的组织能力和文化水平。
业主有下列情形之一的，不得担任筹备组中的业主代表：
（一）本人或者其配偶、直系亲属在同一物业管理区域内的物业服务企业任职，或者与该物业服务企业有其他利害关系的；
（二）索取、非法收受建设单位、物业服务企业财物的；
（三）违法搭建建筑物、构筑物，破坏房屋承重结构、主体结构的；
（四）有个人信用不良记录且未消除的；
（五）受过拘留处罚或者刑事处罚的；
（六）其他不适合担任筹备组中业主代表的情形。
任一情形 · 「业主有下列情形之一的，不得担任筹备组中的业主代表：」
-/
def check_59faf37ad97a_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_59faf37ad97a_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_59faf37ad97a_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_59faf37ad97a_20, and_assoc]
example : (check_59faf37ad97a_20 false false false false false false, check_59faf37ad97a_20 false false false false false true, check_59faf37ad97a_20 true false false false false false) =
    (false, true, true) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第二十八条　业主委员会成员由五至十一人单数组成。业主委员会成员实行任期制，每届任期为三至五年，可以连选连任，具体由业主大会议事规则确定。
业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会成员中推选主任、副主任。
日数余量 · 「自选举产生之日起七日内」
-/
def check_59faf37ad97a_28 := remaining .day 7
theorem rule_59faf37ad97a_28 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_59faf37ad97a_28 .day 6, check_59faf37ad97a_28 .day 7, check_59faf37ad97a_28 .day 8, check_59faf37ad97a_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第三十二条　业主委员会成员有下列情形之一的，其业主委员会成员资格自行终止：
（一）丧失业主身份的；
（二）丧失完全民事行为能力，或者因疾病等原因丧失履行职务能力的；
（三）被依法追究刑事责任的；
（四）无正当理由三次不参加业主委员会会议的；
（五）利用成员资格，索取或者收受建设单位、物业服务企业、其他有关单位、个人的财物的。
任一情形 · 「业主委员会成员有下列情形之一的，其业主委员会成员资格自行终止：」
-/
def check_59faf37ad97a_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_59faf37ad97a_32 (x1 x2 x3 x4 x5 : Bool) :
    check_59faf37ad97a_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_59faf37ad97a_32, and_assoc]
example : (check_59faf37ad97a_32 false false false false false, check_59faf37ad97a_32 false false false false true, check_59faf37ad97a_32 true false false false false) =
    (false, true, true) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第三十四条　业主委员会任期届满六十日前，应当书面报告街道办事处（乡镇人民政府）。街道办事处（乡镇人民政府）应当在收到书面报告之日起三十日内组建换届改选小组。业主委员会任期届满前，换届改选小组组织召开业主（代表）大会会议选举产生新一届业主委员会。
业主委员会未按照前款规定报告的，街道办事处（乡镇人民政府）可以应业主书面要求组建换届改选小组，由换届改选小组组织召开业主（代表）大会会议选举产生新一届业主委员会。
换届改选小组由业主代表、街道办事处（乡镇人民政府）代表、居（村）民委员会代表组成。换届改选小组人数应当为单数，其中业主代表应当符合本条例第二十条的规定，人数所占比例应当不低于换届改选小组总人数的二分之一。换届改选小组组长由街道办事处（乡镇人民政府）代表担任。
换届改选小组产生至新一届业主委员会选举产生期间，业主委员会不得组织召开业主（代表）大会会议对下列事项作出决定：
（一）选聘、解聘物业服务企业；
（二）调整物业收费标准；
（三）除发生危及房屋安全和人身财产安全的应急维修之外的物业维修、更新、改造等重大事项；
（四）其他重大事项。
日数余量 · 「三十日内」
-/
def check_59faf37ad97a_34 := remaining .day 30
theorem rule_59faf37ad97a_34 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_59faf37ad97a_34 .day 29, check_59faf37ad97a_34 .day 30, check_59faf37ad97a_34 .day 31, check_59faf37ad97a_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第三十五条　业主委员会应当自换届改选小组成立之日起十日内，将其保管的有关财务凭证、业主清册、会议纪要等档案资料、印章及其他属于业主（代表）大会所有的财物移交街道办事处（乡镇人民政府）保管。业主（代表）大会、业主委员会依法需要使用上述物品的，街道办事处（乡镇人民政府）应当及时提供。
街道办事处（乡镇人民政府）在新一届业主委员会选举产生并办理换届备案手续后十日内，将其保管的前款所述物品移交新一届业主委员会。
业主委员会不按时移交的，街道办事处（乡镇人民政府）、住房和城乡建设主管部门应当责令其限期移交。
日数余量 · 「自换届改选小组成立之日起十日内」
-/
def check_59faf37ad97a_35 := remaining .day 10
theorem rule_59faf37ad97a_35 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_59faf37ad97a_35 .day 9, check_59faf37ad97a_35 .day 10, check_59faf37ad97a_35 .day 11, check_59faf37ad97a_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第三十七条　物业管理委员会应当就物业共同管理事项征求全体业主意见，形成的决定应当在物业管理区域内显著位置公示，公示期不少于十日。
物业管理委员会应当自业主委员会选举产生之日起停止履行职责，并在七日内与业主委员会办理相关资料及财物移交手续后解散。
日数余量 · 「七日内」
-/
def check_59faf37ad97a_37 := remaining .day 7
theorem rule_59faf37ad97a_37 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_59faf37ad97a_37 .day 6, check_59faf37ad97a_37 .day 7, check_59faf37ad97a_37 .day 8, check_59faf37ad97a_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第四十一条　业主（代表）大会或者全体业主决定选聘物业服务企业进行物业管理的，应当通过招投标方式进行。经两次招投标，投标人均少于三人的，可以通过协议方式选聘物业服务企业。
业主委员会应当拟定选聘物业服务企业的方案。选聘方案经业主（代表）大会会议讨论表决通过后，由业主委员会在物业管理区域内显著位置公告。
物业服务企业应当自签订物业服务合同之日起十日内，向物业所在地住房和城乡建设主管部门、街道办事处（乡镇人民政府）备案。
日数余量 · 「自签订物业服务合同之日起十日内」
-/
def check_59faf37ad97a_41 := remaining .day 10
theorem rule_59faf37ad97a_41 (used : Nat) :
    (∃ r : Int, check_59faf37ad97a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_59faf37ad97a_41 .day 9, check_59faf37ad97a_41 .day 10, check_59faf37ad97a_41 .day 11, check_59faf37ad97a_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第六十五条　物业管理区域内禁止下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构；
（二）违法搭建建筑物、构筑物，下挖地下空间；
（三）擅自改变物业使用性质；
（四）侵占或者破坏物业共用部位、共用设施设备，擅自移动、拆除共用设施设备；
（五）拆除、损坏电梯的部件、附属设施或者标志，强行开启电梯层门、轿门或者阻止电梯层门、轿门正常关闭，超过额定载荷使用电梯；
（六）损坏、挪用或者擅自拆除、停用消防设施和器材，占用、堵塞、封闭疏散通道、安全出口、消防车通道；
（七）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，或者存放、铺设超负荷物品，严重影响房屋安全；
（八）高空抛物；
（九）随意弃置垃圾、排放污水或者露天焚烧杂物，制造超过规定标准的社会生活噪声，影响邻居通风、采光等；
（十）法律法规以及临时管理规约、管理规约禁止的其他行为。
禁止行为 · 「物业管理区域内禁止下列行为：」
-/
def check_59faf37ad97a_65 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_59faf37ad97a_65 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_59faf37ad97a_65 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_59faf37ad97a_65, and_assoc]
example : (check_59faf37ad97a_65 false false false false false false false false false false, check_59faf37ad97a_65 false false false false false false false false false true, check_59faf37ad97a_65 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第七十五条　建设单位违反本条例规定，按照下列规定给予处罚：
（一）违反本条例第十条规定，未通过招投标方式选聘前期物业服务企业，或者未经批准，擅自采用协议方式选聘前期物业服务企业的，由住房和城乡建设主管部门责令限期改正，给予警告，可以并处二万元以上十万元以下罚款；
（二）违反本条例第十三条第二款规定，未向前期物业服务企业移交有关资料的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；
（三）违反本条例第十九条第一款规定，未按时交存首次业主大会筹备经费的，由住房和城乡建设主管部门责令限期交存；逾期不交存的，处一万元以上五万元以下罚款；
（四）违反本条例第六十四条第三款规定，出售或者变相出售物业管理区域内人民防空工程停车位的，由人民防空主管部门对当事人给予警告，并责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。造成损失的，应当依法赔偿损失。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_59faf37ad97a_75 := inBand 1000000 5000000
theorem rule_59faf37ad97a_75 (fen : Nat) :
    check_59faf37ad97a_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_59faf37ad97a_75 999999, check_59faf37ad97a_75 1000000, check_59faf37ad97a_75 5000000, check_59faf37ad97a_75 5000001) =
    (false, true, true, false) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第七十六条　物业服务企业违反本条例规定，由住房和城乡建设主管部门按照下列规定给予处罚：
（一）违反本条例第十三条第三款、第四十一条第三款规定，未按时将相关材料报送备案的，责令限期改正；逾期不改正的，处五千元以上一万元以下罚款；
（二）违反本条例第四十四条规定，未在物业管理区域内显著位置公布相关信息或者公示的相关信息失实的，责令限期改正；逾期不改正的，处五千元以上一万元以下罚款；
（三）违反本条例第四十八条第二款规定，物业服务未达到合同约定标准的，责令限期改正；
（四）违反本条例第五十二条规定，退出物业管理区域时拒不履行交接义务，或者损坏、隐匿、销毁物业资料和财物的，责令改正，处一万元以上十万元以下罚款；
（五）违反本条例第六十六条规定，发现物业管理区域内有违法行为不予劝阻、制止，或者不及时报告的，处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_59faf37ad97a_76 := inBand 1000000 10000000
theorem rule_59faf37ad97a_76 (fen : Nat) :
    check_59faf37ad97a_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_59faf37ad97a_76 999999, check_59faf37ad97a_76 1000000, check_59faf37ad97a_76 10000000, check_59faf37ad97a_76 10000001) =
    (false, true, true, false) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第七十七条　业主和物业使用人违反本条例规定，按照下列规定给予处罚：
（一）违反本条例第六十条第二款规定，在物业管理区域内从室内引电线用于交通工具充电的，由消防救援机构责令改正；拒不改正的，处五百元以下罚款；
（二）违反本条例第六十五条第一项规定，损坏或者擅自变动房屋承重结构、主体结构的，由住房和城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款；
（三）违反本条例第六十五条第二项规定，违法搭建建筑物、构筑物，下挖地下空间的，由城市管理部门责令停止建设；尚可采取改正措施消除影响的，限期改正，处违法建设造价百分之五以上百分之十以下罚款；无法采取改正措施消除影响的，限期拆除或者回填。不能拆除或者回填的，没收实物或者违法所得，可以并处违法建设造价百分之十以下罚款；
（四）违反本条例第六十五条第三项规定，擅自改变物业使用性质的，由住房和城乡建设主管部门责令限期改正，恢复原状；逾期不改正、恢复原状的，处一万元以上五万元以下罚款；
（五）违反本条例第六十五条第四项规定，侵占或者破坏绿化设施、市政公用设施和环卫设施的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款；
（六）违反本条例第六十五条第六项规定，损坏、挪用或者擅自拆除、停用消防设施和器材，占用、堵塞、封闭疏散通道、安全出口、消防车通道的，由消防救援机构责令改正，处警告或者五百元以下罚款；拒不改正的，可以强制执行；
（七）违反本条例第六十五条第七项规定，存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品的，由公安机关依法处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_59faf37ad97a_77 := inBand 5000000 10000000
theorem rule_59faf37ad97a_77 (fen : Nat) :
    check_59faf37ad97a_77 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_59faf37ad97a_77 4999999, check_59faf37ad97a_77 5000000, check_59faf37ad97a_77 10000000, check_59faf37ad97a_77 10000001) =
    (false, true, true, false) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第七十八条　违反本条例第十一条第二款规定，建设单位、物业服务企业未按时将相关资料报送备案的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_59faf37ad97a_78 := inBand 500000 1000000
theorem rule_59faf37ad97a_78 (fen : Nat) :
    check_59faf37ad97a_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_59faf37ad97a_78 499999, check_59faf37ad97a_78 500000, check_59faf37ad97a_78 1000000, check_59faf37ad97a_78 1000001) =
    (false, true, true, false) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文
第七十九条　违反本条例第十三条规定，建设单位、物业服务企业未进行前期物业承接查验，并签订物业承接查验协议的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
建设单位、物业服务企业在前期物业承接查验过程中恶意串通、弄虚作假，侵害业主利益的，由住房和城乡建设主管部门处五万元以上二十万元以下罚款；给业主造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_59faf37ad97a_79 := inBand 2000000 10000000
theorem rule_59faf37ad97a_79 (fen : Nat) :
    check_59faf37ad97a_79 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_59faf37ad97a_79 1999999, check_59faf37ad97a_79 2000000, check_59faf37ad97a_79 10000000, check_59faf37ad97a_79 10000001) =
    (false, true, true, false) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文
第三十四条　禁止下列危害历史建筑的行为：
（一）损毁历史建筑；
（二）擅自拆除历史建筑；
（三）损坏历史建筑承重结构；
（四）在历史建筑内生产、储存、经营易燃、易爆、剧毒、放射性和腐蚀性等危险物品；
（五）擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质；
（六）擅自拆卸历史建筑构件；
（七）损毁历史建筑保护设施；
（八）填埋、覆压古井；
（九）对驿道、巷道挖毁、截断、覆盖、硬化改造以及盗挖石板等；
（十）在历史建筑上刻划、涂污；
（十一）损毁历史建筑保护标志；
（十二）其他危害历史建筑的行为。
禁止行为 · 「禁止下列危害历史建筑的行为：」
-/
def check_1df13cb0f7ea_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_1df13cb0f7ea_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_1df13cb0f7ea_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_1df13cb0f7ea_34, and_assoc]
example : (check_1df13cb0f7ea_34 false false false false false false false false false false false false, check_1df13cb0f7ea_34 false false false false false false false false false false false true, check_1df13cb0f7ea_34 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文
第三十七条　违反本条例第三十三条规定，未经批准在历史建筑保护范围内进行与历史建筑保护无关的工程建设或者爆破、钻探、挖掘等作业的，由县级人民政府有关部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_1df13cb0f7ea_37 := inBand 5000000 10000000
theorem rule_1df13cb0f7ea_37 (fen : Nat) :
    check_1df13cb0f7ea_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1df13cb0f7ea_37 4999999, check_1df13cb0f7ea_37 5000000, check_1df13cb0f7ea_37 10000000, check_1df13cb0f7ea_37 10000001) =
    (false, true, true, false) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文
第三十八条　违反本条例第三十四条第一项规定，在历史文化名城名镇名村范围外损毁历史建筑的，由县级人民政府住房和城乡建设主管部门责令停止违法行为，对单位处五万元以上五十万元以下罚款，对个人处二万元以上二十万元以下罚款。
违反本条例第三十四条第二项规定，在历史文化名城名镇名村范围外擅自拆除历史建筑的，由县级人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状，对单位处五万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；不能恢复原状的，对单位处十万元以上二十万元以下罚款，对个人处五万元以上十万元以下罚款。
违反本条例第三十四条第三项至第五项规定，在历史文化名城名镇名村范围外危害历史建筑的，由县级人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款。
违反本条例第三十四条第六项至第九项规定，在历史文化名城名镇名村范围外危害历史建筑的，由县级人民政府住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二万元以上五万元以下罚款，对个人并处二千元以上一万元以下罚款。
违反本条例第三十四条第十项规定，在历史文化名城名镇名村范围外的历史建筑上刻划、涂污的，由县级人民政府住房和城乡建设主管部门责令恢复原状或者采取其他补救措施，处五十元罚款；不能恢复原状的，处二千元以上五千元以下罚款。
违反本条例第三十四条第十一项规定，在历史文化名城名镇名村范围外损毁历史建筑保护标志的，由县级人民政府住房和城乡建设主管部门责令限期恢复原状；造成严重后果的，处一千元以上五千元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_1df13cb0f7ea_38 := inBand 5000000 50000000
theorem rule_1df13cb0f7ea_38 (fen : Nat) :
    check_1df13cb0f7ea_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1df13cb0f7ea_38 4999999, check_1df13cb0f7ea_38 5000000, check_1df13cb0f7ea_38 50000000, check_1df13cb0f7ea_38 50000001) =
    (false, true, true, false) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文
第四十四条　本条例自2019年5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_1df13cb0f7ea_44 := reached 20190501
theorem rule_1df13cb0f7ea_44 (d : Nat) (h : check_1df13cb0f7ea_44 d) (later : Nat) (le : d ≤ later) :
    check_1df13cb0f7ea_44 later := reached_later h le
example : ¬ check_1df13cb0f7ea_44 20190430 ∧ check_1df13cb0f7ea_44 20190501 := by
  unfold check_1df13cb0f7ea_44 reached
  decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文
第二十六条　违反本条例规定，有下列行为之一，由工程所在地城市管理部门依法处罚：
（一）建设单位、施工单位超过噪声排放标准排放建筑施工噪声的；
（二）建设单位、施工单位未按照规定取得证明，在噪声敏感建筑物集中区域晚上十点至次日早晨六点进行产生噪声的建筑施工作业的；
（三）施工单位未按照规定制定噪声污染防治实施方案，或者未采取有效措施减少振动、降低噪声的；
（四）因特殊需要必须连续施工作业，建设单位未按照规定公告附近居民的。
任一情形 · 「违反本条例规定，有下列行为之一，由工程所在地城市管理部门依法处罚：」
-/
def check_8a2ee72a6d2a_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8a2ee72a6d2a_26 (x1 x2 x3 x4 : Bool) :
    check_8a2ee72a6d2a_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8a2ee72a6d2a_26, and_assoc]
example : (check_8a2ee72a6d2a_26 false false false false, check_8a2ee72a6d2a_26 false false false true, check_8a2ee72a6d2a_26 true false false false) =
    (false, true, true) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文
第三十条　违反本条例规定，有下列行为之一，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款：
（一）在噪声敏感建筑物集中区域使用高音广播喇叭的；
（二）在噪声敏感建筑物集中区域，晚上十点至次日早晨六点，中等学校招生考试、高等学校招生统一考试期间全天，以高噪声方式进行干扰他人正常生活、工作和学习的娱乐、健身等活动的；
（三）中午十二点至下午两点、晚上八点至次日早晨八点，中等学校招生考试、高等学校招生统一考试前三天和考试期间全天，在已经竣工交付使用的住宅楼、商铺、办公楼等建筑物，进行产生噪声污染的室内装修活动的；
（四）未采取有效措施，从事宠物经营活动或者家庭饲养宠物发出的噪声干扰他人正常生活、工作和学习的；
（五）其他违反法律规定造成社会生活噪声污染的。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8a2ee72a6d2a_30 := inBand 20000 100000
theorem rule_8a2ee72a6d2a_30 (fen : Nat) :
    check_8a2ee72a6d2a_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8a2ee72a6d2a_30 19999, check_8a2ee72a6d2a_30 20000, check_8a2ee72a6d2a_30 100000, check_8a2ee72a6d2a_30 100001) =
    (false, true, true, false) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文
第三十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_8a2ee72a6d2a_33 := reached 20240501
theorem rule_8a2ee72a6d2a_33 (d : Nat) (h : check_8a2ee72a6d2a_33 d) (later : Nat) (le : d ≤ later) :
    check_8a2ee72a6d2a_33 later := reached_later h le
example : ¬ check_8a2ee72a6d2a_33 20240430 ∧ check_8a2ee72a6d2a_33 20240501 := by
  unfold check_8a2ee72a6d2a_33 reached
  decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第三十一条　禁止下列破坏城市绿化的行为：
（一）毁损、擅自占用城市绿地或者改变城市绿化规划用地性质；
（二）损害、砍伐、擅自移植古树名木、绿化树木；
（三）损害、擅自挖掘花坛、绿篱、草坪等花草植被；
（四）污损花箱、建筑小品、雕塑、护栏、喷淋亮化等设施；
（五）在绿地、风景林地内设摊经营、堆放物料、种植蔬菜、晾晒物品，倾倒垃圾、化学物品以及液化气残渣；
（六）其他破坏城市绿化的行为。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_b173d151d448_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b173d151d448_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b173d151d448_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b173d151d448_31, and_assoc]
example : (check_b173d151d448_31 false false false false false false, check_b173d151d448_31 false false false false false true, check_b173d151d448_31 true false false false false false) =
    (false, true, true) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第六十二条　县级以上人民政府城市管理主管部门在执法过程中，有关部门以及乡镇人民政府、街道办事处等单位应当予以协助配合。
城市管理主管部门调查取证时，需要有关单位出具专业意见的，应当出具协助通知书。有关单位应当自收到协助通知书之日起五个工作日内出具书面决定或者意见；情况复杂需要延期的应当书面说明理由并明确答复期限，且延长期限不得超过十个工作日。因法定事由不能提供协助的，应当以书面形式告知城市管理主管部门并说明理由。
工作日数余量 · 「自收到协助通知书之日起五个工作日内」
-/
def check_b173d151d448_62 := remaining .workday 5
theorem rule_b173d151d448_62 (used : Nat) :
    (∃ r : Int, check_b173d151d448_62 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b173d151d448_62 .workday 4, check_b173d151d448_62 .workday 5, check_b173d151d448_62 .workday 6, check_b173d151d448_62 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第六十五条　违反本条例第十五条第二款规定，由县级以上人民政府城市管理主管部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b173d151d448_65 := inBand 1000000 3000000
theorem rule_b173d151d448_65 (fen : Nat) :
    check_b173d151d448_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b173d151d448_65 999999, check_b173d151d448_65 1000000, check_b173d151d448_65 3000000, check_b173d151d448_65 3000001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第六十六条　违反本条例第二十条第二项规定，临街建筑物的防护、遮阳（雨）篷、空调外机等附属设施不符合城市容貌标准的，由县级以上人民政府城市管理主管部门责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
违反前款规定，逾期不改正的，依法强制拆除。
违反本条例第二十条第三项规定，建筑物、构筑物结构损坏、墙面剥离或者外立面污损未及时修缮、维护、清洗的，由城市管理主管部门责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
违反本条例第二十一条规定，由市、县人民政府报经省人民政府确定的监督管理部门按照《中华人民共和国城乡规划法》有关规定处罚。
无法确定违法行为人或者不及时拆除影响安全、交通的，可以依法强制拆除或者回填。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b173d151d448_66 := inBand 10000 50000
theorem rule_b173d151d448_66 (fen : Nat) :
    check_b173d151d448_66 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b173d151d448_66 9999, check_b173d151d448_66 10000, check_b173d151d448_66 50000, check_b173d151d448_66 50001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第六十七条　违反本条例第二十二条第二款规定，由县级以上人民政府城市管理主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
违反前款规定，逾期不改正的，依法强制拆除。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b173d151d448_67 := inBand 200000 1000000
theorem rule_b173d151d448_67 (fen : Nat) :
    check_b173d151d448_67 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b173d151d448_67 199999, check_b173d151d448_67 200000, check_b173d151d448_67 1000000, check_b173d151d448_67 1000001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第六十八条　违反本条例第二十四条第二款规定，由县级以上人民政府城市管理主管部门责令限期改正，造成损失的，依法承担赔偿责任；在地下管线安全范围内堆放物品的，并处五百元以上二千元以下罚款；挖掘取土、倾倒腐蚀性废液（渣）的，并处二千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b173d151d448_68 := inBand 50000 200000
theorem rule_b173d151d448_68 (fen : Nat) :
    check_b173d151d448_68 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b173d151d448_68 49999, check_b173d151d448_68 50000, check_b173d151d448_68 200000, check_b173d151d448_68 200001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第六十九条　违反本条例第三十一条规定，由县级以上人民政府城市管理主管部门责令限期改正，并按照下列规定予以处罚。造成损失的，依法承担赔偿责任。
1.  违反第一项规定，处五百元以上五千元以下罚款；
（二）违反第二项规定，损害、砍伐、擅自移植绿化树木的，处二百元以上一千元以下罚款；
（三）违反第三项至第五项规定，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_b173d151d448_69 := inBand 50000 500000
theorem rule_b173d151d448_69 (fen : Nat) :
    check_b173d151d448_69 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b173d151d448_69 49999, check_b173d151d448_69 50000, check_b173d151d448_69 500000, check_b173d151d448_69 500001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十条　违反本条例第三十四条第三款规定，由市、县人民政府报经省人民政府确定的监督管理部门责令限期改正，并处一万元以上五万元以下罚款；逾期不改正的，责令停业整顿。
违反本条例第三十五条第一款、第二款规定，由县级以上人民政府城市管理主管部门责令限期改正；逾期不改正的，用于非经营活动的，处五百元以上一千元以下罚款，用于经营活动的，处五千元以上一万元以下罚款。
违反本条例第三十五条第三款规定，由城市管理主管部门责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b173d151d448_70 := inBand 1000000 5000000
theorem rule_b173d151d448_70 (fen : Nat) :
    check_b173d151d448_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b173d151d448_70 999999, check_b173d151d448_70 1000000, check_b173d151d448_70 5000000, check_b173d151d448_70 5000001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十一条　违反本条例第三十六条第二款规定，擅自设置LED小广告、灯箱小广告、充气式广告装置、霓虹灯和悬挂经营性条幅、旗帜的，由县级以上人民政府城市管理主管部门处五百元以上二千元以下罚款，并可以暂扣有关宣传物品。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b173d151d448_71 := inBand 50000 200000
theorem rule_b173d151d448_71 (fen : Nat) :
    check_b173d151d448_71 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b173d151d448_71 49999, check_b173d151d448_71 50000, check_b173d151d448_71 200000, check_b173d151d448_71 200001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十二条　违反本条例第三十七条第一款、第三十八条第二款规定，招牌、公共信息标识设置不符合相关规定的，由县级以上人民政府城市管理主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本条例第三十七条第二款、第三款规定，影响城市容貌的，由城市管理主管部门责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b173d151d448_72 := inBand 100000 500000
theorem rule_b173d151d448_72 (fen : Nat) :
    check_b173d151d448_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b173d151d448_72 99999, check_b173d151d448_72 100000, check_b173d151d448_72 500000, check_b173d151d448_72 500001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十三条　违反本条例第三十九条第一款第一项至第五项规定，由县级以上人民政府城市管理主管部门责令其纠正违法行为、采取补救措施，并按照下列规定予以处罚：
（一）违反第一项、第二项规定，处五十元罚款；
（二）违反第三项规定，处五百元以上二千元以下罚款；
（三）违反第四项规定，处五十元罚款；
（四）违反第五项规定，处一百元以上五百元以下罚款。
违反本条例第三十九条第一款第六项规定，摆摊设点、举办商业活动和堆放物料的，由市、县人民政府报经省人民政府确定的监督管理部门对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款；从事经营性车辆维修、装饰、清洗、销售或者租赁的，处二千元以上二万元以下罚款。
城市管理有关部门在查处本条例第三十九条第一款第一项至第六项违法行为过程中，可以对违法行为人的经营物品、工具实施扣押，并依法处理。清除污染物、障碍物或者废弃物等，所需费用由违法行为人承担。
违反本条例第三十九条第一款第七项规定，由商务主管部门责令停业；拒不执行的，处二千元以上一万元以下罚款。
违反本条例第三十九条第一款第九项规定，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍车辆、行人通行的，由市、县人民政府报经省人民政府确定的监督管理部门处一百五十元罚款，并可以将机动车拖离现场；不妨碍交通的，可以锁定机动车车轮。
违反本条例第三十九条第一款第十一项规定，由公安机关责令改正，对单位处五千元以上五万元以下罚款；对个人处警告或者一百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b173d151d448_73 := inBand 5000 20000
theorem rule_b173d151d448_73 (fen : Nat) :
    check_b173d151d448_73 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b173d151d448_73 4999, check_b173d151d448_73 5000, check_b173d151d448_73 20000, check_b173d151d448_73 20001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十五条　违反本条例第四十一条第一项规定，由县级以上人民政府城市管理主管部门责令限期改正，并处五百元以上二千元以下罚款。
违反本条例第四十一条第二项、第三项规定，由城市管理主管部门责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b173d151d448_75 := inBand 50000 200000
theorem rule_b173d151d448_75 (fen : Nat) :
    check_b173d151d448_75 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b173d151d448_75 49999, check_b173d151d448_75 50000, check_b173d151d448_75 200000, check_b173d151d448_75 200001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十六条　违反本条例第四十二条第三款规定，将餐厨垃圾交由个人或者未取得许可的企业收集、运输、处置的，由县级以上人民政府城市管理主管部门处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b173d151d448_76 := inBand 200000 1000000
theorem rule_b173d151d448_76 (fen : Nat) :
    check_b173d151d448_76 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b173d151d448_76 199999, check_b173d151d448_76 200000, check_b173d151d448_76 1000000, check_b173d151d448_76 1000001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十七条　违反本条例第四十四条第一款规定，未使用专用车辆运输建筑垃圾的，由县级以上人民政府城市管理主管部门责令停止运输，并对承运人处五百元以上五千元以下罚款。
违反本条例第四十四条第一款第一项规定，由城市管理主管部门责令改正，并处二百元以上二千元以下罚款。
违反本条例第四十四条第一款第二项规定，由城市管理主管部门责令改正，并处一千元罚款。
违反本条例第四十四条第一款第四项规定，由城市管理主管部门责令改正，并处五千元以上二万元以下罚款；拒不改正的，可以扣押车辆至指定场所。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_b173d151d448_77 := inBand 50000 500000
theorem rule_b173d151d448_77 (fen : Nat) :
    check_b173d151d448_77 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b173d151d448_77 49999, check_b173d151d448_77 50000, check_b173d151d448_77 500000, check_b173d151d448_77 500001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十八条　违反本条例第四十五条第四项、第五项规定，由县级以上人民政府城市管理主管部门责令限期改正，并处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；逾期不改正的，责令停工整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b173d151d448_78 := inBand 1000000 5000000
theorem rule_b173d151d448_78 (fen : Nat) :
    check_b173d151d448_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b173d151d448_78 999999, check_b173d151d448_78 1000000, check_b173d151d448_78 5000000, check_b173d151d448_78 5000001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第七十九条　违反本条例第四十六条第一款规定，产生社会生活噪声、干扰他人正常生活的，由市、县人民政府报经省人民政府确定的监督管理部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第四十六条第二款规定，由市、县人民政府报经省人民政府确定的监督管理部门责令改正，并处五千元以上二万元以下罚款。
违反本条例第四十六条第三款规定，由市、县人民政府报经省人民政府确定的监督管理部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第四十六条第四款规定，由市、县人民政府报经省人民政府确定的监督管理部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b173d151d448_79 := inBand 500000 2000000
theorem rule_b173d151d448_79 (fen : Nat) :
    check_b173d151d448_79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b173d151d448_79 499999, check_b173d151d448_79 500000, check_b173d151d448_79 2000000, check_b173d151d448_79 2000001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第八十条　违反本条例第四十七条第二款规定，由县级以上人民政府确定的监督管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_b173d151d448_80 := inBand 50000 500000
theorem rule_b173d151d448_80 (fen : Nat) :
    check_b173d151d448_80 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b173d151d448_80 49999, check_b173d151d448_80 50000, check_b173d151d448_80 500000, check_b173d151d448_80 500001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第八十一条　违反本条例第四十九条第一项至第三项规定，由县级以上人民政府城市管理主管部门按照《中华人民共和国大气污染防治法》有关规定处罚。
违反本条例第四十九条第四项规定，由公安机关责令改正，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b173d151d448_81 := inBand 10000 50000
theorem rule_b173d151d448_81 (fen : Nat) :
    check_b173d151d448_81 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b173d151d448_81 9999, check_b173d151d448_81 10000, check_b173d151d448_81 50000, check_b173d151d448_81 50001) =
    (false, true, true, false) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文
第八十五条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_b173d151d448_85 := reached 20180101
theorem rule_b173d151d448_85 (d : Nat) (h : check_b173d151d448_85 d) (later : Nat) (le : d ≤ later) :
    check_b173d151d448_85 later := reached_later h le
example : ¬ check_b173d151d448_85 20171231 ∧ check_b173d151d448_85 20180101 := by
  unfold check_b173d151d448_85 reached
  decide

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文
第二十六条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_fb85eb19f931_26 := reached 20251001
theorem rule_fb85eb19f931_26 (d : Nat) (h : check_fb85eb19f931_26 d) (later : Nat) (le : d ≤ later) :
    check_fb85eb19f931_26 later := reached_later h le
example : ¬ check_fb85eb19f931_26 20250930 ∧ check_fb85eb19f931_26 20251001 := by
  unfold check_fb85eb19f931_26 reached
  decide

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文
第二十三条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_40f0c8934f18_23 := reached 20250101
theorem rule_40f0c8934f18_23 (d : Nat) (h : check_40f0c8934f18_23 d) (later : Nat) (le : d ≤ later) :
    check_40f0c8934f18_23 later := reached_later h le
example : ¬ check_40f0c8934f18_23 20241231 ∧ check_40f0c8934f18_23 20250101 := by
  unfold check_40f0c8934f18_23 reached
  decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第二十五条　违反本条例第十一条第一款第一项规定，瓶装燃气经营者未按照规定对自有气瓶标明专用的识别标识的，由城市管理部门责令限期改正；逾期不改正的，处每瓶一百元罚款，但罚款最高不超过一万元。
违反本条例第十一条第二款第二项、第三项规定，从事充装活动的瓶装燃气经营者未按照安全技术规范的要求进行充装活动的，由市场监督管理部门责令改正，处二万元以上二十万元以下罚款；情节严重的，吊销充装许可证。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_b5f1390bb0a3_25 := inBand 2000000 20000000
theorem rule_b5f1390bb0a3_25 (fen : Nat) :
    check_b5f1390bb0a3_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b5f1390bb0a3_25 1999999, check_b5f1390bb0a3_25 2000000, check_b5f1390bb0a3_25 20000000, check_b5f1390bb0a3_25 20000001) =
    (false, true, true, false) := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第二十六条　违反本条例第十二条第四项规定，车用燃气经营者为无气瓶使用登记证或者与使用登记信息不一致的气瓶充装燃气的，由城市管理部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b5f1390bb0a3_26 := inBand 500000 2000000
theorem rule_b5f1390bb0a3_26 (fen : Nat) :
    check_b5f1390bb0a3_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b5f1390bb0a3_26 499999, check_b5f1390bb0a3_26 500000, check_b5f1390bb0a3_26 2000000, check_b5f1390bb0a3_26 2000001) =
    (false, true, true, false) := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第二十七条　违反本条例第十四条第一款规定，餐饮等行业的生产经营单位使用燃气未安装可燃气体报警装置的，由城市管理部门责令限期改正，处五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款；情节严重的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b5f1390bb0a3_27 := inBand 5000000 20000000
theorem rule_b5f1390bb0a3_27 (fen : Nat) :
    check_b5f1390bb0a3_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b5f1390bb0a3_27 4999999, check_b5f1390bb0a3_27 5000000, check_b5f1390bb0a3_27 20000000, check_b5f1390bb0a3_27 20000001) =
    (false, true, true, false) := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第二十八条　违反本条例第十九条第三项规定，燃气用户私自排放气瓶内残液或者利用气瓶互相倒灌的，由城市管理部门责令改正，对单位处五千元以上五万元以下罚款，对个人处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b5f1390bb0a3_28 := inBand 500000 5000000
theorem rule_b5f1390bb0a3_28 (fen : Nat) :
    check_b5f1390bb0a3_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b5f1390bb0a3_28 499999, check_b5f1390bb0a3_28 500000, check_b5f1390bb0a3_28 5000000, check_b5f1390bb0a3_28 5000001) =
    (false, true, true, false) := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文
第三十二条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_b5f1390bb0a3_32 := reached 20230501
theorem rule_b5f1390bb0a3_32 (d : Nat) (h : check_b5f1390bb0a3_32 d) (later : Nat) (le : d ≤ later) :
    check_b5f1390bb0a3_32 later := reached_later h le
example : ¬ check_b5f1390bb0a3_32 20230430 ∧ check_b5f1390bb0a3_32 20230501 := by
  unfold check_b5f1390bb0a3_32 reached
  decide

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文
第二十一条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_b3860ac16f17_21 := reached 20251001
theorem rule_b3860ac16f17_21 (d : Nat) (h : check_b3860ac16f17_21 d) (later : Nat) (le : d ≤ later) :
    check_b3860ac16f17_21 later := reached_later h le
example : ¬ check_b3860ac16f17_21 20250930 ∧ check_b3860ac16f17_21 20251001 := by
  unfold check_b3860ac16f17_21 reached
  decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文
第五十一条　市人民代表大会和市人民代表大会常务委员会通过的法规，由市人民代表大会常务委员会自通过之日起三十日内向省人民代表大会常务委员会提出报请批准的报告和法规文本，并附送有关说明及参阅资料。修正的法规，还应当提交修改前后的对照文本。
日数余量 · 「自通过之日起三十日内」
-/
def check_fd807b6b9127_51 := remaining .day 30
theorem rule_fd807b6b9127_51 (used : Nat) :
    (∃ r : Int, check_fd807b6b9127_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fd807b6b9127_51 .day 29, check_fd807b6b9127_51 .day 30, check_fd807b6b9127_51 .day 31, check_fd807b6b9127_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第十二条　已经登记的电动自行车、残疾人机动轮椅车有下列情形之一的，应当在三十日内向公安机关交通管理部门申请办理相应的变更、转移、注销登记：
（一）更换车身、车架的，所有人应当向公安机关交通管理部门交验车辆，申请办理变更登记；
（二）所有权发生转移的，受让方应当向公安机关交通管理部门交验车辆，申请办理转移登记；
（三）因灭失、无法使用、质量原因退车换车的，所有人应当向公安机关交通管理部门申请办理注销登记。
任一情形 · 「已经登记的电动自行车、残疾人机动轮椅车有下列情形之一的，应当在三十日内向公安机关交通管理部门申请办理相应的变更、转移、注销登记：」
-/
def check_5d7f81370d13_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5d7f81370d13_12 (x1 x2 x3 : Bool) :
    check_5d7f81370d13_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5d7f81370d13_12, and_assoc]
example : (check_5d7f81370d13_12 false false false, check_5d7f81370d13_12 false false true, check_5d7f81370d13_12 true false false) =
    (false, true, true) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第十三条　禁止对上道路行驶的电动自行车、残疾人机动轮椅车实施下列行为：
（一）拆除或者改变限速装置，加装电池组等影响安全性能的部件；
（二）安装挡风板（布）、固定手套，遮阳（雨）伞（蓬）及其固定支架等影响交通安全的装置；
（三）其他改变电动自行车、残疾人机动轮椅车已登记的结构、主要技术参数的行为。
禁止行为 · 「禁止对上道路行驶的电动自行车、残疾人机动轮椅车实施下列行为：」
-/
def check_5d7f81370d13_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5d7f81370d13_13 (x1 x2 x3 : Bool) :
    check_5d7f81370d13_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5d7f81370d13_13, and_assoc]
example : (check_5d7f81370d13_13 false false false, check_5d7f81370d13_13 false false true, check_5d7f81370d13_13 true false false) =
    (false, true, true) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第四十六条　有下列情形之一的，公安机关交通管理部门应当通过信件、网络、短信等方式告知在本市注册登记的机动车所有人或者驾驶人：
（一）交通安全违法记分达六分以上的；
（二）距驾驶证审验、换发和机动车检验期满仅剩一个月的；
（三）交通技术监控设备记录的同一车辆在同一地点发生同一交通安全违法行为达三次以上的；
（四）其他需要告知的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当通过信件、网络、短信等方式告知在本市注册登记的机动车所有人或者驾驶人：」
-/
def check_5d7f81370d13_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5d7f81370d13_46 (x1 x2 x3 x4 : Bool) :
    check_5d7f81370d13_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5d7f81370d13_46, and_assoc]
example : (check_5d7f81370d13_46 false false false false, check_5d7f81370d13_46 false false false true, check_5d7f81370d13_46 true false false false) =
    (false, true, true) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第四十八条　交通技术监控设备记录或者录入道路交通违法信息管理系统的违法行为信息，有下列情形之一并经核实的，公安机关交通管理部门应当自核实之日起三日内予以消除：
（一）警车、消防救援车辆、救护车、工程救险车执行紧急任务期间交通技术监控设备记录的违法行为；
（二）机动车所有人或者管理人提供报案记录证明机动车被盗抢期间、机动车号牌被他人冒用期间交通技术监控设备记录的违法行为；
（三）违法行为人或者机动车所有人、管理人提供证据证明机动车因救助危难或者紧急避险造成的违法行为；
（四）已经在现场被交通警察处理的交通技术监控设备记录的违法行为；
（五）因交通信号指示不一致造成的违法行为；
（六）作为处理依据的交通技术监控设备收集的违法行为记录资料，不能清晰、准确地反映机动车类型、号牌、外观等特征以及违法时间、地点、事实的；
（七）经比对交通技术监控设备记录的违法行为照片、道路交通违法信息管理系统登记的机动车信息，确认记录的机动车号牌信息错误的；
（八）其他应当消除的情形。
任一情形 · 「交通技术监控设备记录或者录入道路交通违法信息管理系统的违法行为信息，有下列情形之一并经核实的，公安机关交通管理部门应当自核实之日起三日内予以消除：」
-/
def check_5d7f81370d13_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5d7f81370d13_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5d7f81370d13_48 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5d7f81370d13_48, and_assoc]
example : (check_5d7f81370d13_48 false false false false false false false false, check_5d7f81370d13_48 false false false false false false false true, check_5d7f81370d13_48 true false false false false false false false) =
    (false, true, true) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第五十七条　违反本条例第十四条规定的，由公安机关交通管理部门责令恢复原状，处三百元以上五百元以下罚款。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_5d7f81370d13_57 := inBand 30000 50000
theorem rule_5d7f81370d13_57 (fen : Nat) :
    check_5d7f81370d13_57 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_5d7f81370d13_57 29999, check_5d7f81370d13_57 30000, check_5d7f81370d13_57 50000, check_5d7f81370d13_57 50001) =
    (false, true, true, false) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第六十一条　违反本条例第四十七条规定，以支付报酬的方式让他人替代记分的，由公安机关交通管理部门对被替代者处一千元以上二千元以下罚款；以营利为目的替代他人记分的，由公安机关交通管理部门对替代者处一千元以上二千元以下罚款；以营利为目的介绍替代记分的，由公安机关交通管理部门对介绍替代者处二千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5d7f81370d13_61 := inBand 200000 1000000
theorem rule_5d7f81370d13_61 (fen : Nat) :
    check_5d7f81370d13_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5d7f81370d13_61 199999, check_5d7f81370d13_61 200000, check_5d7f81370d13_61 1000000, check_5d7f81370d13_61 1000001) =
    (false, true, true, false) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文
第六十四条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_5d7f81370d13_64 := reached 20220101
theorem rule_5d7f81370d13_64 (d : Nat) (h : check_5d7f81370d13_64 d) (later : Nat) (le : d ≤ later) :
    check_5d7f81370d13_64 later := reached_later h le
example : ¬ check_5d7f81370d13_64 20211231 ∧ check_5d7f81370d13_64 20220101 := by
  unfold check_5d7f81370d13_64 reached
  decide

end LocalLaw.Supplement
