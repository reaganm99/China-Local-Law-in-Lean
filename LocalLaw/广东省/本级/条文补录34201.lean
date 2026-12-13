import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第六十四条（节选）　应当符合预定用途
明示义务的对象、行为和履行核对
-/
def requiredAct_da649505dfcc_64 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "符合" "预定用途").map (· == true) else none
theorem rule_da649505dfcc_64 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "符合" "预定用途" = some false) :
    requiredAct_da649505dfcc_64 i b r = some false := by simp [requiredAct_da649505dfcc_64, h, v]
example : requiredAct_da649505dfcc_64 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "符合" && o == "预定用途" then some true else none) = some true := by decide
example : requiredAct_da649505dfcc_64 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_da649505dfcc_64 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_da649505dfcc_64 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第十一条（节选）　应当承担国防教育的组织领导责任
明示义务的对象、行为和履行核对
-/
def requiredAct_39cdaeadabad_11 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "承担" "国防教育的组织领导责任").map (· == true) else none
theorem rule_39cdaeadabad_11 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "承担" "国防教育的组织领导责任" = some false) :
    requiredAct_39cdaeadabad_11 i b r = some false := by simp [requiredAct_39cdaeadabad_11, h, v]
example : requiredAct_39cdaeadabad_11 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "承担" && o == "国防教育的组织领导责任" then some true else none) = some true := by decide
example : requiredAct_39cdaeadabad_11 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_39cdaeadabad_11 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_39cdaeadabad_11 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第十二条（节选）　应当结合国际国内重大历史事件以及本省重大革命历史事迹、英雄人物典型
明示义务的对象、行为和履行核对
-/
def requiredAct_39cdaeadabad_12 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "结合" "国际国内重大历史事件以及本省重大革命历史事迹、英雄人物典型").map (· == true) else none
theorem rule_39cdaeadabad_12 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "结合" "国际国内重大历史事件以及本省重大革命历史事迹、英雄人物典型" = some false) :
    requiredAct_39cdaeadabad_12 i b r = some false := by simp [requiredAct_39cdaeadabad_12, h, v]
example : requiredAct_39cdaeadabad_12 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "结合" && o == "国际国内重大历史事件以及本省重大革命历史事迹、英雄人物典型" then some true else none) = some true := by decide
example : requiredAct_39cdaeadabad_12 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_39cdaeadabad_12 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_39cdaeadabad_12 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第十五条（节选）　应当列入年度学习计划
明示义务的对象、行为和履行核对
-/
def requiredAct_39cdaeadabad_15 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "列入" "年度学习计划").map (· == true) else none
theorem rule_39cdaeadabad_15 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "列入" "年度学习计划" = some false) :
    requiredAct_39cdaeadabad_15 i b r = some false := by simp [requiredAct_39cdaeadabad_15, h, v]
example : requiredAct_39cdaeadabad_15 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "列入" && o == "年度学习计划" then some true else none) = some true := by decide
example : requiredAct_39cdaeadabad_15 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_39cdaeadabad_15 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_39cdaeadabad_15 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第二十一条（节选）　应当采取报告会、知识竞赛、文艺演出、国防教育论坛、参观国防教育基地等形式
明示义务的对象、行为和履行核对
-/
def requiredAct_39cdaeadabad_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "采取" "报告会、知识竞赛、文艺演出、国防教育论坛、参观国防教育基地等形式").map (· == true) else none
theorem rule_39cdaeadabad_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "采取" "报告会、知识竞赛、文艺演出、国防教育论坛、参观国防教育基地等形式" = some false) :
    requiredAct_39cdaeadabad_21 i b r = some false := by simp [requiredAct_39cdaeadabad_21, h, v]
