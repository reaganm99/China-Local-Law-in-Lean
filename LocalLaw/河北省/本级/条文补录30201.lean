import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十五条（节选）　应当建立并执行从业人员健康管理制度
明示应办分句的履行与缺失
-/
def assess_91cccdceef71_25 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立并执行从业人员健康管理制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_91cccdceef71_25 (s c e : Bool) (f : String → Option Bool) :
    assess_91cccdceef71_25 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立并执行从业人员健康管理制度" = some true := by
  cases h : f "建立并执行从业人员健康管理制度" with
  | none => simp [assess_91cccdceef71_25, h]
  | some v => cases v <;> simp [assess_91cccdceef71_25, h, and_assoc]
example : assess_91cccdceef71_25 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_91cccdceef71_25 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_91cccdceef71_25 true true false (fun _ => none) = none := by decide
example : assess_91cccdceef71_25 true true true (fun _ => some true) = none := by decide
example : assess_91cccdceef71_25 true false false (fun _ => some true) = none := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、居民委员会、村民委员会等应当对实施家庭暴力的加害人进行法治教育
明示应办分句的履行与缺失
-/
def assess_5afa12e380ba_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对实施家庭暴力的加害人进行法治教育").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_5afa12e380ba_37 (s c e : Bool) (f : String → Option Bool) :
    assess_5afa12e380ba_37 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对实施家庭暴力的加害人进行法治教育" = some true := by
  cases h : f "对实施家庭暴力的加害人进行法治教育" with
  | none => simp [assess_5afa12e380ba_37, h]
  | some v => cases v <;> simp [assess_5afa12e380ba_37, h, and_assoc]
example : assess_5afa12e380ba_37 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_5afa12e380ba_37 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_5afa12e380ba_37 true true false (fun _ => none) = none := by decide
example : assess_5afa12e380ba_37 true true true (fun _ => some true) = none := by decide
example : assess_5afa12e380ba_37 true false false (fun _ => some true) = none := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十一条（节选）　应当制定复工复产工作方案并组织论证
明示应办分句的履行与缺失
-/
def assess_16c5d607e5bb_41 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "制定复工复产工作方案并组织论证").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_16c5d607e5bb_41 (s c e : Bool) (f : String → Option Bool) :
    assess_16c5d607e5bb_41 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "制定复工复产工作方案并组织论证" = some true := by
  cases h : f "制定复工复产工作方案并组织论证" with
  | none => simp [assess_16c5d607e5bb_41, h]
  | some v => cases v <;> simp [assess_16c5d607e5bb_41, h, and_assoc]
example : assess_16c5d607e5bb_41 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_16c5d607e5bb_41 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_16c5d607e5bb_41 true true false (fun _ => none) = none := by decide
example : assess_16c5d607e5bb_41 true true true (fun _ => some true) = none := by decide
example : assess_16c5d607e5bb_41 true false false (fun _ => some true) = none := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第九条（节选）　但在报送可行性研究报告中必须提出不招标申请
明示必办分句的履行与缺失
-/
def assess_8362e02d1fea_9 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "提出不招标申请").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_8362e02d1fea_9 (s c e : Bool) (f : String → Option Bool) :
    assess_8362e02d1fea_9 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "提出不招标申请" = some true := by
  cases h : f "提出不招标申请" with
  | none => simp [assess_8362e02d1fea_9, h]
  | some v => cases v <;> simp [assess_8362e02d1fea_9, h, and_assoc]
example : assess_8362e02d1fea_9 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_8362e02d1fea_9 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_8362e02d1fea_9 true true false (fun _ => none) = none := by decide
example : assess_8362e02d1fea_9 true true true (fun _ => some true) = none := by decide
example : assess_8362e02d1fea_9 true false false (fun _ => some true) = none := by decide

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第二十一条（节选）　鼓励企业及社会组织借助云计算、互联网、物联网等技术
明示鼓励分句的参与记录
-/
def assess_4a5cec0e75f6_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "企业及社会组织借助云计算、互联网、物联网等技术").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_4a5cec0e75f6_21 (s c e : Bool) (f : String → Option Bool) :
    assess_4a5cec0e75f6_21 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "企业及社会组织借助云计算、互联网、物联网等技术" = some true := by
  cases h : f "企业及社会组织借助云计算、互联网、物联网等技术" with
  | none => simp [assess_4a5cec0e75f6_21, h]
  | some v => cases v <;> simp [assess_4a5cec0e75f6_21, h, and_assoc]
