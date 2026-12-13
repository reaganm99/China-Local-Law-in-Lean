import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第三十四条（节选）　本条例施行前，建设单位配建的居民住宅小区幼儿园，由市、县（市、区）人民政府组织，经教育、住房和城乡建设、规划和自然资源、财政、行政审批等部门与建设单位协商一致，由有批准权的人民政府批准实施。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0515e26b9ec8_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "本条例施行前" && !excepted && (stage == 1) then some "建设单位配建的居民住宅小区幼儿园，由市、县（市、区）人民政府组织，经教育、住房和城乡建设、规划和自然资源、财政、行政审批等部门与建设单位协商一致，由有批准权的人民政府批准实施" else none
theorem rule_0515e26b9ec8_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0515e26b9ec8_34 s c e stage).isSome = true ↔
    s = true ∧ c "本条例施行前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_0515e26b9ec8_34, and_assoc, apply_ite Option.isSome]
example : check_0515e26b9ec8_34 true (fun _ => true) false 1 = some "建设单位配建的居民住宅小区幼儿园，由市、县（市、区）人民政府组织，经教育、住房和城乡建设、规划和自然资源、财政、行政审批等部门与建设单位协商一致，由有批准权的人民政府批准实施" := rfl
example : check_0515e26b9ec8_34 true (fun _ => false) false 1 = none := rfl
example : check_0515e26b9ec8_34 true (fun _ => true) true 1 = none := rfl
example : check_0515e26b9ec8_34 true (fun _ => true) false 0 = none := rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第十四条（节选）　饲养绝育犬只的，从犬只绝育的第二年起减半收取年检费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f11c667e11e8_14 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "饲养绝育犬只的" && !excepted && true then some "从犬只绝育的第二年起减半收取年检费" else none
theorem rule_f11c667e11e8_14 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f11c667e11e8_14 s c e stage).isSome = true ↔
    s = true ∧ c "饲养绝育犬只的" = true ∧ e = false := by
  simp [check_f11c667e11e8_14, and_assoc, apply_ite Option.isSome]
example : check_f11c667e11e8_14 true (fun _ => true) false 0 = some "从犬只绝育的第二年起减半收取年检费" := rfl
example : check_f11c667e11e8_14 true (fun _ => false) false 0 = none := rfl
example : check_f11c667e11e8_14 true (fun _ => true) true 0 = none := rfl
example : check_f11c667e11e8_14 false (fun _ => true) false 1 = none := rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第二十四条（节选）　违反本条例有关道路通行规定，情节轻微并及时改正，没有造成危害后果的，不予行政处罚，由公安机关交通管理部门对当事人进行教育。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3bd5ade0056f_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例有关道路通行规定，情节轻微并及时改正，没有造成危害后果的" && !excepted && true then some "不予行政处罚，由公安机关交通管理部门对当事人进行教育" else none
theorem rule_3bd5ade0056f_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3bd5ade0056f_24 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例有关道路通行规定，情节轻微并及时改正，没有造成危害后果的" = true ∧ e = false := by
  simp [check_3bd5ade0056f_24, and_assoc, apply_ite Option.isSome]
example : check_3bd5ade0056f_24 true (fun _ => true) false 0 = some "不予行政处罚，由公安机关交通管理部门对当事人进行教育" := rfl
example : check_3bd5ade0056f_24 true (fun _ => false) false 0 = none := rfl
example : check_3bd5ade0056f_24 true (fun _ => true) true 0 = none := rfl
example : check_3bd5ade0056f_24 false (fun _ => true) false 1 = none := rfl

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第十六条（节选）　重大庆典活动或重要节日需要举办焰火晚会或者其他大型焰火燃放活动的，经主办单位申请，公安机关可根据情况批准其在禁止燃放区域外指定的地点和时间燃放。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e9fe932e6b89_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "重大庆典活动或重要节日需要举办焰火晚会或者其他大型焰火燃放活动的" && !excepted && true then some "经主办单位申请，公安机关可根据情况批准其在禁止燃放区域外指定的地点和时间燃放" else none
theorem rule_e9fe932e6b89_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e9fe932e6b89_16 s c e stage).isSome = true ↔
    s = true ∧ c "重大庆典活动或重要节日需要举办焰火晚会或者其他大型焰火燃放活动的" = true ∧ e = false := by
  simp [check_e9fe932e6b89_16, and_assoc, apply_ite Option.isSome]
example : check_e9fe932e6b89_16 true (fun _ => true) false 0 = some "经主办单位申请，公安机关可根据情况批准其在禁止燃放区域外指定的地点和时间燃放" := rfl
example : check_e9fe932e6b89_16 true (fun _ => false) false 0 = none := rfl
example : check_e9fe932e6b89_16 true (fun _ => true) true 0 = none := rfl
example : check_e9fe932e6b89_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
