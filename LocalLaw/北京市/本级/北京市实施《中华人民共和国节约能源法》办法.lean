import Std

/- 《北京市实施《中华人民共和国节约能源法》办法》
国家库镜像公布日 2019-11-27，施行日 2019-11-27
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国节约能源法》办法»

/- 原文 · 第六十六条
第六十六条　节能服务机构从事节能咨询、设计、评估、检测、审计、认证等活动提供虚假信息的，由发展改革部门责令改正，没收违法所得，并处五万元以上十万元以下罚款，并将违法行为信息记入本市企业信用信息系统。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 4999999, amount66 1 5000000, amount66 1 10000000, amount66 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十七条
第六十七条　用能单位未按照规定配备、使用能源计量器具的，由市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 999999, amount67 1 1000000, amount67 1 5000000, amount67 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十九条
第六十九条　能源生产经营单位无偿向本单位职工提供能源或者对能源消费实行包费制的，由发展改革部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
-/

/-- 1 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 4999999, amount69 1 5000000, amount69 1 20000000, amount69 1 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国节约能源法》办法»
