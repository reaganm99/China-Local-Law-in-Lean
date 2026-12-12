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

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第九条　建设单位销售物业前，应当通过公开招标投标的方式选聘前期物业服务企业，并与其签订前期物业服务合同。建设单位应当参照物业管理主管部门提供的示范文本制定前期物业服务合同和临时管理规约；修改示范文本的，不得侵害物业买受人的合法权益。
建设单位销售物业时，应当将前期物业服务合同和临时管理规约向物业买受人明示并予以说明。
物业服务企业应当自前期物业服务合同签订之日起十五日内，将前期物业服务合同和临时管理规约向县级市（区）物业管理主管部门备案。县级市（区）物业管理主管部门应当及时告知街道办镇政府。
前期物业服务合同解除的，建设单位应当提前六十日书面告知县级市（区）物业管理主管部门、街道办镇政府，并在物业服务区域内显著位置公告。
日数余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def check_d7f796a17a9e_9 := remaining .day 15
theorem rule_d7f796a17a9e_9 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d7f796a17a9e_9 .day 14, check_d7f796a17a9e_9 .day 15, check_d7f796a17a9e_9 .day 16, check_d7f796a17a9e_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第十八条　新建住宅小区符合召开首次业主大会会议条件的，建设单位应当在三十日内，向物业服务区域所在地街道办镇政府书面提出召开首次业主大会会议的申请，并按照《江苏省物业管理条例》的规定报送筹备首次业主大会会议所需资料。
十人以上业主公开联名可以向街道办镇政府或者县级市（区）物业管理主管部门书面提出召开首次业主大会会议的申请。县级市（区）物业管理主管部门收到申请的，应当在五个工作日内书面通知街道办镇政府。街道办镇政府应当及时审核是否符合召开首次业主大会会议条件，已符合条件而建设单位尚未按照规定报送相关资料的，应当督促建设单位报送；建设单位应当及时报送。
日数余量 · 「三十日内」
-/
def check_d7f796a17a9e_18 := remaining .day 30
theorem rule_d7f796a17a9e_18 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7f796a17a9e_18 .day 29, check_d7f796a17a9e_18 .day 30, check_d7f796a17a9e_18 .day 31, check_d7f796a17a9e_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第十九条　街道办镇政府依法组织成立首次业主大会筹备组，建设单位不派员参加的，不影响筹备组的成立。
筹备组中的业主成员由街道办镇政府组织业主推荐产生。筹备组组长由街道办镇政府指定人员担任。
筹备组应当自成立之日起九十日内依法完成筹备工作，并组织召开首次业主大会会议。筹备阶段发生诉讼、行政复议的，诉讼、复议处理期间不包含在筹备期限内。
首次业主大会会议的筹备经费由建设单位承担，在办理房屋所有权首次登记前向街道办镇政府交纳。街道办镇政府应当将筹备费用单独列账，独立核算。首次业主大会会议召开后，街道办镇政府应当将筹备费用的使用情况向全体业主公布，接受业主的监督。筹备经费具体标准、使用办法由市物业管理主管部门会同市价格主管部门制定。
日数余量 · 「自成立之日起九十日内」
-/
def check_d7f796a17a9e_19 := remaining .day 90
theorem rule_d7f796a17a9e_19 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_d7f796a17a9e_19 .day 89, check_d7f796a17a9e_19 .day 90, check_d7f796a17a9e_19 .day 91, check_d7f796a17a9e_19 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第二十一条　业主大会会议组织者应当于召开业主大会会议十五日前，将会议事项在物业服务区域内显著位置向全体业主公示，公示期限不少于七日。因发生重大事故或者紧急事件需要召开业主大会临时会议的，可以于会议召开前通知全体业主并告知临时召开的事由。重大事故或者紧急事件由街道办镇政府确认。
公示期间，业主大会会议组织者应当通过召开座谈会等方式听取业主意见并集体讨论。业主对公示事项有异议的，应当在公示期间以书面形式实名向业主大会会议组织者提出，业主大会会议组织者应当自收到异议之日起三日内处理并答复。经核实异议成立的，业主大会会议组织者应当调整异议事项，并重新公示。
业主大会会议组织者未及时处理业主异议或者业主对答复不满的，业主可以向街道办镇政府提出。街道办镇政府应当在五日内提出处理意见，责令业主大会会议组织者限期改正违反法律、法规等规定的公示事项。未经改正，业主大会会议组织者不得召开业主大会会议。
业主委员会组织召开业主大会会议，应当在会前告知居（村）民委员会。
日数余量 · 「自收到异议之日起三日内」
-/
def check_d7f796a17a9e_21 := remaining .day 3
theorem rule_d7f796a17a9e_21 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d7f796a17a9e_21 .day 2, check_d7f796a17a9e_21 .day 3, check_d7f796a17a9e_21 .day 4, check_d7f796a17a9e_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第二十三条　业主大会会议组织者应当自业主大会会议表决结果产生之日起七日内公示表决结果。采用集体讨论或者电子投票形式的，表决结果公示期为十五日。采用书面征求意见形式的，表决结果公示期为三十日。业主大会会议表决结果公示的内容应当包括已投票业主的房号、专有部分面积、表决意见，已投票业主的总人数和专有部分总面积，未投票业主的总人数和专有部分总面积、全体业主表决意见的汇总结果等。
业主大会会议组织者逾期未公示业主大会会议表决结果，或者公示内容不符合前款规定的，由街道办镇政府责令限期改正并通知全体业主；业主大会会议组织者逾期不改正的，由街道办镇政府公示。
业主大会会议表决结果公示期限届满，对表决结果无异议或者异议不成立的，表决结果自公示期限届满次日起生效。业主大会会议组织者应当自表决结果生效之日起三日内通知全体业主。
日数余量 · 「自业主大会会议表决结果产生之日起七日内」
-/
def check_d7f796a17a9e_23 := remaining .day 7
theorem rule_d7f796a17a9e_23 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d7f796a17a9e_23 .day 6, check_d7f796a17a9e_23 .day 7, check_d7f796a17a9e_23 .day 8, check_d7f796a17a9e_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第二十八条　业主委员会应当自选举产生之日起三十日内，依法向县级市（区）物业管理主管部门和街道办镇政府备案。县级市（区）物业管理主管部门和街道办镇政府对备案材料齐全、符合要求的，在五个工作日内予以备案并出具业主大会和业主委员会备案证明；备案材料不齐全或者不符合要求的，应当一次性告知需要补正的材料。
备案事项发生变更的，业主委员会应当自变更之日起十五日内书面报告街道办镇政府和县级市（区）物业管理主管部门备案，并在物业服务区域内显著位置公告。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_d7f796a17a9e_28 := remaining .day 30
theorem rule_d7f796a17a9e_28 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7f796a17a9e_28 .day 29, check_d7f796a17a9e_28 .day 30, check_d7f796a17a9e_28 .day 31, check_d7f796a17a9e_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第三十一条　业主委员会会议由主任或者主任委托副主任按照业主大会议事规则、业主委员会工作规则召开。经三分之一以上业主委员会成员提议召开业主委员会会议的，由提议的成员按照业主大会议事规则、业主委员会工作规则组织召开。业主委员会召开会议时，应当告知居（村）民委员会，并接受其指导和监督。
业主委员会会议应当有过半数的成员出席，作出的决定应当经业主委员会全体成员过半数同意并签字确认。业主委员会成员不得委托其他人参加会议。
业主委员会应当于会议召开七日前，在物业服务区域内显著位置公告业主委员会会议的内容和议程，听取业主的意见和建议。业主委员会作出的决定，应当自作出决定之日起三日内在物业服务区域内显著位置公告，并报告社区党组织和居（村）民委员会。
日数余量 · 「自作出决定之日起三日内」
-/
def check_d7f796a17a9e_31 := remaining .day 3
theorem rule_d7f796a17a9e_31 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d7f796a17a9e_31 .day 2, check_d7f796a17a9e_31 .day 3, check_d7f796a17a9e_31 .day 4, check_d7f796a17a9e_31 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第三十八条　业主委员会成员资格终止的，应当自资格终止之日起三日内将其保管的属于业主大会和业主委员会的有关财物、文件资料、印章等移交给业主委员会。
重新选举业主委员会的，原业主委员会应当在停止履行职责之日起十日内将属于业主大会和业主委员会的有关财物、文件资料、印章等全部移交给新一届业主委员会；未成立新一届业主委员会的，全部移交给居（村）民委员会临时保管。
拒不移交的，业主委员会或者居（村）民委员会可以向公安派出所提出协助移交，公安派出所应当予以配合并依法作出处理。
日数余量 · 「自资格终止之日起三日内」
-/
def check_d7f796a17a9e_38 := remaining .day 3
theorem rule_d7f796a17a9e_38 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d7f796a17a9e_38 .day 2, check_d7f796a17a9e_38 .day 3, check_d7f796a17a9e_38 .day 4, check_d7f796a17a9e_38 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第四十一条　物业管理委员会应当自成立之日起三十日内，持下列材料向县级市（区）物业管理主管部门备案：
（一）物业管理委员会备案申请表；
（二）物业管理委员会成员名单；
（三）管理规约、物业管理委员会议事规则。
物业管理委员会制定或者修改的议事规则，经县级市（区）物业管理主管部门审核后，应当在物业服务区域内显著位置公示，公示期限不少于十五日。
县级市（区）物业管理主管部门应当自收到备案材料之日起七个工作日内予以备案，出具备案证明。物业管理委员会应当在物业服务区域内显著位置公告备案情况。
备案事项发生变更的，物业管理委员会应当自变更之日起十五日内书面报告县级市（区）物业管理主管部门，并在物业服务区域内显著位置公告。
物业管理委员会取得备案证明后，可以持备案证明向公安机关申请刻制印章。
日数余量 · 「自成立之日起三十日内」
-/
def check_d7f796a17a9e_41 := remaining .day 30
theorem rule_d7f796a17a9e_41 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7f796a17a9e_41 .day 29, check_d7f796a17a9e_41 .day 30, check_d7f796a17a9e_41 .day 31, check_d7f796a17a9e_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第四十二条　物业管理委员会代行业主大会职责的，应当依照法律、法规的规定征求全体业主意见，形成业主共同决定，并将共同决定在物业服务区域内显著位置公示，公示期限不少于十五日。
业主对公示内容有异议的，应当在公示期间以书面形式向物业管理委员会提出，物业管理委员会应当及时给予书面答复。
物业管理委员会的任期一般不超过三年。期满仍未成立业主大会、选举产生业主委员会的，由街道办镇政府重新组建物业管理委员会。
物业管理委员会自业主委员会产生之日起停止履行职责，并应当在七日内向业主委员会移交有关资料和财物，移交后自动解散。由物业管理委员会管理业主公共收益的，交接前，业主委员会可以委托专业机构进行审计，并将审计结果在物业服务区域内显著位置公示，公示期限不少于十五日。审计费用从公共收益中列支。
日数余量 · 「七日内」
-/
def check_d7f796a17a9e_42 := remaining .day 7
theorem rule_d7f796a17a9e_42 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d7f796a17a9e_42 .day 6, check_d7f796a17a9e_42 .day 7, check_d7f796a17a9e_42 .day 8, check_d7f796a17a9e_42 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第四十三条　物业服务企业应当具有独立法人资格，拥有相应的专业技术人员，具备为业主提供专业服务的能力，并在承接项目前，将营业执照、主要负责人、固定办公场所、联系方式和电梯安全管理、消防安全等人员有关信息书面告知项目所在地的县级市（区）物业管理主管部门。
物业服务企业应当指派具备相应的专业技术和管理能力的项目负责人。项目负责人应当在到岗之日起三日内告知项目所在地的居（村）民委员会，在居（村）民委员会的指导下参与社区治理工作。
日数余量 · 「三日内」
-/
def check_d7f796a17a9e_43 := remaining .day 3
theorem rule_d7f796a17a9e_43 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d7f796a17a9e_43 .day 2, check_d7f796a17a9e_43 .day 3, check_d7f796a17a9e_43 .day 4, check_d7f796a17a9e_43 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第四十七条　物业服务企业不得有下列行为：
（一）违反物业服务合同约定降低物业服务标准或者减少服务项目；
（二）未按照规定程序擅自提高物业服务收费标准；
（三）未经业主大会同意或者未按照物业服务合同约定，将物业公共服务费、汽车停放费、公共水电费分摊等捆绑收费；
（四）未经业主大会同意或者未按照物业服务合同约定，处分属于业主共有的财产；
（五）未经业主大会同意或者未按照物业服务合同约定，在物业服务区域内从事影响业主生活或者住宅小区环境的活动；
（六）损坏物业共用部分、共用设施设备；
（七）向业主强行推销装饰装修材料、索取不正当利益，限制业主进出小区、入户、使用电梯；
（八）将其应当提供的全部物业服务转委托给第三方，或者将全部物业服务支解后分别转委托给第三方；
（九）采取停止供电、供水、供热、供燃气等方式催交物业公共服务费；
（十）擅自占用、挖掘物业服务区域内道路、场地；
（十一）法律、法规和管理规约规定的其他行为。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_d7f796a17a9e_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_d7f796a17a9e_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_d7f796a17a9e_47 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_d7f796a17a9e_47, and_assoc]
example : (check_d7f796a17a9e_47 false false false false false false false false false false false, check_d7f796a17a9e_47 false false false false false false false false false false true, check_d7f796a17a9e_47 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第四十八条　业主应当按照约定按时足额交纳物业公共服务费，逾期不交纳的，业主委员会应当督促其限期交纳；业主欠交物业公共服务费，经仲裁裁决或者司法判决确认后仍不履行的，按照个人信用信息管理有关规定录入个人信用档案。
房屋所有权发生转移时，业主应当向房屋买受人出具交纳物业公共服务费的证明。房屋买受人应当在办理产权交易手续之日起三十日内，将房屋所有权转移情况、业主姓名、联系方式等告知物业服务企业、业主委员会、物业管理委员会。
日数余量 · 「三十日内」
-/
def check_d7f796a17a9e_48 := remaining .day 30
theorem rule_d7f796a17a9e_48 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7f796a17a9e_48 .day 29, check_d7f796a17a9e_48 .day 30, check_d7f796a17a9e_48 .day 31, check_d7f796a17a9e_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第五十三条　已投入使用的物业服务区域不得擅自变更。确需变更的，占业主总人数百分之二十以上的业主可以向县级市（区）物业管理主管部门提出变更方案，变更方案应当对变更后物业服务区域的共用部分和共用设施设备的使用、维护等作出规定。
县级市（区）物业管理主管部门应当自收到调整方案之日起三十日内予以答复。县级市（区）物业管理主管部门同意变更方案的，业主委员会、物业管理委员会或者居（村）民委员会应当组织物业服务区域内全体业主投票表决。变更方案应当由变更前专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意后，物业服务区域可以调整。
物业服务区域变更后，县级市（区）物业管理主管部门应当在物业服务区域内显著位置公告，并抄告县级市（区）规划主管部门、街道办镇政府和居（村）民委员会。
日数余量 · 「自收到调整方案之日起三十日内」
-/
def check_d7f796a17a9e_53 := remaining .day 30
theorem rule_d7f796a17a9e_53 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7f796a17a9e_53 .day 29, check_d7f796a17a9e_53 .day 30, check_d7f796a17a9e_53 .day 31, check_d7f796a17a9e_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第六十三条　使用住宅专项维修资金须经列支范围内专有部分面积占比三分之二以上且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数且参与表决人数过半数的业主同意。业主委员会、物业管理委员会、物业服务企业、有关业主可以申请使用住宅专项维修资金。街道办镇政府或者居（村）民委员会应当对业主表决和住宅专项维修资金使用情况进行监督。
物业共用部分和共用设施设备发生《江苏省物业管理条例》中规定的应急使用专项维修资金情形的，业主大会或者业主委员会可以申请使用住宅专项维修资金。住宅专项维修资金管理部门应当自收到应急维修资金使用书面申请之日起二个工作日内完成审核。
共用建筑的建筑消防设施存在重大火灾隐患，经消防救援机构通知后，业主不进行维修、更新或者改造的，消防救援机构应当通知县级市（区）物业管理主管部门，由其组织街道办镇政府代为维修、更新或者改造，所需费用从有关业主的物业专项维修资金中列支，或者由有关业主按照各自专有部分占建筑物总面积的比例承担。
工作日数余量 · 「自收到应急维修资金使用书面申请之日起二个工作日内」
-/
def check_d7f796a17a9e_63 := remaining .workday 2
theorem rule_d7f796a17a9e_63 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_d7f796a17a9e_63 .workday 1, check_d7f796a17a9e_63 .workday 2, check_d7f796a17a9e_63 .workday 3, check_d7f796a17a9e_63 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第七十一条　县级市（区）物业管理主管部门应当会同街道办镇政府在物业服务区域内显著位置公布有关部门的职能、投诉、举报受理方式。
有关部门接到投诉、举报后应当登记，属于本部门职权范围的事项，应当受理，并在五个工作日内予以回复，已有法定期限的，从其规定；不属于本部门职权范围的事项，应当依法处理或者及时移交给有权部门，接受移交的部门对管辖权有异议的，由县级市（区）人民政府指定管辖。
工作日数余量 · 「五个工作日内」
-/
def check_d7f796a17a9e_71 := remaining .workday 5
theorem rule_d7f796a17a9e_71 (used : Nat) :
    (∃ r : Int, check_d7f796a17a9e_71 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d7f796a17a9e_71 .workday 4, check_d7f796a17a9e_71 .workday 5, check_d7f796a17a9e_71 .workday 6, check_d7f796a17a9e_71 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第七十七条　物业服务企业违反本条例规定，按照以下规定处理：
（一）违反本条例第十条第一款规定，承接物业未进行承接查验的，由县级市（区）物业管理主管部门责令限期改正。
（二）违反本条例第四十四条第一款第二项、第四项规定，未公示物业服务内容等信息或者公示失实信息的，由县级市（区）市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
（三）违反本条例第五十条、第五十一条第四款规定，物业服务企业拒不退出的，或者违反本条例第五十一条第五款规定，物业服务企业未维持正常的物业管理秩序的，由县级市（区）物业管理主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
（四）违反本条例第五十一条第四款规定，原物业服务企业未按照规定履行交接义务的，由县级市（区）物业管理行政主管部门责令限期改正；逾期仍不履行交接义务的，对物业服务企业予以通报，处一万元以上十万元以下罚款。
物业服务企业有强行接管物业等违反治安管理行为的，由公安机关依法给予治安管理处罚。
（五）违反本条例第五十六条第二款、第五十七条第三款规定，对物业服务区域内禁止行为未予以劝阻、制止，或者未及时报告有关主管部门的，可以由县级市（区）物业管理主管部门处一千元以上五千元以下罚款。
（六）违反本条例第六十条第一款规定，由物业服务企业管理的公共收益未单独列账的，由县级市（区）物业管理主管部门处三万元以上十万元以下的罚款；挪用公共收益的，给予警告，没收违法所得，可以并处挪用资金二倍以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d7f796a17a9e_77 := inBand 1000000 5000000
theorem rule_d7f796a17a9e_77 (fen : Nat) :
    check_d7f796a17a9e_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d7f796a17a9e_77 999999, check_d7f796a17a9e_77 1000000, check_d7f796a17a9e_77 5000000, check_d7f796a17a9e_77 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文
第八十条　业主大会、业主委员会违反本条例规定，拒不配合财务审计，转移、隐匿、篡改、损毁会计凭证、账簿以及其他与财务收支有关的资料，由县级市（区）物业管理主管部门责令限期改正；逾期不改正的，对有关责任人处一万元以上二万元以下罚款。
物业服务企业有前款违法行为的，依照《中华人民共和国会计法》规定处理。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_d7f796a17a9e_80 := inBand 1000000 2000000
theorem rule_d7f796a17a9e_80 (fen : Nat) :
    check_d7f796a17a9e_80 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_d7f796a17a9e_80 999999, check_d7f796a17a9e_80 1000000, check_d7f796a17a9e_80 2000000, check_d7f796a17a9e_80 2000001) =
    (false, true, true, false) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文
第二十二条　新建、改建农村公路线路经批准后五日内，辖市（区）交通运输主管部门应当书面通知规划、建设、国土部门和沿线镇人民政府、街道办事处。自通知规定之日起，在新建、改建农村公路用地范围和建筑控制区内不得再审批建筑物、构筑物的规划和建设。
日数余量 · 「五日内」
-/
def check_55469f52a95f_22 := remaining .day 5
theorem rule_55469f52a95f_22 (used : Nat) :
    (∃ r : Int, check_55469f52a95f_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_55469f52a95f_22 .day 4, check_55469f52a95f_22 .day 5, check_55469f52a95f_22 .day 6, check_55469f52a95f_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文
第二十七条　在县道、乡道上的禁止行为按照有关法律法规执行。
在村道及其用地范围内禁止下列行为：
（一）打谷晒粮、堆放物料、种植作物；
（二）挖沟引水、漫路灌溉、堵塞边沟；
（三）撒漏污物，倾倒渣土、垃圾，焚烧物品；
（四）毁坏绿化，擅自更新、采伐树木；
（五）损坏、污染农村公路或者影响农村公路安全、畅通的其他行为。
禁止行为 · 「在村道及其用地范围内禁止下列行为：」
-/
def check_55469f52a95f_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_55469f52a95f_27 (x1 x2 x3 x4 x5 : Bool) :
    check_55469f52a95f_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_55469f52a95f_27, and_assoc]
example : (check_55469f52a95f_27 false false false false false, check_55469f52a95f_27 false false false false true, check_55469f52a95f_27 true false false false false) =
    (false, true, true) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文
第四十五条　违反本条例第二十七条第二款第一项、第二项、第三项规定的，由辖市（区）交通运输主管部门责令停止违法行为、限期改正，并可以处五百元以上五千元以下的罚款；逾期不改正的，由交通运输主管部门采取措施恢复原状，有关费用由责任者承担。
违反本条例第二十七条第二款第四项规定的，由辖市（区）交通运输主管部门责令补种，没收违法所得，并处采伐林木价值三倍以上五倍以下的处罚。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_55469f52a95f_45 := inBand 50000 500000
theorem rule_55469f52a95f_45 (fen : Nat) :
    check_55469f52a95f_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_55469f52a95f_45 49999, check_55469f52a95f_45 50000, check_55469f52a95f_45 500000, check_55469f52a95f_45 500001) =
    (false, true, true, false) := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文
