import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第十一条（节选）　鼓励港澳投资者在本省参与先进制造业集群和优势产业链建设
明示鼓励分句的参与记录
-/
def assess_9387840c209b_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "港澳投资者在本省参与先进制造业集群和优势产业链建设").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_9387840c209b_11 (s c e : Bool) (f : String → Option Bool) :
    assess_9387840c209b_11 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "港澳投资者在本省参与先进制造业集群和优势产业链建设" = some true := by
  cases h : f "港澳投资者在本省参与先进制造业集群和优势产业链建设" with
  | none => simp [assess_9387840c209b_11, h]
  | some v => cases v <;> simp [assess_9387840c209b_11, h, and_assoc]
example : assess_9387840c209b_11 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_9387840c209b_11 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_9387840c209b_11 true true false (fun _ => none) = none := by decide
example : assess_9387840c209b_11 true true true (fun _ => some true) = none := by decide
example : assess_9387840c209b_11 true false false (fun _ => some true) = none := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第二十四条（节选）　应当制止其乘车
明示应办分句的履行与缺失
-/
def assess_fc8eb89f6135_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "制止其乘车").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_fc8eb89f6135_24 (s c e : Bool) (f : String → Option Bool) :
    assess_fc8eb89f6135_24 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "制止其乘车" = some true := by
  cases h : f "制止其乘车" with
  | none => simp [assess_fc8eb89f6135_24, h]
  | some v => cases v <;> simp [assess_fc8eb89f6135_24, h, and_assoc]
example : assess_fc8eb89f6135_24 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_fc8eb89f6135_24 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_fc8eb89f6135_24 true true false (fun _ => none) = none := by decide
example : assess_fc8eb89f6135_24 true true true (fun _ => some true) = none := by decide
example : assess_fc8eb89f6135_24 true false false (fun _ => some true) = none := by decide

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二十六条（节选）　应当告知其所有人停止使用并及时排除隐患
明示应办分句的履行与缺失
-/
def assess_6b293e4f4efd_26 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "告知其所有人停止使用并及时排除隐患").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_6b293e4f4efd_26 (s c e : Bool) (f : String → Option Bool) :
    assess_6b293e4f4efd_26 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "告知其所有人停止使用并及时排除隐患" = some true := by
  cases h : f "告知其所有人停止使用并及时排除隐患" with
  | none => simp [assess_6b293e4f4efd_26, h]
  | some v => cases v <;> simp [assess_6b293e4f4efd_26, h, and_assoc]
example : assess_6b293e4f4efd_26 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_6b293e4f4efd_26 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_6b293e4f4efd_26 true true false (fun _ => none) = none := by decide
example : assess_6b293e4f4efd_26 true true true (fun _ => some true) = none := by decide
example : assess_6b293e4f4efd_26 true false false (fun _ => some true) = none := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第二十条（节选）　应当给予批评教育
明示应办分句的履行与缺失
-/
def assess_dd8c7fba045f_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "给予批评教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dd8c7fba045f_20 (s c e : Bool) (f : String → Option Bool) :
    assess_dd8c7fba045f_20 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "给予批评教育" = some true := by
  cases h : f "给予批评教育" with
  | none => simp [assess_dd8c7fba045f_20, h]
  | some v => cases v <;> simp [assess_dd8c7fba045f_20, h, and_assoc]
example : assess_dd8c7fba045f_20 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dd8c7fba045f_20 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dd8c7fba045f_20 true true false (fun _ => none) = none := by decide
example : assess_dd8c7fba045f_20 true true true (fun _ => some true) = none := by decide
example : assess_dd8c7fba045f_20 true false false (fun _ => some true) = none := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十条（节选）　应当接受心理辅导与行为矫治
明示应办分句的履行与缺失
-/
def assess_dd8c7fba045f_40 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "接受心理辅导与行为矫治").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_dd8c7fba045f_40 (s c e : Bool) (f : String → Option Bool) :
    assess_dd8c7fba045f_40 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "接受心理辅导与行为矫治" = some true := by
  cases h : f "接受心理辅导与行为矫治" with
  | none => simp [assess_dd8c7fba045f_40, h]
  | some v => cases v <;> simp [assess_dd8c7fba045f_40, h, and_assoc]
