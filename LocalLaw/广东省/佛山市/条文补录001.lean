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

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第十条　百分之二十以上业主可以联名向街道办事处、镇人民政府提出成立业主大会的书面要求。
已交付使用的物业建筑面积达到物业管理区域建筑面积百分之五十以上的，业主可以向街道办事处、镇人民政府提出成立业主大会的书面要求。
物业管理区域内首套房屋出售并交付使用已满两年，且交付使用的物业建筑面积达到物业管理区域建筑面积百分之三十以上的，业主可以向街道办事处、镇人民政府提出成立业主大会的书面要求。
符合前三款情形之一的，街道办事处、镇人民政府应当在接到申请之日起三十日内，会同物业所在地的区人民政府住房城乡建设主管部门依法指导、协助业主推荐产生业主大会筹备组中的业主代表。
已交付使用的物业建筑面积达到第二款或第三款有关规定的，建设单位以及物业服务人应当书面告知街道办事处、镇人民政府，并在物业管理区域内的显著位置和信息化系统公告三十日以上。
日数余量 · 「三十日内」
-/
def check_d79d5dd38fd4_10 := remaining .day 30
theorem rule_d79d5dd38fd4_10 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d79d5dd38fd4_10 .day 29, check_d79d5dd38fd4_10 .day 30, check_d79d5dd38fd4_10 .day 31, check_d79d5dd38fd4_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第十一条　业主大会筹备组的组长由街道办事处、镇人民政府代表担任。
业主大会筹备组中的业主代表应当由五名以上业主联名推荐，也可以由街道办事处、镇人民政府组织业主联名推荐，同一业主只能推荐一名业主代表；业主代表按照获得联名推荐人数的多少确定，联名推荐人数相同的，应当由居民委员会、村民委员会组织抽签确定排名顺序。
业主大会筹备组的成员名单及简历，应当自业主大会筹备组成立之日起七日内在物业管理区域的显著位置和信息化系统公示十五日以上。业主对筹备组成员有异议的由街道办事处、镇人民政府协调处理。
业主大会筹备组产生后，街道办事处、镇人民政府应当对筹备组成员进行物业管理相关法律知识的培训。
日数余量 · 「自业主大会筹备组成立之日起七日内」
-/
def check_d79d5dd38fd4_11 := remaining .day 7
theorem rule_d79d5dd38fd4_11 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d79d5dd38fd4_11 .day 6, check_d79d5dd38fd4_11 .day 7, check_d79d5dd38fd4_11 .day 8, check_d79d5dd38fd4_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第十四条　业主大会筹备组应当及时核实、更新业主清册，妥善保管收集的信息和文件资料，并于业主委员会选举产生后五日内移交业主委员会；首次业主大会未能召开或者未能选举产生业主委员会的，业主大会筹备组应当在解散前三日内将收集的信息和文件资料交由辖区居民委员会、村民委员会指定的机构封存。
任何单位、组织和个人不得泄露业主资料或者将业主资料用于与物业管理服务无关的活动。
日数余量 · 「五日内」
-/
def check_d79d5dd38fd4_14 := remaining .day 5
theorem rule_d79d5dd38fd4_14 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d79d5dd38fd4_14 .day 4, check_d79d5dd38fd4_14 .day 5, check_d79d5dd38fd4_14 .day 6, check_d79d5dd38fd4_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第二十二条　业主委员会会议应当于召开七日前，在物业管理区域内显著位置和信息化系统公告会议的内容和议程，听取业主的意见和建议；同时，应当告知并听取居民委员会、村民委员会的建议，接受指导。
业主委员会会议应当书面记录会议情况，经出席会议的业主委员会组成人员签字后存档；业主委员会会议依法作出的决定，应当于决定作出之日起三日内书面告知居民委员会、村民委员会，并在物业管理区域内显著位置和信息化系统公告，公告期不少于十日。
业主委员会每年向业主大会报告当年工作情况，并在物业管理区域显著位置和信息化系统公告十五日以上；工作情况应当报送居民委员会、村民委员会。
日数余量 · 「三日内」
-/
def check_d79d5dd38fd4_22 := remaining .day 3
theorem rule_d79d5dd38fd4_22 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d79d5dd38fd4_22 .day 2, check_d79d5dd38fd4_22 .day 3, check_d79d5dd38fd4_22 .day 4, check_d79d5dd38fd4_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第二十三条　业主委员会组成人员不得有《广东省物业管理条例》规定的业主委员会组成人员的禁止性行为外，还不得有下列行为：
（一）不履行或者不正确履行职责；
（二）在本物业管理区域内违法占用或者损坏共用部位、共用设施设备；
（三）本人及其近亲属在为本物业管理区域提供物业服务的企业及其下属单位任职。
业主委员会组成人员有上述情形之一的，经业主委员会会议决定中止其职务，并提请业主大会会议决定终止其职务；有两名以上业主委员会组成人员存在上述情形的，应当由街道办事处、镇人民政府组织召开业主大会临时会议，就是否终止其委员职务事项进行决议。
业主委员会组成人员职务被终止的，应当自终止决定做出之日起三日内将其保管的属于业主大会、业主委员会所有的资料、印章等物品交回业主委员会。拒不移交的，业主委员会可以请求居民委员会、村民委员会督促移交。
日数余量 · 「自终止决定做出之日起三日内」
-/
def check_d79d5dd38fd4_23 := remaining .day 3
theorem rule_d79d5dd38fd4_23 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d79d5dd38fd4_23 .day 2, check_d79d5dd38fd4_23 .day 3, check_d79d5dd38fd4_23 .day 4, check_d79d5dd38fd4_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第二十八条　物业管理区域有下列情形之一的，经占业主总人数百分之十以上的业主可以联名向物业所在地的街道办事处、镇人民政府提出成立物业管理委员会的书面要求：
（一）具备召开业主大会会议条件，经筹备组组织仍不能产生业主委员会的；
（二）需要重新选举业主委员会，但不能选举产生新一届业主委员会的。
物业管理委员会负责组织业主依法决定有关共有和共同管理权利的重大事项；推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。物业管理委员会自新一届业主委员会备案完成之日起停止履行职责，并应当在十日内与业主委员会办理移交手续后解散。两年内，未选举产生业主委员会的，物业管理委员会解散。
日数余量 · 「十日内」
-/
def check_d79d5dd38fd4_28 := remaining .day 10
theorem rule_d79d5dd38fd4_28 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d79d5dd38fd4_28 .day 9, check_d79d5dd38fd4_28 .day 10, check_d79d5dd38fd4_28 .day 11, check_d79d5dd38fd4_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第三十条　物业管理委员会应当自成立之日起三十日内，持下列材料向物业所在地街道办事处、镇人民政府备案：
（一）物业管理委员会备案申请表；
（二）物业管理委员会成员名单；
（三）物业管理委员会工作规则；
（四）经全体业主同意的由物业管理委员会决定实施的事项；
（五）其他应当提供的材料。
物业管理委员会可以凭备案回执申请刻制印章，可以开立物业管理委员会的银行账户。
物业管理委员会征求全体业主意见的，应当采取记名书面投票或者电子投票的方式。
日数余量 · 「自成立之日起三十日内」
-/
def check_d79d5dd38fd4_30 := remaining .day 30
theorem rule_d79d5dd38fd4_30 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d79d5dd38fd4_30 .day 29, check_d79d5dd38fd4_30 .day 30, check_d79d5dd38fd4_30 .day 31, check_d79d5dd38fd4_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第四十二条　不再续聘的物业服务人应当在物业服务合同终止之日起十五日内退出物业管理区域，不得强行提供物业服务，不得向业主收取物业服务费用，不得以业主欠交物业服务费用、对业主大会决定有异议等理由拒绝办理交接。
不再续聘的物业服务人在物业服务期间出资或者垫资配置的用于服务全体业主的固定设施设备，可以与业主委员会协商处理，也可以依法提起诉讼或者申请仲裁，不得强行拆除有关设施设备。
日数余量 · 「十五日内」
-/
def check_d79d5dd38fd4_42 := remaining .day 15
theorem rule_d79d5dd38fd4_42 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d79d5dd38fd4_42 .day 14, check_d79d5dd38fd4_42 .day 15, check_d79d5dd38fd4_42 .day 16, check_d79d5dd38fd4_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第四十八条　新建住宅小区物业管理区域内供水、供电、供气、通讯、有线电视等专业经营设施设备及相关管线，由建设单位按照国家技术标准、专业技术规范和地方技术标准统一设计安装施工，并在竣工验收后六十日内，向相关专业经营单位提出移交申请，符合条件的移交相关专业经营单位维护管理。
日数余量 · 「六十日内」
-/
def check_d79d5dd38fd4_48 := remaining .day 60
theorem rule_d79d5dd38fd4_48 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_d79d5dd38fd4_48 .day 59, check_d79d5dd38fd4_48 .day 60, check_d79d5dd38fd4_48 .day 61, check_d79d5dd38fd4_48 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第四十九条　已建住宅小区物业管理区域内的供水、供电、供气、通讯、有线电视等专业经营设施设备及相关管线，应当按照下列规定组织有关专业经营单位按照国家技术标准、专业技术规范和地方技术标准进行验收，验收合格的，应当在验收合格之日起三十日内由验收组织者向相关专业经营单位提出移交申请，移交专业经营单位维护管理：
（一）已成立业主委员会的，由业主委员会组织验收；
（二）未成立业主委员会，已聘请物业服务人的，由物业服务人组织验收；
（三）未成立业主委员会，也未聘请物业服务人的，由住宅小区所在地居民委员会或者村民委员会组织验收。
验收不合格的，由专业经营单位按照国家技术标准、专业技术规范和地方技术标准提出整改方案，经整改合格后向相关专业经营单位提出移交申请，符合条件的移交相关专业经营单位维护管理。专业经营设施设备及相关管线在工程质量保修期内的，整改费用由建设单位承担，超出保修期的由全体业主共同承担。
已建成住宅小区物业管理区域内的专业经营设施设备及相关管线未移交给专业经营单位的，区人民政府住房城乡建设主管部门可以根据实际需求制定规划，分期组织移交。
日数余量 · 「三十日内」
-/
def check_d79d5dd38fd4_49 := remaining .day 30
theorem rule_d79d5dd38fd4_49 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d79d5dd38fd4_49 .day 29, check_d79d5dd38fd4_49 .day 30, check_d79d5dd38fd4_49 .day 31, check_d79d5dd38fd4_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第五十五条　物业管理区域内发生下列危及房屋使用安全和人身财产安全的紧急情况的，可以依法使用住宅专项维修资金进行应急维修：
（一）电梯、消防、安防、雷电防护装置等共用设施设备存在严重安全隐患的；
（二）楼体外墙墙面有脱落危险的；
（三）专用排水设施出现坍塌、堵塞、爆裂等情况的；
（四）严重影响房屋使用安全和人身财产安全的其他情形。
物业服务人或者有关业主依法提出住宅专项维修资金列支申请的，住宅专项维修资金管理机构应当在收到申请后三个工作日内依法进行审核，可以征求有关职能部门或者鉴定机构意见；审核同意的，向住宅专项维修资金专户管理银行发出划转住宅专项维修资金的通知，专户管理银行应当在收到通知当日将住宅专项维修资金划转至维修单位。
发生前款情况后，未按照规定进行应急维修的，市、区人民政府住房城乡建设主管部门可以组织代修，维修费用依法从相关业主住宅专项维修资金分户账中列支。
应急维修完成前，物业服务人、业主委员会、物业管理委员会应当采取安全防范措施，并暂停使用或者在保证安全条件下有限度使用相关设施设备。
工作日数余量 · 「三个工作日内」
-/
def check_d79d5dd38fd4_55 := remaining .workday 3
theorem rule_d79d5dd38fd4_55 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_d79d5dd38fd4_55 .workday 2, check_d79d5dd38fd4_55 .workday 3, check_d79d5dd38fd4_55 .workday 4, check_d79d5dd38fd4_55 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第六十条　业主委员会、物业服务人应当建立规范的公共收益财务管理制度，将公共收益建账并及时入账，指定专人妥善保管公共收益的会计凭证、会计账簿、财务会计报告等会计资料。
需要使用公共收益的，业主委员会、物业服务人应当在物业管理区域的显著位置和信息化系统公示公共收益使用计划书，明确使用项目、费用预算、使用理由等，听取业主和居民委员会、村民委员会意见。
业主委员会、物业服务人应当于每季度结束之日起十五日内，在物业管理区域的显著位置和信息化系统将公共收益账户的收支情况连同开支的发票等会计资料公告十日以上。
任何单位、组织和个人不得伪造、变造、隐匿、故意销毁公共收益的会计资料。
日数余量 · 「十五日内」
-/
def check_d79d5dd38fd4_60 := remaining .day 15
theorem rule_d79d5dd38fd4_60 (used : Nat) :
    (∃ r : Int, check_d79d5dd38fd4_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d79d5dd38fd4_60 .day 14, check_d79d5dd38fd4_60 .day 15, check_d79d5dd38fd4_60 .day 16, check_d79d5dd38fd4_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第六十七条　违反本条例第十三条第一款规定，建设单位或者物业服务人隐匿、篡改、伪造有关文件资料或者阻挠业主大会筹备组正常工作的，由市、区人民政府住房城乡建设主管部门责令改正，并处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_d79d5dd38fd4_67 := inBand 10000000 20000000
theorem rule_d79d5dd38fd4_67 (fen : Nat) :
    check_d79d5dd38fd4_67 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_d79d5dd38fd4_67 9999999, check_d79d5dd38fd4_67 10000000, check_d79d5dd38fd4_67 20000000, check_d79d5dd38fd4_67 20000001) =
    (false, true, true, false) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第六十八条　违反本条例第十四条第二款规定，单位、组织或者个人泄露业主资料或者将业主资料用于与物业管理服务无关的活动的，由市、区人民政府住房城乡建设主管部门责令改正，有违法所得的，没收违法所得，对单位、组织处以一万元以上五万元以下罚款；对个人处以五千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d79d5dd38fd4_68 := inBand 1000000 5000000
