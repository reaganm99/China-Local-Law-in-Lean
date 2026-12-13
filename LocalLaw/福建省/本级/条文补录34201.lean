import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十六条（节选）　应当接受财政、审计等部门的监督
明示义务的对象、行为和履行核对
-/
def requiredAct_1a48c0d79d73_26 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "接受" "财政、审计等部门的监督").map (· == true) else none
theorem rule_1a48c0d79d73_26 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "接受" "财政、审计等部门的监督" = some false) :
    requiredAct_1a48c0d79d73_26 i b r = some false := by simp [requiredAct_1a48c0d79d73_26, h, v]
example : requiredAct_1a48c0d79d73_26 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "接受" && o == "财政、审计等部门的监督" then some true else none) = some true := by decide
example : requiredAct_1a48c0d79d73_26 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_1a48c0d79d73_26 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_1a48c0d79d73_26 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三十六条（节选）　应当遵守本条例和国家有关网络安全、互联网信息服务管理的规定
明示义务的对象、行为和履行核对
-/
def requiredAct_863a85107256_36 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "遵守" "本条例和国家有关网络安全、互联网信息服务管理的规定").map (· == true) else none
theorem rule_863a85107256_36 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "遵守" "本条例和国家有关网络安全、互联网信息服务管理的规定" = some false) :
    requiredAct_863a85107256_36 i b r = some false := by simp [requiredAct_863a85107256_36, h, v]
example : requiredAct_863a85107256_36 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "遵守" && o == "本条例和国家有关网络安全、互联网信息服务管理的规定" then some true else none) = some true := by decide
example : requiredAct_863a85107256_36 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_863a85107256_36 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_863a85107256_36 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十五条（节选）　应当建立完善网络安全管理制度
明示义务的对象、行为和履行核对
-/
def requiredAct_d97fede34703_25 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "建立完善" "网络安全管理制度").map (· == true) else none
theorem rule_d97fede34703_25 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "建立完善" "网络安全管理制度" = some false) :
    requiredAct_d97fede34703_25 i b r = some false := by simp [requiredAct_d97fede34703_25, h, v]
example : requiredAct_d97fede34703_25 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "建立完善" && o == "网络安全管理制度" then some true else none) = some true := by decide
example : requiredAct_d97fede34703_25 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d97fede34703_25 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d97fede34703_25 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第三条（节选）　应当坚持平战结合
明示义务的对象、行为和履行核对
-/
def requiredAct_d3a595e3c30e_3 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "坚持" "平战结合").map (· == true) else none
theorem rule_d3a595e3c30e_3 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "坚持" "平战结合" = some false) :
    requiredAct_d3a595e3c30e_3 i b r = some false := by simp [requiredAct_d3a595e3c30e_3, h, v]
example : requiredAct_d3a595e3c30e_3 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "坚持" && o == "平战结合" then some true else none) = some true := by decide
example : requiredAct_d3a595e3c30e_3 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d3a595e3c30e_3 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d3a595e3c30e_3 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第二十二条（节选）　应当结合实际情况
明示义务的对象、行为和履行核对
-/
def requiredAct_05f9d2d1a38a_22 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "结合" "实际情况").map (· == true) else none
theorem rule_05f9d2d1a38a_22 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "结合" "实际情况" = some false) :
    requiredAct_05f9d2d1a38a_22 i b r = some false := by simp [requiredAct_05f9d2d1a38a_22, h, v]
example : requiredAct_05f9d2d1a38a_22 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "结合" && o == "实际情况" then some true else none) = some true := by decide
example : requiredAct_05f9d2d1a38a_22 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_05f9d2d1a38a_22 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_05f9d2d1a38a_22 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第二十七条（节选）　应当开设国防教育节目或者栏目
明示义务的对象、行为和履行核对
-/
def requiredAct_05f9d2d1a38a_27 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "开设" "国防教育节目或者栏目").map (· == true) else none
theorem rule_05f9d2d1a38a_27 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "开设" "国防教育节目或者栏目" = some false) :
    requiredAct_05f9d2d1a38a_27 i b r = some false := by simp [requiredAct_05f9d2d1a38a_27, h, v]
example : requiredAct_05f9d2d1a38a_27 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "开设" && o == "国防教育节目或者栏目" then some true else none) = some true := by decide
example : requiredAct_05f9d2d1a38a_27 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_05f9d2d1a38a_27 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_05f9d2d1a38a_27 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第三十一条（节选）　应当纳入评选文明单位、文明学校、文明社区、文明村镇等社会主义精神文明建设和创建双拥模范城市的考核内容
明示义务的对象、行为和履行核对
-/
def requiredAct_05f9d2d1a38a_31 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "纳入" "评选文明单位、文明学校、文明社区、文明村镇等社会主义精神文明建设和创建双拥模范城市的考核内容").map (· == true) else none
theorem rule_05f9d2d1a38a_31 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "纳入" "评选文明单位、文明学校、文明社区、文明村镇等社会主义精神文明建设和创建双拥模范城市的考核内容" = some false) :
    requiredAct_05f9d2d1a38a_31 i b r = some false := by simp [requiredAct_05f9d2d1a38a_31, h, v]
example : requiredAct_05f9d2d1a38a_31 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "纳入" && o == "评选文明单位、文明学校、文明社区、文明村镇等社会主义精神文明建设和创建双拥模范城市的考核内容" then some true else none) = some true := by decide
example : requiredAct_05f9d2d1a38a_31 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_05f9d2d1a38a_31 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_05f9d2d1a38a_31 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第二十五条（节选）　应当加强行业自律
明示义务的对象、行为和履行核对
-/
def requiredAct_9a3a72d2880f_25 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "加强" "行业自律").map (· == true) else none
theorem rule_9a3a72d2880f_25 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "加强" "行业自律" = some false) :
    requiredAct_9a3a72d2880f_25 i b r = some false := by simp [requiredAct_9a3a72d2880f_25, h, v]
example : requiredAct_9a3a72d2880f_25 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "加强" && o == "行业自律" then some true else none) = some true := by decide
example : requiredAct_9a3a72d2880f_25 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_9a3a72d2880f_25 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_9a3a72d2880f_25 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第二十四条（节选）　应当及时报告公安机关并协助调查取证
明示义务的对象、行为和履行核对
-/
def requiredAct_573f0acfc483_24 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "及时报告" "公安机关并协助调查取证").map (· == true) else none
theorem rule_573f0acfc483_24 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "及时报告" "公安机关并协助调查取证" = some false) :
    requiredAct_573f0acfc483_24 i b r = some false := by simp [requiredAct_573f0acfc483_24, h, v]
example : requiredAct_573f0acfc483_24 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "及时报告" && o == "公安机关并协助调查取证" then some true else none) = some true := by decide
example : requiredAct_573f0acfc483_24 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_573f0acfc483_24 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_573f0acfc483_24 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
