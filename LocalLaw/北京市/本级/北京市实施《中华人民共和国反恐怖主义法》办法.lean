import Std

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
国家库镜像公布日 2023-07-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法»

/- 原文 · 第三十六条
第三十六条　长途客运业务经营者、服务提供者违反本办法第十八条第二款规定，未在规定的配客站点上下旅客的，由交通运输管理部门责令改正，处一千元以上三千元以下罚款。
客运场站经营者违反本办法第十八条第三款规定的，由公安机关责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
-/

/-- 1 号「一千元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 99999, amount36 1 100000, amount36 1 300000, amount36 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十七条
第三十七条　小微型客车租赁业务经营者、服务提供者违反本办法第十九条第二款规定，未依法对承租人身份进行查验，或者对身份不明、拒绝身份查验的承租人提供服务的，由公安机关责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。
-/

/-- 1 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 9999999, amount37 1 10000000, amount37 1 50000000, amount37 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十九条
第三十九条　即时递送业务经营者、服务提供者违反本办法第二十八条规定的，由主管部门责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。
-/

/-- 1 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 9999999, amount39 1 10000000, amount39 1 50000000, amount39 1 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法»
