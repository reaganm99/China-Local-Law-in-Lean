import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文
第二十五条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d40e41838301_25 := moreThanHalf
theorem rule_d40e41838301_25 (total yes : Nat) :
    check_d40e41838301_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d40e41838301_25 6 3, check_d40e41838301_25 6 4, check_d40e41838301_25 5 3, check_d40e41838301_25 5 6, check_d40e41838301_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文
第四十四条　地方性法规草案表决稿和修改地方性法规决定草案，由常务委员会主任会议决定提请常务委员会全体会议表决。
地方性法规草案表决稿和修改地方性法规决定草案交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款或者常务委员会组成人员五人以上联名提出的修正案提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决情况，可以决定将地方性法规草案表决稿和修改地方性法规决定草案交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
常务委员会会议表决地方性法规草案表决稿和修改、废止地方性法规决定草案，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_d40e41838301_44 := moreThanHalf
theorem rule_d40e41838301_44 (total yes : Nat) :
    check_d40e41838301_44 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d40e41838301_44 6 3, check_d40e41838301_44 6 4, check_d40e41838301_44 5 3, check_d40e41838301_44 5 6, check_d40e41838301_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文
第五十四条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报自治区人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_d40e41838301_54 := moreThanHalf
theorem rule_d40e41838301_54 (total yes : Nat) :
    check_d40e41838301_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d40e41838301_54 6 3, check_d40e41838301_54 6 4, check_d40e41838301_54 5 3, check_d40e41838301_54 5 6, check_d40e41838301_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第十一条　未经市、旗县区人民政府同意，城市公共交通企业不得终止运营服务；因破产、解散终止运营服务的，应当提前三十日向市、旗县区人民政府交通运输主管部门报告，市、旗县区人民政府交通运输主管部门应当及时采取指定临时运营服务企业、调配运营车辆等措施，确保运营服务不中断；需要重新确定承担城市公共交通运营服务企业的，市、旗县区人民政府或者其交通运输主管部门应当按照规定及时确定。
提前量 · 「提前三十日」
-/
def check_b15b544c0e05_11 := leadDifference 30
theorem rule_b15b544c0e05_11 (actual : Nat) : check_b15b544c0e05_11 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_b15b544c0e05_11 29, check_b15b544c0e05_11 30, check_b15b544c0e05_11 31) = (-1, 0, 1) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第二十九条　在经营期限内，出租汽车经营者不得擅自暂停、终止经营。需要暂停或者终止经营的，应当提前三十日向原许可机关提出申请，依法办理相关手续，并向社会公告。
提前量 · 「提前三十日」
-/
def check_b15b544c0e05_29 := leadDifference 30
theorem rule_b15b544c0e05_29 (actual : Nat) : check_b15b544c0e05_29 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_b15b544c0e05_29 29, check_b15b544c0e05_29 30, check_b15b544c0e05_29 31) = (-1, 0, 1) := by decide

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文
第二十九条　违反本条例第十四条规定，擅自操作水利工程设备造成损失的，由旗县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，赔偿损失，处5万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_846b11b91c01_29 := ceilingMet 5000000
theorem rule_846b11b91c01_29 (actual : Nat) : check_846b11b91c01_29 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_846b11b91c01_29 4999999, check_846b11b91c01_29 5000000, check_846b11b91c01_29 5000001) = (true, true, false) := by decide

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文
第三十一条　违反本条例第二十五条规定，侵占、毁坏、擅自移动和使用测流量水、水文水质监测、信息化等设施的，由旗县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施，处5万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_846b11b91c01_31 := ceilingMet 5000000
theorem rule_846b11b91c01_31 (actual : Nat) : check_846b11b91c01_31 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_846b11b91c01_31 4999999, check_846b11b91c01_31 5000000, check_846b11b91c01_31 5000001) = (true, true, false) := by decide

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文
第十四条　违反本条例第十条规定的行为，损坏文物尚不严重的，由市、旗县区公安机关或者文物主管部门给予警告，可以处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_fdd9be111385_14 := ceilingMet 20000
theorem rule_fdd9be111385_14 (actual : Nat) : check_fdd9be111385_14 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_fdd9be111385_14 19999, check_fdd9be111385_14 20000, check_fdd9be111385_14 20001) = (true, true, false) := by decide

end LocalLaw.Supplement
