import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会制定和修改地方性法规，应当在市人民代表大会或者常务委员会审议表决一个月前，由市人民代表大会常务委员会将地方性法规草案报送省人民代表大会法制委员会、常务委员会法制工作机构征求意见。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9f0735402250_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会及其常务委员会制定和修改地方性法规，应当在市人民代表大会或者常务委员会审议表决一个月前" && !excepted && (stage == 1) then some "由市人民代表大会常务委员会将地方性法规草案报送省人民代表大会法制委员会、常务委员会法制工作机构征求意见" else none
theorem rule_9f0735402250_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9f0735402250_49 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会及其常务委员会制定和修改地方性法规，应当在市人民代表大会或者常务委员会审议表决一个月前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_9f0735402250_49, and_assoc, apply_ite Option.isSome]
example : check_9f0735402250_49 true (fun _ => true) false 1 = some "由市人民代表大会常务委员会将地方性法规草案报送省人民代表大会法制委员会、常务委员会法制工作机构征求意见" := rfl
example : check_9f0735402250_49 true (fun _ => false) false 1 = none := rfl
example : check_9f0735402250_49 true (fun _ => true) true 1 = none := rfl
example : check_9f0735402250_49 true (fun _ => true) false 0 = none := rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第二十七条（节选）　市、观音岩引水工程沿线县（区）水行政主管部门、其他有关部门和观音岩引水工程运营管理单位及其工作人员在执行公务中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_db7acd05272a_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市、观音岩引水工程沿线县（区）水行政主管部门、其他有关部门和观音岩引水工程运营管理单位及其工作人员在执行公务中滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "依法给予处理" else none
theorem rule_db7acd05272a_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_db7acd05272a_27 s c e stage).isSome = true ↔
    s = true ∧ c "市、观音岩引水工程沿线县（区）水行政主管部门、其他有关部门和观音岩引水工程运营管理单位及其工作人员在执行公务中滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_db7acd05272a_27, and_assoc, apply_ite Option.isSome]
example : check_db7acd05272a_27 true (fun _ => true) false 0 = some "依法给予处理" := rfl
example : check_db7acd05272a_27 true (fun _ => false) false 0 = none := rfl
example : check_db7acd05272a_27 true (fun _ => true) true 0 = none := rfl
example : check_db7acd05272a_27 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
