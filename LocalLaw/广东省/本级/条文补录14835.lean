import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二条（节选）　本条例适用于本省行政区域内商事登记及其管理。
地域边界与适用事项比对
-/
def check_9722add26f57_2 : Rule :=
  ⟨.area, "本省行政区域内", "商事登记及其管理"⟩
theorem rule_9722add26f57_2 (e : Evidence) :
    route check_9722add26f57_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9722add26f57_2 e = .yes ∧
      e.matter check_9722add26f57_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9722add26f57_2 e
example : tests check_9722add26f57_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二条（节选）　本条例适用于本省行政区域内由内燃机驱动或者牵引的机动车向大气环境排放污染物所造成的污染防治。
地域边界与适用事项比对
-/
def check_648788fd1c7e_2 : Rule :=
  ⟨.area, "本省行政区域内", "由内燃机驱动或者牵引的机动车向大气环境排放污染物所造成的污染防治"⟩
theorem rule_648788fd1c7e_2 (e : Evidence) :
    route check_648788fd1c7e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_648788fd1c7e_2 e = .yes ∧
      e.matter check_648788fd1c7e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_648788fd1c7e_2 e
example : tests check_648788fd1c7e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二条（节选）　本条例适用于本省行政区域内社会信用环境建设、社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业规范与发展等活动。
地域边界与适用事项比对
-/
def check_f33edbcd2fa9_2 : Rule :=
  ⟨.area, "本省行政区域内", "社会信用环境建设、社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业规范与发展等活动"⟩
theorem rule_f33edbcd2fa9_2 (e : Evidence) :
    route check_f33edbcd2fa9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f33edbcd2fa9_2 e = .yes ∧
      e.matter check_f33edbcd2fa9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f33edbcd2fa9_2 e
example : tests check_f33edbcd2fa9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
