import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十六条（节选）　人民法院、仲裁机构、行政复议机关向当事人送达裁判文书或者行政复议决定书时，应当通知其律师可以领取该文书副本。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_13467acd212a_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人民法院、仲裁机构、行政复议机关向当事人送达裁判文书或者行政复议决定书时" && !excepted && (stage == 2) then some "应当通知其律师可以领取该文书副本" else none
theorem rule_13467acd212a_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_13467acd212a_26 s c e stage).isSome = true ↔
    s = true ∧ c "人民法院、仲裁机构、行政复议机关向当事人送达裁判文书或者行政复议决定书时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_13467acd212a_26, and_assoc, apply_ite Option.isSome]
example : check_13467acd212a_26 true (fun _ => true) false 2 = some "应当通知其律师可以领取该文书副本" := rfl
example : check_13467acd212a_26 true (fun _ => false) false 2 = none := rfl
example : check_13467acd212a_26 true (fun _ => true) true 2 = none := rfl
example : check_13467acd212a_26 true (fun _ => true) false 0 = none := rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第十二条（节选）　两个以上的申请人对同一宗房地产申请登记的，以受理申请编号为序进行审查。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_449cd5692bdf_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "两个以上的申请人对同一宗房地产申请登记的" && !excepted && true then some "以受理申请编号为序进行审查" else none
theorem rule_449cd5692bdf_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_449cd5692bdf_12 s c e stage).isSome = true ↔
    s = true ∧ c "两个以上的申请人对同一宗房地产申请登记的" = true ∧ e = false := by
  simp [check_449cd5692bdf_12, and_assoc, apply_ite Option.isSome]
example : check_449cd5692bdf_12 true (fun _ => true) false 0 = some "以受理申请编号为序进行审查" := rfl
example : check_449cd5692bdf_12 true (fun _ => false) false 0 = none := rfl
example : check_449cd5692bdf_12 true (fun _ => true) true 0 = none := rfl
example : check_449cd5692bdf_12 false (fun _ => true) false 1 = none := rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第四十四条（节选）　违反本条例规定实施违法行为，行为人主动消除或者减轻违法行为危害后果的，依法从轻或者减轻行政处罚；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a7368e6db50d_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定实施违法行为，行为人主动消除或者减轻违法行为危害后果的" && !excepted && true then some "依法从轻或者减轻行政处罚" else none
theorem rule_a7368e6db50d_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a7368e6db50d_44 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定实施违法行为，行为人主动消除或者减轻违法行为危害后果的" = true ∧ e = false := by
  simp [check_a7368e6db50d_44, and_assoc, apply_ite Option.isSome]
example : check_a7368e6db50d_44 true (fun _ => true) false 0 = some "依法从轻或者减轻行政处罚" := rfl
example : check_a7368e6db50d_44 true (fun _ => false) false 0 = none := rfl
example : check_a7368e6db50d_44 true (fun _ => true) true 0 = none := rfl
example : check_a7368e6db50d_44 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
