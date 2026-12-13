import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三十五条（节选）　地方性法规案的提出和审议，依照《丹东市人民代表大会及其常务委员会立法条例》有关规定执行。
明列依据与办理记录核对
-/
def check_62d3c5eccecc_35 : Rule :=
  ⟨"地方性法规案的提出和审议，", .record, .rule, "依照《丹东市人民代表大会及其常务委员会立法条例》有关规定", "执行"⟩
theorem rule_62d3c5eccecc_35 (e : Evidence) :
    review check_62d3c5eccecc_35 e = .matched ↔ confirmed check_62d3c5eccecc_35 e :=
  matched_iff check_62d3c5eccecc_35 e
example : tests check_62d3c5eccecc_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四十九条（节选）　宣誓仪式依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定执行。
明列依据与办理记录核对
-/
def check_62d3c5eccecc_49 : Rule :=
  ⟨"宣誓仪式", .record, .rule, "依照《辽宁省国家工作人员宪法宣誓组织办法》有关规定", "执行"⟩
theorem rule_62d3c5eccecc_49 (e : Evidence) :
    review check_62d3c5eccecc_49 e = .matched ↔ confirmed check_62d3c5eccecc_49 e :=
  matched_iff check_62d3c5eccecc_49 e
example : tests check_62d3c5eccecc_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第七条（节选）　城乡规划的编制应当依据国民经济和社会发展规划，并与土地利用总体规划、生态环境保护规划、旅游规划，
明列依据与办理记录核对
-/
def check_afed4ad3c930_7 : Rule :=
  ⟨"城乡规划的编制", .duty, .plan, "依据国民经济和社会发展规划", "并与土地利用总体规划、生态环境保护规划、旅游规划"⟩
theorem rule_afed4ad3c930_7 (e : Evidence) :
    review check_afed4ad3c930_7 e = .matched ↔ confirmed check_afed4ad3c930_7 e :=
  matched_iff check_afed4ad3c930_7 e
example : tests check_afed4ad3c930_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