theorem rule_d79d5dd38fd4_68 (fen : Nat) :
    check_d79d5dd38fd4_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d79d5dd38fd4_68 999999, check_d79d5dd38fd4_68 1000000, check_d79d5dd38fd4_68 5000000, check_d79d5dd38fd4_68 5000001) =
    (false, true, true, false) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第六十九条　违反本条例第三十三条规定，建设单位未按照要求公告有关资料或者未特别标识有关内容的，由市、区人民政府住房城乡建设主管部门责令改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d79d5dd38fd4_69 := inBand 5000000 10000000
theorem rule_d79d5dd38fd4_69 (fen : Nat) :
    check_d79d5dd38fd4_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d79d5dd38fd4_69 4999999, check_d79d5dd38fd4_69 5000000, check_d79d5dd38fd4_69 10000000, check_d79d5dd38fd4_69 10000001) =
    (false, true, true, false) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第七十条　物业服务人违反本条例第三十九条有关规定的，由市、区人民政府住房城乡建设主管部门按照以下规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）违反第六项规定的，责令改正，退还费用，并处一万元以上五万元以下罚款；
（二）违反第七项规定的，责令改正，并处五万元以上十万元以下罚款；
（三）违反第十二项规定的，责令限期改正，并处五万元以上二十万元以下罚款；
（四）违反第十三项规定的，责令改正，并处一万元以上五万元以下罚款；
（五）违反第十四项规定的，责令改正，并处三万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d79d5dd38fd4_70 := inBand 5000000 10000000
theorem rule_d79d5dd38fd4_70 (fen : Nat) :
    check_d79d5dd38fd4_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d79d5dd38fd4_70 4999999, check_d79d5dd38fd4_70 5000000, check_d79d5dd38fd4_70 10000000, check_d79d5dd38fd4_70 10000001) =
    (false, true, true, false) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第七十二条　违反本条例第五十六条第二款规定，单位、组织或者个人在应急维修过程中骗取、套取住宅专项维修资金的，由市、区人民政府住房城乡建设主管部门责令改正，处骗取、套取住宅专项维修资金金额五倍以上十倍以下罚款；骗取、套取住宅专项维修资金金额不足两万元的，处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_d79d5dd38fd4_72 := inBand 10000000 20000000
