import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《长治市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
原文节选
第七条（节选）　对举报经查证属实的，给予举报人奖励。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_59d2ef7b74be_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对举报经查证属实的" && !excepted && true then some "给予举报人奖励" else none
theorem rule_59d2ef7b74be_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_59d2ef7b74be_7 s c e stage).isSome = true ↔
    s = true ∧ c "对举报经查证属实的" = true ∧ e = false := by
  simp [check_59d2ef7b74be_7, and_assoc, apply_ite Option.isSome]
example : check_59d2ef7b74be_7 true (fun _ => true) false 0 = some "给予举报人奖励" := rfl
example : check_59d2ef7b74be_7 true (fun _ => false) false 0 = none := rfl
example : check_59d2ef7b74be_7 true (fun _ => true) true 0 = none := rfl
example : check_59d2ef7b74be_7 false (fun _ => true) false 1 = none := rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十九条（节选）　因见义勇为牺牲的，由县（区）、市人民政府按照《革命烈士褒扬条例》的有关规定逐级审核，报省人民政府批准为烈士后，其遗属享受国家和省规定的抚恤、优待。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_510a1c28f8af_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "因见义勇为牺牲的，由县（区）、市人民政府按照《革命烈士褒扬条例》的有关规定逐级审核，报省人民政府批准为烈士后" && !excepted && (stage == 3) then some "其遗属享受国家和省规定的抚恤、优待" else none
theorem rule_510a1c28f8af_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_510a1c28f8af_29 s c e stage).isSome = true ↔
    s = true ∧ c "因见义勇为牺牲的，由县（区）、市人民政府按照《革命烈士褒扬条例》的有关规定逐级审核，报省人民政府批准为烈士后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_510a1c28f8af_29, and_assoc, apply_ite Option.isSome]
example : check_510a1c28f8af_29 true (fun _ => true) false 3 = some "其遗属享受国家和省规定的抚恤、优待" := rfl
example : check_510a1c28f8af_29 true (fun _ => false) false 3 = none := rfl
example : check_510a1c28f8af_29 true (fun _ => true) true 3 = none := rfl
example : check_510a1c28f8af_29 true (fun _ => true) false 0 = none := rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第四十一条（节选）　因见义勇为造成第三人财产损失，依法应当承担赔偿责任的，由见义勇为专项资金给予适当经济补助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_510a1c28f8af_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因见义勇为造成第三人财产损失，依法应当承担赔偿责任的" && !excepted && true then some "由见义勇为专项资金给予适当经济补助" else none
theorem rule_510a1c28f8af_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_510a1c28f8af_41 s c e stage).isSome = true ↔
    s = true ∧ c "因见义勇为造成第三人财产损失，依法应当承担赔偿责任的" = true ∧ e = false := by
  simp [check_510a1c28f8af_41, and_assoc, apply_ite Option.isSome]
example : check_510a1c28f8af_41 true (fun _ => true) false 0 = some "由见义勇为专项资金给予适当经济补助" := rfl
example : check_510a1c28f8af_41 true (fun _ => false) false 0 = none := rfl
example : check_510a1c28f8af_41 true (fun _ => true) true 0 = none := rfl
example : check_510a1c28f8af_41 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
