import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第八条（节选）　商务主管部门
部门的职能领域与原文称谓
-/
def dept_3add263d9e0c_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "商务" "主管部门" = some true)
theorem rule_3add263d9e0c_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3add263d9e0c_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "商务" "主管部门" = some true := by simp [dept_3add263d9e0c_8]
example : dept_3add263d9e0c_8 1 true (fun _ a f => some (a == "商务" && f == "主管部门")) = true := by decide
example : dept_3add263d9e0c_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3add263d9e0c_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_3add263d9e0c_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第二十条（节选）　中医药主管部门
部门的职能领域与原文称谓
-/
def dept_ce5961234a58_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "中医药" "主管部门" = some true)
theorem rule_ce5961234a58_20 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ce5961234a58_20 subject inScope competent = true ↔ inScope = true ∧ competent subject "中医药" "主管部门" = some true := by simp [dept_ce5961234a58_20]
example : dept_ce5961234a58_20 1 true (fun _ a f => some (a == "中医药" && f == "主管部门")) = true := by decide
example : dept_ce5961234a58_20 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ce5961234a58_20 1 true (fun _ _ _ => none) = false := by decide
example : dept_ce5961234a58_20 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十九条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_1328765c49c7_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_1328765c49c7_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1328765c49c7_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_1328765c49c7_29]
example : dept_1328765c49c7_29 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_1328765c49c7_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1328765c49c7_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_1328765c49c7_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五十条（节选）　医疗保障行政部门
部门的职能领域与原文称谓
-/
def dept_270edf5e71bd_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "医疗保障" "行政部门" = some true)
theorem rule_270edf5e71bd_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_270edf5e71bd_50 subject inScope competent = true ↔ inScope = true ∧ competent subject "医疗保障" "行政部门" = some true := by simp [dept_270edf5e71bd_50]
example : dept_270edf5e71bd_50 1 true (fun _ a f => some (a == "医疗保障" && f == "行政部门")) = true := by decide
example : dept_270edf5e71bd_50 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_270edf5e71bd_50 1 true (fun _ _ _ => none) = false := by decide
example : dept_270edf5e71bd_50 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第十条（节选）　司法行政部门
部门的职能领域与原文称谓
-/
def dept_3954124550da_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政部门" = some true)
theorem rule_3954124550da_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3954124550da_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政部门" = some true := by simp [dept_3954124550da_10]
example : dept_3954124550da_10 1 true (fun _ a f => some (a == "司法" && f == "行政部门")) = true := by decide
example : dept_3954124550da_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3954124550da_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_3954124550da_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第二十三条（节选）　国防教育主管部门
部门的职能领域与原文称谓
-/
def dept_3954124550da_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "国防教育" "主管部门" = some true)
theorem rule_3954124550da_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3954124550da_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "国防教育" "主管部门" = some true := by simp [dept_3954124550da_23]
example : dept_3954124550da_23 1 true (fun _ a f => some (a == "国防教育" && f == "主管部门")) = true := by decide
example : dept_3954124550da_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3954124550da_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_3954124550da_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第五条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_51d89eaec1fd_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_51d89eaec1fd_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_51d89eaec1fd_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_51d89eaec1fd_5]
example : dept_51d89eaec1fd_5 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_51d89eaec1fd_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_51d89eaec1fd_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_51d89eaec1fd_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第二十五条（节选）　通信主管部门
部门的职能领域与原文称谓
-/
def dept_51d89eaec1fd_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "通信" "主管部门" = some true)
theorem rule_51d89eaec1fd_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_51d89eaec1fd_25 subject inScope competent = true ↔ inScope = true ∧ competent subject "通信" "主管部门" = some true := by simp [dept_51d89eaec1fd_25]
example : dept_51d89eaec1fd_25 1 true (fun _ a f => some (a == "通信" && f == "主管部门")) = true := by decide
example : dept_51d89eaec1fd_25 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_51d89eaec1fd_25 1 true (fun _ _ _ => none) = false := by decide
example : dept_51d89eaec1fd_25 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三十四条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_2393661c19f3_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_2393661c19f3_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2393661c19f3_34 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_2393661c19f3_34]
example : dept_2393661c19f3_34 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_2393661c19f3_34 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2393661c19f3_34 1 true (fun _ _ _ => none) = false := by decide
example : dept_2393661c19f3_34 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十五条（节选）　教育行政部门
部门的职能领域与原文称谓
-/
def dept_59e9445b233c_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政部门" = some true)
theorem rule_59e9445b233c_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_59e9445b233c_35 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政部门" = some true := by simp [dept_59e9445b233c_35]
example : dept_59e9445b233c_35 1 true (fun _ a f => some (a == "教育" && f == "行政部门")) = true := by decide
example : dept_59e9445b233c_35 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_59e9445b233c_35 1 true (fun _ _ _ => none) = false := by decide
example : dept_59e9445b233c_35 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第三十七条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_74545fd0383b_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_74545fd0383b_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_74545fd0383b_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_74545fd0383b_37]
example : dept_74545fd0383b_37 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_74545fd0383b_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_74545fd0383b_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_74545fd0383b_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第六条（节选）　无线电管理部门
部门的职能领域与原文称谓
-/
def dept_e2af60b177f9_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理部门" = some true)
theorem rule_e2af60b177f9_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e2af60b177f9_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理部门" = some true := by simp [dept_e2af60b177f9_6]
example : dept_e2af60b177f9_6 1 true (fun _ a f => some (a == "无线电" && f == "管理部门")) = true := by decide
example : dept_e2af60b177f9_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e2af60b177f9_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_e2af60b177f9_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第四十八条（节选）　林业主管部门
部门的职能领域与原文称谓
-/
def dept_e69e766c658f_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "主管部门" = some true)
theorem rule_e69e766c658f_48 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e69e766c658f_48 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "主管部门" = some true := by simp [dept_e69e766c658f_48]
example : dept_e69e766c658f_48 1 true (fun _ a f => some (a == "林业" && f == "主管部门")) = true := by decide
example : dept_e69e766c658f_48 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e69e766c658f_48 1 true (fun _ _ _ => none) = false := by decide
example : dept_e69e766c658f_48 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十二条（节选）　卫生健康行政部门
部门的职能领域与原文称谓
-/
def dept_1d40a7474914_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "行政部门" = some true)
theorem rule_1d40a7474914_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1d40a7474914_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "行政部门" = some true := by simp [dept_1d40a7474914_22]
example : dept_1d40a7474914_22 1 true (fun _ a f => some (a == "卫生健康" && f == "行政部门")) = true := by decide
example : dept_1d40a7474914_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1d40a7474914_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_1d40a7474914_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十二条（节选）　卫生行政部门
部门的职能领域与原文称谓
-/
def dept_bad29c58b597_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政部门" = some true)
theorem rule_bad29c58b597_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_bad29c58b597_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政部门" = some true := by simp [dept_bad29c58b597_32]
example : dept_bad29c58b597_32 1 true (fun _ a f => some (a == "卫生" && f == "行政部门")) = true := by decide
example : dept_bad29c58b597_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_bad29c58b597_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_bad29c58b597_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第七十四条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_ea992f929534_74 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_ea992f929534_74 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ea992f929534_74 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_ea992f929534_74]
example : dept_ea992f929534_74 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_ea992f929534_74 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ea992f929534_74 1 true (fun _ _ _ => none) = false := by decide
example : dept_ea992f929534_74 1 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第六十六条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_11c787d5efb1_66 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_11c787d5efb1_66 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_11c787d5efb1_66 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_11c787d5efb1_66]
example : dept_11c787d5efb1_66 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_11c787d5efb1_66 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_11c787d5efb1_66 1 true (fun _ _ _ => none) = false := by decide
example : dept_11c787d5efb1_66 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
