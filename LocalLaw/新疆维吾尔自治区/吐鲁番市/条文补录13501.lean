import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第二十二条（节选）　违反本条例规定应当承担法律责任的行为，按照有关法律法规执行。
转引依据与办理记录
-/
def check_ae5f29ab3957_22 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的行为，", "有关法律法规", "执行", .direct⟩
theorem rule_ae5f29ab3957_22 (e : Evidence) :
    documented check_ae5f29ab3957_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_ae5f29ab3957_22.matter = .yes ∧
      e.identified check_ae5f29ab3957_22.basis = .yes ∧ e.fits check_ae5f29ab3957_22.matter check_ae5f29ab3957_22.basis = .yes ∧
      condition check_ae5f29ab3957_22.mode e = true ∧ e.performed check_ae5f29ab3957_22.basis check_ae5f29ab3957_22.action = .yes :=
  documented_iff check_ae5f29ab3957_22 e
example : tests check_ae5f29ab3957_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第十六条（节选）　违反本条例应当承担法律责任的行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_afc1b4cfc2f7_16 : Rule :=
  ⟨"违反本条例应当承担法律责任的行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_afc1b4cfc2f7_16 (e : Evidence) :
    documented check_afc1b4cfc2f7_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_afc1b4cfc2f7_16.matter = .yes ∧
      e.identified check_afc1b4cfc2f7_16.basis = .yes ∧ e.fits check_afc1b4cfc2f7_16.matter check_afc1b4cfc2f7_16.basis = .yes ∧
      condition check_afc1b4cfc2f7_16.mode e = true ∧ e.performed check_afc1b4cfc2f7_16.basis check_afc1b4cfc2f7_16.action = .yes :=
  documented_iff check_afc1b4cfc2f7_16 e
example : tests check_afc1b4cfc2f7_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第十八条（节选）　违反本规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_7881e297d18d_18 : Rule :=
  ⟨"违反本规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_7881e297d18d_18 (e : Evidence) :
    documented check_7881e297d18d_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_7881e297d18d_18.matter = .yes ∧
      e.identified check_7881e297d18d_18.basis = .yes ∧ e.fits check_7881e297d18d_18.matter check_7881e297d18d_18.basis = .yes ∧
      condition check_7881e297d18d_18.mode e = true ∧ e.performed check_7881e297d18d_18.basis check_7881e297d18d_18.action = .yes :=
  documented_iff check_7881e297d18d_18 e
example : tests check_7881e297d18d_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第二十条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照《中华人民共和国湿地保护法》及相关法律、法规执行。
转引依据与办理记录
-/
def check_32a54ee923d0_20 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "《中华人民共和国湿地保护法》及相关法律、法规", "执行", .direct⟩
theorem rule_32a54ee923d0_20 (e : Evidence) :
    documented check_32a54ee923d0_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_32a54ee923d0_20.matter = .yes ∧
      e.identified check_32a54ee923d0_20.basis = .yes ∧ e.fits check_32a54ee923d0_20.matter check_32a54ee923d0_20.basis = .yes ∧
      condition check_32a54ee923d0_20.mode e = true ∧ e.performed check_32a54ee923d0_20.basis check_32a54ee923d0_20.action = .yes :=
  documented_iff check_32a54ee923d0_20 e
example : tests check_32a54ee923d0_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
