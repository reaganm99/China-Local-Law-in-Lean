import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第四十条（节选）　市人民代表大会及其常务委员会制定地方性法规，应当在拟审议通过一个月前，书面征求自治区人民代表大会有关专门委员会或者常务委员会有关工作机构的意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_68191288a642_40 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会及其常务委员会制定地方性法规，应当在拟审议通过一个月前" && !excepted && (stage == 1) then some "书面征求自治区人民代表大会有关专门委员会或者常务委员会有关工作机构的意见" else none
theorem rule_68191288a642_40 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_68191288a642_40 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会及其常务委员会制定地方性法规，应当在拟审议通过一个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_68191288a642_40, and_assoc, apply_ite Option.isSome]
example : check_68191288a642_40 true (fun _ => true) false 1 = some "书面征求自治区人民代表大会有关专门委员会或者常务委员会有关工作机构的意见" := rfl
example : check_68191288a642_40 true (fun _ => false) false 1 = none := rfl
example : check_68191288a642_40 true (fun _ => true) true 1 = none := rfl
example : check_68191288a642_40 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
