import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第三十七条（节选）　违反本条例第二十八条规定，在划定的道路临时停车泊位内未按照规定的标线、方向、时段、时限、准停车型停放车辆的，由公安交通管理部门责令改正，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处一百元罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e7e4a3396f0b_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第二十八条规定，在划定的道路临时停车泊位内未按照规定的标线、方向、时段、时限、准停车型停放车辆的，由公安交通管理部门责令改正，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的" && !excepted && true then some "处一百元罚款" else none
theorem rule_e7e4a3396f0b_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e7e4a3396f0b_37 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第二十八条规定，在划定的道路临时停车泊位内未按照规定的标线、方向、时段、时限、准停车型停放车辆的，由公安交通管理部门责令改正，机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的" = true ∧ e = false := by
  simp [check_e7e4a3396f0b_37, and_assoc, apply_ite Option.isSome]
example : check_e7e4a3396f0b_37 true (fun _ => true) false 0 = some "处一百元罚款" := rfl
example : check_e7e4a3396f0b_37 true (fun _ => false) false 0 = none := rfl
example : check_e7e4a3396f0b_37 true (fun _ => true) true 0 = none := rfl
example : check_e7e4a3396f0b_37 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
