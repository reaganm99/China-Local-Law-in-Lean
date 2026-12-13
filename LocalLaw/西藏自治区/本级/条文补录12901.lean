import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二条（节选）　自治区行政区域内的国家机关、企业事业单位、社会团体、城镇社区、农牧区基层组织和公民，开展科学技术普及（以下简称科普）工作和活动，适用本办法。
地域边界与适用事项比对
-/
def check_e2d48b415f45_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "国家机关、企业事业单位、社会团体、城镇社区、农牧区基层组织和公民，开展科学技术普及（以下简称科普）工作和活动"⟩
theorem rule_e2d48b415f45_2 (e : Evidence) :
    route check_e2d48b415f45_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e2d48b415f45_2 e = .yes ∧
      e.matter check_e2d48b415f45_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e2d48b415f45_2 e
example : tests check_e2d48b415f45_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
