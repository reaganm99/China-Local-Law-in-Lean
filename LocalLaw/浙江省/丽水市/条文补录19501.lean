import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第三十条（节选）　有关行政部门、大窑龙泉窑遗址保护机构及其工作人员，在保护工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员或其他直接责任人员依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_81adc6cd3826_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有关行政部门、大窑龙泉窑遗址保护机构及其工作人员，在保护工作中滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "对负有责任的主管人员或其他直接责任人员依法给予处理" else none
theorem rule_81adc6cd3826_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_81adc6cd3826_30 s c e stage).isSome = true ↔
    s = true ∧ c "有关行政部门、大窑龙泉窑遗址保护机构及其工作人员，在保护工作中滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_81adc6cd3826_30, and_assoc, apply_ite Option.isSome]
example : check_81adc6cd3826_30 true (fun _ => true) false 0 = some "对负有责任的主管人员或其他直接责任人员依法给予处理" := rfl
example : check_81adc6cd3826_30 true (fun _ => false) false 0 = none := rfl
example : check_81adc6cd3826_30 true (fun _ => true) true 0 = none := rfl
example : check_81adc6cd3826_30 false (fun _ => true) false 1 = none := rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第九条（节选）　鼓励基层群众性自治组织、业主委员会、行业协会在组织制定社区公约、村规民约、管理规约、行业协会章程时，对文明行为相关内容进行约定，引导成员共同遵守。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7526da03158f_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "鼓励基层群众性自治组织、业主委员会、行业协会在组织制定社区公约、村规民约、管理规约、行业协会章程时" && !excepted && (stage == 2) then some "对文明行为相关内容进行约定，引导成员共同遵守" else none
theorem rule_7526da03158f_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7526da03158f_9 s c e stage).isSome = true ↔
    s = true ∧ c "鼓励基层群众性自治组织、业主委员会、行业协会在组织制定社区公约、村规民约、管理规约、行业协会章程时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7526da03158f_9, and_assoc, apply_ite Option.isSome]
example : check_7526da03158f_9 true (fun _ => true) false 2 = some "对文明行为相关内容进行约定，引导成员共同遵守" := rfl
example : check_7526da03158f_9 true (fun _ => false) false 2 = none := rfl
example : check_7526da03158f_9 true (fun _ => true) true 2 = none := rfl
example : check_7526da03158f_9 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