example : assess_4a5cec0e75f6_21 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_4a5cec0e75f6_21 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_4a5cec0e75f6_21 true true false (fun _ => none) = none := by decide
example : assess_4a5cec0e75f6_21 true true true (fun _ => some true) = none := by decide
example : assess_4a5cec0e75f6_21 true false false (fun _ => some true) = none := by decide

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第四十二条（节选）　应当健全运行机制
明示应办分句的履行与缺失
-/
def assess_64f30e7d3c81_42 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "健全运行机制").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_64f30e7d3c81_42 (s c e : Bool) (f : String → Option Bool) :
    assess_64f30e7d3c81_42 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "健全运行机制" = some true := by
  cases h : f "健全运行机制" with
  | none => simp [assess_64f30e7d3c81_42, h]
  | some v => cases v <;> simp [assess_64f30e7d3c81_42, h, and_assoc]
example : assess_64f30e7d3c81_42 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_64f30e7d3c81_42 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_64f30e7d3c81_42 true true false (fun _ => none) = none := by decide
example : assess_64f30e7d3c81_42 true true true (fun _ => some true) = none := by decide
example : assess_64f30e7d3c81_42 true false false (fun _ => some true) = none := by decide

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十四条（节选）　不得使用白条收款
明示禁止分句的触发与排除
-/
def assess_59bcded3f42a_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用白条收款").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_59bcded3f42a_14 (s c e : Bool) (f : String → Option Bool) :
    assess_59bcded3f42a_14 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用白条收款" = some true := by
  cases h : f "使用白条收款" with
  | none => simp [assess_59bcded3f42a_14, h]
  | some v => cases v <;> simp [assess_59bcded3f42a_14, h, and_assoc]
example : assess_59bcded3f42a_14 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_59bcded3f42a_14 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_59bcded3f42a_14 true true false (fun _ => none) = none := by decide
example : assess_59bcded3f42a_14 true true true (fun _ => some true) = none := by decide
example : assess_59bcded3f42a_14 true false false (fun _ => some true) = none := by decide

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第十八条（节选）　理发馆、美容店的顾客用具应当保持清洁
明示应办分句的履行与缺失
-/
def assess_b40629d06a8d_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "保持清洁").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b40629d06a8d_18 (s c e : Bool) (f : String → Option Bool) :
    assess_b40629d06a8d_18 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "保持清洁" = some true := by
  cases h : f "保持清洁" with
  | none => simp [assess_b40629d06a8d_18, h]
  | some v => cases v <;> simp [assess_b40629d06a8d_18, h, and_assoc]
example : assess_b40629d06a8d_18 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b40629d06a8d_18 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b40629d06a8d_18 true true false (fun _ => none) = none := by decide
example : assess_b40629d06a8d_18 true true true (fun _ => some true) = none := by decide
example : assess_b40629d06a8d_18 true false false (fun _ => some true) = none := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十二条（节选）　应当建立内部管理制度
明示应办分句的履行与缺失
-/
def assess_4797477adf6c_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立内部管理制度").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4797477adf6c_22 (s c e : Bool) (f : String → Option Bool) :
    assess_4797477adf6c_22 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立内部管理制度" = some true := by
  cases h : f "建立内部管理制度" with
  | none => simp [assess_4797477adf6c_22, h]
  | some v => cases v <;> simp [assess_4797477adf6c_22, h, and_assoc]
