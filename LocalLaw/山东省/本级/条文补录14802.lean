import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十八条（节选）　有关探亲路费的具体开支办法按财政部门的规定办理。
明列依据与办理记录核对
-/
def check_fab5dfd5c1aa_18 : Rule :=
  ⟨"有关探亲路费的具体开支办法", .record, .rule, "按财政部门的规定", "办理"⟩
theorem rule_fab5dfd5c1aa_18 (e : Evidence) :
    review check_fab5dfd5c1aa_18 e = .matched ↔ confirmed check_fab5dfd5c1aa_18 e :=
  matched_iff check_fab5dfd5c1aa_18 e
example : tests check_fab5dfd5c1aa_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第二十条（节选）　职工在今年3月14日以前探亲满十二天假期的，按原规定办理；
明列依据与办理记录核对
-/
def check_fab5dfd5c1aa_20 : Rule :=
  ⟨"职工在今年3月14日以前探亲满十二天假期的，", .record, .rule, "按原规定", "办理"⟩
theorem rule_fab5dfd5c1aa_20 (e : Evidence) :
    review check_fab5dfd5c1aa_20 e = .matched ↔ confirmed check_fab5dfd5c1aa_20 e :=
  matched_iff check_fab5dfd5c1aa_20 e
example : tests check_fab5dfd5c1aa_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第四十九条（节选）　其他船舶在港口水域内航行或者靠泊、离泊、移泊的，可以根据需要申请引航。
明列依据与可选行为核对
-/
def check_4d5da570eeed_49 : Rule :=
  ⟨"其他船舶在港口水域内航行或者靠泊、离泊、移泊的，", .option, .need, "根据需要", "申请引航"⟩
theorem rule_4d5da570eeed_49 (e : Evidence) :
    review check_4d5da570eeed_49 e = .matched ↔ confirmed check_4d5da570eeed_49 e :=
  matched_iff check_4d5da570eeed_49 e
example : tests check_4d5da570eeed_49 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
