import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十四条（节选）　农村公路养护应当按照国务院交通运输主管部门规定
明示依据与义务适用事项
-/
def check_d68e3d3cfcfe_24 : Rule :=
  ⟨"农村公路养护", "国务院交通运输主管部门规定", "应当按照", .direct⟩
theorem rule_d68e3d3cfcfe_24 (e : Evidence) :
    documented check_d68e3d3cfcfe_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_d68e3d3cfcfe_24.matter = .yes ∧
      e.identified check_d68e3d3cfcfe_24.basis = .yes ∧ e.fits check_d68e3d3cfcfe_24.matter check_d68e3d3cfcfe_24.basis = .yes ∧
      condition check_d68e3d3cfcfe_24.mode e = true ∧ e.performed check_d68e3d3cfcfe_24.basis check_d68e3d3cfcfe_24.action = .yes :=
  documented_iff check_d68e3d3cfcfe_24 e
example : tests check_d68e3d3cfcfe_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第二十条（节选）　引进的种用动物应当按照国家有关规定
明示依据与义务适用事项
-/
def check_423421a802a5_20 : Rule :=
  ⟨"引进的种用动物", "国家有关规定", "应当按照", .direct⟩
theorem rule_423421a802a5_20 (e : Evidence) :
    documented check_423421a802a5_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_423421a802a5_20.matter = .yes ∧
      e.identified check_423421a802a5_20.basis = .yes ∧ e.fits check_423421a802a5_20.matter check_423421a802a5_20.basis = .yes ∧
      condition check_423421a802a5_20.mode e = true ∧ e.performed check_423421a802a5_20.basis check_423421a802a5_20.action = .yes :=
  documented_iff check_423421a802a5_20 e
example : tests check_423421a802a5_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第三十三条（节选）　药品监督管理部门应当按照法律、法规的规定
明示依据与义务适用事项
-/
def check_517a249f2352_33 : Rule :=
  ⟨"药品监督管理部门", "法律、法规的规定", "应当按照", .direct⟩
theorem rule_517a249f2352_33 (e : Evidence) :
    documented check_517a249f2352_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_517a249f2352_33.matter = .yes ∧
      e.identified check_517a249f2352_33.basis = .yes ∧ e.fits check_517a249f2352_33.matter check_517a249f2352_33.basis = .yes ∧
      condition check_517a249f2352_33.mode e = true ∧ e.performed check_517a249f2352_33.basis check_517a249f2352_33.action = .yes :=
  documented_iff check_517a249f2352_33 e
example : tests check_517a249f2352_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
