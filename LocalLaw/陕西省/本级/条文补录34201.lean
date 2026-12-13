import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第十四条（节选）　应当结合不同人群特点
明示义务的对象、行为和履行核对
-/
def requiredAct_828322b7f24b_14 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "结合" "不同人群特点").map (· == true) else none
theorem rule_828322b7f24b_14 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "结合" "不同人群特点" = some false) :
    requiredAct_828322b7f24b_14 i b r = some false := by simp [requiredAct_828322b7f24b_14, h, v]
example : requiredAct_828322b7f24b_14 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "结合" && o == "不同人群特点" then some true else none) = some true := by decide
example : requiredAct_828322b7f24b_14 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_828322b7f24b_14 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_828322b7f24b_14 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第七条（节选）　应当建立健全辐射安全管理责任制度
明示义务的对象、行为和履行核对
-/
def requiredAct_66410aa3f088_7 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建立健全" "辐射安全管理责任制度").map (· == true) else none
theorem rule_66410aa3f088_7 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建立健全" "辐射安全管理责任制度" = some false) :
    requiredAct_66410aa3f088_7 i b r = some false := by simp [requiredAct_66410aa3f088_7, h, v]
example : requiredAct_66410aa3f088_7 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建立健全" && o == "辐射安全管理责任制度" then some true else none) = some true := by decide
example : requiredAct_66410aa3f088_7 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_66410aa3f088_7 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_66410aa3f088_7 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第五条（节选）　应当服从国家经济建设大局
明示义务的对象、行为和履行核对
-/
def requiredAct_44d0d7093bf8_5 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "服从" "国家经济建设大局").map (· == true) else none
theorem rule_44d0d7093bf8_5 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "服从" "国家经济建设大局" = some false) :
    requiredAct_44d0d7093bf8_5 i b r = some false := by simp [requiredAct_44d0d7093bf8_5, h, v]
example : requiredAct_44d0d7093bf8_5 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "服从" && o == "国家经济建设大局" then some true else none) = some true := by decide
example : requiredAct_44d0d7093bf8_5 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_44d0d7093bf8_5 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_44d0d7093bf8_5 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第三十三条（节选）　应当配合公安部门做好重大节日、重大活动的安全保卫工作
明示义务的对象、行为和履行核对
-/
def requiredAct_44d0d7093bf8_33 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "配合" "公安部门做好重大节日、重大活动的安全保卫工作").map (· == true) else none
theorem rule_44d0d7093bf8_33 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "配合" "公安部门做好重大节日、重大活动的安全保卫工作" = some false) :
    requiredAct_44d0d7093bf8_33 i b r = some false := by simp [requiredAct_44d0d7093bf8_33, h, v]
example : requiredAct_44d0d7093bf8_33 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "配合" && o == "公安部门做好重大节日、重大活动的安全保卫工作" then some true else none) = some true := by decide
example : requiredAct_44d0d7093bf8_33 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_44d0d7093bf8_33 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_44d0d7093bf8_33 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
