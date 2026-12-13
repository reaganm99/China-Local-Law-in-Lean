import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第八条（节选）　突发事件应对期间，街道办事处、镇人民政府指导物业服务人开展相应级别的应对工作，并依法给予应急物资和资金支持。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_979647aa11db_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "突发事件应对期间" && !excepted && (stage == 2) then some "街道办事处、镇人民政府指导物业服务人开展相应级别的应对工作，并依法给予应急物资和资金支持" else none
theorem rule_979647aa11db_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_979647aa11db_8 s c e stage).isSome = true ↔
    s = true ∧ c "突发事件应对期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_979647aa11db_8, and_assoc, apply_ite Option.isSome]
example : check_979647aa11db_8 true (fun _ => true) false 2 = some "街道办事处、镇人民政府指导物业服务人开展相应级别的应对工作，并依法给予应急物资和资金支持" := rfl
example : check_979647aa11db_8 true (fun _ => false) false 2 = none := rfl
example : check_979647aa11db_8 true (fun _ => true) true 2 = none := rfl
example : check_979647aa11db_8 true (fun _ => true) false 0 = none := rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第三十一条（节选）　违反本条例规定的行为,法律法规已规定法律责任的,依照其规定执行；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0aed0c475d80_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定的行为,法律法规已规定法律责任的" && !excepted && true then some "依照其规定执行" else none
theorem rule_0aed0c475d80_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0aed0c475d80_31 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定的行为,法律法规已规定法律责任的" = true ∧ e = false := by
  simp [check_0aed0c475d80_31, and_assoc, apply_ite Option.isSome]
example : check_0aed0c475d80_31 true (fun _ => true) false 0 = some "依照其规定执行" := rfl
example : check_0aed0c475d80_31 true (fun _ => false) false 0 = none := rfl
example : check_0aed0c475d80_31 true (fun _ => true) true 0 = none := rfl
example : check_0aed0c475d80_31 false (fun _ => true) false 1 = none := rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十五条（节选）　自然灾害、事故灾难或者突发公共卫生事件发生后，在市、县（市、区）人民政府的统一领导下，公安机关交通管理部门应当依法对车辆和行人采取疏导、限制通行、禁止通行等交通管制措施。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3b38080ff161_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自然灾害、事故灾难或者突发公共卫生事件发生后" && !excepted && (stage == 3) then some "在市、县（市、区）人民政府的统一领导下，公安机关交通管理部门应当依法对车辆和行人采取疏导、限制通行、禁止通行等交通管制措施" else none
theorem rule_3b38080ff161_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3b38080ff161_35 s c e stage).isSome = true ↔
    s = true ∧ c "自然灾害、事故灾难或者突发公共卫生事件发生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_3b38080ff161_35, and_assoc, apply_ite Option.isSome]
example : check_3b38080ff161_35 true (fun _ => true) false 3 = some "在市、县（市、区）人民政府的统一领导下，公安机关交通管理部门应当依法对车辆和行人采取疏导、限制通行、禁止通行等交通管制措施" := rfl
example : check_3b38080ff161_35 true (fun _ => false) false 3 = none := rfl
example : check_3b38080ff161_35 true (fun _ => true) true 3 = none := rfl
example : check_3b38080ff161_35 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