第三十四条　违反本条例第十六条第三项规定，农贸市场开办者未按照规定建立场内经营者档案的，由市场监督管理部门责令改正，给予警告；拒不改正的，责令停业整顿，并处五千元以上三万元以下罚款。
违反本条例第十六条第七项规定，经营动物、动物产品的农贸市场开办者未按照要求落实动物防疫相关规定的，由农业农村部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_2b7ce37ec522_34 := inBand 500000 3000000
theorem rule_2b7ce37ec522_34 (fen : Nat) :
    check_2b7ce37ec522_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_2b7ce37ec522_34 499999, check_2b7ce37ec522_34 500000, check_2b7ce37ec522_34 3000000, check_2b7ce37ec522_34 3000001) =
    (false, true, true, false) := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文
第三十六条　违反本条例第二十三条第一款、第二款规定，农贸市场开办者未设置符合要求的公平秤或者未定期送检，或者未按照要求管理市场内属于强制检定的计量器具的，由市场监督管理部门责令限期改正，可以处五百元以上一千元以下罚款。
违反本条例第二十三条第三款规定，场内经营者使用不合格的计量器具，造成消费者损失的，由市场监督管理部门责令赔偿损失，没收计量器具和违法所得，可以并处一千元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_2b7ce37ec522_36 := inBand 50000 100000
theorem rule_2b7ce37ec522_36 (fen : Nat) :
    check_2b7ce37ec522_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_2b7ce37ec522_36 49999, check_2b7ce37ec522_36 50000, check_2b7ce37ec522_36 100000, check_2b7ce37ec522_36 100001) =
    (false, true, true, false) := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文
