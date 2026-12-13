import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三十七条（节选）　房屋转让时，结余维修资金不予退还，随房屋所有权同时过户。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_20d1ccc376ad_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "房屋转让时" && !excepted && (stage == 2) then some "结余维修资金不予退还，随房屋所有权同时过户" else none
theorem rule_20d1ccc376ad_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_20d1ccc376ad_37 s c e stage).isSome = true ↔
    s = true ∧ c "房屋转让时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_20d1ccc376ad_37, and_assoc, apply_ite Option.isSome]
example : check_20d1ccc376ad_37 true (fun _ => true) false 2 = some "结余维修资金不予退还，随房屋所有权同时过户" := rfl
example : check_20d1ccc376ad_37 true (fun _ => false) false 2 = none := rfl
example : check_20d1ccc376ad_37 true (fun _ => true) true 2 = none := rfl
example : check_20d1ccc376ad_37 true (fun _ => true) false 0 = none := rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十一条（节选）　对不执行处罚决定的，由市、自治县（区）人民政府责成有关部门强制执行，其执行费由违法责任者承担。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_2665932de1b0_51 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对不执行处罚决定的" && !excepted && true then some "由市、自治县（区）人民政府责成有关部门强制执行，其执行费由违法责任者承担" else none
theorem rule_2665932de1b0_51 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_2665932de1b0_51 s c e stage).isSome = true ↔
    s = true ∧ c "对不执行处罚决定的" = true ∧ e = false := by
  simp [check_2665932de1b0_51, and_assoc, apply_ite Option.isSome]
example : check_2665932de1b0_51 true (fun _ => true) false 0 = some "由市、自治县（区）人民政府责成有关部门强制执行，其执行费由违法责任者承担" := rfl
example : check_2665932de1b0_51 true (fun _ => false) false 0 = none := rfl
example : check_2665932de1b0_51 true (fun _ => true) true 0 = none := rfl
example : check_2665932de1b0_51 false (fun _ => true) false 1 = none := rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第二十六条（节选）　埋设在城市道路下的管线因故障需要紧急抢修的，可先行抢修，同时通报市政设施行政主管部门、公安交通管理部门和相关管线单位，并在24小时内补办批准手续。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e302e78354fc_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "埋设在城市道路下的管线因故障需要紧急抢修的" && !excepted && true then some "可先行抢修，同时通报市政设施行政主管部门、公安交通管理部门和相关管线单位，并在24小时内补办批准手续" else none
theorem rule_e302e78354fc_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e302e78354fc_26 s c e stage).isSome = true ↔
    s = true ∧ c "埋设在城市道路下的管线因故障需要紧急抢修的" = true ∧ e = false := by
  simp [check_e302e78354fc_26, and_assoc, apply_ite Option.isSome]
example : check_e302e78354fc_26 true (fun _ => true) false 0 = some "可先行抢修，同时通报市政设施行政主管部门、公安交通管理部门和相关管线单位，并在24小时内补办批准手续" := rfl
example : check_e302e78354fc_26 true (fun _ => false) false 0 = none := rfl
example : check_e302e78354fc_26 true (fun _ => true) true 0 = none := rfl
example : check_e302e78354fc_26 false (fun _ => true) false 1 = none := rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十六条（节选）　对其他科学技术工作者聘任岗位受限制的，允许实行技术职称内部聘任制。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_01507dc4aa16_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对其他科学技术工作者聘任岗位受限制的" && !excepted && true then some "允许实行技术职称内部聘任制" else none
theorem rule_01507dc4aa16_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_01507dc4aa16_36 s c e stage).isSome = true ↔
    s = true ∧ c "对其他科学技术工作者聘任岗位受限制的" = true ∧ e = false := by
  simp [check_01507dc4aa16_36, and_assoc, apply_ite Option.isSome]
example : check_01507dc4aa16_36 true (fun _ => true) false 0 = some "允许实行技术职称内部聘任制" := rfl
example : check_01507dc4aa16_36 true (fun _ => false) false 0 = none := rfl
example : check_01507dc4aa16_36 true (fun _ => true) true 0 = none := rfl
example : check_01507dc4aa16_36 false (fun _ => true) false 1 = none := rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十六条（节选）　本溪湖工业遗产群所在厂矿企业区域内现存的国有车间厂房等因建设博物馆等场所需要腾空的，应征得所有权人、使用人同意，相关安置补偿标准由市人民政府制定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_316188302870_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本溪湖工业遗产群所在厂矿企业区域内现存的国有车间厂房等因建设博物馆等场所需要腾空的" && !excepted && true then some "应征得所有权人、使用人同意，相关安置补偿标准由市人民政府制定" else none
theorem rule_316188302870_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_316188302870_16 s c e stage).isSome = true ↔
    s = true ∧ c "本溪湖工业遗产群所在厂矿企业区域内现存的国有车间厂房等因建设博物馆等场所需要腾空的" = true ∧ e = false := by
  simp [check_316188302870_16, and_assoc, apply_ite Option.isSome]
example : check_316188302870_16 true (fun _ => true) false 0 = some "应征得所有权人、使用人同意，相关安置补偿标准由市人民政府制定" := rfl
example : check_316188302870_16 true (fun _ => false) false 0 = none := rfl
example : check_316188302870_16 true (fun _ => true) true 0 = none := rfl
example : check_316188302870_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
