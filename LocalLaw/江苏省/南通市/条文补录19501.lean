import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第三十一条（节选）　新建商品住宅物业配置电梯的，建设单位应当在办理房屋所有权首次登记前按照建筑安装总费用百分之一的比例交存资金，专项用于电梯、消防等设施设备的更新和改造，并提供专项分账等资料。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2af68e9d832a_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "新建商品住宅物业配置电梯的" && !excepted && true then some "建设单位应当在办理房屋所有权首次登记前按照建筑安装总费用百分之一的比例交存资金，专项用于电梯、消防等设施设备的更新和改造，并提供专项分账等资料" else none
theorem rule_2af68e9d832a_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2af68e9d832a_31 s c e stage).isSome = true ↔
    s = true ∧ c "新建商品住宅物业配置电梯的" = true ∧ e = false := by
  simp [check_2af68e9d832a_31, and_assoc, apply_ite Option.isSome]
example : check_2af68e9d832a_31 true (fun _ => true) false 0 = some "建设单位应当在办理房屋所有权首次登记前按照建筑安装总费用百分之一的比例交存资金，专项用于电梯、消防等设施设备的更新和改造，并提供专项分账等资料" := rfl
example : check_2af68e9d832a_31 true (fun _ => false) false 0 = none := rfl
example : check_2af68e9d832a_31 true (fun _ => true) true 0 = none := rfl
example : check_2af68e9d832a_31 false (fun _ => true) false 1 = none := rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第七条（节选）　房屋所有权人下落不明或者房屋权属不清的，实际使用人或者管理人承担房屋使用安全责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2a012d66b7d_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房屋所有权人下落不明或者房屋权属不清的" && !excepted && true then some "实际使用人或者管理人承担房屋使用安全责任" else none
theorem rule_e2a012d66b7d_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2a012d66b7d_7 s c e stage).isSome = true ↔
    s = true ∧ c "房屋所有权人下落不明或者房屋权属不清的" = true ∧ e = false := by
  simp [check_e2a012d66b7d_7, and_assoc, apply_ite Option.isSome]
example : check_e2a012d66b7d_7 true (fun _ => true) false 0 = some "实际使用人或者管理人承担房屋使用安全责任" := rfl
example : check_e2a012d66b7d_7 true (fun _ => false) false 0 = none := rfl
example : check_e2a012d66b7d_7 true (fun _ => true) true 0 = none := rfl
example : check_e2a012d66b7d_7 false (fun _ => true) false 1 = none := rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第二十三条（节选）　成片房屋经鉴定为危险房屋的，市、县级人民政府优先纳入城市更新或者改造范围。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e2a012d66b7d_23 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "成片房屋经鉴定为危险房屋的" && !excepted && true then some "市、县级人民政府优先纳入城市更新或者改造范围" else none
theorem rule_e2a012d66b7d_23 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e2a012d66b7d_23 s c e stage).isSome = true ↔
    s = true ∧ c "成片房屋经鉴定为危险房屋的" = true ∧ e = false := by
  simp [check_e2a012d66b7d_23, and_assoc, apply_ite Option.isSome]
example : check_e2a012d66b7d_23 true (fun _ => true) false 0 = some "市、县级人民政府优先纳入城市更新或者改造范围" := rfl
example : check_e2a012d66b7d_23 true (fun _ => false) false 0 = none := rfl
example : check_e2a012d66b7d_23 true (fun _ => true) true 0 = none := rfl
example : check_e2a012d66b7d_23 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
