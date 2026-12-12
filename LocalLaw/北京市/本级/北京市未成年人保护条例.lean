import Std

/- 《北京市未成年人保护条例》
国家库镜像公布日 2023-05-26，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市未成年人保护条例»

/- 原文 · 第六十三条
第六十三条　相关经营者违反本条例第二十九条第二款、第三款规定的，由文化市场综合执法、市场监督管理、烟草专卖、公安等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。
-/

/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 4999999, amount63 1 5000000, amount63 1 50000000, amount63 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十五条
第六十五条　违反本条例第三十条第（二）项规定，未经未成年人的父母或者其他监护人同意，向未成年人提供医疗美容服务的，由卫生健康部门责令改正，处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，处三万元以上三十万元以下罚款，对有关医务人员可以责令暂停一个月以上六个月以下执业活动。未依法取得医疗机构执业许可证，向未成年人提供医疗美容服务的，按照国家有关规定处理。
-/

/-- 1 号「一万元以上三万元以下罚款」、2 号「三万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount65 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 999999, amount65 1 1000000, amount65 1 3000000, amount65 1 3000001) =
    (false, true, true, false) := by decide
example : (amount65 2 2999999, amount65 2 3000000, amount65 2 30000000, amount65 2 30000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十六条
第六十六条　违反本条例第三十条第（三）项规定，向未成年人提供文身服务的，由市场监督管理部门责令改正，处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿，可以并处三万元以上三十万元以下罚款；医疗美容机构向未成年人提供文身服务的，由卫生健康部门按照上述规定予以处罚。
-/

/-- 1 号「一万元以上三万元以下罚款」、2 号「三万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount66 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 999999, amount66 1 1000000, amount66 1 3000000, amount66 1 3000001) =
    (false, true, true, false) := by decide
example : (amount66 2 2999999, amount66 2 3000000, amount66 2 30000000, amount66 2 30000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十七条
第六十七条　密切接触未成年人的单位违反本条例第三十三条规定的，由教育、人力资源和社会保障、市场监督管理等部门按照职责分工责令限期改正，给予警告，并处五万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿或者吊销营业执照、吊销相关许可证，并处五万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 4999999, amount67 1 5000000, amount67 1 50000000, amount67 1 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市未成年人保护条例»