第三十七条　违反本条例第三十一条第一款规定，擅自在农贸市场周边道路等公共场地摆设食用农产品摊点的，由城市管理部门责令停止违法行为；继续违法经营的，可以依法扣押涉案的物品及其装盛器具，处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_2b7ce37ec522_37 := inBand 2000 20000
theorem rule_2b7ce37ec522_37 (fen : Nat) :
    check_2b7ce37ec522_37 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_2b7ce37ec522_37 1999, check_2b7ce37ec522_37 2000, check_2b7ce37ec522_37 20000, check_2b7ce37ec522_37 20001) =
    (false, true, true, false) := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文
第四十一条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_2b7ce37ec522_41 := reached 20231101
theorem rule_2b7ce37ec522_41 (d : Nat) (h : check_2b7ce37ec522_41 d) (later : Nat) (le : d ≤ later) :
    check_2b7ce37ec522_41 later := reached_later h le
example : ¬ check_2b7ce37ec522_41 20231031 ∧ check_2b7ce37ec522_41 20231101 := by
  unfold check_2b7ce37ec522_41 reached
  decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文
第十一条　市人民代表大会常务委员会立法规划应当在每届第一年度、年度立法计划应当在上一年十二月三十一日前、专项立法计划应当在通过之日起十日内书面报送省人民代表大会常务委员会。
立法规划、立法计划在执行过程中作出调整的，应当及时书面报送省人民代表大会常务委员会。
日数余量 · 「十日内」
-/
def check_a006f5967c82_11 := remaining .day 10
theorem rule_a006f5967c82_11 (used : Nat) :
    (∃ r : Int, check_a006f5967c82_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a006f5967c82_11 .day 9, check_a006f5967c82_11 .day 10, check_a006f5967c82_11 .day 11, check_a006f5967c82_11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文
第五十一条　经省人民代表大会常务委员会批准的地方性法规，由市人民代表大会常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，应当发布公告予以公布。
市人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《镇江市人民代表大会常务委员会公报》、镇江人大网上刊载，并自法规批准之日起十五个工作日内将文本在《镇江日报》上刊载。在《镇江市人民代表大会常务委员会公报》上刊载的文本为标准文本。
工作日数余量 · 「自法规批准之日起十五个工作日内」
-/
def check_a006f5967c82_51 := remaining .workday 15
theorem rule_a006f5967c82_51 (used : Nat) :
    (∃ r : Int, check_a006f5967c82_51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_a006f5967c82_51 .workday 14, check_a006f5967c82_51 .workday 15, check_a006f5967c82_51 .workday 16, check_a006f5967c82_51 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文
第五十三条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县级人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
法制工作委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并及时在《镇江市人民代表大会常务委员会公报》、镇江人大网和《镇江日报》上刊载。
市人民代表大会常务委员会对地方性法规的解释，应当在公布后三十日内报送省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_a006f5967c82_53 := remaining .day 30
theorem rule_a006f5967c82_53 (used : Nat) :
    (∃ r : Int, check_a006f5967c82_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a006f5967c82_53 .day 29, check_a006f5967c82_53 .day 30, check_a006f5967c82_53 .day 31, check_a006f5967c82_53 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文
第十二条　南朝陵墓石刻建设控制地带内禁止下列行为：
（一）未经批准进行建设工程或者爆破、挖掘等作业；
（二）建设污染南朝陵墓石刻及其环境的设施；
（三）违法排放废气、废水、废渣等污染物；
（四）其他损害南朝陵墓石刻安全、破坏周边环境或者历史风貌的行为。
禁止行为 · 「南朝陵墓石刻建设控制地带内禁止下列行为：」
-/
def check_c90b427a2c0c_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c90b427a2c0c_12 (x1 x2 x3 x4 : Bool) :
    check_c90b427a2c0c_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c90b427a2c0c_12, and_assoc]
example : (check_c90b427a2c0c_12 false false false false, check_c90b427a2c0c_12 false false false true, check_c90b427a2c0c_12 true false false false) =
    (false, true, true) := by decide

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文
第二十三条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_c90b427a2c0c_23 := reached 20260301
theorem rule_c90b427a2c0c_23 (d : Nat) (h : check_c90b427a2c0c_23 d) (later : Nat) (le : d ≤ later) :
    check_c90b427a2c0c_23 later := reached_later h le
example : ¬ check_c90b427a2c0c_23 20260228 ∧ check_c90b427a2c0c_23 20260301 := by
  unfold check_c90b427a2c0c_23 reached
  decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文
第二十五条　下列范围内土地出让前，出让方应当提请文物主管部门组织勘查、考古工作：
（一）地下文物埋藏区内；
（二）地下文物埋藏区外占地五万平方米以上的建设项目；
（三）其他可能涉及地下文物的区域。
在工程建设过程中，任何单位和个人发现历史遗存、文物或者文物遗址的，应当立即报告当地文物主管部门，文物主管部门接到报告后，应当在二十四小时内赶赴现场，并在七日内提出处理意见；负责建设、施工的单位和个人应当立即停止施工并保护现场。
日数余量 · 「七日内」
-/
def check_cb9e1d1b3a21_25 := remaining .day 7
theorem rule_cb9e1d1b3a21_25 (used : Nat) :
    (∃ r : Int, check_cb9e1d1b3a21_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cb9e1d1b3a21_25 .day 6, check_cb9e1d1b3a21_25 .day 7, check_cb9e1d1b3a21_25 .day 8, check_cb9e1d1b3a21_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文
第四十七条　违反本条例第十八条第一、第二、第三项规定的，由城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法行为人承担；因违法活动造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_cb9e1d1b3a21_47 := inBand 50000000 100000000
theorem rule_cb9e1d1b3a21_47 (fen : Nat) :
    check_cb9e1d1b3a21_47 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_cb9e1d1b3a21_47 49999999, check_cb9e1d1b3a21_47 50000000, check_cb9e1d1b3a21_47 100000000, check_cb9e1d1b3a21_47 100000001) =
    (false, true, true, false) := by decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文
第四十八条　违反本条例第十八条第四项规定，损毁、破坏保护对象中除文物保护单位、历史建筑以外的建（构）筑物及其他设施的，由城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_cb9e1d1b3a21_48 := inBand 5000000 10000000
theorem rule_cb9e1d1b3a21_48 (fen : Nat) :
    check_cb9e1d1b3a21_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cb9e1d1b3a21_48 4999999, check_cb9e1d1b3a21_48 5000000, check_cb9e1d1b3a21_48 10000000, check_cb9e1d1b3a21_48 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文
第五十条　违反本条例第二十五条第二款规定，在施工中发现历史遗存、文物或者文物遗址时仍进行施工，不保护现场的，由文物主管部门予以制止，责令停止破坏行为，限期采取补救措施，并可处以五千元以上五万元以下的罚款；造成损坏的，依照国家有关法律、法规的规定予以处罚。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_cb9e1d1b3a21_50 := inBand 500000 5000000
theorem rule_cb9e1d1b3a21_50 (fen : Nat) :
    check_cb9e1d1b3a21_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cb9e1d1b3a21_50 499999, check_cb9e1d1b3a21_50 500000, check_cb9e1d1b3a21_50 5000000, check_cb9e1d1b3a21_50 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文
第五十一条　违反本条例第二十八条第二款规定，未经城乡规划主管部门会同同级文物主管部门批准，在保护范围内拆除文物保护单位、不可移动文物、历史建筑以外的建（构）筑物及其他设施的，由城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_cb9e1d1b3a21_51 := inBand 5000000 10000000
theorem rule_cb9e1d1b3a21_51 (fen : Nat) :
    check_cb9e1d1b3a21_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cb9e1d1b3a21_51 4999999, check_cb9e1d1b3a21_51 5000000, check_cb9e1d1b3a21_51 10000000, check_cb9e1d1b3a21_51 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文
第五十二条　违反本条例第三十条规定，擅自设置、移动、涂改或者损毁界标、保护标志、标识的，由城乡规划主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_cb9e1d1b3a21_52 := inBand 1000000 5000000
theorem rule_cb9e1d1b3a21_52 (fen : Nat) :
    check_cb9e1d1b3a21_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cb9e1d1b3a21_52 999999, check_cb9e1d1b3a21_52 1000000, check_cb9e1d1b3a21_52 5000000, check_cb9e1d1b3a21_52 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文
第二十六条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_93acef6c4369_26 := reached 20260101
theorem rule_93acef6c4369_26 (d : Nat) (h : check_93acef6c4369_26 d) (later : Nat) (le : d ≤ later) :
    check_93acef6c4369_26 later := reached_later h le
example : ¬ check_93acef6c4369_26 20251231 ∧ check_93acef6c4369_26 20260101 := by
  unfold check_93acef6c4369_26 reached
  decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文
第十条　有下列情形之一的山体，应当列入一级山体保护名录：
（一）国家和省级风景名胜区、历史文化街区、地质遗迹保护区、森林公园、湿地公园内；
（二）自然保护区内；
（三）有重要历史遗存或者具有文物保护价值；
（四）港口、机场、军事设施等重要设施保护范围内；
（五）重要水源涵养保护范围内；
（六）国家和省级生态公益林内；
（七）构成城市景观格局主要组成部分。
任一情形 · 「有下列情形之一的山体，应当列入一级山体保护名录：」
-/
def check_f497d4000a5c_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f497d4000a5c_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f497d4000a5c_10 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f497d4000a5c_10, and_assoc]
example : (check_f497d4000a5c_10 false false false false false false false, check_f497d4000a5c_10 false false false false false false true, check_f497d4000a5c_10 true false false false false false false) =
    (false, true, true) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文
第十一条　有下列情形之一的山体，应当列入二级山体保护名录：
（一）城市规划建设用地范围内；
（二）市级风景名胜区、历史文化街区、地质遗迹保护区、森林公园、湿地公园内；
（三）铁路、高速公路、国道、省道等重要交通干线两侧可视范围内或者线路两侧路堤坡脚外侧直线距离各一千米范围内；
（四）长江、大运河等主要河道两侧和湖泊、水库、堤坝至四周自然地形的第一层山脊范围内；
（五）市级生态公益林内；
（六）构成城市局部景观格局重要元素。
任一情形 · 「有下列情形之一的山体，应当列入二级山体保护名录：」
-/
def check_f497d4000a5c_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f497d4000a5c_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f497d4000a5c_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f497d4000a5c_11, and_assoc]
example : (check_f497d4000a5c_11 false false false false false false, check_f497d4000a5c_11 false false false false false true, check_f497d4000a5c_11 true false false false false false) =
    (false, true, true) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文
