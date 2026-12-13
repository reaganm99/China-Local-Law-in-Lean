import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十三条（节选）　鼓励企业采用先进生产工艺和技术
明示鼓励分句的参与记录
-/
def assess_c8ed213a6287_33 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "企业采用先进生产工艺和技术").map fun occurred => if occurred then "落实鼓励事项" else "未落实鼓励事项"
  else none
theorem rule_c8ed213a6287_33 (s c e : Bool) (f : String → Option Bool) :
    assess_c8ed213a6287_33 s c e f = some "落实鼓励事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "企业采用先进生产工艺和技术" = some true := by
  cases h : f "企业采用先进生产工艺和技术" with
  | none => simp [assess_c8ed213a6287_33, h]
  | some v => cases v <;> simp [assess_c8ed213a6287_33, h, and_assoc]
example : assess_c8ed213a6287_33 true true false (fun _ => some true) = some "落实鼓励事项" := by decide
example : assess_c8ed213a6287_33 true true false (fun _ => some false) = some "未落实鼓励事项" := by decide
example : assess_c8ed213a6287_33 true true false (fun _ => none) = none := by decide
example : assess_c8ed213a6287_33 true true true (fun _ => some true) = none := by decide
example : assess_c8ed213a6287_33 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十九条（节选）　网信部门应当统筹协调公安机关和保护工作部门按照法律、法规和相关行业标准
明示应办分句的履行与缺失
-/
def assess_379f0cf36cae_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "统筹协调公安机关和保护工作部门按照法律、法规和相关行业标准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_379f0cf36cae_19 (s c e : Bool) (f : String → Option Bool) :
    assess_379f0cf36cae_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "统筹协调公安机关和保护工作部门按照法律、法规和相关行业标准" = some true := by
  cases h : f "统筹协调公安机关和保护工作部门按照法律、法规和相关行业标准" with
  | none => simp [assess_379f0cf36cae_19, h]
  | some v => cases v <;> simp [assess_379f0cf36cae_19, h, and_assoc]
example : assess_379f0cf36cae_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_379f0cf36cae_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_379f0cf36cae_19 true true false (fun _ => none) = none := by decide
example : assess_379f0cf36cae_19 true true true (fun _ => some true) = none := by decide
example : assess_379f0cf36cae_19 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十三条（节选）　农村集体经济组织资产可以折股到户
明示选择分句的行使与保留
-/
def assess_381786643e01_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "折股到户").map fun occurred => if occurred then "已选择此路径" else "未选择此路径"
  else none
theorem rule_381786643e01_13 (s c e : Bool) (f : String → Option Bool) :
    assess_381786643e01_13 s c e f = some "已选择此路径" ↔
    s = true ∧ c = true ∧ e = false ∧ f "折股到户" = some true := by
  cases h : f "折股到户" with
  | none => simp [assess_381786643e01_13, h]
  | some v => cases v <;> simp [assess_381786643e01_13, h, and_assoc]
example : assess_381786643e01_13 true true false (fun _ => some true) = some "已选择此路径" := by decide
example : assess_381786643e01_13 true true false (fun _ => some false) = some "未选择此路径" := by decide
example : assess_381786643e01_13 true true false (fun _ => none) = none := by decide
example : assess_381786643e01_13 true true true (fun _ => some true) = none := by decide
example : assess_381786643e01_13 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第五条（节选）　反家庭暴力工作应当尊重受害人真实意愿
明示应办分句的履行与缺失
-/
def assess_52977c5b15ff_5 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "尊重受害人真实意愿").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_52977c5b15ff_5 (s c e : Bool) (f : String → Option Bool) :
    assess_52977c5b15ff_5 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "尊重受害人真实意愿" = some true := by
  cases h : f "尊重受害人真实意愿" with
  | none => simp [assess_52977c5b15ff_5, h]
  | some v => cases v <;> simp [assess_52977c5b15ff_5, h, and_assoc]