theorem rule_d79d5dd38fd4_72 (fen : Nat) :
    check_d79d5dd38fd4_72 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_d79d5dd38fd4_72 9999999, check_d79d5dd38fd4_72 10000000, check_d79d5dd38fd4_72 20000000, check_d79d5dd38fd4_72 20000001) =
    (false, true, true, false) := by decide

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文
第七十三条　违反本条例第五十九条第三款规定，单位、组织或者个人擅自挪用、侵占公共收益的，由市、区人民政府住房城乡建设主管部门责令退还，对单位、组织处二十万元以上五十万元以下罚款；对个人处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_d79d5dd38fd4_73 := inBand 20000000 50000000
theorem rule_d79d5dd38fd4_73 (fen : Nat) :
    check_d79d5dd38fd4_73 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_d79d5dd38fd4_73 19999999, check_d79d5dd38fd4_73 20000000, check_d79d5dd38fd4_73 50000000, check_d79d5dd38fd4_73 50000001) =
    (false, true, true, false) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文
第十三条　饲养犬只的个人应当具有完全民事行为能力，在本市有固定住所。
养犬人应当自取得犬只初次免疫证明之日起十五日内，将个人身份证明或者单位营业信息、饲养犬只的品种和数量、狂犬病免疫证明等信息，通过养犬管理服务系统或者向住所地所在的区人民政府城市管理和综合执法部门或者其指定的犬只备案服务机构备案，并对其真实性负责。
区人民政府城市管理和综合执法部门应当自收齐备案材料之日起十个工作日内出具犬只备案证明和犬牌，根据自愿申请原则为犬只植入电子识别标识。
备案的养犬人为养犬责任人。
日数余量 · 「自取得犬只初次免疫证明之日起十五日内」
-/
def check_f5c7de060190_13 := remaining .day 15
theorem rule_f5c7de060190_13 (used : Nat) :
    (∃ r : Int, check_f5c7de060190_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f5c7de060190_13 .day 14, check_f5c7de060190_13 .day 15, check_f5c7de060190_13 .day 16, check_f5c7de060190_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文
第十六条　有下列情形之一的，养犬人应当在十五日内通过养犬管理服务系统或者向住所地所在的区人民政府城市管理和综合执法部门或者其指定的犬只备案服务机构办理犬只备案注销手续：
（一）已经备案的犬只死亡或者丢失的；
（二）养犬人放弃饲养已经备案的犬只的。
任一情形 · 「有下列情形之一的，养犬人应当在十五日内通过养犬管理服务系统或者向住所地所在的区人民政府城市管理和综合执法部门或者其指定的犬只备案服务机构办理犬只备案注销手续：」
-/
def check_f5c7de060190_16 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f5c7de060190_16 (x1 x2 : Bool) :
    check_f5c7de060190_16 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f5c7de060190_16]
example : (check_f5c7de060190_16 false false, check_f5c7de060190_16 false true, check_f5c7de060190_16 true false) =
    (false, true, true) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文
