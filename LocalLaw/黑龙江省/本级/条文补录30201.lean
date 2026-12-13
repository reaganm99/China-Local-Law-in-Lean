import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第二十七条（节选）　应当出示证件
明示应办分句的履行与缺失
-/
def assess_864f6caba34a_27 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "出示证件").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_864f6caba34a_27 (s c e : Bool) (f : String → Option Bool) :
    assess_864f6caba34a_27 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "出示证件" = some true := by
  cases h : f "出示证件" with
  | none => simp [assess_864f6caba34a_27, h]
  | some v => cases v <;> simp [assess_864f6caba34a_27, h, and_assoc]
example : assess_864f6caba34a_27 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_864f6caba34a_27 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_864f6caba34a_27 true true false (fun _ => none) = none := by decide
example : assess_864f6caba34a_27 true true true (fun _ => some true) = none := by decide
example : assess_864f6caba34a_27 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十四条（节选）　应当设置明显标识
明示应办分句的履行与缺失
-/
def assess_4291c2ce2b84_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "设置明显标识").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4291c2ce2b84_14 (s c e : Bool) (f : String → Option Bool) :
    assess_4291c2ce2b84_14 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "设置明显标识" = some true := by
  cases h : f "设置明显标识" with
  | none => simp [assess_4291c2ce2b84_14, h]
  | some v => cases v <;> simp [assess_4291c2ce2b84_14, h, and_assoc]
example : assess_4291c2ce2b84_14 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4291c2ce2b84_14 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4291c2ce2b84_14 true true false (fun _ => none) = none := by decide
example : assess_4291c2ce2b84_14 true true true (fun _ => some true) = none := by decide
example : assess_4291c2ce2b84_14 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十五条（节选）　应当符合有关国家标准、行业标准或者地方标准
明示应办分句的履行与缺失
-/
def assess_4291c2ce2b84_15 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合有关国家标准、行业标准或者地方标准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4291c2ce2b84_15 (s c e : Bool) (f : String → Option Bool) :
    assess_4291c2ce2b84_15 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合有关国家标准、行业标准或者地方标准" = some true := by
  cases h : f "符合有关国家标准、行业标准或者地方标准" with
  | none => simp [assess_4291c2ce2b84_15, h]
  | some v => cases v <;> simp [assess_4291c2ce2b84_15, h, and_assoc]
example : assess_4291c2ce2b84_15 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4291c2ce2b84_15 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4291c2ce2b84_15 true true false (fun _ => none) = none := by decide
example : assess_4291c2ce2b84_15 true true true (fun _ => some true) = none := by decide
example : assess_4291c2ce2b84_15 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十二条（节选）　应当对监护人予以训诫
明示应办分句的履行与缺失
-/
def assess_b1f945b5241f_22 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对监护人予以训诫").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_b1f945b5241f_22 (s c e : Bool) (f : String → Option Bool) :
    assess_b1f945b5241f_22 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对监护人予以训诫" = some true := by
  cases h : f "对监护人予以训诫" with
  | none => simp [assess_b1f945b5241f_22, h]
  | some v => cases v <;> simp [assess_b1f945b5241f_22, h, and_assoc]
example : assess_b1f945b5241f_22 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_b1f945b5241f_22 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_b1f945b5241f_22 true true false (fun _ => none) = none := by decide
example : assess_b1f945b5241f_22 true true true (fun _ => some true) = none := by decide
example : assess_b1f945b5241f_22 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十一条（节选）　不得在殿堂内设置开放式燃香点
明示禁止分句的触发与排除
-/
def assess_38e54e2cbd06_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在殿堂内设置开放式燃香点").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_38e54e2cbd06_31 (s c e : Bool) (f : String → Option Bool) :
    assess_38e54e2cbd06_31 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在殿堂内设置开放式燃香点" = some true := by
  cases h : f "在殿堂内设置开放式燃香点" with
  | none => simp [assess_38e54e2cbd06_31, h]
  | some v => cases v <;> simp [assess_38e54e2cbd06_31, h, and_assoc]