第十四条　自然资源主管部门编制山体保护规划时，应当将规划草案予以公示，并采取论证会、听证会或者其他方式征求专家的意见，征求住房和城乡建设、生态环境、水行政、民政、交通运输、文化和旅游等部门意见，听取当地镇（街道）、村（居）民委员会、单位和村（居）民代表的意见。
经批准的山体保护规划应当在批准后三十日内向社会公布，不得随意修改；因国土空间规划发生修改、国家和省重大项目建设以及重大公益性项目建设等确需修改的，应当按照规划编制程序进行，并向社会公布。
日数余量 · 「三十日内」
-/
def check_f497d4000a5c_14 := remaining .day 30
theorem rule_f497d4000a5c_14 (used : Nat) :
    (∃ r : Int, check_f497d4000a5c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f497d4000a5c_14 .day 29, check_f497d4000a5c_14 .day 30, check_f497d4000a5c_14 .day 31, check_f497d4000a5c_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文
第十九条　二级山体保护名录的山体保护控制线内，禁止下列行为：
（一）开山采石、露天采矿；
（二）工程取土；
（三）破坏山体植被；
（四）以开荒、烧荒方式种植农作物；
（五）擅自新建、改建、扩建建（构）筑物；
（六）设置固体废弃物堆放场所；
（七）倾倒、堆放、填埋废弃物；
（八）野炊烧烤、丢弃火种；
（九）新建、扩建墓地；
（十）其他侵占、破坏山体的行为。
禁止行为 · 「二级山体保护名录的山体保护控制线内，禁止下列行为：」
-/
def check_f497d4000a5c_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_f497d4000a5c_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_f497d4000a5c_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_f497d4000a5c_19, and_assoc]
example : (check_f497d4000a5c_19 false false false false false false false false false false, check_f497d4000a5c_19 false false false false false false false false false true, check_f497d4000a5c_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文
第三十四条　违反本条例第十六条第二款规定，擅自移动、损毁界桩、界牌、路网的，由自然资源主管部门责令停止违法行为，限期恢复原状或者采取补救措施，可以对个人处以五百元以上二千元以下罚款，对单位处以五千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f497d4000a5c_34 := inBand 50000 200000
theorem rule_f497d4000a5c_34 (fen : Nat) :
    check_f497d4000a5c_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f497d4000a5c_34 49999, check_f497d4000a5c_34 50000, check_f497d4000a5c_34 200000, check_f497d4000a5c_34 200001) =
    (false, true, true, false) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文
