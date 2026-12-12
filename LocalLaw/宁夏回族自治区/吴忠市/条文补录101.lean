import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文
第十七条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，向主席团提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_de56739a2c3a_17 := moreThanHalf
theorem rule_de56739a2c3a_17 (total yes : Nat) :
    check_de56739a2c3a_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de56739a2c3a_17 6 3, check_de56739a2c3a_17 6 4, check_de56739a2c3a_17 5 3, check_de56739a2c3a_17 5 6, check_de56739a2c3a_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文
第二十四条　常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于对法规草案的审议结果报告，由分组会议审议。
法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议决定，提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_de56739a2c3a_24 := moreThanHalf
theorem rule_de56739a2c3a_24 (total yes : Nat) :
    check_de56739a2c3a_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_de56739a2c3a_24 6 3, check_de56739a2c3a_24 6 4, check_de56739a2c3a_24 5 3, check_de56739a2c3a_24 5 6, check_de56739a2c3a_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第四十条　违反本条例第十二条规定，未按照有关建设项目规划条件和审批的规划建设方案建设停车场的，由市、县（市、区）人民政府自然资源部门会同具有规划执法职能的部门责令限期补建，按照每停车泊位处建设造价的一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_566527715ce2_40 := scaledBand 1 2
theorem rule_566527715ce2_40 (base paid : Nat) :
    check_566527715ce2_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_566527715ce2_40 101 100, check_566527715ce2_40 101 101, check_566527715ce2_40 101 202, check_566527715ce2_40 101 203, check_566527715ce2_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文
第四十三条　违反本条例第三十四条第三项规定，没有经营资格违规收取停车费用的，由市、县（市、区）人民政府市场监督管理部门责令停止违法行为，没收违法所得，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_566527715ce2_43 := ceilingMet 1000000
theorem rule_566527715ce2_43 (actual : Nat) : check_566527715ce2_43 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_566527715ce2_43 999999, check_566527715ce2_43 1000000, check_566527715ce2_43 1000001) = (true, true, false) := by decide

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文
第四十条　违反本条例第十二条第四项规定，损坏、涂污公共场所设施、设备的，责令停止违法行为，可以处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_04fb399c6b68_40 := ceilingMet 50000
theorem rule_04fb399c6b68_40 (actual : Nat) : check_04fb399c6b68_40 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_04fb399c6b68_40 49999, check_04fb399c6b68_40 50000, check_04fb399c6b68_40 50001) = (true, true, false) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第二十条　编制村庄规划应当征求村民意见，进行实地勘查。
村庄规划草案在村域内公告，公告时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_d03d68c0bed9_20 := floorMet 30
theorem rule_d03d68c0bed9_20 (actual : Nat) : check_d03d68c0bed9_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d03d68c0bed9_20 29, check_d03d68c0bed9_20 30, check_d03d68c0bed9_20 31) = (false, true, true) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文
第四十七条　乡镇人民政府应当在核发乡村建设规划许可证、定位放线、验线以及竣工等阶段进行现场核查，对违反村庄规划和建筑施工安全规范的，予以纠正并依法处理。
现场核查应当制作核查笔录并由核查人员签名。现场核查人员不得少于二人。
数量下限 · 「不得少于二人」
-/
def check_d03d68c0bed9_47 := floorMet 2
theorem rule_d03d68c0bed9_47 (actual : Nat) : check_d03d68c0bed9_47 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d03d68c0bed9_47 1, check_d03d68c0bed9_47 2, check_d03d68c0bed9_47 3) = (false, true, true) := by decide

end LocalLaw.Supplement