第三十二条　经依法办理犬只备案的走失犬只，犬只留检场所应当自犬只被接收之日起七个工作日内通知养犬人认领。
养犬人应当自收到通知之日起七日内到犬只留检场所认领。
不能查明养犬人或者养犬人自通知送达之日起七日内未予认领的，按照有关规定处理。
工作日数余量 · 「自犬只被接收之日起七个工作日内」
-/
def check_f5c7de060190_32 := remaining .workday 7
theorem rule_f5c7de060190_32 (used : Nat) :
    (∃ r : Int, check_f5c7de060190_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f5c7de060190_32 .workday 6, check_f5c7de060190_32 .workday 7, check_f5c7de060190_32 .workday 8, check_f5c7de060190_32 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文
第四十六条　违反本条例第十八条第二款规定，遗弃犬只的，由城市管理和综合执法部门责令领回犬只；拒不领回的，由城市管理和综合执法部门将犬只送至犬只留检场所收养，对单位处每只五千元罚款，对个人处每只二千元罚款。
违反本条例第十八条第三款规定，养犬人虐待所饲养犬只的，由城市管理和综合执法部门责令改正，对单位处五千元罚款，对个人处二千元罚款。
违反本条例第十八条第三款规定，虐待非本人所饲养犬只的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f5c7de060190_46 := inBand 50000 200000
theorem rule_f5c7de060190_46 (fen : Nat) :
    check_f5c7de060190_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f5c7de060190_46 49999, check_f5c7de060190_46 50000, check_f5c7de060190_46 200000, check_f5c7de060190_46 200001) =
    (false, true, true, false) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文
第五十二条　违反本条例第三十七条规定，在从事犬只寄养、美容、培训、配种等经营性活动中，犬只噪声干扰他人正常生活的，由公安机关责令改正，对单位处二千元罚款，对个人处二百元罚款。
违反本条例第三十七条规定，在从事犬只寄养、美容、配种、培训等经营性活动中，乱倒垃圾、粪便等废弃物，破坏环境卫生的，由城市管理和综合执法部门责令改正，对单位处五千元以上五万元以下罚款，对个人处五百元罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f5c7de060190_52 := inBand 500000 5000000
theorem rule_f5c7de060190_52 (fen : Nat) :
    check_f5c7de060190_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f5c7de060190_52 499999, check_f5c7de060190_52 500000, check_f5c7de060190_52 5000000, check_f5c7de060190_52 5000001) =
    (false, true, true, false) := by decide

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文
第五十六条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_f5c7de060190_56 := reached 20200501
theorem rule_f5c7de060190_56 (d : Nat) (h : check_f5c7de060190_56 d) (later : Nat) (le : d ≤ later) :
    check_f5c7de060190_56 later := reached_later h le
example : ¬ check_f5c7de060190_56 20200430 ∧ check_f5c7de060190_56 20200501 := by
  unfold check_f5c7de060190_56 reached
  decide

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文
第七十一条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_cb2e96c044b7_71 := reached 20250701
theorem rule_cb2e96c044b7_71 (d : Nat) (h : check_cb2e96c044b7_71 d) (later : Nat) (le : d ≤ later) :
    check_cb2e96c044b7_71 later := reached_later h le
example : ¬ check_cb2e96c044b7_71 20250630 ∧ check_cb2e96c044b7_71 20250701 := by
  unfold check_cb2e96c044b7_71 reached
  decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文