第三十五条　违反本条例第十八条、第十九条规定，有下列行为之一，由自然资源主管部门责令立即停止违法行为，限期恢复原状或者拆除，没收违法所得，并按照下列规定处以罚款：
（一）开山采石、露天采矿的，处以违法所得百分之十以上百分之五十以下罚款；违法所得无法计算或者没有违法所得的，处以五万元以上二十万元以下罚款；
（二）工程取土、设置固体废弃物堆放场所的，处以二万元以上十万元以下罚款；
（三）野炊烧烤的，没收野炊烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款；
（四）丢弃火种的，对个人处以三百元以上三千元以下罚款，对单位处以五千元以上二万元以下罚款；
（五）新建、扩建墓地的，对个人处以一千元以上五千元以下罚款，对单位处以二万元以上十万元以下罚款。
任一情形 · 「违反本条例第十八条、第十九条规定，有下列行为之一，由自然资源主管部门责令立即停止违法行为，限期恢复原状或者拆除，没收违法所得，并按照下列规定处以罚款：」
-/
def check_f497d4000a5c_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f497d4000a5c_35 (x1 x2 x3 x4 x5 : Bool) :
    check_f497d4000a5c_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f497d4000a5c_35, and_assoc]
example : (check_f497d4000a5c_35 false false false false false, check_f497d4000a5c_35 false false false false true, check_f497d4000a5c_35 true false false false false) =
    (false, true, true) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第三十一条　建筑幕墙工程自竣工验收交付使用满十年后的半年内，房屋安全责任人应当委托具有建筑幕墙检验检测能力的单位进行一次可靠性检验评估，此后每隔五年进行一次；达到设计使用年限的，每隔三年进行一次。
建筑幕墙有下列情形之一，房屋安全责任人应当及时委托具有建筑幕墙检验检测能力的单位进行可靠性检验评估：
（一）面板、连接构件或者局部墙面出现异常变形、脱落、爆裂等现象的；
（二）遭受风暴、地震、雷击、火灾、爆炸等自然灾害或者事故造成损坏的；
（三）相关建筑主体结构经鉴定存在安全隐患的；
（四）存在其他安全隐患的情形。
任一情形 · 「建筑幕墙有下列情形之一，房屋安全责任人应当及时委托具有建筑幕墙检验检测能力的单位进行可靠性检验评估：」
-/
def check_c5fafa6f8ab2_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c5fafa6f8ab2_31 (x1 x2 x3 x4 : Bool) :
    check_c5fafa6f8ab2_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c5fafa6f8ab2_31, and_assoc]
example : (check_c5fafa6f8ab2_31 false false false false, check_c5fafa6f8ab2_31 false false false true, check_c5fafa6f8ab2_31 true false false false) =
    (false, true, true) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第三十四条　县级市（区）住房和城乡建设部门收到危险房屋鉴定报告后，应当在三个工作日内向房屋安全责任人发出危险房屋治理通知书，提出治理意见，同时抄送房屋所在地的镇人民政府、街道办事处和其他相关部门。
镇人民政府、街道办事处应当定期对危险房屋进行巡查，落实监控措施并督促房屋安全责任人及时治理。县级市（区）住房和城乡建设部门应当对治理情况进行督促检查。
工作日数余量 · 「三个工作日内」
-/
def check_c5fafa6f8ab2_34 := remaining .workday 3
theorem rule_c5fafa6f8ab2_34 (used : Nat) :
    (∃ r : Int, check_c5fafa6f8ab2_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c5fafa6f8ab2_34 .workday 2, check_c5fafa6f8ab2_34 .workday 3, check_c5fafa6f8ab2_34 .workday 4, check_c5fafa6f8ab2_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第四十六条　违反本条例第十五条规定，建设单位拒不委托房屋安全鉴定单位进行施工对相邻房屋影响鉴定的，由住房和城乡建设部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；未采取相应措施，导致周边房屋成为危险房屋的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c5fafa6f8ab2_46 := inBand 1000000 5000000
theorem rule_c5fafa6f8ab2_46 (fen : Nat) :
    check_c5fafa6f8ab2_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c5fafa6f8ab2_46 999999, check_c5fafa6f8ab2_46 1000000, check_c5fafa6f8ab2_46 5000000, check_c5fafa6f8ab2_46 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第四十七条　违反本条例第二十二条规定，房屋安全责任人实施危害房屋安全行为的，由住房和城乡建设、城市管理等部门依据职责，责令限期改正，处五万元以上十万元以下罚款，并将相关信息及时与不动产登记、市场主体登记等部门共享。
违反本条例第二十三条第一款规定，房屋安全责任人实施影响房屋安全行为的，由住房和城乡建设部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c5fafa6f8ab2_47 := inBand 5000000 10000000
theorem rule_c5fafa6f8ab2_47 (fen : Nat) :
    check_c5fafa6f8ab2_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c5fafa6f8ab2_47 4999999, check_c5fafa6f8ab2_47 5000000, check_c5fafa6f8ab2_47 10000000, check_c5fafa6f8ab2_47 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第四十八条　违反本条例第二十二条、第二十三条第一款规定，经责令限期改正，施工方仍然施工的，由住房和城乡建设部门责令停止施工，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c5fafa6f8ab2_48 := inBand 500000 5000000
theorem rule_c5fafa6f8ab2_48 (fen : Nat) :
    check_c5fafa6f8ab2_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c5fafa6f8ab2_48 499999, check_c5fafa6f8ab2_48 500000, check_c5fafa6f8ab2_48 5000000, check_c5fafa6f8ab2_48 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文
第四十九条　违反本条例第二十八条第二款规定，房屋安全鉴定单位出具虚假鉴定报告的，由住房和城乡建设部门责令限期改正，没收违法所得，处五万元以上十万元以下罚款，对直接责任人员处二千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c5fafa6f8ab2_49 := inBand 5000000 10000000
theorem rule_c5fafa6f8ab2_49 (fen : Nat) :
    check_c5fafa6f8ab2_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c5fafa6f8ab2_49 4999999, check_c5fafa6f8ab2_49 5000000, check_c5fafa6f8ab2_49 10000000, check_c5fafa6f8ab2_49 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文
第三十七条　违反本条例第二十条第一款第九项规定，在公共场所乱涂乱画乱刻、乱贴乱发小广告的，由城市管理部门责令限期改正，采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款。其中，对有组织地利用上述行为进行宣传的，可以处二千元以上二万元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_a13ccf2e9f5c_37 := inBand 10000 100000
theorem rule_a13ccf2e9f5c_37 (fen : Nat) :
    check_a13ccf2e9f5c_37 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a13ccf2e9f5c_37 9999, check_a13ccf2e9f5c_37 10000, check_a13ccf2e9f5c_37 100000, check_a13ccf2e9f5c_37 100001) =
    (false, true, true, false) := by decide

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文
第三十九条　违反本条例第二十一条规定的行为，按照下列规定予以处罚：
（一）在限养区内饲养烈性犬只或者大型犬只的，由公安机关责令养犬人在十日内妥善处置，并处以五百元以上五千元以下罚款；逾期不处置的，没收犬只。
（二）驱使或者放任犬只恐吓、伤害他人的，由公安机关依照《中华人民共和国治安管理处罚法》有关规定进行处罚。
（三）遛犬不牵绳的，由公安机关责令改正，可以处以五十元以上五百元以下罚款；不清理粪便的，由城市管理部门责令纠正违法行为，采取补救措施，可以对养犬人处以一百元以上二百元以下罚款。
（四）养犬人未采取有效措施制止犬吠干扰他人正常生活的，由公安机关予以警告；警告后仍不改正的，处以二百元以上五百元以下罚款；罚款后仍不改正的，没收犬只。
（五）携带犬只出入人员密集场所或者乘坐公共交通工具的，由公安机关责令改正，并处以五十元以上五百元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_a13ccf2e9f5c_39 := inBand 50000 500000
theorem rule_a13ccf2e9f5c_39 (fen : Nat) :
    check_a13ccf2e9f5c_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a13ccf2e9f5c_39 49999, check_a13ccf2e9f5c_39 50000, check_a13ccf2e9f5c_39 500000, check_a13ccf2e9f5c_39 500001) =
    (false, true, true, false) := by decide

