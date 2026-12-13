import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第二十一条（节选）　乘客在车上遗失物品时，向交通运输主管部门或者公安部门登记、寻查。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8dfa612722eb_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "乘客在车上遗失物品时" && !excepted && (stage == 2) then some "向交通运输主管部门或者公安部门登记、寻查" else none
theorem rule_8dfa612722eb_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8dfa612722eb_21 s c e stage).isSome = true ↔
    s = true ∧ c "乘客在车上遗失物品时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8dfa612722eb_21, and_assoc, apply_ite Option.isSome]
example : check_8dfa612722eb_21 true (fun _ => true) false 2 = some "向交通运输主管部门或者公安部门登记、寻查" := rfl
example : check_8dfa612722eb_21 true (fun _ => false) false 2 = none := rfl
example : check_8dfa612722eb_21 true (fun _ => true) true 2 = none := rfl
example : check_8dfa612722eb_21 true (fun _ => true) false 0 = none := rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十七条（节选）　建设单位或者个人取得建设用地规划许可证后，在两年内未取得建设工程规划许可证，建设用地规划许可证自行失效。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_162beafa22b5_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "建设单位或者个人取得建设用地规划许可证后" && !excepted && (stage == 3) then some "在两年内未取得建设工程规划许可证，建设用地规划许可证自行失效" else none
theorem rule_162beafa22b5_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_162beafa22b5_27 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位或者个人取得建设用地规划许可证后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_162beafa22b5_27, and_assoc, apply_ite Option.isSome]
example : check_162beafa22b5_27 true (fun _ => true) false 3 = some "在两年内未取得建设工程规划许可证，建设用地规划许可证自行失效" := rfl
example : check_162beafa22b5_27 true (fun _ => false) false 3 = none := rfl
example : check_162beafa22b5_27 true (fun _ => true) true 3 = none := rfl
example : check_162beafa22b5_27 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