example : assess_dd8c7fba045f_40 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_dd8c7fba045f_40 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_dd8c7fba045f_40 true true false (fun _ => none) = none := by decide
example : assess_dd8c7fba045f_40 true true true (fun _ => some true) = none := by decide
example : assess_dd8c7fba045f_40 true false false (fun _ => some true) = none := by decide

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第二十七条（节选）　不得利用职务之便索要、非法收受财物或者牟取其他不正当利益
明示禁止分句的触发与排除
-/
def assess_cbe0ac9e59a3_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "利用职务之便索要、非法收受财物或者牟取其他不正当利益").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_cbe0ac9e59a3_27 (s c e : Bool) (f : String → Option Bool) :
    assess_cbe0ac9e59a3_27 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "利用职务之便索要、非法收受财物或者牟取其他不正当利益" = some true := by
  cases h : f "利用职务之便索要、非法收受财物或者牟取其他不正当利益" with
  | none => simp [assess_cbe0ac9e59a3_27, h]
  | some v => cases v <;> simp [assess_cbe0ac9e59a3_27, h, and_assoc]
example : assess_cbe0ac9e59a3_27 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_cbe0ac9e59a3_27 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_cbe0ac9e59a3_27 true true false (fun _ => none) = none := by decide
example : assess_cbe0ac9e59a3_27 true true true (fun _ => some true) = none := by decide
example : assess_cbe0ac9e59a3_27 true false false (fun _ => some true) = none := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第六十三条（节选）　不得超过规定的排放标准
明示禁止分句的触发与排除
-/
def assess_30fd59594ff7_63 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "超过规定的排放标准").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_30fd59594ff7_63 (s c e : Bool) (f : String → Option Bool) :
    assess_30fd59594ff7_63 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "超过规定的排放标准" = some true := by
  cases h : f "超过规定的排放标准" with
  | none => simp [assess_30fd59594ff7_63, h]
  | some v => cases v <;> simp [assess_30fd59594ff7_63, h, and_assoc]
example : assess_30fd59594ff7_63 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_30fd59594ff7_63 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_30fd59594ff7_63 true true false (fun _ => none) = none := by decide
example : assess_30fd59594ff7_63 true true true (fun _ => some true) = none := by decide
example : assess_30fd59594ff7_63 true false false (fun _ => some true) = none := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二十三条（节选）　应当建立并实施安全生产班前会制度
明示应办分句的履行与缺失
-/
def assess_003a0d56f5bc_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立并实施安全生产班前会制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_003a0d56f5bc_23 (s c e : Bool) (f : String → Option Bool) :
    assess_003a0d56f5bc_23 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立并实施安全生产班前会制度" = some true := by
  cases h : f "建立并实施安全生产班前会制度" with
  | none => simp [assess_003a0d56f5bc_23, h]
  | some v => cases v <;> simp [assess_003a0d56f5bc_23, h, and_assoc]
example : assess_003a0d56f5bc_23 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_003a0d56f5bc_23 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_003a0d56f5bc_23 true true false (fun _ => none) = none := by decide
example : assess_003a0d56f5bc_23 true true true (fun _ => some true) = none := by decide
example : assess_003a0d56f5bc_23 true false false (fun _ => some true) = none := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第十九条（节选）　应当采取适当措施予以制止
明示应办分句的履行与缺失
-/
def assess_35d9f85b351c_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "采取适当措施予以制止").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_35d9f85b351c_19 (s c e : Bool) (f : String → Option Bool) :
    assess_35d9f85b351c_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "采取适当措施予以制止" = some true := by
  cases h : f "采取适当措施予以制止" with
  | none => simp [assess_35d9f85b351c_19, h]
  | some v => cases v <;> simp [assess_35d9f85b351c_19, h, and_assoc]
