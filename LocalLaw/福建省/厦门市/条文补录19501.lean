import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十二条（节选）　法制委员会或者有关专门委员会、常务委员会工作机构审查认为规章同宪法、法律、行政法规和本省、市法规相抵触或者存在合法性问题而市人民政府不予修改或者废止的，应当向常务委员会提出书面审查意见和予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1da5582e4105_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法制委员会或者有关专门委员会、常务委员会工作机构审查认为规章同宪法、法律、行政法规和本省、市法规相抵触或者存在合法性问题而市人民政府不予修改或者废止的" && !excepted && true then some "应当向常务委员会提出书面审查意见和予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议" else none
theorem rule_1da5582e4105_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1da5582e4105_62 s c e stage).isSome = true ↔
    s = true ∧ c "法制委员会或者有关专门委员会、常务委员会工作机构审查认为规章同宪法、法律、行政法规和本省、市法规相抵触或者存在合法性问题而市人民政府不予修改或者废止的" = true ∧ e = false := by
  simp [check_1da5582e4105_62, and_assoc, apply_ite Option.isSome]
example : check_1da5582e4105_62 true (fun _ => true) false 0 = some "应当向常务委员会提出书面审查意见和予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议" := rfl
example : check_1da5582e4105_62 true (fun _ => false) false 0 = none := rfl
example : check_1da5582e4105_62 true (fun _ => true) true 0 = none := rfl
example : check_1da5582e4105_62 false (fun _ => true) false 1 = none := rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第二十四条（节选）　履带车、铁轮车或者超重、超高、超长、超宽车辆需要在城市道路上行驶的，按照公安交通管理部门指定的时间、路线行驶。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_18b1a9e58074_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "履带车、铁轮车或者超重、超高、超长、超宽车辆需要在城市道路上行驶的" && !excepted && true then some "按照公安交通管理部门指定的时间、路线行驶" else none
theorem rule_18b1a9e58074_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_18b1a9e58074_24 s c e stage).isSome = true ↔
    s = true ∧ c "履带车、铁轮车或者超重、超高、超长、超宽车辆需要在城市道路上行驶的" = true ∧ e = false := by
  simp [check_18b1a9e58074_24, and_assoc, apply_ite Option.isSome]
example : check_18b1a9e58074_24 true (fun _ => true) false 0 = some "按照公安交通管理部门指定的时间、路线行驶" := rfl
example : check_18b1a9e58074_24 true (fun _ => false) false 0 = none := rfl
example : check_18b1a9e58074_24 true (fun _ => true) true 0 = none := rfl
example : check_18b1a9e58074_24 false (fun _ => true) false 1 = none := rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十九条（节选）　船舶载运危险货物进出港口或者在港口过境停留的，其承运人、货物所有人、船舶或者货物代理人应当事先向海事机构申报，由海事机构依法做出决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_476dde04e2fc_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "船舶载运危险货物进出港口或者在港口过境停留的" && !excepted && true then some "其承运人、货物所有人、船舶或者货物代理人应当事先向海事机构申报，由海事机构依法做出决定" else none
theorem rule_476dde04e2fc_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_476dde04e2fc_39 s c e stage).isSome = true ↔
    s = true ∧ c "船舶载运危险货物进出港口或者在港口过境停留的" = true ∧ e = false := by
  simp [check_476dde04e2fc_39, and_assoc, apply_ite Option.isSome]
example : check_476dde04e2fc_39 true (fun _ => true) false 0 = some "其承运人、货物所有人、船舶或者货物代理人应当事先向海事机构申报，由海事机构依法做出决定" := rfl
example : check_476dde04e2fc_39 true (fun _ => false) false 0 = none := rfl
example : check_476dde04e2fc_39 true (fun _ => true) true 0 = none := rfl
example : check_476dde04e2fc_39 false (fun _ => true) false 1 = none := rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第三十七条（节选）　利用物业共用部位、共用设施设备进行经营的，经营收益归全体业主所有。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_19c266686d9d_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用物业共用部位、共用设施设备进行经营的" && !excepted && true then some "经营收益归全体业主所有" else none
theorem rule_19c266686d9d_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_19c266686d9d_37 s c e stage).isSome = true ↔
    s = true ∧ c "利用物业共用部位、共用设施设备进行经营的" = true ∧ e = false := by
  simp [check_19c266686d9d_37, and_assoc, apply_ite Option.isSome]
example : check_19c266686d9d_37 true (fun _ => true) false 0 = some "经营收益归全体业主所有" := rfl
example : check_19c266686d9d_37 true (fun _ => false) false 0 = none := rfl
example : check_19c266686d9d_37 true (fun _ => true) true 0 = none := rfl
example : check_19c266686d9d_37 false (fun _ => true) false 1 = none := rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二十三条（节选）　风景名胜资源保护范围内经鉴定确定为具有历史文化和景观价值的建（构）筑物若需修缮、加固或者翻建的，应当按照“修旧如旧，保留原貌”的原则，由业主在规定的期限内修缮、加固或者翻建。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7f80dd1bf002_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "风景名胜资源保护范围内经鉴定确定为具有历史文化和景观价值的建（构）筑物若需修缮、加固或者翻建的" && !excepted && true then some "应当按照“修旧如旧，保留原貌”的原则，由业主在规定的期限内修缮、加固或者翻建" else none
theorem rule_7f80dd1bf002_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7f80dd1bf002_23 s c e stage).isSome = true ↔
    s = true ∧ c "风景名胜资源保护范围内经鉴定确定为具有历史文化和景观价值的建（构）筑物若需修缮、加固或者翻建的" = true ∧ e = false := by
  simp [check_7f80dd1bf002_23, and_assoc, apply_ite Option.isSome]
example : check_7f80dd1bf002_23 true (fun _ => true) false 0 = some "应当按照“修旧如旧，保留原貌”的原则，由业主在规定的期限内修缮、加固或者翻建" := rfl
example : check_7f80dd1bf002_23 true (fun _ => false) false 0 = none := rfl
example : check_7f80dd1bf002_23 true (fun _ => true) true 0 = none := rfl
example : check_7f80dd1bf002_23 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
