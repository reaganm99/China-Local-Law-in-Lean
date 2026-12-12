import Std

/- 《北京市无障碍环境建设条例》
国家库镜像公布日 2021-09-24，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市无障碍环境建设条例»

/- 原文 · 第三十七条
第三十七条　违反本条例第十四条规定，管理责任人未履行维护管理责任的，由街道办事处、乡镇人民政府或者相关部门依据职权责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
-/

/-- 1 号「三千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 299999, amount37 1 300000, amount37 1 3000000, amount37 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十条
第四十条　违反本条例第十九条第一款规定，损毁、侵占或者擅自停止使用道路、公共建筑、居住建筑和居住区内无障碍设施的，由街道办事处、乡镇人民政府或者相关部门依据职权责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
违反本条例第十九条第二款规定，未设置护栏、警示标志或者语音提示，或者未采取必要的替代措施的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处三千元以上三万元以下罚款；临时占用期届满，未及时恢复无障碍设施功能的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处恢复无障碍设施功能所需的工程造价一倍以上二倍以下罚款。
在城市道路上违反规定停放机动车占用无障碍设施的，由公安机关交通管理部门依法处罚。
-/

/-- 1 号「三千元以上三万元以下罚款」、2 号「三千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) ∧
    (amount40 2 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 299999, amount40 1 300000, amount40 1 3000000, amount40 1 3000001) =
    (false, true, true, false) := by decide
example : (amount40 2 299999, amount40 2 300000, amount40 2 3000000, amount40 2 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市无障碍环境建设条例»
