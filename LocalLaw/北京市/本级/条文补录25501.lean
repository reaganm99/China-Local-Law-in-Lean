import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十六条（节选）　对严重危害医院安全秩序的行为人，有关单位和部门应当按照国家有关规定
明示依据与义务适用事项
-/
def check_407049c81aa3_26 : Rule :=
  ⟨"对严重危害医院安全秩序的行为人，有关单位和部门", "国家有关规定", "应当按照", .direct⟩
theorem rule_407049c81aa3_26 (e : Evidence) :
    documented check_407049c81aa3_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_407049c81aa3_26.matter = .yes ∧
      e.identified check_407049c81aa3_26.basis = .yes ∧ e.fits check_407049c81aa3_26.matter check_407049c81aa3_26.basis = .yes ∧
      condition check_407049c81aa3_26.mode e = true ∧ e.performed check_407049c81aa3_26.basis check_407049c81aa3_26.action = .yes :=
  documented_iff check_407049c81aa3_26 e
example : tests check_407049c81aa3_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第五条（节选）　从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当按照国家和本市有关规定
明示依据与义务适用事项
-/
def check_d211d8a36e15_5 : Rule :=
  ⟨"从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等活动的单位和个人，", "国家和本市有关规定", "应当按照", .direct⟩
theorem rule_d211d8a36e15_5 (e : Evidence) :
    documented check_d211d8a36e15_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_d211d8a36e15_5.matter = .yes ∧
      e.identified check_d211d8a36e15_5.basis = .yes ∧ e.fits check_d211d8a36e15_5.matter check_d211d8a36e15_5.basis = .yes ∧
      condition check_d211d8a36e15_5.mode e = true ∧ e.performed check_d211d8a36e15_5.basis check_d211d8a36e15_5.action = .yes :=
  documented_iff check_d211d8a36e15_5 e
example : tests check_d211d8a36e15_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十八条（节选）　企业、事业单位应当根据本市有关规定
明示依据与义务适用事项
-/
def check_c747a087ce4a_28 : Rule :=
  ⟨"企业、事业单位", "本市有关规定", "应当根据", .direct⟩
theorem rule_c747a087ce4a_28 (e : Evidence) :
    documented check_c747a087ce4a_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_c747a087ce4a_28.matter = .yes ∧
      e.identified check_c747a087ce4a_28.basis = .yes ∧ e.fits check_c747a087ce4a_28.matter check_c747a087ce4a_28.basis = .yes ∧
      condition check_c747a087ce4a_28.mode e = true ∧ e.performed check_c747a087ce4a_28.basis check_c747a087ce4a_28.action = .yes :=
  documented_iff check_c747a087ce4a_28 e
example : tests check_c747a087ce4a_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十条（节选）　市、区生态环境部门应当按照有关规定
明示依据与义务适用事项
-/
def check_c07088b7d566_30 : Rule :=
  ⟨"市、区生态环境部门", "有关规定", "应当按照", .direct⟩
theorem rule_c07088b7d566_30 (e : Evidence) :
    documented check_c07088b7d566_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_c07088b7d566_30.matter = .yes ∧
      e.identified check_c07088b7d566_30.basis = .yes ∧ e.fits check_c07088b7d566_30.matter check_c07088b7d566_30.basis = .yes ∧
      condition check_c07088b7d566_30.mode e = true ∧ e.performed check_c07088b7d566_30.basis check_c07088b7d566_30.action = .yes :=
  documented_iff check_c07088b7d566_30 e
example : tests check_c07088b7d566_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十八条（节选）　有关区人民政府应当按照国家和本市有关规定
明示依据与义务适用事项
-/
def check_3c0366df0d92_38 : Rule :=
  ⟨"有关区人民政府", "国家和本市有关规定", "应当按照", .direct⟩
theorem rule_3c0366df0d92_38 (e : Evidence) :
    documented check_3c0366df0d92_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_3c0366df0d92_38.matter = .yes ∧
      e.identified check_3c0366df0d92_38.basis = .yes ∧ e.fits check_3c0366df0d92_38.matter check_3c0366df0d92_38.basis = .yes ∧
      condition check_3c0366df0d92_38.mode e = true ∧ e.performed check_3c0366df0d92_38.basis check_3c0366df0d92_38.action = .yes :=
  documented_iff check_3c0366df0d92_38 e
example : tests check_3c0366df0d92_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第三十九条（节选）　安全检查单位应当依照本条例
明示依据与义务适用事项
-/
def check_74c873796ae2_39 : Rule :=
  ⟨"安全检查单位", "本条例", "应当依照", .direct⟩
theorem rule_74c873796ae2_39 (e : Evidence) :
    documented check_74c873796ae2_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_74c873796ae2_39.matter = .yes ∧
      e.identified check_74c873796ae2_39.basis = .yes ∧ e.fits check_74c873796ae2_39.matter check_74c873796ae2_39.basis = .yes ∧
      condition check_74c873796ae2_39.mode e = true ∧ e.performed check_74c873796ae2_39.basis check_74c873796ae2_39.action = .yes :=
  documented_iff check_74c873796ae2_39 e
example : tests check_74c873796ae2_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
