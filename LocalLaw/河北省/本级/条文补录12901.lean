import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第三条（节选）　凡在本省行政区域内从事生产、加工、制作、储运、销售（以下简称生产经营）清真食品的单位和个人及各单位内设的清真食堂、清真灶、清真专柜、清真车间，均适用本条例。
地域边界与适用事项比对
-/
def check_68f1d18be020_3 : Rule :=
  ⟨.area, "凡在本省行政区域内", "从事生产、加工、制作、储运、销售（以下简称生产经营）清真食品的单位和个人及各单位内设的清真食堂、清真灶、清真专柜、清真车间"⟩
theorem rule_68f1d18be020_3 (e : Evidence) :
    route check_68f1d18be020_3 e = .matches ↔ e.sameVersion = true ∧ gate check_68f1d18be020_3 e = .yes ∧
      e.matter check_68f1d18be020_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_68f1d18be020_3 e
example : tests check_68f1d18be020_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第二条（节选）　本省县级以上人民代表大会及其常务委员会审查批准预算、预算调整和决算，监督预算执行以及相关活动，适用本条例。
机关边界与适用事项比对
-/
def check_7de628630cf4_2 : Rule :=
  ⟨.actor, "本省县级以上人民代表大会及其常务委员会", "审查批准预算、预算调整和决算，监督预算执行以及相关活动"⟩
theorem rule_7de628630cf4_2 (e : Evidence) :
    route check_7de628630cf4_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7de628630cf4_2 e = .yes ∧
      e.matter check_7de628630cf4_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7de628630cf4_2 e
example : tests check_7de628630cf4_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
