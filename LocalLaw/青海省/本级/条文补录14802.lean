import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第十二条（节选）　各级人民政府司法行政部门和教育行政部门按照各自职责，对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人实施义务教育。
明列依据与办理记录核对
-/
def check_824ff4829c3a_12 : Rule :=
  ⟨"各级人民政府司法行政部门和教育行政部门", .record, .division, "按照各自职责", "对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人实施义务教育"⟩
theorem rule_824ff4829c3a_12 (e : Evidence) :
    review check_824ff4829c3a_12 e = .matched ↔ confirmed check_824ff4829c3a_12 e :=
  matched_iff check_824ff4829c3a_12 e
example : tests check_824ff4829c3a_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第九条（节选）　特殊林木的林地承包期，按照国家有关规定执行。
明列依据与办理记录核对
-/
def check_3f743455ffc4_9 : Rule :=
  ⟨"特殊林木的林地承包期，", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_3f743455ffc4_9 (e : Evidence) :
    review check_3f743455ffc4_9 e = .matched ↔ confirmed check_3f743455ffc4_9 e :=
  matched_iff check_3f743455ffc4_9 e
example : tests check_3f743455ffc4_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
