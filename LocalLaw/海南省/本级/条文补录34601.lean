import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十八条（节选）　按规定上缴
外部依据限定的动作与遵循情况
-/
def referenceCondition_817c99c75cae_28 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "上缴").map (· == true)
theorem rule_817c99c75cae_28 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "规定" = some n) (hr : r w i n "上缴" = some true) :
    referenceCondition_817c99c75cae_28 w i b r = some true := by simp [referenceCondition_817c99c75cae_28, h, hr]
example : referenceCondition_817c99c75cae_28 1 2 (fun i k => if i == 2 && k == "规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "上缴" then some true else none) = some true := by decide
example : referenceCondition_817c99c75cae_28 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_817c99c75cae_28 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_817c99c75cae_28 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十六条（节选）　按照有关规定免税
外部依据限定的动作与遵循情况
-/
def referenceCondition_b4a055744cc3_36 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "有关规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "免税").map (· == true)
theorem rule_b4a055744cc3_36 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "有关规定" = some n) (hr : r w i n "免税" = some true) :
    referenceCondition_b4a055744cc3_36 w i b r = some true := by simp [referenceCondition_b4a055744cc3_36, h, hr]
example : referenceCondition_b4a055744cc3_36 1 2 (fun i k => if i == 2 && k == "有关规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "免税" then some true else none) = some true := by decide
example : referenceCondition_b4a055744cc3_36 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_b4a055744cc3_36 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_b4a055744cc3_36 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
