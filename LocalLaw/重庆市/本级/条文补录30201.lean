import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第三十四条（节选）　自贸试验区应当构建全方位开放新格局
明示应办分句的履行与缺失
-/
def assess_13bb0ee18277_34 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "构建全方位开放新格局").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_13bb0ee18277_34 (s c e : Bool) (f : String → Option Bool) :
    assess_13bb0ee18277_34 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "构建全方位开放新格局" = some true := by
  cases h : f "构建全方位开放新格局" with
  | none => simp [assess_13bb0ee18277_34, h]
  | some v => cases v <;> simp [assess_13bb0ee18277_34, h, and_assoc]
example : assess_13bb0ee18277_34 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_13bb0ee18277_34 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_13bb0ee18277_34 true true false (fun _ => none) = none := by decide
example : assess_13bb0ee18277_34 true true true (fun _ => some true) = none := by decide
example : assess_13bb0ee18277_34 true false false (fun _ => some true) = none := by decide

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十五条（节选）　应当符合相关规定
明示应办分句的履行与缺失
-/
def assess_d630eb2dfddc_35 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合相关规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_d630eb2dfddc_35 (s c e : Bool) (f : String → Option Bool) :
    assess_d630eb2dfddc_35 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合相关规定" = some true := by
  cases h : f "符合相关规定" with
  | none => simp [assess_d630eb2dfddc_35, h]
  | some v => cases v <;> simp [assess_d630eb2dfddc_35, h, and_assoc]
example : assess_d630eb2dfddc_35 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_d630eb2dfddc_35 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_d630eb2dfddc_35 true true false (fun _ => none) = none := by decide
example : assess_d630eb2dfddc_35 true true true (fun _ => some true) = none := by decide
example : assess_d630eb2dfddc_35 true false false (fun _ => some true) = none := by decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第三十一条（节选）　应当立即向农业农村部门报告
明示应办分句的履行与缺失
-/
def assess_94ba3c592b64_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即向农业农村部门报告").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_94ba3c592b64_31 (s c e : Bool) (f : String → Option Bool) :
    assess_94ba3c592b64_31 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即向农业农村部门报告" = some true := by
  cases h : f "立即向农业农村部门报告" with
  | none => simp [assess_94ba3c592b64_31, h]
  | some v => cases v <;> simp [assess_94ba3c592b64_31, h, and_assoc]
example : assess_94ba3c592b64_31 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_94ba3c592b64_31 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_94ba3c592b64_31 true true false (fun _ => none) = none := by decide
example : assess_94ba3c592b64_31 true true true (fun _ => some true) = none := by decide
example : assess_94ba3c592b64_31 true false false (fun _ => some true) = none := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十一条（节选）　应当对建筑区划内依法属于全体业主共有的公共场所、公用设施用地和物业服务用房等土地房屋一并申请登记
明示应办分句的履行与缺失
-/
def assess_093e81c0475a_41 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对建筑区划内依法属于全体业主共有的公共场所、公用设施用地和物业服务用房等土地房屋一并申请登记").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_093e81c0475a_41 (s c e : Bool) (f : String → Option Bool) :
    assess_093e81c0475a_41 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对建筑区划内依法属于全体业主共有的公共场所、公用设施用地和物业服务用房等土地房屋一并申请登记" = some true := by
  cases h : f "对建筑区划内依法属于全体业主共有的公共场所、公用设施用地和物业服务用房等土地房屋一并申请登记" with
  | none => simp [assess_093e81c0475a_41, h]
  | some v => cases v <;> simp [assess_093e81c0475a_41, h, and_assoc]