第十三条　立法规划和立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，提请主任会议通过后向社会公布，并在十五日内抄送省人民代表大会常务委员会法制工作机构。
日数余量 · 「十五日内」
-/
def check_2dca31dee04a_13 := remaining .day 15
theorem rule_2dca31dee04a_13 (used : Nat) :
    (∃ r : Int, check_2dca31dee04a_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2dca31dee04a_13 .day 14, check_2dca31dee04a_13 .day 15, check_2dca31dee04a_13 .day 16, check_2dca31dee04a_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文
第五十一条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内将常务委员会发布的公告、法规正式文本及说明报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_2dca31dee04a_51 := remaining .day 15
theorem rule_2dca31dee04a_51 (used : Nat) :
    (∃ r : Int, check_2dca31dee04a_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2dca31dee04a_51 .day 14, check_2dca31dee04a_51 .day 15, check_2dca31dee04a_51 .day 16, check_2dca31dee04a_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文
第五十六条　地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并在公布后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_2dca31dee04a_56 := remaining .day 15
theorem rule_2dca31dee04a_56 (used : Nat) :
    (∃ r : Int, check_2dca31dee04a_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2dca31dee04a_56 .day 14, check_2dca31dee04a_56 .day 15, check_2dca31dee04a_56 .day 16, check_2dca31dee04a_56 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第五十一条　违反本条例第十七条的规定，有以下情形之一的，由市、区建设主管部门责令其停止建设，限期采取改正措施消除对保护规划实施的影响，处以十万元以上二十万元以下罚款；造成严重后果的，处以工程合同价款百分之五以上百分之十以下的罚款：
（一）损坏、拆除预先保护对象的；
（二）在预先保护范围内进行施工的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_998ca2410280_51 := inBand 10000000 20000000
theorem rule_998ca2410280_51 (fen : Nat) :
    check_998ca2410280_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_998ca2410280_51 9999999, check_998ca2410280_51 10000000, check_998ca2410280_51 20000000, check_998ca2410280_51 20000001) =
    (false, true, true, false) := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第五十二条　违反本条例第三十二条第三款规定，未经许可擅自迁移、拆除历史建筑的，由市、区建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处三十万元以上五十万元以下的罚款，对个人并处十五万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def check_998ca2410280_52 := inBand 30000000 50000000
theorem rule_998ca2410280_52 (fen : Nat) :
    check_998ca2410280_52 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_998ca2410280_52 29999999, check_998ca2410280_52 30000000, check_998ca2410280_52 50000000, check_998ca2410280_52 50000001) =
    (false, true, true, false) := by decide

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文
第五十三条　违反本条例第二十三条、第二十四条、第三十一条第二款、第三十三条的规定，未经市、区建设主管部门会同同级自然资源主管部门、文物主管部门批准，有下列行为之一的，由建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）拆除历史建筑以外的建筑物、构筑物或者其他设施的；
（二）对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的；
（三）其他影响传统格局、历史风貌或者历史建筑的。
有关单位或者个人经批准进行上述活动，但是在活动过程中对传统格局、历史风貌或者历史建筑构成破坏性影响的，依照本条第一款规定予以处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_998ca2410280_53 := inBand 5000000 10000000
theorem rule_998ca2410280_53 (fen : Nat) :
    check_998ca2410280_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_998ca2410280_53 4999999, check_998ca2410280_53 5000000, check_998ca2410280_53 10000000, check_998ca2410280_53 10000001) =
    (false, true, true, false) := by decide

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文
第二十一条　市人民政府生态环境主管部门应当将符合下列条件之一的单位列入工业危险废物重点监管单位名录：
（一）环境风险重点管控单位中产生工业危险废物的；
（二）从事工业危险废物收集、贮存、运输、利用、处置的；
（三）三年内发生较大及以上突发工业危险废物污染环境事件的；
（四）工业危险废物年产量在十吨及以上的单位，核定的工业危险废物种类、数量与产生工业危险废物单位申报的危险废物种类、数量明显不符的；
（五）其他依法需要列入重点监管单位名录的。
生态环境主管部门应当每年更新并依法向社会公开工业危险废物重点监管单位名录；并在名录确定之日起十日内，为列入名录的企业提供与监管平台联网所需的建设标准和技术对接标准。
工业危险废物重点监管单位应当采用智能监控设备对工业危险废物产生、收集、贮存、运输、利用、处置等进行全过程监控，与生态环境主管部门的监管平台联网，并保证设备正常运行。
日数余量 · 「十日内」
-/
def check_db5909ecc6ec_21 := remaining .day 10
theorem rule_db5909ecc6ec_21 (used : Nat) :
    (∃ r : Int, check_db5909ecc6ec_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db5909ecc6ec_21 .day 9, check_db5909ecc6ec_21 .day 10, check_db5909ecc6ec_21 .day 11, check_db5909ecc6ec_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文
第二十六条　收集、贮存、运输、利用、处置工业固体废物的单位和其他生产经营者违反本条例第八条第一款规定，未建立工业固体废物管理台账并如实记录、申报的，由生态环境主管部门责令改正；拒不改正的，处五万元以上二十万元以下的罚款。
前款规定涉及危险废物的，由生态环境主管部门责令改正，没收违法所得，并处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下罚款。情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def check_db5909ecc6ec_26 := inBand 20000000 100000000
theorem rule_db5909ecc6ec_26 (fen : Nat) :
    check_db5909ecc6ec_26 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_db5909ecc6ec_26 19999999, check_db5909ecc6ec_26 20000000, check_db5909ecc6ec_26 100000000, check_db5909ecc6ec_26 100000001) =
    (false, true, true, false) := by decide

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文
第二十八条　工业危险废物重点监管单位违反本条例第二十一条第三款规定，有下列情形之一的，由生态环境主管部门责令改正；逾期不改正的，处二万元以上二十万元以下的罚款：
（一）未安装智能监控设备并进行全过程监控的；
（二）未与生态环境主管部门监管平台联网的；
（三）未保证设备正常运行的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_db5909ecc6ec_28 := inBand 2000000 20000000
theorem rule_db5909ecc6ec_28 (fen : Nat) :
    check_db5909ecc6ec_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_db5909ecc6ec_28 1999999, check_db5909ecc6ec_28 2000000, check_db5909ecc6ec_28 20000000, check_db5909ecc6ec_28 20000001) =
    (false, true, true, false) := by decide

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文
第三十四条　公用企事业单位违反本条例第二十一条第二款规定，有下列情形之一的，由市、区人民政府有关部门责令改正，依法追究法律责任：
（一）不向社会公开服务标准、收费标准、办理时限等信息；
（二）强迫市场主体接受不合理的服务条件；
（三）违规向市场主体收取费用；
（四）违法拒绝或者无正当理由中断服务。
任一情形 · 「公用企事业单位违反本条例第二十一条第二款规定，有下列情形之一的，由市、区人民政府有关部门责令改正，依法追究法律责任：」
-/
def check_72e00d8bb50e_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_72e00d8bb50e_34 (x1 x2 x3 x4 : Bool) :
    check_72e00d8bb50e_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_72e00d8bb50e_34, and_assoc]
example : (check_72e00d8bb50e_34 false false false false, check_72e00d8bb50e_34 false false false true, check_72e00d8bb50e_34 true false false false) =
    (false, true, true) := by decide

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文
第三十五条　市、区人民政府和有关部门及其工作人员有下列行为之一的，依法依规追究责任：
（一）违反本条例第二十七条第三款规定，违法扩大不良信息、严重失信名单的认定范围，违法增设监管措施和惩戒措施；
（二）违反本条例第三十一条第一款规定，未受理、办理市场主体诉求或者反馈办理结果；
（三）其他不履行市场主体服务工作职责以及损害市场主体权益的情形。
任一情形 · 「市、区人民政府和有关部门及其工作人员有下列行为之一的，依法依规追究责任：」
-/
def check_72e00d8bb50e_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_72e00d8bb50e_35 (x1 x2 x3 : Bool) :
    check_72e00d8bb50e_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_72e00d8bb50e_35, and_assoc]
example : (check_72e00d8bb50e_35 false false false, check_72e00d8bb50e_35 false false true, check_72e00d8bb50e_35 true false false) =
    (false, true, true) := by decide

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文
第三十六条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_72e00d8bb50e_36 := reached 20220701
theorem rule_72e00d8bb50e_36 (d : Nat) (h : check_72e00d8bb50e_36 d) (later : Nat) (le : d ≤ later) :
    check_72e00d8bb50e_36 later := reached_later h le
example : ¬ check_72e00d8bb50e_36 20220630 ∧ check_72e00d8bb50e_36 20220701 := by
  unfold check_72e00d8bb50e_36 reached
  decide

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文
第十九条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_f4ce1ba99966_19 := reached 20230501
theorem rule_f4ce1ba99966_19 (d : Nat) (h : check_f4ce1ba99966_19 d) (later : Nat) (le : d ≤ later) :
    check_f4ce1ba99966_19 later := reached_later h le
example : ¬ check_f4ce1ba99966_19 20230430 ∧ check_f4ce1ba99966_19 20230501 := by
  unfold check_f4ce1ba99966_19 reached
  decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文
第三十条　违反本条例下列规定，由负有扬尘污染防治监督管理职责的部门根据职责分工，给予处罚：
（一）违反本条例第十三条第三项至第十项、第十四条、第十五条、第十六条、第十七条、第十八条规定，未采取扬尘污染防治措施的，责令有关单位改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治；
（二）违反本条例第二十二条规定，未采取扬尘污染防治措施进行道路绿化作业的，责令作业单位改正，处一万元以上五万元以下罚款；
（三）违反本条例第二十三条第一款规定，未采取扬尘污染防治措施的，责令建设单位改正，处五万元以上十万元以下罚款；
（四）违反本条例第二十八条第一款规定，施工单位未执行扬尘污染防治应急措施的，处二万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c1a3000fc9b2_30 := inBand 1000000 5000000
theorem rule_c1a3000fc9b2_30 (fen : Nat) :
    check_c1a3000fc9b2_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c1a3000fc9b2_30 999999, check_c1a3000fc9b2_30 1000000, check_c1a3000fc9b2_30 5000000, check_c1a3000fc9b2_30 5000001) =
    (false, true, true, false) := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文
