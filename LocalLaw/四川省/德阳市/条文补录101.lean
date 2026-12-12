import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文
第三十二条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_bf0f55f0c6b3_32 := moreThanHalf
theorem rule_bf0f55f0c6b3_32 (total yes : Nat) :
    check_bf0f55f0c6b3_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bf0f55f0c6b3_32 6 3, check_bf0f55f0c6b3_32 6 4, check_bf0f55f0c6b3_32 5 3, check_bf0f55f0c6b3_32 5 6, check_bf0f55f0c6b3_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文
第五十一条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_bf0f55f0c6b3_51 := moreThanHalf
theorem rule_bf0f55f0c6b3_51 (total yes : Nat) :
    check_bf0f55f0c6b3_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_bf0f55f0c6b3_51 6 3, check_bf0f55f0c6b3_51 6 4, check_bf0f55f0c6b3_51 5 3, check_bf0f55f0c6b3_51 5 6, check_bf0f55f0c6b3_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第十四条　业主大会会议可以采用现场讨论、依托电子信息技术或者书面征求意见等形式召开。
表决事项在提交业主共同决定前，应当将拟表决时间、表决方式、表决内容等在物业服务区域显著位置和通过互联网方式公示，公示期不得少于十五日，同时应当告知街道办事处（乡镇人民政府）。
表决可以采取现场或者电子投票、书面表决或者其他具有真实性和可追溯性的方式逐项进行。鼓励和支持业主采用由住房城乡建设主管部门依法建设并免费提供的电子投票表决系统，进行业主共同决定事项决策。
表决结果应当按照规定在物业服务区域显著位置和通过互联网向全体业主公示。
业主大会通过的管理规约、业主大会议事规则和其他决议、决定，对全体业主具有约束力。
数量下限 · 「不得少于十五日」
-/
def check_aaa98b92eee5_14 := floorMet 15
theorem rule_aaa98b92eee5_14 (actual : Nat) : check_aaa98b92eee5_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_aaa98b92eee5_14 14, check_aaa98b92eee5_14 15, check_aaa98b92eee5_14 16) = (false, true, true) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第十八条　物业管理委员会组成人员由七人以上单数组成，一般由业主代表以及街道办事处（乡镇人民政府）、居（村）民委员会等派员组成。其中业主代表不少于二分之一，由街道办事处（乡镇人民政府）根据业主自荐或者推荐确定，物业管理委员会主任由街道办事处（乡镇人民政府）或者居（村）民委员会代表担任。物业管理委员会成员名单应当在物业服务区域内显著位置公示。
物业管理委员会任期一般不超过二年。在临时管理期间应当依照法律法规规定履行组织业主共同决定物业管理事项、推进选举业主委员会等职责，自业主委员会选举产生之日起停止履行职责并办理移交手续。期满仍未成立业主大会、选举产生业主委员会的，由街道办事处（乡镇人民政府）重新组建物业管理委员会。
物业管理委员会可以持街道办事处（乡镇人民政府）出具的成立文件，申请刻制物业管理委员会印章、开立银行账户。
数量上限 · 「不超过二年」
-/
def check_aaa98b92eee5_18 := ceilingMet 2
theorem rule_aaa98b92eee5_18 (actual : Nat) : check_aaa98b92eee5_18 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_aaa98b92eee5_18 1, check_aaa98b92eee5_18 2, check_aaa98b92eee5_18 3) = (true, true, false) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第二十四条　业主、物业使用人和物业服务人应当维护物业服务区域绿化景观。任何单位或者个人不得损坏树竹花草和绿化设施，禁止破坏绿地范围内的地形地貌、水体和植被。
因业主居住通风、采光等正常生活的需要修剪共有绿地上的绿化植物的，业主组织、物业服务人应当制定修剪方案，书面告知街道办事处（乡镇人民政府），征求城市园林绿化管理维护部门指导意见。修剪方案应当进行公示，公示期不少于五个工作日。修剪方案应当符合城市园林绿化技术规范。
物业服务区域内树木的砍伐、移植和古树名木的养护，应当按照法律法规的有关规定进行。
数量下限 · 「不少于五个工作日」
-/
def check_aaa98b92eee5_24 := floorMet 5
theorem rule_aaa98b92eee5_24 (actual : Nat) : check_aaa98b92eee5_24 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_aaa98b92eee5_24 4, check_aaa98b92eee5_24 5, check_aaa98b92eee5_24 6) = (false, true, true) := by decide

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文
第九条　绵竹年画保护目录评审工作应当遵循公开公正、科学合理的原则，按照下列程序进行：
（一）公民、法人和其他组织可以向县（市、区）人民政府文化主管部门提出列入绵竹年画保护目录的申请或者建议；
（二）县（市、区）人民政府应当组织对公民、法人和其他组织提出的申请或者建议以及调查发现的本辖区绵竹年画资源进行初审，并向市人民政府文化主管部门提出列入保护目录的推荐意见；
（三）德阳市人民政府文化主管部门应当组织专家评审委员会进行评审，评审结果通过媒体进行公示，征求社会公众意见，公示时间不少于二十日；
（四）德阳市人民政府文化主管部门拟定绵竹年画保护目录，报德阳市人民政府批准后公布。
数量下限 · 「不少于二十日」
-/
def check_2ce8be850ce8_9 := floorMet 20
theorem rule_2ce8be850ce8_9 (actual : Nat) : check_2ce8be850ce8_9 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_2ce8be850ce8_9 19, check_2ce8be850ce8_9 20, check_2ce8be850ce8_9 21) = (false, true, true) := by decide

end LocalLaw.Supplement
