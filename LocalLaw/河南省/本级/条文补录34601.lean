import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十四条（节选）　按照国家标准
明示规范层次和符合性
-/
def referenceCondition_7cfaf9c5b680_24 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "国家标准" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == true)
theorem rule_7cfaf9c5b680_24 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "国家标准" = some n) (hr : r w i n "本项" = some true) :
    referenceCondition_7cfaf9c5b680_24 w i b r = some true := by simp [referenceCondition_7cfaf9c5b680_24, h, hr]
example : referenceCondition_7cfaf9c5b680_24 1 2 (fun i k => if i == 2 && k == "国家标准" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some true else none) = some true := by decide
example : referenceCondition_7cfaf9c5b680_24 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_7cfaf9c5b680_24 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_7cfaf9c5b680_24 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第十四条（节选）　违反国家标准
明示规范层次和符合性
-/
def referenceCondition_a3d89c95c867_14 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "国家标准" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == false)
theorem rule_a3d89c95c867_14 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "国家标准" = some n) (hr : r w i n "本项" = some false) :
    referenceCondition_a3d89c95c867_14 w i b r = some true := by simp [referenceCondition_a3d89c95c867_14, h, hr]
example : referenceCondition_a3d89c95c867_14 1 2 (fun i k => if i == 2 && k == "国家标准" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some false else none) = some true := by decide
example : referenceCondition_a3d89c95c867_14 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some true) = some false := by decide
example : referenceCondition_a3d89c95c867_14 1 2 (fun _ _ => none) (fun _ _ _ _ => some false) = none := by decide
example : referenceCondition_a3d89c95c867_14 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
