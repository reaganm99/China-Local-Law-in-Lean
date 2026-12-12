import Std

/- 《北京市实验动物管理条例》
国家库镜像公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实验动物管理条例»

/- 原文 · 第三十五条
第三十五条　违反本条例第六条第三款规定，未取得实验动物生产许可证、实验动物使用许可证或者许可证已过期，从事实验动物工作的，由市科学技术部门责令停止违法行为，处五万元以上十万元以下的罚款；对责任人员由其所在单位或者上级主管部门给予处分。
-/

/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 4999999, amount35 1 5000000, amount35 1 10000000, amount35 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十八条
第三十八条　违反本条例第二十九条第三款规定，将使用后的实验动物流入市场的，由市科学技术部门责令改正，处三万元以上五万元以下的罚款；情节严重的，吊销实验动物生产许可证、实验动物使用许可证。法律、法规另有规定的，从其规定。
-/

/-- 1 号「三万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 2999999, amount38 1 3000000, amount38 1 5000000, amount38 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实验动物管理条例»
