import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二条（节选）　本办法适用于本省行政区域内的义务教育及其相关活动。
地域边界与适用事项比对
-/
def check_2a9cad52974b_2 : Rule :=
  ⟨.area, "本省行政区域内的", "义务教育及其相关活动"⟩
theorem rule_2a9cad52974b_2 (e : Evidence) :
    route check_2a9cad52974b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2a9cad52974b_2 e = .yes ∧
      e.matter check_2a9cad52974b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2a9cad52974b_2 e
example : tests check_2a9cad52974b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
