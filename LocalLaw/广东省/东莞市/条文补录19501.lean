import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第二十条（节选）　业主大会会议选举产生的业主委员会委员人数达到业主大会议事规则约定人数的，业主委员会成立。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0c0536d35958_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "业主大会会议选举产生的业主委员会委员人数达到业主大会议事规则约定人数的" && !excepted && true then some "业主委员会成立" else none
theorem rule_0c0536d35958_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0c0536d35958_20 s c e stage).isSome = true ↔
    s = true ∧ c "业主大会会议选举产生的业主委员会委员人数达到业主大会议事规则约定人数的" = true ∧ e = false := by
  simp [check_0c0536d35958_20, and_assoc, apply_ite Option.isSome]
example : check_0c0536d35958_20 true (fun _ => true) false 0 = some "业主委员会成立" := rfl
example : check_0c0536d35958_20 true (fun _ => false) false 0 = none := rfl
example : check_0c0536d35958_20 true (fun _ => true) true 0 = none := rfl
example : check_0c0536d35958_20 false (fun _ => true) false 1 = none := rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第五十七条（节选）　市住房城乡建设部门、其他有关部门或者镇人民政府（街道办事处）及其工作人员违反本条例的规定，未履行相关职责或者在工作中玩忽职守、滥用职权、徇私舞弊的，对有关责任人员依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0c0536d35958_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市住房城乡建设部门、其他有关部门或者镇人民政府（街道办事处）及其工作人员违反本条例的规定，未履行相关职责或者在工作中玩忽职守、滥用职权、徇私舞弊的" && !excepted && true then some "对有关责任人员依法给予处理" else none
theorem rule_0c0536d35958_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0c0536d35958_57 s c e stage).isSome = true ↔
    s = true ∧ c "市住房城乡建设部门、其他有关部门或者镇人民政府（街道办事处）及其工作人员违反本条例的规定，未履行相关职责或者在工作中玩忽职守、滥用职权、徇私舞弊的" = true ∧ e = false := by
  simp [check_0c0536d35958_57, and_assoc, apply_ite Option.isSome]
example : check_0c0536d35958_57 true (fun _ => true) false 0 = some "对有关责任人员依法给予处理" := rfl
example : check_0c0536d35958_57 true (fun _ => false) false 0 = none := rfl
example : check_0c0536d35958_57 true (fun _ => true) true 0 = none := rfl
example : check_0c0536d35958_57 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
