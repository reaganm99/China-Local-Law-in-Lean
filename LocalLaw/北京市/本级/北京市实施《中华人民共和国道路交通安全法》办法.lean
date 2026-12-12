import Std

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
国家库镜像公布日 2018-09-28，施行日 2018-09-28
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国道路交通安全法》办法»

/- 原文 · 第一百零八条
第一百零八条　违反本办法第七十六条规定，未履行道路交通安全防范责任制度的，公安机关交通管理部门可以约谈负责人，责令限期改正；逾期不改正的，禁止其机动车上道路行驶，可并处1万元以上5万元以下罚款。
-/

/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount108 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset108 (fen : Nat) :
    (amount108 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount108, decide_eq_true_eq] <;> omega

example : (amount108 1 999999, amount108 1 1000000, amount108 1 5000000, amount108 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国道路交通安全法》办法»
