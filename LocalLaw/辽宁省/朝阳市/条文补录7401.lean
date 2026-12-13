import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第二十八条（节选）　对从事慈善公益活动表现突出的，按照有关规定予以奖励；
明列依据与办理记录核对
-/
def check_7584c1216666_28 : Rule :=
  ⟨"对从事慈善公益活动表现突出的，", .record, .rule, "按照有关规定", "予以奖励"⟩
theorem rule_7584c1216666_28 (e : Evidence) :
    review check_7584c1216666_28 e = .matched ↔ confirmed check_7584c1216666_28 e :=
  matched_iff check_7584c1216666_28 e
example : tests check_7584c1216666_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第六条（节选）　其他有关部门和单位按照各自职责做好本行业、本领域的社会信用体系建设的相关工作。
明列依据与办理记录核对
-/
def check_a432044acb04_6 : Rule :=
  ⟨"其他有关部门和单位", .record, .division, "按照各自职责", "做好本行业、本领域的社会信用体系建设的相关工作"⟩
theorem rule_a432044acb04_6 (e : Evidence) :
    review check_a432044acb04_6 e = .matched ↔ confirmed check_a432044acb04_6 e :=
  matched_iff check_a432044acb04_6 e
example : tests check_a432044acb04_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
