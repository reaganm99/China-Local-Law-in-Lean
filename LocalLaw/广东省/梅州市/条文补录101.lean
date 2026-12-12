import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文
第三十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_91a94061c1d1_36 := moreThanHalf
theorem rule_91a94061c1d1_36 (total yes : Nat) :
    check_91a94061c1d1_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_91a94061c1d1_36 6 3, check_91a94061c1d1_36 6 4, check_91a94061c1d1_36 5 3, check_91a94061c1d1_36 5 6, check_91a94061c1d1_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文
第五十八条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_91a94061c1d1_58 := moreThanHalf
theorem rule_91a94061c1d1_58 (total yes : Nat) :
    check_91a94061c1d1_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_91a94061c1d1_58 6 3, check_91a94061c1d1_58 6 4, check_91a94061c1d1_58 5 3, check_91a94061c1d1_58 5 6, check_91a94061c1d1_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文
第七十条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_91a94061c1d1_70 := moreThanHalf
theorem rule_91a94061c1d1_70 (total yes : Nat) :
    check_91a94061c1d1_70 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_91a94061c1d1_70 6 3, check_91a94061c1d1_70 6 4, check_91a94061c1d1_70 5 3, check_91a94061c1d1_70 5 6, check_91a94061c1d1_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文
第四十条　违反本条例第十六条第四款规定，擅自设置、移动、涂改或者损毁客家围龙屋保护标识的，由县级人民政府文物主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_45641bf89798_40 := ceilingMet 20000
theorem rule_45641bf89798_40 (actual : Nat) : check_45641bf89798_40 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_45641bf89798_40 19999, check_45641bf89798_40 20000, check_45641bf89798_40 20001) = (true, true, false) := by decide

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文
第十四条　中标人应当在取得河道采砂许可证及依法办理交通运输、海事、航道等部门的有关手续后方可作业。
河道采砂许可证的有效期限不得超过一年。河道采砂许可证有效期届满或者累计采砂量达到许可开采量的，采砂人应当立即停止采砂，发证机关应当注销其河道采砂许可证。
数量上限 · 「不得超过一年」
-/
def check_bb723ed03acb_14 := ceilingMet 1
theorem rule_bb723ed03acb_14 (actual : Nat) : check_bb723ed03acb_14 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_bb723ed03acb_14 0, check_bb723ed03acb_14 1, check_bb723ed03acb_14 2) = (true, true, false) := by decide

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文
第十一条　已公布为文物保护单位、珍贵文物和已确定公布为历史建筑、已批准公布为烈士纪念设施的红色资源应当列入保护名录，由市人民政府确定并向社会公布。
除第一款外的红色资源，需列入保护名录的，按下列程序进行申报认定：
（一）所在地的县级人民政府文化主管部门会同本级退役军人事务主管部门和党史研究机构经调查研究后拟定保护名录建议名单；
（二）征求红色资源所有权人、使用人、实际管理人以及其他利害关系人和社会公众的意见，并向社会公示，公示时间不少于三十日；
（三）公示期满后，无异议或者异议不成立的，由县级人民政府文化主管部门向本级人民政府提出申报建议，县级人民政府审核同意后报市人民政府，由市人民政府文化主管部门组织专家咨询委员会专家进行论证；
（四）论证通过后，由市人民政府批准确定保护名录并向社会公布。
红色资源保护名录经市人民政府批准后，县级人民政府文化主管部门应当及时告知红色资源所有权人、使用人、实际管理人以及其他利害关系人。
数量下限 · 「不少于三十日」
-/
def check_dc5c40e35aa3_11 := floorMet 30
theorem rule_dc5c40e35aa3_11 (actual : Nat) : check_dc5c40e35aa3_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dc5c40e35aa3_11 29, check_dc5c40e35aa3_11 30, check_dc5c40e35aa3_11 31) = (false, true, true) := by decide

end LocalLaw.Supplement
