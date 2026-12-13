import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第二十二条（节选）　政府有关部门及其工作人员在万峰湖保护与发展工作中有玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法进行处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aa39033faa96_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "政府有关部门及其工作人员在万峰湖保护与发展工作中有玩忽职守、滥用职权、徇私舞弊行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法进行处理" else none
theorem rule_aa39033faa96_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aa39033faa96_22 s c e stage).isSome = true ↔
    s = true ∧ c "政府有关部门及其工作人员在万峰湖保护与发展工作中有玩忽职守、滥用职权、徇私舞弊行为的" = true ∧ e = false := by
  simp [check_aa39033faa96_22, and_assoc, apply_ite Option.isSome]
example : check_aa39033faa96_22 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法进行处理" := rfl
example : check_aa39033faa96_22 true (fun _ => false) false 0 = none := rfl
example : check_aa39033faa96_22 true (fun _ => true) true 0 = none := rfl
example : check_aa39033faa96_22 false (fun _ => true) false 1 = none := rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第五十四条（节选）　法制委员会、有关专门委员会、法制工作机构经审查认为自治州人民政府制定的规章同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规和自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_236d998a8ac7_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "法制委员会、有关专门委员会、法制工作机构经审查认为自治州人民政府制定的规章同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规和自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" && !excepted && true then some "应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" else none
theorem rule_236d998a8ac7_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_236d998a8ac7_54 s c e stage).isSome = true ↔
    s = true ∧ c "法制委员会、有关专门委员会、法制工作机构经审查认为自治州人民政府制定的规章同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规和自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的" = true ∧ e = false := by
  simp [check_236d998a8ac7_54, and_assoc, apply_ite Option.isSome]
example : check_236d998a8ac7_54 true (fun _ => true) false 0 = some "应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定" := rfl
example : check_236d998a8ac7_54 true (fun _ => false) false 0 = none := rfl
example : check_236d998a8ac7_54 true (fun _ => true) true 0 = none := rfl
example : check_236d998a8ac7_54 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
