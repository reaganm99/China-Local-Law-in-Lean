import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第十一条（节选）　应当采取措施
明示义务的对象、行为和履行核对
-/
def requiredAct_6a3d19fac669_11 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "采取" "措施").map (· == true) else none
theorem rule_6a3d19fac669_11 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "采取" "措施" = some false) :
    requiredAct_6a3d19fac669_11 i b r = some false := by simp [requiredAct_6a3d19fac669_11, h, v]
example : requiredAct_6a3d19fac669_11 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "采取" && o == "措施" then some true else none) = some true := by decide
example : requiredAct_6a3d19fac669_11 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_6a3d19fac669_11 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_6a3d19fac669_11 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第二十一条（节选）　应当开设国防教育专栏
明示义务的对象、行为和履行核对
-/
def requiredAct_6a3d19fac669_21 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "开设" "国防教育专栏").map (· == true) else none
theorem rule_6a3d19fac669_21 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "开设" "国防教育专栏" = some false) :
    requiredAct_6a3d19fac669_21 i b r = some false := by simp [requiredAct_6a3d19fac669_21, h, v]
example : requiredAct_6a3d19fac669_21 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "开设" && o == "国防教育专栏" then some true else none) = some true := by decide
example : requiredAct_6a3d19fac669_21 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_6a3d19fac669_21 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_6a3d19fac669_21 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第二十三条（节选）　应当及时报告公安机关
明示义务的对象、行为和履行核对
-/
def requiredAct_796b1feae33f_23 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "及时报告" "公安机关").map (· == true) else none
theorem rule_796b1feae33f_23 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "及时报告" "公安机关" = some false) :
    requiredAct_796b1feae33f_23 i b r = some false := by simp [requiredAct_796b1feae33f_23, h, v]
example : requiredAct_796b1feae33f_23 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "及时报告" && o == "公安机关" then some true else none) = some true := by decide
example : requiredAct_796b1feae33f_23 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_796b1feae33f_23 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_796b1feae33f_23 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十二条（节选）　应当组织民兵积极参与社会治安综合治理
明示义务的对象、行为和履行核对
-/
def requiredAct_786122e6c2d3_22 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "组织" "民兵积极参与社会治安综合治理").map (· == true) else none
theorem rule_786122e6c2d3_22 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "组织" "民兵积极参与社会治安综合治理" = some false) :
    requiredAct_786122e6c2d3_22 i b r = some false := by simp [requiredAct_786122e6c2d3_22, h, v]
example : requiredAct_786122e6c2d3_22 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "组织" && o == "民兵积极参与社会治安综合治理" then some true else none) = some true := by decide
example : requiredAct_786122e6c2d3_22 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_786122e6c2d3_22 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_786122e6c2d3_22 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第十九条（节选）　应当告知患者停用后可能存在的风险、不良反应、救济措施等
明示义务的对象、行为和履行核对
-/
def requiredAct_872ae7fb70a9_19 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "告知" "患者停用后可能存在的风险、不良反应、救济措施等").map (· == true) else none
theorem rule_872ae7fb70a9_19 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "告知" "患者停用后可能存在的风险、不良反应、救济措施等" = some false) :
    requiredAct_872ae7fb70a9_19 i b r = some false := by simp [requiredAct_872ae7fb70a9_19, h, v]
example : requiredAct_872ae7fb70a9_19 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "告知" && o == "患者停用后可能存在的风险、不良反应、救济措施等" then some true else none) = some true := by decide
example : requiredAct_872ae7fb70a9_19 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_872ae7fb70a9_19 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_872ae7fb70a9_19 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三条（节选）　应当贯彻总体国家安全观
明示义务的对象、行为和履行核对
-/
def requiredAct_b68416f482f4_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "贯彻" "总体国家安全观").map (· == true) else none
theorem rule_b68416f482f4_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "贯彻" "总体国家安全观" = some false) :
    requiredAct_b68416f482f4_3 i b r = some false := by simp [requiredAct_b68416f482f4_3, h, v]
example : requiredAct_b68416f482f4_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "贯彻" && o == "总体国家安全观" then some true else none) = some true := by decide
example : requiredAct_b68416f482f4_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_b68416f482f4_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_b68416f482f4_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第八条（节选）　应当组织专家论证
明示义务的对象、行为和履行核对
-/
def requiredAct_b68416f482f4_8 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "组织" "专家论证").map (· == true) else none
theorem rule_b68416f482f4_8 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "组织" "专家论证" = some false) :
    requiredAct_b68416f482f4_8 i b r = some false := by simp [requiredAct_b68416f482f4_8, h, v]
example : requiredAct_b68416f482f4_8 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "组织" && o == "专家论证" then some true else none) = some true := by decide
example : requiredAct_b68416f482f4_8 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_b68416f482f4_8 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_b68416f482f4_8 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
