import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十一条（节选）　应当严格遵守国家和自治区有关标准和规范
明示义务的对象、行为和履行核对
-/
def requiredAct_76a53ed93c63_31 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格遵守" "国家和自治区有关标准和规范").map (· == true) else none
theorem rule_76a53ed93c63_31 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格遵守" "国家和自治区有关标准和规范" = some false) :
    requiredAct_76a53ed93c63_31 i b r = some false := by simp [requiredAct_76a53ed93c63_31, h, v]
example : requiredAct_76a53ed93c63_31 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格遵守" && o == "国家和自治区有关标准和规范" then some true else none) = some true := by decide
example : requiredAct_76a53ed93c63_31 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_76a53ed93c63_31 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_76a53ed93c63_31 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十二条（节选）　应当履行请假手续并定期与所在民兵、预备役部队组织联系
明示义务的对象、行为和履行核对
-/
def requiredAct_256171ac2db3_12 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "履行" "请假手续并定期与所在民兵、预备役部队组织联系").map (· == true) else none
theorem rule_256171ac2db3_12 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "履行" "请假手续并定期与所在民兵、预备役部队组织联系" = some false) :
    requiredAct_256171ac2db3_12 i b r = some false := by simp [requiredAct_256171ac2db3_12, h, v]
example : requiredAct_256171ac2db3_12 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "履行" && o == "请假手续并定期与所在民兵、预备役部队组织联系" then some true else none) = some true := by decide
example : requiredAct_256171ac2db3_12 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_256171ac2db3_12 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_256171ac2db3_12 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十三条（节选）　必须严格执行报批程序
明示义务的对象、行为和履行核对
-/
def requiredAct_256171ac2db3_23 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格执行" "报批程序").map (· == true) else none
theorem rule_256171ac2db3_23 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格执行" "报批程序" = some false) :
    requiredAct_256171ac2db3_23 i b r = some false := by simp [requiredAct_256171ac2db3_23, h, v]
example : requiredAct_256171ac2db3_23 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格执行" && o == "报批程序" then some true else none) = some true := by decide
example : requiredAct_256171ac2db3_23 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_256171ac2db3_23 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_256171ac2db3_23 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十九条（节选）　必须遵守维护管理和安全保护的有关规定
明示义务的对象、行为和履行核对
-/
def requiredAct_9d7d8f4f1e0e_19 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "遵守" "维护管理和安全保护的有关规定").map (· == true) else none
theorem rule_9d7d8f4f1e0e_19 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "遵守" "维护管理和安全保护的有关规定" = some false) :
    requiredAct_9d7d8f4f1e0e_19 i b r = some false := by simp [requiredAct_9d7d8f4f1e0e_19, h, v]
example : requiredAct_9d7d8f4f1e0e_19 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "遵守" && o == "维护管理和安全保护的有关规定" then some true else none) = some true := by decide
example : requiredAct_9d7d8f4f1e0e_19 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_9d7d8f4f1e0e_19 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_9d7d8f4f1e0e_19 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十四条（节选）　应当开设国防教育栏目、节目
明示义务的对象、行为和履行核对
-/
def requiredAct_d3b9d52bebc2_14 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "开设" "国防教育栏目、节目").map (· == true) else none
theorem rule_d3b9d52bebc2_14 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "开设" "国防教育栏目、节目" = some false) :
    requiredAct_d3b9d52bebc2_14 i b r = some false := by simp [requiredAct_d3b9d52bebc2_14, h, v]
example : requiredAct_d3b9d52bebc2_14 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "开设" && o == "国防教育栏目、节目" then some true else none) = some true := by decide
example : requiredAct_d3b9d52bebc2_14 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_d3b9d52bebc2_14 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_d3b9d52bebc2_14 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十九条（节选）　必须严格执行行业安全规程和瓦斯检查制度
明示义务的对象、行为和履行核对
-/
def requiredAct_0e915245e41b_19 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "严格执行" "行业安全规程和瓦斯检查制度").map (· == true) else none
theorem rule_0e915245e41b_19 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "严格执行" "行业安全规程和瓦斯检查制度" = some false) :
    requiredAct_0e915245e41b_19 i b r = some false := by simp [requiredAct_0e915245e41b_19, h, v]
example : requiredAct_0e915245e41b_19 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "严格执行" && o == "行业安全规程和瓦斯检查制度" then some true else none) = some true := by decide
example : requiredAct_0e915245e41b_19 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_0e915245e41b_19 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_0e915245e41b_19 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十六条（节选）　应当采取删除、屏蔽、断开链接、终止交易和服务等必要措施
明示义务的对象、行为和履行核对
-/
def requiredAct_acb9fa39af93_46 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "采取" "删除、屏蔽、断开链接、终止交易和服务等必要措施").map (· == true) else none
theorem rule_acb9fa39af93_46 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "采取" "删除、屏蔽、断开链接、终止交易和服务等必要措施" = some false) :
    requiredAct_acb9fa39af93_46 i b r = some false := by simp [requiredAct_acb9fa39af93_46, h, v]
example : requiredAct_acb9fa39af93_46 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "采取" && o == "删除、屏蔽、断开链接、终止交易和服务等必要措施" then some true else none) = some true := by decide
example : requiredAct_acb9fa39af93_46 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_acb9fa39af93_46 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_acb9fa39af93_46 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十六条（节选）　应当执行国家密码管理的有关规定
明示义务的对象、行为和履行核对
-/
def requiredAct_9eda0f7342eb_16 (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "执行" "国家密码管理的有关规定").map (· == true) else none
theorem rule_9eda0f7342eb_16 (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "执行" "国家密码管理的有关规定" = some false) :
    requiredAct_9eda0f7342eb_16 i b r = some false := by simp [requiredAct_9eda0f7342eb_16, h, v]
example : requiredAct_9eda0f7342eb_16 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "执行" && o == "国家密码管理的有关规定" then some true else none) = some true := by decide
example : requiredAct_9eda0f7342eb_16 2 (fun _ => some true) (fun _ _ _ => some false) = some false := by decide
example : requiredAct_9eda0f7342eb_16 2 (fun _ => some false) (fun _ _ _ => some false) = none := by decide
example : requiredAct_9eda0f7342eb_16 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide

end LocalLaw.Supplement
