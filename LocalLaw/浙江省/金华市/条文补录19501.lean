import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第二十八条（节选）　养犬人违反本规定，一年内被处罚三次以上的，或者被没收犬只的，自最后一次行政处罚作出之日起三年内不予办理养犬登记。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4b009fa80391_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "养犬人违反本规定，一年内被处罚三次以上的，或者被没收犬只的" && !excepted && true then some "自最后一次行政处罚作出之日起三年内不予办理养犬登记" else none
theorem rule_4b009fa80391_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4b009fa80391_28 s c e stage).isSome = true ↔
    s = true ∧ c "养犬人违反本规定，一年内被处罚三次以上的，或者被没收犬只的" = true ∧ e = false := by
  simp [check_4b009fa80391_28, and_assoc, apply_ite Option.isSome]
example : check_4b009fa80391_28 true (fun _ => true) false 0 = some "自最后一次行政处罚作出之日起三年内不予办理养犬登记" := rfl
example : check_4b009fa80391_28 true (fun _ => false) false 0 = none := rfl
example : check_4b009fa80391_28 true (fun _ => true) true 0 = none := rfl
example : check_4b009fa80391_28 false (fun _ => true) false 1 = none := rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十六条（节选）　地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的，提请市人民代表大会审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9b09218cc756_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的" && !excepted && true then some "提请市人民代表大会审议" else none
theorem rule_9b09218cc756_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9b09218cc756_46 s c e stage).isSome = true ↔
    s = true ∧ c "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的" = true ∧ e = false := by
  simp [check_9b09218cc756_46, and_assoc, apply_ite Option.isSome]
example : check_9b09218cc756_46 true (fun _ => true) false 0 = some "提请市人民代表大会审议" := rfl
example : check_9b09218cc756_46 true (fun _ => false) false 0 = none := rfl
example : check_9b09218cc756_46 true (fun _ => true) true 0 = none := rfl
example : check_9b09218cc756_46 false (fun _ => true) false 1 = none := rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第三十条（节选）　毕业生从事养老服务工作的，给予入职奖励和补贴。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c4d12b4644d_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "毕业生从事养老服务工作的" && !excepted && true then some "给予入职奖励和补贴" else none
theorem rule_1c4d12b4644d_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c4d12b4644d_30 s c e stage).isSome = true ↔
    s = true ∧ c "毕业生从事养老服务工作的" = true ∧ e = false := by
  simp [check_1c4d12b4644d_30, and_assoc, apply_ite Option.isSome]
example : check_1c4d12b4644d_30 true (fun _ => true) false 0 = some "给予入职奖励和补贴" := rfl
example : check_1c4d12b4644d_30 true (fun _ => false) false 0 = none := rfl
example : check_1c4d12b4644d_30 true (fun _ => true) true 0 = none := rfl
example : check_1c4d12b4644d_30 false (fun _ => true) false 1 = none := rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第三十一条（节选）　老年人患病住院期间，赡养人、扶养人所在单位给予必要的护理照料时间，为照料老年人提供便利。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1c4d12b4644d_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "老年人患病住院期间" && !excepted && (stage == 2) then some "赡养人、扶养人所在单位给予必要的护理照料时间，为照料老年人提供便利" else none
theorem rule_1c4d12b4644d_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1c4d12b4644d_31 s c e stage).isSome = true ↔
    s = true ∧ c "老年人患病住院期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_1c4d12b4644d_31, and_assoc, apply_ite Option.isSome]
example : check_1c4d12b4644d_31 true (fun _ => true) false 2 = some "赡养人、扶养人所在单位给予必要的护理照料时间，为照料老年人提供便利" := rfl
example : check_1c4d12b4644d_31 true (fun _ => false) false 2 = none := rfl
example : check_1c4d12b4644d_31 true (fun _ => true) true 2 = none := rfl
example : check_1c4d12b4644d_31 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