example : assess_35d9f85b351c_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_35d9f85b351c_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_35d9f85b351c_19 true true false (fun _ => none) = none := by decide
example : assess_35d9f85b351c_19 true true true (fun _ => some true) = none := by decide
example : assess_35d9f85b351c_19 true false false (fun _ => some true) = none := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十八条（节选）　必须立即派员赴现场进行严格的卫生处理
明示必办分句的履行与缺失
-/
def assess_2393661c19f3_28 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "立即派员赴现场进行严格的卫生处理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_2393661c19f3_28 (s c e : Bool) (f : String → Option Bool) :
    assess_2393661c19f3_28 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "立即派员赴现场进行严格的卫生处理" = some true := by
  cases h : f "立即派员赴现场进行严格的卫生处理" with
  | none => simp [assess_2393661c19f3_28, h]
  | some v => cases v <;> simp [assess_2393661c19f3_28, h, and_assoc]
example : assess_2393661c19f3_28 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_2393661c19f3_28 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_2393661c19f3_28 true true false (fun _ => none) = none := by decide
example : assess_2393661c19f3_28 true true true (fun _ => some true) = none := by decide
example : assess_2393661c19f3_28 true false false (fun _ => some true) = none := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第十八条（节选）　应当综合分析各地测报数据
明示应办分句的履行与缺失
-/
def assess_e69e766c658f_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "综合分析各地测报数据").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_e69e766c658f_18 (s c e : Bool) (f : String → Option Bool) :
    assess_e69e766c658f_18 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "综合分析各地测报数据" = some true := by
  cases h : f "综合分析各地测报数据" with
  | none => simp [assess_e69e766c658f_18, h]
  | some v => cases v <;> simp [assess_e69e766c658f_18, h, and_assoc]
example : assess_e69e766c658f_18 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_e69e766c658f_18 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_e69e766c658f_18 true true false (fun _ => none) = none := by decide
example : assess_e69e766c658f_18 true true true (fun _ => some true) = none := by decide
example : assess_e69e766c658f_18 true false false (fun _ => some true) = none := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第三十五条（节选）　应当公正、文明执法
明示应办分句的履行与缺失
-/
def assess_0ff3dfd51d73_35 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "公正、文明执法").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0ff3dfd51d73_35 (s c e : Bool) (f : String → Option Bool) :
    assess_0ff3dfd51d73_35 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "公正、文明执法" = some true := by
  cases h : f "公正、文明执法" with
  | none => simp [assess_0ff3dfd51d73_35, h]
  | some v => cases v <;> simp [assess_0ff3dfd51d73_35, h, and_assoc]
example : assess_0ff3dfd51d73_35 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0ff3dfd51d73_35 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0ff3dfd51d73_35 true true false (fun _ => none) = none := by decide
example : assess_0ff3dfd51d73_35 true true true (fun _ => some true) = none := by decide
example : assess_0ff3dfd51d73_35 true false false (fun _ => some true) = none := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第三十五条（节选）　应当依法取得相应海域的海域使用权、采矿权
明示应办分句的履行与缺失
-/
def assess_4a1e892b9c1c_35 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法取得相应海域的海域使用权、采矿权").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4a1e892b9c1c_35 (s c e : Bool) (f : String → Option Bool) :
    assess_4a1e892b9c1c_35 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法取得相应海域的海域使用权、采矿权" = some true := by
  cases h : f "依法取得相应海域的海域使用权、采矿权" with
  | none => simp [assess_4a1e892b9c1c_35, h]
  | some v => cases v <;> simp [assess_4a1e892b9c1c_35, h, and_assoc]
example : assess_4a1e892b9c1c_35 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4a1e892b9c1c_35 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4a1e892b9c1c_35 true true false (fun _ => none) = none := by decide
example : assess_4a1e892b9c1c_35 true true true (fun _ => some true) = none := by decide
example : assess_4a1e892b9c1c_35 true false false (fun _ => some true) = none := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二十条（节选）　禁止使用可视化设备、遥控器具垂钓
禁止性分句的行为核对
-/
def assess_9467bd115ba2_20 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用可视化设备、遥控器具垂钓").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_9467bd115ba2_20 (s c e : Bool) (f : String → Option Bool) :
    assess_9467bd115ba2_20 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用可视化设备、遥控器具垂钓" = some true := by
  cases h : f "使用可视化设备、遥控器具垂钓" with
  | none => simp [assess_9467bd115ba2_20, h]
  | some v => cases v <;> simp [assess_9467bd115ba2_20, h, and_assoc]
