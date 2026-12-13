import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第十条（节选）　对在突发事件应对工作中伤亡的人员，按照有关规定给予抚恤。
明确转引的办理依据及事项
-/
def check_1f21668d2bba_10 : Rule :=
  ⟨"对在突发事件应对工作中伤亡的人员，", "有关规定", "给予抚恤", .direct⟩
theorem rule_1f21668d2bba_10 (e : Evidence) :
    documented check_1f21668d2bba_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f21668d2bba_10.matter = .yes ∧
      e.identified check_1f21668d2bba_10.basis = .yes ∧ e.fits check_1f21668d2bba_10.matter check_1f21668d2bba_10.basis = .yes ∧
      condition check_1f21668d2bba_10.mode e = true ∧ e.performed check_1f21668d2bba_10.basis check_1f21668d2bba_10.action = .yes :=
  documented_iff check_1f21668d2bba_10 e
example : tests check_1f21668d2bba_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第四条（节选）　科协主要从事社会公益性事业，在法律、法规规定的范围内，依照科协章程独立自主地开展活动和管理内部事务。
明确转引的办理依据及事项
-/
def check_bcadcf823a91_4 : Rule :=
  ⟨"科协主要从事社会公益性事业，在法律、法规规定的范围内，", "科协章程", "独立自主地开展活动和管理内部事务", .direct⟩
theorem rule_bcadcf823a91_4 (e : Evidence) :
    documented check_bcadcf823a91_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_bcadcf823a91_4.matter = .yes ∧
      e.identified check_bcadcf823a91_4.basis = .yes ∧ e.fits check_bcadcf823a91_4.matter check_bcadcf823a91_4.basis = .yes ∧
      condition check_bcadcf823a91_4.mode e = true ∧ e.performed check_bcadcf823a91_4.basis check_bcadcf823a91_4.action = .yes :=
  documented_iff check_bcadcf823a91_4 e
example : tests check_bcadcf823a91_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
