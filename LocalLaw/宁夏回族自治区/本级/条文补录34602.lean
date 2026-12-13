import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十条（节选）　违反法定程序
原文指向的特定程序或职责分工
-/
def referenceCondition_df8f935d28cb_40 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "法定程序" with
  | none => none
  | some ruleId => (complies who matter ruleId "本项").map (· == false)
theorem rule_df8f935d28cb_40 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "法定程序" = some n) (hr : r w i n "本项" = some false) :
    referenceCondition_df8f935d28cb_40 w i b r = some true := by simp [referenceCondition_df8f935d28cb_40, h, hr]
example : referenceCondition_df8f935d28cb_40 1 2 (fun i k => if i == 2 && k == "法定程序" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "本项" then some false else none) = some true := by decide
example : referenceCondition_df8f935d28cb_40 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some true) = some false := by decide
example : referenceCondition_df8f935d28cb_40 1 2 (fun _ _ => none) (fun _ _ _ _ => some false) = none := by decide
example : referenceCondition_df8f935d28cb_40 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