example : assess_9467bd115ba2_20 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_9467bd115ba2_20 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_9467bd115ba2_20 true true false (fun _ => none) = none := by decide
example : assess_9467bd115ba2_20 true true true (fun _ => some true) = none := by decide
example : assess_9467bd115ba2_20 true false false (fun _ => some true) = none := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十八条（节选）　鼓励吸烟者停止吸烟一天
明示鼓励分句的参与记录
-/
def assess_2229c3ad0e74_38 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "吸烟者停止吸烟一天").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_2229c3ad0e74_38 (s c e : Bool) (f : String → Option Bool) :
    assess_2229c3ad0e74_38 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "吸烟者停止吸烟一天" = some true := by
  cases h : f "吸烟者停止吸烟一天" with
  | none => simp [assess_2229c3ad0e74_38, h]
  | some v => cases v <;> simp [assess_2229c3ad0e74_38, h, and_assoc]
example : assess_2229c3ad0e74_38 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_2229c3ad0e74_38 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_2229c3ad0e74_38 true true false (fun _ => none) = none := by decide
example : assess_2229c3ad0e74_38 true true true (fun _ => some true) = none := by decide
example : assess_2229c3ad0e74_38 true false false (fun _ => some true) = none := by decide

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第三十二条（节选）　应当符合伦理原则
明示应办分句的履行与缺失
-/
def assess_022ee3b00685_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合伦理原则").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_022ee3b00685_32 (s c e : Bool) (f : String → Option Bool) :
    assess_022ee3b00685_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合伦理原则" = some true := by
  cases h : f "符合伦理原则" with
  | none => simp [assess_022ee3b00685_32, h]
  | some v => cases v <;> simp [assess_022ee3b00685_32, h, and_assoc]
example : assess_022ee3b00685_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_022ee3b00685_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_022ee3b00685_32 true true false (fun _ => none) = none := by decide
example : assess_022ee3b00685_32 true true true (fun _ => some true) = none := by decide
example : assess_022ee3b00685_32 true false false (fun _ => some true) = none := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第十条（节选）　应当成立专门机构或者配备专职、兼职管理人员
明示应办分句的履行与缺失
-/
def assess_b2882868ba6d_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "成立专门机构或者配备专职、兼职管理人员").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b2882868ba6d_10 (s c e : Bool) (f : String → Option Bool) :
    assess_b2882868ba6d_10 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "成立专门机构或者配备专职、兼职管理人员" = some true := by
  cases h : f "成立专门机构或者配备专职、兼职管理人员" with
  | none => simp [assess_b2882868ba6d_10, h]
  | some v => cases v <;> simp [assess_b2882868ba6d_10, h, and_assoc]
example : assess_b2882868ba6d_10 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b2882868ba6d_10 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b2882868ba6d_10 true true false (fun _ => none) = none := by decide
example : assess_b2882868ba6d_10 true true true (fun _ => some true) = none := by decide
example : assess_b2882868ba6d_10 true false false (fun _ => some true) = none := by decide

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第二十二条（节选）　长江江苏段中泓水体水质不得低于国家地表水环境质量标准二类标准
明示禁止分句的触发与排除
-/
def assess_d9f6219c5c9a_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "低于国家地表水环境质量标准二类标准").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_d9f6219c5c9a_22 (s c e : Bool) (f : String → Option Bool) :
    assess_d9f6219c5c9a_22 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "低于国家地表水环境质量标准二类标准" = some true := by
  cases h : f "低于国家地表水环境质量标准二类标准" with
  | none => simp [assess_d9f6219c5c9a_22, h]
  | some v => cases v <;> simp [assess_d9f6219c5c9a_22, h, and_assoc]
example : assess_d9f6219c5c9a_22 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_d9f6219c5c9a_22 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_d9f6219c5c9a_22 true true false (fun _ => none) = none := by decide
example : assess_d9f6219c5c9a_22 true true true (fun _ => some true) = none := by decide
example : assess_d9f6219c5c9a_22 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