第三十一条　违反本条例第十九条规定，有关经营管理者未按要求采取扬尘污染防治措施的，由负有扬尘污染防治监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c1a3000fc9b2_31 := inBand 2000000 10000000
theorem rule_c1a3000fc9b2_31 (fen : Nat) :
    check_c1a3000fc9b2_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c1a3000fc9b2_31 1999999, check_c1a3000fc9b2_31 2000000, check_c1a3000fc9b2_31 10000000, check_c1a3000fc9b2_31 10000001) =
    (false, true, true, false) := by decide

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文
第三十三条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠生态环境主管部门和其他负有扬尘污染防治监督管理职责部门的监督检查，或者在接受监督检查时弄虚作假或者拒不提供必要资料的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门按照职责分工责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_c1a3000fc9b2_33 := inBand 5000000 20000000
theorem rule_c1a3000fc9b2_33 (fen : Nat) :
    check_c1a3000fc9b2_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_c1a3000fc9b2_33 4999999, check_c1a3000fc9b2_33 5000000, check_c1a3000fc9b2_33 20000000, check_c1a3000fc9b2_33 20000001) =
    (false, true, true, false) := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文
第十四条　批发市场内禁止开展下列行为：
（一）在营业时间内进行电焊、气焊、气割、砂轮切割和油漆等具有火灾危险性的施工、维修作业；
（二）违反消防技术标准和管理规定生产、储存、经营易燃易爆危险品；
（三）超负荷用电、违规拉线接电；
（四）使用明火煮食、照明或者取暖；
（五）擅自变更建筑使用功能、改变防火防烟分区；
（六）使用不合格的消防产品、国家明令淘汰的消防产品以及防火性能不符合消防安全要求的建筑构件、建筑材料、装修装饰材料；
（七）违反消防技术标准使用易燃、可燃材料制作广告牌、装修装饰物等；
（八）将生产、储存、经营场所与居住场所设置在不符合国家工程建设消防技术标准的同一建筑物内；
（九）设置办公场所时，未设置符合消防技术标准的防火分隔；
（十）在电动自行车专用集中充电场所以外的区域给电动自行车、电动摩托车充电。
禁止行为 · 「批发市场内禁止开展下列行为：」
-/
def check_19ca93178b8b_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_19ca93178b8b_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_19ca93178b8b_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_19ca93178b8b_14, and_assoc]
example : (check_19ca93178b8b_14 false false false false false false false false false false, check_19ca93178b8b_14 false false false false false false false false false true, check_19ca93178b8b_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文
第二十一条　违反本规定第六条第五项，消防安全责任人未制定并执行动火作业管理制度的，由消防救援机构责令改正，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_19ca93178b8b_21 := inBand 200000 2000000
theorem rule_19ca93178b8b_21 (fen : Nat) :
    check_19ca93178b8b_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_19ca93178b8b_21 199999, check_19ca93178b8b_21 200000, check_19ca93178b8b_21 2000000, check_19ca93178b8b_21 2000001) =
    (false, true, true, false) := by decide

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文
第二十二条　有下列行为之一的，由消防救援机构依照《中华人民共和国消防法》的有关规定处罚：
（一）违反本规定第十一条，经消防救援机构通知后不及时采取措施消除火灾隐患；
（二）违反本规定第十四条第八项，将生产、储存、经营场所与居住场所设置在不符合国家工程建设消防技术标准的同一建筑物内；
（三）违反本规定第十五条，实施妨碍消防安全管理的行为；
（四）违反本规定第十七条，违规动火作业。
任一情形 · 「有下列行为之一的，由消防救援机构依照《中华人民共和国消防法》的有关规定处罚：」
-/
def check_19ca93178b8b_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_19ca93178b8b_22 (x1 x2 x3 x4 : Bool) :
    check_19ca93178b8b_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_19ca93178b8b_22, and_assoc]
example : (check_19ca93178b8b_22 false false false false, check_19ca93178b8b_22 false false false true, check_19ca93178b8b_22 true false false false) =
    (false, true, true) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文
第十六条　排水设施建设竣工后，建设单位应当依法组织竣工验收，并通知所在区排水主管部门参加。竣工验收合格的，方可交付使用，并自竣工验收合格之日起十五日内，将竣工验收报告及相关资料报所在区排水主管部门备案。
排水主管部门对房屋建筑工程的排水设施进行验收所出具的专项意见应当纳入工程质量监督报告。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_a285240b510d_16 := remaining .day 15
theorem rule_a285240b510d_16 (used : Nat) :
    (∃ r : Int, check_a285240b510d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a285240b510d_16 .day 14, check_a285240b510d_16 .day 15, check_a285240b510d_16 .day 16, check_a285240b510d_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文
第十七条　排水设施验收合格应当符合下列条件：
（一）符合相关标准或者技术规范；
（二）按照相关部门批准的文件和图纸施工；
（三）排水管道按照雨水与污水分流建设；
（四）符合排水防涝的规定；
（五）排水设施完好、畅通；
（六）污水管道已经接入市政污水管网或者自建污水处理设施。
全部条件 · 「排水设施验收合格应当符合下列条件：」
-/
def check_a285240b510d_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_a285240b510d_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a285240b510d_17 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_a285240b510d_17, and_assoc]
example : (check_a285240b510d_17 true true true true true true, check_a285240b510d_17 true true true true true false, check_a285240b510d_17 false true true true true true) =
    (true, false, false) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文
第三十五条　违反本条例第十二条第三款规定，在实行雨水、污水分流排放的区域，建设单位、施工单位将雨水管网、污水管网相互混接的，由排水主管部门责令改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十二条第四款、第十八条规定，排水单位和个人将污水排入雨水管网，或者未按照国家有关规定将污水排入排水设施而直接排放的，由排水主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第十二条第六款规定，建设单位未在新建住宅的阳台（露台）设置污水管道，或者污水管道未接入市政污水管网的，由住房和城乡建设主管部门责令限期改正，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a285240b510d_35 := inBand 5000000 10000000
theorem rule_a285240b510d_35 (fen : Nat) :
    check_a285240b510d_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a285240b510d_35 4999999, check_a285240b510d_35 5000000, check_a285240b510d_35 10000000, check_a285240b510d_35 10000001) =
    (false, true, true, false) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文
