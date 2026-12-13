import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第二条（节选）　凡在本市行政区域内劳动者择业求职，用人单位招聘人员，通过劳动力公共职业介绍机构、人才公共职业介绍机构（以下简称公共职业介绍机构）、劳动力职业中介机构、人才职业中介机构（以下简称职业中介机构）从事职业介绍及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_114b03176ccc_2 : Rule :=
  ⟨.area, "凡在本市行政区域内", "劳动者择业求职，用人单位招聘人员，通过劳动力公共职业介绍机构、人才公共职业介绍机构（以下简称公共职业介绍机构）、劳动力职业中介机构、人才职业中介机构（以下简称职业中介机构）从事职业介绍及其相关活动"⟩
theorem rule_114b03176ccc_2 (e : Evidence) :
    route check_114b03176ccc_2 e = .matches ↔ e.sameVersion = true ∧ gate check_114b03176ccc_2 e = .yes ∧
      e.matter check_114b03176ccc_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_114b03176ccc_2 e
example : tests check_114b03176ccc_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，适用本条例。
机关边界与适用事项比对
-/
def check_3cb1c0258161_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改和废止地方性法规"⟩
theorem rule_3cb1c0258161_2 (e : Evidence) :
    route check_3cb1c0258161_2 e = .matches ↔ e.sameVersion = true ∧ gate check_3cb1c0258161_2 e = .yes ∧
      e.matter check_3cb1c0258161_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3cb1c0258161_2 e
example : tests check_3cb1c0258161_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
