import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十八条（节选）　鼓励企业提高产品质量和服务质量，逐步推广和采用国际标准和国内外先进标准，按照国际先进的质量管理标准，建立健全质量保证体系，培育和发展自主品牌。
转引依据与办理记录
-/
def check_7dea78ae7455_18 : Rule :=
  ⟨"鼓励企业提高产品质量和服务质量，逐步推广和采用国际标准和国内外先进标准，", "国际先进的质量管理标准", "建立健全质量保证体系，培育和发展自主品牌", .direct⟩
theorem rule_7dea78ae7455_18 (e : Evidence) :
    documented check_7dea78ae7455_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_7dea78ae7455_18.matter = .yes ∧
      e.identified check_7dea78ae7455_18.basis = .yes ∧ e.fits check_7dea78ae7455_18.matter check_7dea78ae7455_18.basis = .yes ∧
      condition check_7dea78ae7455_18.mode e = true ∧ e.performed check_7dea78ae7455_18.basis check_7dea78ae7455_18.action = .yes :=
  documented_iff check_7dea78ae7455_18 e
example : tests check_7dea78ae7455_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第三十五条（节选）　解除或者终止劳动合同时，劳动者应当归还用人单位的财物、技术资料等，并根据用人单位规章制度、双方约定办理工作交接手续。
转引依据与办理记录
-/
def check_8878110c6bcf_35 : Rule :=
  ⟨"解除或者终止劳动合同时，劳动者应当归还用人单位的财物、技术资料等，并", "用人单位规章制度、双方约定", "办理工作交接手续", .direct⟩
theorem rule_8878110c6bcf_35 (e : Evidence) :
    documented check_8878110c6bcf_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_8878110c6bcf_35.matter = .yes ∧
      e.identified check_8878110c6bcf_35.basis = .yes ∧ e.fits check_8878110c6bcf_35.matter check_8878110c6bcf_35.basis = .yes ∧
      condition check_8878110c6bcf_35.mode e = true ∧ e.performed check_8878110c6bcf_35.basis check_8878110c6bcf_35.action = .yes :=
  documented_iff check_8878110c6bcf_35 e
example : tests check_8878110c6bcf_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十六条（节选）　因见义勇为致残人员符合享受工伤保险待遇条件的，按照工伤保险有关规定落实相应待遇。
转引依据与办理记录
-/
def check_2e4bcff4c1f2_26 : Rule :=
  ⟨"因见义勇为致残人员符合享受工伤保险待遇条件的，", "工伤保险有关规定", "落实相应待遇", .direct⟩
theorem rule_2e4bcff4c1f2_26 (e : Evidence) :
    documented check_2e4bcff4c1f2_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_2e4bcff4c1f2_26.matter = .yes ∧
      e.identified check_2e4bcff4c1f2_26.basis = .yes ∧ e.fits check_2e4bcff4c1f2_26.matter check_2e4bcff4c1f2_26.basis = .yes ∧
      condition check_2e4bcff4c1f2_26.mode e = true ∧ e.performed check_2e4bcff4c1f2_26.basis check_2e4bcff4c1f2_26.action = .yes :=
  documented_iff check_2e4bcff4c1f2_26 e
example : tests check_2e4bcff4c1f2_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
