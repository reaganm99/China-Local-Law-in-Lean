import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第三十九条（节选）　违反本条例第三十条规定，不在规定的停放时段内停放车辆，或者在泊位标线内不按照车辆顺行方向停放车辆，或者不按照允许的车辆类型停放车辆的，由公安机关交通管理部门责令改正，机动车驾驶人不在现场或者虽在现场但拒绝改正的，处二百元罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0c272dc9683_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第三十条规定，不在规定的停放时段内停放车辆，或者在泊位标线内不按照车辆顺行方向停放车辆，或者不按照允许的车辆类型停放车辆的，由公安机关交通管理部门责令改正，机动车驾驶人不在现场或者虽在现场但拒绝改正的" && !excepted && true then some "处二百元罚款" else none
theorem rule_f0c272dc9683_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0c272dc9683_39 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第三十条规定，不在规定的停放时段内停放车辆，或者在泊位标线内不按照车辆顺行方向停放车辆，或者不按照允许的车辆类型停放车辆的，由公安机关交通管理部门责令改正，机动车驾驶人不在现场或者虽在现场但拒绝改正的" = true ∧ e = false := by
  simp [check_f0c272dc9683_39, and_assoc, apply_ite Option.isSome]
example : check_f0c272dc9683_39 true (fun _ => true) false 0 = some "处二百元罚款" := rfl
example : check_f0c272dc9683_39 true (fun _ => false) false 0 = none := rfl
example : check_f0c272dc9683_39 true (fun _ => true) true 0 = none := rfl
example : check_f0c272dc9683_39 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