example : requiredAct_39cdaeadabad_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "采取" && o == "报告会、知识竞赛、文艺演出、国防教育论坛、参观国防教育基地等形式" then some true else none) = some true := by decide
example : requiredAct_39cdaeadabad_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_39cdaeadabad_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_39cdaeadabad_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第三十条（节选）　应当协助学校及其他单位和组织解决开展国防教育的师资配备
明示义务的对象、行为和履行核对
-/
def requiredAct_39cdaeadabad_30 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "协助" "学校及其他单位和组织解决开展国防教育的师资配备").map (· == true) else none
theorem rule_39cdaeadabad_30 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "协助" "学校及其他单位和组织解决开展国防教育的师资配备" = some false) :
    requiredAct_39cdaeadabad_30 i b r = some false := by simp [requiredAct_39cdaeadabad_30, h, v]
example : requiredAct_39cdaeadabad_30 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "协助" && o == "学校及其他单位和组织解决开展国防教育的师资配备" then some true else none) = some true := by decide
example : requiredAct_39cdaeadabad_30 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_39cdaeadabad_30 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_39cdaeadabad_30 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第三十一条（节选）　应当通过开设国防教育节目或者栏目
明示义务的对象、行为和履行核对
-/
def requiredAct_39cdaeadabad_31 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "通过" "开设国防教育节目或者栏目").map (· == true) else none
theorem rule_39cdaeadabad_31 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "通过" "开设国防教育节目或者栏目" = some false) :
    requiredAct_39cdaeadabad_31 i b r = some false := by simp [requiredAct_39cdaeadabad_31, h, v]
example : requiredAct_39cdaeadabad_31 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "通过" && o == "开设国防教育节目或者栏目" then some true else none) = some true := by decide
example : requiredAct_39cdaeadabad_31 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_39cdaeadabad_31 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_39cdaeadabad_31 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十四条（节选）　应当出具质量合格证明
明示义务的对象、行为和履行核对
-/
def requiredAct_ffc39548f648_14 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "出具" "质量合格证明").map (· == true) else none
theorem rule_ffc39548f648_14 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "出具" "质量合格证明" = some false) :
    requiredAct_ffc39548f648_14 i b r = some false := by simp [requiredAct_ffc39548f648_14, h, v]
example : requiredAct_ffc39548f648_14 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "出具" && o == "质量合格证明" then some true else none) = some true := by decide
example : requiredAct_ffc39548f648_14 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_ffc39548f648_14 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_ffc39548f648_14 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第四十四条（节选）　应当承担民事责任
明示义务的对象、行为和履行核对
-/
def requiredAct_47305c5ca850_44 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "承担" "民事责任").map (· == true) else none
theorem rule_47305c5ca850_44 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "承担" "民事责任" = some false) :
    requiredAct_47305c5ca850_44 i b r = some false := by simp [requiredAct_47305c5ca850_44, h, v]
example : requiredAct_47305c5ca850_44 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "承担" && o == "民事责任" then some true else none) = some true := by decide
example : requiredAct_47305c5ca850_44 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_47305c5ca850_44 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_47305c5ca850_44 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十五条（节选）　应当使用人工繁育子代种源
明示义务的对象、行为和履行核对
-/
def requiredAct_325032f06bc0_15 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "使用" "人工繁育子代种源").map (· == true) else none
theorem rule_325032f06bc0_15 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "使用" "人工繁育子代种源" = some false) :
    requiredAct_325032f06bc0_15 i b r = some false := by simp [requiredAct_325032f06bc0_15, h, v]
example : requiredAct_325032f06bc0_15 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "使用" && o == "人工繁育子代种源" then some true else none) = some true := by decide
example : requiredAct_325032f06bc0_15 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_325032f06bc0_15 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_325032f06bc0_15 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十六条（节选）　应当建立繁育档案
明示义务的对象、行为和履行核对
-/
def requiredAct_325032f06bc0_16 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建立" "繁育档案").map (· == true) else none
theorem rule_325032f06bc0_16 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建立" "繁育档案" = some false) :
    requiredAct_325032f06bc0_16 i b r = some false := by simp [requiredAct_325032f06bc0_16, h, v]
example : requiredAct_325032f06bc0_16 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建立" && o == "繁育档案" then some true else none) = some true := by decide
example : requiredAct_325032f06bc0_16 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_325032f06bc0_16 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_325032f06bc0_16 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