example : assess_4797477adf6c_22 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4797477adf6c_22 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4797477adf6c_22 true true false (fun _ => none) = none := by decide
example : assess_4797477adf6c_22 true true true (fun _ => some true) = none := by decide
example : assess_4797477adf6c_22 true false false (fun _ => some true) = none := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第四十四条（节选）　应当遵守法律法规和国家、本省相关规定
明示应办分句的履行与缺失
-/
def assess_072129e34398_44 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守法律法规和国家、本省相关规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_072129e34398_44 (s c e : Bool) (f : String → Option Bool) :
    assess_072129e34398_44 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守法律法规和国家、本省相关规定" = some true := by
  cases h : f "遵守法律法规和国家、本省相关规定" with
  | none => simp [assess_072129e34398_44, h]
  | some v => cases v <;> simp [assess_072129e34398_44, h, and_assoc]
example : assess_072129e34398_44 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_072129e34398_44 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_072129e34398_44 true true false (fun _ => none) = none := by decide
example : assess_072129e34398_44 true true true (fun _ => some true) = none := by decide
example : assess_072129e34398_44 true false false (fun _ => some true) = none := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十条（节选）　应当遵守法律法规和国家、本省相关规定
明示应办分句的履行与缺失
-/
def assess_072129e34398_50 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守法律法规和国家、本省相关规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_072129e34398_50 (s c e : Bool) (f : String → Option Bool) :
    assess_072129e34398_50 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守法律法规和国家、本省相关规定" = some true := by
  cases h : f "遵守法律法规和国家、本省相关规定" with
  | none => simp [assess_072129e34398_50, h]
  | some v => cases v <;> simp [assess_072129e34398_50, h, and_assoc]
example : assess_072129e34398_50 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_072129e34398_50 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_072129e34398_50 true true false (fun _ => none) = none := by decide
example : assess_072129e34398_50 true true true (fun _ => some true) = none := by decide
example : assess_072129e34398_50 true false false (fun _ => some true) = none := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十四条（节选）　应当遵守法律法规和国家、本省相关规定
明示应办分句的履行与缺失
-/
def assess_072129e34398_54 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守法律法规和国家、本省相关规定").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_072129e34398_54 (s c e : Bool) (f : String → Option Bool) :
    assess_072129e34398_54 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守法律法规和国家、本省相关规定" = some true := by
  cases h : f "遵守法律法规和国家、本省相关规定" with
  | none => simp [assess_072129e34398_54, h]
  | some v => cases v <;> simp [assess_072129e34398_54, h, and_assoc]
example : assess_072129e34398_54 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_072129e34398_54 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_072129e34398_54 true true false (fun _ => none) = none := by decide
example : assess_072129e34398_54 true true true (fun _ => some true) = none := by decide
example : assess_072129e34398_54 true false false (fun _ => some true) = none := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第五十五条（节选）　应当举行迎接仪式
明示应办分句的履行与缺失
-/
def assess_9542cafb405c_55 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "举行迎接仪式").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9542cafb405c_55 (s c e : Bool) (f : String → Option Bool) :
    assess_9542cafb405c_55 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "举行迎接仪式" = some true := by
  cases h : f "举行迎接仪式" with
  | none => simp [assess_9542cafb405c_55, h]
  | some v => cases v <;> simp [assess_9542cafb405c_55, h, and_assoc]
example : assess_9542cafb405c_55 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9542cafb405c_55 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9542cafb405c_55 true true false (fun _ => none) = none := by decide
example : assess_9542cafb405c_55 true true true (fun _ => some true) = none := by decide
example : assess_9542cafb405c_55 true false false (fun _ => some true) = none := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第六十八条（节选）　应当依法、及时处理
明示应办分句的履行与缺失
-/
def assess_9542cafb405c_68 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法、及时处理").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_9542cafb405c_68 (s c e : Bool) (f : String → Option Bool) :
    assess_9542cafb405c_68 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法、及时处理" = some true := by
  cases h : f "依法、及时处理" with
  | none => simp [assess_9542cafb405c_68, h]
  | some v => cases v <;> simp [assess_9542cafb405c_68, h, and_assoc]
example : assess_9542cafb405c_68 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_9542cafb405c_68 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_9542cafb405c_68 true true false (fun _ => none) = none := by decide
example : assess_9542cafb405c_68 true true true (fun _ => some true) = none := by decide
example : assess_9542cafb405c_68 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