example : assess_38e54e2cbd06_31 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_38e54e2cbd06_31 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_38e54e2cbd06_31 true true false (fun _ => none) = none := by decide
example : assess_38e54e2cbd06_31 true true true (fun _ => some true) = none := by decide
example : assess_38e54e2cbd06_31 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十九条（节选）　任何单位不得安排女职工从事不适合妇女的工作和劳动
明示禁止分句的触发与排除
-/
def assess_2e9ac0e0265f_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "安排女职工从事不适合妇女的工作和劳动").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_2e9ac0e0265f_19 (s c e : Bool) (f : String → Option Bool) :
    assess_2e9ac0e0265f_19 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "安排女职工从事不适合妇女的工作和劳动" = some true := by
  cases h : f "安排女职工从事不适合妇女的工作和劳动" with
  | none => simp [assess_2e9ac0e0265f_19, h]
  | some v => cases v <;> simp [assess_2e9ac0e0265f_19, h, and_assoc]
example : assess_2e9ac0e0265f_19 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_2e9ac0e0265f_19 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_2e9ac0e0265f_19 true true false (fun _ => none) = none := by decide
example : assess_2e9ac0e0265f_19 true true true (fun _ => some true) = none := by decide
example : assess_2e9ac0e0265f_19 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十八条（节选）　不得在同一笼器具内混合装运
明示禁止分句的触发与排除
-/
def assess_ba49bb382bdf_18 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "在同一笼器具内混合装运").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ba49bb382bdf_18 (s c e : Bool) (f : String → Option Bool) :
    assess_ba49bb382bdf_18 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "在同一笼器具内混合装运" = some true := by
  cases h : f "在同一笼器具内混合装运" with
  | none => simp [assess_ba49bb382bdf_18, h]
  | some v => cases v <;> simp [assess_ba49bb382bdf_18, h, and_assoc]
example : assess_ba49bb382bdf_18 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ba49bb382bdf_18 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ba49bb382bdf_18 true true false (fun _ => none) = none := by decide
example : assess_ba49bb382bdf_18 true true true (fun _ => some true) = none := by decide
example : assess_ba49bb382bdf_18 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第四十二条（节选）　应当执行本条例
明示应办分句的履行与缺失
-/
def assess_c2c080fa5a85_42 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "执行本条例").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_c2c080fa5a85_42 (s c e : Bool) (f : String → Option Bool) :
    assess_c2c080fa5a85_42 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "执行本条例" = some true := by
  cases h : f "执行本条例" with
  | none => simp [assess_c2c080fa5a85_42, h]
  | some v => cases v <;> simp [assess_c2c080fa5a85_42, h, and_assoc]
example : assess_c2c080fa5a85_42 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_c2c080fa5a85_42 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_c2c080fa5a85_42 true true false (fun _ => none) = none := by decide
example : assess_c2c080fa5a85_42 true true true (fun _ => some true) = none := by decide
example : assess_c2c080fa5a85_42 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十一条（节选）　鼓励继承和发展民族传统医学
明示鼓励分句的参与记录
-/
def assess_8d80eb2d91e9_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "继承和发展民族传统医学").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_8d80eb2d91e9_31 (s c e : Bool) (f : String → Option Bool) :
    assess_8d80eb2d91e9_31 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "继承和发展民族传统医学" = some true := by
  cases h : f "继承和发展民族传统医学" with
  | none => simp [assess_8d80eb2d91e9_31, h]
  | some v => cases v <;> simp [assess_8d80eb2d91e9_31, h, and_assoc]
example : assess_8d80eb2d91e9_31 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_8d80eb2d91e9_31 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_8d80eb2d91e9_31 true true false (fun _ => none) = none := by decide
example : assess_8d80eb2d91e9_31 true true true (fun _ => some true) = none := by decide
example : assess_8d80eb2d91e9_31 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十四条（节选）　可以用本民族文字答卷
明示选择分句的行使与保留
-/
def assess_a82d1d841bfd_14 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "用本民族文字答卷").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_a82d1d841bfd_14 (s c e : Bool) (f : String → Option Bool) :
    assess_a82d1d841bfd_14 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "用本民族文字答卷" = some true := by
  cases h : f "用本民族文字答卷" with
  | none => simp [assess_a82d1d841bfd_14, h]
  | some v => cases v <;> simp [assess_a82d1d841bfd_14, h, and_assoc]
