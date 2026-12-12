import Std

/- 《北京市技术市场条例》
国家库镜像公布日 2021-03-12，施行日 2021-03-12
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市技术市场条例»

/- 原文 · 第三十五条
第三十五条　违反本条例第二十二条规定，以不正当手段骗取技术合同登记证明的，由市科学技术部门责令技术合同登记机构撤销登记证明，并可以对当事人处五千元以上一万元以下的罚款；已经享受优惠政策的，由市科学技术部门通知有关部门予以查处。
-/

/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 499999, amount35 1 500000, amount35 1 1000000, amount35 1 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市技术市场条例»
