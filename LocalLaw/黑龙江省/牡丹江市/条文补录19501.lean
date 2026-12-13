import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十条（节选）　常务委员会举行会议时，市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人列席会议。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_10f051256158_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会举行会议时" && !excepted && (stage == 2) then some "市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人列席会议" else none
theorem rule_10f051256158_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_10f051256158_10 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会举行会议时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_10f051256158_10, and_assoc, apply_ite Option.isSome]
example : check_10f051256158_10 true (fun _ => true) false 2 = some "市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人列席会议" := rfl
example : check_10f051256158_10 true (fun _ => false) false 2 = none := rfl
example : check_10f051256158_10 true (fun _ => true) true 2 = none := rfl
example : check_10f051256158_10 true (fun _ => true) false 0 = none := rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第十七条（节选）　符合法定情形的，街道办事处、乡镇人民政府负责依法组建物业管理委员会。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e0f78c6b535f_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "符合法定情形的" && !excepted && true then some "街道办事处、乡镇人民政府负责依法组建物业管理委员会" else none
theorem rule_e0f78c6b535f_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e0f78c6b535f_17 s c e stage).isSome = true ↔
    s = true ∧ c "符合法定情形的" = true ∧ e = false := by
  simp [check_e0f78c6b535f_17, and_assoc, apply_ite Option.isSome]
example : check_e0f78c6b535f_17 true (fun _ => true) false 0 = some "街道办事处、乡镇人民政府负责依法组建物业管理委员会" := rfl
example : check_e0f78c6b535f_17 true (fun _ => false) false 0 = none := rfl
example : check_e0f78c6b535f_17 true (fun _ => true) true 0 = none := rfl
example : check_e0f78c6b535f_17 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
