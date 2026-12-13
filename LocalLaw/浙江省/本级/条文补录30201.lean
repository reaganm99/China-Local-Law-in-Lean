import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二十四条（节选）　有权提出申诉、控告和检举
明示权利分句的行使与保留
-/
def assess_bf0e4d708f81_24 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "提出申诉、控告和检举").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_bf0e4d708f81_24 (s c e : Bool) (f : String → Option Bool) :
    assess_bf0e4d708f81_24 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "提出申诉、控告和检举" = some true := by
  cases h : f "提出申诉、控告和检举" with
  | none => simp [assess_bf0e4d708f81_24, h]
  | some v => cases v <;> simp [assess_bf0e4d708f81_24, h, and_assoc]
example : assess_bf0e4d708f81_24 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_bf0e4d708f81_24 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_bf0e4d708f81_24 true true false (fun _ => none) = none := by decide
example : assess_bf0e4d708f81_24 true true true (fun _ => some true) = none := by decide
example : assess_bf0e4d708f81_24 true false false (fun _ => some true) = none := by decide

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第三十一条（节选）　不得混入生活垃圾收集站或者生活垃圾处置场所
明示禁止分句的触发与排除
-/
def assess_6d2c6d399ac6_31 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "混入生活垃圾收集站或者生活垃圾处置场所").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6d2c6d399ac6_31 (s c e : Bool) (f : String → Option Bool) :
    assess_6d2c6d399ac6_31 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "混入生活垃圾收集站或者生活垃圾处置场所" = some true := by
  cases h : f "混入生活垃圾收集站或者生活垃圾处置场所" with
  | none => simp [assess_6d2c6d399ac6_31, h]
  | some v => cases v <;> simp [assess_6d2c6d399ac6_31, h, and_assoc]
example : assess_6d2c6d399ac6_31 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6d2c6d399ac6_31 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6d2c6d399ac6_31 true true false (fun _ => none) = none := by decide
example : assess_6d2c6d399ac6_31 true true true (fun _ => some true) = none := by decide
example : assess_6d2c6d399ac6_31 true false false (fun _ => some true) = none := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第十条（节选）　企业法人提供的单张记名预付凭证金额不得超过五千元
明示禁止分句的触发与排除
-/
def assess_6e24f15f4f76_10 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "超过五千元").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_6e24f15f4f76_10 (s c e : Bool) (f : String → Option Bool) :
    assess_6e24f15f4f76_10 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "超过五千元" = some true := by
  cases h : f "超过五千元" with
  | none => simp [assess_6e24f15f4f76_10, h]
  | some v => cases v <;> simp [assess_6e24f15f4f76_10, h, and_assoc]
example : assess_6e24f15f4f76_10 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_6e24f15f4f76_10 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_6e24f15f4f76_10 true true false (fun _ => none) = none := by decide
example : assess_6e24f15f4f76_10 true true true (fun _ => some true) = none := by decide
example : assess_6e24f15f4f76_10 true false false (fun _ => some true) = none := by decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第八条（节选）　任何单位和个人都应当依法履行节能义务
明示应办分句的履行与缺失
-/
def assess_c8c53797ea94_8 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "依法履行节能义务").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_c8c53797ea94_8 (s c e : Bool) (f : String → Option Bool) :
    assess_c8c53797ea94_8 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "依法履行节能义务" = some true := by
  cases h : f "依法履行节能义务" with
  | none => simp [assess_c8c53797ea94_8, h]
  | some v => cases v <;> simp [assess_c8c53797ea94_8, h, and_assoc]
example : assess_c8c53797ea94_8 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_c8c53797ea94_8 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_c8c53797ea94_8 true true false (fun _ => none) = none := by decide
example : assess_c8c53797ea94_8 true true true (fun _ => some true) = none := by decide
example : assess_c8c53797ea94_8 true false false (fun _ => some true) = none := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第三十七条（节选）　鼓励社会团体、企业事业单位制定满足市场和创新需要的国际先进标准
明示鼓励分句的参与记录
-/
def assess_93dc882ded32_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "社会团体、企业事业单位制定满足市场和创新需要的国际先进标准").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_93dc882ded32_37 (s c e : Bool) (f : String → Option Bool) :
    assess_93dc882ded32_37 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "社会团体、企业事业单位制定满足市场和创新需要的国际先进标准" = some true := by
  cases h : f "社会团体、企业事业单位制定满足市场和创新需要的国际先进标准" with
  | none => simp [assess_93dc882ded32_37, h]
  | some v => cases v <;> simp [assess_93dc882ded32_37, h, and_assoc]
example : assess_93dc882ded32_37 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_93dc882ded32_37 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_93dc882ded32_37 true true false (fun _ => none) = none := by decide
example : assess_93dc882ded32_37 true true true (fun _ => some true) = none := by decide
example : assess_93dc882ded32_37 true false false (fun _ => some true) = none := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第三十二条（节选）　应当于当年或者最迟于次年完成更新造林
明示应办分句的履行与缺失
-/
def assess_1c112990b7c6_32 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "于当年或者最迟于次年完成更新造林").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_1c112990b7c6_32 (s c e : Bool) (f : String → Option Bool) :
    assess_1c112990b7c6_32 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "于当年或者最迟于次年完成更新造林" = some true := by
  cases h : f "于当年或者最迟于次年完成更新造林" with
  | none => simp [assess_1c112990b7c6_32, h]
  | some v => cases v <;> simp [assess_1c112990b7c6_32, h, and_assoc]
example : assess_1c112990b7c6_32 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_1c112990b7c6_32 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_1c112990b7c6_32 true true false (fun _ => none) = none := by decide
example : assess_1c112990b7c6_32 true true true (fun _ => some true) = none := by decide
example : assess_1c112990b7c6_32 true false false (fun _ => some true) = none := by decide

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第五条（节选）　任何单位和个人都有权对正在发生的家庭暴力予以劝阻、制止
明示权利分句的行使与保留
-/
def assess_87c4c658a4ee_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "对正在发生的家庭暴力予以劝阻、制止").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_87c4c658a4ee_5 (s c e : Bool) (f : String → Option Bool) :
    assess_87c4c658a4ee_5 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "对正在发生的家庭暴力予以劝阻、制止" = some true := by
  cases h : f "对正在发生的家庭暴力予以劝阻、制止" with
  | none => simp [assess_87c4c658a4ee_5, h]
  | some v => cases v <;> simp [assess_87c4c658a4ee_5, h, and_assoc]
example : assess_87c4c658a4ee_5 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_87c4c658a4ee_5 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_87c4c658a4ee_5 true true false (fun _ => none) = none := by decide
example : assess_87c4c658a4ee_5 true true true (fun _ => some true) = none := by decide
example : assess_87c4c658a4ee_5 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
