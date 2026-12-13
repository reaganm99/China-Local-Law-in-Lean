import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第十二条（节选）　已投入使用、尚未划分物业管理区域或者划分的物业管理区域确需调整的，物业所在地的街道办事处、乡镇人民政府会同市、县（市、区）人民政府住房和城乡建设等部门，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a7d2d527fada_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "已投入使用、尚未划分物业管理区域或者划分的物业管理区域确需调整的" && !excepted && true then some "物业所在地的街道办事处、乡镇人民政府会同市、县（市、区）人民政府住房和城乡建设等部门，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告" else none
theorem rule_a7d2d527fada_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a7d2d527fada_12 s c e stage).isSome = true ↔
    s = true ∧ c "已投入使用、尚未划分物业管理区域或者划分的物业管理区域确需调整的" = true ∧ e = false := by
  simp [check_a7d2d527fada_12, and_assoc, apply_ite Option.isSome]
example : check_a7d2d527fada_12 true (fun _ => true) false 0 = some "物业所在地的街道办事处、乡镇人民政府会同市、县（市、区）人民政府住房和城乡建设等部门，结合物业管理实际需要，征求业主意见后确定物业管理区域并公告" := rfl
example : check_a7d2d527fada_12 true (fun _ => false) false 0 = none := rfl
example : check_a7d2d527fada_12 true (fun _ => true) true 0 = none := rfl
example : check_a7d2d527fada_12 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
