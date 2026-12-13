import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十八条（节选）　行政管理部门或事业组织未经法定程序审批，擅自设立收费项目或扩大收费范围以及提高收费标准的，依法予以取消，其违法所得如数退还；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_00995239f6f3_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政管理部门或事业组织未经法定程序审批，擅自设立收费项目或扩大收费范围以及提高收费标准的" && !excepted && true then some "依法予以取消，其违法所得如数退还" else none
theorem rule_00995239f6f3_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_00995239f6f3_38 s c e stage).isSome = true ↔
    s = true ∧ c "行政管理部门或事业组织未经法定程序审批，擅自设立收费项目或扩大收费范围以及提高收费标准的" = true ∧ e = false := by
  simp [check_00995239f6f3_38, and_assoc, apply_ite Option.isSome]
example : check_00995239f6f3_38 true (fun _ => true) false 0 = some "依法予以取消，其违法所得如数退还" := rfl
example : check_00995239f6f3_38 true (fun _ => false) false 0 = none := rfl
example : check_00995239f6f3_38 true (fun _ => true) true 0 = none := rfl
example : check_00995239f6f3_38 false (fun _ => true) false 1 = none := rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第十六条（节选）　建设单位应当在地下管线工程竣工验收前，持竣工测量报告向规划主管部门申请地下管线规划核实，未经规划核实的不得组织竣工验收。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_42b2fb308f78_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "建设单位应当在地下管线工程竣工验收前" && !excepted && (stage == 1) then some "持竣工测量报告向规划主管部门申请地下管线规划核实，未经规划核实的不得组织竣工验收" else none
theorem rule_42b2fb308f78_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_42b2fb308f78_16 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位应当在地下管线工程竣工验收前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_42b2fb308f78_16, and_assoc, apply_ite Option.isSome]
example : check_42b2fb308f78_16 true (fun _ => true) false 1 = some "持竣工测量报告向规划主管部门申请地下管线规划核实，未经规划核实的不得组织竣工验收" := rfl
example : check_42b2fb308f78_16 true (fun _ => false) false 1 = none := rfl
example : check_42b2fb308f78_16 true (fun _ => true) true 1 = none := rfl
example : check_42b2fb308f78_16 true (fun _ => true) false 0 = none := rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十二条（节选）　建设、设计、施工图审查、施工、监理等单位违反本条例规定的，建设主管部门应将其行为记入不良行为记录，并予以公示。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7a9044e63150_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设、设计、施工图审查、施工、监理等单位违反本条例规定的" && !excepted && true then some "建设主管部门应将其行为记入不良行为记录，并予以公示" else none
theorem rule_7a9044e63150_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7a9044e63150_12 s c e stage).isSome = true ↔
    s = true ∧ c "建设、设计、施工图审查、施工、监理等单位违反本条例规定的" = true ∧ e = false := by
  simp [check_7a9044e63150_12, and_assoc, apply_ite Option.isSome]
example : check_7a9044e63150_12 true (fun _ => true) false 0 = some "建设主管部门应将其行为记入不良行为记录，并予以公示" := rfl
example : check_7a9044e63150_12 true (fun _ => false) false 0 = none := rfl
example : check_7a9044e63150_12 true (fun _ => true) true 0 = none := rfl
example : check_7a9044e63150_12 false (fun _ => true) false 1 = none := rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第三十四条（节选）　非住宅房屋以隔间、柜台、摊位等方式分割租赁的，“每一隔间”、“每一柜台”、“每一摊位”均视为“一套”，进行房屋租赁登记备案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a5bef903a226_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "非住宅房屋以隔间、柜台、摊位等方式分割租赁的" && !excepted && true then some "“每一隔间”、“每一柜台”、“每一摊位”均视为“一套”，进行房屋租赁登记备案" else none
theorem rule_a5bef903a226_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a5bef903a226_34 s c e stage).isSome = true ↔
    s = true ∧ c "非住宅房屋以隔间、柜台、摊位等方式分割租赁的" = true ∧ e = false := by
  simp [check_a5bef903a226_34, and_assoc, apply_ite Option.isSome]
example : check_a5bef903a226_34 true (fun _ => true) false 0 = some "“每一隔间”、“每一柜台”、“每一摊位”均视为“一套”，进行房屋租赁登记备案" := rfl
example : check_a5bef903a226_34 true (fun _ => false) false 0 = none := rfl
example : check_a5bef903a226_34 true (fun _ => true) true 0 = none := rfl
example : check_a5bef903a226_34 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
