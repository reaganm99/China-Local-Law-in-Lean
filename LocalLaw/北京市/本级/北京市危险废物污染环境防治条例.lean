import Std

/- 《北京市危险废物污染环境防治条例》
国家库镜像公布日 2020-06-05，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市危险废物污染环境防治条例»

/- 原文 · 第三十六条
第三十六条　违反本条例第十三条第一款第（一）项规定的，由区生态环境主管部门责令改正或者限制生产、停产整治，处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
违反本条例第十三条第一款第（二）项、第（四）项规定的，由区生态环境主管部门责令改正，处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
违反本条例第十三条第一款第（三）项、第（五）项规定的，由区生态环境主管部门责令限期改正，处五万元以上二十万元以下罚款。
违反本条例第十三条第二款规定的，由区生态环境主管部门责令限期移交危险废物管理台账；逾期不移交的，对单位负责人处二万元以上十万元以下罚款。
-/

/-- 1 号「二十万元以上一百万元以下罚款」、2 号「二十万元以上一百万元以下罚款」、3 号「五万元以上二十万元以下罚款」、4 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 4 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount36 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount36 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount36 4 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 19999999, amount36 1 20000000, amount36 1 100000000, amount36 1 100000001) =
    (false, true, true, false) := by decide
example : (amount36 2 19999999, amount36 2 20000000, amount36 2 100000000, amount36 2 100000001) =
    (false, true, true, false) := by decide
example : (amount36 3 4999999, amount36 3 5000000, amount36 3 20000000, amount36 3 20000001) =
    (false, true, true, false) := by decide
example : (amount36 4 1999999, amount36 4 2000000, amount36 4 10000000, amount36 4 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十八条
第三十八条　违反本条例第十七条第一款规定，未及时收集、接收危险废物，或者无故拒收危险废物的，由区生态环境主管部门责令限期改正，处二万元以上十万元以下罚款。
-/

/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 1999999, amount38 1 2000000, amount38 1 10000000, amount38 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十条
第四十条　违反本条例第二十一条第（一）项规定的，由区生态环境主管部门责令改正，处所需处置费用三倍以上五倍以下罚款，所需处置费用不足二十万元的，按二十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
违反本条例第二十一条第（二）项、第（三）项、第（六）项规定的，由区生态环境主管部门责令改正，处二十万元以上一百万元以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
违反本条例第二十一条第（四）项规定的，由区生态环境主管部门责令停止违法行为，限期改正，没收违法所得，并处二十万元以上一百万元以下罚款。
违反本条例第二十一条第（五）项规定的，由区生态环境主管部门责令改正，处五万元以上二十万元以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
-/

/-- 1 号「二十万元以上一百万元以下罚款」、2 号「二十万元以上一百万元以下罚款」、3 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount40 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount40 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 19999999, amount40 1 20000000, amount40 1 100000000, amount40 1 100000001) =
    (false, true, true, false) := by decide
example : (amount40 2 19999999, amount40 2 20000000, amount40 2 100000000, amount40 2 100000001) =
    (false, true, true, false) := by decide
example : (amount40 3 4999999, amount40 3 5000000, amount40 3 20000000, amount40 3 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十二条
第四十二条　违反本条例第二十五条第二款规定的，由区生态环境主管部门责令限期改正，处二万元以上十万元以下罚款。
-/

/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount42 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset42 (fen : Nat) :
    (amount42 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount42, decide_eq_true_eq] <;> omega

example : (amount42 1 1999999, amount42 1 2000000, amount42 1 10000000, amount42 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市危险废物污染环境防治条例»
