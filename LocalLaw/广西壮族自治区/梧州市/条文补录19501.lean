import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第十六条（节选）　提案人应当在提请市人民代表大会及其常务委员会会议审议法规案前，对法规案中有关执法主体的职责和权限划分做好协调工作；
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_611093d40eb6_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "提案人应当在提请市人民代表大会及其常务委员会会议审议法规案前" && !excepted && (stage == 1) then some "对法规案中有关执法主体的职责和权限划分做好协调工作" else none
theorem rule_611093d40eb6_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_611093d40eb6_16 s c e stage).isSome = true ↔
    s = true ∧ c "提案人应当在提请市人民代表大会及其常务委员会会议审议法规案前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_611093d40eb6_16, and_assoc, apply_ite Option.isSome]
example : check_611093d40eb6_16 true (fun _ => true) false 1 = some "对法规案中有关执法主体的职责和权限划分做好协调工作" := rfl
example : check_611093d40eb6_16 true (fun _ => false) false 1 = none := rfl
example : check_611093d40eb6_16 true (fun _ => true) true 1 = none := rfl
example : check_611093d40eb6_16 true (fun _ => true) false 0 = none := rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十二条（节选）　法制委员会、有关的专门委员会、常务委员会法制工作机构根据本条例第六十一条规定，向制定机关提出审查意见，制定机关按照所提意见对人民政府规章进行修改或者废止的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_611093d40eb6_62 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法制委员会、有关的专门委员会、常务委员会法制工作机构根据本条例第六十一条规定，向制定机关提出审查意见，制定机关按照所提意见对人民政府规章进行修改或者废止的" && !excepted && true then some "审查终止" else none
theorem rule_611093d40eb6_62 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_611093d40eb6_62 s c e stage).isSome = true ↔
    s = true ∧ c "法制委员会、有关的专门委员会、常务委员会法制工作机构根据本条例第六十一条规定，向制定机关提出审查意见，制定机关按照所提意见对人民政府规章进行修改或者废止的" = true ∧ e = false := by
  simp [check_611093d40eb6_62, and_assoc, apply_ite Option.isSome]
example : check_611093d40eb6_62 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_611093d40eb6_62 true (fun _ => false) false 0 = none := rfl
example : check_611093d40eb6_62 true (fun _ => true) true 0 = none := rfl
example : check_611093d40eb6_62 false (fun _ => true) false 1 = none := rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十三条（节选）　有关的专门委员会和常务委员会法制工作机构经审查认为，本级人民政府规章同上位法相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_611093d40eb6_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有关的专门委员会和常务委员会法制工作机构经审查认为，本级人民政府规章同上位法相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" && !excepted && true then some "应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_611093d40eb6_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_611093d40eb6_63 s c e stage).isSome = true ↔
    s = true ∧ c "有关的专门委员会和常务委员会法制工作机构经审查认为，本级人民政府规章同上位法相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" = true ∧ e = false := by
  simp [check_611093d40eb6_63, and_assoc, apply_ite Option.isSome]
example : check_611093d40eb6_63 true (fun _ => true) false 0 = some "应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_611093d40eb6_63 true (fun _ => false) false 0 = none := rfl
example : check_611093d40eb6_63 true (fun _ => true) true 0 = none := rfl
example : check_611093d40eb6_63 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
