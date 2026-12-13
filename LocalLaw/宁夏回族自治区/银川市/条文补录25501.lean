import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十八条（节选）　开办犬类养殖场、犬类交易市场，或者为犬类服务的诊疗、美容、寄养、训练机构等从事与犬类相关经营活动的，应当符合法律法规
明确适用的标准或规范
-/
def check_16373920787c_28 : Rule :=
  ⟨"开办犬类养殖场、犬类交易市场，或者为犬类服务的诊疗、美容、寄养、训练机构等从事与犬类相关经营活动的，", "法律法规", "应当符合", .direct⟩
theorem rule_16373920787c_28 (e : Evidence) :
    documented check_16373920787c_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_16373920787c_28.matter = .yes ∧
      e.identified check_16373920787c_28.basis = .yes ∧ e.fits check_16373920787c_28.matter check_16373920787c_28.basis = .yes ∧
      condition check_16373920787c_28.mode e = true ∧ e.performed check_16373920787c_28.basis check_16373920787c_28.action = .yes :=
  documented_iff check_16373920787c_28 e
example : tests check_16373920787c_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
