import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十五条（节选）　如表决器系统在使用中发生故障，或者常务委员会组成人员通过网络视频方式出席会议的，采用举手方式或者其他方式表决。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f49b044c4245_45 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "如表决器系统在使用中发生故障，或者常务委员会组成人员通过网络视频方式出席会议的" && !excepted && true then some "采用举手方式或者其他方式表决" else none
theorem rule_f49b044c4245_45 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f49b044c4245_45 s c e stage).isSome = true ↔
    s = true ∧ c "如表决器系统在使用中发生故障，或者常务委员会组成人员通过网络视频方式出席会议的" = true ∧ e = false := by
  simp [check_f49b044c4245_45, and_assoc, apply_ite Option.isSome]
example : check_f49b044c4245_45 true (fun _ => true) false 0 = some "采用举手方式或者其他方式表决" := rfl
example : check_f49b044c4245_45 true (fun _ => false) false 0 = none := rfl
example : check_f49b044c4245_45 true (fun _ => true) true 0 = none := rfl
example : check_f49b044c4245_45 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