example : assess_52977c5b15ff_5 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_52977c5b15ff_5 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_52977c5b15ff_5 true true false (fun _ => none) = none := by decide
example : assess_52977c5b15ff_5 true true true (fun _ => some true) = none := by decide
example : assess_52977c5b15ff_5 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十一条（节选）　综治中心（网格化服务中心）应当将反家庭暴力工作纳入信息管理平台
明示应办分句的履行与缺失
-/
def assess_52977c5b15ff_11 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "将反家庭暴力工作纳入信息管理平台").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_52977c5b15ff_11 (s c e : Bool) (f : String → Option Bool) :
    assess_52977c5b15ff_11 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "将反家庭暴力工作纳入信息管理平台" = some true := by
  cases h : f "将反家庭暴力工作纳入信息管理平台" with
  | none => simp [assess_52977c5b15ff_11, h]
  | some v => cases v <;> simp [assess_52977c5b15ff_11, h, and_assoc]
example : assess_52977c5b15ff_11 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_52977c5b15ff_11 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_52977c5b15ff_11 true true false (fun _ => none) = none := by decide
example : assess_52977c5b15ff_11 true true true (fun _ => some true) = none := by decide
example : assess_52977c5b15ff_11 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第十三条（节选）　有权处分其在境外的财产
明示权利分句的行使与保留
-/
def assess_cd8a871ed4fa_13 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "处分其在境外的财产").map fun occurred => if occurred then "已行使该权利" else "未行使该权利"
  else none
theorem rule_cd8a871ed4fa_13 (s c e : Bool) (f : String → Option Bool) :
    assess_cd8a871ed4fa_13 s c e f = some "已行使该权利" ↔
    s = true ∧ c = true ∧ e = false ∧ f "处分其在境外的财产" = some true := by
  cases h : f "处分其在境外的财产" with
  | none => simp [assess_cd8a871ed4fa_13, h]
  | some v => cases v <;> simp [assess_cd8a871ed4fa_13, h, and_assoc]
example : assess_cd8a871ed4fa_13 true true false (fun _ => some true) = some "已行使该权利" := by decide
example : assess_cd8a871ed4fa_13 true true false (fun _ => some false) = some "未行使该权利" := by decide
example : assess_cd8a871ed4fa_13 true true false (fun _ => none) = none := by decide
example : assess_cd8a871ed4fa_13 true true true (fun _ => some true) = none := by decide
example : assess_cd8a871ed4fa_13 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十九条（节选）　应当符合国家标准或者行业标准
明示应办分句的履行与缺失
-/
def assess_c204dc3959b8_19 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "符合国家标准或者行业标准").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_c204dc3959b8_19 (s c e : Bool) (f : String → Option Bool) :
    assess_c204dc3959b8_19 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "符合国家标准或者行业标准" = some true := by
  cases h : f "符合国家标准或者行业标准" with
  | none => simp [assess_c204dc3959b8_19, h]
  | some v => cases v <;> simp [assess_c204dc3959b8_19, h, and_assoc]
example : assess_c204dc3959b8_19 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_c204dc3959b8_19 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_c204dc3959b8_19 true true false (fun _ => none) = none := by decide
example : assess_c204dc3959b8_19 true true true (fun _ => some true) = none := by decide
example : assess_c204dc3959b8_19 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十一条（节选）　应当取得植物新品种权所有人的许可
明示应办分句的履行与缺失
-/
def assess_4d2536d2ddb1_21 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "取得植物新品种权所有人的许可").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_4d2536d2ddb1_21 (s c e : Bool) (f : String → Option Bool) :
    assess_4d2536d2ddb1_21 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "取得植物新品种权所有人的许可" = some true := by
  cases h : f "取得植物新品种权所有人的许可" with
  | none => simp [assess_4d2536d2ddb1_21, h]
  | some v => cases v <;> simp [assess_4d2536d2ddb1_21, h, and_assoc]
