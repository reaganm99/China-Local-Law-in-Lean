import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，应当在市人民代表大会或者常务委员会审议表决两个月前，将地方性法规草案报送省人民代表大会法制委员会和常务委员会法制工作机构征询意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6a796ffe9ec2_61 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会及其常务委员会制定、修改和废止地方性法规，应当在市人民代表大会或者常务委员会审议表决两个月前" && !excepted && (stage == 1) then some "将地方性法规草案报送省人民代表大会法制委员会和常务委员会法制工作机构征询意见" else none
theorem rule_6a796ffe9ec2_61 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6a796ffe9ec2_61 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会及其常务委员会制定、修改和废止地方性法规，应当在市人民代表大会或者常务委员会审议表决两个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_6a796ffe9ec2_61, and_assoc, apply_ite Option.isSome]
example : check_6a796ffe9ec2_61 true (fun _ => true) false 1 = some "将地方性法规草案报送省人民代表大会法制委员会和常务委员会法制工作机构征询意见" := rfl
example : check_6a796ffe9ec2_61 true (fun _ => false) false 1 = none := rfl
example : check_6a796ffe9ec2_61 true (fun _ => true) true 1 = none := rfl
example : check_6a796ffe9ec2_61 true (fun _ => true) false 0 = none := rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第七十条（节选）　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第六十九条规定，向市人民政府提出审查意见，市人民政府按照所提意见对其制定的规章进行修改或者废止的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6a796ffe9ec2_70 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第六十九条规定，向市人民政府提出审查意见，市人民政府按照所提意见对其制定的规章进行修改或者废止的" && !excepted && true then some "审查终止" else none
theorem rule_6a796ffe9ec2_70 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6a796ffe9ec2_70 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第六十九条规定，向市人民政府提出审查意见，市人民政府按照所提意见对其制定的规章进行修改或者废止的" = true ∧ e = false := by
  simp [check_6a796ffe9ec2_70, and_assoc, apply_ite Option.isSome]
example : check_6a796ffe9ec2_70 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_6a796ffe9ec2_70 true (fun _ => false) false 0 = none := rfl
example : check_6a796ffe9ec2_70 true (fun _ => true) true 0 = none := rfl
example : check_6a796ffe9ec2_70 false (fun _ => true) false 1 = none := rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第七十一条（节选）　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为市人民政府制定的规章同宪法、法律、行政法规和本省、市的地方性法规相抵触，或者存在其他合法性问题需要修改或者废止，而市人民政府不予修改或者废止的，应当向主任会议提出修改、废止或者撤销的建议、议案，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6a796ffe9ec2_71 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为市人民政府制定的规章同宪法、法律、行政法规和本省、市的地方性法规相抵触，或者存在其他合法性问题需要修改或者废止，而市人民政府不予修改或者废止的" && !excepted && true then some "应当向主任会议提出修改、废止或者撤销的建议、议案，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_6a796ffe9ec2_71 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6a796ffe9ec2_71 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为市人民政府制定的规章同宪法、法律、行政法规和本省、市的地方性法规相抵触，或者存在其他合法性问题需要修改或者废止，而市人民政府不予修改或者废止的" = true ∧ e = false := by
  simp [check_6a796ffe9ec2_71, and_assoc, apply_ite Option.isSome]
example : check_6a796ffe9ec2_71 true (fun _ => true) false 0 = some "应当向主任会议提出修改、废止或者撤销的建议、议案，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_6a796ffe9ec2_71 true (fun _ => false) false 0 = none := rfl
example : check_6a796ffe9ec2_71 true (fun _ => true) true 0 = none := rfl
example : check_6a796ffe9ec2_71 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
