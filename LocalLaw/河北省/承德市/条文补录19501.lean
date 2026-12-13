import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第三十二条（节选）　行政执法人员和其他工作人员在村容村貌管理中滥用职权、玩忽职守、徇私舞弊等违反本条例规定的,由其上级行政机关责令限期改正、通报批评,对直接负责的主管人员和其他直接责任人员依法给予处分;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_463ffca66613_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政执法人员和其他工作人员在村容村貌管理中滥用职权、玩忽职守、徇私舞弊等违反本条例规定的" && !excepted && true then some "由其上级行政机关责令限期改正、通报批评,对直接负责的主管人员和其他直接责任人员依法给予处分" else none
theorem rule_463ffca66613_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_463ffca66613_32 s c e stage).isSome = true ↔
    s = true ∧ c "行政执法人员和其他工作人员在村容村貌管理中滥用职权、玩忽职守、徇私舞弊等违反本条例规定的" = true ∧ e = false := by
  simp [check_463ffca66613_32, and_assoc, apply_ite Option.isSome]
example : check_463ffca66613_32 true (fun _ => true) false 0 = some "由其上级行政机关责令限期改正、通报批评,对直接负责的主管人员和其他直接责任人员依法给予处分" := rfl
example : check_463ffca66613_32 true (fun _ => false) false 0 = none := rfl
example : check_463ffca66613_32 true (fun _ => true) true 0 = none := rfl
example : check_463ffca66613_32 false (fun _ => true) false 1 = none := rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第三十三条（节选）　侮辱、殴打村容村貌和环境卫生工作人员或者阻碍执法行为的,依法由公安机关给予处罚;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_463ffca66613_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "侮辱、殴打村容村貌和环境卫生工作人员或者阻碍执法行为的" && !excepted && true then some "依法由公安机关给予处罚" else none
theorem rule_463ffca66613_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_463ffca66613_33 s c e stage).isSome = true ↔
    s = true ∧ c "侮辱、殴打村容村貌和环境卫生工作人员或者阻碍执法行为的" = true ∧ e = false := by
  simp [check_463ffca66613_33, and_assoc, apply_ite Option.isSome]
example : check_463ffca66613_33 true (fun _ => true) false 0 = some "依法由公安机关给予处罚" := rfl
example : check_463ffca66613_33 true (fun _ => false) false 0 = none := rfl
example : check_463ffca66613_33 true (fun _ => true) true 0 = none := rfl
example : check_463ffca66613_33 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
