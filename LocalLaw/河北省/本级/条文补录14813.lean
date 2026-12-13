import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十四条（节选）　属于农用地的，应当依照《中华人民共和国土地管理法》有关规定办理农用地转用审批手续。
转引依据与办理记录
-/
def check_0713ee63705a_54 : Rule :=
  ⟨"属于农用地的，应当", "《中华人民共和国土地管理法》有关规定", "办理农用地转用审批手续", .direct⟩
theorem rule_0713ee63705a_54 (e : Evidence) :
    documented check_0713ee63705a_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_0713ee63705a_54.matter = .yes ∧
      e.identified check_0713ee63705a_54.basis = .yes ∧ e.fits check_0713ee63705a_54.matter check_0713ee63705a_54.basis = .yes ∧
      condition check_0713ee63705a_54.mode e = true ∧ e.performed check_0713ee63705a_54.basis check_0713ee63705a_54.action = .yes :=
  documented_iff check_0713ee63705a_54 e
example : tests check_0713ee63705a_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第十四条（节选）　外国组织和个人从事气象探测活动必须经国务院气象主管机构会同有关部门批准，需要设立探测站（点）的，应当符合国家涉外气象探测管理有关规定，省气象主管机构按照国家有关要求，做好涉外气象探测站（点）设立的技术审查和监督管理。
转引依据与办理记录
-/
def check_e597296f2b7a_14 : Rule :=
  ⟨"外国组织和个人从事气象探测活动必须经国务院气象主管机构会同有关部门批准，需要设立探测站（点）的，应当符合国家涉外气象探测管理有关规定，省气象主管机构", "国家有关要求", "做好涉外气象探测站（点）设立的技术审查和监督管理", .direct⟩
theorem rule_e597296f2b7a_14 (e : Evidence) :
    documented check_e597296f2b7a_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_e597296f2b7a_14.matter = .yes ∧
      e.identified check_e597296f2b7a_14.basis = .yes ∧ e.fits check_e597296f2b7a_14.matter check_e597296f2b7a_14.basis = .yes ∧
      condition check_e597296f2b7a_14.mode e = true ∧ e.performed check_e597296f2b7a_14.basis check_e597296f2b7a_14.action = .yes :=
  documented_iff check_e597296f2b7a_14 e
example : tests check_e597296f2b7a_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
