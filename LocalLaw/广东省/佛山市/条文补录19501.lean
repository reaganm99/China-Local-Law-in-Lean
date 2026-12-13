import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三十五条（节选）　对符合有关医疗救助对象认定条件的困难残疾人、重度精神残疾人，经基本医疗保险、大病保险等支付后，个人负担的合规医疗费用按照规定享受医疗救助待遇。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ad368ed28607_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "对符合有关医疗救助对象认定条件的困难残疾人、重度精神残疾人，经基本医疗保险、大病保险等支付后" && !excepted && (stage == 3) then some "个人负担的合规医疗费用按照规定享受医疗救助待遇" else none
theorem rule_ad368ed28607_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ad368ed28607_35 s c e stage).isSome = true ↔
    s = true ∧ c "对符合有关医疗救助对象认定条件的困难残疾人、重度精神残疾人，经基本医疗保险、大病保险等支付后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_ad368ed28607_35, and_assoc, apply_ite Option.isSome]
example : check_ad368ed28607_35 true (fun _ => true) false 3 = some "个人负担的合规医疗费用按照规定享受医疗救助待遇" := rfl
example : check_ad368ed28607_35 true (fun _ => false) false 3 = none := rfl
example : check_ad368ed28607_35 true (fun _ => true) true 3 = none := rfl
example : check_ad368ed28607_35 true (fun _ => true) false 0 = none := rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第七条（节选）　任何单位和个人都有权举报货物运输车辆超限超载违法行为，经相关行政主管部门查证属实的，给予举报人奖励。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_55ea5c3b1fac_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "任何单位和个人都有权举报货物运输车辆超限超载违法行为，经相关行政主管部门查证属实的" && !excepted && true then some "给予举报人奖励" else none
theorem rule_55ea5c3b1fac_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_55ea5c3b1fac_7 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位和个人都有权举报货物运输车辆超限超载违法行为，经相关行政主管部门查证属实的" = true ∧ e = false := by
  simp [check_55ea5c3b1fac_7, and_assoc, apply_ite Option.isSome]
example : check_55ea5c3b1fac_7 true (fun _ => true) false 0 = some "给予举报人奖励" := rfl
example : check_55ea5c3b1fac_7 true (fun _ => false) false 0 = none := rfl
example : check_55ea5c3b1fac_7 true (fun _ => true) true 0 = none := rfl
example : check_55ea5c3b1fac_7 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