/- 《镇江市未成年残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
原文
第十七条　本规定自2024年2月1日起施行。
施行日 · 「本规定自2024年2月1日起施行。」
-/
def check_f7c25936246c_17 := reached 20240201
theorem rule_f7c25936246c_17 (d : Nat) (h : check_f7c25936246c_17 d) (later : Nat) (le : d ≤ later) :
    check_f7c25936246c_17 later := reached_later h le
example : ¬ check_f7c25936246c_17 20240131 ∧ check_f7c25936246c_17 20240201 := by
  unfold check_f7c25936246c_17 reached
  decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第四十六条　消防救援部门在消防监督检查中发现火灾隐患的，应当通知有关单位和个人立即采取措施进行消除；具有下列情形之一，不及时消除可能严重威胁公共安全的，应当依法对危险部位或者场所采取临时查封措施，并责令限期改正：
（一）疏散通道、安全出口严重不足或者严重堵塞，已不具备安全疏散条件的；
（二）自动消防系统、室内消火栓等建筑消防设施严重损坏，不再具备防火灭火功能的；
（三）人员密集场所违反消防安全规定，使用、储存易燃易爆危险品的；
（四）公众聚集场所违反消防技术标准，采用可燃材料装修，可能导致重大人员伤亡的；
（五）其他可能严重威胁公共安全的火灾隐患。
任一情形 · 「具有下列情形之一，不及时消除可能严重威胁公共安全的，应当依法对危险部位或者场所采取临时查封措施，并责令限期改正：」
-/
def check_5f98bc38da1f_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5f98bc38da1f_46 (x1 x2 x3 x4 x5 : Bool) :
    check_5f98bc38da1f_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5f98bc38da1f_46, and_assoc]
example : (check_5f98bc38da1f_46 false false false false false, check_5f98bc38da1f_46 false false false false true, check_5f98bc38da1f_46 true false false false false) =
    (false, true, true) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第四十七条　违反本条例规定，施工单位搭建的建筑物、构筑物或者使用的支模架的架体、外脚手架、防护网等，其防火性能不符合国家工程建设消防技术标准或者管理规定的，由消防救援部门责令限期改正；逾期不改正的，责令停止施工，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5f98bc38da1f_47 := inBand 500000 5000000
theorem rule_5f98bc38da1f_47 (fen : Nat) :
    check_5f98bc38da1f_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5f98bc38da1f_47 499999, check_5f98bc38da1f_47 500000, check_5f98bc38da1f_47 5000000, check_5f98bc38da1f_47 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第四十九条　违反本条例规定，建筑物的屋面使用、外墙装饰装修、广告牌或者显示屏的设置等影响防火、逃生和灭火救援的，由消防救援部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5f98bc38da1f_49 := inBand 500000 5000000
theorem rule_5f98bc38da1f_49 (fen : Nat) :
    check_5f98bc38da1f_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5f98bc38da1f_49 499999, check_5f98bc38da1f_49 500000, check_5f98bc38da1f_49 5000000, check_5f98bc38da1f_49 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第五十条　违反本条例规定，在学校、幼儿园、教育培训机构、社会福利机构和医疗卫生机构等公共场所中供住宿的房间内使用明火，或者在出租房屋供住宿的房间内使用明火炉灶等容易引发火灾物品的，由消防救援部门责令改正，对单位处三千元以上三万元以下罚款；对个人依照《中华人民共和国消防法》的规定处罚。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_5f98bc38da1f_50 := inBand 300000 3000000
theorem rule_5f98bc38da1f_50 (fen : Nat) :
    check_5f98bc38da1f_50 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_5f98bc38da1f_50 299999, check_5f98bc38da1f_50 300000, check_5f98bc38da1f_50 3000000, check_5f98bc38da1f_50 3000001) =
    (false, true, true, false) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第五十一条　违反本条例规定，餐饮场所存放总量一百千克以上的液化石油气瓶与燃气灶具一起布置在厨房间内，或者在禁止放置、使用瓶装液化石油气的场所放置、使用的，由消防救援部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5f98bc38da1f_51 := inBand 100000 500000
theorem rule_5f98bc38da1f_51 (fen : Nat) :
    check_5f98bc38da1f_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5f98bc38da1f_51 99999, check_5f98bc38da1f_51 100000, check_5f98bc38da1f_51 500000, check_5f98bc38da1f_51 500001) =
    (false, true, true, false) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第五十三条　违反本条例规定，物业服务企业未落实消防安全责任的，由消防救援部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5f98bc38da1f_53 := inBand 200000 1000000
theorem rule_5f98bc38da1f_53 (fen : Nat) :
    check_5f98bc38da1f_53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5f98bc38da1f_53 199999, check_5f98bc38da1f_53 200000, check_5f98bc38da1f_53 1000000, check_5f98bc38da1f_53 1000001) =
    (false, true, true, false) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文
第五十五条　违反本条例规定，在公众聚集场所带入、存放、使用烟花爆竹、冷烟花以及其他易燃易爆危险品的，依照《中华人民共和国治安管理处罚法》的规定处罚。
违反本条例规定，在公众聚集场所营业期间擅自进行电焊、气焊、气割等动火作业的，由消防救援部门责令改正，对单位处三千元以上三万元以下罚款；对个人依照《中华人民共和国消防法》的规定处罚。
违反本条例规定，在高层建筑、城市综合体的中庭、室内步行街等共享空间布置可燃物的，由消防救援部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_5f98bc38da1f_55 := inBand 300000 3000000
theorem rule_5f98bc38da1f_55 (fen : Nat) :
    check_5f98bc38da1f_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_5f98bc38da1f_55 299999, check_5f98bc38da1f_55 300000, check_5f98bc38da1f_55 3000000, check_5f98bc38da1f_55 3000001) =
    (false, true, true, false) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第十五条　电梯使用单位是电梯使用安全的责任主体，应当履行下列义务：
