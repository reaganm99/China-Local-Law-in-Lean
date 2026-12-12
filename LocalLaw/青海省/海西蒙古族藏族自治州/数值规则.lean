import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文
第五十六条　自治州人民代表大会及其常务委员会通过的自治条例、单行条例、地方性法规及其修改、废止决定和解释，应当在通过之后的三十日内，将自治条例、单行条例、地方性法规及其修改、废止决定和解释文本及说明报省人民代表大会常务委员会批准。
期限余量 · 「三十日内」
-/
def left_ff808181907350630190e9b38cd61fcf := remaining .day 30
theorem rule_ff808181907350630190e9b38cd61fcf (used : Nat) :
    (∃ r : Int, left_ff808181907350630190e9b38cd61fcf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181907350630190e9b38cd61fcf .day 29, left_ff808181907350630190e9b38cd61fcf .day 30, left_ff808181907350630190e9b38cd61fcf .day 31, left_ff808181907350630190e9b38cd61fcf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文
第三十条　违反本条例规定，经批准的取水单位和个人擅自拆除、损坏取水计量设施的，由州、市（县）人民政府水行政主管部门责令停止违法行为、限期恢复原状，按照日最大取水能力计算的取水量和水资源费征收标准征收水资源费，处一万元以上三万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016b97a1bd9a27d7 := inBand 1000000 3000000
theorem rule_2c90e5ba6a291d8f016b97a1bd9a27d7 (fen : Nat) :
    fine_2c90e5ba6a291d8f016b97a1bd9a27d7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016b97a1bd9a27d7 999999, fine_2c90e5ba6a291d8f016b97a1bd9a27d7 1000000, fine_2c90e5ba6a291d8f016b97a1bd9a27d7 3000000, fine_2c90e5ba6a291d8f016b97a1bd9a27d7 3000001) =
    (false, true, true, false) := by decide

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文
第四十五条　游客擅自进入未开发、未开放区域的，由具有监管职责的部门责令停止违法行为，拒不停止违法行为的，由具有监管职责的部门给予警告，并处以五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff8081818a1cb709018a831f6c3b7456 := inBand 5000 50000
theorem rule_ff8081818a1cb709018a831f6c3b7456 (fen : Nat) :
    fine_ff8081818a1cb709018a831f6c3b7456 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081818a1cb709018a831f6c3b7456 4999, fine_ff8081818a1cb709018a831f6c3b7456 5000, fine_ff8081818a1cb709018a831f6c3b7456 50000, fine_ff8081818a1cb709018a831f6c3b7456 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
