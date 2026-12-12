import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十六条（节选）　对于日均人流量大、使用频次较高的公共厕所，应当根据场所实际情况，增加保洁频次。
根据实际情况办理
-/
def check_fa0e74f8f417_36 : Rule := ⟨"对于日均人流量大、使用频次较高的公共厕所，", .circumstance, "根据场所实际情况", "增加保洁频次"⟩
theorem rule_fa0e74f8f417_36 (e : Evidence) :
    review check_fa0e74f8f417_36 e = .missing ↔ gap check_fa0e74f8f417_36 e :=
  gap_iff check_fa0e74f8f417_36 e
example : tests check_fa0e74f8f417_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第二十一条（节选）　镇人民政府（街道办事处）应当根据市级气象灾害防御规划和辖区实际，组织制定本级气象灾害应急预案，
根据实际情况办理
-/
def check_5b537ffb3585_21 : Rule := ⟨"镇人民政府（街道办事处）", .circumstance, "根据市级气象灾害防御规划和辖区实际", "组织制定本级气象灾害应急预案"⟩
theorem rule_5b537ffb3585_21 (e : Evidence) :
    review check_5b537ffb3585_21 e = .missing ↔ gap check_5b537ffb3585_21 e :=
  gap_iff check_5b537ffb3585_21 e
example : tests check_5b537ffb3585_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当根据水环境功能区、水功能区定位和分级分类要求，建立流域治理工作机制，
依明示要求办理
-/
def check_01c1ef5b7e52_20 : Rule := ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .instruction, "根据水环境功能区、水功能区定位和分级分类要求", "建立流域治理工作机制"⟩
theorem rule_01c1ef5b7e52_20 (e : Evidence) :
    review check_01c1ef5b7e52_20 e = .missing ↔ gap check_01c1ef5b7e52_20 e :=
  gap_iff check_01c1ef5b7e52_20 e
example : tests check_01c1ef5b7e52_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
