import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文
第三十六条　违反本条例规定，假冒宗教教职人员进行宗教活动或者骗取钱财等违法活动的，由五台山管委会责令停止活动；有违法所得、非法财物的，没收违法所得和非法财物，并处一万元以下的罚款；有违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_0862ef7bf1b2_36 := ceilingMet 1000000
theorem rule_0862ef7bf1b2_36 (actual : Nat) : check_0862ef7bf1b2_36 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_0862ef7bf1b2_36 999999, check_0862ef7bf1b2_36 1000000, check_0862ef7bf1b2_36 1000001) = (true, true, false) := by decide

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文
第八条　常务委员会会议有常务委员会全体组成人员过半数出席，始得举行。遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_8c9aadab148a_8 := moreThanHalf
theorem rule_8c9aadab148a_8 (total yes : Nat) :
    check_8c9aadab148a_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8c9aadab148a_8 6 3, check_8c9aadab148a_8 6 4, check_8c9aadab148a_8 5 3, check_8c9aadab148a_8 5 6, check_8c9aadab148a_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文
第五十四条　表决议案由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布，也可以由主持人委托工作人员当场宣布。
过半数 · 「过半数」
-/
def check_8c9aadab148a_54 := moreThanHalf
theorem rule_8c9aadab148a_54 (total yes : Nat) :
    check_8c9aadab148a_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8c9aadab148a_54 6 3, check_8c9aadab148a_54 6 4, check_8c9aadab148a_54 5 3, check_8c9aadab148a_54 5 6, check_8c9aadab148a_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文
第八条　代表大会会议有三分之二以上的代表出席，始得举行。
代表应当出席代表大会会议。代表因健康等特殊原因不能出席会议的，会前应当书面向常务委员会请假；会议期间应当书面向代表团请假，并由代表团书面报大会秘书处批准。
大会秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
比例下限 · 「三分之二以上」
-/
def check_7984eee300de_8 := fractionMin 2 3
theorem rule_7984eee300de_8 (total part : Nat) :
    check_7984eee300de_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_7984eee300de_8 3 1, check_7984eee300de_8 3 2, check_7984eee300de_8 3 3, check_7984eee300de_8 0 0, check_7984eee300de_8 3 4) =
    (false, true, true, false, false) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文
第十五条　主席团的主要职责是：
（一）主持代表大会会议；
（二）领导代表大会各委员会的工作；
（三）向会议提出议案和决议、决定草案；
（四）组织审议列入会议议程的议案和有关报告；
（五）依法确定由会议选举的省人民代表大会代表、市级国家机关领导人员和组成人员的正式候选人名单；
（六）提出会议选举办法草案，组织选举和宪法宣誓；
（七）决定议案、罢免案、质询案的审议程序和处理意见；
（八）发布公告；
（九）其他应当由主席团处理的事项。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_7984eee300de_15 := moreThanHalf
theorem rule_7984eee300de_15 (total yes : Nat) :
    check_7984eee300de_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7984eee300de_15 6 3, check_7984eee300de_15 6 4, check_7984eee300de_15 5 3, check_7984eee300de_15 5 6, check_7984eee300de_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文
第十六条　主席团会议有三分之二以上主席团成员出席，始得举行。
主席团第一次会议由常务委员会主任或者本次会议的秘书长召集并主持，推选常务主席若干人，推选若干主席团成员分别担任每次全体会议的执行主席，并决定下列事项：
（一）会议日程；
（二）副秘书长的人选；
（三）代表提出议案的截止时间；
（四）需要由主席团第一次会议决定的其他事项。
比例下限 · 「三分之二以上」
-/
def check_7984eee300de_16 := fractionMin 2 3
theorem rule_7984eee300de_16 (total part : Nat) :
    check_7984eee300de_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_7984eee300de_16 3 1, check_7984eee300de_16 3 2, check_7984eee300de_16 3 3, check_7984eee300de_16 0 0, check_7984eee300de_16 3 4) =
    (false, true, true, false, false) := by decide

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文
第四十三条　代表大会选举省人民代表大会代表和换届选举市级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_7984eee300de_43 := floorMet 2
theorem rule_7984eee300de_43 (actual : Nat) : check_7984eee300de_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7984eee300de_43 1, check_7984eee300de_43 2, check_7984eee300de_43 3) = (false, true, true) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文
第三十条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出表决稿。表决稿由主席团提请全体会议表决。表决采用无记名方式，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d7404f1a78c8_30 := moreThanHalf
theorem rule_d7404f1a78c8_30 (total yes : Nat) :
    check_d7404f1a78c8_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7404f1a78c8_30 6 3, check_d7404f1a78c8_30 6 4, check_d7404f1a78c8_30 5 3, check_d7404f1a78c8_30 5 6, check_d7404f1a78c8_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文
