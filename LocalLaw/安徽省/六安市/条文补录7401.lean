import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第二十条（节选）　行政执法文书的送达，依照民事诉讼法等法律规定执行。
明列依据与办理记录核对
-/
def check_dd412df72c76_20 : Rule :=
  ⟨"行政执法文书的送达，", .record, .rule, "依照民事诉讼法等法律规定", "执行"⟩
theorem rule_dd412df72c76_20 (e : Evidence) :
    review check_dd412df72c76_20 e = .matched ↔ confirmed check_dd412df72c76_20 e :=
  matched_iff check_dd412df72c76_20 e
example : tests check_dd412df72c76_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第十七条（节选）　在饮用水水源保护区外，县级以上人民政府可以根据保护饮用水水源环境的需要，在河流、湖泊、水库、渠道等饮用水水源汇水区域增划规模化畜禽养殖的禁限养区，
明列依据与可选行为核对
-/
def check_6db625576631_17 : Rule :=
  ⟨"在饮用水水源保护区外，县级以上人民政府", .option, .need, "根据保护饮用水水源环境的需要", "在河流、湖泊、水库、渠道等饮用水水源汇水区域增划规模化畜禽养殖的禁限养区"⟩
theorem rule_6db625576631_17 (e : Evidence) :
    review check_6db625576631_17 e = .matched ↔ confirmed check_6db625576631_17 e :=
  matched_iff check_6db625576631_17 e
example : tests check_6db625576631_17 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
