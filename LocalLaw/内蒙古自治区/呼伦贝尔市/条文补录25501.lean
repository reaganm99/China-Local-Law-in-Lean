import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十三条（节选）　旗（市、区）人民政府及其有关部门、苏木乡镇人民政府和街道办事处，应当按照卫生标准
明示依据与义务适用事项
-/
def check_23f7c63f326b_43 : Rule :=
  ⟨"旗（市、区）人民政府及其有关部门、苏木乡镇人民政府和街道办事处，", "卫生标准", "应当按照", .direct⟩
theorem rule_23f7c63f326b_43 (e : Evidence) :
    documented check_23f7c63f326b_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_23f7c63f326b_43.matter = .yes ∧
      e.identified check_23f7c63f326b_43.basis = .yes ∧ e.fits check_23f7c63f326b_43.matter check_23f7c63f326b_43.basis = .yes ∧
      condition check_23f7c63f326b_43.mode e = true ∧ e.performed check_23f7c63f326b_43.basis check_23f7c63f326b_43.action = .yes :=
  documented_iff check_23f7c63f326b_43 e
example : tests check_23f7c63f326b_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第二十四条（节选）　从事犬只寄养、美容、交易、诊疗等经营活动，应当符合法律、法规
明确适用的标准或规范
-/
def check_3802efd37c2e_24 : Rule :=
  ⟨"从事犬只寄养、美容、交易、诊疗等经营活动，", "法律、法规", "应当符合", .direct⟩
theorem rule_3802efd37c2e_24 (e : Evidence) :
    documented check_3802efd37c2e_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_3802efd37c2e_24.matter = .yes ∧
      e.identified check_3802efd37c2e_24.basis = .yes ∧ e.fits check_3802efd37c2e_24.matter check_3802efd37c2e_24.basis = .yes ∧
      condition check_3802efd37c2e_24.mode e = true ∧ e.performed check_3802efd37c2e_24.basis check_3802efd37c2e_24.action = .yes :=
  documented_iff check_3802efd37c2e_24 e
example : tests check_3802efd37c2e_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
