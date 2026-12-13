import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十九条（节选）　养老服务设施应当按照国家和省规定
明示依据与义务适用事项
-/
def check_04240c5e77a3_19 : Rule :=
  ⟨"养老服务设施", "国家和省规定", "应当按照", .direct⟩
theorem rule_04240c5e77a3_19 (e : Evidence) :
    documented check_04240c5e77a3_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_04240c5e77a3_19.matter = .yes ∧
      e.identified check_04240c5e77a3_19.basis = .yes ∧ e.fits check_04240c5e77a3_19.matter check_04240c5e77a3_19.basis = .yes ∧
      condition check_04240c5e77a3_19.mode e = true ∧ e.performed check_04240c5e77a3_19.basis check_04240c5e77a3_19.action = .yes :=
  documented_iff check_04240c5e77a3_19 e
example : tests check_04240c5e77a3_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第十七条（节选）　动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，应当符合国家规定
明确适用的标准或规范
-/
def check_25adf47f94ad_17 : Rule :=
  ⟨"动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，", "国家规定", "应当符合", .direct⟩
theorem rule_25adf47f94ad_17 (e : Evidence) :
    documented check_25adf47f94ad_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_25adf47f94ad_17.matter = .yes ∧
      e.identified check_25adf47f94ad_17.basis = .yes ∧ e.fits check_25adf47f94ad_17.matter check_25adf47f94ad_17.basis = .yes ∧
      condition check_25adf47f94ad_17.mode e = true ∧ e.performed check_25adf47f94ad_17.basis check_25adf47f94ad_17.action = .yes :=
  documented_iff check_25adf47f94ad_17 e
example : tests check_25adf47f94ad_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第十八条（节选）　经营动物、动物产品的集贸市场应当符合国家规定
明确适用的标准或规范
-/
def check_25adf47f94ad_18 : Rule :=
  ⟨"经营动物、动物产品的集贸市场", "国家规定", "应当符合", .direct⟩
theorem rule_25adf47f94ad_18 (e : Evidence) :
    documented check_25adf47f94ad_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_25adf47f94ad_18.matter = .yes ∧
      e.identified check_25adf47f94ad_18.basis = .yes ∧ e.fits check_25adf47f94ad_18.matter check_25adf47f94ad_18.basis = .yes ∧
      condition check_25adf47f94ad_18.mode e = true ∧ e.performed check_25adf47f94ad_18.basis check_25adf47f94ad_18.action = .yes :=
  documented_iff check_25adf47f94ad_18 e
example : tests check_25adf47f94ad_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第三十条（节选）　出售、屠宰或者运输动物以及出售、运输动物产品前，货主应当按照国家有关规定
明示依据与义务适用事项
-/
def check_25adf47f94ad_30 : Rule :=
  ⟨"出售、屠宰或者运输动物以及出售、运输动物产品前，货主", "国家有关规定", "应当按照", .direct⟩
theorem rule_25adf47f94ad_30 (e : Evidence) :
    documented check_25adf47f94ad_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_25adf47f94ad_30.matter = .yes ∧
      e.identified check_25adf47f94ad_30.basis = .yes ∧ e.fits check_25adf47f94ad_30.matter check_25adf47f94ad_30.basis = .yes ∧
      condition check_25adf47f94ad_30.mode e = true ∧ e.performed check_25adf47f94ad_30.basis check_25adf47f94ad_30.action = .yes :=
  documented_iff check_25adf47f94ad_30 e
example : tests check_25adf47f94ad_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第十六条（节选）　异地引进水产苗种，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_18009cbf8e22_16 : Rule :=
  ⟨"异地引进水产苗种，", "国家有关规定", "应当按照", .direct⟩
theorem rule_18009cbf8e22_16 (e : Evidence) :
    documented check_18009cbf8e22_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_18009cbf8e22_16.matter = .yes ∧
      e.identified check_18009cbf8e22_16.basis = .yes ∧ e.fits check_18009cbf8e22_16.matter check_18009cbf8e22_16.basis = .yes ∧
      condition check_18009cbf8e22_16.mode e = true ∧ e.performed check_18009cbf8e22_16.basis check_18009cbf8e22_16.action = .yes :=
  documented_iff check_18009cbf8e22_16 e
example : tests check_18009cbf8e22_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十四条（节选）　医疗机构应当按照有关规定
明示依据与义务适用事项
-/
def check_6858842852fa_24 : Rule :=
  ⟨"医疗机构", "有关规定", "应当按照", .direct⟩
theorem rule_6858842852fa_24 (e : Evidence) :
    documented check_6858842852fa_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_6858842852fa_24.matter = .yes ∧
      e.identified check_6858842852fa_24.basis = .yes ∧ e.fits check_6858842852fa_24.matter check_6858842852fa_24.basis = .yes ∧
      condition check_6858842852fa_24.mode e = true ∧ e.performed check_6858842852fa_24.basis check_6858842852fa_24.action = .yes :=
  documented_iff check_6858842852fa_24 e
example : tests check_6858842852fa_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十九条（节选）　省和青岛市人民政府、西海岸新区管理委员会应当按照国家规定
明示依据与义务适用事项
-/
def check_6408202c07ad_29 : Rule :=
  ⟨"省和青岛市人民政府、西海岸新区管理委员会", "国家规定", "应当按照", .direct⟩
theorem rule_6408202c07ad_29 (e : Evidence) :
    documented check_6408202c07ad_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_6408202c07ad_29.matter = .yes ∧
      e.identified check_6408202c07ad_29.basis = .yes ∧ e.fits check_6408202c07ad_29.matter check_6408202c07ad_29.basis = .yes ∧
      condition check_6408202c07ad_29.mode e = true ∧ e.performed check_6408202c07ad_29.basis check_6408202c07ad_29.action = .yes :=
  documented_iff check_6408202c07ad_29 e
example : tests check_6408202c07ad_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十九条（节选）　高速公路经营企业，应当按照国务院交通主管部门规定
明示依据与义务适用事项
-/
def check_f7c97ebb36e0_19 : Rule :=
  ⟨"高速公路经营企业，", "国务院交通主管部门规定", "应当按照", .direct⟩
theorem rule_f7c97ebb36e0_19 (e : Evidence) :
    documented check_f7c97ebb36e0_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_f7c97ebb36e0_19.matter = .yes ∧
      e.identified check_f7c97ebb36e0_19.basis = .yes ∧ e.fits check_f7c97ebb36e0_19.matter check_f7c97ebb36e0_19.basis = .yes ∧
      condition check_f7c97ebb36e0_19.mode e = true ∧ e.performed check_f7c97ebb36e0_19.basis check_f7c97ebb36e0_19.action = .yes :=
  documented_iff check_f7c97ebb36e0_19 e
example : tests check_f7c97ebb36e0_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
