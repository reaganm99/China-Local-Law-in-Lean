import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第五十五条（节选）　地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的，提请市人民代表大会会议审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_de3dc0281809_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的" && !excepted && true then some "提请市人民代表大会会议审议" else none
theorem rule_de3dc0281809_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_de3dc0281809_55 s c e stage).isSome = true ↔
    s = true ∧ c "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的" = true ∧ e = false := by
  simp [check_de3dc0281809_55, and_assoc, apply_ite Option.isSome]
example : check_de3dc0281809_55 true (fun _ => true) false 0 = some "提请市人民代表大会会议审议" := rfl
example : check_de3dc0281809_55 true (fun _ => false) false 0 = none := rfl
example : check_de3dc0281809_55 true (fun _ => true) true 0 = none := rfl
example : check_de3dc0281809_55 false (fun _ => true) false 1 = none := rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第十一条（节选）　发生医疗纠纷时，通过合法途径、方法和程序处理。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_381d90849260_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生医疗纠纷时" && !excepted && (stage == 2) then some "通过合法途径、方法和程序处理" else none
theorem rule_381d90849260_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_381d90849260_11 s c e stage).isSome = true ↔
    s = true ∧ c "发生医疗纠纷时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_381d90849260_11, and_assoc, apply_ite Option.isSome]
example : check_381d90849260_11 true (fun _ => true) false 2 = some "通过合法途径、方法和程序处理" := rfl
example : check_381d90849260_11 true (fun _ => false) false 2 = none := rfl
example : check_381d90849260_11 true (fun _ => true) true 2 = none := rfl
example : check_381d90849260_11 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