example : assess_4d2536d2ddb1_21 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_4d2536d2ddb1_21 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_4d2536d2ddb1_21 true true false (fun _ => none) = none := by decide
example : assess_4d2536d2ddb1_21 true true true (fun _ => some true) = none := by decide
example : assess_4d2536d2ddb1_21 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十七条（节选）　应当统筹考虑气象灾害对安全生产的影响
明示应办分句的履行与缺失
-/
def assess_be94c747ad50_17 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "统筹考虑气象灾害对安全生产的影响").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_be94c747ad50_17 (s c e : Bool) (f : String → Option Bool) :
    assess_be94c747ad50_17 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "统筹考虑气象灾害对安全生产的影响" = some true := by
  cases h : f "统筹考虑气象灾害对安全生产的影响" with
  | none => simp [assess_be94c747ad50_17, h]
  | some v => cases v <;> simp [assess_be94c747ad50_17, h, and_assoc]
example : assess_be94c747ad50_17 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_be94c747ad50_17 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_be94c747ad50_17 true true false (fun _ => none) = none := by decide
example : assess_be94c747ad50_17 true true true (fun _ => some true) = none := by decide
example : assess_be94c747ad50_17 true false false (fun _ => some true) = none := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十七条（节选）　不得以任何方式故意传播艾滋病
明示禁止分句的触发与排除
-/
def assess_ff72401dd178_37 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "以任何方式故意传播艾滋病").map fun occurred => if occurred then "命中禁止事项" else "未发生所禁行为"
  else none
theorem rule_ff72401dd178_37 (s c e : Bool) (f : String → Option Bool) :
    assess_ff72401dd178_37 s c e f = some "命中禁止事项" ↔
    s = true ∧ c = true ∧ e = false ∧ f "以任何方式故意传播艾滋病" = some true := by
  cases h : f "以任何方式故意传播艾滋病" with
  | none => simp [assess_ff72401dd178_37, h]
  | some v => cases v <;> simp [assess_ff72401dd178_37, h, and_assoc]
example : assess_ff72401dd178_37 true true false (fun _ => some true) = some "命中禁止事项" := by decide
example : assess_ff72401dd178_37 true true false (fun _ => some false) = some "未发生所禁行为" := by decide
example : assess_ff72401dd178_37 true true false (fun _ => none) = none := by decide
example : assess_ff72401dd178_37 true true true (fun _ => some true) = none := by decide
example : assess_ff72401dd178_37 true false false (fun _ => some true) = none := by decide

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十六条（节选）　开发区管委会应当建立畅通、高效的投诉处理机制
明示应办分句的履行与缺失
-/
def assess_a07bc7351f03_16 (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "建立畅通、高效的投诉处理机制").map fun occurred => if occurred then "已履行本分句" else "未履行本分句"
  else none
theorem rule_a07bc7351f03_16 (s c e : Bool) (f : String → Option Bool) :
    assess_a07bc7351f03_16 s c e f = some "已履行本分句" ↔
    s = true ∧ c = true ∧ e = false ∧ f "建立畅通、高效的投诉处理机制" = some true := by
  cases h : f "建立畅通、高效的投诉处理机制" with
  | none => simp [assess_a07bc7351f03_16, h]
  | some v => cases v <;> simp [assess_a07bc7351f03_16, h, and_assoc]
example : assess_a07bc7351f03_16 true true false (fun _ => some true) = some "已履行本分句" := by decide
example : assess_a07bc7351f03_16 true true false (fun _ => some false) = some "未履行本分句" := by decide
example : assess_a07bc7351f03_16 true true false (fun _ => none) = none := by decide
example : assess_a07bc7351f03_16 true true true (fun _ => some true) = none := by decide
example : assess_a07bc7351f03_16 true false false (fun _ => some true) = none := by decide

end LocalLaw.Supplement
