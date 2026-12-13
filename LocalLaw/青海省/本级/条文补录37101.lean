import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十五条（节选）　同一职务的人员任免，先进行免职表决，再进行任职表决。
同一职务先免后任的表决顺序
-/
-- 核对同一职务的两次表决序号。职务不同则本条顺序分支不适用。
def removeThenAppoint_68dd06430c95_35 (removalPost appointmentPost removalStep appointmentStep : Nat) : Bool :=
  removalPost == appointmentPost && decide (removalStep < appointmentStep)
theorem rule_68dd06430c95_35 : removeThenAppoint_68dd06430c95_35 4 4 1 2 = true ∧ removeThenAppoint_68dd06430c95_35 4 4 2 1 = false := by decide
example : removeThenAppoint_68dd06430c95_35 4 4 1 2 = true := by decide
example : removeThenAppoint_68dd06430c95_35 4 4 2 1 = false := by decide
example : removeThenAppoint_68dd06430c95_35 4 4 1 1 = false := by decide
example : removeThenAppoint_68dd06430c95_35 4 5 1 2 = false := by decide

end LocalLaw.Supplement
