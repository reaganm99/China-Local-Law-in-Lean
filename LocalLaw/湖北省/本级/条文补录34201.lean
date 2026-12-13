import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第四条（节选）　应当贯彻着眼长期、讲求实效、稳步发展的方针
明示义务的对象、行为和履行核对
-/
def requiredAct_767fbe7d3fb1_4 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "贯彻" "着眼长期、讲求实效、稳步发展的方针").map (· == true) else none
theorem rule_767fbe7d3fb1_4 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "贯彻" "着眼长期、讲求实效、稳步发展的方针" = some false) :
    requiredAct_767fbe7d3fb1_4 i b r = some false := by simp [requiredAct_767fbe7d3fb1_4, h, v]
example : requiredAct_767fbe7d3fb1_4 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "贯彻" && o == "着眼长期、讲求实效、稳步发展的方针" then some true else none) = some true := by decide
example : requiredAct_767fbe7d3fb1_4 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_767fbe7d3fb1_4 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_767fbe7d3fb1_4 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十二条（节选）　应当结合工作和生产组织实施
明示义务的对象、行为和履行核对
-/
def requiredAct_fdfd2162f3a1_22 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "结合" "工作和生产组织实施").map (· == true) else none
theorem rule_fdfd2162f3a1_22 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "结合" "工作和生产组织实施" = some false) :
    requiredAct_fdfd2162f3a1_22 i b r = some false := by simp [requiredAct_fdfd2162f3a1_22, h, v]
example : requiredAct_fdfd2162f3a1_22 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "结合" && o == "工作和生产组织实施" then some true else none) = some true := by decide
example : requiredAct_fdfd2162f3a1_22 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_fdfd2162f3a1_22 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_fdfd2162f3a1_22 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第九条（节选）　应当按照规定建立国防动员机构或者指定机构和人员
明示义务的对象、行为和履行核对
-/
def requiredAct_34a2ba448c9c_9 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "按照规定建立" "国防动员机构或者指定机构和人员").map (· == true) else none
theorem rule_34a2ba448c9c_9 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "按照规定建立" "国防动员机构或者指定机构和人员" = some false) :
    requiredAct_34a2ba448c9c_9 i b r = some false := by simp [requiredAct_34a2ba448c9c_9, h, v]
example : requiredAct_34a2ba448c9c_9 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "按照规定建立" && o == "国防动员机构或者指定机构和人员" then some true else none) = some true := by decide
example : requiredAct_34a2ba448c9c_9 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_34a2ba448c9c_9 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_34a2ba448c9c_9 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第二十四条（节选）　应当使用统一制发的提纲、表格（软件系统）和规范的文字、数字、法定计量单位及编码
明示义务的对象、行为和履行核对
-/
def requiredAct_34a2ba448c9c_24 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "使用" "统一制发的提纲、表格（软件系统）和规范的文字、数字、法定计量单位及编码").map (· == true) else none
theorem rule_34a2ba448c9c_24 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "使用" "统一制发的提纲、表格（软件系统）和规范的文字、数字、法定计量单位及编码" = some false) :
    requiredAct_34a2ba448c9c_24 i b r = some false := by simp [requiredAct_34a2ba448c9c_24, h, v]
example : requiredAct_34a2ba448c9c_24 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "使用" && o == "统一制发的提纲、表格（软件系统）和规范的文字、数字、法定计量单位及编码" then some true else none) = some true := by decide
example : requiredAct_34a2ba448c9c_24 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_34a2ba448c9c_24 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_34a2ba448c9c_24 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十条（节选）　应当符合国家标准和相关要求
明示义务的对象、行为和履行核对
-/
def requiredAct_2128ffcf33db_10 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "国家标准和相关要求").map (· == true) else none
theorem rule_2128ffcf33db_10 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "国家标准和相关要求" = some false) :
    requiredAct_2128ffcf33db_10 i b r = some false := by simp [requiredAct_2128ffcf33db_10, h, v]
example : requiredAct_2128ffcf33db_10 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "国家标准和相关要求" then some true else none) = some true := by decide
example : requiredAct_2128ffcf33db_10 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_2128ffcf33db_10 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_2128ffcf33db_10 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十三条（节选）　应当遵守消防安全规定
明示义务的对象、行为和履行核对
-/
def requiredAct_0292a1a33743_33 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "遵守" "消防安全规定").map (· == true) else none
theorem rule_0292a1a33743_33 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "遵守" "消防安全规定" = some false) :
    requiredAct_0292a1a33743_33 i b r = some false := by simp [requiredAct_0292a1a33743_33, h, v]
example : requiredAct_0292a1a33743_33 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "遵守" && o == "消防安全规定" then some true else none) = some true := by decide
example : requiredAct_0292a1a33743_33 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_0292a1a33743_33 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_0292a1a33743_33 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十六条（节选）　应当符合国家相关规定和畜牧业发展规划
明示义务的对象、行为和履行核对
-/
def requiredAct_84aaa05e14de_16 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "国家相关规定和畜牧业发展规划").map (· == true) else none
theorem rule_84aaa05e14de_16 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "国家相关规定和畜牧业发展规划" = some false) :
    requiredAct_84aaa05e14de_16 i b r = some false := by simp [requiredAct_84aaa05e14de_16, h, v]
example : requiredAct_84aaa05e14de_16 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "国家相关规定和畜牧业发展规划" then some true else none) = some true := by decide
example : requiredAct_84aaa05e14de_16 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_84aaa05e14de_16 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_84aaa05e14de_16 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第十二条（节选）　必须符合药用要求
明示义务的对象、行为和履行核对
-/
def requiredAct_85d358200c7f_12 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "药用要求").map (· == true) else none
theorem rule_85d358200c7f_12 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "药用要求" = some false) :
    requiredAct_85d358200c7f_12 i b r = some false := by simp [requiredAct_85d358200c7f_12, h, v]
example : requiredAct_85d358200c7f_12 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "药用要求" then some true else none) = some true := by decide
example : requiredAct_85d358200c7f_12 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_85d358200c7f_12 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_85d358200c7f_12 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
