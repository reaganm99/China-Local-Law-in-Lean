import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十一条（节选）　南岳区农村村民住房建设的用地面积依照《衡阳市南岳区综合管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_200235256754_11 : Rule :=
  ⟨"南岳区农村村民住房建设的用地面积", .record, .rule, "依照《衡阳市南岳区综合管理条例》的规定", "执行"⟩
theorem rule_200235256754_11 (e : Evidence) :
    review check_200235256754_11 e = .matched ↔ confirmed check_200235256754_11 e :=
  matched_iff check_200235256754_11 e
example : tests check_200235256754_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
