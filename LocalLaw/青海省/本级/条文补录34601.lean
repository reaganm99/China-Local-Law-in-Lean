import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二十五条（节选）　依照各自的职责
原文指向的特定程序或职责分工
-/
def referenceCondition_1a5f89e11c3b_25 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "各自的职责" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == true)
theorem rule_1a5f89e11c3b_25 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "各自的职责" = some n) (hr : r w i n "本项" = some true) :
    referenceCondition_1a5f89e11c3b_25 w i b r = some true := by simp [referenceCondition_1a5f89e11c3b_25, h, hr]
example : referenceCondition_1a5f89e11c3b_25 1 2 (fun i k => if i == 2 && k == "各自的职责" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some true else none) = some true := by decide
example : referenceCondition_1a5f89e11c3b_25 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_1a5f89e11c3b_25 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_1a5f89e11c3b_25 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二十九条（节选）　依照各自的职责
原文指向的特定程序或职责分工
-/
def referenceCondition_1a5f89e11c3b_29 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "各自的职责" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == true)
theorem rule_1a5f89e11c3b_29 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "各自的职责" = some n) (hr : r w i n "本项" = some true) :
    referenceCondition_1a5f89e11c3b_29 w i b r = some true := by simp [referenceCondition_1a5f89e11c3b_29, h, hr]
example : referenceCondition_1a5f89e11c3b_29 1 2 (fun i k => if i == 2 && k == "各自的职责" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some true else none) = some true := by decide
example : referenceCondition_1a5f89e11c3b_29 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_1a5f89e11c3b_29 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_1a5f89e11c3b_29 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
