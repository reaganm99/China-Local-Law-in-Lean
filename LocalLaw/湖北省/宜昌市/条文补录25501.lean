import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第二十九条（节选）　从事犬只养殖、销售、诊疗、展览、美容、寄养、训练等经营活动的，应当符合有关法律、法规
明确适用的标准或规范
-/
def check_6274aa828133_29 : Rule :=
  ⟨"从事犬只养殖、销售、诊疗、展览、美容、寄养、训练等经营活动的，", "有关法律、法规", "应当符合", .direct⟩
theorem rule_6274aa828133_29 (e : Evidence) :
    documented check_6274aa828133_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_6274aa828133_29.matter = .yes ∧
      e.identified check_6274aa828133_29.basis = .yes ∧ e.fits check_6274aa828133_29.matter check_6274aa828133_29.basis = .yes ∧
      condition check_6274aa828133_29.mode e = true ∧ e.performed check_6274aa828133_29.basis check_6274aa828133_29.action = .yes :=
  documented_iff check_6274aa828133_29 e
example : tests check_6274aa828133_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第三十条（节选）　销售犬只的，应当按照国家规定
明示依据与义务适用事项
-/
def check_6274aa828133_30 : Rule :=
  ⟨"销售犬只的，", "国家规定", "应当按照", .direct⟩
theorem rule_6274aa828133_30 (e : Evidence) :
    documented check_6274aa828133_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_6274aa828133_30.matter = .yes ∧
      e.identified check_6274aa828133_30.basis = .yes ∧ e.fits check_6274aa828133_30.matter check_6274aa828133_30.basis = .yes ∧
      condition check_6274aa828133_30.mode e = true ∧ e.performed check_6274aa828133_30.basis check_6274aa828133_30.action = .yes :=
  documented_iff check_6274aa828133_30 e
example : tests check_6274aa828133_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