第三十六条　违反本条例第十九条规定，排水单位或者个人未取得污水排入排水管网许可证，向排水设施排放污水的，由排水主管部门责令停止违法行为，限期采取治理措施，补办污水排入排水管网许可证，可以处五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第十九条规定，排水单位或者个人不按照污水排入排水管网许可证的要求排放污水的，由排水主管部门责令停止违法行为，限期改正，可以处五万元以下罚款；造成严重后果的，吊销污水排入排水管网许可证，并处五万元以上五十万元以下罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_a285240b510d_36 := inBand 5000000 50000000
theorem rule_a285240b510d_36 (fen : Nat) :
    check_a285240b510d_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a285240b510d_36 4999999, check_a285240b510d_36 5000000, check_a285240b510d_36 50000000, check_a285240b510d_36 50000001) =
    (false, true, true, false) := by decide

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文
第三十八条　违反本条例第三十三条规定，从事危及排水设施安全的活动的，由排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处二十万元以上三十万元以下罚款，对个人处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def check_a285240b510d_38 := inBand 20000000 30000000
theorem rule_a285240b510d_38 (fen : Nat) :
    check_a285240b510d_38 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (check_a285240b510d_38 19999999, check_a285240b510d_38 20000000, check_a285240b510d_38 30000000, check_a285240b510d_38 30000001) =
    (false, true, true, false) := by decide

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文
第四十二条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_8449a2a20fc1_42 := reached 20220301
theorem rule_8449a2a20fc1_42 (d : Nat) (h : check_8449a2a20fc1_42 d) (later : Nat) (le : d ≤ later) :
    check_8449a2a20fc1_42 later := reached_later h le
example : ¬ check_8449a2a20fc1_42 20220228 ∧ check_8449a2a20fc1_42 20220301 := by
  unfold check_8449a2a20fc1_42 reached
  decide

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文
第五十一条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_ad368ed28607_51 := reached 20260501
theorem rule_ad368ed28607_51 (d : Nat) (h : check_ad368ed28607_51 d) (later : Nat) (le : d ≤ later) :
    check_ad368ed28607_51 later := reached_later h le
example : ¬ check_ad368ed28607_51 20260430 ∧ check_ad368ed28607_51 20260501 := by
  unfold check_ad368ed28607_51 reached
  decide

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文
第二十一条　禁止下列污染河涌的行为：
（一）向河涌排放油类、酸液、碱液或者剧毒废液；
（二）向河涌排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
（三）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向河涌排放、倾倒或者直接埋入地下；
（四）向河涌排放、倾倒工业废渣、垃圾和其他废弃物；
（五）在河涌清洗装贮过油类或者有毒污染物的车辆和容器；
（六）在河涌最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物；
（七）通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式向河涌排放水污染物；
（八）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列污染河涌的行为：」
-/
def check_a0cb29cc9591_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a0cb29cc9591_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a0cb29cc9591_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a0cb29cc9591_21, and_assoc]
example : (check_a0cb29cc9591_21 false false false false false false false false, check_a0cb29cc9591_21 false false false false false false false true, check_a0cb29cc9591_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文
第三十四条　生态环境主管部门或者其他依照本条例规定履行职责的部门违反本条例，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可或者办理批准文件；
（二）发现违法行为或者接到对违法行为的举报后不予查处；
（三）擅自填埋或者覆盖河涌；
（四）其他未依照相关规定履行职责的情形。
任一情形 · 「生态环境主管部门或者其他依照本条例规定履行职责的部门违反本条例，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a0cb29cc9591_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a0cb29cc9591_34 (x1 x2 x3 x4 : Bool) :
    check_a0cb29cc9591_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a0cb29cc9591_34, and_assoc]
example : (check_a0cb29cc9591_34 false false false false, check_a0cb29cc9591_34 false false false true, check_a0cb29cc9591_34 true false false false) =
    (false, true, true) := by decide

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文
第三十七条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_a0cb29cc9591_37 := reached 20220101
theorem rule_a0cb29cc9591_37 (d : Nat) (h : check_a0cb29cc9591_37 d) (later : Nat) (le : d ≤ later) :
    check_a0cb29cc9591_37 later := reached_later h le
example : ¬ check_a0cb29cc9591_37 20211231 ∧ check_a0cb29cc9591_37 20220101 := by
  unfold check_a0cb29cc9591_37 reached
  decide

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文
第二十一条　具有下列情形之一的，交通运输主管部门应当纳入道路货物运输不诚信记录，并定期对外公布：
（一）每年度内违法超限超载运输三次以上的货物运输车辆驾驶人或者货物运输车辆；
（二）因超限超载造成重大生产安全事故以上且负主要责任以上的道路货物运输经营者；
（三）因超限超载运输被公安机关依法吊销驾驶证的货物运输车辆驾驶人；
（四）拒不履行违法超限超载行政处罚决定的单位或个人；
（五）其他应当纳入不诚信记录的道路货物运输经营者、从业人员、货物运输车辆及其驾驶人。
任一情形 · 「具有下列情形之一的，交通运输主管部门应当纳入道路货物运输不诚信记录，并定期对外公布：」
-/
def check_55ea5c3b1fac_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_55ea5c3b1fac_21 (x1 x2 x3 x4 x5 : Bool) :
    check_55ea5c3b1fac_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_55ea5c3b1fac_21, and_assoc]
example : (check_55ea5c3b1fac_21 false false false false false, check_55ea5c3b1fac_21 false false false false true, check_55ea5c3b1fac_21 true false false false false) =
    (false, true, true) := by decide

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文
第二十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_8bd2d2edc5cc_22 := reached 20260501
theorem rule_8bd2d2edc5cc_22 (d : Nat) (h : check_8bd2d2edc5cc_22 d) (later : Nat) (le : d ≤ later) :
    check_8bd2d2edc5cc_22 later := reached_later h le
example : ¬ check_8bd2d2edc5cc_22 20260430 ∧ check_8bd2d2edc5cc_22 20260501 := by
  unfold check_8bd2d2edc5cc_22 reached
  decide

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文
第二十四条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_2c8d2bc94a76_24 := reached 20240601
theorem rule_2c8d2bc94a76_24 (d : Nat) (h : check_2c8d2bc94a76_24 d) (later : Nat) (le : d ≤ later) :
    check_2c8d2bc94a76_24 later := reached_later h le