example : assess_093e81c0475a_41 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_093e81c0475a_41 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_093e81c0475a_41 true true false (fun _ => none) = none := by decide
example : assess_093e81c0475a_41 true true true (fun _ => some true) = none := by decide
example : assess_093e81c0475a_41 true false false (fun _ => some true) = none := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第二十一条（节选）　家庭暴力加害人不得干涉、阻挠上述人员履行强制报告义务
明示禁止分句的触发与排除
-/
def assess_dc0456dfb0b0_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "干涉、阻挠上述人员履行强制报告义务").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_dc0456dfb0b0_21 (s c e : Bool) (f : String → Option Bool) :
    assess_dc0456dfb0b0_21 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "干涉、阻挠上述人员履行强制报告义务" = some true := by
  cases h : f "干涉、阻挠上述人员履行强制报告义务" with
  | none => simp [assess_dc0456dfb0b0_21, h]
  | some v => cases v <;> simp [assess_dc0456dfb0b0_21, h, and_assoc]
example : assess_dc0456dfb0b0_21 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_dc0456dfb0b0_21 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_dc0456dfb0b0_21 true true false (fun _ => none) = none := by decide
example : assess_dc0456dfb0b0_21 true true true (fun _ => some true) = none := by decide
example : assess_dc0456dfb0b0_21 true false false (fun _ => some true) = none := by decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第四条（节选）　鼓励国内外经济组织或者个人依法投资建设、经营港口
明示鼓励分句的参与记录
-/
def assess_cc0e1a55e400_4 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "国内外经济组织或者个人依法投资建设、经营港口").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_cc0e1a55e400_4 (s c e : Bool) (f : String → Option Bool) :
    assess_cc0e1a55e400_4 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "国内外经济组织或者个人依法投资建设、经营港口" = some true := by
  cases h : f "国内外经济组织或者个人依法投资建设、经营港口" with
  | none => simp [assess_cc0e1a55e400_4, h]
  | some v => cases v <;> simp [assess_cc0e1a55e400_4, h, and_assoc]
example : assess_cc0e1a55e400_4 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_cc0e1a55e400_4 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_cc0e1a55e400_4 true true false (fun _ => none) = none := by decide
example : assess_cc0e1a55e400_4 true true true (fun _ => some true) = none := by decide
example : assess_cc0e1a55e400_4 true false false (fun _ => some true) = none := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十八条（节选）　不得篡改、虚构、泄露、窃取、隐匿、违规删除或者非法买卖社会信用信息
明示禁止分句的触发与排除
-/
def assess_380fb232551f_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "篡改、虚构、泄露、窃取、隐匿、违规删除或者非法买卖社会信用信息").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_380fb232551f_28 (s c e : Bool) (f : String → Option Bool) :
    assess_380fb232551f_28 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "篡改、虚构、泄露、窃取、隐匿、违规删除或者非法买卖社会信用信息" = some true := by
  cases h : f "篡改、虚构、泄露、窃取、隐匿、违规删除或者非法买卖社会信用信息" with
  | none => simp [assess_380fb232551f_28, h]
  | some v => cases v <;> simp [assess_380fb232551f_28, h, and_assoc]
example : assess_380fb232551f_28 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_380fb232551f_28 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_380fb232551f_28 true true false (fun _ => none) = none := by decide
example : assess_380fb232551f_28 true true true (fun _ => some true) = none := by decide
example : assess_380fb232551f_28 true false false (fun _ => some true) = none := by decide

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十八条（节选）　货运经营者应当在核定的道路运输业务范围内经营
明示应办分句的履行与缺失
-/
def assess_054a00526d21_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在核定的道路运输业务范围内经营").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_054a00526d21_28 (s c e : Bool) (f : String → Option Bool) :
    assess_054a00526d21_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在核定的道路运输业务范围内经营" = some true := by
  cases h : f "在核定的道路运输业务范围内经营" with
  | none => simp [assess_054a00526d21_28, h]
  | some v => cases v <;> simp [assess_054a00526d21_28, h, and_assoc]
example : assess_054a00526d21_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_054a00526d21_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_054a00526d21_28 true true false (fun _ => none) = none := by decide
example : assess_054a00526d21_28 true true true (fun _ => some true) = none := by decide
example : assess_054a00526d21_28 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
