import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十八条（节选）　实行计件工资或者提成工资等工资形式的，应当按照正常工作时间进行折算，其相应的折算额不得低于最低工资标准。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6ddc9235b69d_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "实行计件工资或者提成工资等工资形式的" && !excepted && true then some "应当按照正常工作时间进行折算，其相应的折算额不得低于最低工资标准" else none
theorem rule_6ddc9235b69d_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6ddc9235b69d_38 s c e stage).isSome = true ↔
    s = true ∧ c "实行计件工资或者提成工资等工资形式的" = true ∧ e = false := by
  simp [check_6ddc9235b69d_38, and_assoc, apply_ite Option.isSome]
example : check_6ddc9235b69d_38 true (fun _ => true) false 0 = some "应当按照正常工作时间进行折算，其相应的折算额不得低于最低工资标准" := rfl
example : check_6ddc9235b69d_38 true (fun _ => false) false 0 = none := rfl
example : check_6ddc9235b69d_38 true (fun _ => true) true 0 = none := rfl
example : check_6ddc9235b69d_38 false (fun _ => true) false 1 = none := rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十六条（节选）　学生应当到校而未到校的，学校应当按照监护人提供的联系方式及时通知学生监护人，监护人应当及时履行监护职责。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_63f3a9233628_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "学生应当到校而未到校的" && !excepted && true then some "学校应当按照监护人提供的联系方式及时通知学生监护人，监护人应当及时履行监护职责" else none
theorem rule_63f3a9233628_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_63f3a9233628_36 s c e stage).isSome = true ↔
    s = true ∧ c "学生应当到校而未到校的" = true ∧ e = false := by
  simp [check_63f3a9233628_36, and_assoc, apply_ite Option.isSome]
example : check_63f3a9233628_36 true (fun _ => true) false 0 = some "学校应当按照监护人提供的联系方式及时通知学生监护人，监护人应当及时履行监护职责" := rfl
example : check_63f3a9233628_36 true (fun _ => false) false 0 = none := rfl
example : check_63f3a9233628_36 true (fun _ => true) true 0 = none := rfl
example : check_63f3a9233628_36 false (fun _ => true) false 1 = none := rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二十九条（节选）　新建全装修成品房对建筑废弃物实行分类排放的，免收排放费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_520bbccb31f3_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新建全装修成品房对建筑废弃物实行分类排放的" && !excepted && true then some "免收排放费" else none
theorem rule_520bbccb31f3_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_520bbccb31f3_29 s c e stage).isSome = true ↔
    s = true ∧ c "新建全装修成品房对建筑废弃物实行分类排放的" = true ∧ e = false := by
  simp [check_520bbccb31f3_29, and_assoc, apply_ite Option.isSome]
example : check_520bbccb31f3_29 true (fun _ => true) false 0 = some "免收排放费" := rfl
example : check_520bbccb31f3_29 true (fun _ => false) false 0 = none := rfl
example : check_520bbccb31f3_29 true (fun _ => true) true 0 = none := rfl
example : check_520bbccb31f3_29 false (fun _ => true) false 1 = none := rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第五十三条（节选）　违反本条例第二十一条第三款规定，未对生产性废旧金属、报废机动车出售者进行审核登记的，由公安机关责令限期改正，逾期不改的，处五千元罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8df6aa54308_53 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第二十一条第三款规定，未对生产性废旧金属、报废机动车出售者进行审核登记的，由公安机关责令限期改正，逾期不改的" && !excepted && true then some "处五千元罚款" else none
theorem rule_b8df6aa54308_53 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8df6aa54308_53 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第二十一条第三款规定，未对生产性废旧金属、报废机动车出售者进行审核登记的，由公安机关责令限期改正，逾期不改的" = true ∧ e = false := by
  simp [check_b8df6aa54308_53, and_assoc, apply_ite Option.isSome]
example : check_b8df6aa54308_53 true (fun _ => true) false 0 = some "处五千元罚款" := rfl
example : check_b8df6aa54308_53 true (fun _ => false) false 0 = none := rfl
example : check_b8df6aa54308_53 true (fun _ => true) true 0 = none := rfl
example : check_b8df6aa54308_53 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
