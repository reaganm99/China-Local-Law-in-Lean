import Std

/- 只核对地方条文引用的依据与具体事项之间的对应。原文未给文件名时，由外部识别
   同一事项实际适用的规定、版本和条款。不得把一般规定推定为国家标准或其他特定层级。
   规范索引须对应同一事项和依据，核验的是该事项是否满足原文片段，非整条义务或处罚。
   对“未按规定”等负面条件，只在已核实未遵循时成立，未确认或查错事项均返回 none。
   “各自职责”按办理主体单独核对，不用一方的权限替代另一方。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第二十六条（节选）　按照前款规定缴纳
外部依据限定的动作与遵循情况
-/
def referenceCondition_2dcc2e042df1_26 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "前款规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "缴纳").map (· == true)
theorem rule_2dcc2e042df1_26 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "前款规定" = some n) (hr : r w i n "缴纳" = some true) :
    referenceCondition_2dcc2e042df1_26 w i b r = some true := by simp [referenceCondition_2dcc2e042df1_26, h, hr]
example : referenceCondition_2dcc2e042df1_26 1 2 (fun i k => if i == 2 && k == "前款规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "缴纳" then some true else none) = some true := by decide
example : referenceCondition_2dcc2e042df1_26 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_2dcc2e042df1_26 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_2dcc2e042df1_26 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十二条（节选）　按照国家有关规定办理
外部依据限定的动作与遵循情况
-/
def referenceCondition_6549541c9c36_22 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "国家有关规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "办理").map (· == true)
theorem rule_6549541c9c36_22 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "国家有关规定" = some n) (hr : r w i n "办理" = some true) :
    referenceCondition_6549541c9c36_22 w i b r = some true := by simp [referenceCondition_6549541c9c36_22, h, hr]
example : referenceCondition_6549541c9c36_22 1 2 (fun i k => if i == 2 && k == "国家有关规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "办理" then some true else none) = some true := by decide
example : referenceCondition_6549541c9c36_22 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_6549541c9c36_22 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_6549541c9c36_22 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三十三条（节选）　按规定上缴
外部依据限定的动作与遵循情况
-/
def referenceCondition_75a7ddc08d4e_33 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "上缴").map (· == true)
theorem rule_75a7ddc08d4e_33 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "规定" = some n) (hr : r w i n "上缴" = some true) :
    referenceCondition_75a7ddc08d4e_33 w i b r = some true := by simp [referenceCondition_75a7ddc08d4e_33, h, hr]
example : referenceCondition_75a7ddc08d4e_33 1 2 (fun i k => if i == 2 && k == "规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "上缴" then some true else none) = some true := by decide
example : referenceCondition_75a7ddc08d4e_33 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_75a7ddc08d4e_33 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_75a7ddc08d4e_33 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十二条（节选）　按规定报批
外部依据限定的动作与遵循情况
-/
def referenceCondition_c4cdc9040c4a_12 (who matter : Nat) (basis : Nat → String → Option Nat)
    (complies : Nat → Nat → Nat → String → Option Bool) : Option Bool :=
  match basis matter "规定" with
  | none => none
  | some ruleId => (complies who matter ruleId "报批").map (· == true)
theorem rule_c4cdc9040c4a_12 (w i n : Nat) (b : Nat → String → Option Nat) (r : Nat → Nat → Nat → String → Option Bool)
    (h : b i "规定" = some n) (hr : r w i n "报批" = some true) :
    referenceCondition_c4cdc9040c4a_12 w i b r = some true := by simp [referenceCondition_c4cdc9040c4a_12, h, hr]
example : referenceCondition_c4cdc9040c4a_12 1 2 (fun i k => if i == 2 && k == "规定" then some 7 else none)
    (fun w i n p => if w == 1 && i == 2 && n == 7 && p == "报批" then some true else none) = some true := by decide
example : referenceCondition_c4cdc9040c4a_12 1 2 (fun _ _ => some 7) (fun _ _ _ _ => some false) = some false := by decide
example : referenceCondition_c4cdc9040c4a_12 1 2 (fun _ _ => none) (fun _ _ _ _ => some true) = none := by decide
example : referenceCondition_c4cdc9040c4a_12 1 2 (fun _ _ => some 7) (fun _ _ _ _ => none) = none := by decide

end LocalLaw.Supplement
