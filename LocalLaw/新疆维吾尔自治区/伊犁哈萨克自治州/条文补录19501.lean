import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二十条（节选）　保护区外饲养的蜂群转地过程中确需借道通过保护区的，应当经过尼勒克县农业农村主管部门批准，经采取预防措施后按照指定的时间、路线通过，不得在保护区停留。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_08700f950505_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "保护区外饲养的蜂群转地过程中确需借道通过保护区的" && !excepted && true then some "应当经过尼勒克县农业农村主管部门批准，经采取预防措施后按照指定的时间、路线通过，不得在保护区停留" else none
theorem rule_08700f950505_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_08700f950505_20 s c e stage).isSome = true ↔
    s = true ∧ c "保护区外饲养的蜂群转地过程中确需借道通过保护区的" = true ∧ e = false := by
  simp [check_08700f950505_20, and_assoc, apply_ite Option.isSome]
example : check_08700f950505_20 true (fun _ => true) false 0 = some "应当经过尼勒克县农业农村主管部门批准，经采取预防措施后按照指定的时间、路线通过，不得在保护区停留" := rfl
example : check_08700f950505_20 true (fun _ => false) false 0 = none := rfl
example : check_08700f950505_20 true (fun _ => true) true 0 = none := rfl
example : check_08700f950505_20 false (fun _ => true) false 1 = none := rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第十六条（节选）　因建立保护点（小区）使原有林地、草原承包经营权人、使用权人经济收入减少的，自治州人民政府、地区行署、县（市）人民政府给予适当补偿。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_11aac358acc0_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因建立保护点（小区）使原有林地、草原承包经营权人、使用权人经济收入减少的" && !excepted && true then some "自治州人民政府、地区行署、县（市）人民政府给予适当补偿" else none
theorem rule_11aac358acc0_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_11aac358acc0_16 s c e stage).isSome = true ↔
    s = true ∧ c "因建立保护点（小区）使原有林地、草原承包经营权人、使用权人经济收入减少的" = true ∧ e = false := by
  simp [check_11aac358acc0_16, and_assoc, apply_ite Option.isSome]
example : check_11aac358acc0_16 true (fun _ => true) false 0 = some "自治州人民政府、地区行署、县（市）人民政府给予适当补偿" := rfl
example : check_11aac358acc0_16 true (fun _ => false) false 0 = none := rfl
example : check_11aac358acc0_16 true (fun _ => true) true 0 = none := rfl
example : check_11aac358acc0_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
