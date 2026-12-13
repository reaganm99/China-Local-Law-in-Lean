import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第十一条（节选）　业主大会会议按照相关规定召开。
转引依据与办理记录
-/
def check_8b1d0031dabf_11 : Rule :=
  ⟨"业主大会会议", "相关规定", "召开", .direct⟩
theorem rule_8b1d0031dabf_11 (e : Evidence) :
    documented check_8b1d0031dabf_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_8b1d0031dabf_11.matter = .yes ∧
      e.identified check_8b1d0031dabf_11.basis = .yes ∧ e.fits check_8b1d0031dabf_11.matter check_8b1d0031dabf_11.basis = .yes ∧
      condition check_8b1d0031dabf_11.mode e = true ∧ e.performed check_8b1d0031dabf_11.basis check_8b1d0031dabf_11.action = .yes :=
  documented_iff check_8b1d0031dabf_11 e
example : tests check_8b1d0031dabf_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第六条（节选）　县及县以上科协机关工作人员参照国家公务员制度进行管理。
参照依据与可比性记录
-/
def check_5f03ad9ae78d_6 : Rule :=
  ⟨"县及县以上科协机关工作人员", "国家公务员制度", "进行管理", .reference⟩
theorem rule_5f03ad9ae78d_6 (e : Evidence) :
    documented check_5f03ad9ae78d_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_5f03ad9ae78d_6.matter = .yes ∧
      e.identified check_5f03ad9ae78d_6.basis = .yes ∧ e.fits check_5f03ad9ae78d_6.matter check_5f03ad9ae78d_6.basis = .yes ∧
      condition check_5f03ad9ae78d_6.mode e = true ∧ e.performed check_5f03ad9ae78d_6.basis check_5f03ad9ae78d_6.action = .yes :=
  documented_iff check_5f03ad9ae78d_6 e
example : tests check_5f03ad9ae78d_6 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
