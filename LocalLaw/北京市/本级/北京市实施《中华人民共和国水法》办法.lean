import Std

/- 《北京市实施《中华人民共和国水法》办法》
国家库镜像公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国水法》办法»

/- 原文 · 第四十四条
第四十四条　违反本办法第十七条规定，未经批准开凿机井的，或者未依照批准的取水许可规定条件取水的，由水务部门责令停止违法行为，限期补办手续，并处二万元以上六万元以下的罚款；逾期不补办手续的，责令封井。
-/

/-- 1 号「二万元以上六万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 60000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 4000000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 1999999, amount44 1 2000000, amount44 1 6000000, amount44 1 6000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十五条
第四十五条　违反本办法第十八条规定，在禁止开凿机井的地区开凿机井的，由水务部门责令停止违法行为，限期封井，并处七万元以上十万元以下的罚款。
-/

/-- 1 号「七万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (70000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 7000000 ≤ fen ∧ fen - 7000000 ≤ 3000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 6999999, amount45 1 7000000, amount45 1 10000000, amount45 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十六条
第四十六条　违反本办法第十九条规定，未经批准在严格限制开凿机井的地区开凿机井的，或者未依照批准的取水许可规定条件取水的，由水务部门责令停止违法行为，限期封井，并处五万元以上八万元以下的罚款。
-/

/-- 1 号「五万元以上八万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 80000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 4999999, amount46 1 5000000, amount46 1 8000000, amount46 1 8000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十七条
第四十七条　违反本办法第二十条规定，未经批准开采基岩水的，或者未依照批准的取水许可规定条件取水的，由水务部门责令停止违法行为，并处六万元以上十万元以下的罚款。
-/

/-- 1 号「六万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (60000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 6000000 ≤ fen ∧ fen - 6000000 ≤ 4000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 5999999, amount47 1 6000000, amount47 1 10000000, amount47 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国水法》办法»
