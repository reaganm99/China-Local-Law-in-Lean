import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十九条（节选）　试验区应当依照有关法律法规
明示依据与义务适用事项
-/
def check_8f1bbb8eef54_49 : Rule :=
  ⟨"试验区", "有关法律法规", "应当依照", .direct⟩
theorem rule_8f1bbb8eef54_49 (e : Evidence) :
    documented check_8f1bbb8eef54_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_8f1bbb8eef54_49.matter = .yes ∧
      e.identified check_8f1bbb8eef54_49.basis = .yes ∧ e.fits check_8f1bbb8eef54_49.matter check_8f1bbb8eef54_49.basis = .yes ∧
      condition check_8f1bbb8eef54_49.mode e = true ∧ e.performed check_8f1bbb8eef54_49.basis check_8f1bbb8eef54_49.action = .yes :=
  documented_iff check_8f1bbb8eef54_49 e
example : tests check_8f1bbb8eef54_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十七条（节选）　机关、单位应当依照有关法律法规的规定
明示依据与义务适用事项
-/
def check_9e7a6b658a8c_17 : Rule :=
  ⟨"机关、单位", "有关法律法规的规定", "应当依照", .direct⟩
theorem rule_9e7a6b658a8c_17 (e : Evidence) :
    documented check_9e7a6b658a8c_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_9e7a6b658a8c_17.matter = .yes ∧
      e.identified check_9e7a6b658a8c_17.basis = .yes ∧ e.fits check_9e7a6b658a8c_17.matter check_9e7a6b658a8c_17.basis = .yes ∧
      condition check_9e7a6b658a8c_17.mode e = true ∧ e.performed check_9e7a6b658a8c_17.basis check_9e7a6b658a8c_17.action = .yes :=
  documented_iff check_9e7a6b658a8c_17 e
example : tests check_9e7a6b658a8c_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十六条（节选）　关键信息基础设施发生网络安全事件或者发现网络安全威胁时，运营者应当按照有关规定
明示依据与义务适用事项
-/
def check_379f0cf36cae_16 : Rule :=
  ⟨"关键信息基础设施发生网络安全事件或者发现网络安全威胁时，运营者", "有关规定", "应当按照", .direct⟩
theorem rule_379f0cf36cae_16 (e : Evidence) :
    documented check_379f0cf36cae_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_379f0cf36cae_16.matter = .yes ∧
      e.identified check_379f0cf36cae_16.basis = .yes ∧ e.fits check_379f0cf36cae_16.matter check_379f0cf36cae_16.basis = .yes ∧
      condition check_379f0cf36cae_16.mode e = true ∧ e.performed check_379f0cf36cae_16.basis check_379f0cf36cae_16.action = .yes :=
  documented_iff check_379f0cf36cae_16 e
example : tests check_379f0cf36cae_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十一条（节选）　不具备无害化处理公共设施条件的地区，无害化处理责任人应当按照国家和自治区的有关技术规范
明示依据与义务适用事项
-/
def check_63e1be03f22c_31 : Rule :=
  ⟨"不具备无害化处理公共设施条件的地区，无害化处理责任人", "国家和自治区的有关技术规范", "应当按照", .direct⟩
theorem rule_63e1be03f22c_31 (e : Evidence) :
    documented check_63e1be03f22c_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_63e1be03f22c_31.matter = .yes ∧
      e.identified check_63e1be03f22c_31.basis = .yes ∧ e.fits check_63e1be03f22c_31.matter check_63e1be03f22c_31.basis = .yes ∧
      condition check_63e1be03f22c_31.mode e = true ∧ e.performed check_63e1be03f22c_31.basis check_63e1be03f22c_31.action = .yes :=
  documented_iff check_63e1be03f22c_31 e
example : tests check_63e1be03f22c_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第十二条（节选）　血站必须严格执行国家法律、法规的规定
明示依据与义务适用事项
-/
def check_eca7fd3c7a87_12 : Rule :=
  ⟨"血站", "国家法律、法规的规定", "必须严格执行", .direct⟩
theorem rule_eca7fd3c7a87_12 (e : Evidence) :
    documented check_eca7fd3c7a87_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_eca7fd3c7a87_12.matter = .yes ∧
      e.identified check_eca7fd3c7a87_12.basis = .yes ∧ e.fits check_eca7fd3c7a87_12.matter check_eca7fd3c7a87_12.basis = .yes ∧
      condition check_eca7fd3c7a87_12.mode e = true ∧ e.performed check_eca7fd3c7a87_12.basis check_eca7fd3c7a87_12.action = .yes :=
  documented_iff check_eca7fd3c7a87_12 e
example : tests check_eca7fd3c7a87_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十九条（节选）　屠宰场所屠宰畜禽，应当遵守国家规定
明示的遵守事项与依据
-/
def check_fa1568400a61_19 : Rule :=
  ⟨"屠宰场所屠宰畜禽，", "国家规定", "应当遵守", .direct⟩
