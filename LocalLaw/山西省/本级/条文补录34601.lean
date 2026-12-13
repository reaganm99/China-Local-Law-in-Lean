import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十条（节选）　达到国家规定
明示规范层次和符合性
-/
def referenceCondition_ea300d78147b_20 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "国家规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == true)
theorem rule_ea300d78147b_20 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "国家规定" = some n) (hr : r w i n "本项" = some true) :
    referenceCondition_ea300d78147b_20 w i b r = some true := by simp [referenceCondition_ea300d78147b_20, h, hr]
example : referenceCondition_ea300d78147b_20 1 2 (fun i k => if i == 2 && k == "国家规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some true else none) = some true := by decide
example : referenceCondition_ea300d78147b_20 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_ea300d78147b_20 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_ea300d78147b_20 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
