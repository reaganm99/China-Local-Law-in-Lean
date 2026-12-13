import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十八条（节选）　有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，对符合规定条件且勤勉尽责、未牟取私利、未造成重大损失或者社会负面影响的，依法予以免除责任或者减轻责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b18b82cdcd80_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，对符合规定条件且勤勉尽责、未牟取私利、未造成重大损失或者社会负面影响的" && !excepted && true then some "依法予以免除责任或者减轻责任" else none
theorem rule_b18b82cdcd80_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b18b82cdcd80_58 s c e stage).isSome = true ↔
    s = true ∧ c "有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，对符合规定条件且勤勉尽责、未牟取私利、未造成重大损失或者社会负面影响的" = true ∧ e = false := by
  simp [check_b18b82cdcd80_58, and_assoc, apply_ite Option.isSome]
example : check_b18b82cdcd80_58 true (fun _ => true) false 0 = some "依法予以免除责任或者减轻责任" := rfl
example : check_b18b82cdcd80_58 true (fun _ => false) false 0 = none := rfl
example : check_b18b82cdcd80_58 true (fun _ => true) true 0 = none := rfl
example : check_b18b82cdcd80_58 false (fun _ => true) false 1 = none := rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会制定的地方性法规，一般应当在拟提请审议通过的两个月前，将法规草案以及有关资料送省人民代表大会常务委员会征求意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d069e9d7b926_57 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会及其常务委员会制定的地方性法规，一般应当在拟提请审议通过的两个月前" && !excepted && (stage == 1) then some "将法规草案以及有关资料送省人民代表大会常务委员会征求意见" else none
theorem rule_d069e9d7b926_57 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d069e9d7b926_57 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会及其常务委员会制定的地方性法规，一般应当在拟提请审议通过的两个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_d069e9d7b926_57, and_assoc, apply_ite Option.isSome]
example : check_d069e9d7b926_57 true (fun _ => true) false 1 = some "将法规草案以及有关资料送省人民代表大会常务委员会征求意见" := rfl
example : check_d069e9d7b926_57 true (fun _ => false) false 1 = none := rfl
example : check_d069e9d7b926_57 true (fun _ => true) true 1 = none := rfl
example : check_d069e9d7b926_57 true (fun _ => true) false 0 = none := rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第三十一条（节选）　各级河长有下列行为之一的，由本级或者上级总河长进行提醒、约谈；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4aee7ae41467_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "各级河长有下列行为之一的" && !excepted && true then some "由本级或者上级总河长进行提醒、约谈" else none
theorem rule_4aee7ae41467_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4aee7ae41467_31 s c e stage).isSome = true ↔
    s = true ∧ c "各级河长有下列行为之一的" = true ∧ e = false := by
  simp [check_4aee7ae41467_31, and_assoc, apply_ite Option.isSome]
example : check_4aee7ae41467_31 true (fun _ => true) false 0 = some "由本级或者上级总河长进行提醒、约谈" := rfl
example : check_4aee7ae41467_31 true (fun _ => false) false 0 = none := rfl
example : check_4aee7ae41467_31 true (fun _ => true) true 0 = none := rfl
example : check_4aee7ae41467_31 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
