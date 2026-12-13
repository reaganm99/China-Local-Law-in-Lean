import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十九条（节选）　市、旗县区人民政府卫生健康、人力资源和社会保障、市场监督管理等有关行政主管部门、医疗和科研机构工作人员违反本办法规定的，依法处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_12f800b63261_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市、旗县区人民政府卫生健康、人力资源和社会保障、市场监督管理等有关行政主管部门、医疗和科研机构工作人员违反本办法规定的" && !excepted && true then some "依法处理" else none
theorem rule_12f800b63261_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_12f800b63261_19 s c e stage).isSome = true ↔
    s = true ∧ c "市、旗县区人民政府卫生健康、人力资源和社会保障、市场监督管理等有关行政主管部门、医疗和科研机构工作人员违反本办法规定的" = true ∧ e = false := by
  simp [check_12f800b63261_19, and_assoc, apply_ite Option.isSome]
example : check_12f800b63261_19 true (fun _ => true) false 0 = some "依法处理" := rfl
example : check_12f800b63261_19 true (fun _ => false) false 0 = none := rfl
example : check_12f800b63261_19 true (fun _ => true) true 0 = none := rfl
example : check_12f800b63261_19 false (fun _ => true) false 1 = none := rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第九条（节选）　基层工会组织具备《中华人民共和国民法典》规定法人条件的，依法取得社会团体法人资格，工会主席为法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_267bdf562330_9 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "基层工会组织具备《中华人民共和国民法典》规定法人条件的" && !excepted && true then some "依法取得社会团体法人资格，工会主席为法定代表人" else none
theorem rule_267bdf562330_9 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_267bdf562330_9 s c e stage).isSome = true ↔
    s = true ∧ c "基层工会组织具备《中华人民共和国民法典》规定法人条件的" = true ∧ e = false := by
  simp [check_267bdf562330_9, and_assoc, apply_ite Option.isSome]
example : check_267bdf562330_9 true (fun _ => true) false 0 = some "依法取得社会团体法人资格，工会主席为法定代表人" := rfl
example : check_267bdf562330_9 true (fun _ => false) false 0 = none := rfl
example : check_267bdf562330_9 true (fun _ => true) true 0 = none := rfl
example : check_267bdf562330_9 false (fun _ => true) false 1 = none := rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十八条（节选）　工会组织合并的，其经费、财产归合并后的工会所有；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_267bdf562330_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "工会组织合并的" && !excepted && true then some "其经费、财产归合并后的工会所有" else none
theorem rule_267bdf562330_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_267bdf562330_28 s c e stage).isSome = true ↔
    s = true ∧ c "工会组织合并的" = true ∧ e = false := by
  simp [check_267bdf562330_28, and_assoc, apply_ite Option.isSome]
example : check_267bdf562330_28 true (fun _ => true) false 0 = some "其经费、财产归合并后的工会所有" := rfl
example : check_267bdf562330_28 true (fun _ => false) false 0 = none := rfl
example : check_267bdf562330_28 true (fun _ => true) true 0 = none := rfl
example : check_267bdf562330_28 false (fun _ => true) false 1 = none := rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第二十七条（节选）　评标委员会设负责人的，评标委员会负责人由评标委员会成员推举产生，依法必须进行招标的建设工程的招标人代表不得担任评标委员会负责人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ec59706402f5_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "评标委员会设负责人的" && !excepted && true then some "评标委员会负责人由评标委员会成员推举产生，依法必须进行招标的建设工程的招标人代表不得担任评标委员会负责人" else none
theorem rule_ec59706402f5_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ec59706402f5_27 s c e stage).isSome = true ↔
    s = true ∧ c "评标委员会设负责人的" = true ∧ e = false := by
  simp [check_ec59706402f5_27, and_assoc, apply_ite Option.isSome]
example : check_ec59706402f5_27 true (fun _ => true) false 0 = some "评标委员会负责人由评标委员会成员推举产生，依法必须进行招标的建设工程的招标人代表不得担任评标委员会负责人" := rfl
example : check_ec59706402f5_27 true (fun _ => false) false 0 = none := rfl
example : check_ec59706402f5_27 true (fun _ => true) true 0 = none := rfl
example : check_ec59706402f5_27 false (fun _ => true) false 1 = none := rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十八条（节选）　房屋安全鉴定费用由委托人承担，人为因素导致房屋出现安全问题的，鉴定费用由责任人承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c6254c05db57_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "房屋安全鉴定费用由委托人承担，人为因素导致房屋出现安全问题的" && !excepted && true then some "鉴定费用由责任人承担" else none
theorem rule_c6254c05db57_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c6254c05db57_18 s c e stage).isSome = true ↔
    s = true ∧ c "房屋安全鉴定费用由委托人承担，人为因素导致房屋出现安全问题的" = true ∧ e = false := by
  simp [check_c6254c05db57_18, and_assoc, apply_ite Option.isSome]
example : check_c6254c05db57_18 true (fun _ => true) false 0 = some "鉴定费用由责任人承担" := rfl
example : check_c6254c05db57_18 true (fun _ => false) false 0 = none := rfl
example : check_c6254c05db57_18 true (fun _ => true) true 0 = none := rfl
example : check_c6254c05db57_18 false (fun _ => true) false 1 = none := rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十八条（节选）　街道办事处辖区内设有村民委员会的，本条例关于居民委员会和居民的规定适用于村民委员会和村民。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0d140b1bfe4_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "街道办事处辖区内设有村民委员会的" && !excepted && true then some "本条例关于居民委员会和居民的规定适用于村民委员会和村民" else none
theorem rule_f0d140b1bfe4_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0d140b1bfe4_48 s c e stage).isSome = true ↔
    s = true ∧ c "街道办事处辖区内设有村民委员会的" = true ∧ e = false := by
  simp [check_f0d140b1bfe4_48, and_assoc, apply_ite Option.isSome]
example : check_f0d140b1bfe4_48 true (fun _ => true) false 0 = some "本条例关于居民委员会和居民的规定适用于村民委员会和村民" := rfl
example : check_f0d140b1bfe4_48 true (fun _ => false) false 0 = none := rfl
example : check_f0d140b1bfe4_48 true (fun _ => true) true 0 = none := rfl
example : check_f0d140b1bfe4_48 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
