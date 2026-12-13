import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十五条（节选）　市人大常委会在审议表决任免案时，按照先免职，后任命的顺序进行。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bf5276af94bf_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人大常委会在审议表决任免案时" && !excepted && (stage == 2) then some "按照先免职，后任命的顺序进行" else none
theorem rule_bf5276af94bf_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bf5276af94bf_15 s c e stage).isSome = true ↔
    s = true ∧ c "市人大常委会在审议表决任免案时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_bf5276af94bf_15, and_assoc, apply_ite Option.isSome]
example : check_bf5276af94bf_15 true (fun _ => true) false 2 = some "按照先免职，后任命的顺序进行" := rfl
example : check_bf5276af94bf_15 true (fun _ => false) false 2 = none := rfl
example : check_bf5276af94bf_15 true (fun _ => true) true 2 = none := rfl
example : check_bf5276af94bf_15 true (fun _ => true) false 0 = none := rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十八条（节选）　市人大常委会组成人员、市人大专委会组成人员的市人民代表大会代表职务被原选举单位罢免的，或其代表资格终止的，其担任的市人大常委会、市人大专委会的职务相应撤销或免除。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bf5276af94bf_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人大常委会组成人员、市人大专委会组成人员的市人民代表大会代表职务被原选举单位罢免的，或其代表资格终止的" && !excepted && true then some "其担任的市人大常委会、市人大专委会的职务相应撤销或免除" else none
theorem rule_bf5276af94bf_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bf5276af94bf_28 s c e stage).isSome = true ↔
    s = true ∧ c "市人大常委会组成人员、市人大专委会组成人员的市人民代表大会代表职务被原选举单位罢免的，或其代表资格终止的" = true ∧ e = false := by
  simp [check_bf5276af94bf_28, and_assoc, apply_ite Option.isSome]
example : check_bf5276af94bf_28 true (fun _ => true) false 0 = some "其担任的市人大常委会、市人大专委会的职务相应撤销或免除" := rfl
example : check_bf5276af94bf_28 true (fun _ => false) false 0 = none := rfl
example : check_bf5276af94bf_28 true (fun _ => true) true 0 = none := rfl
example : check_bf5276af94bf_28 false (fun _ => true) false 1 = none := rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第二十三条（节选）　残疾人出示本人残疾人证并驾驶符合本人准驾车型的车辆，在公共停车场残疾人专用停车位停放的，免收停车费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a19eb95e29a2_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "残疾人出示本人残疾人证并驾驶符合本人准驾车型的车辆，在公共停车场残疾人专用停车位停放的" && !excepted && true then some "免收停车费" else none
theorem rule_a19eb95e29a2_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a19eb95e29a2_23 s c e stage).isSome = true ↔
    s = true ∧ c "残疾人出示本人残疾人证并驾驶符合本人准驾车型的车辆，在公共停车场残疾人专用停车位停放的" = true ∧ e = false := by
  simp [check_a19eb95e29a2_23, and_assoc, apply_ite Option.isSome]
example : check_a19eb95e29a2_23 true (fun _ => true) false 0 = some "免收停车费" := rfl
example : check_a19eb95e29a2_23 true (fun _ => false) false 0 = none := rfl
example : check_a19eb95e29a2_23 true (fun _ => true) true 0 = none := rfl
example : check_a19eb95e29a2_23 false (fun _ => true) false 1 = none := rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十二条（节选）　建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主、业主大会决定选聘新物业服务人，且签订的物业服务合同生效的，前期物业服务合同终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ce3c5d2fad8_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主、业主大会决定选聘新物业服务人，且签订的物业服务合同生效的" && !excepted && true then some "前期物业服务合同终止" else none
theorem rule_6ce3c5d2fad8_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ce3c5d2fad8_42 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主、业主大会决定选聘新物业服务人，且签订的物业服务合同生效的" = true ∧ e = false := by
  simp [check_6ce3c5d2fad8_42, and_assoc, apply_ite Option.isSome]
example : check_6ce3c5d2fad8_42 true (fun _ => true) false 0 = some "前期物业服务合同终止" := rfl
example : check_6ce3c5d2fad8_42 true (fun _ => false) false 0 = none := rfl
example : check_6ce3c5d2fad8_42 true (fun _ => true) true 0 = none := rfl
example : check_6ce3c5d2fad8_42 false (fun _ => true) false 1 = none := rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七十八条（节选）　自建住宅小区、老旧住宅小区需要实施物业服务管理的，由街道办事处、乡镇人民政府、居民委员会征求业主意见后，确定物业服务区域，成立业主大会，由业主大会决定选聘物业服务人提供物业管理服务，也可由业主自行管理物业。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ce3c5d2fad8_78 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "自建住宅小区、老旧住宅小区需要实施物业服务管理的，由街道办事处、乡镇人民政府、居民委员会征求业主意见后" && !excepted && (stage == 3) then some "确定物业服务区域，成立业主大会，由业主大会决定选聘物业服务人提供物业管理服务，也可由业主自行管理物业" else none
theorem rule_6ce3c5d2fad8_78 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ce3c5d2fad8_78 s c e stage).isSome = true ↔
    s = true ∧ c "自建住宅小区、老旧住宅小区需要实施物业服务管理的，由街道办事处、乡镇人民政府、居民委员会征求业主意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_6ce3c5d2fad8_78, and_assoc, apply_ite Option.isSome]
example : check_6ce3c5d2fad8_78 true (fun _ => true) false 3 = some "确定物业服务区域，成立业主大会，由业主大会决定选聘物业服务人提供物业管理服务，也可由业主自行管理物业" := rfl
example : check_6ce3c5d2fad8_78 true (fun _ => false) false 3 = none := rfl
example : check_6ce3c5d2fad8_78 true (fun _ => true) true 3 = none := rfl
example : check_6ce3c5d2fad8_78 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
