import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十四条（节选）　农村住房建设已经完成设计图纸要求、施工合同约定的各项内容，并取得用地和规划核实确认书的，建房村民组织建筑施工企业或者农村建筑工匠对农村住房进行竣工验收。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b7005fb61a04_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "农村住房建设已经完成设计图纸要求、施工合同约定的各项内容，并取得用地和规划核实确认书的" && !excepted && true then some "建房村民组织建筑施工企业或者农村建筑工匠对农村住房进行竣工验收" else none
theorem rule_b7005fb61a04_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b7005fb61a04_34 s c e stage).isSome = true ↔
    s = true ∧ c "农村住房建设已经完成设计图纸要求、施工合同约定的各项内容，并取得用地和规划核实确认书的" = true ∧ e = false := by
  simp [check_b7005fb61a04_34, and_assoc, apply_ite Option.isSome]
example : check_b7005fb61a04_34 true (fun _ => true) false 0 = some "建房村民组织建筑施工企业或者农村建筑工匠对农村住房进行竣工验收" := rfl
example : check_b7005fb61a04_34 true (fun _ => false) false 0 = none := rfl
example : check_b7005fb61a04_34 true (fun _ => true) true 0 = none := rfl
example : check_b7005fb61a04_34 false (fun _ => true) false 1 = none := rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三十五条（节选）　违反本条例规定的行为，属于《浙江省公共信用信息管理条例》规定的不良信息的，依法记入信用档案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_96feec3a0e45_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定的行为，属于《浙江省公共信用信息管理条例》规定的不良信息的" && !excepted && true then some "依法记入信用档案" else none
theorem rule_96feec3a0e45_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_96feec3a0e45_35 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定的行为，属于《浙江省公共信用信息管理条例》规定的不良信息的" = true ∧ e = false := by
  simp [check_96feec3a0e45_35, and_assoc, apply_ite Option.isSome]
example : check_96feec3a0e45_35 true (fun _ => true) false 0 = some "依法记入信用档案" := rfl
example : check_96feec3a0e45_35 true (fun _ => false) false 0 = none := rfl
example : check_96feec3a0e45_35 true (fun _ => true) true 0 = none := rfl
example : check_96feec3a0e45_35 false (fun _ => true) false 1 = none := rfl

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第二十二条（节选）　违反本规定并受到行政处罚，属于《浙江省公共信用信息管理条例》规定的不良信息的，依法记入行为人社会信用档案。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b17fc38c2c0d_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本规定并受到行政处罚，属于《浙江省公共信用信息管理条例》规定的不良信息的" && !excepted && true then some "依法记入行为人社会信用档案" else none
theorem rule_b17fc38c2c0d_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b17fc38c2c0d_22 s c e stage).isSome = true ↔
    s = true ∧ c "违反本规定并受到行政处罚，属于《浙江省公共信用信息管理条例》规定的不良信息的" = true ∧ e = false := by
  simp [check_b17fc38c2c0d_22, and_assoc, apply_ite Option.isSome]
example : check_b17fc38c2c0d_22 true (fun _ => true) false 0 = some "依法记入行为人社会信用档案" := rfl
example : check_b17fc38c2c0d_22 true (fun _ => false) false 0 = none := rfl
example : check_b17fc38c2c0d_22 true (fun _ => true) true 0 = none := rfl
example : check_b17fc38c2c0d_22 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
