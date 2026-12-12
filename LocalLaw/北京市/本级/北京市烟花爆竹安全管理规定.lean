import Std

/- 《北京市烟花爆竹安全管理规定》
国家库镜像公布日 2017-12-01，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市烟花爆竹安全管理规定»

/- 原文 · 第二十一条
第二十一条　违反本规定，有下列情形之一的，由公安部门责令改正，收缴其烟花爆竹，对单位处1000元以上5000元以下罚款，对个人处100元以上200元以下罚款；情节严重的，对单位处5000元以上3万元以下罚款，对个人处200元以上500元以下罚款：
（一）违反第十二条第二款规定，携带、燃放的烟花爆竹不符合本市公布的规格和品种的；
（二）违反第十三条第一款规定，在禁止燃放烟花爆竹的地点燃放的；
（三）违反第十四条第一款、第二款规定，在禁止燃放烟花爆竹的区域燃放的；
（四）违反第十四条第三款规定，在限制燃放烟花爆竹的区域内不按照规定燃放时间燃放的；
（五）违反第十五条规定，在空气重污染橙色或者红色预警期间燃放的；
（六）违反第十九条第一款规定，燃放、存放烟花爆竹的。
-/

/-- 1 号「1000元以上5000元以下罚款」、2 号「100元以上200元以下罚款」、3 号「5000元以上3万元以下罚款」、4 号「200元以上500元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount21 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (100 * 100 ≤ fen ∧ fen ≤ 200 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 4 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset21 (fen : Nat) :
    (amount21 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount21 2 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000) ∧
    (amount21 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) ∧
    (amount21 4 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount21, decide_eq_true_eq] <;> omega

example : (amount21 1 99999, amount21 1 100000, amount21 1 500000, amount21 1 500001) =
    (false, true, true, false) := by decide
example : (amount21 2 9999, amount21 2 10000, amount21 2 20000, amount21 2 20001) =
    (false, true, true, false) := by decide
example : (amount21 3 499999, amount21 3 500000, amount21 3 3000000, amount21 3 3000001) =
    (false, true, true, false) := by decide
example : (amount21 4 19999, amount21 4 20000, amount21 4 50000, amount21 4 50001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十二条
第二十二条　违反第十七条第二款规定，烟花爆竹销售单位和临时销售网点采购、销售的烟花爆竹不符合本市规定的品种和规格的，由工商行政管理部门没收违法收入，收缴烟花爆竹，并可以处1万元以上10万元以下罚款；由有关行政主管部门吊销销售许可证。
-/

/-- 1 号「1万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount22 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset22 (fen : Nat) :
    (amount22 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount22, decide_eq_true_eq] <;> omega

example : (amount22 1 999999, amount22 1 1000000, amount22 1 10000000, amount22 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市烟花爆竹安全管理规定»
