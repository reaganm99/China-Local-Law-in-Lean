import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十四条（节选）　管理和使用
同一事项中的两类活动记录
-/
def activityPair_f9c95c2d7e41_24 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "管理", fact i "使用")
theorem rule_f9c95c2d7e41_24 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_f9c95c2d7e41_24 i r = (some true, some true) ↔
      r i "管理" = some true ∧ r i "使用" = some true := by simp [activityPair_f9c95c2d7e41_24]
example : activityPair_f9c95c2d7e41_24 2 (fun n k => some (n == 2 && (k == "管理" || k == "使用"))) =
    (some true, some true) := by decide
example : activityPair_f9c95c2d7e41_24 2 (fun n k => some ((n == 2 && k == "管理") || (n == 3 && k == "使用"))) =
    (some true, some false) := by decide
example : activityPair_f9c95c2d7e41_24 2 (fun _ k => if k == "使用" then some true else none) =
    (none, some true) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二十六条（节选）　新建、改建
同一事项中的两类活动记录
-/
def activityPair_fdf5f53d1ffe_26 (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "新建", fact i "改建")
theorem rule_fdf5f53d1ffe_26 (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_fdf5f53d1ffe_26 i r = (some true, some true) ↔
      r i "新建" = some true ∧ r i "改建" = some true := by simp [activityPair_fdf5f53d1ffe_26]
example : activityPair_fdf5f53d1ffe_26 2 (fun n k => some (n == 2 && (k == "新建" || k == "改建"))) =
    (some true, some true) := by decide
example : activityPair_fdf5f53d1ffe_26 2 (fun n k => some ((n == 2 && k == "新建") || (n == 3 && k == "改建"))) =
    (some true, some false) := by decide
example : activityPair_fdf5f53d1ffe_26 2 (fun _ k => if k == "改建" then some true else none) =
    (none, some true) := by decide

end LocalLaw.Supplement