（一）电梯投入使用前，建立岗位责任、隐患治理、应急救援等安全管理制度，健全电梯事故风险防范机制；
（二）按照规定配备电梯安全管理人员，每个物业管理区域至少配备一名电梯安全管理人员并在管理区域内公示；
（三）在电梯显著位置张贴安全注意事项、使用登记标志、救援标识、警示标志、安全使用说明等，并保持其完好；
（四）保持电梯紧急报警装置随时有效应答；
（五）满足电梯安全运行的通风、温度、湿度、光照度等环境要求，不得在电梯轿厢、机房、井道内安装或者放置与电梯运行无关的设施和物品；
（六）用于防爆场所以及建设工程等特殊环境下的电梯满足相应的使用管理要求；
（七）保证公众聚集场所、住宅小区使用的电梯视频监控设施正常运行，监控数据保存不少于三十日；
（八）更换电梯维护保养单位的，在新维护保养合同生效之日起三十日内办理变更手续；
（九）劝阻、制止损坏电梯的行为，劝阻、制止无效的，及时报告有关主管部门;
（十）法律、法规和安全技术规范规定的其他义务。
日数余量 · 「三十日内」
-/
def check_e68a25aa4d11_15 := remaining .day 30
theorem rule_e68a25aa4d11_15 (used : Nat) :
    (∃ r : Int, check_e68a25aa4d11_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e68a25aa4d11_15 .day 29, check_e68a25aa4d11_15 .day 30, check_e68a25aa4d11_15 .day 31, check_e68a25aa4d11_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第二十二条　电梯维护保养单位对其维护保养电梯的安全性能负责，并遵守下列规定：
（一）每年至少进行一次符合有关规范的自行检查，并向电梯使用单位出具检查记录或者报告；
（二）在电梯显著位置标明本单位的名称、救援电话和投诉电话，确保电话随时有效应答；
（三）在维护保养期间采取围蔽、警示等安全防护措施，防止意外发生；
（四）不得采用更改软件程序、变动硬件设施等方式设置技术障碍，影响电梯正常运行；
（五）维护保养工作完成之日，在电梯显著位置公示维护保养信息；
（六）建立维护保养记录和故障处置记录，经电梯使用单位签字确认后归入档案，并至少保存四年；
（七）新签订电梯维护保养合同的，在合同生效之日起十五日内书面报告当地特种设备安全监督管理部门；
（八）不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包；
（九）禁止以不正当竞争手段获取维护保养业务；
（十）履行法律、法规和安全技术规范规定的其他义务。
日数余量 · 「十五日内」
-/
def check_e68a25aa4d11_22 := remaining .day 15
theorem rule_e68a25aa4d11_22 (used : Nat) :
    (∃ r : Int, check_e68a25aa4d11_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e68a25aa4d11_22 .day 14, check_e68a25aa4d11_22 .day 15, check_e68a25aa4d11_22 .day 16, check_e68a25aa4d11_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第二十三条　开展电梯维护保养业务的单位，应当符合相应资质要求，在本市设置固定的办公场所，配备相应资格作业人员，并在首次开展电梯维护保养工作前，书面报告市特种设备安全监督管理部门。有关信息发生变更的，应当在变更之日起十五日内，书面报告市特种设备安全监督管理部门。
日数余量 · 「十五日内」
-/
def check_e68a25aa4d11_23 := remaining .day 15
theorem rule_e68a25aa4d11_23 (used : Nat) :
    (∃ r : Int, check_e68a25aa4d11_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e68a25aa4d11_23 .day 14, check_e68a25aa4d11_23 .day 15, check_e68a25aa4d11_23 .day 16, check_e68a25aa4d11_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第二十六条　电梯检验、检测机构在本市首次开展电梯检验、检测工作前，书面报告市特种设备安全监督管理部门。有关信息发生变更的，应当在变更之日起十五日内，书面报告市特种设备安全监督管理部门。
日数余量 · 「十五日内」
-/
def check_e68a25aa4d11_26 := remaining .day 15
theorem rule_e68a25aa4d11_26 (used : Nat) :
    (∃ r : Int, check_e68a25aa4d11_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e68a25aa4d11_26 .day 14, check_e68a25aa4d11_26 .day 15, check_e68a25aa4d11_26 .day 16, check_e68a25aa4d11_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第三十五条　特种设备安全监督管理部门发现违反有关法律、法规和安全技术规范要求的行为时，应当以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正。
对危害电梯安全的行为或者发现电梯存在事故隐患的，任何单位或者个人都有权向特种设备安全监督管理部门举报。属于其职责范围的，应当按照有关规定进行核查、处理，并向举报人反馈；不属于其职责范围的，应当在二个工作日内移交有关职能部门，并告知举报人。有关职能部门应当及时处理，并将处理结果反馈举报人。
特种设备安全监督管理部门应当公布举报电话、通讯地址、网络举报平台等，接受举报。
工作日数余量 · 「二个工作日内」
-/
def check_e68a25aa4d11_35 := remaining .workday 2
theorem rule_e68a25aa4d11_35 (used : Nat) :
    (∃ r : Int, check_e68a25aa4d11_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_e68a25aa4d11_35 .workday 1, check_e68a25aa4d11_35 .workday 2, check_e68a25aa4d11_35 .workday 3, check_e68a25aa4d11_35 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第三十八条　违反本条例第十二条第一款规定，安装载人电梯机房内未安装满足电梯安全运行需要的空气调节器或者公众聚集场所、住宅小区安装的电梯未配置符合公共安全视频管理规定的视频监控设施的，由特种设备安全监督管理部门责令建设单位限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e68a25aa4d11_38 := inBand 1000000 5000000
theorem rule_e68a25aa4d11_38 (fen : Nat) :
    check_e68a25aa4d11_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e68a25aa4d11_38 999999, check_e68a25aa4d11_38 1000000, check_e68a25aa4d11_38 5000000, check_e68a25aa4d11_38 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第三十九条　违反本条例第十五条第三项、第四项、第七项规定，电梯使用单位未履行相应义务的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_e68a25aa4d11_39 := inBand 2000000 5000000
theorem rule_e68a25aa4d11_39 (fen : Nat) :
    check_e68a25aa4d11_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_e68a25aa4d11_39 1999999, check_e68a25aa4d11_39 2000000, check_e68a25aa4d11_39 5000000, check_e68a25aa4d11_39 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第四十条　违反本条例第二十一条规定，电梯安全评估单位出具虚假评估结论的，由特种设备安全监督管理部门责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_e68a25aa4d11_40 := inBand 5000000 20000000
theorem rule_e68a25aa4d11_40 (fen : Nat) :
    check_e68a25aa4d11_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_e68a25aa4d11_40 4999999, check_e68a25aa4d11_40 5000000, check_e68a25aa4d11_40 20000000, check_e68a25aa4d11_40 20000001) =
    (false, true, true, false) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第四十一条　违反本条例第二十二条第二项、第三项、第四项规定，或者违反本条例第二十三条规定未在本市设置固定办公场所、未配备相应资格作业人员的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e68a25aa4d11_41 := inBand 1000000 5000000
theorem rule_e68a25aa4d11_41 (fen : Nat) :
    check_e68a25aa4d11_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e68a25aa4d11_41 999999, check_e68a25aa4d11_41 1000000, check_e68a25aa4d11_41 5000000, check_e68a25aa4d11_41 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第四十二条　违反本条例第二十二条第八项规定，电梯维护保养单位将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包的，由特种设备安全监督管理部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e68a25aa4d11_42 := inBand 5000000 10000000
theorem rule_e68a25aa4d11_42 (fen : Nat) :
    check_e68a25aa4d11_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e68a25aa4d11_42 4999999, check_e68a25aa4d11_42 5000000, check_e68a25aa4d11_42 10000000, check_e68a25aa4d11_42 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文
第四十三条　违反本条例第三十条第一款规定，电梯维护保养单位未按要求到达现场实施救援的，由特种设备安全监督管理部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e68a25aa4d11_43 := inBand 1000000 5000000
theorem rule_e68a25aa4d11_43 (fen : Nat) :
    check_e68a25aa4d11_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e68a25aa4d11_43 999999, check_e68a25aa4d11_43 1000000, check_e68a25aa4d11_43 5000000, check_e68a25aa4d11_43 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第十四条　在三山南山风景区内，禁止下列行为：
（一）开山、采石、开矿、开荒、毁林、取土、私埋乱葬、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）在景物或者设施上刻划、涂污，悬挂、张贴影响景观的物品；
（四）在核心景区内养殖家禽、牲畜；
（五）破坏环境卫生设施及其附属设施；
（六）倾倒、抛撒、堆放建筑垃圾，倾倒废土、废渣、废水等废弃物，焚烧垃圾；
（七）捕猎野生动物、擅自捕捞水生动植物，在水域内炸鱼、毒鱼、电鱼等；
（八）攀折、钉拴林木，擅自挖掘树根、竹笋，擅自采摘花果；
（九）在禁止区域内携犬、垂钓、游泳；
（十）烧荒、焚烧枯枝落叶、露天烧烤、丢弃火种；
（十一）在山林禁火区或者防火期内吸烟，在指定范围外烧香点烛；
（十二）其他破坏风景名胜资源和公共设施的行为。
禁止行为 · 「在三山南山风景区内，禁止下列行为：」
-/
def check_16454eef4f5d_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_16454eef4f5d_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_16454eef4f5d_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_16454eef4f5d_14, and_assoc]
example : (check_16454eef4f5d_14 false false false false false false false false false false false false, check_16454eef4f5d_14 false false false false false false false false false false false true, check_16454eef4f5d_14 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第二十七条　违反本条例规定，有下列行为之一的，由三山南山风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在三山南山风景区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）在三山南山风景区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在核心景区内建设宾馆、招待所、培训中心、疗养院、度假村以及与风景名胜资源保护无关的建筑物、构筑物和其他设施的。
任一情形 · 「违反本条例规定，有下列行为之一的，由三山南山风景区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：」
-/
def check_16454eef4f5d_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_16454eef4f5d_27 (x1 x2 x3 : Bool) :
    check_16454eef4f5d_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_16454eef4f5d_27, and_assoc]
example : (check_16454eef4f5d_27 false false false, check_16454eef4f5d_27 false false true, check_16454eef4f5d_27 true false false) =
    (false, true, true) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第二十八条　违反本条例规定，有下列行为之一的，由三山南山风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并按照下列规定处罚：
（一）在三山南山风景区内开荒、私埋乱葬、修坟立碑等活动的，没收违法所得，并处一千元以上一万元以下罚款；
（二）在景物、设施上刻划、涂污或者悬挂、张贴影响景观的物品的，处五十元罚款；
（三）在核心景区内养殖家禽、牲畜的，按照每只（头）处二十元以上五十元以下罚款；
（四）破坏环境卫生设施及其附属设施的，可以处五百元以上五千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由三山南山风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，并按照下列规定处罚：」
-/
def check_16454eef4f5d_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_16454eef4f5d_28 (x1 x2 x3 x4 : Bool) :
    check_16454eef4f5d_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_16454eef4f5d_28, and_assoc]
example : (check_16454eef4f5d_28 false false false false, check_16454eef4f5d_28 false false false true, check_16454eef4f5d_28 true false false false) =
    (false, true, true) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第二十九条　违反本条例规定，有下列行为之一的，由三山南山风景区管理机构责令停止违法行为，并按照下列规定处罚：
（一）攀折、钉拴林木，擅自挖掘树根、竹笋，擅自采摘花果的，处五十元以上五百元以下罚款。
（二）在禁止区域内携犬、游泳的，处五十元以上二百元以下罚款；在禁止垂钓的区域内垂钓的，按照《江苏省渔业管理条例》相关规定予以处罚。
（三）烧荒的，处五百元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款。
（四）焚烧枯枝落叶的，可以处五百元以上二千元以下罚款。
（五）露天烧烤的，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
（六）丢弃火种的，对单位处五千元以上二万元以下罚款，对个人处三百元以上三千元以下罚款。
（七）在山林禁火区或者防火期内吸烟，在指定范围外烧香点烛的，处五十元罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_16454eef4f5d_29 := inBand 5000 50000
theorem rule_16454eef4f5d_29 (fen : Nat) :
    check_16454eef4f5d_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_16454eef4f5d_29 4999, check_16454eef4f5d_29 5000, check_16454eef4f5d_29 50000, check_16454eef4f5d_29 50001) =
    (false, true, true, false) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第三十一条　违反本条例规定，未经三山南山风景区管理机构审核在三山南山风景区内从事禁止范围以外的建设活动的，由三山南山风景区管理机构责令停止建设、限期拆除，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_16454eef4f5d_31 := inBand 2000000 5000000
theorem rule_16454eef4f5d_31 (fen : Nat) :
    check_16454eef4f5d_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_16454eef4f5d_31 1999999, check_16454eef4f5d_31 2000000, check_16454eef4f5d_31 5000000, check_16454eef4f5d_31 5000001) =
    (false, true, true, false) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文
