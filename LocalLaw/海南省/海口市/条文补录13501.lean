import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第十四条（节选）　对不符合保护规划和历史文化街区专项保护规划的建筑和设施，由市自然资源和规划、住房和城乡建设、综合行政执法等部门会同所在地的人民政府或者产权人按照规划的要求，依法予以整改或者拆除。
转引依据与办理记录
-/
def check_606fdc3be4c2_14 : Rule :=
  ⟨"对不符合保护规划和历史文化街区专项保护规划的建筑和设施，由市自然资源和规划、住房和城乡建设、综合行政执法等部门会同所在地的人民政府或者产权人", "规划的要求", "依法予以整改或者拆除", .direct⟩
theorem rule_606fdc3be4c2_14 (e : Evidence) :
    documented check_606fdc3be4c2_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_606fdc3be4c2_14.matter = .yes ∧
      e.identified check_606fdc3be4c2_14.basis = .yes ∧ e.fits check_606fdc3be4c2_14.matter check_606fdc3be4c2_14.basis = .yes ∧
      condition check_606fdc3be4c2_14.mode e = true ∧ e.performed check_606fdc3be4c2_14.basis check_606fdc3be4c2_14.action = .yes :=
  documented_iff check_606fdc3be4c2_14 e
example : tests check_606fdc3be4c2_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三十三条（节选）　区有关部门批准或者核准的建设项目，按前款规定向区城乡规划主管部门申请，由区城乡规划主管部门依据控制性详细规划核定建设用地的规划条件，核发建设用地规划许可证。
转引依据与办理记录
-/
def check_bfbbf9ab7d58_33 : Rule :=
  ⟨"区有关部门批准或者核准的建设项目，按前款规定向区城乡规划主管部门申请，由区城乡规划主管部门", "控制性详细规划核定建设用地的规划条件", "核发建设用地规划许可证", .direct⟩
theorem rule_bfbbf9ab7d58_33 (e : Evidence) :
    documented check_bfbbf9ab7d58_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_bfbbf9ab7d58_33.matter = .yes ∧
      e.identified check_bfbbf9ab7d58_33.basis = .yes ∧ e.fits check_bfbbf9ab7d58_33.matter check_bfbbf9ab7d58_33.basis = .yes ∧
      condition check_bfbbf9ab7d58_33.mode e = true ∧ e.performed check_bfbbf9ab7d58_33.basis check_bfbbf9ab7d58_33.action = .yes :=
  documented_iff check_bfbbf9ab7d58_33 e
example : tests check_bfbbf9ab7d58_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
