import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，将该法规草案修改稿报送自治区人民代表大会法制委员会征求意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c9885e79679d_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前" && !excepted && (stage == 1) then some "将该法规草案修改稿报送自治区人民代表大会法制委员会征求意见" else none
theorem rule_c9885e79679d_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c9885e79679d_48 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_c9885e79679d_48, and_assoc, apply_ite Option.isSome]
example : check_c9885e79679d_48 true (fun _ => true) false 1 = some "将该法规草案修改稿报送自治区人民代表大会法制委员会征求意见" := rfl
example : check_c9885e79679d_48 true (fun _ => false) false 1 = none := rfl
example : check_c9885e79679d_48 true (fun _ => true) true 1 = none := rfl
example : check_c9885e79679d_48 true (fun _ => true) false 0 = none := rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十三条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，提案人认为必须制定该法规的，一年后可以重新提出，由主席团或者主任会议决定是否列入会议议程。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c9885e79679d_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，提案人认为必须制定该法规的" && !excepted && true then some "一年后可以重新提出，由主席团或者主任会议决定是否列入会议议程" else none
theorem rule_c9885e79679d_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c9885e79679d_63 s c e stage).isSome = true ↔
    s = true ∧ c "交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，提案人认为必须制定该法规的" = true ∧ e = false := by
  simp [check_c9885e79679d_63, and_assoc, apply_ite Option.isSome]
example : check_c9885e79679d_63 true (fun _ => true) false 0 = some "一年后可以重新提出，由主席团或者主任会议决定是否列入会议议程" := rfl
example : check_c9885e79679d_63 true (fun _ => false) false 0 = none := rfl
example : check_c9885e79679d_63 true (fun _ => true) true 0 = none := rfl
example : check_c9885e79679d_63 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
