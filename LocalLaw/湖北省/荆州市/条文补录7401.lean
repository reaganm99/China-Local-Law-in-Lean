import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十七条（节选）　开元观、玄妙观、太晖观以及其他文物保护单位、不可移动文物的保护和修缮，按照文物保护法律法规的规定执行。
明列依据与办理记录核对
-/
def check_be6abbd573cf_17 : Rule :=
  ⟨"开元观、玄妙观、太晖观以及其他文物保护单位、不可移动文物的保护和修缮，", .record, .rule, "按照文物保护法律法规的规定", "执行"⟩
theorem rule_be6abbd573cf_17 (e : Evidence) :
    review check_be6abbd573cf_17 e = .matched ↔ confirmed check_be6abbd573cf_17 e :=
  matched_iff check_be6abbd573cf_17 e
example : tests check_be6abbd573cf_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第八条（节选）　对革命遗存保护和利用工作中做出贡献的公民、法人和非法人组织，市、县两级人民政府按照规定给予表彰。
明列依据与办理记录核对
-/
def check_cf7f1cc76ff7_8 : Rule :=
  ⟨"对革命遗存保护和利用工作中做出贡献的公民、法人和非法人组织，市、县两级人民政府", .record, .rule, "按照规定", "给予表彰"⟩
theorem rule_cf7f1cc76ff7_8 (e : Evidence) :
    review check_cf7f1cc76ff7_8 e = .matched ↔ confirmed check_cf7f1cc76ff7_8 e :=
  matched_iff check_cf7f1cc76ff7_8 e
example : tests check_cf7f1cc76ff7_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
