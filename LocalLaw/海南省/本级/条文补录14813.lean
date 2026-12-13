import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第二十六条（节选）　具体层级设置、评定程序条件和晋升等按照国家和本省有关规定执行。
转引依据与办理记录
-/
def check_1f63e24732fc_26 : Rule :=
  ⟨"具体层级设置、评定程序条件和晋升等", "国家和本省有关规定", "执行", .direct⟩
theorem rule_1f63e24732fc_26 (e : Evidence) :
    documented check_1f63e24732fc_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f63e24732fc_26.matter = .yes ∧
      e.identified check_1f63e24732fc_26.basis = .yes ∧ e.fits check_1f63e24732fc_26.matter check_1f63e24732fc_26.basis = .yes ∧
      condition check_1f63e24732fc_26.mode e = true ∧ e.performed check_1f63e24732fc_26.basis check_1f63e24732fc_26.action = .yes :=
  documented_iff check_1f63e24732fc_26 e
example : tests check_1f63e24732fc_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第十条（节选）　本省各类气象台站和单独设立的气象探测设施的探测环境，应当严格依照国家规定的保护范围和要求予以保护。
转引依据与办理记录
-/
def check_39ea35ecfdcb_10 : Rule :=
  ⟨"本省各类气象台站和单独设立的气象探测设施的探测环境，应当严格", "国家规定的保护范围和要求", "予以保护", .direct⟩
theorem rule_39ea35ecfdcb_10 (e : Evidence) :
    documented check_39ea35ecfdcb_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_39ea35ecfdcb_10.matter = .yes ∧
      e.identified check_39ea35ecfdcb_10.basis = .yes ∧ e.fits check_39ea35ecfdcb_10.matter check_39ea35ecfdcb_10.basis = .yes ∧
      condition check_39ea35ecfdcb_10.mode e = true ∧ e.performed check_39ea35ecfdcb_10.basis check_39ea35ecfdcb_10.action = .yes :=
  documented_iff check_39ea35ecfdcb_10 e
example : tests check_39ea35ecfdcb_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十二条（节选）　邮轮、游艇等船舶出境入境的，按照国家和本省有关规定办理出境入境查验手续。
转引依据与办理记录
-/
def check_6ac0902661c9_22 : Rule :=
  ⟨"邮轮、游艇等船舶出境入境的，", "国家和本省有关规定", "办理出境入境查验手续", .direct⟩
theorem rule_6ac0902661c9_22 (e : Evidence) :
    documented check_6ac0902661c9_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_6ac0902661c9_22.matter = .yes ∧
      e.identified check_6ac0902661c9_22.basis = .yes ∧ e.fits check_6ac0902661c9_22.matter check_6ac0902661c9_22.basis = .yes ∧
      condition check_6ac0902661c9_22.mode e = true ∧ e.performed check_6ac0902661c9_22.basis check_6ac0902661c9_22.action = .yes :=
  documented_iff check_6ac0902661c9_22 e
example : tests check_6ac0902661c9_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第四十六条（节选）　查获的走私成品油案件，应当按照有关规定处理。
转引依据与办理记录
-/
def check_6ac0902661c9_46 : Rule :=
  ⟨"查获的走私成品油案件，应当", "有关规定", "处理", .direct⟩
theorem rule_6ac0902661c9_46 (e : Evidence) :
    documented check_6ac0902661c9_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_6ac0902661c9_46.matter = .yes ∧
      e.identified check_6ac0902661c9_46.basis = .yes ∧ e.fits check_6ac0902661c9_46.matter check_6ac0902661c9_46.basis = .yes ∧
      condition check_6ac0902661c9_46.mode e = true ∧ e.performed check_6ac0902661c9_46.basis check_6ac0902661c9_46.action = .yes :=
  documented_iff check_6ac0902661c9_46 e
example : tests check_6ac0902661c9_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第十四条（节选）　查获的走私成品油案件，应当按照有关规定处理。
转引依据与办理记录
-/
def check_86af813c2d78_14 : Rule :=
  ⟨"查获的走私成品油案件，应当", "有关规定", "处理", .direct⟩
theorem rule_86af813c2d78_14 (e : Evidence) :
    documented check_86af813c2d78_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_86af813c2d78_14.matter = .yes ∧
      e.identified check_86af813c2d78_14.basis = .yes ∧ e.fits check_86af813c2d78_14.matter check_86af813c2d78_14.basis = .yes ∧
      condition check_86af813c2d78_14.mode e = true ∧ e.performed check_86af813c2d78_14.basis check_86af813c2d78_14.action = .yes :=
  documented_iff check_86af813c2d78_14 e
example : tests check_86af813c2d78_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
