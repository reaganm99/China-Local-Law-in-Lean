import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第十八条（节选）　按有关规定办理
外部依据限定的动作与遵循情况
-/
def referenceCondition_e58606bd90ad_18 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "有关规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "办理").map (· == true)
theorem rule_e58606bd90ad_18 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "有关规定" = some n) (hr : r w i n "办理" = some true) :
    referenceCondition_e58606bd90ad_18 w i b r = some true := by simp [referenceCondition_e58606bd90ad_18, h, hr]
example : referenceCondition_e58606bd90ad_18 1 2 (fun i k => if i == 2 && k == "有关规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "办理" then some true else none) = some true := by decide
example : referenceCondition_e58606bd90ad_18 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_e58606bd90ad_18 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_e58606bd90ad_18 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第四十条（节选）　按照规定上报
外部依据限定的动作与遵循情况
-/
def referenceCondition_2d2efe5c1d31_40 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "上报").map (· == true)
theorem rule_2d2efe5c1d31_40 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "规定" = some n) (hr : r w i n "上报" = some true) :
    referenceCondition_2d2efe5c1d31_40 w i b r = some true := by simp [referenceCondition_2d2efe5c1d31_40, h, hr]
example : referenceCondition_2d2efe5c1d31_40 1 2 (fun i k => if i == 2 && k == "规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "上报" then some true else none) = some true := by decide
example : referenceCondition_2d2efe5c1d31_40 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_2d2efe5c1d31_40 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_2d2efe5c1d31_40 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
