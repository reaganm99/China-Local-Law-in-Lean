import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第三十三条（节选）　国家机关工作人员滥用职权、玩忽职守、徇私舞弊，侵害企业合法权益的，由其所在单位或者上级主管部门予以行政处分;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e5b6c16f48c5_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家机关工作人员滥用职权、玩忽职守、徇私舞弊，侵害企业合法权益的" && !excepted && true then some "由其所在单位或者上级主管部门予以行政处分" else none
theorem rule_e5b6c16f48c5_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e5b6c16f48c5_33 s c e stage).isSome = true ↔
    s = true ∧ c "国家机关工作人员滥用职权、玩忽职守、徇私舞弊，侵害企业合法权益的" = true ∧ e = false := by
  simp [check_e5b6c16f48c5_33, and_assoc, apply_ite Option.isSome]
example : check_e5b6c16f48c5_33 true (fun _ => true) false 0 = some "由其所在单位或者上级主管部门予以行政处分" := rfl
example : check_e5b6c16f48c5_33 true (fun _ => false) false 0 = none := rfl
example : check_e5b6c16f48c5_33 true (fun _ => true) true 0 = none := rfl
example : check_e5b6c16f48c5_33 false (fun _ => true) false 1 = none := rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第五条（节选）　已经制定的地方性法规和市政府规章，涉及前款规定事项范围以外的，继续有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f42f8f9dbd44_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已经制定的地方性法规和市政府规章，涉及前款规定事项范围以外的" && !excepted && true then some "继续有效" else none
theorem rule_f42f8f9dbd44_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f42f8f9dbd44_5 s c e stage).isSome = true ↔
    s = true ∧ c "已经制定的地方性法规和市政府规章，涉及前款规定事项范围以外的" = true ∧ e = false := by
  simp [check_f42f8f9dbd44_5, and_assoc, apply_ite Option.isSome]
example : check_f42f8f9dbd44_5 true (fun _ => true) false 0 = some "继续有效" := rfl
example : check_f42f8f9dbd44_5 true (fun _ => false) false 0 = none := rfl
example : check_f42f8f9dbd44_5 true (fun _ => true) true 0 = none := rfl
example : check_f42f8f9dbd44_5 false (fun _ => true) false 1 = none := rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第三十三条（节选）　用户半年内月度平均小时用水量三次超过其结算水表常用流量或三次低于最小流量时，供水单位可更正结算水表口径。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8f7c494d0a49_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "用户半年内月度平均小时用水量三次超过其结算水表常用流量或三次低于最小流量时" && !excepted && (stage == 2) then some "供水单位可更正结算水表口径" else none
theorem rule_8f7c494d0a49_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8f7c494d0a49_33 s c e stage).isSome = true ↔
    s = true ∧ c "用户半年内月度平均小时用水量三次超过其结算水表常用流量或三次低于最小流量时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_8f7c494d0a49_33, and_assoc, apply_ite Option.isSome]
example : check_8f7c494d0a49_33 true (fun _ => true) false 2 = some "供水单位可更正结算水表口径" := rfl
example : check_8f7c494d0a49_33 true (fun _ => false) false 2 = none := rfl
example : check_8f7c494d0a49_33 true (fun _ => true) true 2 = none := rfl
example : check_8f7c494d0a49_33 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
