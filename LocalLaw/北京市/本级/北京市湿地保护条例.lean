import Std

/- 《北京市湿地保护条例》
国家库镜像公布日 2019-07-26，施行日 2019-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市湿地保护条例»

/- 原文 · 第三十九条
第三十九条　违反本条例第二十条第二款规定，损毁、涂改、擅自移动湿地保护标志的，由湿地保护管理部门责令限期改正，可以处500元以上5000元以下罚款。
-/

/-- 1 号「500元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 49999, amount39 1 50000, amount39 1 500000, amount39 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十三条
第四十三条　违反本条例第三十一条第一项规定的，由湿地保护管理部门责令改正或者恢复原状，处500元以上5000元以下罚款。
违反本条例第三十一条第二项至第七项规定的，由湿地保护管理部门责令改正或者恢复原状，处5000元以上5万元以下罚款；造成严重后果的，处5万元以上50万元以下罚款。
-/

/-- 1 号「500元以上5000元以下罚款」、2 号「5000元以上5万元以下罚款」、3 号「5万元以上50万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount43 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset43 (fen : Nat) :
    (amount43 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount43 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount43 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount43, decide_eq_true_eq] <;> omega

example : (amount43 1 49999, amount43 1 50000, amount43 1 500000, amount43 1 500001) =
    (false, true, true, false) := by decide
example : (amount43 2 499999, amount43 2 500000, amount43 2 5000000, amount43 2 5000001) =
    (false, true, true, false) := by decide
example : (amount43 3 4999999, amount43 3 5000000, amount43 3 50000000, amount43 3 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市湿地保护条例»
