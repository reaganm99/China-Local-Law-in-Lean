import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十四条（节选）　制定与市场主体生产经营活动密切相关的规范性文件和其他政策措施，按照国务院规定进行公平竞争审查。
明列依据与办理记录核对
-/
def check_7cdc6358b6c6_34 : Rule :=
  ⟨"制定与市场主体生产经营活动密切相关的规范性文件和其他政策措施，", .record, .rule, "按照国务院规定", "进行公平竞争审查"⟩
theorem rule_7cdc6358b6c6_34 (e : Evidence) :
    review check_7cdc6358b6c6_34 e = .matched ↔ confirmed check_7cdc6358b6c6_34 e :=
  matched_iff check_7cdc6358b6c6_34 e
example : tests check_7cdc6358b6c6_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第三条（节选）　根据保护风景名胜资源和生态环境的需要，在风景名胜区外围确定外围保护地带，
实际情况和需要核对
-/
def check_1477b432ceba_3 : Rule :=
  ⟨"", .record, .need, "根据保护风景名胜资源和生态环境的需要", "在风景名胜区外围确定外围保护地带"⟩
theorem rule_1477b432ceba_3 (e : Evidence) :
    review check_1477b432ceba_3 e = .matched ↔ confirmed check_1477b432ceba_3 e :=
  matched_iff check_1477b432ceba_3 e
example : tests check_1477b432ceba_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