第三十二条　违反本条例规定，未经三山南山风景区管理机构审核在三山南山风景区内进行下列活动的，由三山南山风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款：
（一）造成水资源、水环境自然状态改变；
（二）新增摩崖石刻、碑碣、雕塑等；
（三）设置户外广告；
（四）举办大型或者营业性的游乐、演出、会展等活动；
（五）开展水上训练、竞赛等活动；
（六）其他影响生态和景观的活动。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_16454eef4f5d_32 := inBand 5000000 10000000
theorem rule_16454eef4f5d_32 (fen : Nat) :
    check_16454eef4f5d_32 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_16454eef4f5d_32 4999999, check_16454eef4f5d_32 5000000, check_16454eef4f5d_32 10000000, check_16454eef4f5d_32 10000001) =
    (false, true, true, false) := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文
第二十七条　有下列情形之一的，应当依法办理港口岸线使用许可的注销手续：
（一）有效期届满未延期；
（二）项目法人依法终止，不再使用港口岸线；
（三）自取得港口岸线使用许可之日起三年内未开工建设；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，应当依法办理港口岸线使用许可的注销手续：」
-/
def check_6e25e1714a0c_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6e25e1714a0c_27 (x1 x2 x3 x4 : Bool) :
    check_6e25e1714a0c_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6e25e1714a0c_27, and_assoc]
example : (check_6e25e1714a0c_27 false false false false, check_6e25e1714a0c_27 false false false true, check_6e25e1714a0c_27 true false false false) =
    (false, true, true) := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文
第三十四条　违反本条例规定，有下列行为之一的，由水行政主管部门依照《中华人民共和国水法》等有关法律、法规的规定予以处理：
（一）在调水水源保护区内从事影响引调水口门正常运行的活动；
（二）在水产种质资源保护区内围垦河道；
（三）在长江岸线资源范围内进行危害防洪安全、堤防安全和河势稳定的活动。
任一情形 · 「违反本条例规定，有下列行为之一的，由水行政主管部门依照《中华人民共和国水法》等有关法律、法规的规定予以处理：」
-/
def check_6e25e1714a0c_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6e25e1714a0c_34 (x1 x2 x3 : Bool) :
    check_6e25e1714a0c_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6e25e1714a0c_34, and_assoc]
example : (check_6e25e1714a0c_34 false false false, check_6e25e1714a0c_34 false false true, check_6e25e1714a0c_34 true false false) =
    (false, true, true) := by decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文
第九条　从事镇江香醋生产经营活动，禁止下列行为：
（一）用非食品原料、回收食品生产或者添加食品添加剂以外的化学物质和其他可能危害人体健康的物质；
（二）使用超过保质期的食品原料、食品添加剂；
（三）超范围、超限量使用食品添加剂；
（四）标注虚假生产日期；
（五）掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品；
（六）伪造产地，伪造或者冒用他人的厂名、厂址；
（七）其他不符合法律、法规或者食品安全标准的行为。
禁止行为 · 「从事镇江香醋生产经营活动，禁止下列行为：」
-/
def check_f257aa95d353_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f257aa95d353_9 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f257aa95d353_9 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f257aa95d353_9, and_assoc]
example : (check_f257aa95d353_9 false false false false false false false, check_f257aa95d353_9 false false false false false false true, check_f257aa95d353_9 true false false false false false false) =
    (false, true, true) := by decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文
第二十四条　镇江香醋生产经营者，有下列情形之一的，质量技术监督部门应当依法注销地理标志产品专用标志使用资格,停止其使用专用标志，或者由镇江香醋集体商标所有权人收回其集体商标使用权，并对外公告：
（一）未按照镇江香醋国家标准组织生产的；
（二）存在制假、售假重大违法行为的；
（三）两年内未使用镇江香醋集体商标、地理标志产品专用标志的；
（四）企业已经倒闭或者注销的；
（五）其他依法应当注销的情形。
任一情形 · 「镇江香醋生产经营者，有下列情形之一的，质量技术监督部门应当依法注销地理标志产品专用标志使用资格,停止其使用专用标志，或者由镇江香醋集体商标所有权人收回其集体商标使用权，并对外公告：」
-/
def check_f257aa95d353_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f257aa95d353_24 (x1 x2 x3 x4 x5 : Bool) :
    check_f257aa95d353_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f257aa95d353_24, and_assoc]
example : (check_f257aa95d353_24 false false false false false, check_f257aa95d353_24 false false false false true, check_f257aa95d353_24 true false false false false) =
    (false, true, true) := by decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文
第二十六条　食品药品监督管理、卫生、工商行政管理、质量技术监督、公安、出入境检验检疫机构、企业征信等部门或者组织应当建立信息共享机制，在监督管理中发现镇江香醋生产经营者违反本条例规定情形的，应当在十个工作日内互相书面通报，接到通报的部门或者组织应当依法及时作出相应处理。
工作日数余量 · 「十个工作日内」
-/
def check_f257aa95d353_26 := remaining .workday 10
theorem rule_f257aa95d353_26 (used : Nat) :
    (∃ r : Int, check_f257aa95d353_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f257aa95d353_26 .workday 9, check_f257aa95d353_26 .workday 10, check_f257aa95d353_26 .workday 11, check_f257aa95d353_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文
第二十九条　违反本条例第九条第二项至五项规定的，由食品药品监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，依法吊销食品生产许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f257aa95d353_29 := inBand 5000000 10000000
theorem rule_f257aa95d353_29 (fen : Nat) :
    check_f257aa95d353_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f257aa95d353_29 4999999, check_f257aa95d353_29 5000000, check_f257aa95d353_29 10000000, check_f257aa95d353_29 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
