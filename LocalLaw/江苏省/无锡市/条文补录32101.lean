import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第十八条（节选）　物业管理委员会
部门的职能领域与原文称谓
-/
def dept_0ff0fc08b1af_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "物业" "管理委员会" = some true)
theorem rule_0ff0fc08b1af_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_0ff0fc08b1af_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "物业" "管理委员会" = some true := by simp [dept_0ff0fc08b1af_18]
example : dept_0ff0fc08b1af_18 1 true (fun _ a f => some (a == "物业" && f == "管理委员会")) = true := by decide
example : dept_0ff0fc08b1af_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_0ff0fc08b1af_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_0ff0fc08b1af_18 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
