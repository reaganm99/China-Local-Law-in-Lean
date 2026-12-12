import Std

/- 《北京市城乡规划条例》
国家库镜像公布日 2021-09-24，施行日 2021-09-24
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市城乡规划条例»

/- 原文 · 第八十一条
第八十一条　设计单位为没有取得规划许可的建设工程提供用于施工的设计图纸，或者不按照规划许可的要求提供用于施工的设计图纸，由规划自然资源主管部门给予警告，并处十万元以上二十万元以下的罚款；情节严重的，处以二十万元以上五十万元以下罚款，并可责令停业整顿、降低资质等级，对直接责任人员给予警告，并处五千元以上五万元以下罚款，对于注册建筑师和其他专业技术人员可以吊销资格证书，五年内不予注册。
-/

/-- 1 号「十万元以上二十万元以下的罚款」、2 号「二十万元以上五十万元以下罚款」、3 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount81 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset81 (fen : Nat) :
    (amount81 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount81 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount81 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount81, decide_eq_true_eq] <;> omega

example : (amount81 1 9999999, amount81 1 10000000, amount81 1 20000000, amount81 1 20000001) =
    (false, true, true, false) := by decide
example : (amount81 2 19999999, amount81 2 20000000, amount81 2 50000000, amount81 2 50000001) =
    (false, true, true, false) := by decide
example : (amount81 3 499999, amount81 3 500000, amount81 3 5000000, amount81 3 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第八十五条
第八十五条　城镇建设项目的建设单位未按照规定在施工现场对外公示建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证、临时乡村建设规划许可证及附件、附图的，由市人民政府确定的有关执法机关责令限期改正，可以并处五千元以上一万元以下罚款。
-/

/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount85 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset85 (fen : Nat) :
    (amount85 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount85, decide_eq_true_eq] <;> omega

example : (amount85 1 499999, amount85 1 500000, amount85 1 1000000, amount85 1 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市城乡规划条例»
