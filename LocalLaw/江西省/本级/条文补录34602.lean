import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第二十条（节选）　适用前款规定
明示规范层次和符合性
-/
def referenceCondition_1e6ac418b375_20 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "前款规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == true)
theorem rule_1e6ac418b375_20 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "前款规定" = some n) (hr : r w i n "本项" = some true) :
    referenceCondition_1e6ac418b375_20 w i b r = some true := by simp [referenceCondition_1e6ac418b375_20, h, hr]
example : referenceCondition_1e6ac418b375_20 1 2 (fun i k => if i == 2 && k == "前款规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some true else none) = some true := by decide
example : referenceCondition_1e6ac418b375_20 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_1e6ac418b375_20 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_1e6ac418b375_20 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第十一条（节选）　依照法律、法规规定
明示规范层次和符合性
-/
def referenceCondition_a2d805f53855_11 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "法律、法规规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == true)
theorem rule_a2d805f53855_11 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "法律、法规规定" = some n) (hr : r w i n "本项" = some true) :
    referenceCondition_a2d805f53855_11 w i b r = some true := by simp [referenceCondition_a2d805f53855_11, h, hr]
example : referenceCondition_a2d805f53855_11 1 2 (fun i k => if i == 2 && k == "法律、法规规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some true else none) = some true := by decide
example : referenceCondition_a2d805f53855_11 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_a2d805f53855_11 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_a2d805f53855_11 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
