import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十一条（节选）　起草地方性法规草案，可以根据需要，成立由市人民代表大会有关的专门委员会、常务委员会工作机构、市人民政府有关部门和法制工作机构、专家学者等参加的工作专班，
明列依据与可选行为核对
-/
def check_11d725c005da_31 : Rule :=
  ⟨"起草地方性法规草案，", .option, .need, "根据需要", "成立由市人民代表大会有关的专门委员会、常务委员会工作机构、市人民政府有关部门和法制工作机构、专家学者等参加的工作专班"⟩
theorem rule_11d725c005da_31 (e : Evidence) :
    review check_11d725c005da_31 e = .matched ↔ confirmed check_11d725c005da_31 e :=
  matched_iff check_11d725c005da_31 e
example : tests check_11d725c005da_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第十二条（节选）　业主的确定，依照法律、法规以及有关规定执行。
明列依据与办理记录核对
-/
def check_cbae8a51b995_12 : Rule :=
  ⟨"业主的确定，", .record, .rule, "依照法律、法规以及有关规定", "执行"⟩
theorem rule_cbae8a51b995_12 (e : Evidence) :
    review check_cbae8a51b995_12 e = .matched ↔ confirmed check_cbae8a51b995_12 e :=
  matched_iff check_cbae8a51b995_12 e
example : tests check_cbae8a51b995_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
