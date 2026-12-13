import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十六条（节选）　屠宰、出售或者运输动物以及出售或者运输动物产品前，货主应当按照国家和省的有关规定
明示依据与义务适用事项
-/
def check_788e56ce49a4_36 : Rule :=
  ⟨"屠宰、出售或者运输动物以及出售或者运输动物产品前，货主", "国家和省的有关规定", "应当按照", .direct⟩
theorem rule_788e56ce49a4_36 (e : Evidence) :
    documented check_788e56ce49a4_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_788e56ce49a4_36.matter = .yes ∧
      e.identified check_788e56ce49a4_36.basis = .yes ∧ e.fits check_788e56ce49a4_36.matter check_788e56ce49a4_36.basis = .yes ∧
      condition check_788e56ce49a4_36.mode e = true ∧ e.performed check_788e56ce49a4_36.basis check_788e56ce49a4_36.action = .yes :=
  documented_iff check_788e56ce49a4_36 e
example : tests check_788e56ce49a4_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四十九条（节选）　动物诊疗活动应当按照有关规定
明示依据与义务适用事项
-/
def check_788e56ce49a4_49 : Rule :=
  ⟨"动物诊疗活动", "有关规定", "应当按照", .direct⟩
theorem rule_788e56ce49a4_49 (e : Evidence) :
    documented check_788e56ce49a4_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_788e56ce49a4_49.matter = .yes ∧
      e.identified check_788e56ce49a4_49.basis = .yes ∧ e.fits check_788e56ce49a4_49.matter check_788e56ce49a4_49.basis = .yes ∧
      condition check_788e56ce49a4_49.mode e = true ∧ e.performed check_788e56ce49a4_49.basis check_788e56ce49a4_49.action = .yes :=
  documented_iff check_788e56ce49a4_49 e
example : tests check_788e56ce49a4_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第十四条（节选）　县级以上人民政府及其有关部门应当根据国家有关规定
明示依据与义务适用事项
-/
def check_49e360636412_14 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "国家有关规定", "应当根据", .direct⟩
theorem rule_49e360636412_14 (e : Evidence) :
    documented check_49e360636412_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_49e360636412_14.matter = .yes ∧
      e.identified check_49e360636412_14.basis = .yes ∧ e.fits check_49e360636412_14.matter check_49e360636412_14.basis = .yes ∧
      condition check_49e360636412_14.mode e = true ∧ e.performed check_49e360636412_14.basis check_49e360636412_14.action = .yes :=
  documented_iff check_49e360636412_14 e
example : tests check_49e360636412_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第二十一条（节选）　畜禽屠宰厂屠宰畜禽，应当遵守国家规定
明示的遵守事项与依据
-/
def check_4345d502c9a6_21 : Rule :=
  ⟨"畜禽屠宰厂屠宰畜禽，", "国家规定", "应当遵守", .direct⟩
theorem rule_4345d502c9a6_21 (e : Evidence) :
    documented check_4345d502c9a6_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_4345d502c9a6_21.matter = .yes ∧
      e.identified check_4345d502c9a6_21.basis = .yes ∧ e.fits check_4345d502c9a6_21.matter check_4345d502c9a6_21.basis = .yes ∧
      condition check_4345d502c9a6_21.mode e = true ∧ e.performed check_4345d502c9a6_21.basis check_4345d502c9a6_21.action = .yes :=
  documented_iff check_4345d502c9a6_21 e
example : tests check_4345d502c9a6_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第四十条（节选）　（二）省人民政府医疗保障主管部门应当根据国家有关规定
明示依据与义务适用事项
-/
def check_5bf8b144e547_40 : Rule :=
  ⟨"（二）省人民政府医疗保障主管部门", "国家有关规定", "应当根据", .direct⟩
theorem rule_5bf8b144e547_40 (e : Evidence) :
    documented check_5bf8b144e547_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_5bf8b144e547_40.matter = .yes ∧
      e.identified check_5bf8b144e547_40.basis = .yes ∧ e.fits check_5bf8b144e547_40.matter check_5bf8b144e547_40.basis = .yes ∧
      condition check_5bf8b144e547_40.mode e = true ∧ e.performed check_5bf8b144e547_40.basis check_5bf8b144e547_40.action = .yes :=
  documented_iff check_5bf8b144e547_40 e
example : tests check_5bf8b144e547_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
