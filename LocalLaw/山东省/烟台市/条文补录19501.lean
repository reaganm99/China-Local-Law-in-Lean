import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第三十二条（节选）　涉及区分所有权房屋共有部分的费用，由房屋使用安全责任人按照约定承担，没有约定或者约定不明确的，按照各自专有部分建筑面积占房屋建筑总面积的比例分摊承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_07aa9b60418a_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "涉及区分所有权房屋共有部分的费用，由房屋使用安全责任人按照约定承担，没有约定或者约定不明确的" && !excepted && true then some "按照各自专有部分建筑面积占房屋建筑总面积的比例分摊承担" else none
theorem rule_07aa9b60418a_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_07aa9b60418a_32 s c e stage).isSome = true ↔
    s = true ∧ c "涉及区分所有权房屋共有部分的费用，由房屋使用安全责任人按照约定承担，没有约定或者约定不明确的" = true ∧ e = false := by
  simp [check_07aa9b60418a_32, and_assoc, apply_ite Option.isSome]
example : check_07aa9b60418a_32 true (fun _ => true) false 0 = some "按照各自专有部分建筑面积占房屋建筑总面积的比例分摊承担" := rfl
example : check_07aa9b60418a_32 true (fun _ => false) false 0 = none := rfl
example : check_07aa9b60418a_32 true (fun _ => true) true 0 = none := rfl
example : check_07aa9b60418a_32 false (fun _ => true) false 1 = none := rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十三条（节选）　突发公共卫生事件发生时，积极配合政府及有关部门依法采取的征用、疏散、隔离、封锁等防控措施；
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b4325cb4e769_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "突发公共卫生事件发生时" && !excepted && (stage == 2) then some "积极配合政府及有关部门依法采取的征用、疏散、隔离、封锁等防控措施" else none
theorem rule_b4325cb4e769_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b4325cb4e769_23 s c e stage).isSome = true ↔
    s = true ∧ c "突发公共卫生事件发生时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b4325cb4e769_23, and_assoc, apply_ite Option.isSome]
example : check_b4325cb4e769_23 true (fun _ => true) false 2 = some "积极配合政府及有关部门依法采取的征用、疏散、隔离、封锁等防控措施" := rfl
example : check_b4325cb4e769_23 true (fun _ => false) false 2 = none := rfl
example : check_b4325cb4e769_23 true (fun _ => true) true 2 = none := rfl
example : check_b4325cb4e769_23 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
