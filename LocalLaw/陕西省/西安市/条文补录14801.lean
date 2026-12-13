import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第五十五条（节选）　社会力量依法设立的科研机构和科学技术服务机构，按照国家和省、市有关规定，在承担财政性科技计划项目、享受人才政策、获取创新资源等方面，
明列依据与办理记录核对
-/
def check_545fe7bb1520_55 : Rule :=
  ⟨"社会力量依法设立的科研机构和科学技术服务机构，", .record, .rule, "按照国家和省、市有关规定", "在承担财政性科技计划项目、享受人才政策、获取创新资源等方面"⟩
theorem rule_545fe7bb1520_55 (e : Evidence) :
    review check_545fe7bb1520_55 e = .matched ↔ confirmed check_545fe7bb1520_55 e :=
  matched_iff check_545fe7bb1520_55 e
example : tests check_545fe7bb1520_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
