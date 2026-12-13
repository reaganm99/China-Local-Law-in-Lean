import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十五条（节选）　违反前款规定
明示规范层次和符合性
-/
def referenceCondition_ffc39548f648_15 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "前款规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == false)
theorem rule_ffc39548f648_15 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "前款规定" = some n) (hr : r w i n "本项" = some false) :
    referenceCondition_ffc39548f648_15 w i b r = some true := by simp [referenceCondition_ffc39548f648_15, h, hr]
example : referenceCondition_ffc39548f648_15 1 2 (fun i k => if i == 2 && k == "前款规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some false else none) = some true := by decide
example : referenceCondition_ffc39548f648_15 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some true) = some false := by decide
example : referenceCondition_ffc39548f648_15 1 2 (fun _ _ => none) (fun _ _ _ _ => some false) = none := by decide
example : referenceCondition_ffc39548f648_15 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