example : ¬ check_2c8d2bc94a76_24 20240531 ∧ check_2c8d2bc94a76_24 20240601 := by
  unfold check_2c8d2bc94a76_24 reached
  decide

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文
第十四条　窨井盖安全管理责任人巡查发现窨井盖安全隐患或者接到相关通知后，应当在二小时内到达现场、设置警示标志、采取防护措施，并按照下列规定进行处置，在处置完成后恢复原状：
（一）窨井盖出现缺失、破损、移位、无防坠落装置等安全隐患的，窨井盖安全管理责任人应当立即更换安装窨井盖、加装防坠落装置，有施工养护要求且需保通的，应当进行钢板覆盖保通；不能立即处置的，应当先行设置警示标志、采取防护措施，并在六小时内修补恢复；因极端天气或者其他特殊情况，维修更换时间可以延长至特殊情况结束后六小时。
（二）窨井盖出现承载能力不满足要求、沉陷、凸起、盖座差超标、井盖异响、井周路面破损等其他安全隐患的，需要进行维修加固的，应当在三个工作日内处置完成。
（三）窨井盖因基础沉降、塌陷等原因需要采取工程措施的，应当在二十个工作日内处置完成。
窨井盖安全管理责任人按照前款规定对窨井盖安全隐患问题处置完成后，应当报区行业主管部门验收，并将处置结果上传至城市运行管理服务平台。
工作日数余量 · 「三个工作日内」
-/
def check_180ad57e456b_14 := remaining .workday 3
theorem rule_180ad57e456b_14 (used : Nat) :
    (∃ r : Int, check_180ad57e456b_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_180ad57e456b_14 .workday 2, check_180ad57e456b_14 .workday 3, check_180ad57e456b_14 .workday 4, check_180ad57e456b_14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文
第十九条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_180ad57e456b_19 := reached 20250701
theorem rule_180ad57e456b_19 (d : Nat) (h : check_180ad57e456b_19 d) (later : Nat) (le : d ≤ later) :
    check_180ad57e456b_19 later := reached_later h le
example : ¬ check_180ad57e456b_19 20250630 ∧ check_180ad57e456b_19 20250701 := by
  unfold check_180ad57e456b_19 reached
  decide

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文
第二十七条　安全责任人违反本条例第八条第一款规定，未通过书面方式告知房屋使用安全事项的，由住房城乡建设部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e9b4d559a1b3_27 := inBand 100000 500000
theorem rule_e9b4d559a1b3_27 (fen : Nat) :
    check_e9b4d559a1b3_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e9b4d559a1b3_27 99999, check_e9b4d559a1b3_27 100000, check_e9b4d559a1b3_27 500000, check_e9b4d559a1b3_27 500001) =
    (false, true, true, false) := by decide

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文
第二十八条　安全责任人违反本条例第十二条第一款、第二款规定的，由住房城乡建设部门责令限期改正；逾期不改正的，对个人处五千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_e9b4d559a1b3_28 := inBand 500000 1000000
theorem rule_e9b4d559a1b3_28 (fen : Nat) :
    check_e9b4d559a1b3_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e9b4d559a1b3_28 499999, check_e9b4d559a1b3_28 500000, check_e9b4d559a1b3_28 1000000, check_e9b4d559a1b3_28 1000001) =
    (false, true, true, false) := by decide

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文
第二十九条　房屋安全鉴定机构违反本条例第十五条规定，出具虚假的鉴定数据或者鉴定报告的，由住房城乡建设部门责令改正，没收违法所得，并处五万元以上十万元以下罚款；造成危害后果的，处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
对受到前款规定处罚的房屋安全鉴定机构及其负有直接责任的鉴定人员，住房城乡建设部门应当将其纳入严重失信主体名单，通过限制从事房屋安全鉴定活动等方式实施协同监管或者联合惩戒。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_e9b4d559a1b3_29 := inBand 5000000 10000000
theorem rule_e9b4d559a1b3_29 (fen : Nat) :
    check_e9b4d559a1b3_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_e9b4d559a1b3_29 4999999, check_e9b4d559a1b3_29 5000000, check_e9b4d559a1b3_29 10000000, check_e9b4d559a1b3_29 10000001) =
    (false, true, true, false) := by decide

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文
第三十一条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_e9b4d559a1b3_31 := reached 20251001
theorem rule_e9b4d559a1b3_31 (d : Nat) (h : check_e9b4d559a1b3_31 d) (later : Nat) (le : d ≤ later) :
    check_e9b4d559a1b3_31 later := reached_later h le
example : ¬ check_e9b4d559a1b3_31 20250930 ∧ check_e9b4d559a1b3_31 20251001 := by
  unfold check_e9b4d559a1b3_31 reached
  decide

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文
第十条　本条例第八条第一款、第二款规定的居所报送人，除以小时、天数为租期的出租房屋的居所报送人外，应当在非本市户籍人口入住后二十四小时内登记其基本情况，并分别在非本市户籍人口入住和搬离之日起三个工作日内报送其居住信息。
以小时、天数为租期的出租房屋，居所报送人应当分别在非本市户籍人口入住和搬离时，即时报送其居住信息。
工作日数余量 · 「三个工作日内」
-/
def check_3f45855cd70b_10 := remaining .workday 3
theorem rule_3f45855cd70b_10 (used : Nat) :
    (∃ r : Int, check_3f45855cd70b_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_3f45855cd70b_10 .workday 2, check_3f45855cd70b_10 .workday 3, check_3f45855cd70b_10 .workday 4, check_3f45855cd70b_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文
第十二条　居所报送人可以通过公安机关、服务管理机构提供的信息化自助申报平台报送非本市户籍人口居住信息，也可以到非本市户籍人口居住地镇、街道或者村（居）民委员会行政服务窗口办理。
受理机构的工作人员应当在受理之日起五个工作日内核实非本市户籍人口居住信息。
工作日数余量 · 「五个工作日内」
-/
def check_3f45855cd70b_12 := remaining .workday 5
theorem rule_3f45855cd70b_12 (used : Nat) :
    (∃ r : Int, check_3f45855cd70b_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3f45855cd70b_12 .workday 4, check_3f45855cd70b_12 .workday 5, check_3f45855cd70b_12 .workday 6, check_3f45855cd70b_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文
第三十条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_3f45855cd70b_30 := reached 20210801
theorem rule_3f45855cd70b_30 (d : Nat) (h : check_3f45855cd70b_30 d) (later : Nat) (le : d ≤ later) :
    check_3f45855cd70b_30 later := reached_later h le
example : ¬ check_3f45855cd70b_30 20210731 ∧ check_3f45855cd70b_30 20210801 := by
  unfold check_3f45855cd70b_30 reached
  decide

end LocalLaw.Supplement
