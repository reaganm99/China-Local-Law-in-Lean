import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第二十七条（节选）　农业投入品包装废弃物和农用薄膜的回收、处理，依照国家有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_ac4e1145cbad_27 : Rule :=
  ⟨"农业投入品包装废弃物和农用薄膜的回收、处理，", .record, .rule, "依照国家有关法律、法规的规定", "执行"⟩
theorem rule_ac4e1145cbad_27 (e : Evidence) :
    review check_ac4e1145cbad_27 e = .matched ↔ confirmed check_ac4e1145cbad_27 e :=
  matched_iff check_ac4e1145cbad_27 e
example : tests check_ac4e1145cbad_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第五十三条（节选）　市人民政府可以根据工作需要，依据本条例规定对有关文明行为促进工作制定具体措施。
明列依据与可选行为核对
-/
def check_9d27e3a0d5f8_53 : Rule :=
  ⟨"市人民政府", .option, .need, "根据工作需要", "依据本条例规定对有关文明行为促进工作制定具体措施"⟩
theorem rule_9d27e3a0d5f8_53 (e : Evidence) :
    review check_9d27e3a0d5f8_53 e = .matched ↔ confirmed check_9d27e3a0d5f8_53 e :=
  matched_iff check_9d27e3a0d5f8_53 e
example : tests check_9d27e3a0d5f8_53 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
