import Std

/- 《北京市国际交往语言环境建设条例》
国家库镜像公布日 2021-11-26，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市国际交往语言环境建设条例»

/- 原文 · 第三十条
第三十条　违反本条例第十六条第一款规定，公共场所标识单独使用外语的，由城市管理综合执法机构责令改正；拒不改正的，给予警告，并可处五千元以上一万元以下罚款。
-/

/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount30 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset30 (fen : Nat) :
    (amount30 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount30, decide_eq_true_eq] <;> omega

example : (amount30 1 499999, amount30 1 500000, amount30 1 1000000, amount30 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十一条
第三十一条　违反本条例第十七条第一款规定，应当设置、使用公共场所外语标识而未设置、使用的，由城市管理综合执法机构责令改正；拒不改正的，给予警告，并可处二千元以上五千元以下罚款。
-/

/-- 1 号「二千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount31 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset31 (fen : Nat) :
    (amount31 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount31, decide_eq_true_eq] <;> omega

example : (amount31 1 199999, amount31 1 200000, amount31 1 500000, amount31 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十二条
第三十二条　违反本条例第十八条规定，公共场所外语标识含有禁止性内容的，由城市管理综合执法机构责令改正，处五千元以上一万元以下罚款；情节严重、造成恶劣影响的，处一万元以上三万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「五千元以上一万元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount32 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset32 (fen : Nat) :
    (amount32 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount32 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount32, decide_eq_true_eq] <;> omega

example : (amount32 1 499999, amount32 1 500000, amount32 1 1000000, amount32 1 1000001) =
    (false, true, true, false) := by decide
example : (amount32 2 999999, amount32 2 1000000, amount32 2 3000000, amount32 2 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十三条
第三十三条　违反本条例第十九条第一款规定，公共场所外语标识译写错误或者明显不当的，由城市管理综合执法机构责令改正；拒不改正的，给予警告，并可处二千元以上五千元以下罚款。
-/

/-- 1 号「二千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount33 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset33 (fen : Nat) :
    (amount33 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount33, decide_eq_true_eq] <;> omega

example : (amount33 1 199999, amount33 1 200000, amount33 1 500000, amount33 1 500001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市国际交往语言环境建设条例»