第五十五条　常务委员会全体会议对法规草案进行表决时，有修正案的，先表决修正案。修正案应当在表决前宣读。
经主任会议决定，常务委员会全体会议可以对法规草案中有重大争议的条款先行表决。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d7404f1a78c8_55 := moreThanHalf
theorem rule_d7404f1a78c8_55 (total yes : Nat) :
    check_d7404f1a78c8_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7404f1a78c8_55 6 3, check_d7404f1a78c8_55 6 4, check_d7404f1a78c8_55 5 3, check_d7404f1a78c8_55 5 6, check_d7404f1a78c8_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文
第七十条　法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出表决稿。
表决稿以常务委员会全体组成人员的过半数通过，由常务委员会发布公告，予以公布，并报省人民代表大会常务委员会备案，法规解释同法规具有同等法律效力。
过半数 · 「过半数」
-/
def check_d7404f1a78c8_70 := moreThanHalf
theorem rule_d7404f1a78c8_70 (total yes : Nat) :
    check_d7404f1a78c8_70 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d7404f1a78c8_70 6 3, check_d7404f1a78c8_70 6 4, check_d7404f1a78c8_70 5 3, check_d7404f1a78c8_70 5 6, check_d7404f1a78c8_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文
第二十八条　家政服务机构指派或者介绍未按照规定参加体检或者体检不合格的家政服务人员从事家政服务的，由政府商务主管部门责令改正，拒不改正的，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_bbe16b5affee_28 := ceilingMet 100000
theorem rule_bbe16b5affee_28 (actual : Nat) : check_bbe16b5affee_28 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_bbe16b5affee_28 99999, check_bbe16b5affee_28 100000, check_bbe16b5affee_28 100001) = (true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第八条　编制户外广告设施设置专项规划、户外广告设施和招牌设置导则应当采取论证会、座谈会、听证会等形式，广泛听取人大代表、政协委员、各有关部门、广告业行业协会、专家和相关不同利益群体的意见，并向社会公众公开征求意见；征求意见的时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_67704c2485db_8 := floorMet 30
theorem rule_67704c2485db_8 (actual : Nat) : check_67704c2485db_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_67704c2485db_8 29, check_67704c2485db_8 30, check_67704c2485db_8 31) = (false, true, true) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第二十三条　申请设置户外广告设施许可前，应当依法取得公共载体或者非公共载体的使用权。
设置公益广告的，应当与载体产权人、产权管理单位或者使用单位依法签订合同，取得公共载体或者非公共载体使用权。
设置商业广告的，其公共载体使用权应当通过招标、拍卖方式取得；非公共载体使用权应当与载体产权人依法签订合同取得。
商业广告公共载体使用权的招标、拍卖活动，按照管理权限由相关部门会同各级城市管理主管部门依法组织实施；公共载体使用权的出让期限最长不得超过五年，届满后应当依法重新组织招标、拍卖；招标、拍卖所得收入按照有关法律、法规规定上缴政府财政。
数量上限 · 「最长不得超过五年」
-/
def check_67704c2485db_23 := ceilingMet 5
theorem rule_67704c2485db_23 (actual : Nat) : check_67704c2485db_23 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_67704c2485db_23 4, check_67704c2485db_23 5, check_67704c2485db_23 6) = (true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第二十四条　大型公益活动或者商业展销活动需要临时设置户外广告设施的，应当在活动举办日的五个工作日前向城市管理主管部门提交举办活动的申请。临时户外广告设施许可期限应当与批准的活动期限相一致，最长不超过三十日。设置人应当在设置期满后，将临时户外广告设施拆除。
数量上限 · 「不超过三十日」
-/
def check_67704c2485db_24 := ceilingMet 30
theorem rule_67704c2485db_24 (actual : Nat) : check_67704c2485db_24 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_67704c2485db_24 29, check_67704c2485db_24 30, check_67704c2485db_24 31) = (true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第二十九条　建筑物名称或者顶部招牌设置应当采用镂空单独字体形式，应当符合下列规定：
（一）楼层高度低于等于7米的，招牌标识字体最大边长不超过1.2米，楼层高度处于7-19米之间的，招牌标识字体最大边长不超过1.5米，楼层高度大于等于19米的，招牌标识字体最大边长不超过2米；
（二）须与周边建筑物、构筑物及其附属设施和相邻招牌协调。
数量上限 · 「不超过2米」
-/
def check_67704c2485db_29 := ceilingMet 2
theorem rule_67704c2485db_29 (actual : Nat) : check_67704c2485db_29 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_67704c2485db_29 1, check_67704c2485db_29 2, check_67704c2485db_29 3) = (true, true, false) := by decide

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文
第三十八条　违反本条例规定，有下列行为之一的，由城市管理主管部门责令其限期拆除；逾期未拆除的，由城市管理主管部门会同城市规划行政主管部门依法强制拆除，并可对公民处以五百元以下罚款、对法人和其他组织处以一千元以下罚款：
（一）未经许可擅自设置户外广告设施或者户外广告设施设置许可有效期届满后未按照规定拆除的；
（二）未经许可擅自设置临时户外广告设施或者临时户外广告设施设置期届满后未按照规定拆除的；
（三）单位迁徙或者歇业，未拆除原设置招牌的。
罚款上限 · 「五百元以下罚款」
-/
def check_67704c2485db_38 := ceilingMet 50000
theorem rule_67704c2485db_38 (actual : Nat) : check_67704c2485db_38 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_67704c2485db_38 49999, check_67704c2485db_38 50000, check_67704c2485db_38 50001) = (true, true, false) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第二十八条　电动车驾驶人应当遵守下列规定：
（一）驾驶电动车应当年满十六周岁；
（二）遵守交通信号、标志、标线，服从公安机关交通管理人员指挥；
（三）遵守通行区域、通行时间的管理规定；
（四）在规定位置悬挂号牌并保持清晰、完整；
（五）电动车驾驶人及乘坐人员按照规定佩戴安全头盔；
（六）电动车应当在非机动车道行驶，在机非混合道路上，应当靠右行驶；
（七）法律、法规规定的其他通行规定。
年满周岁 · 「年满十六周岁」
-/
def check_b9a31a5a3abc_28 := floorMet 16
theorem rule_b9a31a5a3abc_28 (actual : Nat) : check_b9a31a5a3abc_28 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_b9a31a5a3abc_28 15, check_b9a31a5a3abc_28 16, check_b9a31a5a3abc_28 17) = (false, true, true) := by decide

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文
第三十一条　电动车载人载物应当遵守下列规定：
（一）年满十六周岁的未成年人驾驶电动车不得载人；
（二）成年人可以在驾驶人座位后部的固定座椅内载一名十二周岁以下的儿童；
（三）电动车载物应当符合核定的承载质量，严禁超载，载物的长、宽、高不得违反法律、法规规定，不得遗撒、飘散载运物。
年满周岁 · 「年满十六周岁」
-/
def check_b9a31a5a3abc_31 := floorMet 16
theorem rule_b9a31a5a3abc_31 (actual : Nat) : check_b9a31a5a3abc_31 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_b9a31a5a3abc_31 15, check_b9a31a5a3abc_31 16, check_b9a31a5a3abc_31 17) = (false, true, true) := by decide

end LocalLaw.Supplement
