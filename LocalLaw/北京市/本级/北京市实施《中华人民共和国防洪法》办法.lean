import Std

/- 《北京市实施《中华人民共和国防洪法》办法》
国家库镜像公布日 2019-07-26，施行日 2019-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防洪法》办法»

/- 原文 · 第四十五条
第四十五条　违反本办法第十九条规定，在水库、闸坝管理和保护范围内以及河道、湖泊保护范围内，进行爆破、打井、采石、取土等危害防洪工程设施安全的活动的，由水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处1万元以上5万元以下罚款。
-/

/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 999999, amount45 1 1000000, amount45 1 5000000, amount45 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防洪法》办法»