example : assess_a82d1d841bfd_14 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_a82d1d841bfd_14 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_a82d1d841bfd_14 true true false (fun _ => none) = none := by decide
example : assess_a82d1d841bfd_14 true true true (fun _ => some true) = none := by decide
example : assess_a82d1d841bfd_14 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第二十三条（节选）　不得排入排水管网或者违法向水体倾倒、排放
明示禁止分句的触发与排除
-/
def assess_2c25f6946a96_23 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "排入排水管网或者违法向水体倾倒、排放").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_2c25f6946a96_23 (s c e : Bool) (f : String → Option Bool) :
    assess_2c25f6946a96_23 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "排入排水管网或者违法向水体倾倒、排放" = some true := by
  cases h : f "排入排水管网或者违法向水体倾倒、排放" with
  | none => simp [assess_2c25f6946a96_23, h]
  | some v => cases v <;> simp [assess_2c25f6946a96_23, h, and_assoc]
example : assess_2c25f6946a96_23 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_2c25f6946a96_23 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_2c25f6946a96_23 true true false (fun _ => none) = none := by decide
example : assess_2c25f6946a96_23 true true true (fun _ => some true) = none := by decide
example : assess_2c25f6946a96_23 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第二条（节选）　应当遵守本条例
明示应办分句的履行与缺失
-/
def assess_37a3203e9b91_2 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "遵守本条例").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_37a3203e9b91_2 (s c e : Bool) (f : String → Option Bool) :
    assess_37a3203e9b91_2 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "遵守本条例" = some true := by
  cases h : f "遵守本条例" with
  | none => simp [assess_37a3203e9b91_2, h]
  | some v => cases v <;> simp [assess_37a3203e9b91_2, h, and_assoc]
example : assess_37a3203e9b91_2 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_37a3203e9b91_2 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_37a3203e9b91_2 true true false (fun _ => none) = none := by decide
example : assess_37a3203e9b91_2 true true true (fun _ => some true) = none := by decide
example : assess_37a3203e9b91_2 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十三条（节选）　不得使用禁用工具
明示禁止分句的触发与排除
-/
def assess_37a3203e9b91_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "使用禁用工具").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_37a3203e9b91_13 (s c e : Bool) (f : String → Option Bool) :
    assess_37a3203e9b91_13 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "使用禁用工具" = some true := by
  cases h : f "使用禁用工具" with
  | none => simp [assess_37a3203e9b91_13, h]
  | some v => cases v <;> simp [assess_37a3203e9b91_13, h, and_assoc]
example : assess_37a3203e9b91_13 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_37a3203e9b91_13 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_37a3203e9b91_13 true true false (fun _ => none) = none := by decide
example : assess_37a3203e9b91_13 true true true (fun _ => some true) = none := by decide
example : assess_37a3203e9b91_13 true false false (fun _ => some true) = none := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第四十七条（节选）　应当对其着色警示
明示应办分句的履行与缺失
-/
def assess_0060519ef94d_47 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对其着色警示").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_0060519ef94d_47 (s c e : Bool) (f : String → Option Bool) :
    assess_0060519ef94d_47 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对其着色警示" = some true := by
  cases h : f "对其着色警示" with
  | none => simp [assess_0060519ef94d_47, h]
  | some v => cases v <;> simp [assess_0060519ef94d_47, h, and_assoc]
example : assess_0060519ef94d_47 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_0060519ef94d_47 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_0060519ef94d_47 true true false (fun _ => none) = none := by decide
example : assess_0060519ef94d_47 true true true (fun _ => some true) = none := by decide
example : assess_0060519ef94d_47 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
