import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第十六条（节选）　单位撤销、解散或者破产欠缴职工住房公积金本息的，比照所欠职工工资优先的原则予以偿还，缴入住房公积金专户。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ea5e7686920_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "单位撤销、解散或者破产欠缴职工住房公积金本息的" && !excepted && true then some "比照所欠职工工资优先的原则予以偿还，缴入住房公积金专户" else none
theorem rule_6ea5e7686920_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ea5e7686920_16 s c e stage).isSome = true ↔
    s = true ∧ c "单位撤销、解散或者破产欠缴职工住房公积金本息的" = true ∧ e = false := by
  simp [check_6ea5e7686920_16, and_assoc, apply_ite Option.isSome]
example : check_6ea5e7686920_16 true (fun _ => true) false 0 = some "比照所欠职工工资优先的原则予以偿还，缴入住房公积金专户" := rfl
example : check_6ea5e7686920_16 true (fun _ => false) false 0 = none := rfl
example : check_6ea5e7686920_16 true (fun _ => true) true 0 = none := rfl
example : check_6ea5e7686920_16 false (fun _ => true) false 1 = none := rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第三十三条（节选）　因规划、建设等原因，占用、改建城市排水设施的，应当按照管理权限，由市或者区城市建设管理部门会同有关部门，对规划设计方案进行审核。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e391dbe112de_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因规划、建设等原因，占用、改建城市排水设施的" && !excepted && true then some "应当按照管理权限，由市或者区城市建设管理部门会同有关部门，对规划设计方案进行审核" else none
theorem rule_e391dbe112de_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e391dbe112de_33 s c e stage).isSome = true ↔
    s = true ∧ c "因规划、建设等原因，占用、改建城市排水设施的" = true ∧ e = false := by
  simp [check_e391dbe112de_33, and_assoc, apply_ite Option.isSome]
example : check_e391dbe112de_33 true (fun _ => true) false 0 = some "应当按照管理权限，由市或者区城市建设管理部门会同有关部门，对规划设计方案进行审核" := rfl
example : check_e391dbe112de_33 true (fun _ => false) false 0 = none := rfl
example : check_e391dbe112de_33 true (fun _ => true) true 0 = none := rfl
example : check_e391dbe112de_33 false (fun _ => true) false 1 = none := rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第二十三条（节选）　故障暂时难以排除的，将解决方案书面通知电梯使用单位，并告知电梯使用单位在故障排除前停止使用电梯。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_14b30ad9922a_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "故障暂时难以排除的" && !excepted && true then some "将解决方案书面通知电梯使用单位，并告知电梯使用单位在故障排除前停止使用电梯" else none
theorem rule_14b30ad9922a_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_14b30ad9922a_23 s c e stage).isSome = true ↔
    s = true ∧ c "故障暂时难以排除的" = true ∧ e = false := by
  simp [check_14b30ad9922a_23, and_assoc, apply_ite Option.isSome]
example : check_14b30ad9922a_23 true (fun _ => true) false 0 = some "将解决方案书面通知电梯使用单位，并告知电梯使用单位在故障排除前停止使用电梯" := rfl
example : check_14b30ad9922a_23 true (fun _ => false) false 0 = none := rfl
example : check_14b30ad9922a_23 true (fun _ => true) true 0 = none := rfl
example : check_14b30ad9922a_23 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
