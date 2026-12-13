import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第三条（节选）　本条例适用于本省行政区域内基本农田保护区的划定、保护和监督管理。
地域边界与适用事项比对
-/
def check_8b9c7bb76098_3 : Rule :=
  ⟨.area, "本省行政区域内", "基本农田保护区的划定、保护和监督管理"⟩
theorem rule_8b9c7bb76098_3 (e : Evidence) :
    route check_8b9c7bb76098_3 e = .matches ↔ e.sameVersion = true ∧ gate check_8b9c7bb76098_3 e = .yes ∧
      e.matter check_8b9c7bb76098_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8b9c7bb76098_3 e
example : tests check_8b9c7bb76098_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二条（节选）　本省行政区域内生产、流通和消费等过程中进行的减量化、再利用、资源化等循环经济活动以及相关的管理与服务，适用本条例。
地域边界与适用事项比对
-/
def check_9a5819594652_2 : Rule :=
  ⟨.area, "本省行政区域内", "生产、流通和消费等过程中进行的减量化、再利用、资源化等循环经济活动以及相关的管理与服务"⟩
theorem rule_9a5819594652_2 (e : Evidence) :
    route check_9a5819594652_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9a5819594652_2 e = .yes ∧
      e.matter check_9a5819594652_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9a5819594652_2 e
example : tests check_9a5819594652_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二条（节选）　在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_4d5da570eeed_2 : Rule :=
  ⟨.area, "在本省行政区域内", "从事港口规划、建设、维护、经营、管理及其相关活动"⟩
theorem rule_4d5da570eeed_2 (e : Evidence) :
    route check_4d5da570eeed_2 e = .matches ↔ e.sameVersion = true ∧ gate check_4d5da570eeed_2 e = .yes ∧
      e.matter check_4d5da570eeed_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_4d5da570eeed_2 e
example : tests check_4d5da570eeed_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
