import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二十六条（节选）　环卫作业人员违反本条例第二十一条规定的，环卫部门应当责令改正，并按照相关规定给予处分。
转引依据与办理记录
-/
def check_9f4c47e96ee3_26 : Rule :=
  ⟨"环卫作业人员违反本条例第二十一条规定的，环卫部门应当责令改正，并", "相关规定", "给予处分", .direct⟩
theorem rule_9f4c47e96ee3_26 (e : Evidence) :
    documented check_9f4c47e96ee3_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_9f4c47e96ee3_26.matter = .yes ∧
      e.identified check_9f4c47e96ee3_26.basis = .yes ∧ e.fits check_9f4c47e96ee3_26.matter check_9f4c47e96ee3_26.basis = .yes ∧
      condition check_9f4c47e96ee3_26.mode e = true ∧ e.performed check_9f4c47e96ee3_26.basis check_9f4c47e96ee3_26.action = .yes :=
  documented_iff check_9f4c47e96ee3_26 e
example : tests check_9f4c47e96ee3_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十四条（节选）　规章草案听证会的准备、举行以及听证报告的制作等，参照本规定第二章第二节、第三节、第四节的有关规定执行。
参照依据与可比性记录
-/
def check_38db80434386_44 : Rule :=
  ⟨"规章草案听证会的准备、举行以及听证报告的制作等，", "本规定第二章第二节、第三节、第四节的有关规定", "执行", .reference⟩
theorem rule_38db80434386_44 (e : Evidence) :
    documented check_38db80434386_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_38db80434386_44.matter = .yes ∧
      e.identified check_38db80434386_44.basis = .yes ∧ e.fits check_38db80434386_44.matter check_38db80434386_44.basis = .yes ∧
      condition check_38db80434386_44.mode e = true ∧ e.performed check_38db80434386_44.basis check_38db80434386_44.action = .yes :=
  documented_iff check_38db80434386_44 e
example : tests check_38db80434386_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
