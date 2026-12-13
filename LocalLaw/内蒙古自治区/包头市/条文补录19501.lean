import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十四条（节选）　市人民代表大会选举的市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，以及市人民代表大会通过的专门委员会主任委员、委员等，在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d46332588422_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会选举的市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，以及市人民代表大会通过的专门委员会主任委员、委员等，在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_d46332588422_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d46332588422_54 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会选举的市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，以及市人民代表大会通过的专门委员会主任委员、委员等，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d46332588422_54, and_assoc, apply_ite Option.isSome]
example : check_d46332588422_54 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_d46332588422_54 true (fun _ => false) false 3 = none := rfl
example : check_d46332588422_54 true (fun _ => true) true 3 = none := rfl
example : check_d46332588422_54 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
