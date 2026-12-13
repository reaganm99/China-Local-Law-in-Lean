import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十四条（节选）　市监察委员会、市中级人民法院、市人民检察院或者县（市、区）人民代表大会常务委员会认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规的规定相抵触，或者存在其他合法性问题的，可以向常务委员会书面提出进行审查的要求，由常务委员会法制工作机构接收登记，交有关的专门委员会和常务委员会工作机构进行审查、提出意见，并同步开展审查。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b25cd94db11_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市监察委员会、市中级人民法院、市人民检察院或者县（市、区）人民代表大会常务委员会认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规的规定相抵触，或者存在其他合法性问题的" && !excepted && true then some "可以向常务委员会书面提出进行审查的要求，由常务委员会法制工作机构接收登记，交有关的专门委员会和常务委员会工作机构进行审查、提出意见，并同步开展审查" else none
theorem rule_2b25cd94db11_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b25cd94db11_54 s c e stage).isSome = true ↔
    s = true ∧ c "市监察委员会、市中级人民法院、市人民检察院或者县（市、区）人民代表大会常务委员会认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规的规定相抵触，或者存在其他合法性问题的" = true ∧ e = false := by
  simp [check_2b25cd94db11_54, and_assoc, apply_ite Option.isSome]
example : check_2b25cd94db11_54 true (fun _ => true) false 0 = some "可以向常务委员会书面提出进行审查的要求，由常务委员会法制工作机构接收登记，交有关的专门委员会和常务委员会工作机构进行审查、提出意见，并同步开展审查" := rfl
example : check_2b25cd94db11_54 true (fun _ => false) false 0 = none := rfl
example : check_2b25cd94db11_54 true (fun _ => true) true 0 = none := rfl
example : check_2b25cd94db11_54 false (fun _ => true) false 1 = none := rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十七条（节选）　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第五十六条规定，向制定机关提出审查意见，制定机关按照所提意见对其制定的规章进行修改或者废止的，审查终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b25cd94db11_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第五十六条规定，向制定机关提出审查意见，制定机关按照所提意见对其制定的规章进行修改或者废止的" && !excepted && true then some "审查终止" else none
theorem rule_2b25cd94db11_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b25cd94db11_57 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构根据本条例第五十六条规定，向制定机关提出审查意见，制定机关按照所提意见对其制定的规章进行修改或者废止的" = true ∧ e = false := by
  simp [check_2b25cd94db11_57, and_assoc, apply_ite Option.isSome]
example : check_2b25cd94db11_57 true (fun _ => true) false 0 = some "审查终止" := rfl
example : check_2b25cd94db11_57 true (fun _ => false) false 0 = none := rfl
example : check_2b25cd94db11_57 true (fun _ => true) true 0 = none := rfl
example : check_2b25cd94db11_57 false (fun _ => true) false 1 = none := rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十八条（节选）　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规相抵触的，或者存在其他合法性问题的需要修改或者废止，而制定机关不予修改或者废止的，应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2b25cd94db11_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规相抵触的，或者存在其他合法性问题的需要修改或者废止，而制定机关不予修改或者废止的" && !excepted && true then some "应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_2b25cd94db11_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2b25cd94db11_58 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构经审查认为市人民政府制定的规章同宪法、法律、行政法规、本省地方性法规以及省人民政府规章、本市地方性法规相抵触的，或者存在其他合法性问题的需要修改或者废止，而制定机关不予修改或者废止的" = true ∧ e = false := by
  simp [check_2b25cd94db11_58, and_assoc, apply_ite Option.isSome]
example : check_2b25cd94db11_58 true (fun _ => true) false 0 = some "应当向常务委员会主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_2b25cd94db11_58 true (fun _ => false) false 0 = none := rfl
example : check_2b25cd94db11_58 true (fun _ => true) true 0 = none := rfl
example : check_2b25cd94db11_58 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
