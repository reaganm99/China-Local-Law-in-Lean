import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第十条（节选）　建设行政主管部门核发
指定领域的行政办理机关与行为
-/
def dept_9e9379235293_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "建设" "行政主管部门" = some true ∧ action subject "核发" = some true)
theorem rule_9e9379235293_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_9e9379235293_10 subject inScope competent action = true ↔ inScope = true ∧ competent subject "建设" "行政主管部门" = some true ∧ action subject "核发" = some true := by simp [dept_9e9379235293_10]
example : dept_9e9379235293_10 1 true (fun _ a f => some (a == "建设" && f == "行政主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_9e9379235293_10 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_9e9379235293_10 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_9e9379235293_10 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_9e9379235293_10 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十九条（节选）　供水管理部门备案
指定领域的行政办理机关与行为
-/
def dept_bbd99c4fbf77_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "供水" "管理部门" = some true ∧ action subject "备案" = some true)
theorem rule_bbd99c4fbf77_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_bbd99c4fbf77_29 subject inScope competent action = true ↔ inScope = true ∧ competent subject "供水" "管理部门" = some true ∧ action subject "备案" = some true := by simp [dept_bbd99c4fbf77_29]
example : dept_bbd99c4fbf77_29 1 true (fun _ a f => some (a == "供水" && f == "管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_bbd99c4fbf77_29 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_bbd99c4fbf77_29 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_bbd99c4fbf77_29 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_bbd99c4fbf77_29 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第十五条（节选）　交通运输管理部门委托
指定领域的行政办理机关与行为
-/
def dept_1dfc1a041c05_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "管理部门" = some true ∧ action subject "委托" = some true)
theorem rule_1dfc1a041c05_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_1dfc1a041c05_15 subject inScope competent action = true ↔ inScope = true ∧ competent subject "交通运输" "管理部门" = some true ∧ action subject "委托" = some true := by simp [dept_1dfc1a041c05_15]
example : dept_1dfc1a041c05_15 1 true (fun _ a f => some (a == "交通运输" && f == "管理部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_1dfc1a041c05_15 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_1dfc1a041c05_15 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_1dfc1a041c05_15 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_1dfc1a041c05_15 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第七条（节选）　卫生健康主管部门认定
指定领域的行政办理机关与行为
-/
def dept_65f63c8970f6_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true ∧ action subject "认定" = some true)
theorem rule_65f63c8970f6_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) (action : Nat → String → Option Bool) :
    dept_65f63c8970f6_7 subject inScope competent action = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true ∧ action subject "认定" = some true := by simp [dept_65f63c8970f6_7]
example : dept_65f63c8970f6_7 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) (fun i _ => some (i == 1)) = true := by decide
example : dept_65f63c8970f6_7 1 true (fun _ _ f => some (f == "其他机构")) (fun i _ => some (i == 1)) = false := by decide
example : dept_65f63c8970f6_7 1 true (fun _ _ _ => none) (fun i _ => some (i == 1)) = false := by decide
example : dept_65f63c8970f6_7 1 false (fun _ _ _ => some true) (fun i _ => some (i == 1)) = false := by decide
example : dept_65f63c8970f6_7 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide

end LocalLaw.Supplement
