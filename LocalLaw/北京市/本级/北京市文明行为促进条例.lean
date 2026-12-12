import Std

/- 《北京市文明行为促进条例》
国家库镜像公布日 2020-04-24，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市文明行为促进条例»

/- 原文 · 第五十八条
第五十八条　互联网租赁自行车经营企业及物流配送等企业违反本条例规定，未落实道路交通安全防范责任制度，采取措施促进本企业相关人员遵守交通秩序、文明出行，造成严重不良影响的，公安机关交通管理部门可以约谈企业负责人，责令限期改正；逾期不改正的，可以处一万元以上五万元以下罚款，并将其纳入公共信用信息平台。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 999999, amount58 1 1000000, amount58 1 5000000, amount58 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市文明行为促进条例»
