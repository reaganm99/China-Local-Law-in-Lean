import Std

/- 《北京市实施《中华人民共和国防震减灾法》规定》
国家库镜像公布日 2013-07-26，施行日 2014-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防震减灾法》规定»

/- 原文 · 第二十八条
第二十八条　违反本规定第七条第二款规定，建设单位未建设强震动监测设施的，地震工作主管部门应当责令限期改正；逾期不改正的，处2万元以上20万元以下罚款。
-/

/-- 1 号「2万元以上20万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 1999999, amount28 1 2000000, amount28 1 20000000, amount28 1 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国防震减灾法》规定»
