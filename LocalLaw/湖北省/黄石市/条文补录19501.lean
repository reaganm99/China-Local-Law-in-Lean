import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第九条（节选）　房屋所有权人下落不明或者房屋权属不清的，房屋实际使用人或者管理人视为房屋安全责任人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_706422380809_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房屋所有权人下落不明或者房屋权属不清的" && !excepted && true then some "房屋实际使用人或者管理人视为房屋安全责任人" else none
theorem rule_706422380809_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_706422380809_9 s c e stage).isSome = true ↔
    s = true ∧ c "房屋所有权人下落不明或者房屋权属不清的" = true ∧ e = false := by
  simp [check_706422380809_9, and_assoc, apply_ite Option.isSome]
example : check_706422380809_9 true (fun _ => true) false 0 = some "房屋实际使用人或者管理人视为房屋安全责任人" := rfl
example : check_706422380809_9 true (fun _ => false) false 0 = none := rfl
example : check_706422380809_9 true (fun _ => true) true 0 = none := rfl
example : check_706422380809_9 false (fun _ => true) false 1 = none := rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第四十一条（节选）　因违反本条例规定应当受到行政罚款处罚，违法行为人自愿参加社会服务的，有关执法单位可以安排其参加相应的社会服务，并根据违法行为人完成社会服务情况，从轻、减轻或者免予对违法行为人的罚款处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c5c7a528b6c9_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因违反本条例规定应当受到行政罚款处罚，违法行为人自愿参加社会服务的" && !excepted && true then some "有关执法单位可以安排其参加相应的社会服务，并根据违法行为人完成社会服务情况，从轻、减轻或者免予对违法行为人的罚款处罚" else none
theorem rule_c5c7a528b6c9_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c5c7a528b6c9_41 s c e stage).isSome = true ↔
    s = true ∧ c "因违反本条例规定应当受到行政罚款处罚，违法行为人自愿参加社会服务的" = true ∧ e = false := by
  simp [check_c5c7a528b6c9_41, and_assoc, apply_ite Option.isSome]
example : check_c5c7a528b6c9_41 true (fun _ => true) false 0 = some "有关执法单位可以安排其参加相应的社会服务，并根据违法行为人完成社会服务情况，从轻、减轻或者免予对违法行为人的罚款处罚" := rfl
example : check_c5c7a528b6c9_41 true (fun _ => false) false 0 = none := rfl
example : check_c5c7a528b6c9_41 true (fun _ => true) true 0 = none := rfl
example : check_c5c7a528b6c9_41 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
