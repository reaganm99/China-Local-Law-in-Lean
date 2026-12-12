import Std

/- 《北京市绿化条例》
国家库镜像公布日 2019-07-26，施行日 2019-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市绿化条例»

/- 原文 · 第六十四条
第六十四条　违反本条例第二十七条规定，土地使用权人未按照规定对闲置土地进行临时绿化的，责令限期改正；逾期不改正的，处2000元以上2万元以下罚款。
-/

/-- 1 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 199999, amount64 1 200000, amount64 1 2000000, amount64 1 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十五条
第六十五条　违反本条例第四十条规定，管护单位未按照养护规范进行养护并做好防火工作的，责令限期改正；逾期不改正，造成树木死亡、绿化设施损毁、景区风貌破坏的，处2000元以上2万元以下罚款。
-/

/-- 1 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 199999, amount65 1 200000, amount65 1 2000000, amount65 1 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十六条
第六十六条　违反本条例第四十六条规定，未按照国家和本市有关建设规范开发利用绿地地下空间，影响树木正常生长或者绿地使用功能的，责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
-/

/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 1999999, amount66 1 2000000, amount66 1 10000000, amount66 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十七条
第六十七条　违反本条例第五十条第（一）项至第（五）项、第（七）项规定，损害绿化成果及绿化设施的，责令停止违法行为。情节较轻的，处20元以上50元以下罚款；情节严重的，处50元以上500元以下罚款。
-/

/-- 1 号「20元以上50元以下罚款」、2 号「50元以上500元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20 * 100 ≤ fen ∧ fen ≤ 50 * 100)
  | 2 => decide (50 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000) ∧
    (amount67 2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 1999, amount67 1 2000, amount67 1 5000, amount67 1 5001) =
    (false, true, true, false) := by decide
example : (amount67 2 4999, amount67 2 5000, amount67 2 50000, amount67 2 50001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十八条
第六十八条　违反本条例第五十七条或者第六十条规定，未经许可擅自改变绿地性质和用途或者临时占用绿地的，责令限期改正、恢复原状，并按照改变的面积处每平方米300元以上3000元以下罚款。
-/

/-- 1 号「300元以上3000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 29999, amount68 1 30000, amount68 1 300000, amount68 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第六十一条
第六十一条　代征的城市绿化用地，建设单位应当自规划验收合格之日起30日内交区园林绿化部门组织绿化，不得擅自转作他用。
-/

/-- 1 号「自规划验收合格之日起30日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft61 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue61 (elapsed : Nat) :
    ((∃ r : Int, daysLeft61 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft61] <;> omega

example : (daysLeft61 1 false 29, daysLeft61 1 false 30, daysLeft61 1 false 31, daysLeft61 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市绿化条例»
