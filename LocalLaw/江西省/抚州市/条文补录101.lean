import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第三十一条　地下管线综合管廊周边区域应当划定管廊安全保护区并设置相关标志。管廊安全保护区范围的外边线距管廊本体结构两侧外边线应当不少于三米，具体范围由城市管理部门拟定，报本级人民政府批准。
在管廊安全保护区范围开展施工活动的，建设单位应当征求地下管线综合管廊运营单位意见。
数量下限 · 「不少于三米」
-/
def check_d8dcdb765c55_31 := floorMet 3
theorem rule_d8dcdb765c55_31 (actual : Nat) : check_d8dcdb765c55_31 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_d8dcdb765c55_31 2, check_d8dcdb765c55_31 3, check_d8dcdb765c55_31 4) = (false, true, true) := by decide

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文
第三十八条　地下管线权属单位违反本条例规定，未及时修复破损管线、更换老化管线或者补充缺失管线的，由城市管理部门责令限期改正，可以处二万元以下的罚款；构成未采取措施消除事故隐患的，依照《中华人民共和国安全生产法》的规定处罚。
罚款上限 · 「二万元以下的罚款」
-/
def check_d8dcdb765c55_38 := ceilingMet 2000000
theorem rule_d8dcdb765c55_38 (actual : Nat) : check_d8dcdb765c55_38 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_d8dcdb765c55_38 1999999, check_d8dcdb765c55_38 2000000, check_d8dcdb765c55_38 2000001) = (true, true, false) := by decide

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文
第二十一条　违反本条例第八条规定，生产或者销售拼装、非法改装、非法加装的电动自行车的，由市场监督管理部门依照《中华人民共和国产品质量法》等有关法律、法规规定处理。提供拼装、非法改装、非法加装电动自行车服务的，由市场监督管理部门责令改正，没有违法收入或者违法收入不足一千元的，处一千元罚款；违法收入一千元以上的，处违法收入一倍以上三倍以下罚款。
违反本条例第八条规定，驾驶拼装的电动自行车上道路行驶的，由公安机关交通管理部门收缴车辆，处二百元罚款；驾驶非法改装、非法加装的电动自行车上道路行驶的，责令恢复原状，处五十元罚款。当事人拒绝恢复原状的，公安机关交通管理部门依法代为恢复原状，代为恢复费用由当事人承担。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_3508e9d211d4_21 := scaledBand 1 3
theorem rule_3508e9d211d4_21 (base paid : Nat) :
    check_3508e9d211d4_21 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_3508e9d211d4_21 101 100, check_3508e9d211d4_21 101 101, check_3508e9d211d4_21 101 303, check_3508e9d211d4_21 101 304, check_3508e9d211d4_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第二十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_69034bfeb53f_25 := moreThanHalf
theorem rule_69034bfeb53f_25 (total yes : Nat) :
    check_69034bfeb53f_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_69034bfeb53f_25 6 3, check_69034bfeb53f_25 6 4, check_69034bfeb53f_25 5 3, check_69034bfeb53f_25 5 6, check_69034bfeb53f_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第三十六条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在抚州人大网站等媒体上向社会公布，征求意见，但是依法不宜公开的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
经一次常务委员会会议审议即交付表决的法规案，不适用前款的规定。
数量下限 · 「不少于三十日」
-/
def check_69034bfeb53f_36 := floorMet 30
theorem rule_69034bfeb53f_36 (actual : Nat) : check_69034bfeb53f_36 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_69034bfeb53f_36 29, check_69034bfeb53f_36 30, check_69034bfeb53f_36 31) = (false, true, true) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第三十八条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果报告和法规草案表决稿，再由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决；法制委员会、有关的专门委员会或者常务委员会工作机构、常务委员会组成人员五人以上联名，可以向主任会议提出单独表决的建议。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会工作机构进一步审议、审查。
过半数 · 「过半数」
-/
def check_69034bfeb53f_38 := moreThanHalf
theorem rule_69034bfeb53f_38 (total yes : Nat) :
    check_69034bfeb53f_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_69034bfeb53f_38 6 3, check_69034bfeb53f_38 6 4, check_69034bfeb53f_38 5 3, check_69034bfeb53f_38 5 6, check_69034bfeb53f_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第四十条　经常务委员会会议一次审议即可以交付表决的法规案，在全体会议上听取提案人的说明，印发或者听取有关专门委员会或者常务委员会工作机构的意见后，由分组会议进行审议。法制委员会根据常务委员会的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_69034bfeb53f_40 := moreThanHalf
theorem rule_69034bfeb53f_40 (total yes : Nat) :
    check_69034bfeb53f_40 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_69034bfeb53f_40 6 3, check_69034bfeb53f_40 6 4, check_69034bfeb53f_40 5 3, check_69034bfeb53f_40 5 6, check_69034bfeb53f_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文
第四十六条　列入常务委员会会议议程的法规解释案，由常务委员会法制工作机构在全体会议上作法规解释说明，由分组会议对法规解释草案进行审议。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出法规解释草案表决稿，再由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_69034bfeb53f_46 := moreThanHalf
theorem rule_69034bfeb53f_46 (total yes : Nat) :
    check_69034bfeb53f_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_69034bfeb53f_46 6 3, check_69034bfeb53f_46 6 4, check_69034bfeb53f_46 5 3, check_69034bfeb53f_46 5 6, check_69034bfeb53f_46 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
