import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十八条（节选）　未按国家规定办理
外部依据限定的动作与遵循情况
-/
def referenceCondition_45d0e196758b_28 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "国家规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "办理").map (· == false)
theorem rule_45d0e196758b_28 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "国家规定" = some n) (hr : r w i n "办理" = some false) :
    referenceCondition_45d0e196758b_28 w i b r = some true := by simp [referenceCondition_45d0e196758b_28, h, hr]
example : referenceCondition_45d0e196758b_28 1 2 (fun i k => if i == 2 && k == "国家规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "办理" then some false else none) = some true := by decide
example : referenceCondition_45d0e196758b_28 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some true) = some false := by decide
example : referenceCondition_45d0e196758b_28 1 2 (fun _ _ => none) (fun _ _ _ _ => some false) = none := by decide
example : referenceCondition_45d0e196758b_28 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十三条（节选）　按规定选聘
外部依据限定的动作与遵循情况
-/
def referenceCondition_5c9164b4ade8_23 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "选聘").map (· == true)
theorem rule_5c9164b4ade8_23 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "规定" = some n) (hr : r w i n "选聘" = some true) :
    referenceCondition_5c9164b4ade8_23 w i b r = some true := by simp [referenceCondition_5c9164b4ade8_23, h, hr]
example : referenceCondition_5c9164b4ade8_23 1 2 (fun i k => if i == 2 && k == "规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "选聘" then some true else none) = some true := by decide
example : referenceCondition_5c9164b4ade8_23 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_5c9164b4ade8_23 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_5c9164b4ade8_23 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
