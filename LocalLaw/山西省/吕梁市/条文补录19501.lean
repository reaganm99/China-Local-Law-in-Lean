import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十九条（节选）　公民、法人和其他组织有权投诉和举报不文明行为，有关主管部门接到投诉、举报后，应当及时处理，并为投诉人、举报人保密。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bc072e6bf9dd_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公民、法人和其他组织有权投诉和举报不文明行为，有关主管部门接到投诉、举报后" && !excepted && (stage == 3) then some "应当及时处理，并为投诉人、举报人保密" else none
theorem rule_bc072e6bf9dd_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bc072e6bf9dd_39 s c e stage).isSome = true ↔
    s = true ∧ c "公民、法人和其他组织有权投诉和举报不文明行为，有关主管部门接到投诉、举报后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_bc072e6bf9dd_39, and_assoc, apply_ite Option.isSome]
example : check_bc072e6bf9dd_39 true (fun _ => true) false 3 = some "应当及时处理，并为投诉人、举报人保密" := rfl
example : check_bc072e6bf9dd_39 true (fun _ => false) false 3 = none := rfl
example : check_bc072e6bf9dd_39 true (fun _ => true) true 3 = none := rfl
example : check_bc072e6bf9dd_39 true (fun _ => true) false 0 = none := rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十条（节选）　在用机动车经维修或者采用控制技术后，大气污染物排放仍不能达到本市执行的在用机动车排放标准的，机动车所有人应当将机动车交售给报废机动车回收拆解企业，由报废机动车回收拆解企业按规定进行登记、拆解、销毁等处理，并将报废机动车登记证书、号牌、行驶证交公安机关交通管理部门注销。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5b4100ec8d2b_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在用机动车经维修或者采用控制技术后，大气污染物排放仍不能达到本市执行的在用机动车排放标准的" && !excepted && true then some "机动车所有人应当将机动车交售给报废机动车回收拆解企业，由报废机动车回收拆解企业按规定进行登记、拆解、销毁等处理，并将报废机动车登记证书、号牌、行驶证交公安机关交通管理部门注销" else none
theorem rule_5b4100ec8d2b_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5b4100ec8d2b_20 s c e stage).isSome = true ↔
    s = true ∧ c "在用机动车经维修或者采用控制技术后，大气污染物排放仍不能达到本市执行的在用机动车排放标准的" = true ∧ e = false := by
  simp [check_5b4100ec8d2b_20, and_assoc, apply_ite Option.isSome]
example : check_5b4100ec8d2b_20 true (fun _ => true) false 0 = some "机动车所有人应当将机动车交售给报废机动车回收拆解企业，由报废机动车回收拆解企业按规定进行登记、拆解、销毁等处理，并将报废机动车登记证书、号牌、行驶证交公安机关交通管理部门注销" := rfl
example : check_5b4100ec8d2b_20 true (fun _ => false) false 0 = none := rfl
example : check_5b4100ec8d2b_20 true (fun _ => true) true 0 = none := rfl
example : check_5b4100ec8d2b_20 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
