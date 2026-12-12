import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文
第四十七条　列入市人民代表大会会议议程的地方性法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ff11cf0aafc1_47 := moreThanHalf
theorem rule_ff11cf0aafc1_47 (total yes : Nat) :
    check_ff11cf0aafc1_47 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff11cf0aafc1_47 6 3, check_ff11cf0aafc1_47 6 4, check_ff11cf0aafc1_47 5 3, check_ff11cf0aafc1_47 5 6, check_ff11cf0aafc1_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文
第四十八条　列入市人民代表大会常务委员会会议议程的地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ff11cf0aafc1_48 := moreThanHalf
theorem rule_ff11cf0aafc1_48 (total yes : Nat) :
    check_ff11cf0aafc1_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff11cf0aafc1_48 6 3, check_ff11cf0aafc1_48 6 4, check_ff11cf0aafc1_48 5 3, check_ff11cf0aafc1_48 5 6, check_ff11cf0aafc1_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文
第五十八条　地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_ff11cf0aafc1_58 := moreThanHalf
theorem rule_ff11cf0aafc1_58 (total yes : Nat) :
    check_ff11cf0aafc1_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ff11cf0aafc1_58 6 3, check_ff11cf0aafc1_58 6 4, check_ff11cf0aafc1_58 5 3, check_ff11cf0aafc1_58 5 6, check_ff11cf0aafc1_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文
第八条　海绵城市专项规划应当纳入国土空间规划，按照有关程序审批、备案、修改、实施。
海绵城市专项规划由住房和城乡建设部门会同自然资源、水务、生态环境等部门编制。
编制专项规划应当广泛听取相关部门、专家和社会公众的意见，并向社会公告，公告时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_3391d8373615_8 := floorMet 30
theorem rule_3391d8373615_8 (actual : Nat) : check_3391d8373615_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3391d8373615_8 29, check_3391d8373615_8 30, check_3391d8373615_8 31) = (false, true, true) := by decide

end LocalLaw.Supplement