theorem rule_fa1568400a61_19 (e : Evidence) :
    documented check_fa1568400a61_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_fa1568400a61_19.matter = .yes ∧
      e.identified check_fa1568400a61_19.basis = .yes ∧ e.fits check_fa1568400a61_19.matter check_fa1568400a61_19.basis = .yes ∧
      condition check_fa1568400a61_19.mode e = true ∧ e.performed check_fa1568400a61_19.basis check_fa1568400a61_19.action = .yes :=
  documented_iff check_fa1568400a61_19 e
example : tests check_fa1568400a61_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十四条（节选）　医疗机构、疾病预防控制机构、妇幼保健和计划生育技术服务机构应当遵守国务院卫生健康行政部门规定
明示的遵守事项与依据
-/
def check_ff72401dd178_34 : Rule :=
  ⟨"医疗机构、疾病预防控制机构、妇幼保健和计划生育技术服务机构", "国务院卫生健康行政部门规定", "应当遵守", .direct⟩
theorem rule_ff72401dd178_34 (e : Evidence) :
    documented check_ff72401dd178_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_ff72401dd178_34.matter = .yes ∧
      e.identified check_ff72401dd178_34.basis = .yes ∧ e.fits check_ff72401dd178_34.matter check_ff72401dd178_34.basis = .yes ∧
      condition check_ff72401dd178_34.mode e = true ∧ e.performed check_ff72401dd178_34.basis check_ff72401dd178_34.action = .yes :=
  documented_iff check_ff72401dd178_34 e
example : tests check_ff72401dd178_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十四条（节选）　巡游出租汽车应当按照有关规定
明示依据与义务适用事项
-/
def check_cf90d061170f_14 : Rule :=
  ⟨"巡游出租汽车", "有关规定", "应当按照", .direct⟩
theorem rule_cf90d061170f_14 (e : Evidence) :
    documented check_cf90d061170f_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf90d061170f_14.matter = .yes ∧
      e.identified check_cf90d061170f_14.basis = .yes ∧ e.fits check_cf90d061170f_14.matter check_cf90d061170f_14.basis = .yes ∧
      condition check_cf90d061170f_14.mode e = true ∧ e.performed check_cf90d061170f_14.basis check_cf90d061170f_14.action = .yes :=
  documented_iff check_cf90d061170f_14 e
example : tests check_cf90d061170f_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二条（节选）　在自治区行政区域内从事野生植物的保护、利用、培育种植、科学研究等活动，必须遵守本条例
明示的遵守事项与依据
-/
def check_e2f21b789202_2 : Rule :=
  ⟨"在自治区行政区域内从事野生植物的保护、利用、培育种植、科学研究等活动，", "本条例", "必须遵守", .direct⟩
theorem rule_e2f21b789202_2 (e : Evidence) :
    documented check_e2f21b789202_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_e2f21b789202_2.matter = .yes ∧
      e.identified check_e2f21b789202_2.basis = .yes ∧ e.fits check_e2f21b789202_2.matter check_e2f21b789202_2.basis = .yes ∧
      condition check_e2f21b789202_2.mode e = true ∧ e.performed check_e2f21b789202_2.basis check_e2f21b789202_2.action = .yes :=
  documented_iff check_e2f21b789202_2 e
example : tests check_e2f21b789202_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十五条（节选）　在道路与铁路交叉道口、并行路段，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_4dbc59060259_25 : Rule :=
  ⟨"在道路与铁路交叉道口、并行路段，", "国家有关规定", "应当按照", .direct⟩
theorem rule_4dbc59060259_25 (e : Evidence) :
    documented check_4dbc59060259_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_4dbc59060259_25.matter = .yes ∧
      e.identified check_4dbc59060259_25.basis = .yes ∧ e.fits check_4dbc59060259_25.matter check_4dbc59060259_25.basis = .yes ∧
      condition check_4dbc59060259_25.mode e = true ∧ e.performed check_4dbc59060259_25.basis check_4dbc59060259_25.action = .yes :=
  documented_iff check_4dbc59060259_25 e
example : tests check_4dbc59060259_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十五条（节选）　高速公路建设单位应当按照国家和自治区有关规定
明示依据与义务适用事项
-/
def check_da3c012ad40b_15 : Rule :=
  ⟨"高速公路建设单位", "国家和自治区有关规定", "应当按照", .direct⟩
theorem rule_da3c012ad40b_15 (e : Evidence) :
    documented check_da3c012ad40b_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_da3c012ad40b_15.matter = .yes ∧
      e.identified check_da3c012ad40b_15.basis = .yes ∧ e.fits check_da3c012ad40b_15.matter check_da3c012ad40b_15.basis = .yes ∧
      condition check_da3c012ad40b_15.mode e = true ∧ e.performed check_da3c012ad40b_15.basis check_da3c012ad40b_15.action = .yes :=
  documented_iff check_da3c012ad40b_15 e
example : tests check_da3c012ad40b_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
