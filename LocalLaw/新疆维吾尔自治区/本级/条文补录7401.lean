import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十二条（节选）　设区的市、自治州人民代表大会及其常务委员会可以根据区域协调发展的需要，协同制定地方性法规，
明列依据与可选行为核对
-/
def check_a43a4efdddf9_62 : Rule :=
  ⟨"设区的市、自治州人民代表大会及其常务委员会", .option, .need, "根据区域协调发展的需要", "协同制定地方性法规"⟩
theorem rule_a43a4efdddf9_62 (e : Evidence) :
    review check_a43a4efdddf9_62 e = .matched ↔ confirmed check_a43a4efdddf9_62 e :=
  matched_iff check_a43a4efdddf9_62 e
example : tests check_a43a4efdddf9_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第五十二条（节选）　名额、比例按照自治区有关评选表彰规定执行。
明列依据与办理记录核对
-/
def check_4959a571f2ad_52 : Rule :=
  ⟨"名额、比例", .record, .rule, "按照自治区有关评选表彰规定", "执行"⟩
theorem rule_4959a571f2ad_52 (e : Evidence) :
    review check_4959a571f2ad_52 e = .matched ↔ confirmed check_4959a571f2ad_52 e :=
  matched_iff check_4959a571f2ad_52 e
example : tests check_4959a571f2ad_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
