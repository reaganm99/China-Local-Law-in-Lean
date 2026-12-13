import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第三条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；
明确转引的办理依据及事项
-/
def check_655de84c6799_3 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用，领导和支持村民委员会行使职权", .direct⟩
theorem rule_655de84c6799_3 (e : Evidence) :
    documented check_655de84c6799_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_655de84c6799_3.matter = .yes ∧
      e.identified check_655de84c6799_3.basis = .yes ∧ e.fits check_655de84c6799_3.matter check_655de84c6799_3.basis = .yes ∧
      condition check_655de84c6799_3.mode e = true ∧ e.performed check_655de84c6799_3.basis check_655de84c6799_3.action = .yes :=
  documented_iff check_655de84c6799_3 e
example : tests check_655de84c6799_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第四条（节选）　科协在法律、法规规定的范围内，依照科协章程独立自主地开展工作、管理内部事务。
明确转引的办理依据及事项
-/
def check_9bed4676d564_4 : Rule :=
  ⟨"科协在法律、法规规定的范围内，", "科协章程", "独立自主地开展工作、管理内部事务", .direct⟩
theorem rule_9bed4676d564_4 (e : Evidence) :
    documented check_9bed4676d564_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_9bed4676d564_4.matter = .yes ∧
      e.identified check_9bed4676d564_4.basis = .yes ∧ e.fits check_9bed4676d564_4.matter check_9bed4676d564_4.basis = .yes ∧
      condition check_9bed4676d564_4.mode e = true ∧ e.performed check_9bed4676d564_4.basis check_9bed4676d564_4.action = .yes :=
  documented_iff check_9bed4676d564_4 e
example : tests check_9bed4676d564_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第五条（节选）　各级财政部门对执法机关必不可少的办案费用要予以保证，对执法机关的罚没收入和办案费用补助的开支，按照“收支两条线”的原则管理。
明确转引的办理依据及事项
-/
def check_0ae117306670_5 : Rule :=
  ⟨"各级财政部门对执法机关必不可少的办案费用要予以保证，对执法机关的罚没收入和办案费用补助的开支，", "“收支两条线”的原则", "管理", .direct⟩
theorem rule_0ae117306670_5 (e : Evidence) :
    documented check_0ae117306670_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_0ae117306670_5.matter = .yes ∧
      e.identified check_0ae117306670_5.basis = .yes ∧ e.fits check_0ae117306670_5.matter check_0ae117306670_5.basis = .yes ∧
      condition check_0ae117306670_5.mode e = true ∧ e.performed check_0ae117306670_5.basis check_0ae117306670_5.action = .yes :=
  documented_iff check_0ae117306670_5 e
example : tests check_0ae117306670_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
