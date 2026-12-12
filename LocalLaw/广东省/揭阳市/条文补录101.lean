import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第十九条　业主大会会议可以采取线下或者线上书面征求意见、集体讨论等形式召开，并可以采用书面或者电子投票等方式记名投票。
采用电子投票方式的，应当核实投票人的业主身份。鼓励在市人民政府住房城乡建设主管部门建立的物业管理信息平台进行。
任何单位和个人不得伪造或者指使他人伪造选票、表决票、业主签名或者委托书。业主委员会应当妥善保管选票、表决票和委托书，保管期限不少于五年。
数量下限 · 「不少于五年」
-/
def check_a0526a89e243_19 := floorMet 5
theorem rule_a0526a89e243_19 (actual : Nat) : check_a0526a89e243_19 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a0526a89e243_19 4, check_a0526a89e243_19 5, check_a0526a89e243_19 6) = (false, true, true) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第三十三条　乡镇人民政府（街道办事处）应当将物业管理委员会成员的基本情况，在物业管理区域的显著位置公示，公示期不少于十五日。
公示期间业主有异议的，应当以书面形式实名向所在地的乡镇人民政府（街道办事处）提出。公示期满无异议或者异议不成立的，物业管理委员会成立。
数量下限 · 「不少于十五日」
-/
def check_a0526a89e243_33 := floorMet 15
theorem rule_a0526a89e243_33 (actual : Nat) : check_a0526a89e243_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a0526a89e243_33 14, check_a0526a89e243_33 15, check_a0526a89e243_33 16) = (false, true, true) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第四十七条　物业服务人应当在物业管理区域的显著位置公布下列信息：
（一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）电梯、消防、监控安防、电力等专业设施设备日常维修保养单位的名称、资质、联系方式和应急处置措施等；
（四）由物业服务人经营、管理的物业共用部位、共用设施设备的经营与收益情况；
（五）物业服务收费情况；
（六）住宅专项维修资金的筹集、使用情况；
（七）共用场地、共用设施设备产生水电费的分摊情况；
（八）物业服务合同履行情况；
（九）其他依照法律、法规规定和物业服务合同、管理规约约定应当公布的信息。
前款第一项至第三项信息应当长期公示并及时更新；第四项至第八项信息应当每年至少公示一次，公示时间不得少于六十日。
数量下限 · 「不得少于六十日」
-/
def check_a0526a89e243_47 := floorMet 60
theorem rule_a0526a89e243_47 (actual : Nat) : check_a0526a89e243_47 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_a0526a89e243_47 59, check_a0526a89e243_47 60, check_a0526a89e243_47 61) = (false, true, true) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第二十八条　公安机关交通管理部门、城市管理和综合执法部门应当根据停车场专项规划和本条例的规定，统筹考虑城市功能布局和交通运行状况，在优先保障步行、非机动车、公共交通以及保障机动车通行的基础上，编制道路临时停车泊位施划方案。道路临时停车泊位施划方案应当向社会公示，公示期不得少于三十日。
编制道路临时停车泊位施划方案，应当符合下列要求：
（一）不影响道路交通有序、安全、畅通；
（二）符合区域道路停车总量控制和城市停车泊位总量控制要求；
（三）与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应；
（四）区分不同时段、不同用途的停车需求；
（五）符合停车泊位设置相关技术规范和要求。
数量下限 · 「不得少于三十日」
-/
def check_218ae6f58736_28 := floorMet 30
theorem rule_218ae6f58736_28 (actual : Nat) : check_218ae6f58736_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_218ae6f58736_28 29, check_218ae6f58736_28 30, check_218ae6f58736_28 31) = (false, true, true) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文
第三十六条　地方性法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7c8889f3aa24_36 := moreThanHalf
theorem rule_7c8889f3aa24_36 (total yes : Nat) :
    check_7c8889f3aa24_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7c8889f3aa24_36 6 3, check_7c8889f3aa24_36 6 4, check_7c8889f3aa24_36 5 3, check_7c8889f3aa24_36 5 6, check_7c8889f3aa24_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文
第六十一条　地方性法规草案修改稿经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请市人民代表大会常务委员会全体会议表决，由市人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_7c8889f3aa24_61 := moreThanHalf
theorem rule_7c8889f3aa24_61 (total yes : Nat) :
    check_7c8889f3aa24_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7c8889f3aa24_61 6 3, check_7c8889f3aa24_61 6 4, check_7c8889f3aa24_61 5 3, check_7c8889f3aa24_61 5 6, check_7c8889f3aa24_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文
第十一条　红色资源的认定，应当按照下列程序进行：
（一）根据红色资源普查实际情况，由县级人民政府文化和旅游主管部门会同同级有关部门以及党史研究机构，征求有关所有权人、使用人或者实际管理人，以及其他利害关系人的意见后，提出申报名单，经本级人民政府同意后报市人民政府文化和旅游主管部门；
（二）市人民政府文化和旅游主管部门会同同级有关部门以及党史研究机构，组织专家咨询委员会相关领域专家进行论证，提出评审意见，拟订红色资源初步建议名单；建议名单应当向社会公示，征求公众意见，公示时间不得少于三十日；
（三）市人民政府文化和旅游主管部门会同同级有关部门以及党史研究机构，根据专家评审意见和公示结果，向市人民政府提出红色资源建议名单，由市人民政府予以核定。
数量下限 · 「不得少于三十日」
-/
def check_07b05795941d_11 := floorMet 30
theorem rule_07b05795941d_11 (actual : Nat) : check_07b05795941d_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_07b05795941d_11 29, check_07b05795941d_11 30, check_07b05795941d_11 31) = (false, true, true) := by decide

end LocalLaw.Supplement
