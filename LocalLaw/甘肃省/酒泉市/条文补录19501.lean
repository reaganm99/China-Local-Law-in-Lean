import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第五十条（节选）　采用修订形式对法规进行修改的，重新规定修订后的施行日期，并将修订后的法规文本重新公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c3732a083d8c_50 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "采用修订形式对法规进行修改的" && !excepted && true then some "重新规定修订后的施行日期，并将修订后的法规文本重新公布" else none
theorem rule_c3732a083d8c_50 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c3732a083d8c_50 s c e stage).isSome = true ↔
    s = true ∧ c "采用修订形式对法规进行修改的" = true ∧ e = false := by
  simp [check_c3732a083d8c_50, and_assoc, apply_ite Option.isSome]
example : check_c3732a083d8c_50 true (fun _ => true) false 0 = some "重新规定修订后的施行日期，并将修订后的法规文本重新公布" := rfl
example : check_c3732a083d8c_50 true (fun _ => false) false 0 = none := rfl
example : check_c3732a083d8c_50 true (fun _ => true) true 0 = none := rfl
example : check_c3732a083d8c_50 false (fun _ => true) false 1 = none := rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第五十九条（节选）　报送市人民代表大会常务委员会备案的政府规章，经审查，认为同宪法或者法律相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c3732a083d8c_59 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "报送市人民代表大会常务委员会备案的政府规章，经审查，认为同宪法或者法律相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" && !excepted && true then some "应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_c3732a083d8c_59 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c3732a083d8c_59 s c e stage).isSome = true ↔
    s = true ∧ c "报送市人民代表大会常务委员会备案的政府规章，经审查，认为同宪法或者法律相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" = true ∧ e = false := by
  simp [check_c3732a083d8c_59, and_assoc, apply_ite Option.isSome]
example : check_c3732a083d8c_59 true (fun _ => true) false 0 = some "应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_c3732a083d8c_59 true (fun _ => false) false 0 = none := rfl
example : check_c3732a083d8c_59 true (fun _ => true) true 0 = none := rfl
example : check_c3732a083d8c_59 false (fun _ => true) false 1 = none := rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六十二条（节选）　市人民代表大会法制委员会和有关的专门委员会、常务委员会工作机构经审查认为市人民政府规章同宪法或者法律相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c3732a083d8c_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会法制委员会和有关的专门委员会、常务委员会工作机构经审查认为市人民政府规章同宪法或者法律相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" && !excepted && true then some "应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_c3732a083d8c_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c3732a083d8c_62 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会法制委员会和有关的专门委员会、常务委员会工作机构经审查认为市人民政府规章同宪法或者法律相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" = true ∧ e = false := by
  simp [check_c3732a083d8c_62, and_assoc, apply_ite Option.isSome]
example : check_c3732a083d8c_62 true (fun _ => true) false 0 = some "应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_c3732a083d8c_62 true (fun _ => false) false 0 = none := rfl
example : check_c3732a083d8c_62 true (fun _ => true) true 0 = none := rfl
example : check_c3732a083d8c_62 false (fun _ => true) false 1 = none := rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六十三条（节选）　市人民代表大会有关的专门委员会和有关的专门委员会、常务委员会工作机构对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，有关人民代表大会常务委员会及时向全国人民代表大会常务委员会书面提出合宪性审查请求。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c3732a083d8c_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会有关的专门委员会和有关的专门委员会、常务委员会工作机构对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" && !excepted && true then some "有关人民代表大会常务委员会及时向全国人民代表大会常务委员会书面提出合宪性审查请求" else none
theorem rule_c3732a083d8c_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c3732a083d8c_63 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会有关的专门委员会和有关的专门委员会、常务委员会工作机构对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的" = true ∧ e = false := by
  simp [check_c3732a083d8c_63, and_assoc, apply_ite Option.isSome]
example : check_c3732a083d8c_63 true (fun _ => true) false 0 = some "有关人民代表大会常务委员会及时向全国人民代表大会常务委员会书面提出合宪性审查请求" := rfl
example : check_c3732a083d8c_63 true (fun _ => false) false 0 = none := rfl
example : check_c3732a083d8c_63 true (fun _ => true) true 0 = none := rfl
example : check_c3732a083d8c_63 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
